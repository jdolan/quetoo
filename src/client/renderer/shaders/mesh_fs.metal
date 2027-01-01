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

struct _255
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

struct _323
{
    float4 _m0;
    float4 _m1;
    float4 _m2;
    float4 _m3;
};

struct _328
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

struct _330
{
    int4 _m0;
    float4x4 _m1;
    float4x4 _m2;
    float4x4 _m3;
    float4x4 _m4;
    _323 _m5;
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
    _328 _m29[2];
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

struct _1022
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
    float4 _m33[3];
};

struct _1374
{
    int _m0[1];
};

struct _1391
{
    int _m0[1];
};

struct _2835
{
    float4 _m0;
    float4 _m1;
    float2 _m2;
};

struct _2837
{
    int _m0;
    _2835 _m1[1];
};

struct _2867
{
    int _m0;
    _2835 _m1[1];
};

struct _2874
{
    uint4 _m0[4];
    float _m1;
};

constant float _15636 = {};
constant float3 _15643 = {};
constant float4 _15662 = {};
constant float4 _17530 = {};

constant spvUnsafeArray<float2, 16> _2454 = spvUnsafeArray<float2, 16>({ float2(0.2770744860172271728515625, 0.69514548778533935546875), float2(-0.59327852725982666015625, -0.1203283965587615966796875), float2(0.449474990367889404296875, 0.246909797191619873046875), float2(-0.1460638940334320068359375, -0.5679666996002197265625), float2(0.64004981517791748046875, -0.407194793224334716796875), float2(-0.3631913959980010986328125, 0.79357779026031494140625), float2(0.124885700643062591552734375, -0.897523820400238037109375), float2(-0.7720317840576171875, 0.443845808506011962890625), float2(0.88518059253692626953125, 0.1653372943401336669921875), float2(-0.52380120754241943359375, -0.726029574871063232421875), float2(0.3642682135105133056640625, 0.596805393695831298828125), float2(-0.833170115947723388671875, -0.33283460140228271484375), float2(0.552725970745086669921875, -0.698580920696258544921875), float2(-0.24071229994297027587890625, 0.3153156936168670654296875), float2(0.72694051265716552734375, -0.14306400716304779052734375), float2(-0.64446747303009033203125, 0.64446747303009033203125) });

struct main0_out
{
    float4 m_3438 [[color(0)]];
    float m_3427 [[color(1)]];
};

struct main0_in
{
    float3 m_3444_m0 [[user(locn0)]];
    float3 m_3444_m1 [[user(locn1)]];
    float3 m_3444_m2 [[user(locn2)]];
    float3 m_3444_m3 [[user(locn3)]];
    float3 m_3444_m4 [[user(locn4)]];
    float3 m_3444_m5 [[user(locn5)]];
    float2 m_3444_m6 [[user(locn6)]];
    float3 m_3444_m7 [[user(locn7)]];
    float4 m_3444_m8 [[user(locn8)]];
    float3 m_3444_m9 [[user(locn9)]];
    float3 m_3444_m10 [[user(locn10)]];
    float m_3444_m11 [[user(locn11)]];
    float m_3416 [[user(locn13)]];
};

fragment main0_out main0(main0_in in [[stage_in]], constant _330& _332 [[buffer(0)]], constant _2874& _2876 [[buffer(1)]], constant _1022& _1024 [[buffer(2)]], const device _2837& _2839 [[buffer(3)]], const device _2867& _2869 [[buffer(4)]], const device _1374& _1376 [[buffer(5)]], const device _1391& _1393 [[buffer(6)]], texture2d_array<float> _999 [[texture(0)]], depth2d<float> _2187 [[texture(1)]], depth2d<float> _2198 [[texture(2)]], depth2d<float> _2209 [[texture(3)]], depth2d<float> _2220 [[texture(4)]], depth2d<float> _2231 [[texture(5)]], depth2d<float> _2238 [[texture(6)]], texture3d<float> _1450 [[texture(7)]], texture3d<float> _1465 [[texture(8)]], texturecube<float> _894 [[texture(9)]], texture2d<float> _1168 [[texture(10)]], texture2d<float> _1172 [[texture(11)]], depth2d_array<float> _1757 [[texture(12)]], texture2d<float> _1642 [[texture(13)]], sampler _999Smplr [[sampler(0)]], sampler _2187Smplr [[sampler(1)]], sampler _2198Smplr [[sampler(2)]], sampler _2209Smplr [[sampler(3)]], sampler _2220Smplr [[sampler(4)]], sampler _2231Smplr [[sampler(5)]], sampler _2238Smplr [[sampler(6)]], sampler _1450Smplr [[sampler(7)]], sampler _1465Smplr [[sampler(8)]], sampler _894Smplr [[sampler(9)]], sampler _1168Smplr [[sampler(10)]], sampler _1172Smplr [[sampler(11)]], sampler _1757Smplr [[sampler(12)]], sampler _1642Smplr [[sampler(13)]], float4 gl_FragCoord [[position]])
{
    main0_out out = {};
    _255 _3444 = {};
    _3444._m0 = in.m_3444_m0;
    _3444._m1 = in.m_3444_m1;
    _3444._m2 = in.m_3444_m2;
    _3444._m3 = in.m_3444_m3;
    _3444._m4 = in.m_3444_m4;
    _3444._m5 = in.m_3444_m5;
    _3444._m6 = in.m_3444_m6;
    _3444._m7 = in.m_3444_m7;
    _3444._m8 = in.m_3444_m8;
    _3444._m9 = in.m_3444_m9;
    _3444._m10 = in.m_3444_m10;
    _3444._m11 = in.m_3444_m11;
    do
    {
        out.m_3427 = gl_FragCoord.z;
        if (_332._m25 != 0)
        {
            out.m_3438 = float4(1.0);
            break;
        }
        float3 _3449 = fast::normalize(-_3444._m2);
        float _3454 = length(_3444._m2);
        bool _3464 = _1024._m14 == 0;
        if (_3464)
        {
            float3 _3890 = float3(_3444._m6, 0.0);
            float4 _3891 = _999.sample(_999Smplr, _3890.xy, uint(rint(_3890.z)));
            float4 _16392;
            do
            {
                if (int3(_999.get_width(), _999.get_height(), _999.get_array_size()).z < 4)
                {
                    _16392 = float4(0.0);
                    break;
                }
                float3 _3908 = float3(_3444._m6, 3.0);
                _16392 = _999.sample(_999Smplr, _3908.xy, uint(rint(_3908.z)));
                break;
            } while(false);
            float3 _3484 = _3891.xyz * (1.0 - _16392.w);
            _3891.x = _3484.x;
            _3891.y = _3484.y;
            _3891.z = _3484.z;
            float3 _3503 = _3891.xyz + ((_1024._m33[0] * _16392.x).xyz * _16392.w);
            float4 _15009 = _3891;
            _15009.x = _3503.x;
            _15009.y = _3503.y;
            _15009.z = _3503.z;
            float3 _3522 = _15009.xyz + ((_1024._m33[1] * _16392.y).xyz * _16392.w);
            float4 _15017 = _15009;
            _15017.x = _3522.x;
            _15017.y = _3522.y;
            _15017.z = _3522.z;
            float3 _3541 = _15017.xyz + ((_1024._m33[2] * _16392.z).xyz * _16392.w);
            float4 _15025 = _15017;
            _15025.x = _3541.x;
            _15025.y = _3541.y;
            _15025.z = _3541.z;
            float4 _16396;
            if (_332._m26 == 2)
            {
                float3 _16394;
                do
                {
                    int3 _3971 = clamp(int3(floor(((_3444._m0 - _332._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_332._m5._m3.xyz) - int3(1));
                    int _3998 = (((((_3971.z * int(_332._m5._m3.y)) + _3971.y) * int(_332._m5._m3.x)) + _3971.x) * 2) + 1;
                    if (_1376._m0[_3998] < 3)
                    {
                        _16394 = float3(0.0, 0.20000000298023223876953125, 1.0);
                        break;
                    }
                    else
                    {
                        if (_1376._m0[_3998] < 6)
                        {
                            _16394 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                            break;
                        }
                        else
                        {
                            if (_1376._m0[_3998] < 9)
                            {
                                _16394 = float3(1.0, 0.60000002384185791015625, 0.0);
                                break;
                            }
                        }
                    }
                    _16394 = float3(1.0, 0.100000001490116119384765625, 0.0);
                    break;
                } while(false);
                float3 _3920 = _16394 * (0.5 + dot(_15025.xyz, float3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625)));
                float4 _15034 = _15025;
                _15034.x = _3920.x;
                _15034.y = _3920.y;
                _15034.z = _3920.z;
                _16396 = _15034;
            }
            else
            {
                _16396 = _15025;
            }
            out.m_3438 = _16396 * _3444._m8;
            float _4035 = fast::clamp((_3454 - _332._m17) * 0.0078125, 0.0, 1.0);
            float3 _16519;
            float3 _16520;
            float3 _16525;
            float4 _16540;
            float3 _16544;
            if (_4035 < 1.0)
            {
                float4 _16446;
                float3 _16447;
                if ((_1024._m14 & 131072) == 131072)
                {
                    _16447 = fast::normalize(_3444._m3);
                    _16446 = float4(_16396.xyz, powr(1.0 + _1024._m11, 4.0));
                }
                else
                {
                    float3 _4167 = float3(_3444._m6, 1.0);
                    float4 _4168 = _999.sample(_999Smplr, _4167.xy, uint(rint(_4167.z)));
                    float3 _4178 = float3(_1024._m9, _1024._m9, 1.0);
                    float3 _4203 = float3(_3444._m6, 2.0);
                    float4 _4204 = _999.sample(_999Smplr, _4203.xy, uint(rint(_4203.z)));
                    float3 _4209 = _4204.xyz * _1024._m10;
                    float4 _15040;
                    _15040.x = _4209.x;
                    _15040.y = _4209.y;
                    _15040.z = _4209.z;
                    float2 _4236;
                    _4236.x = _999.calculate_clamped_lod(_999Smplr, _3444._m6);
                    _4236.y = _999.calculate_unclamped_lod(_999Smplr, _3444._m6);
                    float _4258 = powr(1.0 + (_1024._m11 * _4204.w), 4.0);
                    float4 _16445;
                    if ((_1024._m7 & 65536) != int(0u))
                    {
                        float3 _4276 = _15040.xyz * powr((_4258 + 8.0) / (powr(1.0 + _1024._m11, 4.0) + 8.0), 0.4545454680919647216796875);
                        float4 _15047;
                        _15047.x = _4276.x;
                        _15047.y = _4276.y;
                        _15047.z = _4276.z;
                        _16445 = _15047;
                    }
                    else
                    {
                        _16445 = _15040;
                    }
                    float4 _15053 = _16445;
                    _15053.w = _4258 * fast::min(1.0 / (1.0 + (_4258 * ((1.0 / fast::clamp(length(((_999.sample(_999Smplr, _4167.xy, uint(rint(_4167.z)), level(0.0)).xyz * 2.0) - float3(1.0)) * _4178), 0.0, 1.0)) - 1.0))), 1.0 / (1.0 + (_4258 * ((1.0 / fast::clamp(length(((_999.sample(_999Smplr, _4167.xy, uint(rint(_4167.z)), level(fast::max(1.0, _4236.x))).xyz * 2.0) - float3(1.0)) * _4178), 0.0, 1.0)) - 1.0))));
                    _16447 = fast::normalize(float3x3(_3444._m4, _3444._m5, _3444._m3) * (((_4168.xyz * 2.0) - float3(1.0)) * _4178));
                    _16446 = _15053;
                }
                float3 _4335 = powr(fast::max(_16446.xyz, float3(0.0)), float3(2.2000000476837158203125));
                float4 _15055 = _16446;
                _15055.x = _4335.x;
                _15055.y = _4335.y;
                _15055.z = _4335.z;
                float _4343 = fract(sin(dot(_3444._m0, float3(12.98980045318603515625, 78.233001708984375, 45.16400146484375))) * 43758.546875) * 6.28318500518798828125;
                float _4047 = sin(_4343);
                float _4049 = cos(_4343);
                float3 _4458 = fast::normalize(_3444._m1);
                float _4479 = 0.5 * _4458.z;
                float4 _4517 = _1465.sample(_1465Smplr, _3444._m7);
                float4 _4524 = _1465.sample(_1465Smplr, _3444._m7);
                float _4489 = fast::max(0.25, _4517.y) * (1.0 - (_4524.x * _332._m16));
                float3 _16450;
                _16450 = float3(0.0);
                for (int _16449 = 0; _16449 < _332._m27; )
                {
                    float3 _4577 = (_332._m29[_16449]._m1.xyz * _332._m29[_16449]._m1.w) * _332._m13;
                    _16450 += (powr(fast::max(mix(float3(dot(_4577, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _4577, float3(_332._m14)), float3(0.0)), float3(2.2000000476837158203125)) * fast::max(_332._m29[_16449]._m0.z, 0.0));
                    _16449++;
                    continue;
                }
                float3 _4512 = (powr(fast::max((powr(float3(2.0) + _894.sample(_894Smplr, _4458, level(6.0)).xyz, float3(2.0)) * float3(_332._m12)) * _4489, float3(0.0)), float3(2.2000000476837158203125)) * mix(0.5, 1.0, 0.5 + _4479)) + (((_16450 * float3(0.1500000059604644775390625, 0.1599999964237213134765625, 0.0900000035762786865234375)) * powr(fast::max(float3(_4489), float3(0.0)), float3(2.2000000476837158203125))) * (0.5 - _4479));
                float3 _16462;
                float3 _16465;
                if (_332._m23 == 0)
                {
                    int3 _4618 = clamp(int3(floor(((_3444._m0 - _332._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_332._m5._m3.xyz) - int3(1));
                    int _4639 = ((((_4618.z * int(_332._m5._m3.y)) + _4618.y) * int(_332._m5._m3.x)) + _4618.x) * 2;
                    int _4645 = _4639 + 1;
                    float3 _16463;
                    float3 _16466;
                    _16466 = float3(0.0);
                    _16463 = float3(0.0);
                    float3 _17071;
                    float3 _17072;
                    for (int _16451 = 0; _16451 < _1376._m0[_4645]; _16466 = _17072, _16463 = _17071, _16451++)
                    {
                        int _4388 = _1376._m0[_4639] + _16451;
                        do
                        {
                            float3 _4682 = _2839._m1[_1393._m0[_4388]]._m0.xyz - _3444._m0;
                            float _4691 = fast::clamp(1.0 - (length(_4682) / _2839._m1[_1393._m0[_4388]]._m0.w), 0.0, 1.0);
                            if (_4691 <= 0.0)
                            {
                                _17072 = _16466;
                                _17071 = _16463;
                                break;
                            }
                            float3 _4705 = fast::normalize(_332._m2 * float4(_4682, 0.0)).xyz;
                            float _4720 = dot(_4705, _16447);
                            float _16919;
                            if ((((_1024._m7 & 112) != int(0u)) || ((_1024._m7 & 8) != int(0u))) || (_1024._m14 != 0))
                            {
                                _16919 = abs(_4720);
                            }
                            else
                            {
                                _16919 = fast::max(0.0, _4720);
                            }
                            if ((_4691 * _16919) <= 0.0)
                            {
                                _17072 = _16466;
                                _17071 = _16463;
                                break;
                            }
                            float3 _4792 = (_2839._m1[_1393._m0[_4388]]._m1.xyz * _2839._m1[_1393._m0[_4388]]._m1.w) * _332._m13;
                            float3 _4805 = powr(fast::max(mix(float3(dot(_4792, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _4792, float3(_332._m14)) * _4691, float3(0.0)), float3(2.2000000476837158203125));
                            float _16977;
                            do
                            {
                                if (_2839._m1[_1393._m0[_4388]]._m2.x < 0.0)
                                {
                                    _16977 = 1.0;
                                    break;
                                }
                                float2 _4868 = float2(int2(_2187.get_width(), _2187.get_height()));
                                float2 _4875 = _2839._m1[_1393._m0[_4388]]._m2 / _4868;
                                float3 _4885 = _3444._m0 - _2839._m1[_1393._m0[_4388]]._m0.xyz;
                                float _4897 = ((_2839._m1[_1393._m0[_4388]]._m0.w * 3.0) * (length(_4885) / _2839._m1[_1393._m0[_4388]]._m0.w)) * 0.004999999888241291046142578125;
                                float3 _4919 = (_3444._m0 + ((_3444._m1 * _4897) * (1.0 - fast::max(dot(_3444._m1, fast::normalize(-_4885)), 0.0)))) - _2839._m1[_1393._m0[_4388]]._m0.xyz;
                                float _4925 = length(_4919) / _2839._m1[_1393._m0[_4388]]._m0.w;
                                float3 _5056 = abs(_4919);
                                float _5058 = _5056.x;
                                float _5060 = _5056.y;
                                bool _5061 = _5058 >= _5060;
                                bool _5069;
                                if (_5061)
                                {
                                    _5069 = _5058 >= _5056.z;
                                }
                                else
                                {
                                    _5069 = _5061;
                                }
                                int _16922;
                                if (_5069)
                                {
                                    _16922 = (_4919.x > 0.0) ? 0 : 1;
                                }
                                else
                                {
                                    bool _5095 = _5060 >= _5058;
                                    bool _5103;
                                    if (_5095)
                                    {
                                        _5103 = _5060 >= _5056.z;
                                    }
                                    else
                                    {
                                        _5103 = _5095;
                                    }
                                    int _16924;
                                    if (_5103)
                                    {
                                        _16924 = (_4919.y > 0.0) ? 2 : 3;
                                    }
                                    else
                                    {
                                        _16924 = (_4919.z > 0.0) ? 4 : 5;
                                    }
                                    _16922 = _16924;
                                }
                                float3 _16927;
                                float3 _16932;
                                if (_16922 == 0)
                                {
                                    _16932 = float3(0.0, -1.0, 0.0);
                                    _16927 = float3(0.0, 0.0, -1.0);
                                }
                                else
                                {
                                    float3 _16928;
                                    float3 _16933;
                                    if (_16922 == 1)
                                    {
                                        _16933 = float3(0.0, -1.0, 0.0);
                                        _16928 = float3(0.0, 0.0, 1.0);
                                    }
                                    else
                                    {
                                        float3 _16929;
                                        float3 _16934;
                                        if (_16922 == 2)
                                        {
                                            _16934 = float3(0.0, 0.0, 1.0);
                                            _16929 = float3(1.0, 0.0, 0.0);
                                        }
                                        else
                                        {
                                            bool _5167 = _16922 == 3;
                                            float3 _16930;
                                            if (_5167)
                                            {
                                                _16930 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                _16930 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_16922 == 4));
                                            }
                                            _16934 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_5167));
                                            _16929 = _16930;
                                        }
                                        _16933 = _16934;
                                        _16928 = _16929;
                                    }
                                    _16932 = _16933;
                                    _16927 = _16928;
                                }
                                float2 _4937 = float2(0.5) / _4868;
                                float2 _4940 = _4875 + _4937;
                                float2 _4946 = (_4875 + float2(0.03125)) - _4937;
                                float _4953 = _4691 * fast::clamp(1.0 - (_3454 * 0.00048828125), 0.0, 1.0);
                                int _16937;
                                if (_4953 > 0.300000011920928955078125)
                                {
                                    _16937 = 1;
                                }
                                else
                                {
                                    _16937 = (_4953 > 0.100000001490116119384765625) ? 2 : 4;
                                }
                                int _4966 = max(1, (_332._m18 / _16937));
                                float _16939;
                                _16939 = 0.0;
                                float _5040;
                                for (int _16938 = 0; _16938 < _4966; _16939 = _5040, _16938++)
                                {
                                    float3 _5012 = _4919 + (((_16927 * ((_4049 * _2454[_16938].x) - (_4047 * _2454[_16938].y))) - (_16932 * ((_4047 * _2454[_16938].x) + (_4049 * _2454[_16938].y)))) * _4897);
                                    float3 _5184 = abs(_5012);
                                    float _5186 = _5184.x;
                                    float _5188 = _5184.y;
                                    bool _5189 = _5186 >= _5188;
                                    bool _5197;
                                    if (_5189)
                                    {
                                        _5197 = _5186 >= _5184.z;
                                    }
                                    else
                                    {
                                        _5197 = _5189;
                                    }
                                    float _16940;
                                    float _16945;
                                    float _16950;
                                    int _16955;
                                    if (_5197)
                                    {
                                        bool _5203 = _5012.x > 0.0;
                                        float _16941;
                                        if (_5203)
                                        {
                                            _16941 = -_5012.z;
                                        }
                                        else
                                        {
                                            _16941 = _5012.z;
                                        }
                                        _16955 = _5203 ? 0 : 1;
                                        _16950 = _5186;
                                        _16945 = -_5012.y;
                                        _16940 = _16941;
                                    }
                                    else
                                    {
                                        bool _5223 = _5188 >= _5186;
                                        bool _5231;
                                        if (_5223)
                                        {
                                            _5231 = _5188 >= _5184.z;
                                        }
                                        else
                                        {
                                            _5231 = _5223;
                                        }
                                        float _16942;
                                        float _16947;
                                        float _16952;
                                        int _16957;
                                        if (_5231)
                                        {
                                            bool _5237 = _5012.y > 0.0;
                                            float _16948;
                                            if (_5237)
                                            {
                                                _16948 = _5012.z;
                                            }
                                            else
                                            {
                                                _16948 = -_5012.z;
                                            }
                                            _16957 = _5237 ? 2 : 3;
                                            _16952 = _5188;
                                            _16947 = _16948;
                                            _16942 = _5012.x;
                                        }
                                        else
                                        {
                                            bool _5255 = _5012.z > 0.0;
                                            float _16944;
                                            if (_5255)
                                            {
                                                _16944 = _5012.x;
                                            }
                                            else
                                            {
                                                _16944 = -_5012.x;
                                            }
                                            _16957 = _5255 ? 4 : 5;
                                            _16952 = _5184.z;
                                            _16947 = -_5012.y;
                                            _16942 = _16944;
                                        }
                                        _16955 = _16957;
                                        _16950 = _16952;
                                        _16945 = _16947;
                                        _16940 = _16942;
                                    }
                                    float2 _5280 = (float2(_16940, _16945) / float2(2.0 * _16950)) + float2(0.5);
                                    _5280.y = 1.0 - _5280.y;
                                    float3 _5036 = float3(fast::clamp(_4875 + (_5280 * float2(0.03125)), _4940, _4946), _4925);
                                    float _16960;
                                    do
                                    {
                                        if (_16955 == 0)
                                        {
                                            _16960 = _2187.sample_compare(_2187Smplr, _5036.xy, _4925);
                                            break;
                                        }
                                        else
                                        {
                                            if (_16955 == 1)
                                            {
                                                _16960 = _2198.sample_compare(_2198Smplr, _5036.xy, _4925);
                                                break;
                                            }
                                            else
                                            {
                                                if (_16955 == 2)
                                                {
                                                    _16960 = _2209.sample_compare(_2209Smplr, _5036.xy, _4925);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_16955 == 3)
                                                    {
                                                        _16960 = _2220.sample_compare(_2220Smplr, _5036.xy, _4925);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_16955 == 4)
                                                        {
                                                            _16960 = _2231.sample_compare(_2231Smplr, _5036.xy, _4925);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            _16960 = _2238.sample_compare(_2238Smplr, _5036.xy, _4925);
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
                                    _5040 = _16939 + _16960;
                                }
                                _16977 = _16939 / float(_4966);
                                break;
                            } while(false);
                            if (_16977 <= 0.0)
                            {
                                _17072 = _16466;
                                _17071 = _16463;
                                break;
                            }
                            _17072 = _16466 + ((_4805 * _16919) * _16977);
                            _17071 = _16463 + (((_4805 * _16977) * _15055.xyz) * powr(fast::max(0.0, dot(fast::normalize(_4705 + _3449), _16447)), _16446.w));
                            break;
                        } while(false);
                    }
                    _16465 = _16466;
                    _16462 = _16463;
                }
                else
                {
                    _16465 = float3(0.0);
                    _16462 = float3(0.0);
                }
                float3 _16461;
                float3 _16464;
                _16464 = _16465;
                _16461 = _16462;
                spvUnsafeArray<uint4, 4> _4356;
                float3 _17264;
                float3 _17265;
                for (int _16452 = 0; _16452 < _2869._m0; _16464 = _17265, _16461 = _17264, _16452++)
                {
                    _4356[0] = _2876._m0[0u];
                    _4356[1] = _2876._m0[1u];
                    _4356[2] = _2876._m0[2u];
                    _4356[3] = _2876._m0[3u];
                    if ((_4356[_16452 >> 7][(_16452 >> 5) & 3] & (1u << uint(_16452 & 31))) != 0u)
                    {
                        float3 _16891;
                        float3 _16892;
                        do
                        {
                            float3 _5406 = _2869._m1[_16452]._m0.xyz - _3444._m0;
                            float _5415 = fast::clamp(1.0 - (length(_5406) / _2869._m1[_16452]._m0.w), 0.0, 1.0);
                            if (_5415 <= 0.0)
                            {
                                _16892 = _16464;
                                _16891 = _16461;
                                break;
                            }
                            float3 _5429 = fast::normalize(_332._m2 * float4(_5406, 0.0)).xyz;
                            float _5444 = dot(_5429, _16447);
                            float _16739;
                            if ((((_1024._m7 & 112) != int(0u)) || ((_1024._m7 & 8) != int(0u))) || (_1024._m14 != 0))
                            {
                                _16739 = abs(_5444);
                            }
                            else
                            {
                                _16739 = fast::max(0.0, _5444);
                            }
                            if ((_5415 * _16739) <= 0.0)
                            {
                                _16892 = _16464;
                                _16891 = _16461;
                                break;
                            }
                            float3 _5516 = (_2869._m1[_16452]._m1.xyz * _2869._m1[_16452]._m1.w) * _332._m13;
                            float3 _5529 = powr(fast::max(mix(float3(dot(_5516, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _5516, float3(_332._m14)) * _5415, float3(0.0)), float3(2.2000000476837158203125));
                            float _16797;
                            do
                            {
                                if (_2869._m1[_16452]._m2.x < 0.0)
                                {
                                    _16797 = 1.0;
                                    break;
                                }
                                float2 _5592 = float2(int2(_2187.get_width(), _2187.get_height()));
                                float2 _5599 = _2869._m1[_16452]._m2 / _5592;
                                float3 _5609 = _3444._m0 - _2869._m1[_16452]._m0.xyz;
                                float _5621 = ((_2869._m1[_16452]._m0.w * 3.0) * (length(_5609) / _2869._m1[_16452]._m0.w)) * 0.004999999888241291046142578125;
                                float3 _5643 = (_3444._m0 + ((_3444._m1 * _5621) * (1.0 - fast::max(dot(_3444._m1, fast::normalize(-_5609)), 0.0)))) - _2869._m1[_16452]._m0.xyz;
                                float _5649 = length(_5643) / _2869._m1[_16452]._m0.w;
                                float3 _5780 = abs(_5643);
                                float _5782 = _5780.x;
                                float _5784 = _5780.y;
                                bool _5785 = _5782 >= _5784;
                                bool _5793;
                                if (_5785)
                                {
                                    _5793 = _5782 >= _5780.z;
                                }
                                else
                                {
                                    _5793 = _5785;
                                }
                                int _16742;
                                if (_5793)
                                {
                                    _16742 = (_5643.x > 0.0) ? 0 : 1;
                                }
                                else
                                {
                                    bool _5819 = _5784 >= _5782;
                                    bool _5827;
                                    if (_5819)
                                    {
                                        _5827 = _5784 >= _5780.z;
                                    }
                                    else
                                    {
                                        _5827 = _5819;
                                    }
                                    int _16744;
                                    if (_5827)
                                    {
                                        _16744 = (_5643.y > 0.0) ? 2 : 3;
                                    }
                                    else
                                    {
                                        _16744 = (_5643.z > 0.0) ? 4 : 5;
                                    }
                                    _16742 = _16744;
                                }
                                float3 _16747;
                                float3 _16752;
                                if (_16742 == 0)
                                {
                                    _16752 = float3(0.0, -1.0, 0.0);
                                    _16747 = float3(0.0, 0.0, -1.0);
                                }
                                else
                                {
                                    float3 _16748;
                                    float3 _16753;
                                    if (_16742 == 1)
                                    {
                                        _16753 = float3(0.0, -1.0, 0.0);
                                        _16748 = float3(0.0, 0.0, 1.0);
                                    }
                                    else
                                    {
                                        float3 _16749;
                                        float3 _16754;
                                        if (_16742 == 2)
                                        {
                                            _16754 = float3(0.0, 0.0, 1.0);
                                            _16749 = float3(1.0, 0.0, 0.0);
                                        }
                                        else
                                        {
                                            bool _5891 = _16742 == 3;
                                            float3 _16750;
                                            if (_5891)
                                            {
                                                _16750 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                _16750 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_16742 == 4));
                                            }
                                            _16754 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_5891));
                                            _16749 = _16750;
                                        }
                                        _16753 = _16754;
                                        _16748 = _16749;
                                    }
                                    _16752 = _16753;
                                    _16747 = _16748;
                                }
                                float2 _5661 = float2(0.5) / _5592;
                                float2 _5664 = _5599 + _5661;
                                float2 _5670 = (_5599 + float2(0.03125)) - _5661;
                                float _5677 = _5415 * fast::clamp(1.0 - (_3454 * 0.00048828125), 0.0, 1.0);
                                int _16757;
                                if (_5677 > 0.300000011920928955078125)
                                {
                                    _16757 = 1;
                                }
                                else
                                {
                                    _16757 = (_5677 > 0.100000001490116119384765625) ? 2 : 4;
                                }
                                int _5690 = max(1, (_332._m18 / _16757));
                                float _16759;
                                _16759 = 0.0;
                                float _5764;
                                for (int _16758 = 0; _16758 < _5690; _16759 = _5764, _16758++)
                                {
                                    float3 _5736 = _5643 + (((_16747 * ((_4049 * _2454[_16758].x) - (_4047 * _2454[_16758].y))) - (_16752 * ((_4047 * _2454[_16758].x) + (_4049 * _2454[_16758].y)))) * _5621);
                                    float3 _5908 = abs(_5736);
                                    float _5910 = _5908.x;
                                    float _5912 = _5908.y;
                                    bool _5913 = _5910 >= _5912;
                                    bool _5921;
                                    if (_5913)
                                    {
                                        _5921 = _5910 >= _5908.z;
                                    }
                                    else
                                    {
                                        _5921 = _5913;
                                    }
                                    float _16760;
                                    float _16765;
                                    float _16770;
                                    int _16775;
                                    if (_5921)
                                    {
                                        bool _5927 = _5736.x > 0.0;
                                        float _16761;
                                        if (_5927)
                                        {
                                            _16761 = -_5736.z;
                                        }
                                        else
                                        {
                                            _16761 = _5736.z;
                                        }
                                        _16775 = _5927 ? 0 : 1;
                                        _16770 = _5910;
                                        _16765 = -_5736.y;
                                        _16760 = _16761;
                                    }
                                    else
                                    {
                                        bool _5947 = _5912 >= _5910;
                                        bool _5955;
                                        if (_5947)
                                        {
                                            _5955 = _5912 >= _5908.z;
                                        }
                                        else
                                        {
                                            _5955 = _5947;
                                        }
                                        float _16762;
                                        float _16767;
                                        float _16772;
                                        int _16777;
                                        if (_5955)
                                        {
                                            bool _5961 = _5736.y > 0.0;
                                            float _16768;
                                            if (_5961)
                                            {
                                                _16768 = _5736.z;
                                            }
                                            else
                                            {
                                                _16768 = -_5736.z;
                                            }
                                            _16777 = _5961 ? 2 : 3;
                                            _16772 = _5912;
                                            _16767 = _16768;
                                            _16762 = _5736.x;
                                        }
                                        else
                                        {
                                            bool _5979 = _5736.z > 0.0;
                                            float _16764;
                                            if (_5979)
                                            {
                                                _16764 = _5736.x;
                                            }
                                            else
                                            {
                                                _16764 = -_5736.x;
                                            }
                                            _16777 = _5979 ? 4 : 5;
                                            _16772 = _5908.z;
                                            _16767 = -_5736.y;
                                            _16762 = _16764;
                                        }
                                        _16775 = _16777;
                                        _16770 = _16772;
                                        _16765 = _16767;
                                        _16760 = _16762;
                                    }
                                    float2 _6004 = (float2(_16760, _16765) / float2(2.0 * _16770)) + float2(0.5);
                                    _6004.y = 1.0 - _6004.y;
                                    float3 _5760 = float3(fast::clamp(_5599 + (_6004 * float2(0.03125)), _5664, _5670), _5649);
                                    float _16780;
                                    do
                                    {
                                        if (_16775 == 0)
                                        {
                                            _16780 = _2187.sample_compare(_2187Smplr, _5760.xy, _5649);
                                            break;
                                        }
                                        else
                                        {
                                            if (_16775 == 1)
                                            {
                                                _16780 = _2198.sample_compare(_2198Smplr, _5760.xy, _5649);
                                                break;
                                            }
                                            else
                                            {
                                                if (_16775 == 2)
                                                {
                                                    _16780 = _2209.sample_compare(_2209Smplr, _5760.xy, _5649);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_16775 == 3)
                                                    {
                                                        _16780 = _2220.sample_compare(_2220Smplr, _5760.xy, _5649);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_16775 == 4)
                                                        {
                                                            _16780 = _2231.sample_compare(_2231Smplr, _5760.xy, _5649);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            _16780 = _2238.sample_compare(_2238Smplr, _5760.xy, _5649);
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
                                    _5764 = _16759 + _16780;
                                }
                                _16797 = _16759 / float(_5690);
                                break;
                            } while(false);
                            if (_16797 <= 0.0)
                            {
                                _16892 = _16464;
                                _16891 = _16461;
                                break;
                            }
                            _16892 = _16464 + ((_5529 * _16739) * _16797);
                            _16891 = _16461 + (((_5529 * _16797) * _15055.xyz) * powr(fast::max(0.0, dot(fast::normalize(_5429 + _3449), _16447)), _16446.w));
                            break;
                        } while(false);
                        _17265 = _16892;
                        _17264 = _16891;
                    }
                    else
                    {
                        _17265 = _16464;
                        _17264 = _16461;
                    }
                }
                float3 _16515;
                do
                {
                    float4 _6180 = _1450.sample(_1450Smplr, _3444._m7);
                    float3 _6188 = ((_6180.xyz * 2.0) - float3(1.0)) * _332._m15;
                    float _6106 = length(_6188);
                    if (_6106 == 0.0)
                    {
                        _16515 = _16464;
                        break;
                    }
                    float _6132 = _6106 * ((dot(_3444._m3, fast::normalize(float3x3(_332._m2[0].xyz, _332._m2[1].xyz, _332._m2[2].xyz) * _6188)) < (-0.25)) ? 0.25 : 1.0);
                    if (_6132 == 0.0)
                    {
                        _16515 = _16464;
                        break;
                    }
                    float3 _6148 = (_3444._m0 * 0.0500000007450580596923828125) + float3(float(_332._m11) * 0.0005000000237487256526947021484375);
                    float3 _6203 = floor(_6148);
                    float3 _6206 = _6148 - _6203;
                    float3 _6214 = (_6206 * _6206) * (float3(3.0) - (_6206 * 2.0));
                    float3 _6288 = fract(_6203 * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6297 = _6288 + float3(dot(_6288, _6288.yxz + float3(19.1900005340576171875)));
                    float _6299 = _6297.x;
                    float _6301 = _6297.y;
                    float _6304 = _6297.z;
                    float3 _6331 = fract((_6203 + float3(1.0, 0.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6340 = _6331 + float3(dot(_6331, _6331.yxz + float3(19.1900005340576171875)));
                    float _6342 = _6340.x;
                    float _6344 = _6340.y;
                    float _6347 = _6340.z;
                    float _6228 = _6214.x;
                    float3 _6374 = fract((_6203 + float3(0.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6383 = _6374 + float3(dot(_6374, _6374.yxz + float3(19.1900005340576171875)));
                    float _6385 = _6383.x;
                    float _6387 = _6383.y;
                    float _6390 = _6383.z;
                    float3 _6417 = fract((_6203 + float3(1.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6426 = _6417 + float3(dot(_6417, _6417.yxz + float3(19.1900005340576171875)));
                    float _6428 = _6426.x;
                    float _6430 = _6426.y;
                    float _6433 = _6426.z;
                    float _6246 = _6214.z;
                    float3 _6460 = fract((_6203 + float3(0.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6469 = _6460 + float3(dot(_6460, _6460.yxz + float3(19.1900005340576171875)));
                    float _6471 = _6469.x;
                    float _6473 = _6469.y;
                    float _6476 = _6469.z;
                    float3 _6503 = fract((_6203 + float3(1.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6512 = _6503 + float3(dot(_6503, _6503.yxz + float3(19.1900005340576171875)));
                    float _6514 = _6512.x;
                    float _6516 = _6512.y;
                    float _6519 = _6512.z;
                    float3 _6546 = fract((_6203 + float3(0.0, 1.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6555 = _6546 + float3(dot(_6546, _6546.yxz + float3(19.1900005340576171875)));
                    float _6557 = _6555.x;
                    float _6559 = _6555.y;
                    float _6562 = _6555.z;
                    float3 _6589 = fract((_6203 + float3(1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6598 = _6589 + float3(dot(_6589, _6589.yxz + float3(19.1900005340576171875)));
                    float _6600 = _6598.x;
                    float _6602 = _6598.y;
                    float _6605 = _6598.z;
                    float _6283 = mix(mix(mix(dot(_6206, float3(-1.0) + (fract(float3((_6299 + _6301) * _6304, (_6299 + _6304) * _6301, (_6301 + _6304) * _6299)) * 2.0)), dot(_6206 - float3(1.0, 0.0, 0.0), float3(-1.0) + (fract(float3((_6342 + _6344) * _6347, (_6342 + _6347) * _6344, (_6344 + _6347) * _6342)) * 2.0)), _6228), mix(dot(_6206 - float3(0.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_6385 + _6387) * _6390, (_6385 + _6390) * _6387, (_6387 + _6390) * _6385)) * 2.0)), dot(_6206 - float3(1.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_6428 + _6430) * _6433, (_6428 + _6433) * _6430, (_6430 + _6433) * _6428)) * 2.0)), _6228), _6246), mix(mix(dot(_6206 - float3(0.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_6471 + _6473) * _6476, (_6471 + _6476) * _6473, (_6473 + _6476) * _6471)) * 2.0)), dot(_6206 - float3(1.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_6514 + _6516) * _6519, (_6514 + _6519) * _6516, (_6516 + _6519) * _6514)) * 2.0)), _6228), mix(dot(_6206 - float3(0.0, 1.0, 1.0), float3(-1.0) + (fract(float3((_6557 + _6559) * _6562, (_6557 + _6562) * _6559, (_6559 + _6562) * _6557)) * 2.0)), dot(_6206 - float3(1.0), float3(-1.0) + (fract(float3((_6600 + _6602) * _6605, (_6600 + _6605) * _6602, (_6602 + _6605) * _6600)) * 2.0)), _6228), _6246), _6214.y);
                    _16515 = _16464 + fast::max(float3(0.0), ((_4512 + _16464) * _6132) * fast::clamp(powr(1.019999980926513671875 - abs(_6283), 5.0), 0.0, 1.0));
                    break;
                } while(false);
                bool _6650 = (_1024._m7 & 112) != int(0u);
                bool _6654 = (_1024._m7 & 8) != int(0u);
                bool _6657 = _1024._m14 != 0;
                float3 _16517;
                float3 _16518;
                _16518 = _16515;
                _16517 = _16461;
                float3 _17278;
                float3 _17279;
                float _17424;
                float _16656;
                for (int _16516 = 0; _16516 < _332._m27; _16656 = _17424, _16518 = _17279, _16517 = _17278, _16516++)
                {
                    float3 _6677 = fast::normalize(_332._m2 * float4(_332._m29[_16516]._m0.xyz, 0.0)).xyz;
                    float _6681 = dot(_6677, _16447);
                    float _16624;
                    if ((_6650 || _6654) || _6657)
                    {
                        _16624 = abs(_6681);
                    }
                    else
                    {
                        _16624 = fast::max(0.0, _6681);
                    }
                    if (_16624 <= 0.0)
                    {
                        _17424 = _16656;
                        _17279 = _16518;
                        _17278 = _16517;
                        continue;
                    }
                    float _16668;
                    if (_332._m29[_16516]._m5 > 0.0)
                    {
                        float _6796 = mix(1.0, _1642.sample(_1642Smplr, (((_3444._m0.xy + (_332._m41.xy * (_332._m41.z - _3444._m0.z))) - _332._m40.xy) * _332._m40.zw), level(0.0)).x, _332._m29[_16516]._m5 * fast::clamp(1.0 - ((_3444._m0.z - _332._m41.z) * _332._m41.w), 0.0, 1.0));
                        if (_6796 <= 0.0)
                        {
                            _17424 = _16656;
                            _17279 = _16518;
                            _17278 = _16517;
                            continue;
                        }
                        _16668 = _6796;
                    }
                    else
                    {
                        _16668 = 1.0;
                    }
                    float _16651;
                    do
                    {
                        if (_332._m29[_16516]._m3 == 0)
                        {
                            _16651 = 1.0;
                            break;
                        }
                        float2 _6848 = float2(1.0) / float2(int3(_1757.get_width(), _1757.get_height(), _1757.get_array_size()).xy);
                        bool _16643;
                        float _16652;
                        int _16627 = 0;
                        for (;;)
                        {
                            if (_16627 < _332._m29[_16516]._m3)
                            {
                                int _6931 = _16627 / 4;
                                int _6933 = spvSMod(_16627, 4);
                                float4 _6949 = _332._m29[_16516]._m7[_16627] * float4(_3444._m0 + (_4458 * _332._m29[_16516]._m2[_6931][_6933]), 1.0);
                                float _6952 = _6949.x * 0.5;
                                float _6953 = _6952 + 0.5;
                                float _6956 = _6949.y * 0.5;
                                float _6957 = 0.5 - _6956;
                                float _6959 = _6949.z;
                                float3 _6960 = float3(_6953, _6957, _6959);
                                float _6976 = _6848.x * 2.0;
                                float _6977 = fast::min(fast::min(_6953, _6957), fast::min(0.5 - _6952, _6956 + 0.5)) - _6976;
                                if ((isunordered(_6977, 0.0) || _6977 < 0.0))
                                {
                                    _16627++;
                                    continue;
                                }
                                float _7025 = float(_332._m29[_16516]._m4 + _16627);
                                int _16628;
                                float _16629;
                                _16629 = 0.0;
                                _16628 = -1;
                                float _16650;
                                for (; _16628 <= 1; _16629 = _16650, _16628++)
                                {
                                    _16650 = _16629;
                                    for (int _16648 = -1; _16648 <= 1; )
                                    {
                                        float4 _7052 = float4(_6960.xy + (float2(float(_16628), float(_16648)) * _6848), _7025, _6959);
                                        _16650 += _1757.sample_compare(_1757Smplr, _7052.xy, uint(rint(_7052.z)), _6959);
                                        _16648++;
                                        continue;
                                    }
                                }
                                float _7066 = _16629 * 0.111111111938953399658203125;
                                int _6997 = _16627 + 1;
                                bool _7003 = _332._m29[_16516]._m6 > 0.0;
                                float _16630;
                                if ((_6997 == _332._m29[_16516]._m3) && _7003)
                                {
                                    _16630 = mix(1.0, _7066, fast::clamp(_6977 / _332._m29[_16516]._m6, 0.0, 1.0));
                                }
                                else
                                {
                                    _16630 = _7066;
                                }
                                float _6873 = _6977 * 10.0;
                                bool _6875 = _6873 < 1.0;
                                bool _6882;
                                if (_6875)
                                {
                                    _6882 = _6997 < _332._m29[_16516]._m3;
                                }
                                else
                                {
                                    _6882 = _6875;
                                }
                                float _16640;
                                if (_6882)
                                {
                                    float4 _7091 = _332._m29[_16516]._m7[_6997] * float4(_3444._m0 + (_4458 * _332._m29[_16516]._m2[_6997 / 4][spvSMod(_6997, 4)]), 1.0);
                                    float _7094 = _7091.x * 0.5;
                                    float _7095 = _7094 + 0.5;
                                    float _7098 = _7091.y * 0.5;
                                    float _7099 = 0.5 - _7098;
                                    float _7101 = _7091.z;
                                    float3 _7102 = float3(_7095, _7099, _7101);
                                    float _7119 = fast::min(fast::min(_7095, _7099), fast::min(0.5 - _7094, _7098 + 0.5)) - _6976;
                                    float _16641;
                                    if (_7119 >= 0.0)
                                    {
                                        float _7167 = float(_332._m29[_16516]._m4 + _6997);
                                        int _16635;
                                        float _16636;
                                        _16636 = 0.0;
                                        _16635 = -1;
                                        float _16647;
                                        for (; _16635 <= 1; _16636 = _16647, _16635++)
                                        {
                                            _16647 = _16636;
                                            for (int _16645 = -1; _16645 <= 1; )
                                            {
                                                float4 _7194 = float4(_7102.xy + (float2(float(_16635), float(_16645)) * _6848), _7167, _7101);
                                                _16647 += _1757.sample_compare(_1757Smplr, _7194.xy, uint(rint(_7194.z)), _7101);
                                                _16645++;
                                                continue;
                                            }
                                        }
                                        float _7208 = _16636 * 0.111111111938953399658203125;
                                        float _16637;
                                        if (((_16627 + 2) == _332._m29[_16516]._m3) && _7003)
                                        {
                                            _16637 = mix(1.0, _7208, fast::clamp(_7119 / _332._m29[_16516]._m6, 0.0, 1.0));
                                        }
                                        else
                                        {
                                            _16637 = _7208;
                                        }
                                        _16641 = mix(_16637, _16630, _6873);
                                    }
                                    else
                                    {
                                        float _16642;
                                        if (_7003)
                                        {
                                            _16642 = mix(1.0, _16630, _6873);
                                        }
                                        else
                                        {
                                            _16642 = _16630;
                                        }
                                        _16641 = _16642;
                                    }
                                    _16640 = _16641;
                                }
                                else
                                {
                                    _16640 = _16630;
                                }
                                _16652 = _16640;
                                _16643 = true;
                                break;
                            }
                            else
                            {
                                _16652 = _16656;
                                _16643 = false;
                                break;
                            }
                        }
                        if (_16643)
                        {
                            _16651 = _16652;
                            break;
                        }
                        _16651 = 1.0;
                        break;
                    } while(false);
                    float _6723 = _16668 * _16651;
                    if (_6723 <= 0.0)
                    {
                        _17424 = _16651;
                        _17279 = _16518;
                        _17278 = _16517;
                        continue;
                    }
                    float3 _7228 = (_332._m29[_16516]._m1.xyz * _332._m29[_16516]._m1.w) * _332._m13;
                    float3 _7241 = powr(fast::max(mix(float3(dot(_7228, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _7228, float3(_332._m14)), float3(0.0)), float3(2.2000000476837158203125));
                    _17424 = _16651;
                    _17279 = _16518 + ((_7241 * _16624) * _6723);
                    _17278 = _16517 + (((_7241 * _6723) * _15055.xyz) * powr(fast::max(0.0, dot(fast::normalize(_6677 + _3449), _16447)), _16446.w));
                }
                _16544 = _16447;
                _16540 = _15055;
                _16525 = _16517;
                _16520 = _16518;
                _16519 = _4512;
            }
            else
            {
                _16544 = _15643;
                _16540 = _15662;
                _16525 = float3(0.0);
                _16520 = float3(0.0);
                _16519 = float3(0.0);
            }
            float3 _16534;
            float3 _16535;
            float3 _16536;
            if (_4035 > 0.0)
            {
                float3 _4073 = float3(_4035);
                bool _7293;
                if (_3464)
                {
                    _7293 = (_1024._m7 & 120) == 0;
                }
                else
                {
                    _7293 = _3464;
                }
                float3 _7296 = fast::normalize(_3444._m1);
                float3 _16522;
                _16522 = float3(0.0);
                float3 _17280;
                for (int _16521 = 0; _16521 < _332._m27; _16522 = _17280, _16521++)
                {
                    float _7309 = dot(_332._m29[_16521]._m0.xyz, _7296);
                    float _16602;
                    if (_7293)
                    {
                        _16602 = fast::max(0.0, _7309);
                    }
                    else
                    {
                        _16602 = abs(_7309);
                    }
                    if (_16602 <= 0.0)
                    {
                        _17280 = _16522;
                        continue;
                    }
                    float _16604;
                    if (_332._m29[_16521]._m5 > 0.0)
                    {
                        _16604 = mix(1.0, _1642.sample(_1642Smplr, (((_3444._m0.xy + (_332._m41.xy * (_332._m41.z - _3444._m0.z))) - _332._m40.xy) * _332._m40.zw), level(0.0)).x, _332._m29[_16521]._m5 * fast::clamp(1.0 - ((_3444._m0.z - _332._m41.z) * _332._m41.w), 0.0, 1.0));
                    }
                    else
                    {
                        _16604 = 1.0;
                    }
                    float _16617;
                    if (_16604 > 0.0)
                    {
                        float _16607;
                        do
                        {
                            int _7425 = _332._m29[_16521]._m3 - 1;
                            if (_7425 < 0)
                            {
                                _16607 = 1.0;
                                break;
                            }
                            float4 _7506 = _332._m29[_16521]._m7[_7425] * float4(_3444._m0 + (_7296 * _332._m29[_16521]._m2[_7425 / 4][spvSMod(_7425, 4)]), 1.0);
                            float _7509 = _7506.x * 0.5;
                            float _7510 = _7509 + 0.5;
                            float _7513 = _7506.y * 0.5;
                            float _7514 = 0.5 - _7513;
                            float _7516 = _7506.z;
                            float _7534 = fast::min(fast::min(_7510, _7514), fast::min(0.5 - _7509, _7513 + 0.5)) - ((float2(1.0) / float2(int3(_1757.get_width(), _1757.get_height(), _1757.get_array_size()).xy)).x * 2.0);
                            if ((isunordered(_7534, 0.0) || _7534 < 0.0))
                            {
                                _16607 = 1.0;
                                break;
                            }
                            float4 _7461 = float4(_7510, _7514, float(_332._m29[_16521]._m4 + _7425), _7516);
                            float _7463 = _1757.sample_compare(_1757Smplr, _7461.xy, uint(rint(_7461.z)), _7516);
                            float _16606;
                            if (_332._m29[_16521]._m6 > 0.0)
                            {
                                _16606 = mix(1.0, _7463, fast::clamp(_7534 / _332._m29[_16521]._m6, 0.0, 1.0));
                            }
                            else
                            {
                                _16606 = _7463;
                            }
                            _16607 = _16606;
                            break;
                        } while(false);
                        _16617 = _16604 * _16607;
                    }
                    else
                    {
                        _16617 = _16604;
                    }
                    float3 _7556 = (_332._m29[_16521]._m1.xyz * _332._m29[_16521]._m1.w) * _332._m13;
                    _17280 = _16522 + ((powr(fast::max(mix(float3(dot(_7556, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _7556, float3(_332._m14)), float3(0.0)), float3(2.2000000476837158203125)) * _16602) * _16617);
                }
                _16536 = mix(_16519, _3444._m9, _4073);
                _16535 = mix(_16520, _3444._m10 + _16522, _4073);
                _16534 = _16525 * (1.0 - _4035);
            }
            else
            {
                _16536 = _16519;
                _16535 = _16520;
                _16534 = _16525;
            }
            float _4013 = 1.0 - (in.m_3416 * _332._m16);
            float4 _3584 = out.m_3438;
            float3 _7590 = powr(fast::max((powr(fast::max(_3584.xyz, float3(0.0)), float3(2.2000000476837158203125)) * ((_16536 * _4013) + _16535)) + _16534, float3(0.0)), float3(0.4545454680919647216796875));
            out.m_3438.x = _7590.x;
            out.m_3438.y = _7590.y;
            out.m_3438.z = _7590.z;
            if ((_1024._m7 & 65536) != int(0u))
            {
                float3 _16587;
                do
                {
                    float _7621 = 1.0 - _4035;
                    if (_7621 <= 0.0)
                    {
                        _16587 = out.m_3438.xyz;
                        break;
                    }
                    float3 _7632 = float3(_3444._m6, 2.0);
                    float4 _7633 = _999.sample(_999Smplr, _7632.xy, uint(rint(_7632.z)));
                    float3x3 _7646 = transpose(float3x3(_332._m2[0].xyz, _332._m2[1].xyz, _332._m2[2].xyz));
                    float3 _7653 = _7646 * reflect(-_3449, _16544);
                    float _7735 = _7653.z;
                    float _7761 = fast::max(dot(_7653, _332._m31.xyz), 0.0);
                    float _7765 = 1.0 - abs(_7735);
                    float _16584;
                    do
                    {
                        if (_332._m7.z <= 0.0)
                        {
                            _16584 = 0.0;
                            break;
                        }
                        float3 _7820 = fast::normalize(_7653);
                        float _7822 = _7820.z;
                        float _16583;
                        if (_7822 > 0.0)
                        {
                            float3 _7886 = -(_7646 * _332._m2[3].xyz);
                            float _7826 = _7886.z;
                            _16583 = fast::clamp((fast::max(_332._m35 - _7826, 0.0) + (_332._m37 * exp((-fast::max(fast::max(_7826, _332._m35) - _332._m35, 0.0)) / _332._m37))) / (_7822 * _332._m7.y), 0.0, 1.0);
                        }
                        else
                        {
                            _16583 = 1.0;
                        }
                        _16584 = ((_332._m6.w * _332._m34) * (1.0 - smoothstep(0.0, _332._m7.z, _7822))) * mix(_16583, 1.0, _332._m36);
                        break;
                    } while(false);
                    float3 _16586;
                    _16586 = float3(0.0);
                    for (int _16585 = 0; _16585 < _332._m27; )
                    {
                        float3 _7950 = (_332._m29[_16585]._m1.xyz * _332._m29[_16585]._m1.w) * _332._m13;
                        _16586 += (powr(fast::max(mix(float3(dot(_7950, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _7950, float3(_332._m14)), float3(0.0)), float3(2.2000000476837158203125)) * fast::max(_332._m29[_16585]._m0.z, 0.0));
                        _16585++;
                        continue;
                    }
                    float3 _7670 = mix(_16586 * float3(0.1500000059604644775390625, 0.1599999964237213134765625, 0.0900000035762786865234375), powr(fast::max(mix((_894.sample(_894Smplr, float3(-_7653.x, _7653.y, _7735), level(fast::clamp(7.0 - log2(_16540.w + 1.0), 0.0, 6.0))).xyz * _332._m30.xyz) + (_332._m33.xyz * ((((((_7761 * _7761) * _7761) * _7761) * _7765) * _7765) + (0.5 * powr(_7761, 64.0)))), _332._m6.xyz, float3(fast::max(_16584, _332._m6.w * _332._m30.w))), float3(0.0)), float3(2.2000000476837158203125)), float3(smoothstep(-0.100000001490116119384765625, 0.100000001490116119384765625, _7735)));
                    float _7683 = 1.0 - fast::clamp(dot(_16544, _3449), 0.0, 1.0);
                    float _7686 = _7683 * _7683;
                    float3 _7691 = fast::clamp(powr(fast::max(_7633.xyz, float3(0.0)), float3(2.2000000476837158203125)) * 2.0, float3(0.0), float3(1.0));
                    _16587 = powr(fast::max(powr(fast::max(out.m_3438.xyz, float3(0.0)), float3(2.2000000476837158203125)) + (((((_7691 + ((float3(1.0) - _7691) * ((_7686 * _7686) * _7683))) * mix(float3(dot(_7670, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _7670, float3(0.1500000059604644775390625))) * powr(_7633.w, 4.0)) * _4013) * _7621), float3(0.0)), float3(0.4545454680919647216796875));
                    break;
                } while(false);
                out.m_3438.x = _16587.x;
                out.m_3438.y = _16587.y;
                out.m_3438.z = _16587.z;
            }
            float4 _3617 = out.m_3438;
            float _7986 = _332._m6.w * _332._m34;
            float3 _8060 = transpose(float3x3(_332._m2[0].xyz, _332._m2[1].xyz, _332._m2[2].xyz)) * _332._m2[3].xyz;
            float3 _8061 = -_8060;
            float _8013 = _8061.z;
            float _8017 = fast::min(_8013, _3444._m0.z);
            float _8021 = fast::max(_8013, _3444._m0.z);
            float _8024 = _8021 - _8017;
            float _16593;
            if (_8024 > 1.0)
            {
                _16593 = ((fast::min(_8021, _332._m35) - fast::min(_8017, _332._m35)) + (_332._m37 * (exp((-fast::max(fast::max(_8017, _332._m35) - _332._m35, 0.0)) / _332._m37) - exp((-fast::max(fast::max(_8021, _332._m35) - _332._m35, 0.0)) / _332._m37)))) / _8024;
            }
            else
            {
                _16593 = exp((-fast::max((0.5 * (_8017 + _8021)) - _332._m35, 0.0)) / _332._m37);
            }
            float3 _3630 = mix(_3617.xyz, _332._m6.xyz, float3(_7986 * smoothstep(_332._m7.x, fast::max(_332._m7.y, _332._m7.x + 1.0), _3454 * mix(_16593, 1.0, _332._m36))));
            out.m_3438.x = _3630.x;
            out.m_3438.y = _3630.y;
            out.m_3438.z = _3630.z;
            float _16598;
            do
            {
                if (_332._m6.w <= 0.0)
                {
                    _16598 = 0.0;
                    break;
                }
                float _16594;
                do
                {
                    if (_332._m28.y <= 0.0)
                    {
                        _16594 = 0.0;
                        break;
                    }
                    _16594 = smoothstep(_332._m28.x, fast::max(_332._m28.y, _332._m28.x + 1.0), distance(_8061, _3444._m0));
                    break;
                } while(false);
                float _16597;
                do
                {
                    if (_332._m7.w <= 0.0)
                    {
                        _16597 = 0.0;
                        break;
                    }
                    float _16596;
                    _16596 = 0.0;
                    for (int _16595 = 0; _16595 < 16; )
                    {
                        float2 _8228 = mix(_8061.xy, _3444._m0.xy, float2((float(_16595) + 0.5) * 0.0625));
                        float2 _8239 = fast::min(_8228 - _332._m8.xy, _332._m8.zw - _8228);
                        _16596 += (1.0 - smoothstep(0.0, _332._m7.w, fast::min(_8239.x, _8239.y)));
                        _16595++;
                        continue;
                    }
                    _16597 = 1.0 - exp(-(((_16596 * 0.375) * distance(_8061.xy, _3444._m0.xy)) / _332._m7.w));
                    break;
                } while(false);
                _16598 = _332._m6.w * fast::max(_16594, _16597);
                break;
            } while(false);
            if (_16598 > 0.0)
            {
                float4 _3646 = out.m_3438;
                float3 _8279 = fast::normalize(_3444._m0 + _8060);
                float4 _8313 = _894.sample(_894Smplr, float3(-_8279.x, _8279.yz));
                float _8336 = fast::max(dot(_8279, _332._m31.xyz), 0.0);
                float _8340 = 1.0 - abs(_8279.z);
                float _16600;
                do
                {
                    if (_332._m7.z <= 0.0)
                    {
                        _16600 = 0.0;
                        break;
                    }
                    float3 _8395 = fast::normalize(_8279);
                    float _8397 = _8395.z;
                    float _16599;
                    if (_8397 > 0.0)
                    {
                        _16599 = fast::clamp((fast::max(_332._m35 - _8013, 0.0) + (_332._m37 * exp((-fast::max(fast::max(_8013, _332._m35) - _332._m35, 0.0)) / _332._m37))) / (_8397 * _332._m7.y), 0.0, 1.0);
                    }
                    else
                    {
                        _16599 = 1.0;
                    }
                    _16600 = (_7986 * (1.0 - smoothstep(0.0, _332._m7.z, _8397))) * mix(_16599, 1.0, _332._m36);
                    break;
                } while(false);
                float3 _3654 = mix(_3646.xyz, mix((_8313.xyz * _332._m30.xyz) + (_332._m33.xyz * ((((((_8336 * _8336) * _8336) * _8336) * _8340) * _8340) + (0.5 * powr(_8336, 64.0)))), _332._m6.xyz, float3(fast::max(_16600, _332._m6.w * _332._m30.w))), float3(_16598));
                out.m_3438.x = _3654.x;
                out.m_3438.y = _3654.y;
                out.m_3438.z = _3654.z;
            }
        }
        else
        {
            float4 _15622;
            if ((_1024._m14 & 33554432) == 33554432)
            {
                float3 _8527 = transpose(float3x3(_332._m2[0].xyz, _332._m2[1].xyz, _332._m2[2].xyz)) * _332._m2[3].xyz;
                float3 _8528 = -_8527;
                float3 _8483 = fast::normalize(_3444._m0 + _8527);
                float3 _8488 = faceforward(fast::normalize(_3444._m1), _8483, _3444._m1);
                float _8493 = fast::clamp(1.0 + dot(_8488, _8483), 0.0, 1.0);
                float3 _8496 = reflect(_8483, _8488);
                float4 _8544 = _894.sample(_894Smplr, float3(-_8496.x, _8496.yz));
                float _8567 = fast::max(dot(_8496, _332._m31.xyz), 0.0);
                float _8571 = 1.0 - abs(_8496.z);
                float _15621;
                do
                {
                    if (_332._m7.z <= 0.0)
                    {
                        _15621 = 0.0;
                        break;
                    }
                    float3 _8626 = fast::normalize(_8496);
                    float _8628 = _8626.z;
                    float _15620;
                    if (_8628 > 0.0)
                    {
                        float _8632 = _8528.z;
                        _15620 = fast::clamp((fast::max(_332._m35 - _8632, 0.0) + (_332._m37 * exp((-fast::max(fast::max(_8632, _332._m35) - _332._m35, 0.0)) / _332._m37))) / (_8628 * _332._m7.y), 0.0, 1.0);
                    }
                    else
                    {
                        _15620 = 1.0;
                    }
                    _15621 = ((_332._m6.w * _332._m34) * (1.0 - smoothstep(0.0, _332._m7.z, _8628))) * mix(_15620, 1.0, _332._m36);
                    break;
                } while(false);
                float3 _8555 = mix((_8544.xyz * _332._m30.xyz) + (_332._m33.xyz * ((((((_8567 * _8567) * _8567) * _8567) * _8571) * _8571) + (0.5 * powr(_8567, 64.0)))), _332._m6.xyz, float3(fast::max(_15621, _332._m6.w * _332._m30.w)));
                _15622 = float4(_8555, mix(0.07999999821186065673828125, 1.0, (((_8493 * _8493) * _8493) * _8493) * _8493)) * _3444._m8;
            }
            else
            {
                float4 _15619;
                do
                {
                    if ((_1024._m14 & 2048) == 2048)
                    {
                        _15619 = mix(_1168.sample(_1168Smplr, _3444._m6), _1172.sample(_1172Smplr, _3444._m6), float4(_1024._m21));
                        break;
                    }
                    _15619 = _1168.sample(_1168Smplr, _3444._m6);
                    break;
                } while(false);
                _15622 = _15619 * _3444._m8;
            }
            float4 _15625;
            if (_332._m26 == 2)
            {
                float3 _15623;
                do
                {
                    int3 _8790 = clamp(int3(floor(((_3444._m0 - _332._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_332._m5._m3.xyz) - int3(1));
                    int _8817 = (((((_8790.z * int(_332._m5._m3.y)) + _8790.y) * int(_332._m5._m3.x)) + _8790.x) * 2) + 1;
                    if (_1376._m0[_8817] < 3)
                    {
                        _15623 = float3(0.0, 0.20000000298023223876953125, 1.0);
                        break;
                    }
                    else
                    {
                        if (_1376._m0[_8817] < 6)
                        {
                            _15623 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                            break;
                        }
                        else
                        {
                            if (_1376._m0[_8817] < 9)
                            {
                                _15623 = float3(1.0, 0.60000002384185791015625, 0.0);
                                break;
                            }
                        }
                    }
                    _15623 = float3(1.0, 0.100000001490116119384765625, 0.0);
                    break;
                } while(false);
                float3 _8739 = _15623 * (0.5 + dot(_15622.xyz, float3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625)));
                float4 _15319 = _15622;
                _15319.x = _8739.x;
                _15319.y = _8739.y;
                _15319.z = _8739.z;
                _15625 = _15319;
            }
            else
            {
                _15625 = _15622;
            }
            out.m_3438 = _15625;
            if ((_1024._m14 & 65536) == 65536)
            {
                float _8854 = fast::clamp((_3454 - _332._m17) * 0.0078125, 0.0, 1.0);
                float3 _15801;
                float3 _15802;
                float3 _15807;
                if (_8854 < 1.0)
                {
                    float4 _15728;
                    float3 _15729;
                    if ((_1024._m14 & 131072) == 131072)
                    {
                        _15729 = fast::normalize(_3444._m3);
                        _15728 = float4(_15625.xyz, powr(1.0 + _1024._m11, 4.0));
                    }
                    else
                    {
                        float3 _8986 = float3(_3444._m6, 1.0);
                        float4 _8987 = _999.sample(_999Smplr, _8986.xy, uint(rint(_8986.z)));
                        float3 _8997 = float3(_1024._m9, _1024._m9, 1.0);
                        float3 _9022 = float3(_3444._m6, 2.0);
                        float4 _9023 = _999.sample(_999Smplr, _9022.xy, uint(rint(_9022.z)));
                        float3 _9028 = _9023.xyz * _1024._m10;
                        float4 _15325;
                        _15325.x = _9028.x;
                        _15325.y = _9028.y;
                        _15325.z = _9028.z;
                        float2 _9055;
                        _9055.x = _999.calculate_clamped_lod(_999Smplr, _3444._m6);
                        _9055.y = _999.calculate_unclamped_lod(_999Smplr, _3444._m6);
                        float _9077 = powr(1.0 + (_1024._m11 * _9023.w), 4.0);
                        float4 _15727;
                        if ((_1024._m7 & 65536) != int(0u))
                        {
                            float3 _9095 = _15325.xyz * powr((_9077 + 8.0) / (powr(1.0 + _1024._m11, 4.0) + 8.0), 0.4545454680919647216796875);
                            float4 _15332;
                            _15332.x = _9095.x;
                            _15332.y = _9095.y;
                            _15332.z = _9095.z;
                            _15727 = _15332;
                        }
                        else
                        {
                            _15727 = _15325;
                        }
                        float4 _15338 = _15727;
                        _15338.w = _9077 * fast::min(1.0 / (1.0 + (_9077 * ((1.0 / fast::clamp(length(((_999.sample(_999Smplr, _8986.xy, uint(rint(_8986.z)), level(0.0)).xyz * 2.0) - float3(1.0)) * _8997), 0.0, 1.0)) - 1.0))), 1.0 / (1.0 + (_9077 * ((1.0 / fast::clamp(length(((_999.sample(_999Smplr, _8986.xy, uint(rint(_8986.z)), level(fast::max(1.0, _9055.x))).xyz * 2.0) - float3(1.0)) * _8997), 0.0, 1.0)) - 1.0))));
                        _15729 = fast::normalize(float3x3(_3444._m4, _3444._m5, _3444._m3) * (((_8987.xyz * 2.0) - float3(1.0)) * _8997));
                        _15728 = _15338;
                    }
                    float3 _9154 = powr(fast::max(_15728.xyz, float3(0.0)), float3(2.2000000476837158203125));
                    float4 _15340;
                    _15340.x = _9154.x;
                    _15340.y = _9154.y;
                    _15340.z = _9154.z;
                    float _9162 = fract(sin(dot(_3444._m0, float3(12.98980045318603515625, 78.233001708984375, 45.16400146484375))) * 43758.546875) * 6.28318500518798828125;
                    float _8866 = sin(_9162);
                    float _8868 = cos(_9162);
                    float3 _9277 = fast::normalize(_3444._m1);
                    float _9298 = 0.5 * _9277.z;
                    float4 _9336 = _1465.sample(_1465Smplr, _3444._m7);
                    float4 _9343 = _1465.sample(_1465Smplr, _3444._m7);
                    float _9308 = fast::max(0.25, _9336.y) * (1.0 - (_9343.x * _332._m16));
                    float3 _15732;
                    _15732 = float3(0.0);
                    for (int _15731 = 0; _15731 < _332._m27; )
                    {
                        float3 _9396 = (_332._m29[_15731]._m1.xyz * _332._m29[_15731]._m1.w) * _332._m13;
                        _15732 += (powr(fast::max(mix(float3(dot(_9396, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _9396, float3(_332._m14)), float3(0.0)), float3(2.2000000476837158203125)) * fast::max(_332._m29[_15731]._m0.z, 0.0));
                        _15731++;
                        continue;
                    }
                    float3 _9331 = (powr(fast::max((powr(float3(2.0) + _894.sample(_894Smplr, _9277, level(6.0)).xyz, float3(2.0)) * float3(_332._m12)) * _9308, float3(0.0)), float3(2.2000000476837158203125)) * mix(0.5, 1.0, 0.5 + _9298)) + (((_15732 * float3(0.1500000059604644775390625, 0.1599999964237213134765625, 0.0900000035762786865234375)) * powr(fast::max(float3(_9308), float3(0.0)), float3(2.2000000476837158203125))) * (0.5 - _9298));
                    float3 _15744;
                    float3 _15747;
                    if (_332._m23 == 0)
                    {
                        int3 _9437 = clamp(int3(floor(((_3444._m0 - _332._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_332._m5._m3.xyz) - int3(1));
                        int _9458 = ((((_9437.z * int(_332._m5._m3.y)) + _9437.y) * int(_332._m5._m3.x)) + _9437.x) * 2;
                        int _9464 = _9458 + 1;
                        float3 _15745;
                        float3 _15748;
                        _15748 = float3(0.0);
                        _15745 = float3(0.0);
                        float3 _16365;
                        float3 _16366;
                        for (int _15733 = 0; _15733 < _1376._m0[_9464]; _15748 = _16366, _15745 = _16365, _15733++)
                        {
                            int _9207 = _1376._m0[_9458] + _15733;
                            do
                            {
                                float3 _9501 = _2839._m1[_1393._m0[_9207]]._m0.xyz - _3444._m0;
                                float _9510 = fast::clamp(1.0 - (length(_9501) / _2839._m1[_1393._m0[_9207]]._m0.w), 0.0, 1.0);
                                if (_9510 <= 0.0)
                                {
                                    _16366 = _15748;
                                    _16365 = _15745;
                                    break;
                                }
                                float3 _9524 = fast::normalize(_332._m2 * float4(_9501, 0.0)).xyz;
                                float _9539 = dot(_9524, _15729);
                                float _16213;
                                if ((((_1024._m7 & 112) != int(0u)) || ((_1024._m7 & 8) != int(0u))) || (_1024._m14 != 0))
                                {
                                    _16213 = abs(_9539);
                                }
                                else
                                {
                                    _16213 = fast::max(0.0, _9539);
                                }
                                if ((_9510 * _16213) <= 0.0)
                                {
                                    _16366 = _15748;
                                    _16365 = _15745;
                                    break;
                                }
                                float3 _9611 = (_2839._m1[_1393._m0[_9207]]._m1.xyz * _2839._m1[_1393._m0[_9207]]._m1.w) * _332._m13;
                                float3 _9624 = powr(fast::max(mix(float3(dot(_9611, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _9611, float3(_332._m14)) * _9510, float3(0.0)), float3(2.2000000476837158203125));
                                float _16271;
                                do
                                {
                                    if (_2839._m1[_1393._m0[_9207]]._m2.x < 0.0)
                                    {
                                        _16271 = 1.0;
                                        break;
                                    }
                                    float2 _9687 = float2(int2(_2187.get_width(), _2187.get_height()));
                                    float2 _9694 = _2839._m1[_1393._m0[_9207]]._m2 / _9687;
                                    float3 _9704 = _3444._m0 - _2839._m1[_1393._m0[_9207]]._m0.xyz;
                                    float _9716 = ((_2839._m1[_1393._m0[_9207]]._m0.w * 3.0) * (length(_9704) / _2839._m1[_1393._m0[_9207]]._m0.w)) * 0.004999999888241291046142578125;
                                    float3 _9738 = (_3444._m0 + ((_3444._m1 * _9716) * (1.0 - fast::max(dot(_3444._m1, fast::normalize(-_9704)), 0.0)))) - _2839._m1[_1393._m0[_9207]]._m0.xyz;
                                    float _9744 = length(_9738) / _2839._m1[_1393._m0[_9207]]._m0.w;
                                    float3 _9875 = abs(_9738);
                                    float _9877 = _9875.x;
                                    float _9879 = _9875.y;
                                    bool _9880 = _9877 >= _9879;
                                    bool _9888;
                                    if (_9880)
                                    {
                                        _9888 = _9877 >= _9875.z;
                                    }
                                    else
                                    {
                                        _9888 = _9880;
                                    }
                                    int _16216;
                                    if (_9888)
                                    {
                                        _16216 = (_9738.x > 0.0) ? 0 : 1;
                                    }
                                    else
                                    {
                                        bool _9914 = _9879 >= _9877;
                                        bool _9922;
                                        if (_9914)
                                        {
                                            _9922 = _9879 >= _9875.z;
                                        }
                                        else
                                        {
                                            _9922 = _9914;
                                        }
                                        int _16218;
                                        if (_9922)
                                        {
                                            _16218 = (_9738.y > 0.0) ? 2 : 3;
                                        }
                                        else
                                        {
                                            _16218 = (_9738.z > 0.0) ? 4 : 5;
                                        }
                                        _16216 = _16218;
                                    }
                                    float3 _16221;
                                    float3 _16226;
                                    if (_16216 == 0)
                                    {
                                        _16226 = float3(0.0, -1.0, 0.0);
                                        _16221 = float3(0.0, 0.0, -1.0);
                                    }
                                    else
                                    {
                                        float3 _16222;
                                        float3 _16227;
                                        if (_16216 == 1)
                                        {
                                            _16227 = float3(0.0, -1.0, 0.0);
                                            _16222 = float3(0.0, 0.0, 1.0);
                                        }
                                        else
                                        {
                                            float3 _16223;
                                            float3 _16228;
                                            if (_16216 == 2)
                                            {
                                                _16228 = float3(0.0, 0.0, 1.0);
                                                _16223 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                bool _9986 = _16216 == 3;
                                                float3 _16224;
                                                if (_9986)
                                                {
                                                    _16224 = float3(1.0, 0.0, 0.0);
                                                }
                                                else
                                                {
                                                    _16224 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_16216 == 4));
                                                }
                                                _16228 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_9986));
                                                _16223 = _16224;
                                            }
                                            _16227 = _16228;
                                            _16222 = _16223;
                                        }
                                        _16226 = _16227;
                                        _16221 = _16222;
                                    }
                                    float2 _9756 = float2(0.5) / _9687;
                                    float2 _9759 = _9694 + _9756;
                                    float2 _9765 = (_9694 + float2(0.03125)) - _9756;
                                    float _9772 = _9510 * fast::clamp(1.0 - (_3454 * 0.00048828125), 0.0, 1.0);
                                    int _16231;
                                    if (_9772 > 0.300000011920928955078125)
                                    {
                                        _16231 = 1;
                                    }
                                    else
                                    {
                                        _16231 = (_9772 > 0.100000001490116119384765625) ? 2 : 4;
                                    }
                                    int _9785 = max(1, (_332._m18 / _16231));
                                    float _16233;
                                    _16233 = 0.0;
                                    float _9859;
                                    for (int _16232 = 0; _16232 < _9785; _16233 = _9859, _16232++)
                                    {
                                        float3 _9831 = _9738 + (((_16221 * ((_8868 * _2454[_16232].x) - (_8866 * _2454[_16232].y))) - (_16226 * ((_8866 * _2454[_16232].x) + (_8868 * _2454[_16232].y)))) * _9716);
                                        float3 _10003 = abs(_9831);
                                        float _10005 = _10003.x;
                                        float _10007 = _10003.y;
                                        bool _10008 = _10005 >= _10007;
                                        bool _10016;
                                        if (_10008)
                                        {
                                            _10016 = _10005 >= _10003.z;
                                        }
                                        else
                                        {
                                            _10016 = _10008;
                                        }
                                        float _16234;
                                        float _16239;
                                        float _16244;
                                        int _16249;
                                        if (_10016)
                                        {
                                            bool _10022 = _9831.x > 0.0;
                                            float _16235;
                                            if (_10022)
                                            {
                                                _16235 = -_9831.z;
                                            }
                                            else
                                            {
                                                _16235 = _9831.z;
                                            }
                                            _16249 = _10022 ? 0 : 1;
                                            _16244 = _10005;
                                            _16239 = -_9831.y;
                                            _16234 = _16235;
                                        }
                                        else
                                        {
                                            bool _10042 = _10007 >= _10005;
                                            bool _10050;
                                            if (_10042)
                                            {
                                                _10050 = _10007 >= _10003.z;
                                            }
                                            else
                                            {
                                                _10050 = _10042;
                                            }
                                            float _16236;
                                            float _16241;
                                            float _16246;
                                            int _16251;
                                            if (_10050)
                                            {
                                                bool _10056 = _9831.y > 0.0;
                                                float _16242;
                                                if (_10056)
                                                {
                                                    _16242 = _9831.z;
                                                }
                                                else
                                                {
                                                    _16242 = -_9831.z;
                                                }
                                                _16251 = _10056 ? 2 : 3;
                                                _16246 = _10007;
                                                _16241 = _16242;
                                                _16236 = _9831.x;
                                            }
                                            else
                                            {
                                                bool _10074 = _9831.z > 0.0;
                                                float _16238;
                                                if (_10074)
                                                {
                                                    _16238 = _9831.x;
                                                }
                                                else
                                                {
                                                    _16238 = -_9831.x;
                                                }
                                                _16251 = _10074 ? 4 : 5;
                                                _16246 = _10003.z;
                                                _16241 = -_9831.y;
                                                _16236 = _16238;
                                            }
                                            _16249 = _16251;
                                            _16244 = _16246;
                                            _16239 = _16241;
                                            _16234 = _16236;
                                        }
                                        float2 _10099 = (float2(_16234, _16239) / float2(2.0 * _16244)) + float2(0.5);
                                        _10099.y = 1.0 - _10099.y;
                                        float3 _9855 = float3(fast::clamp(_9694 + (_10099 * float2(0.03125)), _9759, _9765), _9744);
                                        float _16254;
                                        do
                                        {
                                            if (_16249 == 0)
                                            {
                                                _16254 = _2187.sample_compare(_2187Smplr, _9855.xy, _9744);
                                                break;
                                            }
                                            else
                                            {
                                                if (_16249 == 1)
                                                {
                                                    _16254 = _2198.sample_compare(_2198Smplr, _9855.xy, _9744);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_16249 == 2)
                                                    {
                                                        _16254 = _2209.sample_compare(_2209Smplr, _9855.xy, _9744);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_16249 == 3)
                                                        {
                                                            _16254 = _2220.sample_compare(_2220Smplr, _9855.xy, _9744);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            if (_16249 == 4)
                                                            {
                                                                _16254 = _2231.sample_compare(_2231Smplr, _9855.xy, _9744);
                                                                break;
                                                            }
                                                            else
                                                            {
                                                                _16254 = _2238.sample_compare(_2238Smplr, _9855.xy, _9744);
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
                                        _9859 = _16233 + _16254;
                                    }
                                    _16271 = _16233 / float(_9785);
                                    break;
                                } while(false);
                                if (_16271 <= 0.0)
                                {
                                    _16366 = _15748;
                                    _16365 = _15745;
                                    break;
                                }
                                _16366 = _15748 + ((_9624 * _16213) * _16271);
                                _16365 = _15745 + (((_9624 * _16271) * _15340.xyz) * powr(fast::max(0.0, dot(fast::normalize(_9524 + _3449), _15729)), _15728.w));
                                break;
                            } while(false);
                        }
                        _15747 = _15748;
                        _15744 = _15745;
                    }
                    else
                    {
                        _15747 = float3(0.0);
                        _15744 = float3(0.0);
                    }
                    float3 _15743;
                    float3 _15746;
                    _15746 = _15747;
                    _15743 = _15744;
                    spvUnsafeArray<uint4, 4> _9175;
                    float3 _17100;
                    float3 _17101;
                    for (int _15734 = 0; _15734 < _2869._m0; _15746 = _17101, _15743 = _17100, _15734++)
                    {
                        _9175[0] = _2876._m0[0u];
                        _9175[1] = _2876._m0[1u];
                        _9175[2] = _2876._m0[2u];
                        _9175[3] = _2876._m0[3u];
                        if ((_9175[_15734 >> 7][(_15734 >> 5) & 3] & (1u << uint(_15734 & 31))) != 0u)
                        {
                            float3 _16185;
                            float3 _16186;
                            do
                            {
                                float3 _10225 = _2869._m1[_15734]._m0.xyz - _3444._m0;
                                float _10234 = fast::clamp(1.0 - (length(_10225) / _2869._m1[_15734]._m0.w), 0.0, 1.0);
                                if (_10234 <= 0.0)
                                {
                                    _16186 = _15746;
                                    _16185 = _15743;
                                    break;
                                }
                                float3 _10248 = fast::normalize(_332._m2 * float4(_10225, 0.0)).xyz;
                                float _10263 = dot(_10248, _15729);
                                float _16033;
                                if ((((_1024._m7 & 112) != int(0u)) || ((_1024._m7 & 8) != int(0u))) || (_1024._m14 != 0))
                                {
                                    _16033 = abs(_10263);
                                }
                                else
                                {
                                    _16033 = fast::max(0.0, _10263);
                                }
                                if ((_10234 * _16033) <= 0.0)
                                {
                                    _16186 = _15746;
                                    _16185 = _15743;
                                    break;
                                }
                                float3 _10335 = (_2869._m1[_15734]._m1.xyz * _2869._m1[_15734]._m1.w) * _332._m13;
                                float3 _10348 = powr(fast::max(mix(float3(dot(_10335, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _10335, float3(_332._m14)) * _10234, float3(0.0)), float3(2.2000000476837158203125));
                                float _16091;
                                do
                                {
                                    if (_2869._m1[_15734]._m2.x < 0.0)
                                    {
                                        _16091 = 1.0;
                                        break;
                                    }
                                    float2 _10411 = float2(int2(_2187.get_width(), _2187.get_height()));
                                    float2 _10418 = _2869._m1[_15734]._m2 / _10411;
                                    float3 _10428 = _3444._m0 - _2869._m1[_15734]._m0.xyz;
                                    float _10440 = ((_2869._m1[_15734]._m0.w * 3.0) * (length(_10428) / _2869._m1[_15734]._m0.w)) * 0.004999999888241291046142578125;
                                    float3 _10462 = (_3444._m0 + ((_3444._m1 * _10440) * (1.0 - fast::max(dot(_3444._m1, fast::normalize(-_10428)), 0.0)))) - _2869._m1[_15734]._m0.xyz;
                                    float _10468 = length(_10462) / _2869._m1[_15734]._m0.w;
                                    float3 _10599 = abs(_10462);
                                    float _10601 = _10599.x;
                                    float _10603 = _10599.y;
                                    bool _10604 = _10601 >= _10603;
                                    bool _10612;
                                    if (_10604)
                                    {
                                        _10612 = _10601 >= _10599.z;
                                    }
                                    else
                                    {
                                        _10612 = _10604;
                                    }
                                    int _16036;
                                    if (_10612)
                                    {
                                        _16036 = (_10462.x > 0.0) ? 0 : 1;
                                    }
                                    else
                                    {
                                        bool _10638 = _10603 >= _10601;
                                        bool _10646;
                                        if (_10638)
                                        {
                                            _10646 = _10603 >= _10599.z;
                                        }
                                        else
                                        {
                                            _10646 = _10638;
                                        }
                                        int _16038;
                                        if (_10646)
                                        {
                                            _16038 = (_10462.y > 0.0) ? 2 : 3;
                                        }
                                        else
                                        {
                                            _16038 = (_10462.z > 0.0) ? 4 : 5;
                                        }
                                        _16036 = _16038;
                                    }
                                    float3 _16041;
                                    float3 _16046;
                                    if (_16036 == 0)
                                    {
                                        _16046 = float3(0.0, -1.0, 0.0);
                                        _16041 = float3(0.0, 0.0, -1.0);
                                    }
                                    else
                                    {
                                        float3 _16042;
                                        float3 _16047;
                                        if (_16036 == 1)
                                        {
                                            _16047 = float3(0.0, -1.0, 0.0);
                                            _16042 = float3(0.0, 0.0, 1.0);
                                        }
                                        else
                                        {
                                            float3 _16043;
                                            float3 _16048;
                                            if (_16036 == 2)
                                            {
                                                _16048 = float3(0.0, 0.0, 1.0);
                                                _16043 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                bool _10710 = _16036 == 3;
                                                float3 _16044;
                                                if (_10710)
                                                {
                                                    _16044 = float3(1.0, 0.0, 0.0);
                                                }
                                                else
                                                {
                                                    _16044 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_16036 == 4));
                                                }
                                                _16048 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_10710));
                                                _16043 = _16044;
                                            }
                                            _16047 = _16048;
                                            _16042 = _16043;
                                        }
                                        _16046 = _16047;
                                        _16041 = _16042;
                                    }
                                    float2 _10480 = float2(0.5) / _10411;
                                    float2 _10483 = _10418 + _10480;
                                    float2 _10489 = (_10418 + float2(0.03125)) - _10480;
                                    float _10496 = _10234 * fast::clamp(1.0 - (_3454 * 0.00048828125), 0.0, 1.0);
                                    int _16051;
                                    if (_10496 > 0.300000011920928955078125)
                                    {
                                        _16051 = 1;
                                    }
                                    else
                                    {
                                        _16051 = (_10496 > 0.100000001490116119384765625) ? 2 : 4;
                                    }
                                    int _10509 = max(1, (_332._m18 / _16051));
                                    float _16053;
                                    _16053 = 0.0;
                                    float _10583;
                                    for (int _16052 = 0; _16052 < _10509; _16053 = _10583, _16052++)
                                    {
                                        float3 _10555 = _10462 + (((_16041 * ((_8868 * _2454[_16052].x) - (_8866 * _2454[_16052].y))) - (_16046 * ((_8866 * _2454[_16052].x) + (_8868 * _2454[_16052].y)))) * _10440);
                                        float3 _10727 = abs(_10555);
                                        float _10729 = _10727.x;
                                        float _10731 = _10727.y;
                                        bool _10732 = _10729 >= _10731;
                                        bool _10740;
                                        if (_10732)
                                        {
                                            _10740 = _10729 >= _10727.z;
                                        }
                                        else
                                        {
                                            _10740 = _10732;
                                        }
                                        float _16054;
                                        float _16059;
                                        float _16064;
                                        int _16069;
                                        if (_10740)
                                        {
                                            bool _10746 = _10555.x > 0.0;
                                            float _16055;
                                            if (_10746)
                                            {
                                                _16055 = -_10555.z;
                                            }
                                            else
                                            {
                                                _16055 = _10555.z;
                                            }
                                            _16069 = _10746 ? 0 : 1;
                                            _16064 = _10729;
                                            _16059 = -_10555.y;
                                            _16054 = _16055;
                                        }
                                        else
                                        {
                                            bool _10766 = _10731 >= _10729;
                                            bool _10774;
                                            if (_10766)
                                            {
                                                _10774 = _10731 >= _10727.z;
                                            }
                                            else
                                            {
                                                _10774 = _10766;
                                            }
                                            float _16056;
                                            float _16061;
                                            float _16066;
                                            int _16071;
                                            if (_10774)
                                            {
                                                bool _10780 = _10555.y > 0.0;
                                                float _16062;
                                                if (_10780)
                                                {
                                                    _16062 = _10555.z;
                                                }
                                                else
                                                {
                                                    _16062 = -_10555.z;
                                                }
                                                _16071 = _10780 ? 2 : 3;
                                                _16066 = _10731;
                                                _16061 = _16062;
                                                _16056 = _10555.x;
                                            }
                                            else
                                            {
                                                bool _10798 = _10555.z > 0.0;
                                                float _16058;
                                                if (_10798)
                                                {
                                                    _16058 = _10555.x;
                                                }
                                                else
                                                {
                                                    _16058 = -_10555.x;
                                                }
                                                _16071 = _10798 ? 4 : 5;
                                                _16066 = _10727.z;
                                                _16061 = -_10555.y;
                                                _16056 = _16058;
                                            }
                                            _16069 = _16071;
                                            _16064 = _16066;
                                            _16059 = _16061;
                                            _16054 = _16056;
                                        }
                                        float2 _10823 = (float2(_16054, _16059) / float2(2.0 * _16064)) + float2(0.5);
                                        _10823.y = 1.0 - _10823.y;
                                        float3 _10579 = float3(fast::clamp(_10418 + (_10823 * float2(0.03125)), _10483, _10489), _10468);
                                        float _16074;
                                        do
                                        {
                                            if (_16069 == 0)
                                            {
                                                _16074 = _2187.sample_compare(_2187Smplr, _10579.xy, _10468);
                                                break;
                                            }
                                            else
                                            {
                                                if (_16069 == 1)
                                                {
                                                    _16074 = _2198.sample_compare(_2198Smplr, _10579.xy, _10468);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_16069 == 2)
                                                    {
                                                        _16074 = _2209.sample_compare(_2209Smplr, _10579.xy, _10468);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_16069 == 3)
                                                        {
                                                            _16074 = _2220.sample_compare(_2220Smplr, _10579.xy, _10468);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            if (_16069 == 4)
                                                            {
                                                                _16074 = _2231.sample_compare(_2231Smplr, _10579.xy, _10468);
                                                                break;
                                                            }
                                                            else
                                                            {
                                                                _16074 = _2238.sample_compare(_2238Smplr, _10579.xy, _10468);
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
                                        _10583 = _16053 + _16074;
                                    }
                                    _16091 = _16053 / float(_10509);
                                    break;
                                } while(false);
                                if (_16091 <= 0.0)
                                {
                                    _16186 = _15746;
                                    _16185 = _15743;
                                    break;
                                }
                                _16186 = _15746 + ((_10348 * _16033) * _16091);
                                _16185 = _15743 + (((_10348 * _16091) * _15340.xyz) * powr(fast::max(0.0, dot(fast::normalize(_10248 + _3449), _15729)), _15728.w));
                                break;
                            } while(false);
                            _17101 = _16186;
                            _17100 = _16185;
                        }
                        else
                        {
                            _17101 = _15746;
                            _17100 = _15743;
                        }
                    }
                    float3 _15797;
                    do
                    {
                        float4 _10999 = _1450.sample(_1450Smplr, _3444._m7);
                        float3 _11007 = ((_10999.xyz * 2.0) - float3(1.0)) * _332._m15;
                        float _10925 = length(_11007);
                        if (_10925 == 0.0)
                        {
                            _15797 = _15746;
                            break;
                        }
                        float _10951 = _10925 * ((dot(_3444._m3, fast::normalize(float3x3(_332._m2[0].xyz, _332._m2[1].xyz, _332._m2[2].xyz) * _11007)) < (-0.25)) ? 0.25 : 1.0);
                        if (_10951 == 0.0)
                        {
                            _15797 = _15746;
                            break;
                        }
                        float3 _10967 = (_3444._m0 * 0.0500000007450580596923828125) + float3(float(_332._m11) * 0.0005000000237487256526947021484375);
                        float3 _11022 = floor(_10967);
                        float3 _11025 = _10967 - _11022;
                        float3 _11033 = (_11025 * _11025) * (float3(3.0) - (_11025 * 2.0));
                        float3 _11107 = fract(_11022 * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11116 = _11107 + float3(dot(_11107, _11107.yxz + float3(19.1900005340576171875)));
                        float _11118 = _11116.x;
                        float _11120 = _11116.y;
                        float _11123 = _11116.z;
                        float3 _11150 = fract((_11022 + float3(1.0, 0.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11159 = _11150 + float3(dot(_11150, _11150.yxz + float3(19.1900005340576171875)));
                        float _11161 = _11159.x;
                        float _11163 = _11159.y;
                        float _11166 = _11159.z;
                        float _11047 = _11033.x;
                        float3 _11193 = fract((_11022 + float3(0.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11202 = _11193 + float3(dot(_11193, _11193.yxz + float3(19.1900005340576171875)));
                        float _11204 = _11202.x;
                        float _11206 = _11202.y;
                        float _11209 = _11202.z;
                        float3 _11236 = fract((_11022 + float3(1.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11245 = _11236 + float3(dot(_11236, _11236.yxz + float3(19.1900005340576171875)));
                        float _11247 = _11245.x;
                        float _11249 = _11245.y;
                        float _11252 = _11245.z;
                        float _11065 = _11033.z;
                        float3 _11279 = fract((_11022 + float3(0.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11288 = _11279 + float3(dot(_11279, _11279.yxz + float3(19.1900005340576171875)));
                        float _11290 = _11288.x;
                        float _11292 = _11288.y;
                        float _11295 = _11288.z;
                        float3 _11322 = fract((_11022 + float3(1.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11331 = _11322 + float3(dot(_11322, _11322.yxz + float3(19.1900005340576171875)));
                        float _11333 = _11331.x;
                        float _11335 = _11331.y;
                        float _11338 = _11331.z;
                        float3 _11365 = fract((_11022 + float3(0.0, 1.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11374 = _11365 + float3(dot(_11365, _11365.yxz + float3(19.1900005340576171875)));
                        float _11376 = _11374.x;
                        float _11378 = _11374.y;
                        float _11381 = _11374.z;
                        float3 _11408 = fract((_11022 + float3(1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11417 = _11408 + float3(dot(_11408, _11408.yxz + float3(19.1900005340576171875)));
                        float _11419 = _11417.x;
                        float _11421 = _11417.y;
                        float _11424 = _11417.z;
                        float _11102 = mix(mix(mix(dot(_11025, float3(-1.0) + (fract(float3((_11118 + _11120) * _11123, (_11118 + _11123) * _11120, (_11120 + _11123) * _11118)) * 2.0)), dot(_11025 - float3(1.0, 0.0, 0.0), float3(-1.0) + (fract(float3((_11161 + _11163) * _11166, (_11161 + _11166) * _11163, (_11163 + _11166) * _11161)) * 2.0)), _11047), mix(dot(_11025 - float3(0.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_11204 + _11206) * _11209, (_11204 + _11209) * _11206, (_11206 + _11209) * _11204)) * 2.0)), dot(_11025 - float3(1.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_11247 + _11249) * _11252, (_11247 + _11252) * _11249, (_11249 + _11252) * _11247)) * 2.0)), _11047), _11065), mix(mix(dot(_11025 - float3(0.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_11290 + _11292) * _11295, (_11290 + _11295) * _11292, (_11292 + _11295) * _11290)) * 2.0)), dot(_11025 - float3(1.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_11333 + _11335) * _11338, (_11333 + _11338) * _11335, (_11335 + _11338) * _11333)) * 2.0)), _11047), mix(dot(_11025 - float3(0.0, 1.0, 1.0), float3(-1.0) + (fract(float3((_11376 + _11378) * _11381, (_11376 + _11381) * _11378, (_11378 + _11381) * _11376)) * 2.0)), dot(_11025 - float3(1.0), float3(-1.0) + (fract(float3((_11419 + _11421) * _11424, (_11419 + _11424) * _11421, (_11421 + _11424) * _11419)) * 2.0)), _11047), _11065), _11033.y);
                        _15797 = _15746 + fast::max(float3(0.0), ((_9331 + _15746) * _10951) * fast::clamp(powr(1.019999980926513671875 - abs(_11102), 5.0), 0.0, 1.0));
                        break;
                    } while(false);
                    bool _11469 = (_1024._m7 & 112) != int(0u);
                    bool _11473 = (_1024._m7 & 8) != int(0u);
                    bool _11476 = _1024._m14 != 0;
                    float3 _15799;
                    float3 _15800;
                    _15800 = _15797;
                    _15799 = _15743;
                    float3 _17114;
                    float3 _17115;
                    float _17260;
                    float _15947;
                    for (int _15798 = 0; _15798 < _332._m27; _15947 = _17260, _15800 = _17115, _15799 = _17114, _15798++)
                    {
                        float3 _11496 = fast::normalize(_332._m2 * float4(_332._m29[_15798]._m0.xyz, 0.0)).xyz;
                        float _11500 = dot(_11496, _15729);
                        float _15915;
                        if ((_11469 || _11473) || _11476)
                        {
                            _15915 = abs(_11500);
                        }
                        else
                        {
                            _15915 = fast::max(0.0, _11500);
                        }
                        if (_15915 <= 0.0)
                        {
                            _17260 = _15947;
                            _17115 = _15800;
                            _17114 = _15799;
                            continue;
                        }
                        float _15962;
                        if (_332._m29[_15798]._m5 > 0.0)
                        {
                            float _11615 = mix(1.0, _1642.sample(_1642Smplr, (((_3444._m0.xy + (_332._m41.xy * (_332._m41.z - _3444._m0.z))) - _332._m40.xy) * _332._m40.zw), level(0.0)).x, _332._m29[_15798]._m5 * fast::clamp(1.0 - ((_3444._m0.z - _332._m41.z) * _332._m41.w), 0.0, 1.0));
                            if (_11615 <= 0.0)
                            {
                                _17260 = _15947;
                                _17115 = _15800;
                                _17114 = _15799;
                                continue;
                            }
                            _15962 = _11615;
                        }
                        else
                        {
                            _15962 = 1.0;
                        }
                        float _15942;
                        do
                        {
                            if (_332._m29[_15798]._m3 == 0)
                            {
                                _15942 = 1.0;
                                break;
                            }
                            float2 _11667 = float2(1.0) / float2(int3(_1757.get_width(), _1757.get_height(), _1757.get_array_size()).xy);
                            bool _15934;
                            float _15943;
                            int _15918 = 0;
                            for (;;)
                            {
                                if (_15918 < _332._m29[_15798]._m3)
                                {
                                    int _11750 = _15918 / 4;
                                    int _11752 = spvSMod(_15918, 4);
                                    float4 _11768 = _332._m29[_15798]._m7[_15918] * float4(_3444._m0 + (_9277 * _332._m29[_15798]._m2[_11750][_11752]), 1.0);
                                    float _11771 = _11768.x * 0.5;
                                    float _11772 = _11771 + 0.5;
                                    float _11775 = _11768.y * 0.5;
                                    float _11776 = 0.5 - _11775;
                                    float _11778 = _11768.z;
                                    float3 _11779 = float3(_11772, _11776, _11778);
                                    float _11795 = _11667.x * 2.0;
                                    float _11796 = fast::min(fast::min(_11772, _11776), fast::min(0.5 - _11771, _11775 + 0.5)) - _11795;
                                    if ((isunordered(_11796, 0.0) || _11796 < 0.0))
                                    {
                                        _15918++;
                                        continue;
                                    }
                                    float _11844 = float(_332._m29[_15798]._m4 + _15918);
                                    int _15919;
                                    float _15920;
                                    _15920 = 0.0;
                                    _15919 = -1;
                                    float _15941;
                                    for (; _15919 <= 1; _15920 = _15941, _15919++)
                                    {
                                        _15941 = _15920;
                                        for (int _15939 = -1; _15939 <= 1; )
                                        {
                                            float4 _11871 = float4(_11779.xy + (float2(float(_15919), float(_15939)) * _11667), _11844, _11778);
                                            _15941 += _1757.sample_compare(_1757Smplr, _11871.xy, uint(rint(_11871.z)), _11778);
                                            _15939++;
                                            continue;
                                        }
                                    }
                                    float _11885 = _15920 * 0.111111111938953399658203125;
                                    int _11816 = _15918 + 1;
                                    bool _11822 = _332._m29[_15798]._m6 > 0.0;
                                    float _15921;
                                    if ((_11816 == _332._m29[_15798]._m3) && _11822)
                                    {
                                        _15921 = mix(1.0, _11885, fast::clamp(_11796 / _332._m29[_15798]._m6, 0.0, 1.0));
                                    }
                                    else
                                    {
                                        _15921 = _11885;
                                    }
                                    float _11692 = _11796 * 10.0;
                                    bool _11694 = _11692 < 1.0;
                                    bool _11701;
                                    if (_11694)
                                    {
                                        _11701 = _11816 < _332._m29[_15798]._m3;
                                    }
                                    else
                                    {
                                        _11701 = _11694;
                                    }
                                    float _15931;
                                    if (_11701)
                                    {
                                        float4 _11910 = _332._m29[_15798]._m7[_11816] * float4(_3444._m0 + (_9277 * _332._m29[_15798]._m2[_11816 / 4][spvSMod(_11816, 4)]), 1.0);
                                        float _11913 = _11910.x * 0.5;
                                        float _11914 = _11913 + 0.5;
                                        float _11917 = _11910.y * 0.5;
                                        float _11918 = 0.5 - _11917;
                                        float _11920 = _11910.z;
                                        float3 _11921 = float3(_11914, _11918, _11920);
                                        float _11938 = fast::min(fast::min(_11914, _11918), fast::min(0.5 - _11913, _11917 + 0.5)) - _11795;
                                        float _15932;
                                        if (_11938 >= 0.0)
                                        {
                                            float _11986 = float(_332._m29[_15798]._m4 + _11816);
                                            int _15926;
                                            float _15927;
                                            _15927 = 0.0;
                                            _15926 = -1;
                                            float _15938;
                                            for (; _15926 <= 1; _15927 = _15938, _15926++)
                                            {
                                                _15938 = _15927;
                                                for (int _15936 = -1; _15936 <= 1; )
                                                {
                                                    float4 _12013 = float4(_11921.xy + (float2(float(_15926), float(_15936)) * _11667), _11986, _11920);
                                                    _15938 += _1757.sample_compare(_1757Smplr, _12013.xy, uint(rint(_12013.z)), _11920);
                                                    _15936++;
                                                    continue;
                                                }
                                            }
                                            float _12027 = _15927 * 0.111111111938953399658203125;
                                            float _15928;
                                            if (((_15918 + 2) == _332._m29[_15798]._m3) && _11822)
                                            {
                                                _15928 = mix(1.0, _12027, fast::clamp(_11938 / _332._m29[_15798]._m6, 0.0, 1.0));
                                            }
                                            else
                                            {
                                                _15928 = _12027;
                                            }
                                            _15932 = mix(_15928, _15921, _11692);
                                        }
                                        else
                                        {
                                            float _15933;
                                            if (_11822)
                                            {
                                                _15933 = mix(1.0, _15921, _11692);
                                            }
                                            else
                                            {
                                                _15933 = _15921;
                                            }
                                            _15932 = _15933;
                                        }
                                        _15931 = _15932;
                                    }
                                    else
                                    {
                                        _15931 = _15921;
                                    }
                                    _15943 = _15931;
                                    _15934 = true;
                                    break;
                                }
                                else
                                {
                                    _15943 = _15947;
                                    _15934 = false;
                                    break;
                                }
                            }
                            if (_15934)
                            {
                                _15942 = _15943;
                                break;
                            }
                            _15942 = 1.0;
                            break;
                        } while(false);
                        float _11542 = _15962 * _15942;
                        if (_11542 <= 0.0)
                        {
                            _17260 = _15942;
                            _17115 = _15800;
                            _17114 = _15799;
                            continue;
                        }
                        float3 _12047 = (_332._m29[_15798]._m1.xyz * _332._m29[_15798]._m1.w) * _332._m13;
                        float3 _12060 = powr(fast::max(mix(float3(dot(_12047, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _12047, float3(_332._m14)), float3(0.0)), float3(2.2000000476837158203125));
                        _17260 = _15942;
                        _17115 = _15800 + ((_12060 * _15915) * _11542);
                        _17114 = _15799 + (((_12060 * _11542) * _15340.xyz) * powr(fast::max(0.0, dot(fast::normalize(_11496 + _3449), _15729)), _15728.w));
                    }
                    _15807 = _15799;
                    _15802 = _15800;
                    _15801 = _9331;
                }
                else
                {
                    _15807 = float3(0.0);
                    _15802 = float3(0.0);
                    _15801 = float3(0.0);
                }
                float3 _15816;
                float3 _15817;
                float3 _15818;
                if (_8854 > 0.0)
                {
                    float3 _8892 = float3(_8854);
                    bool _12112;
                    if (_3464)
                    {
                        _12112 = (_1024._m7 & 120) == 0;
                    }
                    else
                    {
                        _12112 = _3464;
                    }
                    float3 _12115 = fast::normalize(_3444._m1);
                    float3 _15804;
                    _15804 = float3(0.0);
                    float3 _17116;
                    for (int _15803 = 0; _15803 < _332._m27; _15804 = _17116, _15803++)
                    {
                        float _12128 = dot(_332._m29[_15803]._m0.xyz, _12115);
                        float _15893;
                        if (_12112)
                        {
                            _15893 = fast::max(0.0, _12128);
                        }
                        else
                        {
                            _15893 = abs(_12128);
                        }
                        if (_15893 <= 0.0)
                        {
                            _17116 = _15804;
                            continue;
                        }
                        float _15895;
                        if (_332._m29[_15803]._m5 > 0.0)
                        {
                            _15895 = mix(1.0, _1642.sample(_1642Smplr, (((_3444._m0.xy + (_332._m41.xy * (_332._m41.z - _3444._m0.z))) - _332._m40.xy) * _332._m40.zw), level(0.0)).x, _332._m29[_15803]._m5 * fast::clamp(1.0 - ((_3444._m0.z - _332._m41.z) * _332._m41.w), 0.0, 1.0));
                        }
                        else
                        {
                            _15895 = 1.0;
                        }
                        float _15908;
                        if (_15895 > 0.0)
                        {
                            float _15898;
                            do
                            {
                                int _12244 = _332._m29[_15803]._m3 - 1;
                                if (_12244 < 0)
                                {
                                    _15898 = 1.0;
                                    break;
                                }
                                float4 _12325 = _332._m29[_15803]._m7[_12244] * float4(_3444._m0 + (_12115 * _332._m29[_15803]._m2[_12244 / 4][spvSMod(_12244, 4)]), 1.0);
                                float _12328 = _12325.x * 0.5;
                                float _12329 = _12328 + 0.5;
                                float _12332 = _12325.y * 0.5;
                                float _12333 = 0.5 - _12332;
                                float _12335 = _12325.z;
                                float _12353 = fast::min(fast::min(_12329, _12333), fast::min(0.5 - _12328, _12332 + 0.5)) - ((float2(1.0) / float2(int3(_1757.get_width(), _1757.get_height(), _1757.get_array_size()).xy)).x * 2.0);
                                if ((isunordered(_12353, 0.0) || _12353 < 0.0))
                                {
                                    _15898 = 1.0;
                                    break;
                                }
                                float4 _12280 = float4(_12329, _12333, float(_332._m29[_15803]._m4 + _12244), _12335);
                                float _12282 = _1757.sample_compare(_1757Smplr, _12280.xy, uint(rint(_12280.z)), _12335);
                                float _15897;
                                if (_332._m29[_15803]._m6 > 0.0)
                                {
                                    _15897 = mix(1.0, _12282, fast::clamp(_12353 / _332._m29[_15803]._m6, 0.0, 1.0));
                                }
                                else
                                {
                                    _15897 = _12282;
                                }
                                _15898 = _15897;
                                break;
                            } while(false);
                            _15908 = _15895 * _15898;
                        }
                        else
                        {
                            _15908 = _15895;
                        }
                        float3 _12375 = (_332._m29[_15803]._m1.xyz * _332._m29[_15803]._m1.w) * _332._m13;
                        _17116 = _15804 + ((powr(fast::max(mix(float3(dot(_12375, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _12375, float3(_332._m14)), float3(0.0)), float3(2.2000000476837158203125)) * _15893) * _15908);
                    }
                    _15818 = mix(_15801, _3444._m9, _8892);
                    _15817 = mix(_15802, _3444._m10 + _15804, _8892);
                    _15816 = _15807 * (1.0 - _8854);
                }
                else
                {
                    _15818 = _15801;
                    _15817 = _15802;
                    _15816 = _15807;
                }
                float4 _3739 = out.m_3438;
                float3 _12409 = powr(fast::max((powr(fast::max(_3739.xyz, float3(0.0)), float3(2.2000000476837158203125)) * mix(float3(1.0), (_15818 * (1.0 - (in.m_3416 * _332._m16))) + _15817, float3(_1024._m19))) + (_15816 * _1024._m19), float3(0.0)), float3(0.4545454680919647216796875));
                out.m_3438.x = _12409.x;
                out.m_3438.y = _12409.y;
                out.m_3438.z = _12409.z;
            }
            if ((_1024._m14 & 262144) == 262144)
            {
                float4 _3765 = out.m_3438;
                float3 _3767 = _3765.xyz + (_15625.xyz * _1024._m20);
                out.m_3438.x = _3767.x;
                out.m_3438.y = _3767.y;
                out.m_3438.z = _3767.z;
            }
            float4 _3775 = out.m_3438;
            float4 _15891;
            do
            {
                float _12537 = _332._m6.w * _332._m34;
                float3 _12611 = transpose(float3x3(_332._m2[0].xyz, _332._m2[1].xyz, _332._m2[2].xyz)) * _332._m2[3].xyz;
                float3 _12612 = -_12611;
                float _12564 = _12612.z;
                float _12568 = fast::min(_12564, _3444._m0.z);
                float _12572 = fast::max(_12564, _3444._m0.z);
                float _12575 = _12572 - _12568;
                float _15868;
                if (_12575 > 1.0)
                {
                    _15868 = ((fast::min(_12572, _332._m35) - fast::min(_12568, _332._m35)) + (_332._m37 * (exp((-fast::max(fast::max(_12568, _332._m35) - _332._m35, 0.0)) / _332._m37) - exp((-fast::max(fast::max(_12572, _332._m35) - _332._m35, 0.0)) / _332._m37)))) / _12575;
                }
                else
                {
                    _15868 = exp((-fast::max((0.5 * (_12568 + _12572)) - _332._m35, 0.0)) / _332._m37);
                }
                float _12551 = _12537 * smoothstep(_332._m7.x, fast::max(_332._m7.y, _332._m7.x + 1.0), _3454 * mix(_15868, 1.0, _332._m36));
                float _15873;
                do
                {
                    if (_332._m6.w <= 0.0)
                    {
                        _15873 = 0.0;
                        break;
                    }
                    float _15869;
                    do
                    {
                        if (_332._m28.y <= 0.0)
                        {
                            _15869 = 0.0;
                            break;
                        }
                        _15869 = smoothstep(_332._m28.x, fast::max(_332._m28.y, _332._m28.x + 1.0), distance(_12612, _3444._m0));
                        break;
                    } while(false);
                    float _15872;
                    do
                    {
                        if (_332._m7.w <= 0.0)
                        {
                            _15872 = 0.0;
                            break;
                        }
                        float _15871;
                        _15871 = 0.0;
                        for (int _15870 = 0; _15870 < 16; )
                        {
                            float2 _12779 = mix(_12612.xy, _3444._m0.xy, float2((float(_15870) + 0.5) * 0.0625));
                            float2 _12790 = fast::min(_12779 - _332._m8.xy, _332._m8.zw - _12779);
                            _15871 += (1.0 - smoothstep(0.0, _332._m7.w, fast::min(_12790.x, _12790.y)));
                            _15870++;
                            continue;
                        }
                        _15872 = 1.0 - exp(-(((_15871 * 0.375) * distance(_12612.xy, _3444._m0.xy)) / _332._m7.w));
                        break;
                    } while(false);
                    _15873 = _332._m6.w * fast::max(_15869, _15872);
                    break;
                } while(false);
                float _15880;
                if ((_1024._m14 & 16777216) == 16777216)
                {
                    _15880 = 1.0 - smoothstep(_1024._m24, _1024._m25, _3454);
                }
                else
                {
                    _15880 = 1.0;
                }
                if ((_1024._m14 & 67108864) == 67108864)
                {
                    float3 _12451 = mix(_3775.xyz, _332._m6.xyz, float3(_12551));
                    float4 _15576;
                    _15576.x = _12451.x;
                    _15576.y = _12451.y;
                    _15576.z = _12451.z;
                    float3 _12830 = fast::normalize(_3444._m0 + _12611);
                    float4 _12864 = _894.sample(_894Smplr, float3(-_12830.x, _12830.yz));
                    float _12887 = fast::max(dot(_12830, _332._m31.xyz), 0.0);
                    float _12891 = 1.0 - abs(_12830.z);
                    float _15886;
                    do
                    {
                        if (_332._m7.z <= 0.0)
                        {
                            _15886 = 0.0;
                            break;
                        }
                        float3 _12946 = fast::normalize(_12830);
                        float _12948 = _12946.z;
                        float _15885;
                        if (_12948 > 0.0)
                        {
                            _15885 = fast::clamp((fast::max(_332._m35 - _12564, 0.0) + (_332._m37 * exp((-fast::max(fast::max(_12564, _332._m35) - _332._m35, 0.0)) / _332._m37))) / (_12948 * _332._m7.y), 0.0, 1.0);
                        }
                        else
                        {
                            _15885 = 1.0;
                        }
                        _15886 = (_12537 * (1.0 - smoothstep(0.0, _332._m7.z, _12948))) * mix(_15885, 1.0, _332._m36);
                        break;
                    } while(false);
                    _15891 = float4(mix(_15576.xyz, mix((_12864.xyz * _332._m30.xyz) + (_332._m33.xyz * ((((((_12887 * _12887) * _12887) * _12887) * _12891) * _12891) + (0.5 * powr(_12887, 64.0)))), _332._m6.xyz, float3(fast::max(_15886, _332._m6.w * _332._m30.w))), float3(_15873)), _3775.w * _15880);
                    break;
                }
                float4 _15892;
                if (_1024._m26 < 0.0)
                {
                    float3 _12488 = mix(_3775.xyz, _332._m6.xyz, float3(_12551));
                    float4 _15598 = _3775;
                    _15598.x = _12488.x;
                    _15598.y = _12488.y;
                    _15598.z = _12488.z;
                    float3 _13031 = fast::normalize(_3444._m0 + _12611);
                    float4 _13065 = _894.sample(_894Smplr, float3(-_13031.x, _13031.yz));
                    float _13088 = fast::max(dot(_13031, _332._m31.xyz), 0.0);
                    float _13092 = 1.0 - abs(_13031.z);
                    float _15882;
                    do
                    {
                        if (_332._m7.z <= 0.0)
                        {
                            _15882 = 0.0;
                            break;
                        }
                        float3 _13147 = fast::normalize(_13031);
                        float _13149 = _13147.z;
                        float _15881;
                        if (_13149 > 0.0)
                        {
                            _15881 = fast::clamp((fast::max(_332._m35 - _12564, 0.0) + (_332._m37 * exp((-fast::max(fast::max(_12564, _332._m35) - _332._m35, 0.0)) / _332._m37))) / (_13149 * _332._m7.y), 0.0, 1.0);
                        }
                        else
                        {
                            _15881 = 1.0;
                        }
                        _15882 = (_12537 * (1.0 - smoothstep(0.0, _332._m7.z, _13149))) * mix(_15881, 1.0, _332._m36);
                        break;
                    } while(false);
                    float3 _12501 = mix(_15598.xyz, mix((_13065.xyz * _332._m30.xyz) + (_332._m33.xyz * ((((((_13088 * _13088) * _13088) * _13088) * _13092) * _13092) + (0.5 * powr(_13088, 64.0)))), _332._m6.xyz, float3(fast::max(_15882, _332._m6.w * _332._m30.w))), float3(_15873));
                    float4 _15611 = _15598;
                    _15611.x = _12501.x;
                    _15611.y = _12501.y;
                    _15611.z = _12501.z;
                    _15892 = _15611;
                }
                else
                {
                    _15892 = mix(float4(_1024._m26, _1024._m26, _1024._m26, _1024._m27), _3775, float4(((1.0 - _12551) * (1.0 - _15873)) * _15880));
                }
                _15891 = _15892;
                break;
            } while(false);
            out.m_3438 = _15891;
        }
        if (_332._m26 == 1)
        {
            float3 _16601;
            do
            {
                int3 _13276 = clamp(int3(floor(((_3444._m0 - _332._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_332._m5._m3.xyz) - int3(1));
                int _13303 = (((((_13276.z * int(_332._m5._m3.y)) + _13276.y) * int(_332._m5._m3.x)) + _13276.x) * 2) + 1;
                if (_1376._m0[_13303] < 3)
                {
                    _16601 = float3(0.0, 0.20000000298023223876953125, 1.0);
                    break;
                }
                else
                {
                    if (_1376._m0[_13303] < 6)
                    {
                        _16601 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                        break;
                    }
                    else
                    {
                        if (_1376._m0[_13303] < 9)
                        {
                            _16601 = float3(1.0, 0.60000002384185791015625, 0.0);
                            break;
                        }
                    }
                }
                _16601 = float3(1.0, 0.100000001490116119384765625, 0.0);
                break;
            } while(false);
            out.m_3438.x = _16601.x;
            out.m_3438.y = _16601.y;
            out.m_3438.z = _16601.z;
        }
        break;
    } while(false);
    return out;
}


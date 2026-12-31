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

struct _258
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

struct _325
{
    float4 _m0;
    float4 _m1;
    float4 _m2;
    float4 _m3;
};

struct _330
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

struct _332
{
    int4 _m0;
    float4x4 _m1;
    float4x4 _m2;
    float4x4 _m3;
    float4x4 _m4;
    _325 _m5;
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
    _330 _m29[2];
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

struct _1024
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

struct _1369
{
    int _m0[1];
};

struct _1386
{
    int _m0[1];
};

struct _2985
{
    float4 _m0;
    float4 _m1;
    float2 _m2;
};

struct _2987
{
    int _m0;
    _2985 _m1[1];
};

struct _3017
{
    int _m0;
    _2985 _m1[1];
};

struct _3024
{
    uint4 _m0[4];
    float _m1;
};

constant float _16200 = {};
constant float3 _16207 = {};
constant float4 _16226 = {};
constant float4 _18200 = {};

constant spvUnsafeArray<float2, 16> _2606 = spvUnsafeArray<float2, 16>({ float2(0.2770744860172271728515625, 0.69514548778533935546875), float2(-0.59327852725982666015625, -0.1203283965587615966796875), float2(0.449474990367889404296875, 0.246909797191619873046875), float2(-0.1460638940334320068359375, -0.5679666996002197265625), float2(0.64004981517791748046875, -0.407194793224334716796875), float2(-0.3631913959980010986328125, 0.79357779026031494140625), float2(0.124885700643062591552734375, -0.897523820400238037109375), float2(-0.7720317840576171875, 0.443845808506011962890625), float2(0.88518059253692626953125, 0.1653372943401336669921875), float2(-0.52380120754241943359375, -0.726029574871063232421875), float2(0.3642682135105133056640625, 0.596805393695831298828125), float2(-0.833170115947723388671875, -0.33283460140228271484375), float2(0.552725970745086669921875, -0.698580920696258544921875), float2(-0.24071229994297027587890625, 0.3153156936168670654296875), float2(0.72694051265716552734375, -0.14306400716304779052734375), float2(-0.64446747303009033203125, 0.64446747303009033203125) });

struct main0_out
{
    float4 m_3565 [[color(0)]];
    float m_3556 [[color(1)]];
};

struct main0_in
{
    float3 m_3571_m0 [[user(locn0)]];
    float3 m_3571_m1 [[user(locn1)]];
    float3 m_3571_m2 [[user(locn2)]];
    float3 m_3571_m3 [[user(locn3)]];
    float3 m_3571_m4 [[user(locn4)]];
    float3 m_3571_m5 [[user(locn5)]];
    float2 m_3571_m6 [[user(locn6)]];
    float3 m_3571_m7 [[user(locn7)]];
    float4 m_3571_m8 [[user(locn8)]];
    float3 m_3571_m9 [[user(locn9)]];
    float3 m_3571_m10 [[user(locn10)]];
    float m_3571_m11 [[user(locn11)]];
    float m_3436 [[user(locn13)]];
};

fragment main0_out main0(main0_in in [[stage_in]], constant _332& _334 [[buffer(0)]], constant _3024& _3026 [[buffer(1)]], constant _1024& _1026 [[buffer(2)]], const device _2987& _2989 [[buffer(3)]], const device _3017& _3019 [[buffer(4)]], const device _1369& _1371 [[buffer(5)]], const device _1386& _1388 [[buffer(6)]], texture2d_array<float> _1001 [[texture(0)]], depth2d<float> _2339 [[texture(1)]], depth2d<float> _2350 [[texture(2)]], depth2d<float> _2361 [[texture(3)]], depth2d<float> _2372 [[texture(4)]], depth2d<float> _2383 [[texture(5)]], depth2d<float> _2390 [[texture(6)]], texture3d<float> _1445 [[texture(7)]], texture3d<float> _1460 [[texture(8)]], texturecube<float> _896 [[texture(9)]], texture2d<float> _1163 [[texture(10)]], texture2d<float> _1167 [[texture(11)]], depth2d_array<float> _1909 [[texture(12)]], texture2d<float> _1794 [[texture(13)]], texture2d<float> _1522 [[texture(14)]], sampler _1001Smplr [[sampler(0)]], sampler _2339Smplr [[sampler(1)]], sampler _2350Smplr [[sampler(2)]], sampler _2361Smplr [[sampler(3)]], sampler _2372Smplr [[sampler(4)]], sampler _2383Smplr [[sampler(5)]], sampler _2390Smplr [[sampler(6)]], sampler _1445Smplr [[sampler(7)]], sampler _1460Smplr [[sampler(8)]], sampler _896Smplr [[sampler(9)]], sampler _1163Smplr [[sampler(10)]], sampler _1167Smplr [[sampler(11)]], sampler _1909Smplr [[sampler(12)]], sampler _1794Smplr [[sampler(13)]], sampler _1522Smplr [[sampler(14)]], float4 gl_FragCoord [[position]])
{
    main0_out out = {};
    _258 _3571 = {};
    _3571._m0 = in.m_3571_m0;
    _3571._m1 = in.m_3571_m1;
    _3571._m2 = in.m_3571_m2;
    _3571._m3 = in.m_3571_m3;
    _3571._m4 = in.m_3571_m4;
    _3571._m5 = in.m_3571_m5;
    _3571._m6 = in.m_3571_m6;
    _3571._m7 = in.m_3571_m7;
    _3571._m8 = in.m_3571_m8;
    _3571._m9 = in.m_3571_m9;
    _3571._m10 = in.m_3571_m10;
    _3571._m11 = in.m_3571_m11;
    do
    {
        out.m_3556 = gl_FragCoord.z;
        if (_334._m25 != 0)
        {
            out.m_3565 = float4(1.0);
            break;
        }
        float3 _3576 = fast::normalize(-_3571._m2);
        float _3581 = length(_3571._m2);
        bool _3591 = _1026._m14 == 0;
        if (_3591)
        {
            float3 _4033 = float3(_3571._m6, 0.0);
            float4 _4034 = _1001.sample(_1001Smplr, _4033.xy, uint(rint(_4033.z)));
            float4 _17006;
            do
            {
                if (int3(_1001.get_width(), _1001.get_height(), _1001.get_array_size()).z < 4)
                {
                    _17006 = float4(0.0);
                    break;
                }
                float3 _4051 = float3(_3571._m6, 3.0);
                _17006 = _1001.sample(_1001Smplr, _4051.xy, uint(rint(_4051.z)));
                break;
            } while(false);
            float3 _3611 = _4034.xyz * (1.0 - _17006.w);
            _4034.x = _3611.x;
            _4034.y = _3611.y;
            _4034.z = _3611.z;
            float3 _3630 = _4034.xyz + ((_1026._m34[0] * _17006.x).xyz * _17006.w);
            float4 _15562 = _4034;
            _15562.x = _3630.x;
            _15562.y = _3630.y;
            _15562.z = _3630.z;
            float3 _3649 = _15562.xyz + ((_1026._m34[1] * _17006.y).xyz * _17006.w);
            float4 _15570 = _15562;
            _15570.x = _3649.x;
            _15570.y = _3649.y;
            _15570.z = _3649.z;
            float3 _3668 = _15570.xyz + ((_1026._m34[2] * _17006.z).xyz * _17006.w);
            float4 _15578 = _15570;
            _15578.x = _3668.x;
            _15578.y = _3668.y;
            _15578.z = _3668.z;
            float4 _17010;
            if (_334._m26 == 2)
            {
                float3 _17008;
                do
                {
                    int3 _4114 = clamp(int3(floor(((_3571._m0 - _334._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_334._m5._m3.xyz) - int3(1));
                    int _4141 = (((((_4114.z * int(_334._m5._m3.y)) + _4114.y) * int(_334._m5._m3.x)) + _4114.x) * 2) + 1;
                    if (_1371._m0[_4141] < 3)
                    {
                        _17008 = float3(0.0, 0.20000000298023223876953125, 1.0);
                        break;
                    }
                    else
                    {
                        if (_1371._m0[_4141] < 6)
                        {
                            _17008 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                            break;
                        }
                        else
                        {
                            if (_1371._m0[_4141] < 9)
                            {
                                _17008 = float3(1.0, 0.60000002384185791015625, 0.0);
                                break;
                            }
                        }
                    }
                    _17008 = float3(1.0, 0.100000001490116119384765625, 0.0);
                    break;
                } while(false);
                float3 _4063 = _17008 * (0.5 + dot(_15578.xyz, float3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625)));
                float4 _15587 = _15578;
                _15587.x = _4063.x;
                _15587.y = _4063.y;
                _15587.z = _4063.z;
                _17010 = _15587;
            }
            else
            {
                _17010 = _15578;
            }
            out.m_3565 = _17010 * _3571._m8;
            float _4183 = fast::clamp((_3581 - _334._m17) * 0.0078125, 0.0, 1.0);
            float3 _17131;
            float3 _17132;
            float3 _17137;
            float4 _17152;
            float3 _17156;
            if (_4183 < 1.0)
            {
                float4 _17059;
                float3 _17060;
                if ((_1026._m14 & 131072) == 131072)
                {
                    _17060 = fast::normalize(_3571._m3);
                    _17059 = float4(_17010.xyz, powr(1.0 + _1026._m11, 4.0));
                }
                else
                {
                    float3 _4315 = float3(_3571._m6, 1.0);
                    float3 _4326 = float3(_1026._m9, _1026._m9, 1.0);
                    float3 _4351 = float3(_3571._m6, 2.0);
                    float4 _4352 = _1001.sample(_1001Smplr, _4351.xy, uint(rint(_4351.z)));
                    float3 _4357 = _4352.xyz * _1026._m10;
                    float4 _15593;
                    _15593.x = _4357.x;
                    _15593.y = _4357.y;
                    _15593.z = _4357.z;
                    float2 _4384;
                    _4384.x = _1001.calculate_clamped_lod(_1001Smplr, _3571._m6);
                    _4384.y = _1001.calculate_unclamped_lod(_1001Smplr, _3571._m6);
                    float _4406 = powr(1.0 + (_1026._m11 * _4352.w), 4.0);
                    _17060 = fast::normalize(float3x3(_3571._m4, _3571._m5, _3571._m3) * (((_1001.sample(_1001Smplr, _4315.xy, uint(rint(_4315.z))).xyz * 2.0) - float3(1.0)) * _4326));
                    _17059 = float4(_15593.xyz * powr((_4406 + 8.0) / (powr(1.0 + _1026._m11, 4.0) + 8.0), 0.4545454680919647216796875), _4406 * fast::min(1.0 / (1.0 + (_4406 * ((1.0 / fast::clamp(length(((_1001.sample(_1001Smplr, _4315.xy, uint(rint(_4315.z)), level(0.0)).xyz * 2.0) - float3(1.0)) * _4326), 0.0, 1.0)) - 1.0))), 1.0 / (1.0 + (_4406 * ((1.0 / fast::clamp(length(((_1001.sample(_1001Smplr, _4315.xy, uint(rint(_4315.z)), level(fast::max(1.0, _4384.x))).xyz * 2.0) - float3(1.0)) * _4326), 0.0, 1.0)) - 1.0)))));
                }
                float3 _4477 = powr(fast::max(_17059.xyz, float3(0.0)), float3(2.2000000476837158203125));
                float4 _15608 = _17059;
                _15608.x = _4477.x;
                _15608.y = _4477.y;
                _15608.z = _4477.z;
                float _4485 = fract(sin(dot(_3571._m0, float3(12.98980045318603515625, 78.233001708984375, 45.16400146484375))) * 43758.546875) * 6.28318500518798828125;
                float _4195 = sin(_4485);
                float _4197 = cos(_4485);
                float3 _4600 = fast::normalize(_3571._m1);
                float _4621 = 0.5 * _4600.z;
                float4 _4659 = _1460.sample(_1460Smplr, _3571._m7);
                float4 _4666 = _1460.sample(_1460Smplr, _3571._m7);
                float _4631 = fast::max(0.25, _4659.y) * (1.0 - (_4666.x * _334._m16));
                float3 _17062;
                _17062 = float3(0.0);
                for (int _17061 = 0; _17061 < _334._m27; )
                {
                    float3 _4719 = (_334._m29[_17061]._m1.xyz * _334._m29[_17061]._m1.w) * _334._m13;
                    _17062 += (powr(fast::max(mix(float3(dot(_4719, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _4719, float3(_334._m14)), float3(0.0)), float3(2.2000000476837158203125)) * fast::max(_334._m29[_17061]._m0.z, 0.0));
                    _17061++;
                    continue;
                }
                float3 _4654 = (powr(fast::max((powr(float3(2.0) + _896.sample(_896Smplr, _4600, level(6.0)).xyz, float3(2.0)) * float3(_334._m12)) * _4631, float3(0.0)), float3(2.2000000476837158203125)) * mix(0.5, 1.0, 0.5 + _4621)) + (((_17062 * float3(0.1500000059604644775390625, 0.1599999964237213134765625, 0.0900000035762786865234375)) * powr(fast::max(float3(_4631), float3(0.0)), float3(2.2000000476837158203125))) * (0.5 - _4621));
                float3 _17074;
                float3 _17077;
                if (_334._m23 == 0)
                {
                    int3 _4760 = clamp(int3(floor(((_3571._m0 - _334._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_334._m5._m3.xyz) - int3(1));
                    int _4781 = ((((_4760.z * int(_334._m5._m3.y)) + _4760.y) * int(_334._m5._m3.x)) + _4760.x) * 2;
                    int _4787 = _4781 + 1;
                    float3 _17075;
                    float3 _17078;
                    _17078 = float3(0.0);
                    _17075 = float3(0.0);
                    float3 _17740;
                    float3 _17741;
                    for (int _17063 = 0; _17063 < _1371._m0[_4787]; _17078 = _17741, _17075 = _17740, _17063++)
                    {
                        int _4530 = _1371._m0[_4781] + _17063;
                        do
                        {
                            float3 _4824 = _2989._m1[_1388._m0[_4530]]._m0.xyz - _3571._m0;
                            float _4833 = fast::clamp(1.0 - (length(_4824) / _2989._m1[_1388._m0[_4530]]._m0.w), 0.0, 1.0);
                            if (_4833 <= 0.0)
                            {
                                _17741 = _17078;
                                _17740 = _17075;
                                break;
                            }
                            float3 _4847 = fast::normalize(_334._m2 * float4(_4824, 0.0)).xyz;
                            float _4862 = dot(_4847, _17060);
                            float _17588;
                            if ((((_1026._m7 & 112) != int(0u)) || ((_1026._m7 & 8) != int(0u))) || (_1026._m14 != 0))
                            {
                                _17588 = abs(_4862);
                            }
                            else
                            {
                                _17588 = fast::max(0.0, _4862);
                            }
                            if ((_4833 * _17588) <= 0.0)
                            {
                                _17741 = _17078;
                                _17740 = _17075;
                                break;
                            }
                            float3 _4934 = (_2989._m1[_1388._m0[_4530]]._m1.xyz * _2989._m1[_1388._m0[_4530]]._m1.w) * _334._m13;
                            float3 _4947 = powr(fast::max(mix(float3(dot(_4934, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _4934, float3(_334._m14)) * _4833, float3(0.0)), float3(2.2000000476837158203125));
                            float _17646;
                            do
                            {
                                if (_2989._m1[_1388._m0[_4530]]._m2.x < 0.0)
                                {
                                    _17646 = 1.0;
                                    break;
                                }
                                float2 _5010 = float2(int2(_2339.get_width(), _2339.get_height()));
                                float2 _5017 = _2989._m1[_1388._m0[_4530]]._m2 / _5010;
                                float3 _5027 = _3571._m0 - _2989._m1[_1388._m0[_4530]]._m0.xyz;
                                float _5039 = ((_2989._m1[_1388._m0[_4530]]._m0.w * 3.0) * (length(_5027) / _2989._m1[_1388._m0[_4530]]._m0.w)) * 0.004999999888241291046142578125;
                                float3 _5061 = (_3571._m0 + ((_3571._m1 * _5039) * (1.0 - fast::max(dot(_3571._m1, fast::normalize(-_5027)), 0.0)))) - _2989._m1[_1388._m0[_4530]]._m0.xyz;
                                float _5067 = length(_5061) / _2989._m1[_1388._m0[_4530]]._m0.w;
                                float3 _5198 = abs(_5061);
                                float _5200 = _5198.x;
                                float _5202 = _5198.y;
                                bool _5203 = _5200 >= _5202;
                                bool _5211;
                                if (_5203)
                                {
                                    _5211 = _5200 >= _5198.z;
                                }
                                else
                                {
                                    _5211 = _5203;
                                }
                                int _17591;
                                if (_5211)
                                {
                                    _17591 = (_5061.x > 0.0) ? 0 : 1;
                                }
                                else
                                {
                                    bool _5237 = _5202 >= _5200;
                                    bool _5245;
                                    if (_5237)
                                    {
                                        _5245 = _5202 >= _5198.z;
                                    }
                                    else
                                    {
                                        _5245 = _5237;
                                    }
                                    int _17593;
                                    if (_5245)
                                    {
                                        _17593 = (_5061.y > 0.0) ? 2 : 3;
                                    }
                                    else
                                    {
                                        _17593 = (_5061.z > 0.0) ? 4 : 5;
                                    }
                                    _17591 = _17593;
                                }
                                float3 _17596;
                                float3 _17601;
                                if (_17591 == 0)
                                {
                                    _17601 = float3(0.0, -1.0, 0.0);
                                    _17596 = float3(0.0, 0.0, -1.0);
                                }
                                else
                                {
                                    float3 _17597;
                                    float3 _17602;
                                    if (_17591 == 1)
                                    {
                                        _17602 = float3(0.0, -1.0, 0.0);
                                        _17597 = float3(0.0, 0.0, 1.0);
                                    }
                                    else
                                    {
                                        float3 _17598;
                                        float3 _17603;
                                        if (_17591 == 2)
                                        {
                                            _17603 = float3(0.0, 0.0, 1.0);
                                            _17598 = float3(1.0, 0.0, 0.0);
                                        }
                                        else
                                        {
                                            bool _5309 = _17591 == 3;
                                            float3 _17599;
                                            if (_5309)
                                            {
                                                _17599 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                _17599 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_17591 == 4));
                                            }
                                            _17603 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_5309));
                                            _17598 = _17599;
                                        }
                                        _17602 = _17603;
                                        _17597 = _17598;
                                    }
                                    _17601 = _17602;
                                    _17596 = _17597;
                                }
                                float2 _5079 = float2(0.5) / _5010;
                                float2 _5082 = _5017 + _5079;
                                float2 _5088 = (_5017 + float2(0.03125)) - _5079;
                                float _5095 = _4833 * fast::clamp(1.0 - (_3581 * 0.00048828125), 0.0, 1.0);
                                int _17606;
                                if (_5095 > 0.300000011920928955078125)
                                {
                                    _17606 = 1;
                                }
                                else
                                {
                                    _17606 = (_5095 > 0.100000001490116119384765625) ? 2 : 4;
                                }
                                int _5108 = max(1, (_334._m18 / _17606));
                                float _17608;
                                _17608 = 0.0;
                                float _5182;
                                for (int _17607 = 0; _17607 < _5108; _17608 = _5182, _17607++)
                                {
                                    float3 _5154 = _5061 + (((_17596 * ((_4197 * _2606[_17607].x) - (_4195 * _2606[_17607].y))) - (_17601 * ((_4195 * _2606[_17607].x) + (_4197 * _2606[_17607].y)))) * _5039);
                                    float3 _5326 = abs(_5154);
                                    float _5328 = _5326.x;
                                    float _5330 = _5326.y;
                                    bool _5331 = _5328 >= _5330;
                                    bool _5339;
                                    if (_5331)
                                    {
                                        _5339 = _5328 >= _5326.z;
                                    }
                                    else
                                    {
                                        _5339 = _5331;
                                    }
                                    float _17609;
                                    float _17614;
                                    float _17619;
                                    int _17624;
                                    if (_5339)
                                    {
                                        bool _5345 = _5154.x > 0.0;
                                        float _17610;
                                        if (_5345)
                                        {
                                            _17610 = -_5154.z;
                                        }
                                        else
                                        {
                                            _17610 = _5154.z;
                                        }
                                        _17624 = _5345 ? 0 : 1;
                                        _17619 = _5328;
                                        _17614 = -_5154.y;
                                        _17609 = _17610;
                                    }
                                    else
                                    {
                                        bool _5365 = _5330 >= _5328;
                                        bool _5373;
                                        if (_5365)
                                        {
                                            _5373 = _5330 >= _5326.z;
                                        }
                                        else
                                        {
                                            _5373 = _5365;
                                        }
                                        float _17611;
                                        float _17616;
                                        float _17621;
                                        int _17626;
                                        if (_5373)
                                        {
                                            bool _5379 = _5154.y > 0.0;
                                            float _17617;
                                            if (_5379)
                                            {
                                                _17617 = _5154.z;
                                            }
                                            else
                                            {
                                                _17617 = -_5154.z;
                                            }
                                            _17626 = _5379 ? 2 : 3;
                                            _17621 = _5330;
                                            _17616 = _17617;
                                            _17611 = _5154.x;
                                        }
                                        else
                                        {
                                            bool _5397 = _5154.z > 0.0;
                                            float _17613;
                                            if (_5397)
                                            {
                                                _17613 = _5154.x;
                                            }
                                            else
                                            {
                                                _17613 = -_5154.x;
                                            }
                                            _17626 = _5397 ? 4 : 5;
                                            _17621 = _5326.z;
                                            _17616 = -_5154.y;
                                            _17611 = _17613;
                                        }
                                        _17624 = _17626;
                                        _17619 = _17621;
                                        _17614 = _17616;
                                        _17609 = _17611;
                                    }
                                    float2 _5422 = (float2(_17609, _17614) / float2(2.0 * _17619)) + float2(0.5);
                                    _5422.y = 1.0 - _5422.y;
                                    float3 _5178 = float3(fast::clamp(_5017 + (_5422 * float2(0.03125)), _5082, _5088), _5067);
                                    float _17629;
                                    do
                                    {
                                        if (_17624 == 0)
                                        {
                                            _17629 = _2339.sample_compare(_2339Smplr, _5178.xy, _5067);
                                            break;
                                        }
                                        else
                                        {
                                            if (_17624 == 1)
                                            {
                                                _17629 = _2350.sample_compare(_2350Smplr, _5178.xy, _5067);
                                                break;
                                            }
                                            else
                                            {
                                                if (_17624 == 2)
                                                {
                                                    _17629 = _2361.sample_compare(_2361Smplr, _5178.xy, _5067);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_17624 == 3)
                                                    {
                                                        _17629 = _2372.sample_compare(_2372Smplr, _5178.xy, _5067);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_17624 == 4)
                                                        {
                                                            _17629 = _2383.sample_compare(_2383Smplr, _5178.xy, _5067);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            _17629 = _2390.sample_compare(_2390Smplr, _5178.xy, _5067);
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
                                    _5182 = _17608 + _17629;
                                }
                                _17646 = _17608 / float(_5108);
                                break;
                            } while(false);
                            if (_17646 <= 0.0)
                            {
                                _17741 = _17078;
                                _17740 = _17075;
                                break;
                            }
                            _17741 = _17078 + ((_4947 * _17588) * _17646);
                            _17740 = _17075 + (((_4947 * _17646) * _15608.xyz) * powr(fast::max(0.0, dot(fast::normalize(_4847 + _3576), _17060)), _17059.w));
                            break;
                        } while(false);
                    }
                    _17077 = _17078;
                    _17074 = _17075;
                }
                else
                {
                    _17077 = float3(0.0);
                    _17074 = float3(0.0);
                }
                float3 _17073;
                float3 _17076;
                _17076 = _17077;
                _17073 = _17074;
                spvUnsafeArray<uint4, 4> _4498;
                float3 _17933;
                float3 _17934;
                for (int _17064 = 0; _17064 < _3019._m0; _17076 = _17934, _17073 = _17933, _17064++)
                {
                    _4498[0] = _3026._m0[0u];
                    _4498[1] = _3026._m0[1u];
                    _4498[2] = _3026._m0[2u];
                    _4498[3] = _3026._m0[3u];
                    if ((_4498[_17064 >> 7][(_17064 >> 5) & 3] & (1u << uint(_17064 & 31))) != 0u)
                    {
                        float3 _17560;
                        float3 _17561;
                        do
                        {
                            float3 _5548 = _3019._m1[_17064]._m0.xyz - _3571._m0;
                            float _5557 = fast::clamp(1.0 - (length(_5548) / _3019._m1[_17064]._m0.w), 0.0, 1.0);
                            if (_5557 <= 0.0)
                            {
                                _17561 = _17076;
                                _17560 = _17073;
                                break;
                            }
                            float3 _5571 = fast::normalize(_334._m2 * float4(_5548, 0.0)).xyz;
                            float _5586 = dot(_5571, _17060);
                            float _17408;
                            if ((((_1026._m7 & 112) != int(0u)) || ((_1026._m7 & 8) != int(0u))) || (_1026._m14 != 0))
                            {
                                _17408 = abs(_5586);
                            }
                            else
                            {
                                _17408 = fast::max(0.0, _5586);
                            }
                            if ((_5557 * _17408) <= 0.0)
                            {
                                _17561 = _17076;
                                _17560 = _17073;
                                break;
                            }
                            float3 _5658 = (_3019._m1[_17064]._m1.xyz * _3019._m1[_17064]._m1.w) * _334._m13;
                            float3 _5671 = powr(fast::max(mix(float3(dot(_5658, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _5658, float3(_334._m14)) * _5557, float3(0.0)), float3(2.2000000476837158203125));
                            float _17466;
                            do
                            {
                                if (_3019._m1[_17064]._m2.x < 0.0)
                                {
                                    _17466 = 1.0;
                                    break;
                                }
                                float2 _5734 = float2(int2(_2339.get_width(), _2339.get_height()));
                                float2 _5741 = _3019._m1[_17064]._m2 / _5734;
                                float3 _5751 = _3571._m0 - _3019._m1[_17064]._m0.xyz;
                                float _5763 = ((_3019._m1[_17064]._m0.w * 3.0) * (length(_5751) / _3019._m1[_17064]._m0.w)) * 0.004999999888241291046142578125;
                                float3 _5785 = (_3571._m0 + ((_3571._m1 * _5763) * (1.0 - fast::max(dot(_3571._m1, fast::normalize(-_5751)), 0.0)))) - _3019._m1[_17064]._m0.xyz;
                                float _5791 = length(_5785) / _3019._m1[_17064]._m0.w;
                                float3 _5922 = abs(_5785);
                                float _5924 = _5922.x;
                                float _5926 = _5922.y;
                                bool _5927 = _5924 >= _5926;
                                bool _5935;
                                if (_5927)
                                {
                                    _5935 = _5924 >= _5922.z;
                                }
                                else
                                {
                                    _5935 = _5927;
                                }
                                int _17411;
                                if (_5935)
                                {
                                    _17411 = (_5785.x > 0.0) ? 0 : 1;
                                }
                                else
                                {
                                    bool _5961 = _5926 >= _5924;
                                    bool _5969;
                                    if (_5961)
                                    {
                                        _5969 = _5926 >= _5922.z;
                                    }
                                    else
                                    {
                                        _5969 = _5961;
                                    }
                                    int _17413;
                                    if (_5969)
                                    {
                                        _17413 = (_5785.y > 0.0) ? 2 : 3;
                                    }
                                    else
                                    {
                                        _17413 = (_5785.z > 0.0) ? 4 : 5;
                                    }
                                    _17411 = _17413;
                                }
                                float3 _17416;
                                float3 _17421;
                                if (_17411 == 0)
                                {
                                    _17421 = float3(0.0, -1.0, 0.0);
                                    _17416 = float3(0.0, 0.0, -1.0);
                                }
                                else
                                {
                                    float3 _17417;
                                    float3 _17422;
                                    if (_17411 == 1)
                                    {
                                        _17422 = float3(0.0, -1.0, 0.0);
                                        _17417 = float3(0.0, 0.0, 1.0);
                                    }
                                    else
                                    {
                                        float3 _17418;
                                        float3 _17423;
                                        if (_17411 == 2)
                                        {
                                            _17423 = float3(0.0, 0.0, 1.0);
                                            _17418 = float3(1.0, 0.0, 0.0);
                                        }
                                        else
                                        {
                                            bool _6033 = _17411 == 3;
                                            float3 _17419;
                                            if (_6033)
                                            {
                                                _17419 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                _17419 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_17411 == 4));
                                            }
                                            _17423 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_6033));
                                            _17418 = _17419;
                                        }
                                        _17422 = _17423;
                                        _17417 = _17418;
                                    }
                                    _17421 = _17422;
                                    _17416 = _17417;
                                }
                                float2 _5803 = float2(0.5) / _5734;
                                float2 _5806 = _5741 + _5803;
                                float2 _5812 = (_5741 + float2(0.03125)) - _5803;
                                float _5819 = _5557 * fast::clamp(1.0 - (_3581 * 0.00048828125), 0.0, 1.0);
                                int _17426;
                                if (_5819 > 0.300000011920928955078125)
                                {
                                    _17426 = 1;
                                }
                                else
                                {
                                    _17426 = (_5819 > 0.100000001490116119384765625) ? 2 : 4;
                                }
                                int _5832 = max(1, (_334._m18 / _17426));
                                float _17428;
                                _17428 = 0.0;
                                float _5906;
                                for (int _17427 = 0; _17427 < _5832; _17428 = _5906, _17427++)
                                {
                                    float3 _5878 = _5785 + (((_17416 * ((_4197 * _2606[_17427].x) - (_4195 * _2606[_17427].y))) - (_17421 * ((_4195 * _2606[_17427].x) + (_4197 * _2606[_17427].y)))) * _5763);
                                    float3 _6050 = abs(_5878);
                                    float _6052 = _6050.x;
                                    float _6054 = _6050.y;
                                    bool _6055 = _6052 >= _6054;
                                    bool _6063;
                                    if (_6055)
                                    {
                                        _6063 = _6052 >= _6050.z;
                                    }
                                    else
                                    {
                                        _6063 = _6055;
                                    }
                                    float _17429;
                                    float _17434;
                                    float _17439;
                                    int _17444;
                                    if (_6063)
                                    {
                                        bool _6069 = _5878.x > 0.0;
                                        float _17430;
                                        if (_6069)
                                        {
                                            _17430 = -_5878.z;
                                        }
                                        else
                                        {
                                            _17430 = _5878.z;
                                        }
                                        _17444 = _6069 ? 0 : 1;
                                        _17439 = _6052;
                                        _17434 = -_5878.y;
                                        _17429 = _17430;
                                    }
                                    else
                                    {
                                        bool _6089 = _6054 >= _6052;
                                        bool _6097;
                                        if (_6089)
                                        {
                                            _6097 = _6054 >= _6050.z;
                                        }
                                        else
                                        {
                                            _6097 = _6089;
                                        }
                                        float _17431;
                                        float _17436;
                                        float _17441;
                                        int _17446;
                                        if (_6097)
                                        {
                                            bool _6103 = _5878.y > 0.0;
                                            float _17437;
                                            if (_6103)
                                            {
                                                _17437 = _5878.z;
                                            }
                                            else
                                            {
                                                _17437 = -_5878.z;
                                            }
                                            _17446 = _6103 ? 2 : 3;
                                            _17441 = _6054;
                                            _17436 = _17437;
                                            _17431 = _5878.x;
                                        }
                                        else
                                        {
                                            bool _6121 = _5878.z > 0.0;
                                            float _17433;
                                            if (_6121)
                                            {
                                                _17433 = _5878.x;
                                            }
                                            else
                                            {
                                                _17433 = -_5878.x;
                                            }
                                            _17446 = _6121 ? 4 : 5;
                                            _17441 = _6050.z;
                                            _17436 = -_5878.y;
                                            _17431 = _17433;
                                        }
                                        _17444 = _17446;
                                        _17439 = _17441;
                                        _17434 = _17436;
                                        _17429 = _17431;
                                    }
                                    float2 _6146 = (float2(_17429, _17434) / float2(2.0 * _17439)) + float2(0.5);
                                    _6146.y = 1.0 - _6146.y;
                                    float3 _5902 = float3(fast::clamp(_5741 + (_6146 * float2(0.03125)), _5806, _5812), _5791);
                                    float _17449;
                                    do
                                    {
                                        if (_17444 == 0)
                                        {
                                            _17449 = _2339.sample_compare(_2339Smplr, _5902.xy, _5791);
                                            break;
                                        }
                                        else
                                        {
                                            if (_17444 == 1)
                                            {
                                                _17449 = _2350.sample_compare(_2350Smplr, _5902.xy, _5791);
                                                break;
                                            }
                                            else
                                            {
                                                if (_17444 == 2)
                                                {
                                                    _17449 = _2361.sample_compare(_2361Smplr, _5902.xy, _5791);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_17444 == 3)
                                                    {
                                                        _17449 = _2372.sample_compare(_2372Smplr, _5902.xy, _5791);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_17444 == 4)
                                                        {
                                                            _17449 = _2383.sample_compare(_2383Smplr, _5902.xy, _5791);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            _17449 = _2390.sample_compare(_2390Smplr, _5902.xy, _5791);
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
                                    _5906 = _17428 + _17449;
                                }
                                _17466 = _17428 / float(_5832);
                                break;
                            } while(false);
                            if (_17466 <= 0.0)
                            {
                                _17561 = _17076;
                                _17560 = _17073;
                                break;
                            }
                            _17561 = _17076 + ((_5671 * _17408) * _17466);
                            _17560 = _17073 + (((_5671 * _17466) * _15608.xyz) * powr(fast::max(0.0, dot(fast::normalize(_5571 + _3576), _17060)), _17059.w));
                            break;
                        } while(false);
                        _17934 = _17561;
                        _17933 = _17560;
                    }
                    else
                    {
                        _17934 = _17076;
                        _17933 = _17073;
                    }
                }
                float3 _17127;
                do
                {
                    float4 _6322 = _1445.sample(_1445Smplr, _3571._m7);
                    float3 _6330 = ((_6322.xyz * 2.0) - float3(1.0)) * _334._m15;
                    float _6248 = length(_6330);
                    if (_6248 == 0.0)
                    {
                        _17127 = _17076;
                        break;
                    }
                    float _6274 = _6248 * ((dot(_3571._m3, fast::normalize(float3x3(_334._m2[0].xyz, _334._m2[1].xyz, _334._m2[2].xyz) * _6330)) < (-0.25)) ? 0.25 : 1.0);
                    if (_6274 == 0.0)
                    {
                        _17127 = _17076;
                        break;
                    }
                    float3 _6290 = (_3571._m0 * 0.0500000007450580596923828125) + float3(float(_334._m11) * 0.0005000000237487256526947021484375);
                    float3 _6345 = floor(_6290);
                    float3 _6348 = _6290 - _6345;
                    float3 _6356 = (_6348 * _6348) * (float3(3.0) - (_6348 * 2.0));
                    float3 _6430 = fract(_6345 * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6439 = _6430 + float3(dot(_6430, _6430.yxz + float3(19.1900005340576171875)));
                    float _6441 = _6439.x;
                    float _6443 = _6439.y;
                    float _6446 = _6439.z;
                    float3 _6473 = fract((_6345 + float3(1.0, 0.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6482 = _6473 + float3(dot(_6473, _6473.yxz + float3(19.1900005340576171875)));
                    float _6484 = _6482.x;
                    float _6486 = _6482.y;
                    float _6489 = _6482.z;
                    float _6370 = _6356.x;
                    float3 _6516 = fract((_6345 + float3(0.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6525 = _6516 + float3(dot(_6516, _6516.yxz + float3(19.1900005340576171875)));
                    float _6527 = _6525.x;
                    float _6529 = _6525.y;
                    float _6532 = _6525.z;
                    float3 _6559 = fract((_6345 + float3(1.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6568 = _6559 + float3(dot(_6559, _6559.yxz + float3(19.1900005340576171875)));
                    float _6570 = _6568.x;
                    float _6572 = _6568.y;
                    float _6575 = _6568.z;
                    float _6388 = _6356.z;
                    float3 _6602 = fract((_6345 + float3(0.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6611 = _6602 + float3(dot(_6602, _6602.yxz + float3(19.1900005340576171875)));
                    float _6613 = _6611.x;
                    float _6615 = _6611.y;
                    float _6618 = _6611.z;
                    float3 _6645 = fract((_6345 + float3(1.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6654 = _6645 + float3(dot(_6645, _6645.yxz + float3(19.1900005340576171875)));
                    float _6656 = _6654.x;
                    float _6658 = _6654.y;
                    float _6661 = _6654.z;
                    float3 _6688 = fract((_6345 + float3(0.0, 1.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6697 = _6688 + float3(dot(_6688, _6688.yxz + float3(19.1900005340576171875)));
                    float _6699 = _6697.x;
                    float _6701 = _6697.y;
                    float _6704 = _6697.z;
                    float3 _6731 = fract((_6345 + float3(1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6740 = _6731 + float3(dot(_6731, _6731.yxz + float3(19.1900005340576171875)));
                    float _6742 = _6740.x;
                    float _6744 = _6740.y;
                    float _6747 = _6740.z;
                    float _6425 = mix(mix(mix(dot(_6348, float3(-1.0) + (fract(float3((_6441 + _6443) * _6446, (_6441 + _6446) * _6443, (_6443 + _6446) * _6441)) * 2.0)), dot(_6348 - float3(1.0, 0.0, 0.0), float3(-1.0) + (fract(float3((_6484 + _6486) * _6489, (_6484 + _6489) * _6486, (_6486 + _6489) * _6484)) * 2.0)), _6370), mix(dot(_6348 - float3(0.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_6527 + _6529) * _6532, (_6527 + _6532) * _6529, (_6529 + _6532) * _6527)) * 2.0)), dot(_6348 - float3(1.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_6570 + _6572) * _6575, (_6570 + _6575) * _6572, (_6572 + _6575) * _6570)) * 2.0)), _6370), _6388), mix(mix(dot(_6348 - float3(0.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_6613 + _6615) * _6618, (_6613 + _6618) * _6615, (_6615 + _6618) * _6613)) * 2.0)), dot(_6348 - float3(1.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_6656 + _6658) * _6661, (_6656 + _6661) * _6658, (_6658 + _6661) * _6656)) * 2.0)), _6370), mix(dot(_6348 - float3(0.0, 1.0, 1.0), float3(-1.0) + (fract(float3((_6699 + _6701) * _6704, (_6699 + _6704) * _6701, (_6701 + _6704) * _6699)) * 2.0)), dot(_6348 - float3(1.0), float3(-1.0) + (fract(float3((_6742 + _6744) * _6747, (_6742 + _6747) * _6744, (_6744 + _6747) * _6742)) * 2.0)), _6370), _6388), _6356.y);
                    _17127 = _17076 + fast::max(float3(0.0), ((_4654 + _17076) * _6274) * fast::clamp(powr(1.019999980926513671875 - abs(_6425), 5.0), 0.0, 1.0));
                    break;
                } while(false);
                bool _6792 = (_1026._m7 & 112) != int(0u);
                bool _6796 = (_1026._m7 & 8) != int(0u);
                bool _6799 = _1026._m14 != 0;
                float3 _17129;
                float3 _17130;
                _17130 = _17127;
                _17129 = _17073;
                float3 _17947;
                float3 _17948;
                float _18093;
                float _17326;
                for (int _17128 = 0; _17128 < _334._m27; _17326 = _18093, _17130 = _17948, _17129 = _17947, _17128++)
                {
                    float3 _6819 = fast::normalize(_334._m2 * float4(_334._m29[_17128]._m0.xyz, 0.0)).xyz;
                    float _6823 = dot(_6819, _17060);
                    float _17294;
                    if ((_6792 || _6796) || _6799)
                    {
                        _17294 = abs(_6823);
                    }
                    else
                    {
                        _17294 = fast::max(0.0, _6823);
                    }
                    if (_17294 <= 0.0)
                    {
                        _18093 = _17326;
                        _17948 = _17130;
                        _17947 = _17129;
                        continue;
                    }
                    float _17337;
                    if (_334._m29[_17128]._m5 > 0.0)
                    {
                        float _6938 = mix(1.0, _1794.sample(_1794Smplr, (((_3571._m0.xy + (_334._m41.xy * (_334._m41.z - _3571._m0.z))) - _334._m40.xy) * _334._m40.zw), level(0.0)).x, _334._m29[_17128]._m5 * fast::clamp(1.0 - ((_3571._m0.z - _334._m41.z) * _334._m41.w), 0.0, 1.0));
                        if (_6938 <= 0.0)
                        {
                            _18093 = _17326;
                            _17948 = _17130;
                            _17947 = _17129;
                            continue;
                        }
                        _17337 = _6938;
                    }
                    else
                    {
                        _17337 = 1.0;
                    }
                    float _17321;
                    do
                    {
                        if (_334._m29[_17128]._m3 == 0)
                        {
                            _17321 = 1.0;
                            break;
                        }
                        float2 _6990 = float2(1.0) / float2(int3(_1909.get_width(), _1909.get_height(), _1909.get_array_size()).xy);
                        bool _17313;
                        float _17322;
                        int _17297 = 0;
                        for (;;)
                        {
                            if (_17297 < _334._m29[_17128]._m3)
                            {
                                int _7073 = _17297 / 4;
                                int _7075 = spvSMod(_17297, 4);
                                float4 _7091 = _334._m29[_17128]._m7[_17297] * float4(_3571._m0 + (_4600 * _334._m29[_17128]._m2[_7073][_7075]), 1.0);
                                float _7094 = _7091.x * 0.5;
                                float _7095 = _7094 + 0.5;
                                float _7098 = _7091.y * 0.5;
                                float _7099 = 0.5 - _7098;
                                float _7101 = _7091.z;
                                float3 _7102 = float3(_7095, _7099, _7101);
                                float _7118 = _6990.x * 2.0;
                                float _7119 = fast::min(fast::min(_7095, _7099), fast::min(0.5 - _7094, _7098 + 0.5)) - _7118;
                                if ((isunordered(_7119, 0.0) || _7119 < 0.0))
                                {
                                    _17297++;
                                    continue;
                                }
                                float _7167 = float(_334._m29[_17128]._m4 + _17297);
                                int _17298;
                                float _17299;
                                _17299 = 0.0;
                                _17298 = -1;
                                float _17320;
                                for (; _17298 <= 1; _17299 = _17320, _17298++)
                                {
                                    _17320 = _17299;
                                    for (int _17318 = -1; _17318 <= 1; )
                                    {
                                        float4 _7194 = float4(_7102.xy + (float2(float(_17298), float(_17318)) * _6990), _7167, _7101);
                                        _17320 += _1909.sample_compare(_1909Smplr, _7194.xy, uint(rint(_7194.z)), _7101);
                                        _17318++;
                                        continue;
                                    }
                                }
                                float _7208 = _17299 * 0.111111111938953399658203125;
                                int _7139 = _17297 + 1;
                                bool _7145 = _334._m29[_17128]._m6 > 0.0;
                                float _17300;
                                if ((_7139 == _334._m29[_17128]._m3) && _7145)
                                {
                                    _17300 = mix(1.0, _7208, fast::clamp(_7119 / _334._m29[_17128]._m6, 0.0, 1.0));
                                }
                                else
                                {
                                    _17300 = _7208;
                                }
                                float _7015 = _7119 * 10.0;
                                bool _7017 = _7015 < 1.0;
                                bool _7024;
                                if (_7017)
                                {
                                    _7024 = _7139 < _334._m29[_17128]._m3;
                                }
                                else
                                {
                                    _7024 = _7017;
                                }
                                float _17310;
                                if (_7024)
                                {
                                    float4 _7233 = _334._m29[_17128]._m7[_7139] * float4(_3571._m0 + (_4600 * _334._m29[_17128]._m2[_7139 / 4][spvSMod(_7139, 4)]), 1.0);
                                    float _7236 = _7233.x * 0.5;
                                    float _7237 = _7236 + 0.5;
                                    float _7240 = _7233.y * 0.5;
                                    float _7241 = 0.5 - _7240;
                                    float _7243 = _7233.z;
                                    float3 _7244 = float3(_7237, _7241, _7243);
                                    float _7261 = fast::min(fast::min(_7237, _7241), fast::min(0.5 - _7236, _7240 + 0.5)) - _7118;
                                    float _17311;
                                    if (_7261 >= 0.0)
                                    {
                                        float _7309 = float(_334._m29[_17128]._m4 + _7139);
                                        int _17305;
                                        float _17306;
                                        _17306 = 0.0;
                                        _17305 = -1;
                                        float _17317;
                                        for (; _17305 <= 1; _17306 = _17317, _17305++)
                                        {
                                            _17317 = _17306;
                                            for (int _17315 = -1; _17315 <= 1; )
                                            {
                                                float4 _7336 = float4(_7244.xy + (float2(float(_17305), float(_17315)) * _6990), _7309, _7243);
                                                _17317 += _1909.sample_compare(_1909Smplr, _7336.xy, uint(rint(_7336.z)), _7243);
                                                _17315++;
                                                continue;
                                            }
                                        }
                                        float _7350 = _17306 * 0.111111111938953399658203125;
                                        float _17307;
                                        if (((_17297 + 2) == _334._m29[_17128]._m3) && _7145)
                                        {
                                            _17307 = mix(1.0, _7350, fast::clamp(_7261 / _334._m29[_17128]._m6, 0.0, 1.0));
                                        }
                                        else
                                        {
                                            _17307 = _7350;
                                        }
                                        _17311 = mix(_17307, _17300, _7015);
                                    }
                                    else
                                    {
                                        float _17312;
                                        if (_7145)
                                        {
                                            _17312 = mix(1.0, _17300, _7015);
                                        }
                                        else
                                        {
                                            _17312 = _17300;
                                        }
                                        _17311 = _17312;
                                    }
                                    _17310 = _17311;
                                }
                                else
                                {
                                    _17310 = _17300;
                                }
                                _17322 = _17310;
                                _17313 = true;
                                break;
                            }
                            else
                            {
                                _17322 = _17326;
                                _17313 = false;
                                break;
                            }
                        }
                        if (_17313)
                        {
                            _17321 = _17322;
                            break;
                        }
                        _17321 = 1.0;
                        break;
                    } while(false);
                    float _6865 = _17337 * _17321;
                    if (_6865 <= 0.0)
                    {
                        _18093 = _17321;
                        _17948 = _17130;
                        _17947 = _17129;
                        continue;
                    }
                    float3 _7370 = (_334._m29[_17128]._m1.xyz * _334._m29[_17128]._m1.w) * _334._m13;
                    float3 _7383 = powr(fast::max(mix(float3(dot(_7370, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _7370, float3(_334._m14)), float3(0.0)), float3(2.2000000476837158203125));
                    _18093 = _17321;
                    _17948 = _17130 + ((_7383 * _17294) * _6865);
                    _17947 = _17129 + (((_7383 * _6865) * _15608.xyz) * powr(fast::max(0.0, dot(fast::normalize(_6819 + _3576), _17060)), _17059.w));
                }
                _17156 = _17060;
                _17152 = _15608;
                _17137 = _17129;
                _17132 = _17130;
                _17131 = _4654;
            }
            else
            {
                _17156 = _16207;
                _17152 = _16226;
                _17137 = float3(0.0);
                _17132 = float3(0.0);
                _17131 = float3(0.0);
            }
            float3 _17146;
            float3 _17147;
            float3 _17148;
            if (_4183 > 0.0)
            {
                float3 _4221 = float3(_4183);
                bool _7435;
                if (_3591)
                {
                    _7435 = (_1026._m7 & 120) == 0;
                }
                else
                {
                    _7435 = _3591;
                }
                float3 _7438 = fast::normalize(_3571._m1);
                float3 _17134;
                _17134 = float3(0.0);
                float3 _17949;
                for (int _17133 = 0; _17133 < _334._m27; _17134 = _17949, _17133++)
                {
                    float _7451 = dot(_334._m29[_17133]._m0.xyz, _7438);
                    float _17272;
                    if (_7435)
                    {
                        _17272 = fast::max(0.0, _7451);
                    }
                    else
                    {
                        _17272 = abs(_7451);
                    }
                    if (_17272 <= 0.0)
                    {
                        _17949 = _17134;
                        continue;
                    }
                    float _17274;
                    if (_334._m29[_17133]._m5 > 0.0)
                    {
                        _17274 = mix(1.0, _1794.sample(_1794Smplr, (((_3571._m0.xy + (_334._m41.xy * (_334._m41.z - _3571._m0.z))) - _334._m40.xy) * _334._m40.zw), level(0.0)).x, _334._m29[_17133]._m5 * fast::clamp(1.0 - ((_3571._m0.z - _334._m41.z) * _334._m41.w), 0.0, 1.0));
                    }
                    else
                    {
                        _17274 = 1.0;
                    }
                    float _17287;
                    if (_17274 > 0.0)
                    {
                        float _17277;
                        do
                        {
                            int _7567 = _334._m29[_17133]._m3 - 1;
                            if (_7567 < 0)
                            {
                                _17277 = 1.0;
                                break;
                            }
                            float4 _7648 = _334._m29[_17133]._m7[_7567] * float4(_3571._m0 + (_7438 * _334._m29[_17133]._m2[_7567 / 4][spvSMod(_7567, 4)]), 1.0);
                            float _7651 = _7648.x * 0.5;
                            float _7652 = _7651 + 0.5;
                            float _7655 = _7648.y * 0.5;
                            float _7656 = 0.5 - _7655;
                            float _7658 = _7648.z;
                            float _7676 = fast::min(fast::min(_7652, _7656), fast::min(0.5 - _7651, _7655 + 0.5)) - ((float2(1.0) / float2(int3(_1909.get_width(), _1909.get_height(), _1909.get_array_size()).xy)).x * 2.0);
                            if ((isunordered(_7676, 0.0) || _7676 < 0.0))
                            {
                                _17277 = 1.0;
                                break;
                            }
                            float4 _7603 = float4(_7652, _7656, float(_334._m29[_17133]._m4 + _7567), _7658);
                            float _7605 = _1909.sample_compare(_1909Smplr, _7603.xy, uint(rint(_7603.z)), _7658);
                            float _17276;
                            if (_334._m29[_17133]._m6 > 0.0)
                            {
                                _17276 = mix(1.0, _7605, fast::clamp(_7676 / _334._m29[_17133]._m6, 0.0, 1.0));
                            }
                            else
                            {
                                _17276 = _7605;
                            }
                            _17277 = _17276;
                            break;
                        } while(false);
                        _17287 = _17274 * _17277;
                    }
                    else
                    {
                        _17287 = _17274;
                    }
                    float3 _7698 = (_334._m29[_17133]._m1.xyz * _334._m29[_17133]._m1.w) * _334._m13;
                    _17949 = _17134 + ((powr(fast::max(mix(float3(dot(_7698, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _7698, float3(_334._m14)), float3(0.0)), float3(2.2000000476837158203125)) * _17272) * _17287);
                }
                _17148 = mix(_17131, _3571._m9, _4221);
                _17147 = mix(_17132, _3571._m10 + _17134, _4221);
                _17146 = _17137 * (1.0 - _4183);
            }
            else
            {
                _17148 = _17131;
                _17147 = _17132;
                _17146 = _17137;
            }
            bool _7737;
            float _17199;
            do
            {
                _7737 = _334._m42.x <= 0.0;
                if (_7737)
                {
                    _17199 = 1.0;
                    break;
                }
                float _17195;
                if (gl_FragCoord.z >= 0.89999997615814208984375)
                {
                    _17195 = (gl_FragCoord.z - 0.89999997615814208984375) * 10.0;
                }
                else
                {
                    _17195 = gl_FragCoord.z;
                }
                float _7767 = (_334._m9.x * _334._m9.y) / ((_17195 * (_334._m9.y - _334._m9.x)) + _334._m9.x);
                int2 _7770 = int2(_1522.get_width(), _1522.get_height());
                float2 _7782 = ((gl_FragCoord.xy / float2(_334._m0.zw)) * float2(_7770)) - float2(0.5);
                int2 _7785 = int2(floor(_7782));
                float2 _7789 = _7782 - float2(_7785);
                float _7792 = (0.02999999932944774627685546875 * _7767) + 0.0500000007450580596923828125;
                float _17197;
                float _17198;
                _17198 = 0.0;
                _17197 = 0.0;
                for (int _17196 = 0; _17196 < 4; )
                {
                    int2 _7802 = int2(_17196 & 1, _17196 >> 1);
                    float4 _7812 = _1522.read(uint2(clamp(_7785 + _7802, int2(0), _7770 - int2(1))), 0);
                    float2 _7819 = mix(float2(1.0) - _7789, _7789, float2(_7802));
                    float _7825 = (_7812.y - _7767) / _7792;
                    float _7835 = 1.0 + (_7825 * _7825);
                    float _7841 = ((_7819.x * _7819.y) + 0.001000000047497451305389404296875) / (_7835 * _7835);
                    _17198 += _7841;
                    _17197 += (_7812.x * _7841);
                    _17196++;
                    continue;
                }
                _17199 = _17197 / _17198;
                break;
            } while(false);
            float4 _3711 = out.m_3565;
            float3 _7880 = powr(fast::max((powr(fast::max(_3711.xyz, float3(0.0)), float3(2.2000000476837158203125)) * (((_17148 * (1.0 - (in.m_3436 * _334._m16))) * _17199) + _17147)) + _17146, float3(0.0)), float3(0.4545454680919647216796875));
            out.m_3565.x = _7880.x;
            out.m_3565.y = _7880.y;
            out.m_3565.z = _7880.z;
            if (_1026._m31 > 0.0)
            {
                float3 _17252;
                do
                {
                    float _7908 = 1.0 - _4183;
                    if (_7908 <= 0.0)
                    {
                        _17252 = out.m_3565.xyz;
                        break;
                    }
                    float3x3 _7923 = transpose(float3x3(_334._m2[0].xyz, _334._m2[1].xyz, _334._m2[2].xyz));
                    float3 _7930 = _7923 * reflect(-_3576, _17156);
                    float _8000 = _7930.z;
                    float _8026 = fast::max(dot(_7930, _334._m31.xyz), 0.0);
                    float _8030 = 1.0 - abs(_8000);
                    float _17249;
                    do
                    {
                        if (_334._m7.z <= 0.0)
                        {
                            _17249 = 0.0;
                            break;
                        }
                        float3 _8085 = fast::normalize(_7930);
                        float _8087 = _8085.z;
                        float _17248;
                        if (_8087 > 0.0)
                        {
                            float3 _8151 = -(_7923 * _334._m2[3].xyz);
                            float _8091 = _8151.z;
                            _17248 = fast::clamp((fast::max(_334._m35 - _8091, 0.0) + (_334._m37 * exp((-fast::max(fast::max(_8091, _334._m35) - _334._m35, 0.0)) / _334._m37))) / (_8087 * _334._m7.y), 0.0, 1.0);
                        }
                        else
                        {
                            _17248 = 1.0;
                        }
                        _17249 = ((_334._m6.w * _334._m34) * (1.0 - smoothstep(0.0, _334._m7.z, _8087))) * mix(_17248, 1.0, _334._m36);
                        break;
                    } while(false);
                    float3 _17251;
                    _17251 = float3(0.0);
                    for (int _17250 = 0; _17250 < _334._m27; )
                    {
                        float3 _8215 = (_334._m29[_17250]._m1.xyz * _334._m29[_17250]._m1.w) * _334._m13;
                        _17251 += (powr(fast::max(mix(float3(dot(_8215, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _8215, float3(_334._m14)), float3(0.0)), float3(2.2000000476837158203125)) * fast::max(_334._m29[_17250]._m0.z, 0.0));
                        _17250++;
                        continue;
                    }
                    float _7954 = 1.0 - fast::clamp(dot(_17156, _3576), 0.0, 1.0);
                    float _7957 = _7954 * _7954;
                    float3 _7961 = fast::min(_17152.xyz, float3(1.0));
                    float3 _8237 = fast::max(powr(fast::max(out.m_3565.xyz, float3(0.0)), float3(2.2000000476837158203125)) + ((((_7961 + ((float3(1.0) - _7961) * ((_7957 * _7957) * _7954))) * mix(_17251 * float3(0.1500000059604644775390625, 0.1599999964237213134765625, 0.0900000035762786865234375), powr(fast::max(mix((_896.sample(_896Smplr, float3(-_7930.x, _7930.y, _8000), level(fast::clamp(7.0 - log2(_17152.w + 1.0), 0.0, 6.0))).xyz * _334._m30.xyz) + (_334._m33.xyz * ((((((_8026 * _8026) * _8026) * _8026) * _8030) * _8030) + (0.5 * powr(_8026, 64.0)))), _334._m6.xyz, float3(fast::max(_17249, _334._m6.w * _334._m30.w))), float3(0.0)), float3(2.2000000476837158203125)), float3(smoothstep(-0.100000001490116119384765625, 0.100000001490116119384765625, _8000)))) * _1026._m31) * _7908), float3(0.0));
                    _17252 = powr(_8237, float3(0.4545454680919647216796875));
                    break;
                } while(false);
                out.m_3565.x = _17252.x;
                out.m_3565.y = _17252.y;
                out.m_3565.z = _17252.z;
            }
            float4 _3741 = out.m_3565;
            float _8246 = _334._m6.w * _334._m34;
            float3 _8320 = transpose(float3x3(_334._m2[0].xyz, _334._m2[1].xyz, _334._m2[2].xyz)) * _334._m2[3].xyz;
            float3 _8321 = -_8320;
            float _8273 = _8321.z;
            float _8277 = fast::min(_8273, _3571._m0.z);
            float _8281 = fast::max(_8273, _3571._m0.z);
            float _8284 = _8281 - _8277;
            float _17258;
            if (_8284 > 1.0)
            {
                _17258 = ((fast::min(_8281, _334._m35) - fast::min(_8277, _334._m35)) + (_334._m37 * (exp((-fast::max(fast::max(_8277, _334._m35) - _334._m35, 0.0)) / _334._m37) - exp((-fast::max(fast::max(_8281, _334._m35) - _334._m35, 0.0)) / _334._m37)))) / _8284;
            }
            else
            {
                _17258 = exp((-fast::max((0.5 * (_8277 + _8281)) - _334._m35, 0.0)) / _334._m37);
            }
            float3 _3754 = mix(_3741.xyz, _334._m6.xyz, float3(_8246 * smoothstep(_334._m7.x, fast::max(_334._m7.y, _334._m7.x + 1.0), _3581 * mix(_17258, 1.0, _334._m36))));
            out.m_3565.x = _3754.x;
            out.m_3565.y = _3754.y;
            out.m_3565.z = _3754.z;
            if (_334._m42.z > 0.0)
            {
                float _17263;
                do
                {
                    if (_7737)
                    {
                        _17263 = 1.0;
                        break;
                    }
                    float _17259;
                    if (gl_FragCoord.z >= 0.89999997615814208984375)
                    {
                        _17259 = (gl_FragCoord.z - 0.89999997615814208984375) * 10.0;
                    }
                    else
                    {
                        _17259 = gl_FragCoord.z;
                    }
                    float _8445 = (_334._m9.x * _334._m9.y) / ((_17259 * (_334._m9.y - _334._m9.x)) + _334._m9.x);
                    int2 _8448 = int2(_1522.get_width(), _1522.get_height());
                    float2 _8460 = ((gl_FragCoord.xy / float2(_334._m0.zw)) * float2(_8448)) - float2(0.5);
                    int2 _8463 = int2(floor(_8460));
                    float2 _8467 = _8460 - float2(_8463);
                    float _8470 = (0.02999999932944774627685546875 * _8445) + 0.0500000007450580596923828125;
                    float _17261;
                    float _17262;
                    _17262 = 0.0;
                    _17261 = 0.0;
                    for (int _17260 = 0; _17260 < 4; )
                    {
                        int2 _8480 = int2(_17260 & 1, _17260 >> 1);
                        float4 _8490 = _1522.read(uint2(clamp(_8463 + _8480, int2(0), _8448 - int2(1))), 0);
                        float2 _8497 = mix(float2(1.0) - _8467, _8467, float2(_8480));
                        float _8503 = (_8490.y - _8445) / _8470;
                        float _8513 = 1.0 + (_8503 * _8503);
                        float _8519 = ((_8497.x * _8497.y) + 0.001000000047497451305389404296875) / (_8513 * _8513);
                        _17262 += _8519;
                        _17261 += (_8490.x * _8519);
                        _17260++;
                        continue;
                    }
                    _17263 = _17261 / _17262;
                    break;
                } while(false);
                out.m_3565.x = _17263;
                out.m_3565.y = _17263;
                out.m_3565.z = _17263;
            }
            float _17268;
            do
            {
                if (_334._m6.w <= 0.0)
                {
                    _17268 = 0.0;
                    break;
                }
                float _17264;
                do
                {
                    if (_334._m28.y <= 0.0)
                    {
                        _17264 = 0.0;
                        break;
                    }
                    _17264 = smoothstep(_334._m28.x, fast::max(_334._m28.y, _334._m28.x + 1.0), distance(_8321, _3571._m0));
                    break;
                } while(false);
                float _17267;
                do
                {
                    if (_334._m7.w <= 0.0)
                    {
                        _17267 = 0.0;
                        break;
                    }
                    float _17266;
                    _17266 = 0.0;
                    for (int _17265 = 0; _17265 < 16; )
                    {
                        float2 _8636 = mix(_8321.xy, _3571._m0.xy, float2((float(_17265) + 0.5) * 0.0625));
                        float2 _8647 = fast::min(_8636 - _334._m8.xy, _334._m8.zw - _8636);
                        _17266 += (1.0 - smoothstep(0.0, _334._m7.w, fast::min(_8647.x, _8647.y)));
                        _17265++;
                        continue;
                    }
                    _17267 = 1.0 - exp(-(((_17266 * 0.375) * distance(_8321.xy, _3571._m0.xy)) / _334._m7.w));
                    break;
                } while(false);
                _17268 = _334._m6.w * fast::max(_17264, _17267);
                break;
            } while(false);
            if (_17268 > 0.0)
            {
                float4 _3783 = out.m_3565;
                float3 _8687 = fast::normalize(_3571._m0 + _8320);
                float4 _8721 = _896.sample(_896Smplr, float3(-_8687.x, _8687.yz));
                float _8744 = fast::max(dot(_8687, _334._m31.xyz), 0.0);
                float _8748 = 1.0 - abs(_8687.z);
                float _17270;
                do
                {
                    if (_334._m7.z <= 0.0)
                    {
                        _17270 = 0.0;
                        break;
                    }
                    float3 _8803 = fast::normalize(_8687);
                    float _8805 = _8803.z;
                    float _17269;
                    if (_8805 > 0.0)
                    {
                        _17269 = fast::clamp((fast::max(_334._m35 - _8273, 0.0) + (_334._m37 * exp((-fast::max(fast::max(_8273, _334._m35) - _334._m35, 0.0)) / _334._m37))) / (_8805 * _334._m7.y), 0.0, 1.0);
                    }
                    else
                    {
                        _17269 = 1.0;
                    }
                    _17270 = (_8246 * (1.0 - smoothstep(0.0, _334._m7.z, _8805))) * mix(_17269, 1.0, _334._m36);
                    break;
                } while(false);
                float3 _3791 = mix(_3783.xyz, mix((_8721.xyz * _334._m30.xyz) + (_334._m33.xyz * ((((((_8744 * _8744) * _8744) * _8744) * _8748) * _8748) + (0.5 * powr(_8744, 64.0)))), _334._m6.xyz, float3(fast::max(_17270, _334._m6.w * _334._m30.w))), float3(_17268));
                out.m_3565.x = _3791.x;
                out.m_3565.y = _3791.y;
                out.m_3565.z = _3791.z;
            }
        }
        else
        {
            float4 _16186;
            if ((_1026._m14 & 33554432) == 33554432)
            {
                float3 _8935 = transpose(float3x3(_334._m2[0].xyz, _334._m2[1].xyz, _334._m2[2].xyz)) * _334._m2[3].xyz;
                float3 _8936 = -_8935;
                float3 _8891 = fast::normalize(_3571._m0 + _8935);
                float3 _8896 = faceforward(fast::normalize(_3571._m1), _8891, _3571._m1);
                float _8901 = fast::clamp(1.0 + dot(_8896, _8891), 0.0, 1.0);
                float3 _8904 = reflect(_8891, _8896);
                float4 _8952 = _896.sample(_896Smplr, float3(-_8904.x, _8904.yz));
                float _8975 = fast::max(dot(_8904, _334._m31.xyz), 0.0);
                float _8979 = 1.0 - abs(_8904.z);
                float _16185;
                do
                {
                    if (_334._m7.z <= 0.0)
                    {
                        _16185 = 0.0;
                        break;
                    }
                    float3 _9034 = fast::normalize(_8904);
                    float _9036 = _9034.z;
                    float _16184;
                    if (_9036 > 0.0)
                    {
                        float _9040 = _8936.z;
                        _16184 = fast::clamp((fast::max(_334._m35 - _9040, 0.0) + (_334._m37 * exp((-fast::max(fast::max(_9040, _334._m35) - _334._m35, 0.0)) / _334._m37))) / (_9036 * _334._m7.y), 0.0, 1.0);
                    }
                    else
                    {
                        _16184 = 1.0;
                    }
                    _16185 = ((_334._m6.w * _334._m34) * (1.0 - smoothstep(0.0, _334._m7.z, _9036))) * mix(_16184, 1.0, _334._m36);
                    break;
                } while(false);
                float3 _8963 = mix((_8952.xyz * _334._m30.xyz) + (_334._m33.xyz * ((((((_8975 * _8975) * _8975) * _8975) * _8979) * _8979) + (0.5 * powr(_8975, 64.0)))), _334._m6.xyz, float3(fast::max(_16185, _334._m6.w * _334._m30.w)));
                _16186 = float4(_8963, mix(0.07999999821186065673828125, 1.0, (((_8901 * _8901) * _8901) * _8901) * _8901)) * _3571._m8;
            }
            else
            {
                float4 _16183;
                do
                {
                    if ((_1026._m14 & 2048) == 2048)
                    {
                        _16183 = mix(_1163.sample(_1163Smplr, _3571._m6), _1167.sample(_1167Smplr, _3571._m6), float4(_1026._m21));
                        break;
                    }
                    _16183 = _1163.sample(_1163Smplr, _3571._m6);
                    break;
                } while(false);
                _16186 = _16183 * _3571._m8;
            }
            float4 _16189;
            if (_334._m26 == 2)
            {
                float3 _16187;
                do
                {
                    int3 _9198 = clamp(int3(floor(((_3571._m0 - _334._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_334._m5._m3.xyz) - int3(1));
                    int _9225 = (((((_9198.z * int(_334._m5._m3.y)) + _9198.y) * int(_334._m5._m3.x)) + _9198.x) * 2) + 1;
                    if (_1371._m0[_9225] < 3)
                    {
                        _16187 = float3(0.0, 0.20000000298023223876953125, 1.0);
                        break;
                    }
                    else
                    {
                        if (_1371._m0[_9225] < 6)
                        {
                            _16187 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                            break;
                        }
                        else
                        {
                            if (_1371._m0[_9225] < 9)
                            {
                                _16187 = float3(1.0, 0.60000002384185791015625, 0.0);
                                break;
                            }
                        }
                    }
                    _16187 = float3(1.0, 0.100000001490116119384765625, 0.0);
                    break;
                } while(false);
                float3 _9147 = _16187 * (0.5 + dot(_16186.xyz, float3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625)));
                float4 _15879 = _16186;
                _15879.x = _9147.x;
                _15879.y = _9147.y;
                _15879.z = _9147.z;
                _16189 = _15879;
            }
            else
            {
                _16189 = _16186;
            }
            out.m_3565 = _16189;
            if ((_1026._m14 & 65536) == 65536)
            {
                float _9267 = fast::clamp((_3581 - _334._m17) * 0.0078125, 0.0, 1.0);
                float3 _16363;
                float3 _16364;
                float3 _16369;
                if (_9267 < 1.0)
                {
                    float4 _16291;
                    float3 _16292;
                    if ((_1026._m14 & 131072) == 131072)
                    {
                        _16292 = fast::normalize(_3571._m3);
                        _16291 = float4(_16189.xyz, powr(1.0 + _1026._m11, 4.0));
                    }
                    else
                    {
                        float3 _9399 = float3(_3571._m6, 1.0);
                        float3 _9410 = float3(_1026._m9, _1026._m9, 1.0);
                        float3 _9435 = float3(_3571._m6, 2.0);
                        float4 _9436 = _1001.sample(_1001Smplr, _9435.xy, uint(rint(_9435.z)));
                        float3 _9441 = _9436.xyz * _1026._m10;
                        float4 _15885;
                        _15885.x = _9441.x;
                        _15885.y = _9441.y;
                        _15885.z = _9441.z;
                        float2 _9468;
                        _9468.x = _1001.calculate_clamped_lod(_1001Smplr, _3571._m6);
                        _9468.y = _1001.calculate_unclamped_lod(_1001Smplr, _3571._m6);
                        float _9490 = powr(1.0 + (_1026._m11 * _9436.w), 4.0);
                        _16292 = fast::normalize(float3x3(_3571._m4, _3571._m5, _3571._m3) * (((_1001.sample(_1001Smplr, _9399.xy, uint(rint(_9399.z))).xyz * 2.0) - float3(1.0)) * _9410));
                        _16291 = float4(_15885.xyz * powr((_9490 + 8.0) / (powr(1.0 + _1026._m11, 4.0) + 8.0), 0.4545454680919647216796875), _9490 * fast::min(1.0 / (1.0 + (_9490 * ((1.0 / fast::clamp(length(((_1001.sample(_1001Smplr, _9399.xy, uint(rint(_9399.z)), level(0.0)).xyz * 2.0) - float3(1.0)) * _9410), 0.0, 1.0)) - 1.0))), 1.0 / (1.0 + (_9490 * ((1.0 / fast::clamp(length(((_1001.sample(_1001Smplr, _9399.xy, uint(rint(_9399.z)), level(fast::max(1.0, _9468.x))).xyz * 2.0) - float3(1.0)) * _9410), 0.0, 1.0)) - 1.0)))));
                    }
                    float3 _9561 = powr(fast::max(_16291.xyz, float3(0.0)), float3(2.2000000476837158203125));
                    float4 _15900;
                    _15900.x = _9561.x;
                    _15900.y = _9561.y;
                    _15900.z = _9561.z;
                    float _9569 = fract(sin(dot(_3571._m0, float3(12.98980045318603515625, 78.233001708984375, 45.16400146484375))) * 43758.546875) * 6.28318500518798828125;
                    float _9279 = sin(_9569);
                    float _9281 = cos(_9569);
                    float3 _9684 = fast::normalize(_3571._m1);
                    float _9705 = 0.5 * _9684.z;
                    float4 _9743 = _1460.sample(_1460Smplr, _3571._m7);
                    float4 _9750 = _1460.sample(_1460Smplr, _3571._m7);
                    float _9715 = fast::max(0.25, _9743.y) * (1.0 - (_9750.x * _334._m16));
                    float3 _16294;
                    _16294 = float3(0.0);
                    for (int _16293 = 0; _16293 < _334._m27; )
                    {
                        float3 _9803 = (_334._m29[_16293]._m1.xyz * _334._m29[_16293]._m1.w) * _334._m13;
                        _16294 += (powr(fast::max(mix(float3(dot(_9803, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _9803, float3(_334._m14)), float3(0.0)), float3(2.2000000476837158203125)) * fast::max(_334._m29[_16293]._m0.z, 0.0));
                        _16293++;
                        continue;
                    }
                    float3 _9738 = (powr(fast::max((powr(float3(2.0) + _896.sample(_896Smplr, _9684, level(6.0)).xyz, float3(2.0)) * float3(_334._m12)) * _9715, float3(0.0)), float3(2.2000000476837158203125)) * mix(0.5, 1.0, 0.5 + _9705)) + (((_16294 * float3(0.1500000059604644775390625, 0.1599999964237213134765625, 0.0900000035762786865234375)) * powr(fast::max(float3(_9715), float3(0.0)), float3(2.2000000476837158203125))) * (0.5 - _9705));
                    float3 _16306;
                    float3 _16309;
                    if (_334._m23 == 0)
                    {
                        int3 _9844 = clamp(int3(floor(((_3571._m0 - _334._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_334._m5._m3.xyz) - int3(1));
                        int _9865 = ((((_9844.z * int(_334._m5._m3.y)) + _9844.y) * int(_334._m5._m3.x)) + _9844.x) * 2;
                        int _9871 = _9865 + 1;
                        float3 _16307;
                        float3 _16310;
                        _16310 = float3(0.0);
                        _16307 = float3(0.0);
                        float3 _16979;
                        float3 _16980;
                        for (int _16295 = 0; _16295 < _1371._m0[_9871]; _16310 = _16980, _16307 = _16979, _16295++)
                        {
                            int _9614 = _1371._m0[_9865] + _16295;
                            do
                            {
                                float3 _9908 = _2989._m1[_1388._m0[_9614]]._m0.xyz - _3571._m0;
                                float _9917 = fast::clamp(1.0 - (length(_9908) / _2989._m1[_1388._m0[_9614]]._m0.w), 0.0, 1.0);
                                if (_9917 <= 0.0)
                                {
                                    _16980 = _16310;
                                    _16979 = _16307;
                                    break;
                                }
                                float3 _9931 = fast::normalize(_334._m2 * float4(_9908, 0.0)).xyz;
                                float _9946 = dot(_9931, _16292);
                                float _16827;
                                if ((((_1026._m7 & 112) != int(0u)) || ((_1026._m7 & 8) != int(0u))) || (_1026._m14 != 0))
                                {
                                    _16827 = abs(_9946);
                                }
                                else
                                {
                                    _16827 = fast::max(0.0, _9946);
                                }
                                if ((_9917 * _16827) <= 0.0)
                                {
                                    _16980 = _16310;
                                    _16979 = _16307;
                                    break;
                                }
                                float3 _10018 = (_2989._m1[_1388._m0[_9614]]._m1.xyz * _2989._m1[_1388._m0[_9614]]._m1.w) * _334._m13;
                                float3 _10031 = powr(fast::max(mix(float3(dot(_10018, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _10018, float3(_334._m14)) * _9917, float3(0.0)), float3(2.2000000476837158203125));
                                float _16885;
                                do
                                {
                                    if (_2989._m1[_1388._m0[_9614]]._m2.x < 0.0)
                                    {
                                        _16885 = 1.0;
                                        break;
                                    }
                                    float2 _10094 = float2(int2(_2339.get_width(), _2339.get_height()));
                                    float2 _10101 = _2989._m1[_1388._m0[_9614]]._m2 / _10094;
                                    float3 _10111 = _3571._m0 - _2989._m1[_1388._m0[_9614]]._m0.xyz;
                                    float _10123 = ((_2989._m1[_1388._m0[_9614]]._m0.w * 3.0) * (length(_10111) / _2989._m1[_1388._m0[_9614]]._m0.w)) * 0.004999999888241291046142578125;
                                    float3 _10145 = (_3571._m0 + ((_3571._m1 * _10123) * (1.0 - fast::max(dot(_3571._m1, fast::normalize(-_10111)), 0.0)))) - _2989._m1[_1388._m0[_9614]]._m0.xyz;
                                    float _10151 = length(_10145) / _2989._m1[_1388._m0[_9614]]._m0.w;
                                    float3 _10282 = abs(_10145);
                                    float _10284 = _10282.x;
                                    float _10286 = _10282.y;
                                    bool _10287 = _10284 >= _10286;
                                    bool _10295;
                                    if (_10287)
                                    {
                                        _10295 = _10284 >= _10282.z;
                                    }
                                    else
                                    {
                                        _10295 = _10287;
                                    }
                                    int _16830;
                                    if (_10295)
                                    {
                                        _16830 = (_10145.x > 0.0) ? 0 : 1;
                                    }
                                    else
                                    {
                                        bool _10321 = _10286 >= _10284;
                                        bool _10329;
                                        if (_10321)
                                        {
                                            _10329 = _10286 >= _10282.z;
                                        }
                                        else
                                        {
                                            _10329 = _10321;
                                        }
                                        int _16832;
                                        if (_10329)
                                        {
                                            _16832 = (_10145.y > 0.0) ? 2 : 3;
                                        }
                                        else
                                        {
                                            _16832 = (_10145.z > 0.0) ? 4 : 5;
                                        }
                                        _16830 = _16832;
                                    }
                                    float3 _16835;
                                    float3 _16840;
                                    if (_16830 == 0)
                                    {
                                        _16840 = float3(0.0, -1.0, 0.0);
                                        _16835 = float3(0.0, 0.0, -1.0);
                                    }
                                    else
                                    {
                                        float3 _16836;
                                        float3 _16841;
                                        if (_16830 == 1)
                                        {
                                            _16841 = float3(0.0, -1.0, 0.0);
                                            _16836 = float3(0.0, 0.0, 1.0);
                                        }
                                        else
                                        {
                                            float3 _16837;
                                            float3 _16842;
                                            if (_16830 == 2)
                                            {
                                                _16842 = float3(0.0, 0.0, 1.0);
                                                _16837 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                bool _10393 = _16830 == 3;
                                                float3 _16838;
                                                if (_10393)
                                                {
                                                    _16838 = float3(1.0, 0.0, 0.0);
                                                }
                                                else
                                                {
                                                    _16838 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_16830 == 4));
                                                }
                                                _16842 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_10393));
                                                _16837 = _16838;
                                            }
                                            _16841 = _16842;
                                            _16836 = _16837;
                                        }
                                        _16840 = _16841;
                                        _16835 = _16836;
                                    }
                                    float2 _10163 = float2(0.5) / _10094;
                                    float2 _10166 = _10101 + _10163;
                                    float2 _10172 = (_10101 + float2(0.03125)) - _10163;
                                    float _10179 = _9917 * fast::clamp(1.0 - (_3581 * 0.00048828125), 0.0, 1.0);
                                    int _16845;
                                    if (_10179 > 0.300000011920928955078125)
                                    {
                                        _16845 = 1;
                                    }
                                    else
                                    {
                                        _16845 = (_10179 > 0.100000001490116119384765625) ? 2 : 4;
                                    }
                                    int _10192 = max(1, (_334._m18 / _16845));
                                    float _16847;
                                    _16847 = 0.0;
                                    float _10266;
                                    for (int _16846 = 0; _16846 < _10192; _16847 = _10266, _16846++)
                                    {
                                        float3 _10238 = _10145 + (((_16835 * ((_9281 * _2606[_16846].x) - (_9279 * _2606[_16846].y))) - (_16840 * ((_9279 * _2606[_16846].x) + (_9281 * _2606[_16846].y)))) * _10123);
                                        float3 _10410 = abs(_10238);
                                        float _10412 = _10410.x;
                                        float _10414 = _10410.y;
                                        bool _10415 = _10412 >= _10414;
                                        bool _10423;
                                        if (_10415)
                                        {
                                            _10423 = _10412 >= _10410.z;
                                        }
                                        else
                                        {
                                            _10423 = _10415;
                                        }
                                        float _16848;
                                        float _16853;
                                        float _16858;
                                        int _16863;
                                        if (_10423)
                                        {
                                            bool _10429 = _10238.x > 0.0;
                                            float _16849;
                                            if (_10429)
                                            {
                                                _16849 = -_10238.z;
                                            }
                                            else
                                            {
                                                _16849 = _10238.z;
                                            }
                                            _16863 = _10429 ? 0 : 1;
                                            _16858 = _10412;
                                            _16853 = -_10238.y;
                                            _16848 = _16849;
                                        }
                                        else
                                        {
                                            bool _10449 = _10414 >= _10412;
                                            bool _10457;
                                            if (_10449)
                                            {
                                                _10457 = _10414 >= _10410.z;
                                            }
                                            else
                                            {
                                                _10457 = _10449;
                                            }
                                            float _16850;
                                            float _16855;
                                            float _16860;
                                            int _16865;
                                            if (_10457)
                                            {
                                                bool _10463 = _10238.y > 0.0;
                                                float _16856;
                                                if (_10463)
                                                {
                                                    _16856 = _10238.z;
                                                }
                                                else
                                                {
                                                    _16856 = -_10238.z;
                                                }
                                                _16865 = _10463 ? 2 : 3;
                                                _16860 = _10414;
                                                _16855 = _16856;
                                                _16850 = _10238.x;
                                            }
                                            else
                                            {
                                                bool _10481 = _10238.z > 0.0;
                                                float _16852;
                                                if (_10481)
                                                {
                                                    _16852 = _10238.x;
                                                }
                                                else
                                                {
                                                    _16852 = -_10238.x;
                                                }
                                                _16865 = _10481 ? 4 : 5;
                                                _16860 = _10410.z;
                                                _16855 = -_10238.y;
                                                _16850 = _16852;
                                            }
                                            _16863 = _16865;
                                            _16858 = _16860;
                                            _16853 = _16855;
                                            _16848 = _16850;
                                        }
                                        float2 _10506 = (float2(_16848, _16853) / float2(2.0 * _16858)) + float2(0.5);
                                        _10506.y = 1.0 - _10506.y;
                                        float3 _10262 = float3(fast::clamp(_10101 + (_10506 * float2(0.03125)), _10166, _10172), _10151);
                                        float _16868;
                                        do
                                        {
                                            if (_16863 == 0)
                                            {
                                                _16868 = _2339.sample_compare(_2339Smplr, _10262.xy, _10151);
                                                break;
                                            }
                                            else
                                            {
                                                if (_16863 == 1)
                                                {
                                                    _16868 = _2350.sample_compare(_2350Smplr, _10262.xy, _10151);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_16863 == 2)
                                                    {
                                                        _16868 = _2361.sample_compare(_2361Smplr, _10262.xy, _10151);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_16863 == 3)
                                                        {
                                                            _16868 = _2372.sample_compare(_2372Smplr, _10262.xy, _10151);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            if (_16863 == 4)
                                                            {
                                                                _16868 = _2383.sample_compare(_2383Smplr, _10262.xy, _10151);
                                                                break;
                                                            }
                                                            else
                                                            {
                                                                _16868 = _2390.sample_compare(_2390Smplr, _10262.xy, _10151);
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
                                        _10266 = _16847 + _16868;
                                    }
                                    _16885 = _16847 / float(_10192);
                                    break;
                                } while(false);
                                if (_16885 <= 0.0)
                                {
                                    _16980 = _16310;
                                    _16979 = _16307;
                                    break;
                                }
                                _16980 = _16310 + ((_10031 * _16827) * _16885);
                                _16979 = _16307 + (((_10031 * _16885) * _15900.xyz) * powr(fast::max(0.0, dot(fast::normalize(_9931 + _3576), _16292)), _16291.w));
                                break;
                            } while(false);
                        }
                        _16309 = _16310;
                        _16306 = _16307;
                    }
                    else
                    {
                        _16309 = float3(0.0);
                        _16306 = float3(0.0);
                    }
                    float3 _16305;
                    float3 _16308;
                    _16308 = _16309;
                    _16305 = _16306;
                    spvUnsafeArray<uint4, 4> _9582;
                    float3 _17769;
                    float3 _17770;
                    for (int _16296 = 0; _16296 < _3019._m0; _16308 = _17770, _16305 = _17769, _16296++)
                    {
                        _9582[0] = _3026._m0[0u];
                        _9582[1] = _3026._m0[1u];
                        _9582[2] = _3026._m0[2u];
                        _9582[3] = _3026._m0[3u];
                        if ((_9582[_16296 >> 7][(_16296 >> 5) & 3] & (1u << uint(_16296 & 31))) != 0u)
                        {
                            float3 _16799;
                            float3 _16800;
                            do
                            {
                                float3 _10632 = _3019._m1[_16296]._m0.xyz - _3571._m0;
                                float _10641 = fast::clamp(1.0 - (length(_10632) / _3019._m1[_16296]._m0.w), 0.0, 1.0);
                                if (_10641 <= 0.0)
                                {
                                    _16800 = _16308;
                                    _16799 = _16305;
                                    break;
                                }
                                float3 _10655 = fast::normalize(_334._m2 * float4(_10632, 0.0)).xyz;
                                float _10670 = dot(_10655, _16292);
                                float _16647;
                                if ((((_1026._m7 & 112) != int(0u)) || ((_1026._m7 & 8) != int(0u))) || (_1026._m14 != 0))
                                {
                                    _16647 = abs(_10670);
                                }
                                else
                                {
                                    _16647 = fast::max(0.0, _10670);
                                }
                                if ((_10641 * _16647) <= 0.0)
                                {
                                    _16800 = _16308;
                                    _16799 = _16305;
                                    break;
                                }
                                float3 _10742 = (_3019._m1[_16296]._m1.xyz * _3019._m1[_16296]._m1.w) * _334._m13;
                                float3 _10755 = powr(fast::max(mix(float3(dot(_10742, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _10742, float3(_334._m14)) * _10641, float3(0.0)), float3(2.2000000476837158203125));
                                float _16705;
                                do
                                {
                                    if (_3019._m1[_16296]._m2.x < 0.0)
                                    {
                                        _16705 = 1.0;
                                        break;
                                    }
                                    float2 _10818 = float2(int2(_2339.get_width(), _2339.get_height()));
                                    float2 _10825 = _3019._m1[_16296]._m2 / _10818;
                                    float3 _10835 = _3571._m0 - _3019._m1[_16296]._m0.xyz;
                                    float _10847 = ((_3019._m1[_16296]._m0.w * 3.0) * (length(_10835) / _3019._m1[_16296]._m0.w)) * 0.004999999888241291046142578125;
                                    float3 _10869 = (_3571._m0 + ((_3571._m1 * _10847) * (1.0 - fast::max(dot(_3571._m1, fast::normalize(-_10835)), 0.0)))) - _3019._m1[_16296]._m0.xyz;
                                    float _10875 = length(_10869) / _3019._m1[_16296]._m0.w;
                                    float3 _11006 = abs(_10869);
                                    float _11008 = _11006.x;
                                    float _11010 = _11006.y;
                                    bool _11011 = _11008 >= _11010;
                                    bool _11019;
                                    if (_11011)
                                    {
                                        _11019 = _11008 >= _11006.z;
                                    }
                                    else
                                    {
                                        _11019 = _11011;
                                    }
                                    int _16650;
                                    if (_11019)
                                    {
                                        _16650 = (_10869.x > 0.0) ? 0 : 1;
                                    }
                                    else
                                    {
                                        bool _11045 = _11010 >= _11008;
                                        bool _11053;
                                        if (_11045)
                                        {
                                            _11053 = _11010 >= _11006.z;
                                        }
                                        else
                                        {
                                            _11053 = _11045;
                                        }
                                        int _16652;
                                        if (_11053)
                                        {
                                            _16652 = (_10869.y > 0.0) ? 2 : 3;
                                        }
                                        else
                                        {
                                            _16652 = (_10869.z > 0.0) ? 4 : 5;
                                        }
                                        _16650 = _16652;
                                    }
                                    float3 _16655;
                                    float3 _16660;
                                    if (_16650 == 0)
                                    {
                                        _16660 = float3(0.0, -1.0, 0.0);
                                        _16655 = float3(0.0, 0.0, -1.0);
                                    }
                                    else
                                    {
                                        float3 _16656;
                                        float3 _16661;
                                        if (_16650 == 1)
                                        {
                                            _16661 = float3(0.0, -1.0, 0.0);
                                            _16656 = float3(0.0, 0.0, 1.0);
                                        }
                                        else
                                        {
                                            float3 _16657;
                                            float3 _16662;
                                            if (_16650 == 2)
                                            {
                                                _16662 = float3(0.0, 0.0, 1.0);
                                                _16657 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                bool _11117 = _16650 == 3;
                                                float3 _16658;
                                                if (_11117)
                                                {
                                                    _16658 = float3(1.0, 0.0, 0.0);
                                                }
                                                else
                                                {
                                                    _16658 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_16650 == 4));
                                                }
                                                _16662 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_11117));
                                                _16657 = _16658;
                                            }
                                            _16661 = _16662;
                                            _16656 = _16657;
                                        }
                                        _16660 = _16661;
                                        _16655 = _16656;
                                    }
                                    float2 _10887 = float2(0.5) / _10818;
                                    float2 _10890 = _10825 + _10887;
                                    float2 _10896 = (_10825 + float2(0.03125)) - _10887;
                                    float _10903 = _10641 * fast::clamp(1.0 - (_3581 * 0.00048828125), 0.0, 1.0);
                                    int _16665;
                                    if (_10903 > 0.300000011920928955078125)
                                    {
                                        _16665 = 1;
                                    }
                                    else
                                    {
                                        _16665 = (_10903 > 0.100000001490116119384765625) ? 2 : 4;
                                    }
                                    int _10916 = max(1, (_334._m18 / _16665));
                                    float _16667;
                                    _16667 = 0.0;
                                    float _10990;
                                    for (int _16666 = 0; _16666 < _10916; _16667 = _10990, _16666++)
                                    {
                                        float3 _10962 = _10869 + (((_16655 * ((_9281 * _2606[_16666].x) - (_9279 * _2606[_16666].y))) - (_16660 * ((_9279 * _2606[_16666].x) + (_9281 * _2606[_16666].y)))) * _10847);
                                        float3 _11134 = abs(_10962);
                                        float _11136 = _11134.x;
                                        float _11138 = _11134.y;
                                        bool _11139 = _11136 >= _11138;
                                        bool _11147;
                                        if (_11139)
                                        {
                                            _11147 = _11136 >= _11134.z;
                                        }
                                        else
                                        {
                                            _11147 = _11139;
                                        }
                                        float _16668;
                                        float _16673;
                                        float _16678;
                                        int _16683;
                                        if (_11147)
                                        {
                                            bool _11153 = _10962.x > 0.0;
                                            float _16669;
                                            if (_11153)
                                            {
                                                _16669 = -_10962.z;
                                            }
                                            else
                                            {
                                                _16669 = _10962.z;
                                            }
                                            _16683 = _11153 ? 0 : 1;
                                            _16678 = _11136;
                                            _16673 = -_10962.y;
                                            _16668 = _16669;
                                        }
                                        else
                                        {
                                            bool _11173 = _11138 >= _11136;
                                            bool _11181;
                                            if (_11173)
                                            {
                                                _11181 = _11138 >= _11134.z;
                                            }
                                            else
                                            {
                                                _11181 = _11173;
                                            }
                                            float _16670;
                                            float _16675;
                                            float _16680;
                                            int _16685;
                                            if (_11181)
                                            {
                                                bool _11187 = _10962.y > 0.0;
                                                float _16676;
                                                if (_11187)
                                                {
                                                    _16676 = _10962.z;
                                                }
                                                else
                                                {
                                                    _16676 = -_10962.z;
                                                }
                                                _16685 = _11187 ? 2 : 3;
                                                _16680 = _11138;
                                                _16675 = _16676;
                                                _16670 = _10962.x;
                                            }
                                            else
                                            {
                                                bool _11205 = _10962.z > 0.0;
                                                float _16672;
                                                if (_11205)
                                                {
                                                    _16672 = _10962.x;
                                                }
                                                else
                                                {
                                                    _16672 = -_10962.x;
                                                }
                                                _16685 = _11205 ? 4 : 5;
                                                _16680 = _11134.z;
                                                _16675 = -_10962.y;
                                                _16670 = _16672;
                                            }
                                            _16683 = _16685;
                                            _16678 = _16680;
                                            _16673 = _16675;
                                            _16668 = _16670;
                                        }
                                        float2 _11230 = (float2(_16668, _16673) / float2(2.0 * _16678)) + float2(0.5);
                                        _11230.y = 1.0 - _11230.y;
                                        float3 _10986 = float3(fast::clamp(_10825 + (_11230 * float2(0.03125)), _10890, _10896), _10875);
                                        float _16688;
                                        do
                                        {
                                            if (_16683 == 0)
                                            {
                                                _16688 = _2339.sample_compare(_2339Smplr, _10986.xy, _10875);
                                                break;
                                            }
                                            else
                                            {
                                                if (_16683 == 1)
                                                {
                                                    _16688 = _2350.sample_compare(_2350Smplr, _10986.xy, _10875);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_16683 == 2)
                                                    {
                                                        _16688 = _2361.sample_compare(_2361Smplr, _10986.xy, _10875);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_16683 == 3)
                                                        {
                                                            _16688 = _2372.sample_compare(_2372Smplr, _10986.xy, _10875);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            if (_16683 == 4)
                                                            {
                                                                _16688 = _2383.sample_compare(_2383Smplr, _10986.xy, _10875);
                                                                break;
                                                            }
                                                            else
                                                            {
                                                                _16688 = _2390.sample_compare(_2390Smplr, _10986.xy, _10875);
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
                                        _10990 = _16667 + _16688;
                                    }
                                    _16705 = _16667 / float(_10916);
                                    break;
                                } while(false);
                                if (_16705 <= 0.0)
                                {
                                    _16800 = _16308;
                                    _16799 = _16305;
                                    break;
                                }
                                _16800 = _16308 + ((_10755 * _16647) * _16705);
                                _16799 = _16305 + (((_10755 * _16705) * _15900.xyz) * powr(fast::max(0.0, dot(fast::normalize(_10655 + _3576), _16292)), _16291.w));
                                break;
                            } while(false);
                            _17770 = _16800;
                            _17769 = _16799;
                        }
                        else
                        {
                            _17770 = _16308;
                            _17769 = _16305;
                        }
                    }
                    float3 _16359;
                    do
                    {
                        float4 _11406 = _1445.sample(_1445Smplr, _3571._m7);
                        float3 _11414 = ((_11406.xyz * 2.0) - float3(1.0)) * _334._m15;
                        float _11332 = length(_11414);
                        if (_11332 == 0.0)
                        {
                            _16359 = _16308;
                            break;
                        }
                        float _11358 = _11332 * ((dot(_3571._m3, fast::normalize(float3x3(_334._m2[0].xyz, _334._m2[1].xyz, _334._m2[2].xyz) * _11414)) < (-0.25)) ? 0.25 : 1.0);
                        if (_11358 == 0.0)
                        {
                            _16359 = _16308;
                            break;
                        }
                        float3 _11374 = (_3571._m0 * 0.0500000007450580596923828125) + float3(float(_334._m11) * 0.0005000000237487256526947021484375);
                        float3 _11429 = floor(_11374);
                        float3 _11432 = _11374 - _11429;
                        float3 _11440 = (_11432 * _11432) * (float3(3.0) - (_11432 * 2.0));
                        float3 _11514 = fract(_11429 * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11523 = _11514 + float3(dot(_11514, _11514.yxz + float3(19.1900005340576171875)));
                        float _11525 = _11523.x;
                        float _11527 = _11523.y;
                        float _11530 = _11523.z;
                        float3 _11557 = fract((_11429 + float3(1.0, 0.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11566 = _11557 + float3(dot(_11557, _11557.yxz + float3(19.1900005340576171875)));
                        float _11568 = _11566.x;
                        float _11570 = _11566.y;
                        float _11573 = _11566.z;
                        float _11454 = _11440.x;
                        float3 _11600 = fract((_11429 + float3(0.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11609 = _11600 + float3(dot(_11600, _11600.yxz + float3(19.1900005340576171875)));
                        float _11611 = _11609.x;
                        float _11613 = _11609.y;
                        float _11616 = _11609.z;
                        float3 _11643 = fract((_11429 + float3(1.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11652 = _11643 + float3(dot(_11643, _11643.yxz + float3(19.1900005340576171875)));
                        float _11654 = _11652.x;
                        float _11656 = _11652.y;
                        float _11659 = _11652.z;
                        float _11472 = _11440.z;
                        float3 _11686 = fract((_11429 + float3(0.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11695 = _11686 + float3(dot(_11686, _11686.yxz + float3(19.1900005340576171875)));
                        float _11697 = _11695.x;
                        float _11699 = _11695.y;
                        float _11702 = _11695.z;
                        float3 _11729 = fract((_11429 + float3(1.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11738 = _11729 + float3(dot(_11729, _11729.yxz + float3(19.1900005340576171875)));
                        float _11740 = _11738.x;
                        float _11742 = _11738.y;
                        float _11745 = _11738.z;
                        float3 _11772 = fract((_11429 + float3(0.0, 1.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11781 = _11772 + float3(dot(_11772, _11772.yxz + float3(19.1900005340576171875)));
                        float _11783 = _11781.x;
                        float _11785 = _11781.y;
                        float _11788 = _11781.z;
                        float3 _11815 = fract((_11429 + float3(1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11824 = _11815 + float3(dot(_11815, _11815.yxz + float3(19.1900005340576171875)));
                        float _11826 = _11824.x;
                        float _11828 = _11824.y;
                        float _11831 = _11824.z;
                        float _11509 = mix(mix(mix(dot(_11432, float3(-1.0) + (fract(float3((_11525 + _11527) * _11530, (_11525 + _11530) * _11527, (_11527 + _11530) * _11525)) * 2.0)), dot(_11432 - float3(1.0, 0.0, 0.0), float3(-1.0) + (fract(float3((_11568 + _11570) * _11573, (_11568 + _11573) * _11570, (_11570 + _11573) * _11568)) * 2.0)), _11454), mix(dot(_11432 - float3(0.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_11611 + _11613) * _11616, (_11611 + _11616) * _11613, (_11613 + _11616) * _11611)) * 2.0)), dot(_11432 - float3(1.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_11654 + _11656) * _11659, (_11654 + _11659) * _11656, (_11656 + _11659) * _11654)) * 2.0)), _11454), _11472), mix(mix(dot(_11432 - float3(0.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_11697 + _11699) * _11702, (_11697 + _11702) * _11699, (_11699 + _11702) * _11697)) * 2.0)), dot(_11432 - float3(1.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_11740 + _11742) * _11745, (_11740 + _11745) * _11742, (_11742 + _11745) * _11740)) * 2.0)), _11454), mix(dot(_11432 - float3(0.0, 1.0, 1.0), float3(-1.0) + (fract(float3((_11783 + _11785) * _11788, (_11783 + _11788) * _11785, (_11785 + _11788) * _11783)) * 2.0)), dot(_11432 - float3(1.0), float3(-1.0) + (fract(float3((_11826 + _11828) * _11831, (_11826 + _11831) * _11828, (_11828 + _11831) * _11826)) * 2.0)), _11454), _11472), _11440.y);
                        _16359 = _16308 + fast::max(float3(0.0), ((_9738 + _16308) * _11358) * fast::clamp(powr(1.019999980926513671875 - abs(_11509), 5.0), 0.0, 1.0));
                        break;
                    } while(false);
                    bool _11876 = (_1026._m7 & 112) != int(0u);
                    bool _11880 = (_1026._m7 & 8) != int(0u);
                    bool _11883 = _1026._m14 != 0;
                    float3 _16361;
                    float3 _16362;
                    _16362 = _16359;
                    _16361 = _16305;
                    float3 _17783;
                    float3 _17784;
                    float _17929;
                    float _16562;
                    for (int _16360 = 0; _16360 < _334._m27; _16562 = _17929, _16362 = _17784, _16361 = _17783, _16360++)
                    {
                        float3 _11903 = fast::normalize(_334._m2 * float4(_334._m29[_16360]._m0.xyz, 0.0)).xyz;
                        float _11907 = dot(_11903, _16292);
                        float _16530;
                        if ((_11876 || _11880) || _11883)
                        {
                            _16530 = abs(_11907);
                        }
                        else
                        {
                            _16530 = fast::max(0.0, _11907);
                        }
                        if (_16530 <= 0.0)
                        {
                            _17929 = _16562;
                            _17784 = _16362;
                            _17783 = _16361;
                            continue;
                        }
                        float _16576;
                        if (_334._m29[_16360]._m5 > 0.0)
                        {
                            float _12022 = mix(1.0, _1794.sample(_1794Smplr, (((_3571._m0.xy + (_334._m41.xy * (_334._m41.z - _3571._m0.z))) - _334._m40.xy) * _334._m40.zw), level(0.0)).x, _334._m29[_16360]._m5 * fast::clamp(1.0 - ((_3571._m0.z - _334._m41.z) * _334._m41.w), 0.0, 1.0));
                            if (_12022 <= 0.0)
                            {
                                _17929 = _16562;
                                _17784 = _16362;
                                _17783 = _16361;
                                continue;
                            }
                            _16576 = _12022;
                        }
                        else
                        {
                            _16576 = 1.0;
                        }
                        float _16557;
                        do
                        {
                            if (_334._m29[_16360]._m3 == 0)
                            {
                                _16557 = 1.0;
                                break;
                            }
                            float2 _12074 = float2(1.0) / float2(int3(_1909.get_width(), _1909.get_height(), _1909.get_array_size()).xy);
                            bool _16549;
                            float _16558;
                            int _16533 = 0;
                            for (;;)
                            {
                                if (_16533 < _334._m29[_16360]._m3)
                                {
                                    int _12157 = _16533 / 4;
                                    int _12159 = spvSMod(_16533, 4);
                                    float4 _12175 = _334._m29[_16360]._m7[_16533] * float4(_3571._m0 + (_9684 * _334._m29[_16360]._m2[_12157][_12159]), 1.0);
                                    float _12178 = _12175.x * 0.5;
                                    float _12179 = _12178 + 0.5;
                                    float _12182 = _12175.y * 0.5;
                                    float _12183 = 0.5 - _12182;
                                    float _12185 = _12175.z;
                                    float3 _12186 = float3(_12179, _12183, _12185);
                                    float _12202 = _12074.x * 2.0;
                                    float _12203 = fast::min(fast::min(_12179, _12183), fast::min(0.5 - _12178, _12182 + 0.5)) - _12202;
                                    if ((isunordered(_12203, 0.0) || _12203 < 0.0))
                                    {
                                        _16533++;
                                        continue;
                                    }
                                    float _12251 = float(_334._m29[_16360]._m4 + _16533);
                                    int _16534;
                                    float _16535;
                                    _16535 = 0.0;
                                    _16534 = -1;
                                    float _16556;
                                    for (; _16534 <= 1; _16535 = _16556, _16534++)
                                    {
                                        _16556 = _16535;
                                        for (int _16554 = -1; _16554 <= 1; )
                                        {
                                            float4 _12278 = float4(_12186.xy + (float2(float(_16534), float(_16554)) * _12074), _12251, _12185);
                                            _16556 += _1909.sample_compare(_1909Smplr, _12278.xy, uint(rint(_12278.z)), _12185);
                                            _16554++;
                                            continue;
                                        }
                                    }
                                    float _12292 = _16535 * 0.111111111938953399658203125;
                                    int _12223 = _16533 + 1;
                                    bool _12229 = _334._m29[_16360]._m6 > 0.0;
                                    float _16536;
                                    if ((_12223 == _334._m29[_16360]._m3) && _12229)
                                    {
                                        _16536 = mix(1.0, _12292, fast::clamp(_12203 / _334._m29[_16360]._m6, 0.0, 1.0));
                                    }
                                    else
                                    {
                                        _16536 = _12292;
                                    }
                                    float _12099 = _12203 * 10.0;
                                    bool _12101 = _12099 < 1.0;
                                    bool _12108;
                                    if (_12101)
                                    {
                                        _12108 = _12223 < _334._m29[_16360]._m3;
                                    }
                                    else
                                    {
                                        _12108 = _12101;
                                    }
                                    float _16546;
                                    if (_12108)
                                    {
                                        float4 _12317 = _334._m29[_16360]._m7[_12223] * float4(_3571._m0 + (_9684 * _334._m29[_16360]._m2[_12223 / 4][spvSMod(_12223, 4)]), 1.0);
                                        float _12320 = _12317.x * 0.5;
                                        float _12321 = _12320 + 0.5;
                                        float _12324 = _12317.y * 0.5;
                                        float _12325 = 0.5 - _12324;
                                        float _12327 = _12317.z;
                                        float3 _12328 = float3(_12321, _12325, _12327);
                                        float _12345 = fast::min(fast::min(_12321, _12325), fast::min(0.5 - _12320, _12324 + 0.5)) - _12202;
                                        float _16547;
                                        if (_12345 >= 0.0)
                                        {
                                            float _12393 = float(_334._m29[_16360]._m4 + _12223);
                                            int _16541;
                                            float _16542;
                                            _16542 = 0.0;
                                            _16541 = -1;
                                            float _16553;
                                            for (; _16541 <= 1; _16542 = _16553, _16541++)
                                            {
                                                _16553 = _16542;
                                                for (int _16551 = -1; _16551 <= 1; )
                                                {
                                                    float4 _12420 = float4(_12328.xy + (float2(float(_16541), float(_16551)) * _12074), _12393, _12327);
                                                    _16553 += _1909.sample_compare(_1909Smplr, _12420.xy, uint(rint(_12420.z)), _12327);
                                                    _16551++;
                                                    continue;
                                                }
                                            }
                                            float _12434 = _16542 * 0.111111111938953399658203125;
                                            float _16543;
                                            if (((_16533 + 2) == _334._m29[_16360]._m3) && _12229)
                                            {
                                                _16543 = mix(1.0, _12434, fast::clamp(_12345 / _334._m29[_16360]._m6, 0.0, 1.0));
                                            }
                                            else
                                            {
                                                _16543 = _12434;
                                            }
                                            _16547 = mix(_16543, _16536, _12099);
                                        }
                                        else
                                        {
                                            float _16548;
                                            if (_12229)
                                            {
                                                _16548 = mix(1.0, _16536, _12099);
                                            }
                                            else
                                            {
                                                _16548 = _16536;
                                            }
                                            _16547 = _16548;
                                        }
                                        _16546 = _16547;
                                    }
                                    else
                                    {
                                        _16546 = _16536;
                                    }
                                    _16558 = _16546;
                                    _16549 = true;
                                    break;
                                }
                                else
                                {
                                    _16558 = _16562;
                                    _16549 = false;
                                    break;
                                }
                            }
                            if (_16549)
                            {
                                _16557 = _16558;
                                break;
                            }
                            _16557 = 1.0;
                            break;
                        } while(false);
                        float _11949 = _16576 * _16557;
                        if (_11949 <= 0.0)
                        {
                            _17929 = _16557;
                            _17784 = _16362;
                            _17783 = _16361;
                            continue;
                        }
                        float3 _12454 = (_334._m29[_16360]._m1.xyz * _334._m29[_16360]._m1.w) * _334._m13;
                        float3 _12467 = powr(fast::max(mix(float3(dot(_12454, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _12454, float3(_334._m14)), float3(0.0)), float3(2.2000000476837158203125));
                        _17929 = _16557;
                        _17784 = _16362 + ((_12467 * _16530) * _11949);
                        _17783 = _16361 + (((_12467 * _11949) * _15900.xyz) * powr(fast::max(0.0, dot(fast::normalize(_11903 + _3576), _16292)), _16291.w));
                    }
                    _16369 = _16361;
                    _16364 = _16362;
                    _16363 = _9738;
                }
                else
                {
                    _16369 = float3(0.0);
                    _16364 = float3(0.0);
                    _16363 = float3(0.0);
                }
                float3 _16378;
                float3 _16379;
                float3 _16380;
                if (_9267 > 0.0)
                {
                    float3 _9305 = float3(_9267);
                    bool _12519;
                    if (_3591)
                    {
                        _12519 = (_1026._m7 & 120) == 0;
                    }
                    else
                    {
                        _12519 = _3591;
                    }
                    float3 _12522 = fast::normalize(_3571._m1);
                    float3 _16366;
                    _16366 = float3(0.0);
                    float3 _17785;
                    for (int _16365 = 0; _16365 < _334._m27; _16366 = _17785, _16365++)
                    {
                        float _12535 = dot(_334._m29[_16365]._m0.xyz, _12522);
                        float _16508;
                        if (_12519)
                        {
                            _16508 = fast::max(0.0, _12535);
                        }
                        else
                        {
                            _16508 = abs(_12535);
                        }
                        if (_16508 <= 0.0)
                        {
                            _17785 = _16366;
                            continue;
                        }
                        float _16510;
                        if (_334._m29[_16365]._m5 > 0.0)
                        {
                            _16510 = mix(1.0, _1794.sample(_1794Smplr, (((_3571._m0.xy + (_334._m41.xy * (_334._m41.z - _3571._m0.z))) - _334._m40.xy) * _334._m40.zw), level(0.0)).x, _334._m29[_16365]._m5 * fast::clamp(1.0 - ((_3571._m0.z - _334._m41.z) * _334._m41.w), 0.0, 1.0));
                        }
                        else
                        {
                            _16510 = 1.0;
                        }
                        float _16523;
                        if (_16510 > 0.0)
                        {
                            float _16513;
                            do
                            {
                                int _12651 = _334._m29[_16365]._m3 - 1;
                                if (_12651 < 0)
                                {
                                    _16513 = 1.0;
                                    break;
                                }
                                float4 _12732 = _334._m29[_16365]._m7[_12651] * float4(_3571._m0 + (_12522 * _334._m29[_16365]._m2[_12651 / 4][spvSMod(_12651, 4)]), 1.0);
                                float _12735 = _12732.x * 0.5;
                                float _12736 = _12735 + 0.5;
                                float _12739 = _12732.y * 0.5;
                                float _12740 = 0.5 - _12739;
                                float _12742 = _12732.z;
                                float _12760 = fast::min(fast::min(_12736, _12740), fast::min(0.5 - _12735, _12739 + 0.5)) - ((float2(1.0) / float2(int3(_1909.get_width(), _1909.get_height(), _1909.get_array_size()).xy)).x * 2.0);
                                if ((isunordered(_12760, 0.0) || _12760 < 0.0))
                                {
                                    _16513 = 1.0;
                                    break;
                                }
                                float4 _12687 = float4(_12736, _12740, float(_334._m29[_16365]._m4 + _12651), _12742);
                                float _12689 = _1909.sample_compare(_1909Smplr, _12687.xy, uint(rint(_12687.z)), _12742);
                                float _16512;
                                if (_334._m29[_16365]._m6 > 0.0)
                                {
                                    _16512 = mix(1.0, _12689, fast::clamp(_12760 / _334._m29[_16365]._m6, 0.0, 1.0));
                                }
                                else
                                {
                                    _16512 = _12689;
                                }
                                _16513 = _16512;
                                break;
                            } while(false);
                            _16523 = _16510 * _16513;
                        }
                        else
                        {
                            _16523 = _16510;
                        }
                        float3 _12782 = (_334._m29[_16365]._m1.xyz * _334._m29[_16365]._m1.w) * _334._m13;
                        _17785 = _16366 + ((powr(fast::max(mix(float3(dot(_12782, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _12782, float3(_334._m14)), float3(0.0)), float3(2.2000000476837158203125)) * _16508) * _16523);
                    }
                    _16380 = mix(_16363, _3571._m9, _9305);
                    _16379 = mix(_16364, _3571._m10 + _16366, _9305);
                    _16378 = _16369 * (1.0 - _9267);
                }
                else
                {
                    _16380 = _16363;
                    _16379 = _16364;
                    _16378 = _16369;
                }
                float _16431;
                do
                {
                    if (_334._m42.x <= 0.0)
                    {
                        _16431 = 1.0;
                        break;
                    }
                    float _16427;
                    if (gl_FragCoord.z >= 0.89999997615814208984375)
                    {
                        _16427 = (gl_FragCoord.z - 0.89999997615814208984375) * 10.0;
                    }
                    else
                    {
                        _16427 = gl_FragCoord.z;
                    }
                    float _12851 = (_334._m9.x * _334._m9.y) / ((_16427 * (_334._m9.y - _334._m9.x)) + _334._m9.x);
                    int2 _12854 = int2(_1522.get_width(), _1522.get_height());
                    float2 _12866 = ((gl_FragCoord.xy / float2(_334._m0.zw)) * float2(_12854)) - float2(0.5);
                    int2 _12869 = int2(floor(_12866));
                    float2 _12873 = _12866 - float2(_12869);
                    float _12876 = (0.02999999932944774627685546875 * _12851) + 0.0500000007450580596923828125;
                    float _16429;
                    float _16430;
                    _16430 = 0.0;
                    _16429 = 0.0;
                    for (int _16428 = 0; _16428 < 4; )
                    {
                        int2 _12886 = int2(_16428 & 1, _16428 >> 1);
                        float4 _12896 = _1522.read(uint2(clamp(_12869 + _12886, int2(0), _12854 - int2(1))), 0);
                        float2 _12903 = mix(float2(1.0) - _12873, _12873, float2(_12886));
                        float _12909 = (_12896.y - _12851) / _12876;
                        float _12919 = 1.0 + (_12909 * _12909);
                        float _12925 = ((_12903.x * _12903.y) + 0.001000000047497451305389404296875) / (_12919 * _12919);
                        _16430 += _12925;
                        _16429 += (_12896.x * _12925);
                        _16428++;
                        continue;
                    }
                    _16431 = _16429 / _16430;
                    break;
                } while(false);
                float4 _3877 = out.m_3565;
                float3 _12964 = powr(fast::max((powr(fast::max(_3877.xyz, float3(0.0)), float3(2.2000000476837158203125)) * mix(float3(1.0), ((_16380 * (1.0 - (in.m_3436 * _334._m16))) * _16431) + _16379, float3(_1026._m19))) + (_16378 * _1026._m19), float3(0.0)), float3(0.4545454680919647216796875));
                out.m_3565.x = _12964.x;
                out.m_3565.y = _12964.y;
                out.m_3565.z = _12964.z;
            }
            if ((_1026._m14 & 262144) == 262144)
            {
                float4 _3903 = out.m_3565;
                float3 _3905 = _3903.xyz + (_16189.xyz * _1026._m20);
                out.m_3565.x = _3905.x;
                out.m_3565.y = _3905.y;
                out.m_3565.z = _3905.z;
            }
            float4 _3913 = out.m_3565;
            float4 _16506;
            do
            {
                float _13092 = _334._m6.w * _334._m34;
                float3 _13166 = transpose(float3x3(_334._m2[0].xyz, _334._m2[1].xyz, _334._m2[2].xyz)) * _334._m2[3].xyz;
                float3 _13167 = -_13166;
                float _13119 = _13167.z;
                float _13123 = fast::min(_13119, _3571._m0.z);
                float _13127 = fast::max(_13119, _3571._m0.z);
                float _13130 = _13127 - _13123;
                float _16483;
                if (_13130 > 1.0)
                {
                    _16483 = ((fast::min(_13127, _334._m35) - fast::min(_13123, _334._m35)) + (_334._m37 * (exp((-fast::max(fast::max(_13123, _334._m35) - _334._m35, 0.0)) / _334._m37) - exp((-fast::max(fast::max(_13127, _334._m35) - _334._m35, 0.0)) / _334._m37)))) / _13130;
                }
                else
                {
                    _16483 = exp((-fast::max((0.5 * (_13123 + _13127)) - _334._m35, 0.0)) / _334._m37);
                }
                float _13106 = _13092 * smoothstep(_334._m7.x, fast::max(_334._m7.y, _334._m7.x + 1.0), _3581 * mix(_16483, 1.0, _334._m36));
                float _16488;
                do
                {
                    if (_334._m6.w <= 0.0)
                    {
                        _16488 = 0.0;
                        break;
                    }
                    float _16484;
                    do
                    {
                        if (_334._m28.y <= 0.0)
                        {
                            _16484 = 0.0;
                            break;
                        }
                        _16484 = smoothstep(_334._m28.x, fast::max(_334._m28.y, _334._m28.x + 1.0), distance(_13167, _3571._m0));
                        break;
                    } while(false);
                    float _16487;
                    do
                    {
                        if (_334._m7.w <= 0.0)
                        {
                            _16487 = 0.0;
                            break;
                        }
                        float _16486;
                        _16486 = 0.0;
                        for (int _16485 = 0; _16485 < 16; )
                        {
                            float2 _13334 = mix(_13167.xy, _3571._m0.xy, float2((float(_16485) + 0.5) * 0.0625));
                            float2 _13345 = fast::min(_13334 - _334._m8.xy, _334._m8.zw - _13334);
                            _16486 += (1.0 - smoothstep(0.0, _334._m7.w, fast::min(_13345.x, _13345.y)));
                            _16485++;
                            continue;
                        }
                        _16487 = 1.0 - exp(-(((_16486 * 0.375) * distance(_13167.xy, _3571._m0.xy)) / _334._m7.w));
                        break;
                    } while(false);
                    _16488 = _334._m6.w * fast::max(_16484, _16487);
                    break;
                } while(false);
                float _16495;
                if ((_1026._m14 & 16777216) == 16777216)
                {
                    _16495 = 1.0 - smoothstep(_1026._m24, _1026._m25, _3581);
                }
                else
                {
                    _16495 = 1.0;
                }
                if ((_1026._m14 & 67108864) == 67108864)
                {
                    float3 _13006 = mix(_3913.xyz, _334._m6.xyz, float3(_13106));
                    float4 _16140;
                    _16140.x = _13006.x;
                    _16140.y = _13006.y;
                    _16140.z = _13006.z;
                    float3 _13385 = fast::normalize(_3571._m0 + _13166);
                    float4 _13419 = _896.sample(_896Smplr, float3(-_13385.x, _13385.yz));
                    float _13442 = fast::max(dot(_13385, _334._m31.xyz), 0.0);
                    float _13446 = 1.0 - abs(_13385.z);
                    float _16501;
                    do
                    {
                        if (_334._m7.z <= 0.0)
                        {
                            _16501 = 0.0;
                            break;
                        }
                        float3 _13501 = fast::normalize(_13385);
                        float _13503 = _13501.z;
                        float _16500;
                        if (_13503 > 0.0)
                        {
                            _16500 = fast::clamp((fast::max(_334._m35 - _13119, 0.0) + (_334._m37 * exp((-fast::max(fast::max(_13119, _334._m35) - _334._m35, 0.0)) / _334._m37))) / (_13503 * _334._m7.y), 0.0, 1.0);
                        }
                        else
                        {
                            _16500 = 1.0;
                        }
                        _16501 = (_13092 * (1.0 - smoothstep(0.0, _334._m7.z, _13503))) * mix(_16500, 1.0, _334._m36);
                        break;
                    } while(false);
                    _16506 = float4(mix(_16140.xyz, mix((_13419.xyz * _334._m30.xyz) + (_334._m33.xyz * ((((((_13442 * _13442) * _13442) * _13442) * _13446) * _13446) + (0.5 * powr(_13442, 64.0)))), _334._m6.xyz, float3(fast::max(_16501, _334._m6.w * _334._m30.w))), float3(_16488)), _3913.w * _16495);
                    break;
                }
                float4 _16507;
                if (_1026._m26 < 0.0)
                {
                    float3 _13043 = mix(_3913.xyz, _334._m6.xyz, float3(_13106));
                    float4 _16162 = _3913;
                    _16162.x = _13043.x;
                    _16162.y = _13043.y;
                    _16162.z = _13043.z;
                    float3 _13586 = fast::normalize(_3571._m0 + _13166);
                    float4 _13620 = _896.sample(_896Smplr, float3(-_13586.x, _13586.yz));
                    float _13643 = fast::max(dot(_13586, _334._m31.xyz), 0.0);
                    float _13647 = 1.0 - abs(_13586.z);
                    float _16497;
                    do
                    {
                        if (_334._m7.z <= 0.0)
                        {
                            _16497 = 0.0;
                            break;
                        }
                        float3 _13702 = fast::normalize(_13586);
                        float _13704 = _13702.z;
                        float _16496;
                        if (_13704 > 0.0)
                        {
                            _16496 = fast::clamp((fast::max(_334._m35 - _13119, 0.0) + (_334._m37 * exp((-fast::max(fast::max(_13119, _334._m35) - _334._m35, 0.0)) / _334._m37))) / (_13704 * _334._m7.y), 0.0, 1.0);
                        }
                        else
                        {
                            _16496 = 1.0;
                        }
                        _16497 = (_13092 * (1.0 - smoothstep(0.0, _334._m7.z, _13704))) * mix(_16496, 1.0, _334._m36);
                        break;
                    } while(false);
                    float3 _13056 = mix(_16162.xyz, mix((_13620.xyz * _334._m30.xyz) + (_334._m33.xyz * ((((((_13643 * _13643) * _13643) * _13643) * _13647) * _13647) + (0.5 * powr(_13643, 64.0)))), _334._m6.xyz, float3(fast::max(_16497, _334._m6.w * _334._m30.w))), float3(_16488));
                    float4 _16175 = _16162;
                    _16175.x = _13056.x;
                    _16175.y = _13056.y;
                    _16175.z = _13056.z;
                    _16507 = _16175;
                }
                else
                {
                    _16507 = mix(float4(_1026._m26, _1026._m26, _1026._m26, _1026._m27), _3913, float4(((1.0 - _13106) * (1.0 - _16488)) * _16495));
                }
                _16506 = _16507;
                break;
            } while(false);
            out.m_3565 = _16506;
        }
        if (_334._m26 == 1)
        {
            float3 _17271;
            do
            {
                int3 _13831 = clamp(int3(floor(((_3571._m0 - _334._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_334._m5._m3.xyz) - int3(1));
                int _13858 = (((((_13831.z * int(_334._m5._m3.y)) + _13831.y) * int(_334._m5._m3.x)) + _13831.x) * 2) + 1;
                if (_1371._m0[_13858] < 3)
                {
                    _17271 = float3(0.0, 0.20000000298023223876953125, 1.0);
                    break;
                }
                else
                {
                    if (_1371._m0[_13858] < 6)
                    {
                        _17271 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                        break;
                    }
                    else
                    {
                        if (_1371._m0[_13858] < 9)
                        {
                            _17271 = float3(1.0, 0.60000002384185791015625, 0.0);
                            break;
                        }
                    }
                }
                _17271 = float3(1.0, 0.100000001490116119384765625, 0.0);
                break;
            } while(false);
            out.m_3565.x = _17271.x;
            out.m_3565.y = _17271.y;
            out.m_3565.z = _17271.z;
        }
        break;
    } while(false);
    return out;
}


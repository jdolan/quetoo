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

struct _327
{
    float4 _m0;
    float4 _m1;
    float4 _m2;
    float4 _m3;
};

struct _332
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

struct _334
{
    int4 _m0;
    float4x4 _m1;
    float4x4 _m2;
    float4x4 _m3;
    float4x4 _m4;
    _327 _m5;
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
    _332 _m29[2];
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

struct _1037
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

struct _1387
{
    int _m0[1];
};

struct _1404
{
    int _m0[1];
};

struct _2848
{
    float4 _m0;
    float4 _m1;
    float2 _m2;
};

struct _2850
{
    int _m0;
    _2848 _m1[1];
};

struct _2880
{
    int _m0;
    _2848 _m1[1];
};

struct _2887
{
    uint4 _m0[4];
    float _m1;
};

constant float _15711 = {};
constant float3 _15720 = {};
constant float4 _15745 = {};
constant float4 _17647 = {};

constant spvUnsafeArray<float2, 16> _2467 = spvUnsafeArray<float2, 16>({ float2(0.2770744860172271728515625, 0.69514548778533935546875), float2(-0.59327852725982666015625, -0.1203283965587615966796875), float2(0.449474990367889404296875, 0.246909797191619873046875), float2(-0.1460638940334320068359375, -0.5679666996002197265625), float2(0.64004981517791748046875, -0.407194793224334716796875), float2(-0.3631913959980010986328125, 0.79357779026031494140625), float2(0.124885700643062591552734375, -0.897523820400238037109375), float2(-0.7720317840576171875, 0.443845808506011962890625), float2(0.88518059253692626953125, 0.1653372943401336669921875), float2(-0.52380120754241943359375, -0.726029574871063232421875), float2(0.3642682135105133056640625, 0.596805393695831298828125), float2(-0.833170115947723388671875, -0.33283460140228271484375), float2(0.552725970745086669921875, -0.698580920696258544921875), float2(-0.24071229994297027587890625, 0.3153156936168670654296875), float2(0.72694051265716552734375, -0.14306400716304779052734375), float2(-0.64446747303009033203125, 0.64446747303009033203125) });

struct main0_out
{
    float4 m_3484 [[color(0)]];
    float m_3440 [[color(1)]];
};

struct main0_in
{
    float3 m_3490_m0 [[user(locn0)]];
    float3 m_3490_m1 [[user(locn1)]];
    float3 m_3490_m2 [[user(locn2)]];
    float3 m_3490_m3 [[user(locn3)]];
    float3 m_3490_m4 [[user(locn4)]];
    float3 m_3490_m5 [[user(locn5)]];
    float2 m_3490_m6 [[user(locn6)]];
    float3 m_3490_m7 [[user(locn7)]];
    float4 m_3490_m8 [[user(locn8)]];
    float3 m_3490_m9 [[user(locn9)]];
    float3 m_3490_m10 [[user(locn10)]];
    float m_3490_m11 [[user(locn11)]];
    float m_3429 [[user(locn13)]];
};

fragment main0_out main0(main0_in in [[stage_in]], constant _334& _336 [[buffer(0)]], constant _2887& _2889 [[buffer(1)]], constant _1037& _1039 [[buffer(2)]], const device _2850& _2852 [[buffer(3)]], const device _2880& _2882 [[buffer(4)]], const device _1387& _1389 [[buffer(5)]], const device _1404& _1406 [[buffer(6)]], texture2d_array<float> _1014 [[texture(0)]], depth2d<float> _2200 [[texture(1)]], depth2d<float> _2211 [[texture(2)]], depth2d<float> _2222 [[texture(3)]], depth2d<float> _2233 [[texture(4)]], depth2d<float> _2244 [[texture(5)]], depth2d<float> _2251 [[texture(6)]], texture3d<float> _1463 [[texture(7)]], texture3d<float> _1478 [[texture(8)]], texturecube<float> _909 [[texture(9)]], texture2d<float> _1176 [[texture(10)]], texture2d<float> _1180 [[texture(11)]], depth2d_array<float> _1770 [[texture(12)]], texture2d<float> _1655 [[texture(13)]], sampler _1014Smplr [[sampler(0)]], sampler _2200Smplr [[sampler(1)]], sampler _2211Smplr [[sampler(2)]], sampler _2222Smplr [[sampler(3)]], sampler _2233Smplr [[sampler(4)]], sampler _2244Smplr [[sampler(5)]], sampler _2251Smplr [[sampler(6)]], sampler _1463Smplr [[sampler(7)]], sampler _1478Smplr [[sampler(8)]], sampler _909Smplr [[sampler(9)]], sampler _1176Smplr [[sampler(10)]], sampler _1180Smplr [[sampler(11)]], sampler _1770Smplr [[sampler(12)]], sampler _1655Smplr [[sampler(13)]], float4 gl_FragCoord [[position]])
{
    main0_out out = {};
    _259 _3490 = {};
    _3490._m0 = in.m_3490_m0;
    _3490._m1 = in.m_3490_m1;
    _3490._m2 = in.m_3490_m2;
    _3490._m3 = in.m_3490_m3;
    _3490._m4 = in.m_3490_m4;
    _3490._m5 = in.m_3490_m5;
    _3490._m6 = in.m_3490_m6;
    _3490._m7 = in.m_3490_m7;
    _3490._m8 = in.m_3490_m8;
    _3490._m9 = in.m_3490_m9;
    _3490._m10 = in.m_3490_m10;
    _3490._m11 = in.m_3490_m11;
    do
    {
        out.m_3440 = gl_FragCoord.z;
        bool _3447 = _2889._m1 > 0.0;
        bool _3457;
        if (_3447)
        {
            _3457 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy, float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) < _2889._m1;
        }
        else
        {
            _3457 = _3447;
        }
        if (_3457)
        {
            discard_fragment();
        }
        bool _3463 = _2889._m1 < 0.0;
        bool _3474;
        if (_3463)
        {
            _3474 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy, float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) >= (1.0 + _2889._m1);
        }
        else
        {
            _3474 = _3463;
        }
        if (_3474)
        {
            discard_fragment();
        }
        if (_336._m25 != 0)
        {
            out.m_3484 = float4(1.0);
            break;
        }
        float3 _3495 = fast::normalize(-_3490._m2);
        float _3500 = length(_3490._m2);
        bool _3510 = _1039._m14 == 0;
        if (_3510)
        {
            float3 _3966 = float3(_3490._m6, 0.0);
            float4 _3967 = _1014.sample(_1014Smplr, _3966.xy, uint(rint(_3966.z)));
            if ((_1039._m7 & 1024) == 1024)
            {
                if (_3967.w < _1039._m8)
                {
                    discard_fragment();
                }
            }
            float4 _16489;
            do
            {
                if (int3(_1014.get_width(), _1014.get_height(), _1014.get_array_size()).z < 4)
                {
                    _16489 = float4(0.0);
                    break;
                }
                float3 _3984 = float3(_3490._m6, 3.0);
                _16489 = _1014.sample(_1014Smplr, _3984.xy, uint(rint(_3984.z)));
                break;
            } while(false);
            float3 _3545 = _3967.xyz * (1.0 - _16489.w);
            _3967.x = _3545.x;
            _3967.y = _3545.y;
            _3967.z = _3545.z;
            float3 _3564 = _3967.xyz + ((_1039._m33[0] * _16489.x).xyz * _16489.w);
            float4 _15080 = _3967;
            _15080.x = _3564.x;
            _15080.y = _3564.y;
            _15080.z = _3564.z;
            float3 _3583 = _15080.xyz + ((_1039._m33[1] * _16489.y).xyz * _16489.w);
            float4 _15088 = _15080;
            _15088.x = _3583.x;
            _15088.y = _3583.y;
            _15088.z = _3583.z;
            float3 _3602 = _15088.xyz + ((_1039._m33[2] * _16489.z).xyz * _16489.w);
            float4 _15096 = _15088;
            _15096.x = _3602.x;
            _15096.y = _3602.y;
            _15096.z = _3602.z;
            float4 _16494;
            if (_336._m26 == 2)
            {
                float3 _16492;
                do
                {
                    int3 _4047 = clamp(int3(floor(((_3490._m0 - _336._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_336._m5._m3.xyz) - int3(1));
                    int _4074 = (((((_4047.z * int(_336._m5._m3.y)) + _4047.y) * int(_336._m5._m3.x)) + _4047.x) * 2) + 1;
                    if (_1389._m0[_4074] < 3)
                    {
                        _16492 = float3(0.0, 0.20000000298023223876953125, 1.0);
                        break;
                    }
                    else
                    {
                        if (_1389._m0[_4074] < 6)
                        {
                            _16492 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                            break;
                        }
                        else
                        {
                            if (_1389._m0[_4074] < 9)
                            {
                                _16492 = float3(1.0, 0.60000002384185791015625, 0.0);
                                break;
                            }
                        }
                    }
                    _16492 = float3(1.0, 0.100000001490116119384765625, 0.0);
                    break;
                } while(false);
                float3 _3996 = _16492 * (0.5 + dot(_15096.xyz, float3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625)));
                float4 _15105 = _15096;
                _15105.x = _3996.x;
                _15105.y = _3996.y;
                _15105.z = _3996.z;
                _16494 = _15105;
            }
            else
            {
                _16494 = _15096;
            }
            out.m_3484 = _16494 * _3490._m8;
            float _4111 = fast::clamp((_3500 - _336._m17) * 0.0078125, 0.0, 1.0);
            float3 _16632;
            float3 _16633;
            float3 _16638;
            float4 _16653;
            float3 _16657;
            if (_4111 < 1.0)
            {
                float4 _16560;
                float3 _16561;
                if ((_1039._m14 & 131072) == 131072)
                {
                    _16561 = fast::normalize(_3490._m3);
                    _16560 = float4(_16494.xyz, powr(1.0 + _1039._m11, 4.0));
                }
                else
                {
                    float3 _4243 = float3(_3490._m6, 1.0);
                    float3 _4254 = float3(_1039._m9, _1039._m9, 1.0);
                    float3 _4279 = float3(_3490._m6, 2.0);
                    float4 _4280 = _1014.sample(_1014Smplr, _4279.xy, uint(rint(_4279.z)));
                    float3 _4285 = _4280.xyz * _1039._m10;
                    float4 _15111;
                    _15111.x = _4285.x;
                    _15111.y = _4285.y;
                    _15111.z = _4285.z;
                    float2 _4312;
                    _4312.x = _1014.calculate_clamped_lod(_1014Smplr, _3490._m6);
                    _4312.y = _1014.calculate_unclamped_lod(_1014Smplr, _3490._m6);
                    float _4334 = powr(1.0 + (_1039._m11 * _4280.w), 4.0);
                    _16561 = fast::normalize(float3x3(_3490._m4, _3490._m5, _3490._m3) * (((_1014.sample(_1014Smplr, _4243.xy, uint(rint(_4243.z))).xyz * 2.0) - float3(1.0)) * _4254));
                    _16560 = float4(_15111.xyz * powr((_4334 + 8.0) / (powr(1.0 + _1039._m11, 4.0) + 8.0), 0.4545454680919647216796875), _4334 * fast::min(1.0 / (1.0 + (_4334 * ((1.0 / fast::clamp(length(((_1014.sample(_1014Smplr, _4243.xy, uint(rint(_4243.z)), level(0.0)).xyz * 2.0) - float3(1.0)) * _4254), 0.0, 1.0)) - 1.0))), 1.0 / (1.0 + (_4334 * ((1.0 / fast::clamp(length(((_1014.sample(_1014Smplr, _4243.xy, uint(rint(_4243.z)), level(fast::max(1.0, _4312.x))).xyz * 2.0) - float3(1.0)) * _4254), 0.0, 1.0)) - 1.0)))));
                }
                float3 _4405 = powr(fast::max(_16560.xyz, float3(0.0)), float3(2.2000000476837158203125));
                float4 _15126 = _16560;
                _15126.x = _4405.x;
                _15126.y = _4405.y;
                _15126.z = _4405.z;
                float _4413 = fract(sin(dot(_3490._m0, float3(12.98980045318603515625, 78.233001708984375, 45.16400146484375))) * 43758.546875) * 6.28318500518798828125;
                float _4123 = sin(_4413);
                float _4125 = cos(_4413);
                float3 _4528 = fast::normalize(_3490._m1);
                float _4549 = 0.5 * _4528.z;
                float4 _4587 = _1478.sample(_1478Smplr, _3490._m7);
                float4 _4594 = _1478.sample(_1478Smplr, _3490._m7);
                float _4559 = fast::max(0.25, _4587.y) * (1.0 - (_4594.x * _336._m16));
                float3 _16563;
                _16563 = float3(0.0);
                for (int _16562 = 0; _16562 < _336._m27; )
                {
                    float3 _4647 = (_336._m29[_16562]._m1.xyz * _336._m29[_16562]._m1.w) * _336._m13;
                    _16563 += (powr(fast::max(mix(float3(dot(_4647, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _4647, float3(_336._m14)), float3(0.0)), float3(2.2000000476837158203125)) * fast::max(_336._m29[_16562]._m0.z, 0.0));
                    _16562++;
                    continue;
                }
                float3 _4582 = (powr(fast::max((powr(float3(2.0) + _909.sample(_909Smplr, _4528, level(6.0)).xyz, float3(2.0)) * float3(_336._m12)) * _4559, float3(0.0)), float3(2.2000000476837158203125)) * mix(0.5, 1.0, 0.5 + _4549)) + (((_16563 * float3(0.1500000059604644775390625, 0.1599999964237213134765625, 0.0900000035762786865234375)) * powr(fast::max(float3(_4559), float3(0.0)), float3(2.2000000476837158203125))) * (0.5 - _4549));
                float3 _16575;
                float3 _16578;
                if (_336._m23 == 0)
                {
                    int3 _4688 = clamp(int3(floor(((_3490._m0 - _336._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_336._m5._m3.xyz) - int3(1));
                    int _4709 = ((((_4688.z * int(_336._m5._m3.y)) + _4688.y) * int(_336._m5._m3.x)) + _4688.x) * 2;
                    int _4715 = _4709 + 1;
                    float3 _16576;
                    float3 _16579;
                    _16579 = float3(0.0);
                    _16576 = float3(0.0);
                    float3 _17186;
                    float3 _17187;
                    for (int _16564 = 0; _16564 < _1389._m0[_4715]; _16579 = _17187, _16576 = _17186, _16564++)
                    {
                        int _4458 = _1389._m0[_4709] + _16564;
                        do
                        {
                            float3 _4752 = _2852._m1[_1406._m0[_4458]]._m0.xyz - _3490._m0;
                            float _4761 = fast::clamp(1.0 - (length(_4752) / _2852._m1[_1406._m0[_4458]]._m0.w), 0.0, 1.0);
                            if (_4761 <= 0.0)
                            {
                                _17187 = _16579;
                                _17186 = _16576;
                                break;
                            }
                            float3 _4775 = fast::normalize(_336._m2 * float4(_4752, 0.0)).xyz;
                            float _4790 = dot(_4775, _16561);
                            float _17034;
                            if ((((_1039._m7 & 112) != int(0u)) || ((_1039._m7 & 8) != int(0u))) || (_1039._m14 != 0))
                            {
                                _17034 = abs(_4790);
                            }
                            else
                            {
                                _17034 = fast::max(0.0, _4790);
                            }
                            if ((_4761 * _17034) <= 0.0)
                            {
                                _17187 = _16579;
                                _17186 = _16576;
                                break;
                            }
                            float3 _4862 = (_2852._m1[_1406._m0[_4458]]._m1.xyz * _2852._m1[_1406._m0[_4458]]._m1.w) * _336._m13;
                            float3 _4875 = powr(fast::max(mix(float3(dot(_4862, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _4862, float3(_336._m14)) * _4761, float3(0.0)), float3(2.2000000476837158203125));
                            float _17092;
                            do
                            {
                                if (_2852._m1[_1406._m0[_4458]]._m2.x < 0.0)
                                {
                                    _17092 = 1.0;
                                    break;
                                }
                                float2 _4938 = float2(int2(_2200.get_width(), _2200.get_height()));
                                float2 _4945 = _2852._m1[_1406._m0[_4458]]._m2 / _4938;
                                float3 _4955 = _3490._m0 - _2852._m1[_1406._m0[_4458]]._m0.xyz;
                                float _4967 = ((_2852._m1[_1406._m0[_4458]]._m0.w * 3.0) * (length(_4955) / _2852._m1[_1406._m0[_4458]]._m0.w)) * 0.004999999888241291046142578125;
                                float3 _4989 = (_3490._m0 + ((_3490._m1 * _4967) * (1.0 - fast::max(dot(_3490._m1, fast::normalize(-_4955)), 0.0)))) - _2852._m1[_1406._m0[_4458]]._m0.xyz;
                                float _4995 = length(_4989) / _2852._m1[_1406._m0[_4458]]._m0.w;
                                float3 _5126 = abs(_4989);
                                float _5128 = _5126.x;
                                float _5130 = _5126.y;
                                bool _5131 = _5128 >= _5130;
                                bool _5139;
                                if (_5131)
                                {
                                    _5139 = _5128 >= _5126.z;
                                }
                                else
                                {
                                    _5139 = _5131;
                                }
                                int _17037;
                                if (_5139)
                                {
                                    _17037 = (_4989.x > 0.0) ? 0 : 1;
                                }
                                else
                                {
                                    bool _5165 = _5130 >= _5128;
                                    bool _5173;
                                    if (_5165)
                                    {
                                        _5173 = _5130 >= _5126.z;
                                    }
                                    else
                                    {
                                        _5173 = _5165;
                                    }
                                    int _17039;
                                    if (_5173)
                                    {
                                        _17039 = (_4989.y > 0.0) ? 2 : 3;
                                    }
                                    else
                                    {
                                        _17039 = (_4989.z > 0.0) ? 4 : 5;
                                    }
                                    _17037 = _17039;
                                }
                                float3 _17042;
                                float3 _17047;
                                if (_17037 == 0)
                                {
                                    _17047 = float3(0.0, -1.0, 0.0);
                                    _17042 = float3(0.0, 0.0, -1.0);
                                }
                                else
                                {
                                    float3 _17043;
                                    float3 _17048;
                                    if (_17037 == 1)
                                    {
                                        _17048 = float3(0.0, -1.0, 0.0);
                                        _17043 = float3(0.0, 0.0, 1.0);
                                    }
                                    else
                                    {
                                        float3 _17044;
                                        float3 _17049;
                                        if (_17037 == 2)
                                        {
                                            _17049 = float3(0.0, 0.0, 1.0);
                                            _17044 = float3(1.0, 0.0, 0.0);
                                        }
                                        else
                                        {
                                            bool _5237 = _17037 == 3;
                                            float3 _17045;
                                            if (_5237)
                                            {
                                                _17045 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                _17045 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_17037 == 4));
                                            }
                                            _17049 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_5237));
                                            _17044 = _17045;
                                        }
                                        _17048 = _17049;
                                        _17043 = _17044;
                                    }
                                    _17047 = _17048;
                                    _17042 = _17043;
                                }
                                float2 _5007 = float2(0.5) / _4938;
                                float2 _5010 = _4945 + _5007;
                                float2 _5016 = (_4945 + float2(0.03125)) - _5007;
                                float _5023 = _4761 * fast::clamp(1.0 - (_3500 * 0.00048828125), 0.0, 1.0);
                                int _17052;
                                if (_5023 > 0.300000011920928955078125)
                                {
                                    _17052 = 1;
                                }
                                else
                                {
                                    _17052 = (_5023 > 0.100000001490116119384765625) ? 2 : 4;
                                }
                                int _5036 = max(1, (_336._m18 / _17052));
                                float _17054;
                                _17054 = 0.0;
                                float _5110;
                                for (int _17053 = 0; _17053 < _5036; _17054 = _5110, _17053++)
                                {
                                    float3 _5082 = _4989 + (((_17042 * ((_4125 * _2467[_17053].x) - (_4123 * _2467[_17053].y))) - (_17047 * ((_4123 * _2467[_17053].x) + (_4125 * _2467[_17053].y)))) * _4967);
                                    float3 _5254 = abs(_5082);
                                    float _5256 = _5254.x;
                                    float _5258 = _5254.y;
                                    bool _5259 = _5256 >= _5258;
                                    bool _5267;
                                    if (_5259)
                                    {
                                        _5267 = _5256 >= _5254.z;
                                    }
                                    else
                                    {
                                        _5267 = _5259;
                                    }
                                    float _17055;
                                    float _17060;
                                    float _17065;
                                    int _17070;
                                    if (_5267)
                                    {
                                        bool _5273 = _5082.x > 0.0;
                                        float _17056;
                                        if (_5273)
                                        {
                                            _17056 = -_5082.z;
                                        }
                                        else
                                        {
                                            _17056 = _5082.z;
                                        }
                                        _17070 = _5273 ? 0 : 1;
                                        _17065 = _5256;
                                        _17060 = -_5082.y;
                                        _17055 = _17056;
                                    }
                                    else
                                    {
                                        bool _5293 = _5258 >= _5256;
                                        bool _5301;
                                        if (_5293)
                                        {
                                            _5301 = _5258 >= _5254.z;
                                        }
                                        else
                                        {
                                            _5301 = _5293;
                                        }
                                        float _17057;
                                        float _17062;
                                        float _17067;
                                        int _17072;
                                        if (_5301)
                                        {
                                            bool _5307 = _5082.y > 0.0;
                                            float _17063;
                                            if (_5307)
                                            {
                                                _17063 = _5082.z;
                                            }
                                            else
                                            {
                                                _17063 = -_5082.z;
                                            }
                                            _17072 = _5307 ? 2 : 3;
                                            _17067 = _5258;
                                            _17062 = _17063;
                                            _17057 = _5082.x;
                                        }
                                        else
                                        {
                                            bool _5325 = _5082.z > 0.0;
                                            float _17059;
                                            if (_5325)
                                            {
                                                _17059 = _5082.x;
                                            }
                                            else
                                            {
                                                _17059 = -_5082.x;
                                            }
                                            _17072 = _5325 ? 4 : 5;
                                            _17067 = _5254.z;
                                            _17062 = -_5082.y;
                                            _17057 = _17059;
                                        }
                                        _17070 = _17072;
                                        _17065 = _17067;
                                        _17060 = _17062;
                                        _17055 = _17057;
                                    }
                                    float2 _5350 = (float2(_17055, _17060) / float2(2.0 * _17065)) + float2(0.5);
                                    _5350.y = 1.0 - _5350.y;
                                    float3 _5106 = float3(fast::clamp(_4945 + (_5350 * float2(0.03125)), _5010, _5016), _4995);
                                    float _17075;
                                    do
                                    {
                                        if (_17070 == 0)
                                        {
                                            _17075 = _2200.sample_compare(_2200Smplr, _5106.xy, _4995);
                                            break;
                                        }
                                        else
                                        {
                                            if (_17070 == 1)
                                            {
                                                _17075 = _2211.sample_compare(_2211Smplr, _5106.xy, _4995);
                                                break;
                                            }
                                            else
                                            {
                                                if (_17070 == 2)
                                                {
                                                    _17075 = _2222.sample_compare(_2222Smplr, _5106.xy, _4995);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_17070 == 3)
                                                    {
                                                        _17075 = _2233.sample_compare(_2233Smplr, _5106.xy, _4995);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_17070 == 4)
                                                        {
                                                            _17075 = _2244.sample_compare(_2244Smplr, _5106.xy, _4995);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            _17075 = _2251.sample_compare(_2251Smplr, _5106.xy, _4995);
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
                                    _5110 = _17054 + _17075;
                                }
                                _17092 = _17054 / float(_5036);
                                break;
                            } while(false);
                            if (_17092 <= 0.0)
                            {
                                _17187 = _16579;
                                _17186 = _16576;
                                break;
                            }
                            _17187 = _16579 + ((_4875 * _17034) * _17092);
                            _17186 = _16576 + (((_4875 * _17092) * _15126.xyz) * powr(fast::max(0.0, dot(fast::normalize(_4775 + _3495), _16561)), _16560.w));
                            break;
                        } while(false);
                    }
                    _16578 = _16579;
                    _16575 = _16576;
                }
                else
                {
                    _16578 = float3(0.0);
                    _16575 = float3(0.0);
                }
                float3 _16574;
                float3 _16577;
                _16577 = _16578;
                _16574 = _16575;
                spvUnsafeArray<uint4, 4> _4426;
                float3 _17379;
                float3 _17380;
                for (int _16565 = 0; _16565 < _2882._m0; _16577 = _17380, _16574 = _17379, _16565++)
                {
                    _4426[0] = _2889._m0[0u];
                    _4426[1] = _2889._m0[1u];
                    _4426[2] = _2889._m0[2u];
                    _4426[3] = _2889._m0[3u];
                    if ((_4426[_16565 >> 7][(_16565 >> 5) & 3] & (1u << uint(_16565 & 31))) != 0u)
                    {
                        float3 _17006;
                        float3 _17007;
                        do
                        {
                            float3 _5476 = _2882._m1[_16565]._m0.xyz - _3490._m0;
                            float _5485 = fast::clamp(1.0 - (length(_5476) / _2882._m1[_16565]._m0.w), 0.0, 1.0);
                            if (_5485 <= 0.0)
                            {
                                _17007 = _16577;
                                _17006 = _16574;
                                break;
                            }
                            float3 _5499 = fast::normalize(_336._m2 * float4(_5476, 0.0)).xyz;
                            float _5514 = dot(_5499, _16561);
                            float _16854;
                            if ((((_1039._m7 & 112) != int(0u)) || ((_1039._m7 & 8) != int(0u))) || (_1039._m14 != 0))
                            {
                                _16854 = abs(_5514);
                            }
                            else
                            {
                                _16854 = fast::max(0.0, _5514);
                            }
                            if ((_5485 * _16854) <= 0.0)
                            {
                                _17007 = _16577;
                                _17006 = _16574;
                                break;
                            }
                            float3 _5586 = (_2882._m1[_16565]._m1.xyz * _2882._m1[_16565]._m1.w) * _336._m13;
                            float3 _5599 = powr(fast::max(mix(float3(dot(_5586, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _5586, float3(_336._m14)) * _5485, float3(0.0)), float3(2.2000000476837158203125));
                            float _16912;
                            do
                            {
                                if (_2882._m1[_16565]._m2.x < 0.0)
                                {
                                    _16912 = 1.0;
                                    break;
                                }
                                float2 _5662 = float2(int2(_2200.get_width(), _2200.get_height()));
                                float2 _5669 = _2882._m1[_16565]._m2 / _5662;
                                float3 _5679 = _3490._m0 - _2882._m1[_16565]._m0.xyz;
                                float _5691 = ((_2882._m1[_16565]._m0.w * 3.0) * (length(_5679) / _2882._m1[_16565]._m0.w)) * 0.004999999888241291046142578125;
                                float3 _5713 = (_3490._m0 + ((_3490._m1 * _5691) * (1.0 - fast::max(dot(_3490._m1, fast::normalize(-_5679)), 0.0)))) - _2882._m1[_16565]._m0.xyz;
                                float _5719 = length(_5713) / _2882._m1[_16565]._m0.w;
                                float3 _5850 = abs(_5713);
                                float _5852 = _5850.x;
                                float _5854 = _5850.y;
                                bool _5855 = _5852 >= _5854;
                                bool _5863;
                                if (_5855)
                                {
                                    _5863 = _5852 >= _5850.z;
                                }
                                else
                                {
                                    _5863 = _5855;
                                }
                                int _16857;
                                if (_5863)
                                {
                                    _16857 = (_5713.x > 0.0) ? 0 : 1;
                                }
                                else
                                {
                                    bool _5889 = _5854 >= _5852;
                                    bool _5897;
                                    if (_5889)
                                    {
                                        _5897 = _5854 >= _5850.z;
                                    }
                                    else
                                    {
                                        _5897 = _5889;
                                    }
                                    int _16859;
                                    if (_5897)
                                    {
                                        _16859 = (_5713.y > 0.0) ? 2 : 3;
                                    }
                                    else
                                    {
                                        _16859 = (_5713.z > 0.0) ? 4 : 5;
                                    }
                                    _16857 = _16859;
                                }
                                float3 _16862;
                                float3 _16867;
                                if (_16857 == 0)
                                {
                                    _16867 = float3(0.0, -1.0, 0.0);
                                    _16862 = float3(0.0, 0.0, -1.0);
                                }
                                else
                                {
                                    float3 _16863;
                                    float3 _16868;
                                    if (_16857 == 1)
                                    {
                                        _16868 = float3(0.0, -1.0, 0.0);
                                        _16863 = float3(0.0, 0.0, 1.0);
                                    }
                                    else
                                    {
                                        float3 _16864;
                                        float3 _16869;
                                        if (_16857 == 2)
                                        {
                                            _16869 = float3(0.0, 0.0, 1.0);
                                            _16864 = float3(1.0, 0.0, 0.0);
                                        }
                                        else
                                        {
                                            bool _5961 = _16857 == 3;
                                            float3 _16865;
                                            if (_5961)
                                            {
                                                _16865 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                _16865 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_16857 == 4));
                                            }
                                            _16869 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_5961));
                                            _16864 = _16865;
                                        }
                                        _16868 = _16869;
                                        _16863 = _16864;
                                    }
                                    _16867 = _16868;
                                    _16862 = _16863;
                                }
                                float2 _5731 = float2(0.5) / _5662;
                                float2 _5734 = _5669 + _5731;
                                float2 _5740 = (_5669 + float2(0.03125)) - _5731;
                                float _5747 = _5485 * fast::clamp(1.0 - (_3500 * 0.00048828125), 0.0, 1.0);
                                int _16872;
                                if (_5747 > 0.300000011920928955078125)
                                {
                                    _16872 = 1;
                                }
                                else
                                {
                                    _16872 = (_5747 > 0.100000001490116119384765625) ? 2 : 4;
                                }
                                int _5760 = max(1, (_336._m18 / _16872));
                                float _16874;
                                _16874 = 0.0;
                                float _5834;
                                for (int _16873 = 0; _16873 < _5760; _16874 = _5834, _16873++)
                                {
                                    float3 _5806 = _5713 + (((_16862 * ((_4125 * _2467[_16873].x) - (_4123 * _2467[_16873].y))) - (_16867 * ((_4123 * _2467[_16873].x) + (_4125 * _2467[_16873].y)))) * _5691);
                                    float3 _5978 = abs(_5806);
                                    float _5980 = _5978.x;
                                    float _5982 = _5978.y;
                                    bool _5983 = _5980 >= _5982;
                                    bool _5991;
                                    if (_5983)
                                    {
                                        _5991 = _5980 >= _5978.z;
                                    }
                                    else
                                    {
                                        _5991 = _5983;
                                    }
                                    float _16875;
                                    float _16880;
                                    float _16885;
                                    int _16890;
                                    if (_5991)
                                    {
                                        bool _5997 = _5806.x > 0.0;
                                        float _16876;
                                        if (_5997)
                                        {
                                            _16876 = -_5806.z;
                                        }
                                        else
                                        {
                                            _16876 = _5806.z;
                                        }
                                        _16890 = _5997 ? 0 : 1;
                                        _16885 = _5980;
                                        _16880 = -_5806.y;
                                        _16875 = _16876;
                                    }
                                    else
                                    {
                                        bool _6017 = _5982 >= _5980;
                                        bool _6025;
                                        if (_6017)
                                        {
                                            _6025 = _5982 >= _5978.z;
                                        }
                                        else
                                        {
                                            _6025 = _6017;
                                        }
                                        float _16877;
                                        float _16882;
                                        float _16887;
                                        int _16892;
                                        if (_6025)
                                        {
                                            bool _6031 = _5806.y > 0.0;
                                            float _16883;
                                            if (_6031)
                                            {
                                                _16883 = _5806.z;
                                            }
                                            else
                                            {
                                                _16883 = -_5806.z;
                                            }
                                            _16892 = _6031 ? 2 : 3;
                                            _16887 = _5982;
                                            _16882 = _16883;
                                            _16877 = _5806.x;
                                        }
                                        else
                                        {
                                            bool _6049 = _5806.z > 0.0;
                                            float _16879;
                                            if (_6049)
                                            {
                                                _16879 = _5806.x;
                                            }
                                            else
                                            {
                                                _16879 = -_5806.x;
                                            }
                                            _16892 = _6049 ? 4 : 5;
                                            _16887 = _5978.z;
                                            _16882 = -_5806.y;
                                            _16877 = _16879;
                                        }
                                        _16890 = _16892;
                                        _16885 = _16887;
                                        _16880 = _16882;
                                        _16875 = _16877;
                                    }
                                    float2 _6074 = (float2(_16875, _16880) / float2(2.0 * _16885)) + float2(0.5);
                                    _6074.y = 1.0 - _6074.y;
                                    float3 _5830 = float3(fast::clamp(_5669 + (_6074 * float2(0.03125)), _5734, _5740), _5719);
                                    float _16895;
                                    do
                                    {
                                        if (_16890 == 0)
                                        {
                                            _16895 = _2200.sample_compare(_2200Smplr, _5830.xy, _5719);
                                            break;
                                        }
                                        else
                                        {
                                            if (_16890 == 1)
                                            {
                                                _16895 = _2211.sample_compare(_2211Smplr, _5830.xy, _5719);
                                                break;
                                            }
                                            else
                                            {
                                                if (_16890 == 2)
                                                {
                                                    _16895 = _2222.sample_compare(_2222Smplr, _5830.xy, _5719);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_16890 == 3)
                                                    {
                                                        _16895 = _2233.sample_compare(_2233Smplr, _5830.xy, _5719);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_16890 == 4)
                                                        {
                                                            _16895 = _2244.sample_compare(_2244Smplr, _5830.xy, _5719);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            _16895 = _2251.sample_compare(_2251Smplr, _5830.xy, _5719);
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
                                    _5834 = _16874 + _16895;
                                }
                                _16912 = _16874 / float(_5760);
                                break;
                            } while(false);
                            if (_16912 <= 0.0)
                            {
                                _17007 = _16577;
                                _17006 = _16574;
                                break;
                            }
                            _17007 = _16577 + ((_5599 * _16854) * _16912);
                            _17006 = _16574 + (((_5599 * _16912) * _15126.xyz) * powr(fast::max(0.0, dot(fast::normalize(_5499 + _3495), _16561)), _16560.w));
                            break;
                        } while(false);
                        _17380 = _17007;
                        _17379 = _17006;
                    }
                    else
                    {
                        _17380 = _16577;
                        _17379 = _16574;
                    }
                }
                float3 _16628;
                do
                {
                    float4 _6250 = _1463.sample(_1463Smplr, _3490._m7);
                    float3 _6258 = ((_6250.xyz * 2.0) - float3(1.0)) * _336._m15;
                    float _6176 = length(_6258);
                    if (_6176 == 0.0)
                    {
                        _16628 = _16577;
                        break;
                    }
                    float _6202 = _6176 * ((dot(_3490._m3, fast::normalize(float3x3(_336._m2[0].xyz, _336._m2[1].xyz, _336._m2[2].xyz) * _6258)) < (-0.25)) ? 0.25 : 1.0);
                    if (_6202 == 0.0)
                    {
                        _16628 = _16577;
                        break;
                    }
                    float3 _6218 = (_3490._m0 * 0.0500000007450580596923828125) + float3(float(_336._m11) * 0.0005000000237487256526947021484375);
                    float3 _6273 = floor(_6218);
                    float3 _6276 = _6218 - _6273;
                    float3 _6284 = (_6276 * _6276) * (float3(3.0) - (_6276 * 2.0));
                    float3 _6358 = fract(_6273 * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6367 = _6358 + float3(dot(_6358, _6358.yxz + float3(19.1900005340576171875)));
                    float _6369 = _6367.x;
                    float _6371 = _6367.y;
                    float _6374 = _6367.z;
                    float3 _6401 = fract((_6273 + float3(1.0, 0.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6410 = _6401 + float3(dot(_6401, _6401.yxz + float3(19.1900005340576171875)));
                    float _6412 = _6410.x;
                    float _6414 = _6410.y;
                    float _6417 = _6410.z;
                    float _6298 = _6284.x;
                    float3 _6444 = fract((_6273 + float3(0.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6453 = _6444 + float3(dot(_6444, _6444.yxz + float3(19.1900005340576171875)));
                    float _6455 = _6453.x;
                    float _6457 = _6453.y;
                    float _6460 = _6453.z;
                    float3 _6487 = fract((_6273 + float3(1.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6496 = _6487 + float3(dot(_6487, _6487.yxz + float3(19.1900005340576171875)));
                    float _6498 = _6496.x;
                    float _6500 = _6496.y;
                    float _6503 = _6496.z;
                    float _6316 = _6284.z;
                    float3 _6530 = fract((_6273 + float3(0.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6539 = _6530 + float3(dot(_6530, _6530.yxz + float3(19.1900005340576171875)));
                    float _6541 = _6539.x;
                    float _6543 = _6539.y;
                    float _6546 = _6539.z;
                    float3 _6573 = fract((_6273 + float3(1.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6582 = _6573 + float3(dot(_6573, _6573.yxz + float3(19.1900005340576171875)));
                    float _6584 = _6582.x;
                    float _6586 = _6582.y;
                    float _6589 = _6582.z;
                    float3 _6616 = fract((_6273 + float3(0.0, 1.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6625 = _6616 + float3(dot(_6616, _6616.yxz + float3(19.1900005340576171875)));
                    float _6627 = _6625.x;
                    float _6629 = _6625.y;
                    float _6632 = _6625.z;
                    float3 _6659 = fract((_6273 + float3(1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6668 = _6659 + float3(dot(_6659, _6659.yxz + float3(19.1900005340576171875)));
                    float _6670 = _6668.x;
                    float _6672 = _6668.y;
                    float _6675 = _6668.z;
                    float _6353 = mix(mix(mix(dot(_6276, float3(-1.0) + (fract(float3((_6369 + _6371) * _6374, (_6369 + _6374) * _6371, (_6371 + _6374) * _6369)) * 2.0)), dot(_6276 - float3(1.0, 0.0, 0.0), float3(-1.0) + (fract(float3((_6412 + _6414) * _6417, (_6412 + _6417) * _6414, (_6414 + _6417) * _6412)) * 2.0)), _6298), mix(dot(_6276 - float3(0.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_6455 + _6457) * _6460, (_6455 + _6460) * _6457, (_6457 + _6460) * _6455)) * 2.0)), dot(_6276 - float3(1.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_6498 + _6500) * _6503, (_6498 + _6503) * _6500, (_6500 + _6503) * _6498)) * 2.0)), _6298), _6316), mix(mix(dot(_6276 - float3(0.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_6541 + _6543) * _6546, (_6541 + _6546) * _6543, (_6543 + _6546) * _6541)) * 2.0)), dot(_6276 - float3(1.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_6584 + _6586) * _6589, (_6584 + _6589) * _6586, (_6586 + _6589) * _6584)) * 2.0)), _6298), mix(dot(_6276 - float3(0.0, 1.0, 1.0), float3(-1.0) + (fract(float3((_6627 + _6629) * _6632, (_6627 + _6632) * _6629, (_6629 + _6632) * _6627)) * 2.0)), dot(_6276 - float3(1.0), float3(-1.0) + (fract(float3((_6670 + _6672) * _6675, (_6670 + _6675) * _6672, (_6672 + _6675) * _6670)) * 2.0)), _6298), _6316), _6284.y);
                    _16628 = _16577 + fast::max(float3(0.0), ((_4582 + _16577) * _6202) * fast::clamp(powr(1.019999980926513671875 - abs(_6353), 5.0), 0.0, 1.0));
                    break;
                } while(false);
                bool _6720 = (_1039._m7 & 112) != int(0u);
                bool _6724 = (_1039._m7 & 8) != int(0u);
                bool _6727 = _1039._m14 != 0;
                float3 _16630;
                float3 _16631;
                _16631 = _16628;
                _16630 = _16574;
                float3 _17393;
                float3 _17394;
                float _17539;
                float _16769;
                for (int _16629 = 0; _16629 < _336._m27; _16769 = _17539, _16631 = _17394, _16630 = _17393, _16629++)
                {
                    float3 _6747 = fast::normalize(_336._m2 * float4(_336._m29[_16629]._m0.xyz, 0.0)).xyz;
                    float _6751 = dot(_6747, _16561);
                    float _16737;
                    if ((_6720 || _6724) || _6727)
                    {
                        _16737 = abs(_6751);
                    }
                    else
                    {
                        _16737 = fast::max(0.0, _6751);
                    }
                    if (_16737 <= 0.0)
                    {
                        _17539 = _16769;
                        _17394 = _16631;
                        _17393 = _16630;
                        continue;
                    }
                    float _16783;
                    if (_336._m29[_16629]._m5 > 0.0)
                    {
                        float _6866 = mix(1.0, _1655.sample(_1655Smplr, (((_3490._m0.xy + (_336._m41.xy * (_336._m41.z - _3490._m0.z))) - _336._m40.xy) * _336._m40.zw), level(0.0)).x, _336._m29[_16629]._m5 * fast::clamp(1.0 - ((_3490._m0.z - _336._m41.z) * _336._m41.w), 0.0, 1.0));
                        if (_6866 <= 0.0)
                        {
                            _17539 = _16769;
                            _17394 = _16631;
                            _17393 = _16630;
                            continue;
                        }
                        _16783 = _6866;
                    }
                    else
                    {
                        _16783 = 1.0;
                    }
                    float _16764;
                    do
                    {
                        if (_336._m29[_16629]._m3 == 0)
                        {
                            _16764 = 1.0;
                            break;
                        }
                        float2 _6918 = float2(1.0) / float2(int3(_1770.get_width(), _1770.get_height(), _1770.get_array_size()).xy);
                        bool _16756;
                        float _16765;
                        int _16740 = 0;
                        for (;;)
                        {
                            if (_16740 < _336._m29[_16629]._m3)
                            {
                                int _7001 = _16740 / 4;
                                int _7003 = spvSMod(_16740, 4);
                                float4 _7019 = _336._m29[_16629]._m7[_16740] * float4(_3490._m0 + (_4528 * _336._m29[_16629]._m2[_7001][_7003]), 1.0);
                                float _7022 = _7019.x * 0.5;
                                float _7023 = _7022 + 0.5;
                                float _7026 = _7019.y * 0.5;
                                float _7027 = 0.5 - _7026;
                                float _7029 = _7019.z;
                                float3 _7030 = float3(_7023, _7027, _7029);
                                float _7046 = _6918.x * 2.0;
                                float _7047 = fast::min(fast::min(_7023, _7027), fast::min(0.5 - _7022, _7026 + 0.5)) - _7046;
                                if ((isunordered(_7047, 0.0) || _7047 < 0.0))
                                {
                                    _16740++;
                                    continue;
                                }
                                float _7095 = float(_336._m29[_16629]._m4 + _16740);
                                int _16741;
                                float _16742;
                                _16742 = 0.0;
                                _16741 = -1;
                                float _16763;
                                for (; _16741 <= 1; _16742 = _16763, _16741++)
                                {
                                    _16763 = _16742;
                                    for (int _16761 = -1; _16761 <= 1; )
                                    {
                                        float4 _7122 = float4(_7030.xy + (float2(float(_16741), float(_16761)) * _6918), _7095, _7029);
                                        _16763 += _1770.sample_compare(_1770Smplr, _7122.xy, uint(rint(_7122.z)), _7029);
                                        _16761++;
                                        continue;
                                    }
                                }
                                float _7136 = _16742 * 0.111111111938953399658203125;
                                int _7067 = _16740 + 1;
                                bool _7073 = _336._m29[_16629]._m6 > 0.0;
                                float _16743;
                                if ((_7067 == _336._m29[_16629]._m3) && _7073)
                                {
                                    _16743 = mix(1.0, _7136, fast::clamp(_7047 / _336._m29[_16629]._m6, 0.0, 1.0));
                                }
                                else
                                {
                                    _16743 = _7136;
                                }
                                float _6943 = _7047 * 10.0;
                                bool _6945 = _6943 < 1.0;
                                bool _6952;
                                if (_6945)
                                {
                                    _6952 = _7067 < _336._m29[_16629]._m3;
                                }
                                else
                                {
                                    _6952 = _6945;
                                }
                                float _16753;
                                if (_6952)
                                {
                                    float4 _7161 = _336._m29[_16629]._m7[_7067] * float4(_3490._m0 + (_4528 * _336._m29[_16629]._m2[_7067 / 4][spvSMod(_7067, 4)]), 1.0);
                                    float _7164 = _7161.x * 0.5;
                                    float _7165 = _7164 + 0.5;
                                    float _7168 = _7161.y * 0.5;
                                    float _7169 = 0.5 - _7168;
                                    float _7171 = _7161.z;
                                    float3 _7172 = float3(_7165, _7169, _7171);
                                    float _7189 = fast::min(fast::min(_7165, _7169), fast::min(0.5 - _7164, _7168 + 0.5)) - _7046;
                                    float _16754;
                                    if (_7189 >= 0.0)
                                    {
                                        float _7237 = float(_336._m29[_16629]._m4 + _7067);
                                        int _16748;
                                        float _16749;
                                        _16749 = 0.0;
                                        _16748 = -1;
                                        float _16760;
                                        for (; _16748 <= 1; _16749 = _16760, _16748++)
                                        {
                                            _16760 = _16749;
                                            for (int _16758 = -1; _16758 <= 1; )
                                            {
                                                float4 _7264 = float4(_7172.xy + (float2(float(_16748), float(_16758)) * _6918), _7237, _7171);
                                                _16760 += _1770.sample_compare(_1770Smplr, _7264.xy, uint(rint(_7264.z)), _7171);
                                                _16758++;
                                                continue;
                                            }
                                        }
                                        float _7278 = _16749 * 0.111111111938953399658203125;
                                        float _16750;
                                        if (((_16740 + 2) == _336._m29[_16629]._m3) && _7073)
                                        {
                                            _16750 = mix(1.0, _7278, fast::clamp(_7189 / _336._m29[_16629]._m6, 0.0, 1.0));
                                        }
                                        else
                                        {
                                            _16750 = _7278;
                                        }
                                        _16754 = mix(_16750, _16743, _6943);
                                    }
                                    else
                                    {
                                        float _16755;
                                        if (_7073)
                                        {
                                            _16755 = mix(1.0, _16743, _6943);
                                        }
                                        else
                                        {
                                            _16755 = _16743;
                                        }
                                        _16754 = _16755;
                                    }
                                    _16753 = _16754;
                                }
                                else
                                {
                                    _16753 = _16743;
                                }
                                _16765 = _16753;
                                _16756 = true;
                                break;
                            }
                            else
                            {
                                _16765 = _16769;
                                _16756 = false;
                                break;
                            }
                        }
                        if (_16756)
                        {
                            _16764 = _16765;
                            break;
                        }
                        _16764 = 1.0;
                        break;
                    } while(false);
                    float _6793 = _16783 * _16764;
                    if (_6793 <= 0.0)
                    {
                        _17539 = _16764;
                        _17394 = _16631;
                        _17393 = _16630;
                        continue;
                    }
                    float3 _7298 = (_336._m29[_16629]._m1.xyz * _336._m29[_16629]._m1.w) * _336._m13;
                    float3 _7311 = powr(fast::max(mix(float3(dot(_7298, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _7298, float3(_336._m14)), float3(0.0)), float3(2.2000000476837158203125));
                    _17539 = _16764;
                    _17394 = _16631 + ((_7311 * _16737) * _6793);
                    _17393 = _16630 + (((_7311 * _6793) * _15126.xyz) * powr(fast::max(0.0, dot(fast::normalize(_6747 + _3495), _16561)), _16560.w));
                }
                _16657 = _16561;
                _16653 = _15126;
                _16638 = _16630;
                _16633 = _16631;
                _16632 = _4582;
            }
            else
            {
                _16657 = _15720;
                _16653 = _15745;
                _16638 = float3(0.0);
                _16633 = float3(0.0);
                _16632 = float3(0.0);
            }
            float3 _16647;
            float3 _16648;
            float3 _16649;
            if (_4111 > 0.0)
            {
                float3 _4149 = float3(_4111);
                bool _7363;
                if (_3510)
                {
                    _7363 = (_1039._m7 & 120) == 0;
                }
                else
                {
                    _7363 = _3510;
                }
                float3 _7366 = fast::normalize(_3490._m1);
                float3 _16635;
                _16635 = float3(0.0);
                float3 _17395;
                for (int _16634 = 0; _16634 < _336._m27; _16635 = _17395, _16634++)
                {
                    float _7379 = dot(_336._m29[_16634]._m0.xyz, _7366);
                    float _16715;
                    if (_7363)
                    {
                        _16715 = fast::max(0.0, _7379);
                    }
                    else
                    {
                        _16715 = abs(_7379);
                    }
                    if (_16715 <= 0.0)
                    {
                        _17395 = _16635;
                        continue;
                    }
                    float _16717;
                    if (_336._m29[_16634]._m5 > 0.0)
                    {
                        _16717 = mix(1.0, _1655.sample(_1655Smplr, (((_3490._m0.xy + (_336._m41.xy * (_336._m41.z - _3490._m0.z))) - _336._m40.xy) * _336._m40.zw), level(0.0)).x, _336._m29[_16634]._m5 * fast::clamp(1.0 - ((_3490._m0.z - _336._m41.z) * _336._m41.w), 0.0, 1.0));
                    }
                    else
                    {
                        _16717 = 1.0;
                    }
                    float _16730;
                    if (_16717 > 0.0)
                    {
                        float _16720;
                        do
                        {
                            int _7495 = _336._m29[_16634]._m3 - 1;
                            if (_7495 < 0)
                            {
                                _16720 = 1.0;
                                break;
                            }
                            float4 _7576 = _336._m29[_16634]._m7[_7495] * float4(_3490._m0 + (_7366 * _336._m29[_16634]._m2[_7495 / 4][spvSMod(_7495, 4)]), 1.0);
                            float _7579 = _7576.x * 0.5;
                            float _7580 = _7579 + 0.5;
                            float _7583 = _7576.y * 0.5;
                            float _7584 = 0.5 - _7583;
                            float _7586 = _7576.z;
                            float _7604 = fast::min(fast::min(_7580, _7584), fast::min(0.5 - _7579, _7583 + 0.5)) - ((float2(1.0) / float2(int3(_1770.get_width(), _1770.get_height(), _1770.get_array_size()).xy)).x * 2.0);
                            if ((isunordered(_7604, 0.0) || _7604 < 0.0))
                            {
                                _16720 = 1.0;
                                break;
                            }
                            float4 _7531 = float4(_7580, _7584, float(_336._m29[_16634]._m4 + _7495), _7586);
                            float _7533 = _1770.sample_compare(_1770Smplr, _7531.xy, uint(rint(_7531.z)), _7586);
                            float _16719;
                            if (_336._m29[_16634]._m6 > 0.0)
                            {
                                _16719 = mix(1.0, _7533, fast::clamp(_7604 / _336._m29[_16634]._m6, 0.0, 1.0));
                            }
                            else
                            {
                                _16719 = _7533;
                            }
                            _16720 = _16719;
                            break;
                        } while(false);
                        _16730 = _16717 * _16720;
                    }
                    else
                    {
                        _16730 = _16717;
                    }
                    float3 _7626 = (_336._m29[_16634]._m1.xyz * _336._m29[_16634]._m1.w) * _336._m13;
                    _17395 = _16635 + ((powr(fast::max(mix(float3(dot(_7626, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _7626, float3(_336._m14)), float3(0.0)), float3(2.2000000476837158203125)) * _16715) * _16730);
                }
                _16649 = mix(_16632, _3490._m9, _4149);
                _16648 = mix(_16633, _3490._m10 + _16635, _4149);
                _16647 = _16638 * (1.0 - _4111);
            }
            else
            {
                _16649 = _16632;
                _16648 = _16633;
                _16647 = _16638;
            }
            float _4089 = 1.0 - (in.m_3429 * _336._m16);
            float4 _3645 = out.m_3484;
            float3 _7660 = powr(fast::max((powr(fast::max(_3645.xyz, float3(0.0)), float3(2.2000000476837158203125)) * ((_16649 * _4089) + _16648)) + _16647, float3(0.0)), float3(0.4545454680919647216796875));
            out.m_3484.x = _7660.x;
            out.m_3484.y = _7660.y;
            out.m_3484.z = _7660.z;
            if ((_1039._m7 & 65536) != int(0u))
            {
                float3 _16700;
                do
                {
                    float _7691 = 1.0 - _4111;
                    if (_7691 <= 0.0)
                    {
                        _16700 = out.m_3484.xyz;
                        break;
                    }
                    float3 _7702 = float3(_3490._m6, 2.0);
                    float4 _7703 = _1014.sample(_1014Smplr, _7702.xy, uint(rint(_7702.z)));
                    float3x3 _7716 = transpose(float3x3(_336._m2[0].xyz, _336._m2[1].xyz, _336._m2[2].xyz));
                    float3 _7723 = _7716 * reflect(-_3495, _16657);
                    float _7805 = _7723.z;
                    float _7831 = fast::max(dot(_7723, _336._m31.xyz), 0.0);
                    float _7835 = 1.0 - abs(_7805);
                    float _16697;
                    do
                    {
                        if (_336._m7.z <= 0.0)
                        {
                            _16697 = 0.0;
                            break;
                        }
                        float3 _7890 = fast::normalize(_7723);
                        float _7892 = _7890.z;
                        float _16696;
                        if (_7892 > 0.0)
                        {
                            float3 _7956 = -(_7716 * _336._m2[3].xyz);
                            float _7896 = _7956.z;
                            _16696 = fast::clamp((fast::max(_336._m35 - _7896, 0.0) + (_336._m37 * exp((-fast::max(fast::max(_7896, _336._m35) - _336._m35, 0.0)) / _336._m37))) / (_7892 * _336._m7.y), 0.0, 1.0);
                        }
                        else
                        {
                            _16696 = 1.0;
                        }
                        _16697 = ((_336._m6.w * _336._m34) * (1.0 - smoothstep(0.0, _336._m7.z, _7892))) * mix(_16696, 1.0, _336._m36);
                        break;
                    } while(false);
                    float3 _16699;
                    _16699 = float3(0.0);
                    for (int _16698 = 0; _16698 < _336._m27; )
                    {
                        float3 _8020 = (_336._m29[_16698]._m1.xyz * _336._m29[_16698]._m1.w) * _336._m13;
                        _16699 += (powr(fast::max(mix(float3(dot(_8020, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _8020, float3(_336._m14)), float3(0.0)), float3(2.2000000476837158203125)) * fast::max(_336._m29[_16698]._m0.z, 0.0));
                        _16698++;
                        continue;
                    }
                    float3 _7740 = mix(_16699 * float3(0.1500000059604644775390625, 0.1599999964237213134765625, 0.0900000035762786865234375), powr(fast::max(mix((_909.sample(_909Smplr, float3(-_7723.x, _7723.y, _7805), level(fast::clamp(7.0 - log2(_16653.w + 1.0), 0.0, 6.0))).xyz * _336._m30.xyz) + (_336._m33.xyz * ((((((_7831 * _7831) * _7831) * _7831) * _7835) * _7835) + (0.5 * powr(_7831, 64.0)))), _336._m6.xyz, float3(fast::max(_16697, _336._m6.w * _336._m30.w))), float3(0.0)), float3(2.2000000476837158203125)), float3(smoothstep(-0.100000001490116119384765625, 0.100000001490116119384765625, _7805)));
                    float _7753 = 1.0 - fast::clamp(dot(_16657, _3495), 0.0, 1.0);
                    float _7756 = _7753 * _7753;
                    float3 _7761 = fast::clamp(powr(fast::max(_7703.xyz, float3(0.0)), float3(2.2000000476837158203125)) * 2.0, float3(0.0), float3(1.0));
                    _16700 = powr(fast::max(powr(fast::max(out.m_3484.xyz, float3(0.0)), float3(2.2000000476837158203125)) + (((((_7761 + ((float3(1.0) - _7761) * ((_7756 * _7756) * _7753))) * mix(float3(dot(_7740, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _7740, float3(0.1500000059604644775390625))) * powr(_7703.w, 4.0)) * _4089) * _7691), float3(0.0)), float3(0.4545454680919647216796875));
                    break;
                } while(false);
                out.m_3484.x = _16700.x;
                out.m_3484.y = _16700.y;
                out.m_3484.z = _16700.z;
            }
            float4 _3679 = out.m_3484;
            float _8056 = _336._m6.w * _336._m34;
            float3 _8130 = transpose(float3x3(_336._m2[0].xyz, _336._m2[1].xyz, _336._m2[2].xyz)) * _336._m2[3].xyz;
            float3 _8131 = -_8130;
            float _8083 = _8131.z;
            float _8087 = fast::min(_8083, _3490._m0.z);
            float _8091 = fast::max(_8083, _3490._m0.z);
            float _8094 = _8091 - _8087;
            float _16706;
            if (_8094 > 1.0)
            {
                _16706 = ((fast::min(_8091, _336._m35) - fast::min(_8087, _336._m35)) + (_336._m37 * (exp((-fast::max(fast::max(_8087, _336._m35) - _336._m35, 0.0)) / _336._m37) - exp((-fast::max(fast::max(_8091, _336._m35) - _336._m35, 0.0)) / _336._m37)))) / _8094;
            }
            else
            {
                _16706 = exp((-fast::max((0.5 * (_8087 + _8091)) - _336._m35, 0.0)) / _336._m37);
            }
            float3 _3692 = mix(_3679.xyz, _336._m6.xyz, float3(_8056 * smoothstep(_336._m7.x, fast::max(_336._m7.y, _336._m7.x + 1.0), _3500 * mix(_16706, 1.0, _336._m36))));
            out.m_3484.x = _3692.x;
            out.m_3484.y = _3692.y;
            out.m_3484.z = _3692.z;
            float _16711;
            do
            {
                if (_336._m6.w <= 0.0)
                {
                    _16711 = 0.0;
                    break;
                }
                float _16707;
                do
                {
                    if (_336._m28.y <= 0.0)
                    {
                        _16707 = 0.0;
                        break;
                    }
                    _16707 = smoothstep(_336._m28.x, fast::max(_336._m28.y, _336._m28.x + 1.0), distance(_8131, _3490._m0));
                    break;
                } while(false);
                float _16710;
                do
                {
                    if (_336._m7.w <= 0.0)
                    {
                        _16710 = 0.0;
                        break;
                    }
                    float _16709;
                    _16709 = 0.0;
                    for (int _16708 = 0; _16708 < 16; )
                    {
                        float2 _8298 = mix(_8131.xy, _3490._m0.xy, float2((float(_16708) + 0.5) * 0.0625));
                        float2 _8309 = fast::min(_8298 - _336._m8.xy, _336._m8.zw - _8298);
                        _16709 += (1.0 - smoothstep(0.0, _336._m7.w, fast::min(_8309.x, _8309.y)));
                        _16708++;
                        continue;
                    }
                    _16710 = 1.0 - exp(-(((_16709 * 0.375) * distance(_8131.xy, _3490._m0.xy)) / _336._m7.w));
                    break;
                } while(false);
                _16711 = _336._m6.w * fast::max(_16707, _16710);
                break;
            } while(false);
            if (_16711 > 0.0)
            {
                float4 _3708 = out.m_3484;
                float3 _8349 = fast::normalize(_3490._m0 + _8130);
                float4 _8383 = _909.sample(_909Smplr, float3(-_8349.x, _8349.yz));
                float _8406 = fast::max(dot(_8349, _336._m31.xyz), 0.0);
                float _8410 = 1.0 - abs(_8349.z);
                float _16713;
                do
                {
                    if (_336._m7.z <= 0.0)
                    {
                        _16713 = 0.0;
                        break;
                    }
                    float3 _8465 = fast::normalize(_8349);
                    float _8467 = _8465.z;
                    float _16712;
                    if (_8467 > 0.0)
                    {
                        _16712 = fast::clamp((fast::max(_336._m35 - _8083, 0.0) + (_336._m37 * exp((-fast::max(fast::max(_8083, _336._m35) - _336._m35, 0.0)) / _336._m37))) / (_8467 * _336._m7.y), 0.0, 1.0);
                    }
                    else
                    {
                        _16712 = 1.0;
                    }
                    _16713 = (_8056 * (1.0 - smoothstep(0.0, _336._m7.z, _8467))) * mix(_16712, 1.0, _336._m36);
                    break;
                } while(false);
                float3 _3716 = mix(_3708.xyz, mix((_8383.xyz * _336._m30.xyz) + (_336._m33.xyz * ((((((_8406 * _8406) * _8406) * _8406) * _8410) * _8410) + (0.5 * powr(_8406, 64.0)))), _336._m6.xyz, float3(fast::max(_16713, _336._m6.w * _336._m30.w))), float3(_16711));
                out.m_3484.x = _3716.x;
                out.m_3484.y = _3716.y;
                out.m_3484.z = _3716.z;
            }
        }
        else
        {
            float4 _15693;
            if ((_1039._m14 & 33554432) == 33554432)
            {
                float3 _8597 = transpose(float3x3(_336._m2[0].xyz, _336._m2[1].xyz, _336._m2[2].xyz)) * _336._m2[3].xyz;
                float3 _8598 = -_8597;
                float3 _8553 = fast::normalize(_3490._m0 + _8597);
                float3 _8558 = faceforward(fast::normalize(_3490._m1), _8553, _3490._m1);
                float _8563 = fast::clamp(1.0 + dot(_8558, _8553), 0.0, 1.0);
                float3 _8566 = reflect(_8553, _8558);
                float4 _8614 = _909.sample(_909Smplr, float3(-_8566.x, _8566.yz));
                float _8637 = fast::max(dot(_8566, _336._m31.xyz), 0.0);
                float _8641 = 1.0 - abs(_8566.z);
                float _15692;
                do
                {
                    if (_336._m7.z <= 0.0)
                    {
                        _15692 = 0.0;
                        break;
                    }
                    float3 _8696 = fast::normalize(_8566);
                    float _8698 = _8696.z;
                    float _15691;
                    if (_8698 > 0.0)
                    {
                        float _8702 = _8598.z;
                        _15691 = fast::clamp((fast::max(_336._m35 - _8702, 0.0) + (_336._m37 * exp((-fast::max(fast::max(_8702, _336._m35) - _336._m35, 0.0)) / _336._m37))) / (_8698 * _336._m7.y), 0.0, 1.0);
                    }
                    else
                    {
                        _15691 = 1.0;
                    }
                    _15692 = ((_336._m6.w * _336._m34) * (1.0 - smoothstep(0.0, _336._m7.z, _8698))) * mix(_15691, 1.0, _336._m36);
                    break;
                } while(false);
                float3 _8625 = mix((_8614.xyz * _336._m30.xyz) + (_336._m33.xyz * ((((((_8637 * _8637) * _8637) * _8637) * _8641) * _8641) + (0.5 * powr(_8637, 64.0)))), _336._m6.xyz, float3(fast::max(_15692, _336._m6.w * _336._m30.w)));
                _15693 = float4(_8625, mix(0.07999999821186065673828125, 1.0, (((_8563 * _8563) * _8563) * _8563) * _8563)) * _3490._m8;
            }
            else
            {
                float4 _15690;
                do
                {
                    if ((_1039._m14 & 2048) == 2048)
                    {
                        _15690 = mix(_1176.sample(_1176Smplr, _3490._m6), _1180.sample(_1180Smplr, _3490._m6), float4(_1039._m21));
                        break;
                    }
                    _15690 = _1176.sample(_1176Smplr, _3490._m6);
                    break;
                } while(false);
                _15693 = _15690 * _3490._m8;
            }
            float4 _15696;
            if (_336._m26 == 2)
            {
                float3 _15694;
                do
                {
                    int3 _8860 = clamp(int3(floor(((_3490._m0 - _336._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_336._m5._m3.xyz) - int3(1));
                    int _8887 = (((((_8860.z * int(_336._m5._m3.y)) + _8860.y) * int(_336._m5._m3.x)) + _8860.x) * 2) + 1;
                    if (_1389._m0[_8887] < 3)
                    {
                        _15694 = float3(0.0, 0.20000000298023223876953125, 1.0);
                        break;
                    }
                    else
                    {
                        if (_1389._m0[_8887] < 6)
                        {
                            _15694 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                            break;
                        }
                        else
                        {
                            if (_1389._m0[_8887] < 9)
                            {
                                _15694 = float3(1.0, 0.60000002384185791015625, 0.0);
                                break;
                            }
                        }
                    }
                    _15694 = float3(1.0, 0.100000001490116119384765625, 0.0);
                    break;
                } while(false);
                float3 _8809 = _15694 * (0.5 + dot(_15693.xyz, float3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625)));
                float4 _15390 = _15693;
                _15390.x = _8809.x;
                _15390.y = _8809.y;
                _15390.z = _8809.z;
                _15696 = _15390;
            }
            else
            {
                _15696 = _15693;
            }
            out.m_3484 = _15696;
            if ((_1039._m14 & 65536) == 65536)
            {
                float _8924 = fast::clamp((_3500 - _336._m17) * 0.0078125, 0.0, 1.0);
                float3 _15896;
                float3 _15897;
                float3 _15902;
                if (_8924 < 1.0)
                {
                    float4 _15824;
                    float3 _15825;
                    if ((_1039._m14 & 131072) == 131072)
                    {
                        _15825 = fast::normalize(_3490._m3);
                        _15824 = float4(_15696.xyz, powr(1.0 + _1039._m11, 4.0));
                    }
                    else
                    {
                        float3 _9056 = float3(_3490._m6, 1.0);
                        float3 _9067 = float3(_1039._m9, _1039._m9, 1.0);
                        float3 _9092 = float3(_3490._m6, 2.0);
                        float4 _9093 = _1014.sample(_1014Smplr, _9092.xy, uint(rint(_9092.z)));
                        float3 _9098 = _9093.xyz * _1039._m10;
                        float4 _15396;
                        _15396.x = _9098.x;
                        _15396.y = _9098.y;
                        _15396.z = _9098.z;
                        float2 _9125;
                        _9125.x = _1014.calculate_clamped_lod(_1014Smplr, _3490._m6);
                        _9125.y = _1014.calculate_unclamped_lod(_1014Smplr, _3490._m6);
                        float _9147 = powr(1.0 + (_1039._m11 * _9093.w), 4.0);
                        _15825 = fast::normalize(float3x3(_3490._m4, _3490._m5, _3490._m3) * (((_1014.sample(_1014Smplr, _9056.xy, uint(rint(_9056.z))).xyz * 2.0) - float3(1.0)) * _9067));
                        _15824 = float4(_15396.xyz * powr((_9147 + 8.0) / (powr(1.0 + _1039._m11, 4.0) + 8.0), 0.4545454680919647216796875), _9147 * fast::min(1.0 / (1.0 + (_9147 * ((1.0 / fast::clamp(length(((_1014.sample(_1014Smplr, _9056.xy, uint(rint(_9056.z)), level(0.0)).xyz * 2.0) - float3(1.0)) * _9067), 0.0, 1.0)) - 1.0))), 1.0 / (1.0 + (_9147 * ((1.0 / fast::clamp(length(((_1014.sample(_1014Smplr, _9056.xy, uint(rint(_9056.z)), level(fast::max(1.0, _9125.x))).xyz * 2.0) - float3(1.0)) * _9067), 0.0, 1.0)) - 1.0)))));
                    }
                    float3 _9218 = powr(fast::max(_15824.xyz, float3(0.0)), float3(2.2000000476837158203125));
                    float4 _15411;
                    _15411.x = _9218.x;
                    _15411.y = _9218.y;
                    _15411.z = _9218.z;
                    float _9226 = fract(sin(dot(_3490._m0, float3(12.98980045318603515625, 78.233001708984375, 45.16400146484375))) * 43758.546875) * 6.28318500518798828125;
                    float _8936 = sin(_9226);
                    float _8938 = cos(_9226);
                    float3 _9341 = fast::normalize(_3490._m1);
                    float _9362 = 0.5 * _9341.z;
                    float4 _9400 = _1478.sample(_1478Smplr, _3490._m7);
                    float4 _9407 = _1478.sample(_1478Smplr, _3490._m7);
                    float _9372 = fast::max(0.25, _9400.y) * (1.0 - (_9407.x * _336._m16));
                    float3 _15827;
                    _15827 = float3(0.0);
                    for (int _15826 = 0; _15826 < _336._m27; )
                    {
                        float3 _9460 = (_336._m29[_15826]._m1.xyz * _336._m29[_15826]._m1.w) * _336._m13;
                        _15827 += (powr(fast::max(mix(float3(dot(_9460, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _9460, float3(_336._m14)), float3(0.0)), float3(2.2000000476837158203125)) * fast::max(_336._m29[_15826]._m0.z, 0.0));
                        _15826++;
                        continue;
                    }
                    float3 _9395 = (powr(fast::max((powr(float3(2.0) + _909.sample(_909Smplr, _9341, level(6.0)).xyz, float3(2.0)) * float3(_336._m12)) * _9372, float3(0.0)), float3(2.2000000476837158203125)) * mix(0.5, 1.0, 0.5 + _9362)) + (((_15827 * float3(0.1500000059604644775390625, 0.1599999964237213134765625, 0.0900000035762786865234375)) * powr(fast::max(float3(_9372), float3(0.0)), float3(2.2000000476837158203125))) * (0.5 - _9362));
                    float3 _15839;
                    float3 _15842;
                    if (_336._m23 == 0)
                    {
                        int3 _9501 = clamp(int3(floor(((_3490._m0 - _336._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_336._m5._m3.xyz) - int3(1));
                        int _9522 = ((((_9501.z * int(_336._m5._m3.y)) + _9501.y) * int(_336._m5._m3.x)) + _9501.x) * 2;
                        int _9528 = _9522 + 1;
                        float3 _15840;
                        float3 _15843;
                        _15843 = float3(0.0);
                        _15840 = float3(0.0);
                        float3 _16461;
                        float3 _16462;
                        for (int _15828 = 0; _15828 < _1389._m0[_9528]; _15843 = _16462, _15840 = _16461, _15828++)
                        {
                            int _9271 = _1389._m0[_9522] + _15828;
                            do
                            {
                                float3 _9565 = _2852._m1[_1406._m0[_9271]]._m0.xyz - _3490._m0;
                                float _9574 = fast::clamp(1.0 - (length(_9565) / _2852._m1[_1406._m0[_9271]]._m0.w), 0.0, 1.0);
                                if (_9574 <= 0.0)
                                {
                                    _16462 = _15843;
                                    _16461 = _15840;
                                    break;
                                }
                                float3 _9588 = fast::normalize(_336._m2 * float4(_9565, 0.0)).xyz;
                                float _9603 = dot(_9588, _15825);
                                float _16309;
                                if ((((_1039._m7 & 112) != int(0u)) || ((_1039._m7 & 8) != int(0u))) || (_1039._m14 != 0))
                                {
                                    _16309 = abs(_9603);
                                }
                                else
                                {
                                    _16309 = fast::max(0.0, _9603);
                                }
                                if ((_9574 * _16309) <= 0.0)
                                {
                                    _16462 = _15843;
                                    _16461 = _15840;
                                    break;
                                }
                                float3 _9675 = (_2852._m1[_1406._m0[_9271]]._m1.xyz * _2852._m1[_1406._m0[_9271]]._m1.w) * _336._m13;
                                float3 _9688 = powr(fast::max(mix(float3(dot(_9675, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _9675, float3(_336._m14)) * _9574, float3(0.0)), float3(2.2000000476837158203125));
                                float _16367;
                                do
                                {
                                    if (_2852._m1[_1406._m0[_9271]]._m2.x < 0.0)
                                    {
                                        _16367 = 1.0;
                                        break;
                                    }
                                    float2 _9751 = float2(int2(_2200.get_width(), _2200.get_height()));
                                    float2 _9758 = _2852._m1[_1406._m0[_9271]]._m2 / _9751;
                                    float3 _9768 = _3490._m0 - _2852._m1[_1406._m0[_9271]]._m0.xyz;
                                    float _9780 = ((_2852._m1[_1406._m0[_9271]]._m0.w * 3.0) * (length(_9768) / _2852._m1[_1406._m0[_9271]]._m0.w)) * 0.004999999888241291046142578125;
                                    float3 _9802 = (_3490._m0 + ((_3490._m1 * _9780) * (1.0 - fast::max(dot(_3490._m1, fast::normalize(-_9768)), 0.0)))) - _2852._m1[_1406._m0[_9271]]._m0.xyz;
                                    float _9808 = length(_9802) / _2852._m1[_1406._m0[_9271]]._m0.w;
                                    float3 _9939 = abs(_9802);
                                    float _9941 = _9939.x;
                                    float _9943 = _9939.y;
                                    bool _9944 = _9941 >= _9943;
                                    bool _9952;
                                    if (_9944)
                                    {
                                        _9952 = _9941 >= _9939.z;
                                    }
                                    else
                                    {
                                        _9952 = _9944;
                                    }
                                    int _16312;
                                    if (_9952)
                                    {
                                        _16312 = (_9802.x > 0.0) ? 0 : 1;
                                    }
                                    else
                                    {
                                        bool _9978 = _9943 >= _9941;
                                        bool _9986;
                                        if (_9978)
                                        {
                                            _9986 = _9943 >= _9939.z;
                                        }
                                        else
                                        {
                                            _9986 = _9978;
                                        }
                                        int _16314;
                                        if (_9986)
                                        {
                                            _16314 = (_9802.y > 0.0) ? 2 : 3;
                                        }
                                        else
                                        {
                                            _16314 = (_9802.z > 0.0) ? 4 : 5;
                                        }
                                        _16312 = _16314;
                                    }
                                    float3 _16317;
                                    float3 _16322;
                                    if (_16312 == 0)
                                    {
                                        _16322 = float3(0.0, -1.0, 0.0);
                                        _16317 = float3(0.0, 0.0, -1.0);
                                    }
                                    else
                                    {
                                        float3 _16318;
                                        float3 _16323;
                                        if (_16312 == 1)
                                        {
                                            _16323 = float3(0.0, -1.0, 0.0);
                                            _16318 = float3(0.0, 0.0, 1.0);
                                        }
                                        else
                                        {
                                            float3 _16319;
                                            float3 _16324;
                                            if (_16312 == 2)
                                            {
                                                _16324 = float3(0.0, 0.0, 1.0);
                                                _16319 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                bool _10050 = _16312 == 3;
                                                float3 _16320;
                                                if (_10050)
                                                {
                                                    _16320 = float3(1.0, 0.0, 0.0);
                                                }
                                                else
                                                {
                                                    _16320 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_16312 == 4));
                                                }
                                                _16324 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_10050));
                                                _16319 = _16320;
                                            }
                                            _16323 = _16324;
                                            _16318 = _16319;
                                        }
                                        _16322 = _16323;
                                        _16317 = _16318;
                                    }
                                    float2 _9820 = float2(0.5) / _9751;
                                    float2 _9823 = _9758 + _9820;
                                    float2 _9829 = (_9758 + float2(0.03125)) - _9820;
                                    float _9836 = _9574 * fast::clamp(1.0 - (_3500 * 0.00048828125), 0.0, 1.0);
                                    int _16327;
                                    if (_9836 > 0.300000011920928955078125)
                                    {
                                        _16327 = 1;
                                    }
                                    else
                                    {
                                        _16327 = (_9836 > 0.100000001490116119384765625) ? 2 : 4;
                                    }
                                    int _9849 = max(1, (_336._m18 / _16327));
                                    float _16329;
                                    _16329 = 0.0;
                                    float _9923;
                                    for (int _16328 = 0; _16328 < _9849; _16329 = _9923, _16328++)
                                    {
                                        float3 _9895 = _9802 + (((_16317 * ((_8938 * _2467[_16328].x) - (_8936 * _2467[_16328].y))) - (_16322 * ((_8936 * _2467[_16328].x) + (_8938 * _2467[_16328].y)))) * _9780);
                                        float3 _10067 = abs(_9895);
                                        float _10069 = _10067.x;
                                        float _10071 = _10067.y;
                                        bool _10072 = _10069 >= _10071;
                                        bool _10080;
                                        if (_10072)
                                        {
                                            _10080 = _10069 >= _10067.z;
                                        }
                                        else
                                        {
                                            _10080 = _10072;
                                        }
                                        float _16330;
                                        float _16335;
                                        float _16340;
                                        int _16345;
                                        if (_10080)
                                        {
                                            bool _10086 = _9895.x > 0.0;
                                            float _16331;
                                            if (_10086)
                                            {
                                                _16331 = -_9895.z;
                                            }
                                            else
                                            {
                                                _16331 = _9895.z;
                                            }
                                            _16345 = _10086 ? 0 : 1;
                                            _16340 = _10069;
                                            _16335 = -_9895.y;
                                            _16330 = _16331;
                                        }
                                        else
                                        {
                                            bool _10106 = _10071 >= _10069;
                                            bool _10114;
                                            if (_10106)
                                            {
                                                _10114 = _10071 >= _10067.z;
                                            }
                                            else
                                            {
                                                _10114 = _10106;
                                            }
                                            float _16332;
                                            float _16337;
                                            float _16342;
                                            int _16347;
                                            if (_10114)
                                            {
                                                bool _10120 = _9895.y > 0.0;
                                                float _16338;
                                                if (_10120)
                                                {
                                                    _16338 = _9895.z;
                                                }
                                                else
                                                {
                                                    _16338 = -_9895.z;
                                                }
                                                _16347 = _10120 ? 2 : 3;
                                                _16342 = _10071;
                                                _16337 = _16338;
                                                _16332 = _9895.x;
                                            }
                                            else
                                            {
                                                bool _10138 = _9895.z > 0.0;
                                                float _16334;
                                                if (_10138)
                                                {
                                                    _16334 = _9895.x;
                                                }
                                                else
                                                {
                                                    _16334 = -_9895.x;
                                                }
                                                _16347 = _10138 ? 4 : 5;
                                                _16342 = _10067.z;
                                                _16337 = -_9895.y;
                                                _16332 = _16334;
                                            }
                                            _16345 = _16347;
                                            _16340 = _16342;
                                            _16335 = _16337;
                                            _16330 = _16332;
                                        }
                                        float2 _10163 = (float2(_16330, _16335) / float2(2.0 * _16340)) + float2(0.5);
                                        _10163.y = 1.0 - _10163.y;
                                        float3 _9919 = float3(fast::clamp(_9758 + (_10163 * float2(0.03125)), _9823, _9829), _9808);
                                        float _16350;
                                        do
                                        {
                                            if (_16345 == 0)
                                            {
                                                _16350 = _2200.sample_compare(_2200Smplr, _9919.xy, _9808);
                                                break;
                                            }
                                            else
                                            {
                                                if (_16345 == 1)
                                                {
                                                    _16350 = _2211.sample_compare(_2211Smplr, _9919.xy, _9808);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_16345 == 2)
                                                    {
                                                        _16350 = _2222.sample_compare(_2222Smplr, _9919.xy, _9808);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_16345 == 3)
                                                        {
                                                            _16350 = _2233.sample_compare(_2233Smplr, _9919.xy, _9808);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            if (_16345 == 4)
                                                            {
                                                                _16350 = _2244.sample_compare(_2244Smplr, _9919.xy, _9808);
                                                                break;
                                                            }
                                                            else
                                                            {
                                                                _16350 = _2251.sample_compare(_2251Smplr, _9919.xy, _9808);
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
                                        _9923 = _16329 + _16350;
                                    }
                                    _16367 = _16329 / float(_9849);
                                    break;
                                } while(false);
                                if (_16367 <= 0.0)
                                {
                                    _16462 = _15843;
                                    _16461 = _15840;
                                    break;
                                }
                                _16462 = _15843 + ((_9688 * _16309) * _16367);
                                _16461 = _15840 + (((_9688 * _16367) * _15411.xyz) * powr(fast::max(0.0, dot(fast::normalize(_9588 + _3495), _15825)), _15824.w));
                                break;
                            } while(false);
                        }
                        _15842 = _15843;
                        _15839 = _15840;
                    }
                    else
                    {
                        _15842 = float3(0.0);
                        _15839 = float3(0.0);
                    }
                    float3 _15838;
                    float3 _15841;
                    _15841 = _15842;
                    _15838 = _15839;
                    spvUnsafeArray<uint4, 4> _9239;
                    float3 _17215;
                    float3 _17216;
                    for (int _15829 = 0; _15829 < _2882._m0; _15841 = _17216, _15838 = _17215, _15829++)
                    {
                        _9239[0] = _2889._m0[0u];
                        _9239[1] = _2889._m0[1u];
                        _9239[2] = _2889._m0[2u];
                        _9239[3] = _2889._m0[3u];
                        if ((_9239[_15829 >> 7][(_15829 >> 5) & 3] & (1u << uint(_15829 & 31))) != 0u)
                        {
                            float3 _16281;
                            float3 _16282;
                            do
                            {
                                float3 _10289 = _2882._m1[_15829]._m0.xyz - _3490._m0;
                                float _10298 = fast::clamp(1.0 - (length(_10289) / _2882._m1[_15829]._m0.w), 0.0, 1.0);
                                if (_10298 <= 0.0)
                                {
                                    _16282 = _15841;
                                    _16281 = _15838;
                                    break;
                                }
                                float3 _10312 = fast::normalize(_336._m2 * float4(_10289, 0.0)).xyz;
                                float _10327 = dot(_10312, _15825);
                                float _16129;
                                if ((((_1039._m7 & 112) != int(0u)) || ((_1039._m7 & 8) != int(0u))) || (_1039._m14 != 0))
                                {
                                    _16129 = abs(_10327);
                                }
                                else
                                {
                                    _16129 = fast::max(0.0, _10327);
                                }
                                if ((_10298 * _16129) <= 0.0)
                                {
                                    _16282 = _15841;
                                    _16281 = _15838;
                                    break;
                                }
                                float3 _10399 = (_2882._m1[_15829]._m1.xyz * _2882._m1[_15829]._m1.w) * _336._m13;
                                float3 _10412 = powr(fast::max(mix(float3(dot(_10399, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _10399, float3(_336._m14)) * _10298, float3(0.0)), float3(2.2000000476837158203125));
                                float _16187;
                                do
                                {
                                    if (_2882._m1[_15829]._m2.x < 0.0)
                                    {
                                        _16187 = 1.0;
                                        break;
                                    }
                                    float2 _10475 = float2(int2(_2200.get_width(), _2200.get_height()));
                                    float2 _10482 = _2882._m1[_15829]._m2 / _10475;
                                    float3 _10492 = _3490._m0 - _2882._m1[_15829]._m0.xyz;
                                    float _10504 = ((_2882._m1[_15829]._m0.w * 3.0) * (length(_10492) / _2882._m1[_15829]._m0.w)) * 0.004999999888241291046142578125;
                                    float3 _10526 = (_3490._m0 + ((_3490._m1 * _10504) * (1.0 - fast::max(dot(_3490._m1, fast::normalize(-_10492)), 0.0)))) - _2882._m1[_15829]._m0.xyz;
                                    float _10532 = length(_10526) / _2882._m1[_15829]._m0.w;
                                    float3 _10663 = abs(_10526);
                                    float _10665 = _10663.x;
                                    float _10667 = _10663.y;
                                    bool _10668 = _10665 >= _10667;
                                    bool _10676;
                                    if (_10668)
                                    {
                                        _10676 = _10665 >= _10663.z;
                                    }
                                    else
                                    {
                                        _10676 = _10668;
                                    }
                                    int _16132;
                                    if (_10676)
                                    {
                                        _16132 = (_10526.x > 0.0) ? 0 : 1;
                                    }
                                    else
                                    {
                                        bool _10702 = _10667 >= _10665;
                                        bool _10710;
                                        if (_10702)
                                        {
                                            _10710 = _10667 >= _10663.z;
                                        }
                                        else
                                        {
                                            _10710 = _10702;
                                        }
                                        int _16134;
                                        if (_10710)
                                        {
                                            _16134 = (_10526.y > 0.0) ? 2 : 3;
                                        }
                                        else
                                        {
                                            _16134 = (_10526.z > 0.0) ? 4 : 5;
                                        }
                                        _16132 = _16134;
                                    }
                                    float3 _16137;
                                    float3 _16142;
                                    if (_16132 == 0)
                                    {
                                        _16142 = float3(0.0, -1.0, 0.0);
                                        _16137 = float3(0.0, 0.0, -1.0);
                                    }
                                    else
                                    {
                                        float3 _16138;
                                        float3 _16143;
                                        if (_16132 == 1)
                                        {
                                            _16143 = float3(0.0, -1.0, 0.0);
                                            _16138 = float3(0.0, 0.0, 1.0);
                                        }
                                        else
                                        {
                                            float3 _16139;
                                            float3 _16144;
                                            if (_16132 == 2)
                                            {
                                                _16144 = float3(0.0, 0.0, 1.0);
                                                _16139 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                bool _10774 = _16132 == 3;
                                                float3 _16140;
                                                if (_10774)
                                                {
                                                    _16140 = float3(1.0, 0.0, 0.0);
                                                }
                                                else
                                                {
                                                    _16140 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_16132 == 4));
                                                }
                                                _16144 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_10774));
                                                _16139 = _16140;
                                            }
                                            _16143 = _16144;
                                            _16138 = _16139;
                                        }
                                        _16142 = _16143;
                                        _16137 = _16138;
                                    }
                                    float2 _10544 = float2(0.5) / _10475;
                                    float2 _10547 = _10482 + _10544;
                                    float2 _10553 = (_10482 + float2(0.03125)) - _10544;
                                    float _10560 = _10298 * fast::clamp(1.0 - (_3500 * 0.00048828125), 0.0, 1.0);
                                    int _16147;
                                    if (_10560 > 0.300000011920928955078125)
                                    {
                                        _16147 = 1;
                                    }
                                    else
                                    {
                                        _16147 = (_10560 > 0.100000001490116119384765625) ? 2 : 4;
                                    }
                                    int _10573 = max(1, (_336._m18 / _16147));
                                    float _16149;
                                    _16149 = 0.0;
                                    float _10647;
                                    for (int _16148 = 0; _16148 < _10573; _16149 = _10647, _16148++)
                                    {
                                        float3 _10619 = _10526 + (((_16137 * ((_8938 * _2467[_16148].x) - (_8936 * _2467[_16148].y))) - (_16142 * ((_8936 * _2467[_16148].x) + (_8938 * _2467[_16148].y)))) * _10504);
                                        float3 _10791 = abs(_10619);
                                        float _10793 = _10791.x;
                                        float _10795 = _10791.y;
                                        bool _10796 = _10793 >= _10795;
                                        bool _10804;
                                        if (_10796)
                                        {
                                            _10804 = _10793 >= _10791.z;
                                        }
                                        else
                                        {
                                            _10804 = _10796;
                                        }
                                        float _16150;
                                        float _16155;
                                        float _16160;
                                        int _16165;
                                        if (_10804)
                                        {
                                            bool _10810 = _10619.x > 0.0;
                                            float _16151;
                                            if (_10810)
                                            {
                                                _16151 = -_10619.z;
                                            }
                                            else
                                            {
                                                _16151 = _10619.z;
                                            }
                                            _16165 = _10810 ? 0 : 1;
                                            _16160 = _10793;
                                            _16155 = -_10619.y;
                                            _16150 = _16151;
                                        }
                                        else
                                        {
                                            bool _10830 = _10795 >= _10793;
                                            bool _10838;
                                            if (_10830)
                                            {
                                                _10838 = _10795 >= _10791.z;
                                            }
                                            else
                                            {
                                                _10838 = _10830;
                                            }
                                            float _16152;
                                            float _16157;
                                            float _16162;
                                            int _16167;
                                            if (_10838)
                                            {
                                                bool _10844 = _10619.y > 0.0;
                                                float _16158;
                                                if (_10844)
                                                {
                                                    _16158 = _10619.z;
                                                }
                                                else
                                                {
                                                    _16158 = -_10619.z;
                                                }
                                                _16167 = _10844 ? 2 : 3;
                                                _16162 = _10795;
                                                _16157 = _16158;
                                                _16152 = _10619.x;
                                            }
                                            else
                                            {
                                                bool _10862 = _10619.z > 0.0;
                                                float _16154;
                                                if (_10862)
                                                {
                                                    _16154 = _10619.x;
                                                }
                                                else
                                                {
                                                    _16154 = -_10619.x;
                                                }
                                                _16167 = _10862 ? 4 : 5;
                                                _16162 = _10791.z;
                                                _16157 = -_10619.y;
                                                _16152 = _16154;
                                            }
                                            _16165 = _16167;
                                            _16160 = _16162;
                                            _16155 = _16157;
                                            _16150 = _16152;
                                        }
                                        float2 _10887 = (float2(_16150, _16155) / float2(2.0 * _16160)) + float2(0.5);
                                        _10887.y = 1.0 - _10887.y;
                                        float3 _10643 = float3(fast::clamp(_10482 + (_10887 * float2(0.03125)), _10547, _10553), _10532);
                                        float _16170;
                                        do
                                        {
                                            if (_16165 == 0)
                                            {
                                                _16170 = _2200.sample_compare(_2200Smplr, _10643.xy, _10532);
                                                break;
                                            }
                                            else
                                            {
                                                if (_16165 == 1)
                                                {
                                                    _16170 = _2211.sample_compare(_2211Smplr, _10643.xy, _10532);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_16165 == 2)
                                                    {
                                                        _16170 = _2222.sample_compare(_2222Smplr, _10643.xy, _10532);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_16165 == 3)
                                                        {
                                                            _16170 = _2233.sample_compare(_2233Smplr, _10643.xy, _10532);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            if (_16165 == 4)
                                                            {
                                                                _16170 = _2244.sample_compare(_2244Smplr, _10643.xy, _10532);
                                                                break;
                                                            }
                                                            else
                                                            {
                                                                _16170 = _2251.sample_compare(_2251Smplr, _10643.xy, _10532);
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
                                        _10647 = _16149 + _16170;
                                    }
                                    _16187 = _16149 / float(_10573);
                                    break;
                                } while(false);
                                if (_16187 <= 0.0)
                                {
                                    _16282 = _15841;
                                    _16281 = _15838;
                                    break;
                                }
                                _16282 = _15841 + ((_10412 * _16129) * _16187);
                                _16281 = _15838 + (((_10412 * _16187) * _15411.xyz) * powr(fast::max(0.0, dot(fast::normalize(_10312 + _3495), _15825)), _15824.w));
                                break;
                            } while(false);
                            _17216 = _16282;
                            _17215 = _16281;
                        }
                        else
                        {
                            _17216 = _15841;
                            _17215 = _15838;
                        }
                    }
                    float3 _15892;
                    do
                    {
                        float4 _11063 = _1463.sample(_1463Smplr, _3490._m7);
                        float3 _11071 = ((_11063.xyz * 2.0) - float3(1.0)) * _336._m15;
                        float _10989 = length(_11071);
                        if (_10989 == 0.0)
                        {
                            _15892 = _15841;
                            break;
                        }
                        float _11015 = _10989 * ((dot(_3490._m3, fast::normalize(float3x3(_336._m2[0].xyz, _336._m2[1].xyz, _336._m2[2].xyz) * _11071)) < (-0.25)) ? 0.25 : 1.0);
                        if (_11015 == 0.0)
                        {
                            _15892 = _15841;
                            break;
                        }
                        float3 _11031 = (_3490._m0 * 0.0500000007450580596923828125) + float3(float(_336._m11) * 0.0005000000237487256526947021484375);
                        float3 _11086 = floor(_11031);
                        float3 _11089 = _11031 - _11086;
                        float3 _11097 = (_11089 * _11089) * (float3(3.0) - (_11089 * 2.0));
                        float3 _11171 = fract(_11086 * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11180 = _11171 + float3(dot(_11171, _11171.yxz + float3(19.1900005340576171875)));
                        float _11182 = _11180.x;
                        float _11184 = _11180.y;
                        float _11187 = _11180.z;
                        float3 _11214 = fract((_11086 + float3(1.0, 0.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11223 = _11214 + float3(dot(_11214, _11214.yxz + float3(19.1900005340576171875)));
                        float _11225 = _11223.x;
                        float _11227 = _11223.y;
                        float _11230 = _11223.z;
                        float _11111 = _11097.x;
                        float3 _11257 = fract((_11086 + float3(0.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11266 = _11257 + float3(dot(_11257, _11257.yxz + float3(19.1900005340576171875)));
                        float _11268 = _11266.x;
                        float _11270 = _11266.y;
                        float _11273 = _11266.z;
                        float3 _11300 = fract((_11086 + float3(1.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11309 = _11300 + float3(dot(_11300, _11300.yxz + float3(19.1900005340576171875)));
                        float _11311 = _11309.x;
                        float _11313 = _11309.y;
                        float _11316 = _11309.z;
                        float _11129 = _11097.z;
                        float3 _11343 = fract((_11086 + float3(0.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11352 = _11343 + float3(dot(_11343, _11343.yxz + float3(19.1900005340576171875)));
                        float _11354 = _11352.x;
                        float _11356 = _11352.y;
                        float _11359 = _11352.z;
                        float3 _11386 = fract((_11086 + float3(1.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11395 = _11386 + float3(dot(_11386, _11386.yxz + float3(19.1900005340576171875)));
                        float _11397 = _11395.x;
                        float _11399 = _11395.y;
                        float _11402 = _11395.z;
                        float3 _11429 = fract((_11086 + float3(0.0, 1.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11438 = _11429 + float3(dot(_11429, _11429.yxz + float3(19.1900005340576171875)));
                        float _11440 = _11438.x;
                        float _11442 = _11438.y;
                        float _11445 = _11438.z;
                        float3 _11472 = fract((_11086 + float3(1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11481 = _11472 + float3(dot(_11472, _11472.yxz + float3(19.1900005340576171875)));
                        float _11483 = _11481.x;
                        float _11485 = _11481.y;
                        float _11488 = _11481.z;
                        float _11166 = mix(mix(mix(dot(_11089, float3(-1.0) + (fract(float3((_11182 + _11184) * _11187, (_11182 + _11187) * _11184, (_11184 + _11187) * _11182)) * 2.0)), dot(_11089 - float3(1.0, 0.0, 0.0), float3(-1.0) + (fract(float3((_11225 + _11227) * _11230, (_11225 + _11230) * _11227, (_11227 + _11230) * _11225)) * 2.0)), _11111), mix(dot(_11089 - float3(0.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_11268 + _11270) * _11273, (_11268 + _11273) * _11270, (_11270 + _11273) * _11268)) * 2.0)), dot(_11089 - float3(1.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_11311 + _11313) * _11316, (_11311 + _11316) * _11313, (_11313 + _11316) * _11311)) * 2.0)), _11111), _11129), mix(mix(dot(_11089 - float3(0.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_11354 + _11356) * _11359, (_11354 + _11359) * _11356, (_11356 + _11359) * _11354)) * 2.0)), dot(_11089 - float3(1.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_11397 + _11399) * _11402, (_11397 + _11402) * _11399, (_11399 + _11402) * _11397)) * 2.0)), _11111), mix(dot(_11089 - float3(0.0, 1.0, 1.0), float3(-1.0) + (fract(float3((_11440 + _11442) * _11445, (_11440 + _11445) * _11442, (_11442 + _11445) * _11440)) * 2.0)), dot(_11089 - float3(1.0), float3(-1.0) + (fract(float3((_11483 + _11485) * _11488, (_11483 + _11488) * _11485, (_11485 + _11488) * _11483)) * 2.0)), _11111), _11129), _11097.y);
                        _15892 = _15841 + fast::max(float3(0.0), ((_9395 + _15841) * _11015) * fast::clamp(powr(1.019999980926513671875 - abs(_11166), 5.0), 0.0, 1.0));
                        break;
                    } while(false);
                    bool _11533 = (_1039._m7 & 112) != int(0u);
                    bool _11537 = (_1039._m7 & 8) != int(0u);
                    bool _11540 = _1039._m14 != 0;
                    float3 _15894;
                    float3 _15895;
                    _15895 = _15892;
                    _15894 = _15838;
                    float3 _17229;
                    float3 _17230;
                    float _17375;
                    float _16042;
                    for (int _15893 = 0; _15893 < _336._m27; _16042 = _17375, _15895 = _17230, _15894 = _17229, _15893++)
                    {
                        float3 _11560 = fast::normalize(_336._m2 * float4(_336._m29[_15893]._m0.xyz, 0.0)).xyz;
                        float _11564 = dot(_11560, _15825);
                        float _16010;
                        if ((_11533 || _11537) || _11540)
                        {
                            _16010 = abs(_11564);
                        }
                        else
                        {
                            _16010 = fast::max(0.0, _11564);
                        }
                        if (_16010 <= 0.0)
                        {
                            _17375 = _16042;
                            _17230 = _15895;
                            _17229 = _15894;
                            continue;
                        }
                        float _16058;
                        if (_336._m29[_15893]._m5 > 0.0)
                        {
                            float _11679 = mix(1.0, _1655.sample(_1655Smplr, (((_3490._m0.xy + (_336._m41.xy * (_336._m41.z - _3490._m0.z))) - _336._m40.xy) * _336._m40.zw), level(0.0)).x, _336._m29[_15893]._m5 * fast::clamp(1.0 - ((_3490._m0.z - _336._m41.z) * _336._m41.w), 0.0, 1.0));
                            if (_11679 <= 0.0)
                            {
                                _17375 = _16042;
                                _17230 = _15895;
                                _17229 = _15894;
                                continue;
                            }
                            _16058 = _11679;
                        }
                        else
                        {
                            _16058 = 1.0;
                        }
                        float _16037;
                        do
                        {
                            if (_336._m29[_15893]._m3 == 0)
                            {
                                _16037 = 1.0;
                                break;
                            }
                            float2 _11731 = float2(1.0) / float2(int3(_1770.get_width(), _1770.get_height(), _1770.get_array_size()).xy);
                            bool _16029;
                            float _16038;
                            int _16013 = 0;
                            for (;;)
                            {
                                if (_16013 < _336._m29[_15893]._m3)
                                {
                                    int _11814 = _16013 / 4;
                                    int _11816 = spvSMod(_16013, 4);
                                    float4 _11832 = _336._m29[_15893]._m7[_16013] * float4(_3490._m0 + (_9341 * _336._m29[_15893]._m2[_11814][_11816]), 1.0);
                                    float _11835 = _11832.x * 0.5;
                                    float _11836 = _11835 + 0.5;
                                    float _11839 = _11832.y * 0.5;
                                    float _11840 = 0.5 - _11839;
                                    float _11842 = _11832.z;
                                    float3 _11843 = float3(_11836, _11840, _11842);
                                    float _11859 = _11731.x * 2.0;
                                    float _11860 = fast::min(fast::min(_11836, _11840), fast::min(0.5 - _11835, _11839 + 0.5)) - _11859;
                                    if ((isunordered(_11860, 0.0) || _11860 < 0.0))
                                    {
                                        _16013++;
                                        continue;
                                    }
                                    float _11908 = float(_336._m29[_15893]._m4 + _16013);
                                    int _16014;
                                    float _16015;
                                    _16015 = 0.0;
                                    _16014 = -1;
                                    float _16036;
                                    for (; _16014 <= 1; _16015 = _16036, _16014++)
                                    {
                                        _16036 = _16015;
                                        for (int _16034 = -1; _16034 <= 1; )
                                        {
                                            float4 _11935 = float4(_11843.xy + (float2(float(_16014), float(_16034)) * _11731), _11908, _11842);
                                            _16036 += _1770.sample_compare(_1770Smplr, _11935.xy, uint(rint(_11935.z)), _11842);
                                            _16034++;
                                            continue;
                                        }
                                    }
                                    float _11949 = _16015 * 0.111111111938953399658203125;
                                    int _11880 = _16013 + 1;
                                    bool _11886 = _336._m29[_15893]._m6 > 0.0;
                                    float _16016;
                                    if ((_11880 == _336._m29[_15893]._m3) && _11886)
                                    {
                                        _16016 = mix(1.0, _11949, fast::clamp(_11860 / _336._m29[_15893]._m6, 0.0, 1.0));
                                    }
                                    else
                                    {
                                        _16016 = _11949;
                                    }
                                    float _11756 = _11860 * 10.0;
                                    bool _11758 = _11756 < 1.0;
                                    bool _11765;
                                    if (_11758)
                                    {
                                        _11765 = _11880 < _336._m29[_15893]._m3;
                                    }
                                    else
                                    {
                                        _11765 = _11758;
                                    }
                                    float _16026;
                                    if (_11765)
                                    {
                                        float4 _11974 = _336._m29[_15893]._m7[_11880] * float4(_3490._m0 + (_9341 * _336._m29[_15893]._m2[_11880 / 4][spvSMod(_11880, 4)]), 1.0);
                                        float _11977 = _11974.x * 0.5;
                                        float _11978 = _11977 + 0.5;
                                        float _11981 = _11974.y * 0.5;
                                        float _11982 = 0.5 - _11981;
                                        float _11984 = _11974.z;
                                        float3 _11985 = float3(_11978, _11982, _11984);
                                        float _12002 = fast::min(fast::min(_11978, _11982), fast::min(0.5 - _11977, _11981 + 0.5)) - _11859;
                                        float _16027;
                                        if (_12002 >= 0.0)
                                        {
                                            float _12050 = float(_336._m29[_15893]._m4 + _11880);
                                            int _16021;
                                            float _16022;
                                            _16022 = 0.0;
                                            _16021 = -1;
                                            float _16033;
                                            for (; _16021 <= 1; _16022 = _16033, _16021++)
                                            {
                                                _16033 = _16022;
                                                for (int _16031 = -1; _16031 <= 1; )
                                                {
                                                    float4 _12077 = float4(_11985.xy + (float2(float(_16021), float(_16031)) * _11731), _12050, _11984);
                                                    _16033 += _1770.sample_compare(_1770Smplr, _12077.xy, uint(rint(_12077.z)), _11984);
                                                    _16031++;
                                                    continue;
                                                }
                                            }
                                            float _12091 = _16022 * 0.111111111938953399658203125;
                                            float _16023;
                                            if (((_16013 + 2) == _336._m29[_15893]._m3) && _11886)
                                            {
                                                _16023 = mix(1.0, _12091, fast::clamp(_12002 / _336._m29[_15893]._m6, 0.0, 1.0));
                                            }
                                            else
                                            {
                                                _16023 = _12091;
                                            }
                                            _16027 = mix(_16023, _16016, _11756);
                                        }
                                        else
                                        {
                                            float _16028;
                                            if (_11886)
                                            {
                                                _16028 = mix(1.0, _16016, _11756);
                                            }
                                            else
                                            {
                                                _16028 = _16016;
                                            }
                                            _16027 = _16028;
                                        }
                                        _16026 = _16027;
                                    }
                                    else
                                    {
                                        _16026 = _16016;
                                    }
                                    _16038 = _16026;
                                    _16029 = true;
                                    break;
                                }
                                else
                                {
                                    _16038 = _16042;
                                    _16029 = false;
                                    break;
                                }
                            }
                            if (_16029)
                            {
                                _16037 = _16038;
                                break;
                            }
                            _16037 = 1.0;
                            break;
                        } while(false);
                        float _11606 = _16058 * _16037;
                        if (_11606 <= 0.0)
                        {
                            _17375 = _16037;
                            _17230 = _15895;
                            _17229 = _15894;
                            continue;
                        }
                        float3 _12111 = (_336._m29[_15893]._m1.xyz * _336._m29[_15893]._m1.w) * _336._m13;
                        float3 _12124 = powr(fast::max(mix(float3(dot(_12111, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _12111, float3(_336._m14)), float3(0.0)), float3(2.2000000476837158203125));
                        _17375 = _16037;
                        _17230 = _15895 + ((_12124 * _16010) * _11606);
                        _17229 = _15894 + (((_12124 * _11606) * _15411.xyz) * powr(fast::max(0.0, dot(fast::normalize(_11560 + _3495), _15825)), _15824.w));
                    }
                    _15902 = _15894;
                    _15897 = _15895;
                    _15896 = _9395;
                }
                else
                {
                    _15902 = float3(0.0);
                    _15897 = float3(0.0);
                    _15896 = float3(0.0);
                }
                float3 _15911;
                float3 _15912;
                float3 _15913;
                if (_8924 > 0.0)
                {
                    float3 _8962 = float3(_8924);
                    bool _12176;
                    if (_3510)
                    {
                        _12176 = (_1039._m7 & 120) == 0;
                    }
                    else
                    {
                        _12176 = _3510;
                    }
                    float3 _12179 = fast::normalize(_3490._m1);
                    float3 _15899;
                    _15899 = float3(0.0);
                    float3 _17231;
                    for (int _15898 = 0; _15898 < _336._m27; _15899 = _17231, _15898++)
                    {
                        float _12192 = dot(_336._m29[_15898]._m0.xyz, _12179);
                        float _15988;
                        if (_12176)
                        {
                            _15988 = fast::max(0.0, _12192);
                        }
                        else
                        {
                            _15988 = abs(_12192);
                        }
                        if (_15988 <= 0.0)
                        {
                            _17231 = _15899;
                            continue;
                        }
                        float _15990;
                        if (_336._m29[_15898]._m5 > 0.0)
                        {
                            _15990 = mix(1.0, _1655.sample(_1655Smplr, (((_3490._m0.xy + (_336._m41.xy * (_336._m41.z - _3490._m0.z))) - _336._m40.xy) * _336._m40.zw), level(0.0)).x, _336._m29[_15898]._m5 * fast::clamp(1.0 - ((_3490._m0.z - _336._m41.z) * _336._m41.w), 0.0, 1.0));
                        }
                        else
                        {
                            _15990 = 1.0;
                        }
                        float _16003;
                        if (_15990 > 0.0)
                        {
                            float _15993;
                            do
                            {
                                int _12308 = _336._m29[_15898]._m3 - 1;
                                if (_12308 < 0)
                                {
                                    _15993 = 1.0;
                                    break;
                                }
                                float4 _12389 = _336._m29[_15898]._m7[_12308] * float4(_3490._m0 + (_12179 * _336._m29[_15898]._m2[_12308 / 4][spvSMod(_12308, 4)]), 1.0);
                                float _12392 = _12389.x * 0.5;
                                float _12393 = _12392 + 0.5;
                                float _12396 = _12389.y * 0.5;
                                float _12397 = 0.5 - _12396;
                                float _12399 = _12389.z;
                                float _12417 = fast::min(fast::min(_12393, _12397), fast::min(0.5 - _12392, _12396 + 0.5)) - ((float2(1.0) / float2(int3(_1770.get_width(), _1770.get_height(), _1770.get_array_size()).xy)).x * 2.0);
                                if ((isunordered(_12417, 0.0) || _12417 < 0.0))
                                {
                                    _15993 = 1.0;
                                    break;
                                }
                                float4 _12344 = float4(_12393, _12397, float(_336._m29[_15898]._m4 + _12308), _12399);
                                float _12346 = _1770.sample_compare(_1770Smplr, _12344.xy, uint(rint(_12344.z)), _12399);
                                float _15992;
                                if (_336._m29[_15898]._m6 > 0.0)
                                {
                                    _15992 = mix(1.0, _12346, fast::clamp(_12417 / _336._m29[_15898]._m6, 0.0, 1.0));
                                }
                                else
                                {
                                    _15992 = _12346;
                                }
                                _15993 = _15992;
                                break;
                            } while(false);
                            _16003 = _15990 * _15993;
                        }
                        else
                        {
                            _16003 = _15990;
                        }
                        float3 _12439 = (_336._m29[_15898]._m1.xyz * _336._m29[_15898]._m1.w) * _336._m13;
                        _17231 = _15899 + ((powr(fast::max(mix(float3(dot(_12439, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _12439, float3(_336._m14)), float3(0.0)), float3(2.2000000476837158203125)) * _15988) * _16003);
                    }
                    _15913 = mix(_15896, _3490._m9, _8962);
                    _15912 = mix(_15897, _3490._m10 + _15899, _8962);
                    _15911 = _15902 * (1.0 - _8924);
                }
                else
                {
                    _15913 = _15896;
                    _15912 = _15897;
                    _15911 = _15902;
                }
                float4 _3801 = out.m_3484;
                float3 _12473 = powr(fast::max((powr(fast::max(_3801.xyz, float3(0.0)), float3(2.2000000476837158203125)) * mix(float3(1.0), (_15913 * (1.0 - (in.m_3429 * _336._m16))) + _15912, float3(_1039._m19))) + (_15911 * _1039._m19), float3(0.0)), float3(0.4545454680919647216796875));
                out.m_3484.x = _12473.x;
                out.m_3484.y = _12473.y;
                out.m_3484.z = _12473.z;
            }
            if ((_1039._m14 & 262144) == 262144)
            {
                float4 _3827 = out.m_3484;
                float3 _3829 = _3827.xyz + (_15696.xyz * _1039._m20);
                out.m_3484.x = _3829.x;
                out.m_3484.y = _3829.y;
                out.m_3484.z = _3829.z;
            }
            float4 _3837 = out.m_3484;
            float4 _15986;
            do
            {
                float _12606 = _336._m6.w * _336._m34;
                float3 _12680 = transpose(float3x3(_336._m2[0].xyz, _336._m2[1].xyz, _336._m2[2].xyz)) * _336._m2[3].xyz;
                float3 _12681 = -_12680;
                float _12633 = _12681.z;
                float _12637 = fast::min(_12633, _3490._m0.z);
                float _12641 = fast::max(_12633, _3490._m0.z);
                float _12644 = _12641 - _12637;
                float _15963;
                if (_12644 > 1.0)
                {
                    _15963 = ((fast::min(_12641, _336._m35) - fast::min(_12637, _336._m35)) + (_336._m37 * (exp((-fast::max(fast::max(_12637, _336._m35) - _336._m35, 0.0)) / _336._m37) - exp((-fast::max(fast::max(_12641, _336._m35) - _336._m35, 0.0)) / _336._m37)))) / _12644;
                }
                else
                {
                    _15963 = exp((-fast::max((0.5 * (_12637 + _12641)) - _336._m35, 0.0)) / _336._m37);
                }
                float _12620 = _12606 * smoothstep(_336._m7.x, fast::max(_336._m7.y, _336._m7.x + 1.0), _3500 * mix(_15963, 1.0, _336._m36));
                float _15968;
                do
                {
                    if (_336._m6.w <= 0.0)
                    {
                        _15968 = 0.0;
                        break;
                    }
                    float _15964;
                    do
                    {
                        if (_336._m28.y <= 0.0)
                        {
                            _15964 = 0.0;
                            break;
                        }
                        _15964 = smoothstep(_336._m28.x, fast::max(_336._m28.y, _336._m28.x + 1.0), distance(_12681, _3490._m0));
                        break;
                    } while(false);
                    float _15967;
                    do
                    {
                        if (_336._m7.w <= 0.0)
                        {
                            _15967 = 0.0;
                            break;
                        }
                        float _15966;
                        _15966 = 0.0;
                        for (int _15965 = 0; _15965 < 16; )
                        {
                            float2 _12848 = mix(_12681.xy, _3490._m0.xy, float2((float(_15965) + 0.5) * 0.0625));
                            float2 _12859 = fast::min(_12848 - _336._m8.xy, _336._m8.zw - _12848);
                            _15966 += (1.0 - smoothstep(0.0, _336._m7.w, fast::min(_12859.x, _12859.y)));
                            _15965++;
                            continue;
                        }
                        _15967 = 1.0 - exp(-(((_15966 * 0.375) * distance(_12681.xy, _3490._m0.xy)) / _336._m7.w));
                        break;
                    } while(false);
                    _15968 = _336._m6.w * fast::max(_15964, _15967);
                    break;
                } while(false);
                float _15975;
                if ((_1039._m14 & 16777216) == 16777216)
                {
                    _15975 = 1.0 - smoothstep(_1039._m24, _1039._m25, _3500);
                }
                else
                {
                    _15975 = 1.0;
                }
                if ((_1039._m14 & 67108864) == 67108864)
                {
                    float3 _12515 = mix(_3837.xyz, _336._m6.xyz, float3(_12620));
                    float4 _15647;
                    _15647.x = _12515.x;
                    _15647.y = _12515.y;
                    _15647.z = _12515.z;
                    float3 _12899 = fast::normalize(_3490._m0 + _12680);
                    float4 _12933 = _909.sample(_909Smplr, float3(-_12899.x, _12899.yz));
                    float _12956 = fast::max(dot(_12899, _336._m31.xyz), 0.0);
                    float _12960 = 1.0 - abs(_12899.z);
                    float _15981;
                    do
                    {
                        if (_336._m7.z <= 0.0)
                        {
                            _15981 = 0.0;
                            break;
                        }
                        float3 _13015 = fast::normalize(_12899);
                        float _13017 = _13015.z;
                        float _15980;
                        if (_13017 > 0.0)
                        {
                            _15980 = fast::clamp((fast::max(_336._m35 - _12633, 0.0) + (_336._m37 * exp((-fast::max(fast::max(_12633, _336._m35) - _336._m35, 0.0)) / _336._m37))) / (_13017 * _336._m7.y), 0.0, 1.0);
                        }
                        else
                        {
                            _15980 = 1.0;
                        }
                        _15981 = (_12606 * (1.0 - smoothstep(0.0, _336._m7.z, _13017))) * mix(_15980, 1.0, _336._m36);
                        break;
                    } while(false);
                    _15986 = float4(mix(_15647.xyz, mix((_12933.xyz * _336._m30.xyz) + (_336._m33.xyz * ((((((_12956 * _12956) * _12956) * _12956) * _12960) * _12960) + (0.5 * powr(_12956, 64.0)))), _336._m6.xyz, float3(fast::max(_15981, _336._m6.w * _336._m30.w))), float3(_15968)), _3837.w * _15975);
                    break;
                }
                float4 _15987;
                if (_1039._m26 < 0.0)
                {
                    if (_15975 < 0.5)
                    {
                        discard_fragment();
                    }
                    float3 _12556 = mix(_3837.xyz, _336._m6.xyz, float3(_12620));
                    float4 _15669 = _3837;
                    _15669.x = _12556.x;
                    _15669.y = _12556.y;
                    _15669.z = _12556.z;
                    float3 _13100 = fast::normalize(_3490._m0 + _12680);
                    float4 _13134 = _909.sample(_909Smplr, float3(-_13100.x, _13100.yz));
                    float _13157 = fast::max(dot(_13100, _336._m31.xyz), 0.0);
                    float _13161 = 1.0 - abs(_13100.z);
                    float _15977;
                    do
                    {
                        if (_336._m7.z <= 0.0)
                        {
                            _15977 = 0.0;
                            break;
                        }
                        float3 _13216 = fast::normalize(_13100);
                        float _13218 = _13216.z;
                        float _15976;
                        if (_13218 > 0.0)
                        {
                            _15976 = fast::clamp((fast::max(_336._m35 - _12633, 0.0) + (_336._m37 * exp((-fast::max(fast::max(_12633, _336._m35) - _336._m35, 0.0)) / _336._m37))) / (_13218 * _336._m7.y), 0.0, 1.0);
                        }
                        else
                        {
                            _15976 = 1.0;
                        }
                        _15977 = (_12606 * (1.0 - smoothstep(0.0, _336._m7.z, _13218))) * mix(_15976, 1.0, _336._m36);
                        break;
                    } while(false);
                    float3 _12569 = mix(_15669.xyz, mix((_13134.xyz * _336._m30.xyz) + (_336._m33.xyz * ((((((_13157 * _13157) * _13157) * _13157) * _13161) * _13161) + (0.5 * powr(_13157, 64.0)))), _336._m6.xyz, float3(fast::max(_15977, _336._m6.w * _336._m30.w))), float3(_15968));
                    float4 _15682 = _15669;
                    _15682.x = _12569.x;
                    _15682.y = _12569.y;
                    _15682.z = _12569.z;
                    _15987 = _15682;
                }
                else
                {
                    _15987 = mix(float4(_1039._m26, _1039._m26, _1039._m26, _1039._m27), _3837, float4(((1.0 - _12620) * (1.0 - _15968)) * _15975));
                }
                _15986 = _15987;
                break;
            } while(false);
            out.m_3484 = _15986;
        }
        if (_336._m26 == 1)
        {
            float3 _16714;
            do
            {
                int3 _13345 = clamp(int3(floor(((_3490._m0 - _336._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_336._m5._m3.xyz) - int3(1));
                int _13372 = (((((_13345.z * int(_336._m5._m3.y)) + _13345.y) * int(_336._m5._m3.x)) + _13345.x) * 2) + 1;
                if (_1389._m0[_13372] < 3)
                {
                    _16714 = float3(0.0, 0.20000000298023223876953125, 1.0);
                    break;
                }
                else
                {
                    if (_1389._m0[_13372] < 6)
                    {
                        _16714 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                        break;
                    }
                    else
                    {
                        if (_1389._m0[_13372] < 9)
                        {
                            _16714 = float3(1.0, 0.60000002384185791015625, 0.0);
                            break;
                        }
                    }
                }
                _16714 = float3(1.0, 0.100000001490116119384765625, 0.0);
                break;
            } while(false);
            out.m_3484.x = _16714.x;
            out.m_3484.y = _16714.y;
            out.m_3484.z = _16714.z;
        }
        break;
    } while(false);
    return out;
}


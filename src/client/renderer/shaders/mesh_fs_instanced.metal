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

struct _1389
{
    int _m0[1];
};

struct _1406
{
    int _m0[1];
};

struct _2850
{
    float4 _m0;
    float4 _m1;
    float2 _m2;
};

struct _2852
{
    int _m0;
    _2850 _m1[1];
};

struct _2882
{
    int _m0;
    _2850 _m1[1];
};

struct _2889
{
    uint4 _m0[4];
    float _m1;
};

constant float _15699 = {};
constant float3 _15708 = {};
constant float4 _15733 = {};
constant float4 _17621 = {};

constant spvUnsafeArray<float2, 16> _2469 = spvUnsafeArray<float2, 16>({ float2(0.2770744860172271728515625, 0.69514548778533935546875), float2(-0.59327852725982666015625, -0.1203283965587615966796875), float2(0.449474990367889404296875, 0.246909797191619873046875), float2(-0.1460638940334320068359375, -0.5679666996002197265625), float2(0.64004981517791748046875, -0.407194793224334716796875), float2(-0.3631913959980010986328125, 0.79357779026031494140625), float2(0.124885700643062591552734375, -0.897523820400238037109375), float2(-0.7720317840576171875, 0.443845808506011962890625), float2(0.88518059253692626953125, 0.1653372943401336669921875), float2(-0.52380120754241943359375, -0.726029574871063232421875), float2(0.3642682135105133056640625, 0.596805393695831298828125), float2(-0.833170115947723388671875, -0.33283460140228271484375), float2(0.552725970745086669921875, -0.698580920696258544921875), float2(-0.24071229994297027587890625, 0.3153156936168670654296875), float2(0.72694051265716552734375, -0.14306400716304779052734375), float2(-0.64446747303009033203125, 0.64446747303009033203125) });

struct main0_out
{
    float4 m_3483 [[color(0)]];
    float m_3442 [[color(1)]];
};

struct main0_in
{
    float3 m_3489_m0 [[user(locn0)]];
    float3 m_3489_m1 [[user(locn1)]];
    float3 m_3489_m2 [[user(locn2)]];
    float3 m_3489_m3 [[user(locn3)]];
    float3 m_3489_m4 [[user(locn4)]];
    float3 m_3489_m5 [[user(locn5)]];
    float2 m_3489_m6 [[user(locn6)]];
    float3 m_3489_m7 [[user(locn7)]];
    float4 m_3489_m8 [[user(locn8)]];
    float3 m_3489_m9 [[user(locn9)]];
    float3 m_3489_m10 [[user(locn10)]];
    float m_3489_m11 [[user(locn11)]];
    float m_3447 [[user(locn12), flat]];
    float m_3431 [[user(locn13)]];
};

fragment main0_out main0(main0_in in [[stage_in]], constant _334& _336 [[buffer(0)]], constant _2889& _2891 [[buffer(1)]], constant _1037& _1039 [[buffer(2)]], const device _2852& _2854 [[buffer(3)]], const device _2882& _2884 [[buffer(4)]], const device _1389& _1391 [[buffer(5)]], const device _1406& _1408 [[buffer(6)]], texture2d_array<float> _1014 [[texture(0)]], depth2d<float> _2202 [[texture(1)]], depth2d<float> _2213 [[texture(2)]], depth2d<float> _2224 [[texture(3)]], depth2d<float> _2235 [[texture(4)]], depth2d<float> _2246 [[texture(5)]], depth2d<float> _2253 [[texture(6)]], texture3d<float> _1465 [[texture(7)]], texture3d<float> _1480 [[texture(8)]], texturecube<float> _909 [[texture(9)]], texture2d<float> _1183 [[texture(10)]], texture2d<float> _1187 [[texture(11)]], depth2d_array<float> _1772 [[texture(12)]], texture2d<float> _1657 [[texture(13)]], sampler _1014Smplr [[sampler(0)]], sampler _2202Smplr [[sampler(1)]], sampler _2213Smplr [[sampler(2)]], sampler _2224Smplr [[sampler(3)]], sampler _2235Smplr [[sampler(4)]], sampler _2246Smplr [[sampler(5)]], sampler _2253Smplr [[sampler(6)]], sampler _1465Smplr [[sampler(7)]], sampler _1480Smplr [[sampler(8)]], sampler _909Smplr [[sampler(9)]], sampler _1183Smplr [[sampler(10)]], sampler _1187Smplr [[sampler(11)]], sampler _1772Smplr [[sampler(12)]], sampler _1657Smplr [[sampler(13)]], float4 gl_FragCoord [[position]])
{
    main0_out out = {};
    _259 _3489 = {};
    _3489._m0 = in.m_3489_m0;
    _3489._m1 = in.m_3489_m1;
    _3489._m2 = in.m_3489_m2;
    _3489._m3 = in.m_3489_m3;
    _3489._m4 = in.m_3489_m4;
    _3489._m5 = in.m_3489_m5;
    _3489._m6 = in.m_3489_m6;
    _3489._m7 = in.m_3489_m7;
    _3489._m8 = in.m_3489_m8;
    _3489._m9 = in.m_3489_m9;
    _3489._m10 = in.m_3489_m10;
    _3489._m11 = in.m_3489_m11;
    do
    {
        out.m_3442 = gl_FragCoord.z;
        bool _3449 = in.m_3447 > 0.0;
        bool _3458;
        if (_3449)
        {
            _3458 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy, float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) < in.m_3447;
        }
        else
        {
            _3458 = _3449;
        }
        if (_3458)
        {
            discard_fragment();
        }
        bool _3463 = in.m_3447 < 0.0;
        bool _3473;
        if (_3463)
        {
            _3473 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy, float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) >= (1.0 + in.m_3447);
        }
        else
        {
            _3473 = _3463;
        }
        if (_3473)
        {
            discard_fragment();
        }
        if (_336._m25 != 0)
        {
            out.m_3483 = float4(1.0);
            break;
        }
        float3 _3494 = fast::normalize(-_3489._m2);
        float _3499 = length(_3489._m2);
        bool _3509 = _1039._m14 == 0;
        if (_3509)
        {
            float3 _3949 = float3(_3489._m6, 0.0);
            float4 _3950 = _1014.sample(_1014Smplr, _3949.xy, uint(rint(_3949.z)));
            float4 _16479;
            do
            {
                if (int3(_1014.get_width(), _1014.get_height(), _1014.get_array_size()).z < 4)
                {
                    _16479 = float4(0.0);
                    break;
                }
                float3 _3967 = float3(_3489._m6, 3.0);
                _16479 = _1014.sample(_1014Smplr, _3967.xy, uint(rint(_3967.z)));
                break;
            } while(false);
            float3 _3529 = _3950.xyz * (1.0 - _16479.w);
            _3950.x = _3529.x;
            _3950.y = _3529.y;
            _3950.z = _3529.z;
            float3 _3548 = _3950.xyz + ((_1039._m33[0] * _16479.x).xyz * _16479.w);
            float4 _15068 = _3950;
            _15068.x = _3548.x;
            _15068.y = _3548.y;
            _15068.z = _3548.z;
            float3 _3567 = _15068.xyz + ((_1039._m33[1] * _16479.y).xyz * _16479.w);
            float4 _15076 = _15068;
            _15076.x = _3567.x;
            _15076.y = _3567.y;
            _15076.z = _3567.z;
            float3 _3586 = _15076.xyz + ((_1039._m33[2] * _16479.z).xyz * _16479.w);
            float4 _15084 = _15076;
            _15084.x = _3586.x;
            _15084.y = _3586.y;
            _15084.z = _3586.z;
            float4 _16483;
            if (_336._m26 == 2)
            {
                float3 _16481;
                do
                {
                    int3 _4030 = clamp(int3(floor(((_3489._m0 - _336._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_336._m5._m3.xyz) - int3(1));
                    int _4057 = (((((_4030.z * int(_336._m5._m3.y)) + _4030.y) * int(_336._m5._m3.x)) + _4030.x) * 2) + 1;
                    if (_1391._m0[_4057] < 3)
                    {
                        _16481 = float3(0.0, 0.20000000298023223876953125, 1.0);
                        break;
                    }
                    else
                    {
                        if (_1391._m0[_4057] < 6)
                        {
                            _16481 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                            break;
                        }
                        else
                        {
                            if (_1391._m0[_4057] < 9)
                            {
                                _16481 = float3(1.0, 0.60000002384185791015625, 0.0);
                                break;
                            }
                        }
                    }
                    _16481 = float3(1.0, 0.100000001490116119384765625, 0.0);
                    break;
                } while(false);
                float3 _3979 = _16481 * (0.5 + dot(_15084.xyz, float3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625)));
                float4 _15093 = _15084;
                _15093.x = _3979.x;
                _15093.y = _3979.y;
                _15093.z = _3979.z;
                _16483 = _15093;
            }
            else
            {
                _16483 = _15084;
            }
            out.m_3483 = _16483 * _3489._m8;
            float _4094 = fast::clamp((_3499 - _336._m17) * 0.0078125, 0.0, 1.0);
            float3 _16608;
            float3 _16609;
            float3 _16614;
            float4 _16629;
            float3 _16633;
            if (_4094 < 1.0)
            {
                float4 _16535;
                float3 _16536;
                if ((_1039._m14 & 131072) == 131072)
                {
                    _16536 = fast::normalize(_3489._m3);
                    _16535 = float4(_16483.xyz, powr(1.0 + _1039._m11, 4.0));
                }
                else
                {
                    float3 _4226 = float3(_3489._m6, 1.0);
                    float4 _4227 = _1014.sample(_1014Smplr, _4226.xy, uint(rint(_4226.z)));
                    float3 _4237 = float3(_1039._m9, _1039._m9, 1.0);
                    float3 _4262 = float3(_3489._m6, 2.0);
                    float4 _4263 = _1014.sample(_1014Smplr, _4262.xy, uint(rint(_4262.z)));
                    float3 _4268 = _4263.xyz * _1039._m10;
                    float4 _15099;
                    _15099.x = _4268.x;
                    _15099.y = _4268.y;
                    _15099.z = _4268.z;
                    float2 _4295;
                    _4295.x = _1014.calculate_clamped_lod(_1014Smplr, _3489._m6);
                    _4295.y = _1014.calculate_unclamped_lod(_1014Smplr, _3489._m6);
                    float _4317 = powr(1.0 + (_1039._m11 * _4263.w), 4.0);
                    float4 _16534;
                    if ((_1039._m7 & 65536) != int(0u))
                    {
                        float3 _4335 = _15099.xyz * powr((_4317 + 8.0) / (powr(1.0 + _1039._m11, 4.0) + 8.0), 0.4545454680919647216796875);
                        float4 _15106;
                        _15106.x = _4335.x;
                        _15106.y = _4335.y;
                        _15106.z = _4335.z;
                        _16534 = _15106;
                    }
                    else
                    {
                        _16534 = _15099;
                    }
                    float4 _15112 = _16534;
                    _15112.w = _4317 * fast::min(1.0 / (1.0 + (_4317 * ((1.0 / fast::clamp(length(((_1014.sample(_1014Smplr, _4226.xy, uint(rint(_4226.z)), level(0.0)).xyz * 2.0) - float3(1.0)) * _4237), 0.0, 1.0)) - 1.0))), 1.0 / (1.0 + (_4317 * ((1.0 / fast::clamp(length(((_1014.sample(_1014Smplr, _4226.xy, uint(rint(_4226.z)), level(fast::max(1.0, _4295.x))).xyz * 2.0) - float3(1.0)) * _4237), 0.0, 1.0)) - 1.0))));
                    _16536 = fast::normalize(float3x3(_3489._m4, _3489._m5, _3489._m3) * (((_4227.xyz * 2.0) - float3(1.0)) * _4237));
                    _16535 = _15112;
                }
                float3 _4394 = powr(fast::max(_16535.xyz, float3(0.0)), float3(2.2000000476837158203125));
                float4 _15114 = _16535;
                _15114.x = _4394.x;
                _15114.y = _4394.y;
                _15114.z = _4394.z;
                float _4402 = fract(sin(dot(_3489._m0, float3(12.98980045318603515625, 78.233001708984375, 45.16400146484375))) * 43758.546875) * 6.28318500518798828125;
                float _4106 = sin(_4402);
                float _4108 = cos(_4402);
                float3 _4517 = fast::normalize(_3489._m1);
                float _4538 = 0.5 * _4517.z;
                float4 _4576 = _1480.sample(_1480Smplr, _3489._m7);
                float4 _4583 = _1480.sample(_1480Smplr, _3489._m7);
                float _4548 = fast::max(0.25, _4576.y) * (1.0 - (_4583.x * _336._m16));
                float3 _16539;
                _16539 = float3(0.0);
                for (int _16538 = 0; _16538 < _336._m27; )
                {
                    float3 _4636 = (_336._m29[_16538]._m1.xyz * _336._m29[_16538]._m1.w) * _336._m13;
                    _16539 += (powr(fast::max(mix(float3(dot(_4636, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _4636, float3(_336._m14)), float3(0.0)), float3(2.2000000476837158203125)) * fast::max(_336._m29[_16538]._m0.z, 0.0));
                    _16538++;
                    continue;
                }
                float3 _4571 = (powr(fast::max((powr(float3(2.0) + _909.sample(_909Smplr, _4517, level(6.0)).xyz, float3(2.0)) * float3(_336._m12)) * _4548, float3(0.0)), float3(2.2000000476837158203125)) * mix(0.5, 1.0, 0.5 + _4538)) + (((_16539 * float3(0.1500000059604644775390625, 0.1599999964237213134765625, 0.0900000035762786865234375)) * powr(fast::max(float3(_4548), float3(0.0)), float3(2.2000000476837158203125))) * (0.5 - _4538));
                float3 _16551;
                float3 _16554;
                if (_336._m23 == 0)
                {
                    int3 _4677 = clamp(int3(floor(((_3489._m0 - _336._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_336._m5._m3.xyz) - int3(1));
                    int _4698 = ((((_4677.z * int(_336._m5._m3.y)) + _4677.y) * int(_336._m5._m3.x)) + _4677.x) * 2;
                    int _4704 = _4698 + 1;
                    float3 _16552;
                    float3 _16555;
                    _16555 = float3(0.0);
                    _16552 = float3(0.0);
                    float3 _17162;
                    float3 _17163;
                    for (int _16540 = 0; _16540 < _1391._m0[_4704]; _16555 = _17163, _16552 = _17162, _16540++)
                    {
                        int _4447 = _1391._m0[_4698] + _16540;
                        do
                        {
                            float3 _4741 = _2854._m1[_1408._m0[_4447]]._m0.xyz - _3489._m0;
                            float _4750 = fast::clamp(1.0 - (length(_4741) / _2854._m1[_1408._m0[_4447]]._m0.w), 0.0, 1.0);
                            if (_4750 <= 0.0)
                            {
                                _17163 = _16555;
                                _17162 = _16552;
                                break;
                            }
                            float3 _4764 = fast::normalize(_336._m2 * float4(_4741, 0.0)).xyz;
                            float _4779 = dot(_4764, _16536);
                            float _17010;
                            if ((((_1039._m7 & 112) != int(0u)) || ((_1039._m7 & 8) != int(0u))) || (_1039._m14 != 0))
                            {
                                _17010 = abs(_4779);
                            }
                            else
                            {
                                _17010 = fast::max(0.0, _4779);
                            }
                            if ((_4750 * _17010) <= 0.0)
                            {
                                _17163 = _16555;
                                _17162 = _16552;
                                break;
                            }
                            float3 _4851 = (_2854._m1[_1408._m0[_4447]]._m1.xyz * _2854._m1[_1408._m0[_4447]]._m1.w) * _336._m13;
                            float3 _4864 = powr(fast::max(mix(float3(dot(_4851, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _4851, float3(_336._m14)) * _4750, float3(0.0)), float3(2.2000000476837158203125));
                            float _17068;
                            do
                            {
                                if (_2854._m1[_1408._m0[_4447]]._m2.x < 0.0)
                                {
                                    _17068 = 1.0;
                                    break;
                                }
                                float2 _4927 = float2(int2(_2202.get_width(), _2202.get_height()));
                                float2 _4934 = _2854._m1[_1408._m0[_4447]]._m2 / _4927;
                                float3 _4944 = _3489._m0 - _2854._m1[_1408._m0[_4447]]._m0.xyz;
                                float _4956 = ((_2854._m1[_1408._m0[_4447]]._m0.w * 3.0) * (length(_4944) / _2854._m1[_1408._m0[_4447]]._m0.w)) * 0.004999999888241291046142578125;
                                float3 _4978 = (_3489._m0 + ((_3489._m1 * _4956) * (1.0 - fast::max(dot(_3489._m1, fast::normalize(-_4944)), 0.0)))) - _2854._m1[_1408._m0[_4447]]._m0.xyz;
                                float _4984 = length(_4978) / _2854._m1[_1408._m0[_4447]]._m0.w;
                                float3 _5115 = abs(_4978);
                                float _5117 = _5115.x;
                                float _5119 = _5115.y;
                                bool _5120 = _5117 >= _5119;
                                bool _5128;
                                if (_5120)
                                {
                                    _5128 = _5117 >= _5115.z;
                                }
                                else
                                {
                                    _5128 = _5120;
                                }
                                int _17013;
                                if (_5128)
                                {
                                    _17013 = (_4978.x > 0.0) ? 0 : 1;
                                }
                                else
                                {
                                    bool _5154 = _5119 >= _5117;
                                    bool _5162;
                                    if (_5154)
                                    {
                                        _5162 = _5119 >= _5115.z;
                                    }
                                    else
                                    {
                                        _5162 = _5154;
                                    }
                                    int _17015;
                                    if (_5162)
                                    {
                                        _17015 = (_4978.y > 0.0) ? 2 : 3;
                                    }
                                    else
                                    {
                                        _17015 = (_4978.z > 0.0) ? 4 : 5;
                                    }
                                    _17013 = _17015;
                                }
                                float3 _17018;
                                float3 _17023;
                                if (_17013 == 0)
                                {
                                    _17023 = float3(0.0, -1.0, 0.0);
                                    _17018 = float3(0.0, 0.0, -1.0);
                                }
                                else
                                {
                                    float3 _17019;
                                    float3 _17024;
                                    if (_17013 == 1)
                                    {
                                        _17024 = float3(0.0, -1.0, 0.0);
                                        _17019 = float3(0.0, 0.0, 1.0);
                                    }
                                    else
                                    {
                                        float3 _17020;
                                        float3 _17025;
                                        if (_17013 == 2)
                                        {
                                            _17025 = float3(0.0, 0.0, 1.0);
                                            _17020 = float3(1.0, 0.0, 0.0);
                                        }
                                        else
                                        {
                                            bool _5226 = _17013 == 3;
                                            float3 _17021;
                                            if (_5226)
                                            {
                                                _17021 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                _17021 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_17013 == 4));
                                            }
                                            _17025 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_5226));
                                            _17020 = _17021;
                                        }
                                        _17024 = _17025;
                                        _17019 = _17020;
                                    }
                                    _17023 = _17024;
                                    _17018 = _17019;
                                }
                                float2 _4996 = float2(0.5) / _4927;
                                float2 _4999 = _4934 + _4996;
                                float2 _5005 = (_4934 + float2(0.03125)) - _4996;
                                float _5012 = _4750 * fast::clamp(1.0 - (_3499 * 0.00048828125), 0.0, 1.0);
                                int _17028;
                                if (_5012 > 0.300000011920928955078125)
                                {
                                    _17028 = 1;
                                }
                                else
                                {
                                    _17028 = (_5012 > 0.100000001490116119384765625) ? 2 : 4;
                                }
                                int _5025 = max(1, (_336._m18 / _17028));
                                float _17030;
                                _17030 = 0.0;
                                float _5099;
                                for (int _17029 = 0; _17029 < _5025; _17030 = _5099, _17029++)
                                {
                                    float3 _5071 = _4978 + (((_17018 * ((_4108 * _2469[_17029].x) - (_4106 * _2469[_17029].y))) - (_17023 * ((_4106 * _2469[_17029].x) + (_4108 * _2469[_17029].y)))) * _4956);
                                    float3 _5243 = abs(_5071);
                                    float _5245 = _5243.x;
                                    float _5247 = _5243.y;
                                    bool _5248 = _5245 >= _5247;
                                    bool _5256;
                                    if (_5248)
                                    {
                                        _5256 = _5245 >= _5243.z;
                                    }
                                    else
                                    {
                                        _5256 = _5248;
                                    }
                                    float _17031;
                                    float _17036;
                                    float _17041;
                                    int _17046;
                                    if (_5256)
                                    {
                                        bool _5262 = _5071.x > 0.0;
                                        float _17032;
                                        if (_5262)
                                        {
                                            _17032 = -_5071.z;
                                        }
                                        else
                                        {
                                            _17032 = _5071.z;
                                        }
                                        _17046 = _5262 ? 0 : 1;
                                        _17041 = _5245;
                                        _17036 = -_5071.y;
                                        _17031 = _17032;
                                    }
                                    else
                                    {
                                        bool _5282 = _5247 >= _5245;
                                        bool _5290;
                                        if (_5282)
                                        {
                                            _5290 = _5247 >= _5243.z;
                                        }
                                        else
                                        {
                                            _5290 = _5282;
                                        }
                                        float _17033;
                                        float _17038;
                                        float _17043;
                                        int _17048;
                                        if (_5290)
                                        {
                                            bool _5296 = _5071.y > 0.0;
                                            float _17039;
                                            if (_5296)
                                            {
                                                _17039 = _5071.z;
                                            }
                                            else
                                            {
                                                _17039 = -_5071.z;
                                            }
                                            _17048 = _5296 ? 2 : 3;
                                            _17043 = _5247;
                                            _17038 = _17039;
                                            _17033 = _5071.x;
                                        }
                                        else
                                        {
                                            bool _5314 = _5071.z > 0.0;
                                            float _17035;
                                            if (_5314)
                                            {
                                                _17035 = _5071.x;
                                            }
                                            else
                                            {
                                                _17035 = -_5071.x;
                                            }
                                            _17048 = _5314 ? 4 : 5;
                                            _17043 = _5243.z;
                                            _17038 = -_5071.y;
                                            _17033 = _17035;
                                        }
                                        _17046 = _17048;
                                        _17041 = _17043;
                                        _17036 = _17038;
                                        _17031 = _17033;
                                    }
                                    float2 _5339 = (float2(_17031, _17036) / float2(2.0 * _17041)) + float2(0.5);
                                    _5339.y = 1.0 - _5339.y;
                                    float3 _5095 = float3(fast::clamp(_4934 + (_5339 * float2(0.03125)), _4999, _5005), _4984);
                                    float _17051;
                                    do
                                    {
                                        if (_17046 == 0)
                                        {
                                            _17051 = _2202.sample_compare(_2202Smplr, _5095.xy, _4984);
                                            break;
                                        }
                                        else
                                        {
                                            if (_17046 == 1)
                                            {
                                                _17051 = _2213.sample_compare(_2213Smplr, _5095.xy, _4984);
                                                break;
                                            }
                                            else
                                            {
                                                if (_17046 == 2)
                                                {
                                                    _17051 = _2224.sample_compare(_2224Smplr, _5095.xy, _4984);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_17046 == 3)
                                                    {
                                                        _17051 = _2235.sample_compare(_2235Smplr, _5095.xy, _4984);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_17046 == 4)
                                                        {
                                                            _17051 = _2246.sample_compare(_2246Smplr, _5095.xy, _4984);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            _17051 = _2253.sample_compare(_2253Smplr, _5095.xy, _4984);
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
                                    _5099 = _17030 + _17051;
                                }
                                _17068 = _17030 / float(_5025);
                                break;
                            } while(false);
                            if (_17068 <= 0.0)
                            {
                                _17163 = _16555;
                                _17162 = _16552;
                                break;
                            }
                            _17163 = _16555 + ((_4864 * _17010) * _17068);
                            _17162 = _16552 + (((_4864 * _17068) * _15114.xyz) * powr(fast::max(0.0, dot(fast::normalize(_4764 + _3494), _16536)), _16535.w));
                            break;
                        } while(false);
                    }
                    _16554 = _16555;
                    _16551 = _16552;
                }
                else
                {
                    _16554 = float3(0.0);
                    _16551 = float3(0.0);
                }
                float3 _16550;
                float3 _16553;
                _16553 = _16554;
                _16550 = _16551;
                spvUnsafeArray<uint4, 4> _4415;
                float3 _17355;
                float3 _17356;
                for (int _16541 = 0; _16541 < _2884._m0; _16553 = _17356, _16550 = _17355, _16541++)
                {
                    _4415[0] = _2891._m0[0u];
                    _4415[1] = _2891._m0[1u];
                    _4415[2] = _2891._m0[2u];
                    _4415[3] = _2891._m0[3u];
                    if ((_4415[_16541 >> 7][(_16541 >> 5) & 3] & (1u << uint(_16541 & 31))) != 0u)
                    {
                        float3 _16982;
                        float3 _16983;
                        do
                        {
                            float3 _5465 = _2884._m1[_16541]._m0.xyz - _3489._m0;
                            float _5474 = fast::clamp(1.0 - (length(_5465) / _2884._m1[_16541]._m0.w), 0.0, 1.0);
                            if (_5474 <= 0.0)
                            {
                                _16983 = _16553;
                                _16982 = _16550;
                                break;
                            }
                            float3 _5488 = fast::normalize(_336._m2 * float4(_5465, 0.0)).xyz;
                            float _5503 = dot(_5488, _16536);
                            float _16830;
                            if ((((_1039._m7 & 112) != int(0u)) || ((_1039._m7 & 8) != int(0u))) || (_1039._m14 != 0))
                            {
                                _16830 = abs(_5503);
                            }
                            else
                            {
                                _16830 = fast::max(0.0, _5503);
                            }
                            if ((_5474 * _16830) <= 0.0)
                            {
                                _16983 = _16553;
                                _16982 = _16550;
                                break;
                            }
                            float3 _5575 = (_2884._m1[_16541]._m1.xyz * _2884._m1[_16541]._m1.w) * _336._m13;
                            float3 _5588 = powr(fast::max(mix(float3(dot(_5575, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _5575, float3(_336._m14)) * _5474, float3(0.0)), float3(2.2000000476837158203125));
                            float _16888;
                            do
                            {
                                if (_2884._m1[_16541]._m2.x < 0.0)
                                {
                                    _16888 = 1.0;
                                    break;
                                }
                                float2 _5651 = float2(int2(_2202.get_width(), _2202.get_height()));
                                float2 _5658 = _2884._m1[_16541]._m2 / _5651;
                                float3 _5668 = _3489._m0 - _2884._m1[_16541]._m0.xyz;
                                float _5680 = ((_2884._m1[_16541]._m0.w * 3.0) * (length(_5668) / _2884._m1[_16541]._m0.w)) * 0.004999999888241291046142578125;
                                float3 _5702 = (_3489._m0 + ((_3489._m1 * _5680) * (1.0 - fast::max(dot(_3489._m1, fast::normalize(-_5668)), 0.0)))) - _2884._m1[_16541]._m0.xyz;
                                float _5708 = length(_5702) / _2884._m1[_16541]._m0.w;
                                float3 _5839 = abs(_5702);
                                float _5841 = _5839.x;
                                float _5843 = _5839.y;
                                bool _5844 = _5841 >= _5843;
                                bool _5852;
                                if (_5844)
                                {
                                    _5852 = _5841 >= _5839.z;
                                }
                                else
                                {
                                    _5852 = _5844;
                                }
                                int _16833;
                                if (_5852)
                                {
                                    _16833 = (_5702.x > 0.0) ? 0 : 1;
                                }
                                else
                                {
                                    bool _5878 = _5843 >= _5841;
                                    bool _5886;
                                    if (_5878)
                                    {
                                        _5886 = _5843 >= _5839.z;
                                    }
                                    else
                                    {
                                        _5886 = _5878;
                                    }
                                    int _16835;
                                    if (_5886)
                                    {
                                        _16835 = (_5702.y > 0.0) ? 2 : 3;
                                    }
                                    else
                                    {
                                        _16835 = (_5702.z > 0.0) ? 4 : 5;
                                    }
                                    _16833 = _16835;
                                }
                                float3 _16838;
                                float3 _16843;
                                if (_16833 == 0)
                                {
                                    _16843 = float3(0.0, -1.0, 0.0);
                                    _16838 = float3(0.0, 0.0, -1.0);
                                }
                                else
                                {
                                    float3 _16839;
                                    float3 _16844;
                                    if (_16833 == 1)
                                    {
                                        _16844 = float3(0.0, -1.0, 0.0);
                                        _16839 = float3(0.0, 0.0, 1.0);
                                    }
                                    else
                                    {
                                        float3 _16840;
                                        float3 _16845;
                                        if (_16833 == 2)
                                        {
                                            _16845 = float3(0.0, 0.0, 1.0);
                                            _16840 = float3(1.0, 0.0, 0.0);
                                        }
                                        else
                                        {
                                            bool _5950 = _16833 == 3;
                                            float3 _16841;
                                            if (_5950)
                                            {
                                                _16841 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                _16841 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_16833 == 4));
                                            }
                                            _16845 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_5950));
                                            _16840 = _16841;
                                        }
                                        _16844 = _16845;
                                        _16839 = _16840;
                                    }
                                    _16843 = _16844;
                                    _16838 = _16839;
                                }
                                float2 _5720 = float2(0.5) / _5651;
                                float2 _5723 = _5658 + _5720;
                                float2 _5729 = (_5658 + float2(0.03125)) - _5720;
                                float _5736 = _5474 * fast::clamp(1.0 - (_3499 * 0.00048828125), 0.0, 1.0);
                                int _16848;
                                if (_5736 > 0.300000011920928955078125)
                                {
                                    _16848 = 1;
                                }
                                else
                                {
                                    _16848 = (_5736 > 0.100000001490116119384765625) ? 2 : 4;
                                }
                                int _5749 = max(1, (_336._m18 / _16848));
                                float _16850;
                                _16850 = 0.0;
                                float _5823;
                                for (int _16849 = 0; _16849 < _5749; _16850 = _5823, _16849++)
                                {
                                    float3 _5795 = _5702 + (((_16838 * ((_4108 * _2469[_16849].x) - (_4106 * _2469[_16849].y))) - (_16843 * ((_4106 * _2469[_16849].x) + (_4108 * _2469[_16849].y)))) * _5680);
                                    float3 _5967 = abs(_5795);
                                    float _5969 = _5967.x;
                                    float _5971 = _5967.y;
                                    bool _5972 = _5969 >= _5971;
                                    bool _5980;
                                    if (_5972)
                                    {
                                        _5980 = _5969 >= _5967.z;
                                    }
                                    else
                                    {
                                        _5980 = _5972;
                                    }
                                    float _16851;
                                    float _16856;
                                    float _16861;
                                    int _16866;
                                    if (_5980)
                                    {
                                        bool _5986 = _5795.x > 0.0;
                                        float _16852;
                                        if (_5986)
                                        {
                                            _16852 = -_5795.z;
                                        }
                                        else
                                        {
                                            _16852 = _5795.z;
                                        }
                                        _16866 = _5986 ? 0 : 1;
                                        _16861 = _5969;
                                        _16856 = -_5795.y;
                                        _16851 = _16852;
                                    }
                                    else
                                    {
                                        bool _6006 = _5971 >= _5969;
                                        bool _6014;
                                        if (_6006)
                                        {
                                            _6014 = _5971 >= _5967.z;
                                        }
                                        else
                                        {
                                            _6014 = _6006;
                                        }
                                        float _16853;
                                        float _16858;
                                        float _16863;
                                        int _16868;
                                        if (_6014)
                                        {
                                            bool _6020 = _5795.y > 0.0;
                                            float _16859;
                                            if (_6020)
                                            {
                                                _16859 = _5795.z;
                                            }
                                            else
                                            {
                                                _16859 = -_5795.z;
                                            }
                                            _16868 = _6020 ? 2 : 3;
                                            _16863 = _5971;
                                            _16858 = _16859;
                                            _16853 = _5795.x;
                                        }
                                        else
                                        {
                                            bool _6038 = _5795.z > 0.0;
                                            float _16855;
                                            if (_6038)
                                            {
                                                _16855 = _5795.x;
                                            }
                                            else
                                            {
                                                _16855 = -_5795.x;
                                            }
                                            _16868 = _6038 ? 4 : 5;
                                            _16863 = _5967.z;
                                            _16858 = -_5795.y;
                                            _16853 = _16855;
                                        }
                                        _16866 = _16868;
                                        _16861 = _16863;
                                        _16856 = _16858;
                                        _16851 = _16853;
                                    }
                                    float2 _6063 = (float2(_16851, _16856) / float2(2.0 * _16861)) + float2(0.5);
                                    _6063.y = 1.0 - _6063.y;
                                    float3 _5819 = float3(fast::clamp(_5658 + (_6063 * float2(0.03125)), _5723, _5729), _5708);
                                    float _16871;
                                    do
                                    {
                                        if (_16866 == 0)
                                        {
                                            _16871 = _2202.sample_compare(_2202Smplr, _5819.xy, _5708);
                                            break;
                                        }
                                        else
                                        {
                                            if (_16866 == 1)
                                            {
                                                _16871 = _2213.sample_compare(_2213Smplr, _5819.xy, _5708);
                                                break;
                                            }
                                            else
                                            {
                                                if (_16866 == 2)
                                                {
                                                    _16871 = _2224.sample_compare(_2224Smplr, _5819.xy, _5708);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_16866 == 3)
                                                    {
                                                        _16871 = _2235.sample_compare(_2235Smplr, _5819.xy, _5708);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_16866 == 4)
                                                        {
                                                            _16871 = _2246.sample_compare(_2246Smplr, _5819.xy, _5708);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            _16871 = _2253.sample_compare(_2253Smplr, _5819.xy, _5708);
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
                                    _5823 = _16850 + _16871;
                                }
                                _16888 = _16850 / float(_5749);
                                break;
                            } while(false);
                            if (_16888 <= 0.0)
                            {
                                _16983 = _16553;
                                _16982 = _16550;
                                break;
                            }
                            _16983 = _16553 + ((_5588 * _16830) * _16888);
                            _16982 = _16550 + (((_5588 * _16888) * _15114.xyz) * powr(fast::max(0.0, dot(fast::normalize(_5488 + _3494), _16536)), _16535.w));
                            break;
                        } while(false);
                        _17356 = _16983;
                        _17355 = _16982;
                    }
                    else
                    {
                        _17356 = _16553;
                        _17355 = _16550;
                    }
                }
                float3 _16604;
                do
                {
                    float4 _6239 = _1465.sample(_1465Smplr, _3489._m7);
                    float3 _6247 = ((_6239.xyz * 2.0) - float3(1.0)) * _336._m15;
                    float _6165 = length(_6247);
                    if (_6165 == 0.0)
                    {
                        _16604 = _16553;
                        break;
                    }
                    float _6191 = _6165 * ((dot(_3489._m3, fast::normalize(float3x3(_336._m2[0].xyz, _336._m2[1].xyz, _336._m2[2].xyz) * _6247)) < (-0.25)) ? 0.25 : 1.0);
                    if (_6191 == 0.0)
                    {
                        _16604 = _16553;
                        break;
                    }
                    float3 _6207 = (_3489._m0 * 0.0500000007450580596923828125) + float3(float(_336._m11) * 0.0005000000237487256526947021484375);
                    float3 _6262 = floor(_6207);
                    float3 _6265 = _6207 - _6262;
                    float3 _6273 = (_6265 * _6265) * (float3(3.0) - (_6265 * 2.0));
                    float3 _6347 = fract(_6262 * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6356 = _6347 + float3(dot(_6347, _6347.yxz + float3(19.1900005340576171875)));
                    float _6358 = _6356.x;
                    float _6360 = _6356.y;
                    float _6363 = _6356.z;
                    float3 _6390 = fract((_6262 + float3(1.0, 0.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6399 = _6390 + float3(dot(_6390, _6390.yxz + float3(19.1900005340576171875)));
                    float _6401 = _6399.x;
                    float _6403 = _6399.y;
                    float _6406 = _6399.z;
                    float _6287 = _6273.x;
                    float3 _6433 = fract((_6262 + float3(0.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6442 = _6433 + float3(dot(_6433, _6433.yxz + float3(19.1900005340576171875)));
                    float _6444 = _6442.x;
                    float _6446 = _6442.y;
                    float _6449 = _6442.z;
                    float3 _6476 = fract((_6262 + float3(1.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6485 = _6476 + float3(dot(_6476, _6476.yxz + float3(19.1900005340576171875)));
                    float _6487 = _6485.x;
                    float _6489 = _6485.y;
                    float _6492 = _6485.z;
                    float _6305 = _6273.z;
                    float3 _6519 = fract((_6262 + float3(0.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6528 = _6519 + float3(dot(_6519, _6519.yxz + float3(19.1900005340576171875)));
                    float _6530 = _6528.x;
                    float _6532 = _6528.y;
                    float _6535 = _6528.z;
                    float3 _6562 = fract((_6262 + float3(1.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6571 = _6562 + float3(dot(_6562, _6562.yxz + float3(19.1900005340576171875)));
                    float _6573 = _6571.x;
                    float _6575 = _6571.y;
                    float _6578 = _6571.z;
                    float3 _6605 = fract((_6262 + float3(0.0, 1.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6614 = _6605 + float3(dot(_6605, _6605.yxz + float3(19.1900005340576171875)));
                    float _6616 = _6614.x;
                    float _6618 = _6614.y;
                    float _6621 = _6614.z;
                    float3 _6648 = fract((_6262 + float3(1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6657 = _6648 + float3(dot(_6648, _6648.yxz + float3(19.1900005340576171875)));
                    float _6659 = _6657.x;
                    float _6661 = _6657.y;
                    float _6664 = _6657.z;
                    float _6342 = mix(mix(mix(dot(_6265, float3(-1.0) + (fract(float3((_6358 + _6360) * _6363, (_6358 + _6363) * _6360, (_6360 + _6363) * _6358)) * 2.0)), dot(_6265 - float3(1.0, 0.0, 0.0), float3(-1.0) + (fract(float3((_6401 + _6403) * _6406, (_6401 + _6406) * _6403, (_6403 + _6406) * _6401)) * 2.0)), _6287), mix(dot(_6265 - float3(0.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_6444 + _6446) * _6449, (_6444 + _6449) * _6446, (_6446 + _6449) * _6444)) * 2.0)), dot(_6265 - float3(1.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_6487 + _6489) * _6492, (_6487 + _6492) * _6489, (_6489 + _6492) * _6487)) * 2.0)), _6287), _6305), mix(mix(dot(_6265 - float3(0.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_6530 + _6532) * _6535, (_6530 + _6535) * _6532, (_6532 + _6535) * _6530)) * 2.0)), dot(_6265 - float3(1.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_6573 + _6575) * _6578, (_6573 + _6578) * _6575, (_6575 + _6578) * _6573)) * 2.0)), _6287), mix(dot(_6265 - float3(0.0, 1.0, 1.0), float3(-1.0) + (fract(float3((_6616 + _6618) * _6621, (_6616 + _6621) * _6618, (_6618 + _6621) * _6616)) * 2.0)), dot(_6265 - float3(1.0), float3(-1.0) + (fract(float3((_6659 + _6661) * _6664, (_6659 + _6664) * _6661, (_6661 + _6664) * _6659)) * 2.0)), _6287), _6305), _6273.y);
                    _16604 = _16553 + fast::max(float3(0.0), ((_4571 + _16553) * _6191) * fast::clamp(powr(1.019999980926513671875 - abs(_6342), 5.0), 0.0, 1.0));
                    break;
                } while(false);
                bool _6709 = (_1039._m7 & 112) != int(0u);
                bool _6713 = (_1039._m7 & 8) != int(0u);
                bool _6716 = _1039._m14 != 0;
                float3 _16606;
                float3 _16607;
                _16607 = _16604;
                _16606 = _16550;
                float3 _17369;
                float3 _17370;
                float _17515;
                float _16745;
                for (int _16605 = 0; _16605 < _336._m27; _16745 = _17515, _16607 = _17370, _16606 = _17369, _16605++)
                {
                    float3 _6736 = fast::normalize(_336._m2 * float4(_336._m29[_16605]._m0.xyz, 0.0)).xyz;
                    float _6740 = dot(_6736, _16536);
                    float _16713;
                    if ((_6709 || _6713) || _6716)
                    {
                        _16713 = abs(_6740);
                    }
                    else
                    {
                        _16713 = fast::max(0.0, _6740);
                    }
                    if (_16713 <= 0.0)
                    {
                        _17515 = _16745;
                        _17370 = _16607;
                        _17369 = _16606;
                        continue;
                    }
                    float _16759;
                    if (_336._m29[_16605]._m5 > 0.0)
                    {
                        float _6855 = mix(1.0, _1657.sample(_1657Smplr, (((_3489._m0.xy + (_336._m41.xy * (_336._m41.z - _3489._m0.z))) - _336._m40.xy) * _336._m40.zw), level(0.0)).x, _336._m29[_16605]._m5 * fast::clamp(1.0 - ((_3489._m0.z - _336._m41.z) * _336._m41.w), 0.0, 1.0));
                        if (_6855 <= 0.0)
                        {
                            _17515 = _16745;
                            _17370 = _16607;
                            _17369 = _16606;
                            continue;
                        }
                        _16759 = _6855;
                    }
                    else
                    {
                        _16759 = 1.0;
                    }
                    float _16740;
                    do
                    {
                        if (_336._m29[_16605]._m3 == 0)
                        {
                            _16740 = 1.0;
                            break;
                        }
                        float2 _6907 = float2(1.0) / float2(int3(_1772.get_width(), _1772.get_height(), _1772.get_array_size()).xy);
                        bool _16732;
                        float _16741;
                        int _16716 = 0;
                        for (;;)
                        {
                            if (_16716 < _336._m29[_16605]._m3)
                            {
                                int _6990 = _16716 / 4;
                                int _6992 = spvSMod(_16716, 4);
                                float4 _7008 = _336._m29[_16605]._m7[_16716] * float4(_3489._m0 + (_4517 * _336._m29[_16605]._m2[_6990][_6992]), 1.0);
                                float _7011 = _7008.x * 0.5;
                                float _7012 = _7011 + 0.5;
                                float _7015 = _7008.y * 0.5;
                                float _7016 = 0.5 - _7015;
                                float _7018 = _7008.z;
                                float3 _7019 = float3(_7012, _7016, _7018);
                                float _7035 = _6907.x * 2.0;
                                float _7036 = fast::min(fast::min(_7012, _7016), fast::min(0.5 - _7011, _7015 + 0.5)) - _7035;
                                if ((isunordered(_7036, 0.0) || _7036 < 0.0))
                                {
                                    _16716++;
                                    continue;
                                }
                                float _7084 = float(_336._m29[_16605]._m4 + _16716);
                                int _16717;
                                float _16718;
                                _16718 = 0.0;
                                _16717 = -1;
                                float _16739;
                                for (; _16717 <= 1; _16718 = _16739, _16717++)
                                {
                                    _16739 = _16718;
                                    for (int _16737 = -1; _16737 <= 1; )
                                    {
                                        float4 _7111 = float4(_7019.xy + (float2(float(_16717), float(_16737)) * _6907), _7084, _7018);
                                        _16739 += _1772.sample_compare(_1772Smplr, _7111.xy, uint(rint(_7111.z)), _7018);
                                        _16737++;
                                        continue;
                                    }
                                }
                                float _7125 = _16718 * 0.111111111938953399658203125;
                                int _7056 = _16716 + 1;
                                bool _7062 = _336._m29[_16605]._m6 > 0.0;
                                float _16719;
                                if ((_7056 == _336._m29[_16605]._m3) && _7062)
                                {
                                    _16719 = mix(1.0, _7125, fast::clamp(_7036 / _336._m29[_16605]._m6, 0.0, 1.0));
                                }
                                else
                                {
                                    _16719 = _7125;
                                }
                                float _6932 = _7036 * 10.0;
                                bool _6934 = _6932 < 1.0;
                                bool _6941;
                                if (_6934)
                                {
                                    _6941 = _7056 < _336._m29[_16605]._m3;
                                }
                                else
                                {
                                    _6941 = _6934;
                                }
                                float _16729;
                                if (_6941)
                                {
                                    float4 _7150 = _336._m29[_16605]._m7[_7056] * float4(_3489._m0 + (_4517 * _336._m29[_16605]._m2[_7056 / 4][spvSMod(_7056, 4)]), 1.0);
                                    float _7153 = _7150.x * 0.5;
                                    float _7154 = _7153 + 0.5;
                                    float _7157 = _7150.y * 0.5;
                                    float _7158 = 0.5 - _7157;
                                    float _7160 = _7150.z;
                                    float3 _7161 = float3(_7154, _7158, _7160);
                                    float _7178 = fast::min(fast::min(_7154, _7158), fast::min(0.5 - _7153, _7157 + 0.5)) - _7035;
                                    float _16730;
                                    if (_7178 >= 0.0)
                                    {
                                        float _7226 = float(_336._m29[_16605]._m4 + _7056);
                                        int _16724;
                                        float _16725;
                                        _16725 = 0.0;
                                        _16724 = -1;
                                        float _16736;
                                        for (; _16724 <= 1; _16725 = _16736, _16724++)
                                        {
                                            _16736 = _16725;
                                            for (int _16734 = -1; _16734 <= 1; )
                                            {
                                                float4 _7253 = float4(_7161.xy + (float2(float(_16724), float(_16734)) * _6907), _7226, _7160);
                                                _16736 += _1772.sample_compare(_1772Smplr, _7253.xy, uint(rint(_7253.z)), _7160);
                                                _16734++;
                                                continue;
                                            }
                                        }
                                        float _7267 = _16725 * 0.111111111938953399658203125;
                                        float _16726;
                                        if (((_16716 + 2) == _336._m29[_16605]._m3) && _7062)
                                        {
                                            _16726 = mix(1.0, _7267, fast::clamp(_7178 / _336._m29[_16605]._m6, 0.0, 1.0));
                                        }
                                        else
                                        {
                                            _16726 = _7267;
                                        }
                                        _16730 = mix(_16726, _16719, _6932);
                                    }
                                    else
                                    {
                                        float _16731;
                                        if (_7062)
                                        {
                                            _16731 = mix(1.0, _16719, _6932);
                                        }
                                        else
                                        {
                                            _16731 = _16719;
                                        }
                                        _16730 = _16731;
                                    }
                                    _16729 = _16730;
                                }
                                else
                                {
                                    _16729 = _16719;
                                }
                                _16741 = _16729;
                                _16732 = true;
                                break;
                            }
                            else
                            {
                                _16741 = _16745;
                                _16732 = false;
                                break;
                            }
                        }
                        if (_16732)
                        {
                            _16740 = _16741;
                            break;
                        }
                        _16740 = 1.0;
                        break;
                    } while(false);
                    float _6782 = _16759 * _16740;
                    if (_6782 <= 0.0)
                    {
                        _17515 = _16740;
                        _17370 = _16607;
                        _17369 = _16606;
                        continue;
                    }
                    float3 _7287 = (_336._m29[_16605]._m1.xyz * _336._m29[_16605]._m1.w) * _336._m13;
                    float3 _7300 = powr(fast::max(mix(float3(dot(_7287, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _7287, float3(_336._m14)), float3(0.0)), float3(2.2000000476837158203125));
                    _17515 = _16740;
                    _17370 = _16607 + ((_7300 * _16713) * _6782);
                    _17369 = _16606 + (((_7300 * _6782) * _15114.xyz) * powr(fast::max(0.0, dot(fast::normalize(_6736 + _3494), _16536)), _16535.w));
                }
                _16633 = _16536;
                _16629 = _15114;
                _16614 = _16606;
                _16609 = _16607;
                _16608 = _4571;
            }
            else
            {
                _16633 = _15708;
                _16629 = _15733;
                _16614 = float3(0.0);
                _16609 = float3(0.0);
                _16608 = float3(0.0);
            }
            float3 _16623;
            float3 _16624;
            float3 _16625;
            if (_4094 > 0.0)
            {
                float3 _4132 = float3(_4094);
                bool _7352;
                if (_3509)
                {
                    _7352 = (_1039._m7 & 120) == 0;
                }
                else
                {
                    _7352 = _3509;
                }
                float3 _7355 = fast::normalize(_3489._m1);
                float3 _16611;
                _16611 = float3(0.0);
                float3 _17371;
                for (int _16610 = 0; _16610 < _336._m27; _16611 = _17371, _16610++)
                {
                    float _7368 = dot(_336._m29[_16610]._m0.xyz, _7355);
                    float _16691;
                    if (_7352)
                    {
                        _16691 = fast::max(0.0, _7368);
                    }
                    else
                    {
                        _16691 = abs(_7368);
                    }
                    if (_16691 <= 0.0)
                    {
                        _17371 = _16611;
                        continue;
                    }
                    float _16693;
                    if (_336._m29[_16610]._m5 > 0.0)
                    {
                        _16693 = mix(1.0, _1657.sample(_1657Smplr, (((_3489._m0.xy + (_336._m41.xy * (_336._m41.z - _3489._m0.z))) - _336._m40.xy) * _336._m40.zw), level(0.0)).x, _336._m29[_16610]._m5 * fast::clamp(1.0 - ((_3489._m0.z - _336._m41.z) * _336._m41.w), 0.0, 1.0));
                    }
                    else
                    {
                        _16693 = 1.0;
                    }
                    float _16706;
                    if (_16693 > 0.0)
                    {
                        float _16696;
                        do
                        {
                            int _7484 = _336._m29[_16610]._m3 - 1;
                            if (_7484 < 0)
                            {
                                _16696 = 1.0;
                                break;
                            }
                            float4 _7565 = _336._m29[_16610]._m7[_7484] * float4(_3489._m0 + (_7355 * _336._m29[_16610]._m2[_7484 / 4][spvSMod(_7484, 4)]), 1.0);
                            float _7568 = _7565.x * 0.5;
                            float _7569 = _7568 + 0.5;
                            float _7572 = _7565.y * 0.5;
                            float _7573 = 0.5 - _7572;
                            float _7575 = _7565.z;
                            float _7593 = fast::min(fast::min(_7569, _7573), fast::min(0.5 - _7568, _7572 + 0.5)) - ((float2(1.0) / float2(int3(_1772.get_width(), _1772.get_height(), _1772.get_array_size()).xy)).x * 2.0);
                            if ((isunordered(_7593, 0.0) || _7593 < 0.0))
                            {
                                _16696 = 1.0;
                                break;
                            }
                            float4 _7520 = float4(_7569, _7573, float(_336._m29[_16610]._m4 + _7484), _7575);
                            float _7522 = _1772.sample_compare(_1772Smplr, _7520.xy, uint(rint(_7520.z)), _7575);
                            float _16695;
                            if (_336._m29[_16610]._m6 > 0.0)
                            {
                                _16695 = mix(1.0, _7522, fast::clamp(_7593 / _336._m29[_16610]._m6, 0.0, 1.0));
                            }
                            else
                            {
                                _16695 = _7522;
                            }
                            _16696 = _16695;
                            break;
                        } while(false);
                        _16706 = _16693 * _16696;
                    }
                    else
                    {
                        _16706 = _16693;
                    }
                    float3 _7615 = (_336._m29[_16610]._m1.xyz * _336._m29[_16610]._m1.w) * _336._m13;
                    _17371 = _16611 + ((powr(fast::max(mix(float3(dot(_7615, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _7615, float3(_336._m14)), float3(0.0)), float3(2.2000000476837158203125)) * _16691) * _16706);
                }
                _16625 = mix(_16608, _3489._m9, _4132);
                _16624 = mix(_16609, _3489._m10 + _16611, _4132);
                _16623 = _16614 * (1.0 - _4094);
            }
            else
            {
                _16625 = _16608;
                _16624 = _16609;
                _16623 = _16614;
            }
            float _4072 = 1.0 - (in.m_3431 * _336._m16);
            float4 _3629 = out.m_3483;
            float3 _7649 = powr(fast::max((powr(fast::max(_3629.xyz, float3(0.0)), float3(2.2000000476837158203125)) * ((_16625 * _4072) + _16624)) + _16623, float3(0.0)), float3(0.4545454680919647216796875));
            out.m_3483.x = _7649.x;
            out.m_3483.y = _7649.y;
            out.m_3483.z = _7649.z;
            if ((_1039._m7 & 65536) != int(0u))
            {
                float3 _16676;
                do
                {
                    float _7680 = 1.0 - _4094;
                    if (_7680 <= 0.0)
                    {
                        _16676 = out.m_3483.xyz;
                        break;
                    }
                    float3 _7691 = float3(_3489._m6, 2.0);
                    float4 _7692 = _1014.sample(_1014Smplr, _7691.xy, uint(rint(_7691.z)));
                    float3x3 _7705 = transpose(float3x3(_336._m2[0].xyz, _336._m2[1].xyz, _336._m2[2].xyz));
                    float3 _7712 = _7705 * reflect(-_3494, _16633);
                    float _7794 = _7712.z;
                    float _7820 = fast::max(dot(_7712, _336._m31.xyz), 0.0);
                    float _7824 = 1.0 - abs(_7794);
                    float _16673;
                    do
                    {
                        if (_336._m7.z <= 0.0)
                        {
                            _16673 = 0.0;
                            break;
                        }
                        float3 _7879 = fast::normalize(_7712);
                        float _7881 = _7879.z;
                        float _16672;
                        if (_7881 > 0.0)
                        {
                            float3 _7945 = -(_7705 * _336._m2[3].xyz);
                            float _7885 = _7945.z;
                            _16672 = fast::clamp((fast::max(_336._m35 - _7885, 0.0) + (_336._m37 * exp((-fast::max(fast::max(_7885, _336._m35) - _336._m35, 0.0)) / _336._m37))) / (_7881 * _336._m7.y), 0.0, 1.0);
                        }
                        else
                        {
                            _16672 = 1.0;
                        }
                        _16673 = ((_336._m6.w * _336._m34) * (1.0 - smoothstep(0.0, _336._m7.z, _7881))) * mix(_16672, 1.0, _336._m36);
                        break;
                    } while(false);
                    float3 _16675;
                    _16675 = float3(0.0);
                    for (int _16674 = 0; _16674 < _336._m27; )
                    {
                        float3 _8009 = (_336._m29[_16674]._m1.xyz * _336._m29[_16674]._m1.w) * _336._m13;
                        _16675 += (powr(fast::max(mix(float3(dot(_8009, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _8009, float3(_336._m14)), float3(0.0)), float3(2.2000000476837158203125)) * fast::max(_336._m29[_16674]._m0.z, 0.0));
                        _16674++;
                        continue;
                    }
                    float3 _7729 = mix(_16675 * float3(0.1500000059604644775390625, 0.1599999964237213134765625, 0.0900000035762786865234375), powr(fast::max(mix((_909.sample(_909Smplr, float3(-_7712.x, _7712.y, _7794), level(fast::clamp(7.0 - log2(_16629.w + 1.0), 0.0, 6.0))).xyz * _336._m30.xyz) + (_336._m33.xyz * ((((((_7820 * _7820) * _7820) * _7820) * _7824) * _7824) + (0.5 * powr(_7820, 64.0)))), _336._m6.xyz, float3(fast::max(_16673, _336._m6.w * _336._m30.w))), float3(0.0)), float3(2.2000000476837158203125)), float3(smoothstep(-0.100000001490116119384765625, 0.100000001490116119384765625, _7794)));
                    float _7742 = 1.0 - fast::clamp(dot(_16633, _3494), 0.0, 1.0);
                    float _7745 = _7742 * _7742;
                    float3 _7750 = fast::clamp(powr(fast::max(_7692.xyz, float3(0.0)), float3(2.2000000476837158203125)) * 2.0, float3(0.0), float3(1.0));
                    _16676 = powr(fast::max(powr(fast::max(out.m_3483.xyz, float3(0.0)), float3(2.2000000476837158203125)) + (((((_7750 + ((float3(1.0) - _7750) * ((_7745 * _7745) * _7742))) * mix(float3(dot(_7729, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _7729, float3(0.1500000059604644775390625))) * powr(_7692.w, 4.0)) * _4072) * _7680), float3(0.0)), float3(0.4545454680919647216796875));
                    break;
                } while(false);
                out.m_3483.x = _16676.x;
                out.m_3483.y = _16676.y;
                out.m_3483.z = _16676.z;
            }
            float4 _3662 = out.m_3483;
            float _8045 = _336._m6.w * _336._m34;
            float3 _8119 = transpose(float3x3(_336._m2[0].xyz, _336._m2[1].xyz, _336._m2[2].xyz)) * _336._m2[3].xyz;
            float3 _8120 = -_8119;
            float _8072 = _8120.z;
            float _8076 = fast::min(_8072, _3489._m0.z);
            float _8080 = fast::max(_8072, _3489._m0.z);
            float _8083 = _8080 - _8076;
            float _16682;
            if (_8083 > 1.0)
            {
                _16682 = ((fast::min(_8080, _336._m35) - fast::min(_8076, _336._m35)) + (_336._m37 * (exp((-fast::max(fast::max(_8076, _336._m35) - _336._m35, 0.0)) / _336._m37) - exp((-fast::max(fast::max(_8080, _336._m35) - _336._m35, 0.0)) / _336._m37)))) / _8083;
            }
            else
            {
                _16682 = exp((-fast::max((0.5 * (_8076 + _8080)) - _336._m35, 0.0)) / _336._m37);
            }
            float3 _3675 = mix(_3662.xyz, _336._m6.xyz, float3(_8045 * smoothstep(_336._m7.x, fast::max(_336._m7.y, _336._m7.x + 1.0), _3499 * mix(_16682, 1.0, _336._m36))));
            out.m_3483.x = _3675.x;
            out.m_3483.y = _3675.y;
            out.m_3483.z = _3675.z;
            float _16687;
            do
            {
                if (_336._m6.w <= 0.0)
                {
                    _16687 = 0.0;
                    break;
                }
                float _16683;
                do
                {
                    if (_336._m28.y <= 0.0)
                    {
                        _16683 = 0.0;
                        break;
                    }
                    _16683 = smoothstep(_336._m28.x, fast::max(_336._m28.y, _336._m28.x + 1.0), distance(_8120, _3489._m0));
                    break;
                } while(false);
                float _16686;
                do
                {
                    if (_336._m7.w <= 0.0)
                    {
                        _16686 = 0.0;
                        break;
                    }
                    float _16685;
                    _16685 = 0.0;
                    for (int _16684 = 0; _16684 < 16; )
                    {
                        float2 _8287 = mix(_8120.xy, _3489._m0.xy, float2((float(_16684) + 0.5) * 0.0625));
                        float2 _8298 = fast::min(_8287 - _336._m8.xy, _336._m8.zw - _8287);
                        _16685 += (1.0 - smoothstep(0.0, _336._m7.w, fast::min(_8298.x, _8298.y)));
                        _16684++;
                        continue;
                    }
                    _16686 = 1.0 - exp(-(((_16685 * 0.375) * distance(_8120.xy, _3489._m0.xy)) / _336._m7.w));
                    break;
                } while(false);
                _16687 = _336._m6.w * fast::max(_16683, _16686);
                break;
            } while(false);
            if (_16687 > 0.0)
            {
                float4 _3691 = out.m_3483;
                float3 _8338 = fast::normalize(_3489._m0 + _8119);
                float4 _8372 = _909.sample(_909Smplr, float3(-_8338.x, _8338.yz));
                float _8395 = fast::max(dot(_8338, _336._m31.xyz), 0.0);
                float _8399 = 1.0 - abs(_8338.z);
                float _16689;
                do
                {
                    if (_336._m7.z <= 0.0)
                    {
                        _16689 = 0.0;
                        break;
                    }
                    float3 _8454 = fast::normalize(_8338);
                    float _8456 = _8454.z;
                    float _16688;
                    if (_8456 > 0.0)
                    {
                        _16688 = fast::clamp((fast::max(_336._m35 - _8072, 0.0) + (_336._m37 * exp((-fast::max(fast::max(_8072, _336._m35) - _336._m35, 0.0)) / _336._m37))) / (_8456 * _336._m7.y), 0.0, 1.0);
                    }
                    else
                    {
                        _16688 = 1.0;
                    }
                    _16689 = (_8045 * (1.0 - smoothstep(0.0, _336._m7.z, _8456))) * mix(_16688, 1.0, _336._m36);
                    break;
                } while(false);
                float3 _3699 = mix(_3691.xyz, mix((_8372.xyz * _336._m30.xyz) + (_336._m33.xyz * ((((((_8395 * _8395) * _8395) * _8395) * _8399) * _8399) + (0.5 * powr(_8395, 64.0)))), _336._m6.xyz, float3(fast::max(_16689, _336._m6.w * _336._m30.w))), float3(_16687));
                out.m_3483.x = _3699.x;
                out.m_3483.y = _3699.y;
                out.m_3483.z = _3699.z;
            }
        }
        else
        {
            float4 _15681;
            if ((_1039._m14 & 33554432) == 33554432)
            {
                float3 _8586 = transpose(float3x3(_336._m2[0].xyz, _336._m2[1].xyz, _336._m2[2].xyz)) * _336._m2[3].xyz;
                float3 _8587 = -_8586;
                float3 _8542 = fast::normalize(_3489._m0 + _8586);
                float3 _8547 = faceforward(fast::normalize(_3489._m1), _8542, _3489._m1);
                float _8552 = fast::clamp(1.0 + dot(_8547, _8542), 0.0, 1.0);
                float3 _8555 = reflect(_8542, _8547);
                float4 _8603 = _909.sample(_909Smplr, float3(-_8555.x, _8555.yz));
                float _8626 = fast::max(dot(_8555, _336._m31.xyz), 0.0);
                float _8630 = 1.0 - abs(_8555.z);
                float _15680;
                do
                {
                    if (_336._m7.z <= 0.0)
                    {
                        _15680 = 0.0;
                        break;
                    }
                    float3 _8685 = fast::normalize(_8555);
                    float _8687 = _8685.z;
                    float _15679;
                    if (_8687 > 0.0)
                    {
                        float _8691 = _8587.z;
                        _15679 = fast::clamp((fast::max(_336._m35 - _8691, 0.0) + (_336._m37 * exp((-fast::max(fast::max(_8691, _336._m35) - _336._m35, 0.0)) / _336._m37))) / (_8687 * _336._m7.y), 0.0, 1.0);
                    }
                    else
                    {
                        _15679 = 1.0;
                    }
                    _15680 = ((_336._m6.w * _336._m34) * (1.0 - smoothstep(0.0, _336._m7.z, _8687))) * mix(_15679, 1.0, _336._m36);
                    break;
                } while(false);
                float3 _8614 = mix((_8603.xyz * _336._m30.xyz) + (_336._m33.xyz * ((((((_8626 * _8626) * _8626) * _8626) * _8630) * _8630) + (0.5 * powr(_8626, 64.0)))), _336._m6.xyz, float3(fast::max(_15680, _336._m6.w * _336._m30.w)));
                _15681 = float4(_8614, mix(0.07999999821186065673828125, 1.0, (((_8552 * _8552) * _8552) * _8552) * _8552)) * _3489._m8;
            }
            else
            {
                float4 _15678;
                do
                {
                    if ((_1039._m14 & 2048) == 2048)
                    {
                        _15678 = mix(_1183.sample(_1183Smplr, _3489._m6), _1187.sample(_1187Smplr, _3489._m6), float4(_1039._m21));
                        break;
                    }
                    _15678 = _1183.sample(_1183Smplr, _3489._m6);
                    break;
                } while(false);
                _15681 = _15678 * _3489._m8;
            }
            float4 _15684;
            if (_336._m26 == 2)
            {
                float3 _15682;
                do
                {
                    int3 _8849 = clamp(int3(floor(((_3489._m0 - _336._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_336._m5._m3.xyz) - int3(1));
                    int _8876 = (((((_8849.z * int(_336._m5._m3.y)) + _8849.y) * int(_336._m5._m3.x)) + _8849.x) * 2) + 1;
                    if (_1391._m0[_8876] < 3)
                    {
                        _15682 = float3(0.0, 0.20000000298023223876953125, 1.0);
                        break;
                    }
                    else
                    {
                        if (_1391._m0[_8876] < 6)
                        {
                            _15682 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                            break;
                        }
                        else
                        {
                            if (_1391._m0[_8876] < 9)
                            {
                                _15682 = float3(1.0, 0.60000002384185791015625, 0.0);
                                break;
                            }
                        }
                    }
                    _15682 = float3(1.0, 0.100000001490116119384765625, 0.0);
                    break;
                } while(false);
                float3 _8798 = _15682 * (0.5 + dot(_15681.xyz, float3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625)));
                float4 _15378 = _15681;
                _15378.x = _8798.x;
                _15378.y = _8798.y;
                _15378.z = _8798.z;
                _15684 = _15378;
            }
            else
            {
                _15684 = _15681;
            }
            out.m_3483 = _15684;
            if ((_1039._m14 & 65536) == 65536)
            {
                float _8913 = fast::clamp((_3499 - _336._m17) * 0.0078125, 0.0, 1.0);
                float3 _15886;
                float3 _15887;
                float3 _15892;
                if (_8913 < 1.0)
                {
                    float4 _15813;
                    float3 _15814;
                    if ((_1039._m14 & 131072) == 131072)
                    {
                        _15814 = fast::normalize(_3489._m3);
                        _15813 = float4(_15684.xyz, powr(1.0 + _1039._m11, 4.0));
                    }
                    else
                    {
                        float3 _9045 = float3(_3489._m6, 1.0);
                        float4 _9046 = _1014.sample(_1014Smplr, _9045.xy, uint(rint(_9045.z)));
                        float3 _9056 = float3(_1039._m9, _1039._m9, 1.0);
                        float3 _9081 = float3(_3489._m6, 2.0);
                        float4 _9082 = _1014.sample(_1014Smplr, _9081.xy, uint(rint(_9081.z)));
                        float3 _9087 = _9082.xyz * _1039._m10;
                        float4 _15384;
                        _15384.x = _9087.x;
                        _15384.y = _9087.y;
                        _15384.z = _9087.z;
                        float2 _9114;
                        _9114.x = _1014.calculate_clamped_lod(_1014Smplr, _3489._m6);
                        _9114.y = _1014.calculate_unclamped_lod(_1014Smplr, _3489._m6);
                        float _9136 = powr(1.0 + (_1039._m11 * _9082.w), 4.0);
                        float4 _15812;
                        if ((_1039._m7 & 65536) != int(0u))
                        {
                            float3 _9154 = _15384.xyz * powr((_9136 + 8.0) / (powr(1.0 + _1039._m11, 4.0) + 8.0), 0.4545454680919647216796875);
                            float4 _15391;
                            _15391.x = _9154.x;
                            _15391.y = _9154.y;
                            _15391.z = _9154.z;
                            _15812 = _15391;
                        }
                        else
                        {
                            _15812 = _15384;
                        }
                        float4 _15397 = _15812;
                        _15397.w = _9136 * fast::min(1.0 / (1.0 + (_9136 * ((1.0 / fast::clamp(length(((_1014.sample(_1014Smplr, _9045.xy, uint(rint(_9045.z)), level(0.0)).xyz * 2.0) - float3(1.0)) * _9056), 0.0, 1.0)) - 1.0))), 1.0 / (1.0 + (_9136 * ((1.0 / fast::clamp(length(((_1014.sample(_1014Smplr, _9045.xy, uint(rint(_9045.z)), level(fast::max(1.0, _9114.x))).xyz * 2.0) - float3(1.0)) * _9056), 0.0, 1.0)) - 1.0))));
                        _15814 = fast::normalize(float3x3(_3489._m4, _3489._m5, _3489._m3) * (((_9046.xyz * 2.0) - float3(1.0)) * _9056));
                        _15813 = _15397;
                    }
                    float3 _9213 = powr(fast::max(_15813.xyz, float3(0.0)), float3(2.2000000476837158203125));
                    float4 _15399;
                    _15399.x = _9213.x;
                    _15399.y = _9213.y;
                    _15399.z = _9213.z;
                    float _9221 = fract(sin(dot(_3489._m0, float3(12.98980045318603515625, 78.233001708984375, 45.16400146484375))) * 43758.546875) * 6.28318500518798828125;
                    float _8925 = sin(_9221);
                    float _8927 = cos(_9221);
                    float3 _9336 = fast::normalize(_3489._m1);
                    float _9357 = 0.5 * _9336.z;
                    float4 _9395 = _1480.sample(_1480Smplr, _3489._m7);
                    float4 _9402 = _1480.sample(_1480Smplr, _3489._m7);
                    float _9367 = fast::max(0.25, _9395.y) * (1.0 - (_9402.x * _336._m16));
                    float3 _15817;
                    _15817 = float3(0.0);
                    for (int _15816 = 0; _15816 < _336._m27; )
                    {
                        float3 _9455 = (_336._m29[_15816]._m1.xyz * _336._m29[_15816]._m1.w) * _336._m13;
                        _15817 += (powr(fast::max(mix(float3(dot(_9455, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _9455, float3(_336._m14)), float3(0.0)), float3(2.2000000476837158203125)) * fast::max(_336._m29[_15816]._m0.z, 0.0));
                        _15816++;
                        continue;
                    }
                    float3 _9390 = (powr(fast::max((powr(float3(2.0) + _909.sample(_909Smplr, _9336, level(6.0)).xyz, float3(2.0)) * float3(_336._m12)) * _9367, float3(0.0)), float3(2.2000000476837158203125)) * mix(0.5, 1.0, 0.5 + _9357)) + (((_15817 * float3(0.1500000059604644775390625, 0.1599999964237213134765625, 0.0900000035762786865234375)) * powr(fast::max(float3(_9367), float3(0.0)), float3(2.2000000476837158203125))) * (0.5 - _9357));
                    float3 _15829;
                    float3 _15832;
                    if (_336._m23 == 0)
                    {
                        int3 _9496 = clamp(int3(floor(((_3489._m0 - _336._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_336._m5._m3.xyz) - int3(1));
                        int _9517 = ((((_9496.z * int(_336._m5._m3.y)) + _9496.y) * int(_336._m5._m3.x)) + _9496.x) * 2;
                        int _9523 = _9517 + 1;
                        float3 _15830;
                        float3 _15833;
                        _15833 = float3(0.0);
                        _15830 = float3(0.0);
                        float3 _16452;
                        float3 _16453;
                        for (int _15818 = 0; _15818 < _1391._m0[_9523]; _15833 = _16453, _15830 = _16452, _15818++)
                        {
                            int _9266 = _1391._m0[_9517] + _15818;
                            do
                            {
                                float3 _9560 = _2854._m1[_1408._m0[_9266]]._m0.xyz - _3489._m0;
                                float _9569 = fast::clamp(1.0 - (length(_9560) / _2854._m1[_1408._m0[_9266]]._m0.w), 0.0, 1.0);
                                if (_9569 <= 0.0)
                                {
                                    _16453 = _15833;
                                    _16452 = _15830;
                                    break;
                                }
                                float3 _9583 = fast::normalize(_336._m2 * float4(_9560, 0.0)).xyz;
                                float _9598 = dot(_9583, _15814);
                                float _16300;
                                if ((((_1039._m7 & 112) != int(0u)) || ((_1039._m7 & 8) != int(0u))) || (_1039._m14 != 0))
                                {
                                    _16300 = abs(_9598);
                                }
                                else
                                {
                                    _16300 = fast::max(0.0, _9598);
                                }
                                if ((_9569 * _16300) <= 0.0)
                                {
                                    _16453 = _15833;
                                    _16452 = _15830;
                                    break;
                                }
                                float3 _9670 = (_2854._m1[_1408._m0[_9266]]._m1.xyz * _2854._m1[_1408._m0[_9266]]._m1.w) * _336._m13;
                                float3 _9683 = powr(fast::max(mix(float3(dot(_9670, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _9670, float3(_336._m14)) * _9569, float3(0.0)), float3(2.2000000476837158203125));
                                float _16358;
                                do
                                {
                                    if (_2854._m1[_1408._m0[_9266]]._m2.x < 0.0)
                                    {
                                        _16358 = 1.0;
                                        break;
                                    }
                                    float2 _9746 = float2(int2(_2202.get_width(), _2202.get_height()));
                                    float2 _9753 = _2854._m1[_1408._m0[_9266]]._m2 / _9746;
                                    float3 _9763 = _3489._m0 - _2854._m1[_1408._m0[_9266]]._m0.xyz;
                                    float _9775 = ((_2854._m1[_1408._m0[_9266]]._m0.w * 3.0) * (length(_9763) / _2854._m1[_1408._m0[_9266]]._m0.w)) * 0.004999999888241291046142578125;
                                    float3 _9797 = (_3489._m0 + ((_3489._m1 * _9775) * (1.0 - fast::max(dot(_3489._m1, fast::normalize(-_9763)), 0.0)))) - _2854._m1[_1408._m0[_9266]]._m0.xyz;
                                    float _9803 = length(_9797) / _2854._m1[_1408._m0[_9266]]._m0.w;
                                    float3 _9934 = abs(_9797);
                                    float _9936 = _9934.x;
                                    float _9938 = _9934.y;
                                    bool _9939 = _9936 >= _9938;
                                    bool _9947;
                                    if (_9939)
                                    {
                                        _9947 = _9936 >= _9934.z;
                                    }
                                    else
                                    {
                                        _9947 = _9939;
                                    }
                                    int _16303;
                                    if (_9947)
                                    {
                                        _16303 = (_9797.x > 0.0) ? 0 : 1;
                                    }
                                    else
                                    {
                                        bool _9973 = _9938 >= _9936;
                                        bool _9981;
                                        if (_9973)
                                        {
                                            _9981 = _9938 >= _9934.z;
                                        }
                                        else
                                        {
                                            _9981 = _9973;
                                        }
                                        int _16305;
                                        if (_9981)
                                        {
                                            _16305 = (_9797.y > 0.0) ? 2 : 3;
                                        }
                                        else
                                        {
                                            _16305 = (_9797.z > 0.0) ? 4 : 5;
                                        }
                                        _16303 = _16305;
                                    }
                                    float3 _16308;
                                    float3 _16313;
                                    if (_16303 == 0)
                                    {
                                        _16313 = float3(0.0, -1.0, 0.0);
                                        _16308 = float3(0.0, 0.0, -1.0);
                                    }
                                    else
                                    {
                                        float3 _16309;
                                        float3 _16314;
                                        if (_16303 == 1)
                                        {
                                            _16314 = float3(0.0, -1.0, 0.0);
                                            _16309 = float3(0.0, 0.0, 1.0);
                                        }
                                        else
                                        {
                                            float3 _16310;
                                            float3 _16315;
                                            if (_16303 == 2)
                                            {
                                                _16315 = float3(0.0, 0.0, 1.0);
                                                _16310 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                bool _10045 = _16303 == 3;
                                                float3 _16311;
                                                if (_10045)
                                                {
                                                    _16311 = float3(1.0, 0.0, 0.0);
                                                }
                                                else
                                                {
                                                    _16311 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_16303 == 4));
                                                }
                                                _16315 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_10045));
                                                _16310 = _16311;
                                            }
                                            _16314 = _16315;
                                            _16309 = _16310;
                                        }
                                        _16313 = _16314;
                                        _16308 = _16309;
                                    }
                                    float2 _9815 = float2(0.5) / _9746;
                                    float2 _9818 = _9753 + _9815;
                                    float2 _9824 = (_9753 + float2(0.03125)) - _9815;
                                    float _9831 = _9569 * fast::clamp(1.0 - (_3499 * 0.00048828125), 0.0, 1.0);
                                    int _16318;
                                    if (_9831 > 0.300000011920928955078125)
                                    {
                                        _16318 = 1;
                                    }
                                    else
                                    {
                                        _16318 = (_9831 > 0.100000001490116119384765625) ? 2 : 4;
                                    }
                                    int _9844 = max(1, (_336._m18 / _16318));
                                    float _16320;
                                    _16320 = 0.0;
                                    float _9918;
                                    for (int _16319 = 0; _16319 < _9844; _16320 = _9918, _16319++)
                                    {
                                        float3 _9890 = _9797 + (((_16308 * ((_8927 * _2469[_16319].x) - (_8925 * _2469[_16319].y))) - (_16313 * ((_8925 * _2469[_16319].x) + (_8927 * _2469[_16319].y)))) * _9775);
                                        float3 _10062 = abs(_9890);
                                        float _10064 = _10062.x;
                                        float _10066 = _10062.y;
                                        bool _10067 = _10064 >= _10066;
                                        bool _10075;
                                        if (_10067)
                                        {
                                            _10075 = _10064 >= _10062.z;
                                        }
                                        else
                                        {
                                            _10075 = _10067;
                                        }
                                        float _16321;
                                        float _16326;
                                        float _16331;
                                        int _16336;
                                        if (_10075)
                                        {
                                            bool _10081 = _9890.x > 0.0;
                                            float _16322;
                                            if (_10081)
                                            {
                                                _16322 = -_9890.z;
                                            }
                                            else
                                            {
                                                _16322 = _9890.z;
                                            }
                                            _16336 = _10081 ? 0 : 1;
                                            _16331 = _10064;
                                            _16326 = -_9890.y;
                                            _16321 = _16322;
                                        }
                                        else
                                        {
                                            bool _10101 = _10066 >= _10064;
                                            bool _10109;
                                            if (_10101)
                                            {
                                                _10109 = _10066 >= _10062.z;
                                            }
                                            else
                                            {
                                                _10109 = _10101;
                                            }
                                            float _16323;
                                            float _16328;
                                            float _16333;
                                            int _16338;
                                            if (_10109)
                                            {
                                                bool _10115 = _9890.y > 0.0;
                                                float _16329;
                                                if (_10115)
                                                {
                                                    _16329 = _9890.z;
                                                }
                                                else
                                                {
                                                    _16329 = -_9890.z;
                                                }
                                                _16338 = _10115 ? 2 : 3;
                                                _16333 = _10066;
                                                _16328 = _16329;
                                                _16323 = _9890.x;
                                            }
                                            else
                                            {
                                                bool _10133 = _9890.z > 0.0;
                                                float _16325;
                                                if (_10133)
                                                {
                                                    _16325 = _9890.x;
                                                }
                                                else
                                                {
                                                    _16325 = -_9890.x;
                                                }
                                                _16338 = _10133 ? 4 : 5;
                                                _16333 = _10062.z;
                                                _16328 = -_9890.y;
                                                _16323 = _16325;
                                            }
                                            _16336 = _16338;
                                            _16331 = _16333;
                                            _16326 = _16328;
                                            _16321 = _16323;
                                        }
                                        float2 _10158 = (float2(_16321, _16326) / float2(2.0 * _16331)) + float2(0.5);
                                        _10158.y = 1.0 - _10158.y;
                                        float3 _9914 = float3(fast::clamp(_9753 + (_10158 * float2(0.03125)), _9818, _9824), _9803);
                                        float _16341;
                                        do
                                        {
                                            if (_16336 == 0)
                                            {
                                                _16341 = _2202.sample_compare(_2202Smplr, _9914.xy, _9803);
                                                break;
                                            }
                                            else
                                            {
                                                if (_16336 == 1)
                                                {
                                                    _16341 = _2213.sample_compare(_2213Smplr, _9914.xy, _9803);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_16336 == 2)
                                                    {
                                                        _16341 = _2224.sample_compare(_2224Smplr, _9914.xy, _9803);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_16336 == 3)
                                                        {
                                                            _16341 = _2235.sample_compare(_2235Smplr, _9914.xy, _9803);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            if (_16336 == 4)
                                                            {
                                                                _16341 = _2246.sample_compare(_2246Smplr, _9914.xy, _9803);
                                                                break;
                                                            }
                                                            else
                                                            {
                                                                _16341 = _2253.sample_compare(_2253Smplr, _9914.xy, _9803);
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
                                        _9918 = _16320 + _16341;
                                    }
                                    _16358 = _16320 / float(_9844);
                                    break;
                                } while(false);
                                if (_16358 <= 0.0)
                                {
                                    _16453 = _15833;
                                    _16452 = _15830;
                                    break;
                                }
                                _16453 = _15833 + ((_9683 * _16300) * _16358);
                                _16452 = _15830 + (((_9683 * _16358) * _15399.xyz) * powr(fast::max(0.0, dot(fast::normalize(_9583 + _3494), _15814)), _15813.w));
                                break;
                            } while(false);
                        }
                        _15832 = _15833;
                        _15829 = _15830;
                    }
                    else
                    {
                        _15832 = float3(0.0);
                        _15829 = float3(0.0);
                    }
                    float3 _15828;
                    float3 _15831;
                    _15831 = _15832;
                    _15828 = _15829;
                    spvUnsafeArray<uint4, 4> _9234;
                    float3 _17191;
                    float3 _17192;
                    for (int _15819 = 0; _15819 < _2884._m0; _15831 = _17192, _15828 = _17191, _15819++)
                    {
                        _9234[0] = _2891._m0[0u];
                        _9234[1] = _2891._m0[1u];
                        _9234[2] = _2891._m0[2u];
                        _9234[3] = _2891._m0[3u];
                        if ((_9234[_15819 >> 7][(_15819 >> 5) & 3] & (1u << uint(_15819 & 31))) != 0u)
                        {
                            float3 _16272;
                            float3 _16273;
                            do
                            {
                                float3 _10284 = _2884._m1[_15819]._m0.xyz - _3489._m0;
                                float _10293 = fast::clamp(1.0 - (length(_10284) / _2884._m1[_15819]._m0.w), 0.0, 1.0);
                                if (_10293 <= 0.0)
                                {
                                    _16273 = _15831;
                                    _16272 = _15828;
                                    break;
                                }
                                float3 _10307 = fast::normalize(_336._m2 * float4(_10284, 0.0)).xyz;
                                float _10322 = dot(_10307, _15814);
                                float _16120;
                                if ((((_1039._m7 & 112) != int(0u)) || ((_1039._m7 & 8) != int(0u))) || (_1039._m14 != 0))
                                {
                                    _16120 = abs(_10322);
                                }
                                else
                                {
                                    _16120 = fast::max(0.0, _10322);
                                }
                                if ((_10293 * _16120) <= 0.0)
                                {
                                    _16273 = _15831;
                                    _16272 = _15828;
                                    break;
                                }
                                float3 _10394 = (_2884._m1[_15819]._m1.xyz * _2884._m1[_15819]._m1.w) * _336._m13;
                                float3 _10407 = powr(fast::max(mix(float3(dot(_10394, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _10394, float3(_336._m14)) * _10293, float3(0.0)), float3(2.2000000476837158203125));
                                float _16178;
                                do
                                {
                                    if (_2884._m1[_15819]._m2.x < 0.0)
                                    {
                                        _16178 = 1.0;
                                        break;
                                    }
                                    float2 _10470 = float2(int2(_2202.get_width(), _2202.get_height()));
                                    float2 _10477 = _2884._m1[_15819]._m2 / _10470;
                                    float3 _10487 = _3489._m0 - _2884._m1[_15819]._m0.xyz;
                                    float _10499 = ((_2884._m1[_15819]._m0.w * 3.0) * (length(_10487) / _2884._m1[_15819]._m0.w)) * 0.004999999888241291046142578125;
                                    float3 _10521 = (_3489._m0 + ((_3489._m1 * _10499) * (1.0 - fast::max(dot(_3489._m1, fast::normalize(-_10487)), 0.0)))) - _2884._m1[_15819]._m0.xyz;
                                    float _10527 = length(_10521) / _2884._m1[_15819]._m0.w;
                                    float3 _10658 = abs(_10521);
                                    float _10660 = _10658.x;
                                    float _10662 = _10658.y;
                                    bool _10663 = _10660 >= _10662;
                                    bool _10671;
                                    if (_10663)
                                    {
                                        _10671 = _10660 >= _10658.z;
                                    }
                                    else
                                    {
                                        _10671 = _10663;
                                    }
                                    int _16123;
                                    if (_10671)
                                    {
                                        _16123 = (_10521.x > 0.0) ? 0 : 1;
                                    }
                                    else
                                    {
                                        bool _10697 = _10662 >= _10660;
                                        bool _10705;
                                        if (_10697)
                                        {
                                            _10705 = _10662 >= _10658.z;
                                        }
                                        else
                                        {
                                            _10705 = _10697;
                                        }
                                        int _16125;
                                        if (_10705)
                                        {
                                            _16125 = (_10521.y > 0.0) ? 2 : 3;
                                        }
                                        else
                                        {
                                            _16125 = (_10521.z > 0.0) ? 4 : 5;
                                        }
                                        _16123 = _16125;
                                    }
                                    float3 _16128;
                                    float3 _16133;
                                    if (_16123 == 0)
                                    {
                                        _16133 = float3(0.0, -1.0, 0.0);
                                        _16128 = float3(0.0, 0.0, -1.0);
                                    }
                                    else
                                    {
                                        float3 _16129;
                                        float3 _16134;
                                        if (_16123 == 1)
                                        {
                                            _16134 = float3(0.0, -1.0, 0.0);
                                            _16129 = float3(0.0, 0.0, 1.0);
                                        }
                                        else
                                        {
                                            float3 _16130;
                                            float3 _16135;
                                            if (_16123 == 2)
                                            {
                                                _16135 = float3(0.0, 0.0, 1.0);
                                                _16130 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                bool _10769 = _16123 == 3;
                                                float3 _16131;
                                                if (_10769)
                                                {
                                                    _16131 = float3(1.0, 0.0, 0.0);
                                                }
                                                else
                                                {
                                                    _16131 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_16123 == 4));
                                                }
                                                _16135 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_10769));
                                                _16130 = _16131;
                                            }
                                            _16134 = _16135;
                                            _16129 = _16130;
                                        }
                                        _16133 = _16134;
                                        _16128 = _16129;
                                    }
                                    float2 _10539 = float2(0.5) / _10470;
                                    float2 _10542 = _10477 + _10539;
                                    float2 _10548 = (_10477 + float2(0.03125)) - _10539;
                                    float _10555 = _10293 * fast::clamp(1.0 - (_3499 * 0.00048828125), 0.0, 1.0);
                                    int _16138;
                                    if (_10555 > 0.300000011920928955078125)
                                    {
                                        _16138 = 1;
                                    }
                                    else
                                    {
                                        _16138 = (_10555 > 0.100000001490116119384765625) ? 2 : 4;
                                    }
                                    int _10568 = max(1, (_336._m18 / _16138));
                                    float _16140;
                                    _16140 = 0.0;
                                    float _10642;
                                    for (int _16139 = 0; _16139 < _10568; _16140 = _10642, _16139++)
                                    {
                                        float3 _10614 = _10521 + (((_16128 * ((_8927 * _2469[_16139].x) - (_8925 * _2469[_16139].y))) - (_16133 * ((_8925 * _2469[_16139].x) + (_8927 * _2469[_16139].y)))) * _10499);
                                        float3 _10786 = abs(_10614);
                                        float _10788 = _10786.x;
                                        float _10790 = _10786.y;
                                        bool _10791 = _10788 >= _10790;
                                        bool _10799;
                                        if (_10791)
                                        {
                                            _10799 = _10788 >= _10786.z;
                                        }
                                        else
                                        {
                                            _10799 = _10791;
                                        }
                                        float _16141;
                                        float _16146;
                                        float _16151;
                                        int _16156;
                                        if (_10799)
                                        {
                                            bool _10805 = _10614.x > 0.0;
                                            float _16142;
                                            if (_10805)
                                            {
                                                _16142 = -_10614.z;
                                            }
                                            else
                                            {
                                                _16142 = _10614.z;
                                            }
                                            _16156 = _10805 ? 0 : 1;
                                            _16151 = _10788;
                                            _16146 = -_10614.y;
                                            _16141 = _16142;
                                        }
                                        else
                                        {
                                            bool _10825 = _10790 >= _10788;
                                            bool _10833;
                                            if (_10825)
                                            {
                                                _10833 = _10790 >= _10786.z;
                                            }
                                            else
                                            {
                                                _10833 = _10825;
                                            }
                                            float _16143;
                                            float _16148;
                                            float _16153;
                                            int _16158;
                                            if (_10833)
                                            {
                                                bool _10839 = _10614.y > 0.0;
                                                float _16149;
                                                if (_10839)
                                                {
                                                    _16149 = _10614.z;
                                                }
                                                else
                                                {
                                                    _16149 = -_10614.z;
                                                }
                                                _16158 = _10839 ? 2 : 3;
                                                _16153 = _10790;
                                                _16148 = _16149;
                                                _16143 = _10614.x;
                                            }
                                            else
                                            {
                                                bool _10857 = _10614.z > 0.0;
                                                float _16145;
                                                if (_10857)
                                                {
                                                    _16145 = _10614.x;
                                                }
                                                else
                                                {
                                                    _16145 = -_10614.x;
                                                }
                                                _16158 = _10857 ? 4 : 5;
                                                _16153 = _10786.z;
                                                _16148 = -_10614.y;
                                                _16143 = _16145;
                                            }
                                            _16156 = _16158;
                                            _16151 = _16153;
                                            _16146 = _16148;
                                            _16141 = _16143;
                                        }
                                        float2 _10882 = (float2(_16141, _16146) / float2(2.0 * _16151)) + float2(0.5);
                                        _10882.y = 1.0 - _10882.y;
                                        float3 _10638 = float3(fast::clamp(_10477 + (_10882 * float2(0.03125)), _10542, _10548), _10527);
                                        float _16161;
                                        do
                                        {
                                            if (_16156 == 0)
                                            {
                                                _16161 = _2202.sample_compare(_2202Smplr, _10638.xy, _10527);
                                                break;
                                            }
                                            else
                                            {
                                                if (_16156 == 1)
                                                {
                                                    _16161 = _2213.sample_compare(_2213Smplr, _10638.xy, _10527);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_16156 == 2)
                                                    {
                                                        _16161 = _2224.sample_compare(_2224Smplr, _10638.xy, _10527);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_16156 == 3)
                                                        {
                                                            _16161 = _2235.sample_compare(_2235Smplr, _10638.xy, _10527);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            if (_16156 == 4)
                                                            {
                                                                _16161 = _2246.sample_compare(_2246Smplr, _10638.xy, _10527);
                                                                break;
                                                            }
                                                            else
                                                            {
                                                                _16161 = _2253.sample_compare(_2253Smplr, _10638.xy, _10527);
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
                                        _10642 = _16140 + _16161;
                                    }
                                    _16178 = _16140 / float(_10568);
                                    break;
                                } while(false);
                                if (_16178 <= 0.0)
                                {
                                    _16273 = _15831;
                                    _16272 = _15828;
                                    break;
                                }
                                _16273 = _15831 + ((_10407 * _16120) * _16178);
                                _16272 = _15828 + (((_10407 * _16178) * _15399.xyz) * powr(fast::max(0.0, dot(fast::normalize(_10307 + _3494), _15814)), _15813.w));
                                break;
                            } while(false);
                            _17192 = _16273;
                            _17191 = _16272;
                        }
                        else
                        {
                            _17192 = _15831;
                            _17191 = _15828;
                        }
                    }
                    float3 _15882;
                    do
                    {
                        float4 _11058 = _1465.sample(_1465Smplr, _3489._m7);
                        float3 _11066 = ((_11058.xyz * 2.0) - float3(1.0)) * _336._m15;
                        float _10984 = length(_11066);
                        if (_10984 == 0.0)
                        {
                            _15882 = _15831;
                            break;
                        }
                        float _11010 = _10984 * ((dot(_3489._m3, fast::normalize(float3x3(_336._m2[0].xyz, _336._m2[1].xyz, _336._m2[2].xyz) * _11066)) < (-0.25)) ? 0.25 : 1.0);
                        if (_11010 == 0.0)
                        {
                            _15882 = _15831;
                            break;
                        }
                        float3 _11026 = (_3489._m0 * 0.0500000007450580596923828125) + float3(float(_336._m11) * 0.0005000000237487256526947021484375);
                        float3 _11081 = floor(_11026);
                        float3 _11084 = _11026 - _11081;
                        float3 _11092 = (_11084 * _11084) * (float3(3.0) - (_11084 * 2.0));
                        float3 _11166 = fract(_11081 * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11175 = _11166 + float3(dot(_11166, _11166.yxz + float3(19.1900005340576171875)));
                        float _11177 = _11175.x;
                        float _11179 = _11175.y;
                        float _11182 = _11175.z;
                        float3 _11209 = fract((_11081 + float3(1.0, 0.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11218 = _11209 + float3(dot(_11209, _11209.yxz + float3(19.1900005340576171875)));
                        float _11220 = _11218.x;
                        float _11222 = _11218.y;
                        float _11225 = _11218.z;
                        float _11106 = _11092.x;
                        float3 _11252 = fract((_11081 + float3(0.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11261 = _11252 + float3(dot(_11252, _11252.yxz + float3(19.1900005340576171875)));
                        float _11263 = _11261.x;
                        float _11265 = _11261.y;
                        float _11268 = _11261.z;
                        float3 _11295 = fract((_11081 + float3(1.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11304 = _11295 + float3(dot(_11295, _11295.yxz + float3(19.1900005340576171875)));
                        float _11306 = _11304.x;
                        float _11308 = _11304.y;
                        float _11311 = _11304.z;
                        float _11124 = _11092.z;
                        float3 _11338 = fract((_11081 + float3(0.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11347 = _11338 + float3(dot(_11338, _11338.yxz + float3(19.1900005340576171875)));
                        float _11349 = _11347.x;
                        float _11351 = _11347.y;
                        float _11354 = _11347.z;
                        float3 _11381 = fract((_11081 + float3(1.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11390 = _11381 + float3(dot(_11381, _11381.yxz + float3(19.1900005340576171875)));
                        float _11392 = _11390.x;
                        float _11394 = _11390.y;
                        float _11397 = _11390.z;
                        float3 _11424 = fract((_11081 + float3(0.0, 1.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11433 = _11424 + float3(dot(_11424, _11424.yxz + float3(19.1900005340576171875)));
                        float _11435 = _11433.x;
                        float _11437 = _11433.y;
                        float _11440 = _11433.z;
                        float3 _11467 = fract((_11081 + float3(1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11476 = _11467 + float3(dot(_11467, _11467.yxz + float3(19.1900005340576171875)));
                        float _11478 = _11476.x;
                        float _11480 = _11476.y;
                        float _11483 = _11476.z;
                        float _11161 = mix(mix(mix(dot(_11084, float3(-1.0) + (fract(float3((_11177 + _11179) * _11182, (_11177 + _11182) * _11179, (_11179 + _11182) * _11177)) * 2.0)), dot(_11084 - float3(1.0, 0.0, 0.0), float3(-1.0) + (fract(float3((_11220 + _11222) * _11225, (_11220 + _11225) * _11222, (_11222 + _11225) * _11220)) * 2.0)), _11106), mix(dot(_11084 - float3(0.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_11263 + _11265) * _11268, (_11263 + _11268) * _11265, (_11265 + _11268) * _11263)) * 2.0)), dot(_11084 - float3(1.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_11306 + _11308) * _11311, (_11306 + _11311) * _11308, (_11308 + _11311) * _11306)) * 2.0)), _11106), _11124), mix(mix(dot(_11084 - float3(0.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_11349 + _11351) * _11354, (_11349 + _11354) * _11351, (_11351 + _11354) * _11349)) * 2.0)), dot(_11084 - float3(1.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_11392 + _11394) * _11397, (_11392 + _11397) * _11394, (_11394 + _11397) * _11392)) * 2.0)), _11106), mix(dot(_11084 - float3(0.0, 1.0, 1.0), float3(-1.0) + (fract(float3((_11435 + _11437) * _11440, (_11435 + _11440) * _11437, (_11437 + _11440) * _11435)) * 2.0)), dot(_11084 - float3(1.0), float3(-1.0) + (fract(float3((_11478 + _11480) * _11483, (_11478 + _11483) * _11480, (_11480 + _11483) * _11478)) * 2.0)), _11106), _11124), _11092.y);
                        _15882 = _15831 + fast::max(float3(0.0), ((_9390 + _15831) * _11010) * fast::clamp(powr(1.019999980926513671875 - abs(_11161), 5.0), 0.0, 1.0));
                        break;
                    } while(false);
                    bool _11528 = (_1039._m7 & 112) != int(0u);
                    bool _11532 = (_1039._m7 & 8) != int(0u);
                    bool _11535 = _1039._m14 != 0;
                    float3 _15884;
                    float3 _15885;
                    _15885 = _15882;
                    _15884 = _15828;
                    float3 _17205;
                    float3 _17206;
                    float _17351;
                    float _16032;
                    for (int _15883 = 0; _15883 < _336._m27; _16032 = _17351, _15885 = _17206, _15884 = _17205, _15883++)
                    {
                        float3 _11555 = fast::normalize(_336._m2 * float4(_336._m29[_15883]._m0.xyz, 0.0)).xyz;
                        float _11559 = dot(_11555, _15814);
                        float _16000;
                        if ((_11528 || _11532) || _11535)
                        {
                            _16000 = abs(_11559);
                        }
                        else
                        {
                            _16000 = fast::max(0.0, _11559);
                        }
                        if (_16000 <= 0.0)
                        {
                            _17351 = _16032;
                            _17206 = _15885;
                            _17205 = _15884;
                            continue;
                        }
                        float _16049;
                        if (_336._m29[_15883]._m5 > 0.0)
                        {
                            float _11674 = mix(1.0, _1657.sample(_1657Smplr, (((_3489._m0.xy + (_336._m41.xy * (_336._m41.z - _3489._m0.z))) - _336._m40.xy) * _336._m40.zw), level(0.0)).x, _336._m29[_15883]._m5 * fast::clamp(1.0 - ((_3489._m0.z - _336._m41.z) * _336._m41.w), 0.0, 1.0));
                            if (_11674 <= 0.0)
                            {
                                _17351 = _16032;
                                _17206 = _15885;
                                _17205 = _15884;
                                continue;
                            }
                            _16049 = _11674;
                        }
                        else
                        {
                            _16049 = 1.0;
                        }
                        float _16027;
                        do
                        {
                            if (_336._m29[_15883]._m3 == 0)
                            {
                                _16027 = 1.0;
                                break;
                            }
                            float2 _11726 = float2(1.0) / float2(int3(_1772.get_width(), _1772.get_height(), _1772.get_array_size()).xy);
                            bool _16019;
                            float _16028;
                            int _16003 = 0;
                            for (;;)
                            {
                                if (_16003 < _336._m29[_15883]._m3)
                                {
                                    int _11809 = _16003 / 4;
                                    int _11811 = spvSMod(_16003, 4);
                                    float4 _11827 = _336._m29[_15883]._m7[_16003] * float4(_3489._m0 + (_9336 * _336._m29[_15883]._m2[_11809][_11811]), 1.0);
                                    float _11830 = _11827.x * 0.5;
                                    float _11831 = _11830 + 0.5;
                                    float _11834 = _11827.y * 0.5;
                                    float _11835 = 0.5 - _11834;
                                    float _11837 = _11827.z;
                                    float3 _11838 = float3(_11831, _11835, _11837);
                                    float _11854 = _11726.x * 2.0;
                                    float _11855 = fast::min(fast::min(_11831, _11835), fast::min(0.5 - _11830, _11834 + 0.5)) - _11854;
                                    if ((isunordered(_11855, 0.0) || _11855 < 0.0))
                                    {
                                        _16003++;
                                        continue;
                                    }
                                    float _11903 = float(_336._m29[_15883]._m4 + _16003);
                                    int _16004;
                                    float _16005;
                                    _16005 = 0.0;
                                    _16004 = -1;
                                    float _16026;
                                    for (; _16004 <= 1; _16005 = _16026, _16004++)
                                    {
                                        _16026 = _16005;
                                        for (int _16024 = -1; _16024 <= 1; )
                                        {
                                            float4 _11930 = float4(_11838.xy + (float2(float(_16004), float(_16024)) * _11726), _11903, _11837);
                                            _16026 += _1772.sample_compare(_1772Smplr, _11930.xy, uint(rint(_11930.z)), _11837);
                                            _16024++;
                                            continue;
                                        }
                                    }
                                    float _11944 = _16005 * 0.111111111938953399658203125;
                                    int _11875 = _16003 + 1;
                                    bool _11881 = _336._m29[_15883]._m6 > 0.0;
                                    float _16006;
                                    if ((_11875 == _336._m29[_15883]._m3) && _11881)
                                    {
                                        _16006 = mix(1.0, _11944, fast::clamp(_11855 / _336._m29[_15883]._m6, 0.0, 1.0));
                                    }
                                    else
                                    {
                                        _16006 = _11944;
                                    }
                                    float _11751 = _11855 * 10.0;
                                    bool _11753 = _11751 < 1.0;
                                    bool _11760;
                                    if (_11753)
                                    {
                                        _11760 = _11875 < _336._m29[_15883]._m3;
                                    }
                                    else
                                    {
                                        _11760 = _11753;
                                    }
                                    float _16016;
                                    if (_11760)
                                    {
                                        float4 _11969 = _336._m29[_15883]._m7[_11875] * float4(_3489._m0 + (_9336 * _336._m29[_15883]._m2[_11875 / 4][spvSMod(_11875, 4)]), 1.0);
                                        float _11972 = _11969.x * 0.5;
                                        float _11973 = _11972 + 0.5;
                                        float _11976 = _11969.y * 0.5;
                                        float _11977 = 0.5 - _11976;
                                        float _11979 = _11969.z;
                                        float3 _11980 = float3(_11973, _11977, _11979);
                                        float _11997 = fast::min(fast::min(_11973, _11977), fast::min(0.5 - _11972, _11976 + 0.5)) - _11854;
                                        float _16017;
                                        if (_11997 >= 0.0)
                                        {
                                            float _12045 = float(_336._m29[_15883]._m4 + _11875);
                                            int _16011;
                                            float _16012;
                                            _16012 = 0.0;
                                            _16011 = -1;
                                            float _16023;
                                            for (; _16011 <= 1; _16012 = _16023, _16011++)
                                            {
                                                _16023 = _16012;
                                                for (int _16021 = -1; _16021 <= 1; )
                                                {
                                                    float4 _12072 = float4(_11980.xy + (float2(float(_16011), float(_16021)) * _11726), _12045, _11979);
                                                    _16023 += _1772.sample_compare(_1772Smplr, _12072.xy, uint(rint(_12072.z)), _11979);
                                                    _16021++;
                                                    continue;
                                                }
                                            }
                                            float _12086 = _16012 * 0.111111111938953399658203125;
                                            float _16013;
                                            if (((_16003 + 2) == _336._m29[_15883]._m3) && _11881)
                                            {
                                                _16013 = mix(1.0, _12086, fast::clamp(_11997 / _336._m29[_15883]._m6, 0.0, 1.0));
                                            }
                                            else
                                            {
                                                _16013 = _12086;
                                            }
                                            _16017 = mix(_16013, _16006, _11751);
                                        }
                                        else
                                        {
                                            float _16018;
                                            if (_11881)
                                            {
                                                _16018 = mix(1.0, _16006, _11751);
                                            }
                                            else
                                            {
                                                _16018 = _16006;
                                            }
                                            _16017 = _16018;
                                        }
                                        _16016 = _16017;
                                    }
                                    else
                                    {
                                        _16016 = _16006;
                                    }
                                    _16028 = _16016;
                                    _16019 = true;
                                    break;
                                }
                                else
                                {
                                    _16028 = _16032;
                                    _16019 = false;
                                    break;
                                }
                            }
                            if (_16019)
                            {
                                _16027 = _16028;
                                break;
                            }
                            _16027 = 1.0;
                            break;
                        } while(false);
                        float _11601 = _16049 * _16027;
                        if (_11601 <= 0.0)
                        {
                            _17351 = _16027;
                            _17206 = _15885;
                            _17205 = _15884;
                            continue;
                        }
                        float3 _12106 = (_336._m29[_15883]._m1.xyz * _336._m29[_15883]._m1.w) * _336._m13;
                        float3 _12119 = powr(fast::max(mix(float3(dot(_12106, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _12106, float3(_336._m14)), float3(0.0)), float3(2.2000000476837158203125));
                        _17351 = _16027;
                        _17206 = _15885 + ((_12119 * _16000) * _11601);
                        _17205 = _15884 + (((_12119 * _11601) * _15399.xyz) * powr(fast::max(0.0, dot(fast::normalize(_11555 + _3494), _15814)), _15813.w));
                    }
                    _15892 = _15884;
                    _15887 = _15885;
                    _15886 = _9390;
                }
                else
                {
                    _15892 = float3(0.0);
                    _15887 = float3(0.0);
                    _15886 = float3(0.0);
                }
                float3 _15901;
                float3 _15902;
                float3 _15903;
                if (_8913 > 0.0)
                {
                    float3 _8951 = float3(_8913);
                    bool _12171;
                    if (_3509)
                    {
                        _12171 = (_1039._m7 & 120) == 0;
                    }
                    else
                    {
                        _12171 = _3509;
                    }
                    float3 _12174 = fast::normalize(_3489._m1);
                    float3 _15889;
                    _15889 = float3(0.0);
                    float3 _17207;
                    for (int _15888 = 0; _15888 < _336._m27; _15889 = _17207, _15888++)
                    {
                        float _12187 = dot(_336._m29[_15888]._m0.xyz, _12174);
                        float _15978;
                        if (_12171)
                        {
                            _15978 = fast::max(0.0, _12187);
                        }
                        else
                        {
                            _15978 = abs(_12187);
                        }
                        if (_15978 <= 0.0)
                        {
                            _17207 = _15889;
                            continue;
                        }
                        float _15980;
                        if (_336._m29[_15888]._m5 > 0.0)
                        {
                            _15980 = mix(1.0, _1657.sample(_1657Smplr, (((_3489._m0.xy + (_336._m41.xy * (_336._m41.z - _3489._m0.z))) - _336._m40.xy) * _336._m40.zw), level(0.0)).x, _336._m29[_15888]._m5 * fast::clamp(1.0 - ((_3489._m0.z - _336._m41.z) * _336._m41.w), 0.0, 1.0));
                        }
                        else
                        {
                            _15980 = 1.0;
                        }
                        float _15993;
                        if (_15980 > 0.0)
                        {
                            float _15983;
                            do
                            {
                                int _12303 = _336._m29[_15888]._m3 - 1;
                                if (_12303 < 0)
                                {
                                    _15983 = 1.0;
                                    break;
                                }
                                float4 _12384 = _336._m29[_15888]._m7[_12303] * float4(_3489._m0 + (_12174 * _336._m29[_15888]._m2[_12303 / 4][spvSMod(_12303, 4)]), 1.0);
                                float _12387 = _12384.x * 0.5;
                                float _12388 = _12387 + 0.5;
                                float _12391 = _12384.y * 0.5;
                                float _12392 = 0.5 - _12391;
                                float _12394 = _12384.z;
                                float _12412 = fast::min(fast::min(_12388, _12392), fast::min(0.5 - _12387, _12391 + 0.5)) - ((float2(1.0) / float2(int3(_1772.get_width(), _1772.get_height(), _1772.get_array_size()).xy)).x * 2.0);
                                if ((isunordered(_12412, 0.0) || _12412 < 0.0))
                                {
                                    _15983 = 1.0;
                                    break;
                                }
                                float4 _12339 = float4(_12388, _12392, float(_336._m29[_15888]._m4 + _12303), _12394);
                                float _12341 = _1772.sample_compare(_1772Smplr, _12339.xy, uint(rint(_12339.z)), _12394);
                                float _15982;
                                if (_336._m29[_15888]._m6 > 0.0)
                                {
                                    _15982 = mix(1.0, _12341, fast::clamp(_12412 / _336._m29[_15888]._m6, 0.0, 1.0));
                                }
                                else
                                {
                                    _15982 = _12341;
                                }
                                _15983 = _15982;
                                break;
                            } while(false);
                            _15993 = _15980 * _15983;
                        }
                        else
                        {
                            _15993 = _15980;
                        }
                        float3 _12434 = (_336._m29[_15888]._m1.xyz * _336._m29[_15888]._m1.w) * _336._m13;
                        _17207 = _15889 + ((powr(fast::max(mix(float3(dot(_12434, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _12434, float3(_336._m14)), float3(0.0)), float3(2.2000000476837158203125)) * _15978) * _15993);
                    }
                    _15903 = mix(_15886, _3489._m9, _8951);
                    _15902 = mix(_15887, _3489._m10 + _15889, _8951);
                    _15901 = _15892 * (1.0 - _8913);
                }
                else
                {
                    _15903 = _15886;
                    _15902 = _15887;
                    _15901 = _15892;
                }
                float4 _3784 = out.m_3483;
                float3 _12468 = powr(fast::max((powr(fast::max(_3784.xyz, float3(0.0)), float3(2.2000000476837158203125)) * mix(float3(1.0), (_15903 * (1.0 - (in.m_3431 * _336._m16))) + _15902, float3(_1039._m19))) + (_15901 * _1039._m19), float3(0.0)), float3(0.4545454680919647216796875));
                out.m_3483.x = _12468.x;
                out.m_3483.y = _12468.y;
                out.m_3483.z = _12468.z;
            }
            if ((_1039._m14 & 262144) == 262144)
            {
                float4 _3810 = out.m_3483;
                float3 _3812 = _3810.xyz + (_15684.xyz * _1039._m20);
                out.m_3483.x = _3812.x;
                out.m_3483.y = _3812.y;
                out.m_3483.z = _3812.z;
            }
            float4 _3820 = out.m_3483;
            float4 _15976;
            do
            {
                float _12596 = _336._m6.w * _336._m34;
                float3 _12670 = transpose(float3x3(_336._m2[0].xyz, _336._m2[1].xyz, _336._m2[2].xyz)) * _336._m2[3].xyz;
                float3 _12671 = -_12670;
                float _12623 = _12671.z;
                float _12627 = fast::min(_12623, _3489._m0.z);
                float _12631 = fast::max(_12623, _3489._m0.z);
                float _12634 = _12631 - _12627;
                float _15953;
                if (_12634 > 1.0)
                {
                    _15953 = ((fast::min(_12631, _336._m35) - fast::min(_12627, _336._m35)) + (_336._m37 * (exp((-fast::max(fast::max(_12627, _336._m35) - _336._m35, 0.0)) / _336._m37) - exp((-fast::max(fast::max(_12631, _336._m35) - _336._m35, 0.0)) / _336._m37)))) / _12634;
                }
                else
                {
                    _15953 = exp((-fast::max((0.5 * (_12627 + _12631)) - _336._m35, 0.0)) / _336._m37);
                }
                float _12610 = _12596 * smoothstep(_336._m7.x, fast::max(_336._m7.y, _336._m7.x + 1.0), _3499 * mix(_15953, 1.0, _336._m36));
                float _15958;
                do
                {
                    if (_336._m6.w <= 0.0)
                    {
                        _15958 = 0.0;
                        break;
                    }
                    float _15954;
                    do
                    {
                        if (_336._m28.y <= 0.0)
                        {
                            _15954 = 0.0;
                            break;
                        }
                        _15954 = smoothstep(_336._m28.x, fast::max(_336._m28.y, _336._m28.x + 1.0), distance(_12671, _3489._m0));
                        break;
                    } while(false);
                    float _15957;
                    do
                    {
                        if (_336._m7.w <= 0.0)
                        {
                            _15957 = 0.0;
                            break;
                        }
                        float _15956;
                        _15956 = 0.0;
                        for (int _15955 = 0; _15955 < 16; )
                        {
                            float2 _12838 = mix(_12671.xy, _3489._m0.xy, float2((float(_15955) + 0.5) * 0.0625));
                            float2 _12849 = fast::min(_12838 - _336._m8.xy, _336._m8.zw - _12838);
                            _15956 += (1.0 - smoothstep(0.0, _336._m7.w, fast::min(_12849.x, _12849.y)));
                            _15955++;
                            continue;
                        }
                        _15957 = 1.0 - exp(-(((_15956 * 0.375) * distance(_12671.xy, _3489._m0.xy)) / _336._m7.w));
                        break;
                    } while(false);
                    _15958 = _336._m6.w * fast::max(_15954, _15957);
                    break;
                } while(false);
                float _15965;
                if ((_1039._m14 & 16777216) == 16777216)
                {
                    _15965 = 1.0 - smoothstep(_1039._m24, _1039._m25, _3499);
                }
                else
                {
                    _15965 = 1.0;
                }
                if ((_1039._m14 & 67108864) == 67108864)
                {
                    float3 _12510 = mix(_3820.xyz, _336._m6.xyz, float3(_12610));
                    float4 _15635;
                    _15635.x = _12510.x;
                    _15635.y = _12510.y;
                    _15635.z = _12510.z;
                    float3 _12889 = fast::normalize(_3489._m0 + _12670);
                    float4 _12923 = _909.sample(_909Smplr, float3(-_12889.x, _12889.yz));
                    float _12946 = fast::max(dot(_12889, _336._m31.xyz), 0.0);
                    float _12950 = 1.0 - abs(_12889.z);
                    float _15971;
                    do
                    {
                        if (_336._m7.z <= 0.0)
                        {
                            _15971 = 0.0;
                            break;
                        }
                        float3 _13005 = fast::normalize(_12889);
                        float _13007 = _13005.z;
                        float _15970;
                        if (_13007 > 0.0)
                        {
                            _15970 = fast::clamp((fast::max(_336._m35 - _12623, 0.0) + (_336._m37 * exp((-fast::max(fast::max(_12623, _336._m35) - _336._m35, 0.0)) / _336._m37))) / (_13007 * _336._m7.y), 0.0, 1.0);
                        }
                        else
                        {
                            _15970 = 1.0;
                        }
                        _15971 = (_12596 * (1.0 - smoothstep(0.0, _336._m7.z, _13007))) * mix(_15970, 1.0, _336._m36);
                        break;
                    } while(false);
                    _15976 = float4(mix(_15635.xyz, mix((_12923.xyz * _336._m30.xyz) + (_336._m33.xyz * ((((((_12946 * _12946) * _12946) * _12946) * _12950) * _12950) + (0.5 * powr(_12946, 64.0)))), _336._m6.xyz, float3(fast::max(_15971, _336._m6.w * _336._m30.w))), float3(_15958)), _3820.w * _15965);
                    break;
                }
                float4 _15977;
                if (_1039._m26 < 0.0)
                {
                    float3 _12547 = mix(_3820.xyz, _336._m6.xyz, float3(_12610));
                    float4 _15657 = _3820;
                    _15657.x = _12547.x;
                    _15657.y = _12547.y;
                    _15657.z = _12547.z;
                    float3 _13090 = fast::normalize(_3489._m0 + _12670);
                    float4 _13124 = _909.sample(_909Smplr, float3(-_13090.x, _13090.yz));
                    float _13147 = fast::max(dot(_13090, _336._m31.xyz), 0.0);
                    float _13151 = 1.0 - abs(_13090.z);
                    float _15967;
                    do
                    {
                        if (_336._m7.z <= 0.0)
                        {
                            _15967 = 0.0;
                            break;
                        }
                        float3 _13206 = fast::normalize(_13090);
                        float _13208 = _13206.z;
                        float _15966;
                        if (_13208 > 0.0)
                        {
                            _15966 = fast::clamp((fast::max(_336._m35 - _12623, 0.0) + (_336._m37 * exp((-fast::max(fast::max(_12623, _336._m35) - _336._m35, 0.0)) / _336._m37))) / (_13208 * _336._m7.y), 0.0, 1.0);
                        }
                        else
                        {
                            _15966 = 1.0;
                        }
                        _15967 = (_12596 * (1.0 - smoothstep(0.0, _336._m7.z, _13208))) * mix(_15966, 1.0, _336._m36);
                        break;
                    } while(false);
                    float3 _12560 = mix(_15657.xyz, mix((_13124.xyz * _336._m30.xyz) + (_336._m33.xyz * ((((((_13147 * _13147) * _13147) * _13147) * _13151) * _13151) + (0.5 * powr(_13147, 64.0)))), _336._m6.xyz, float3(fast::max(_15967, _336._m6.w * _336._m30.w))), float3(_15958));
                    float4 _15670 = _15657;
                    _15670.x = _12560.x;
                    _15670.y = _12560.y;
                    _15670.z = _12560.z;
                    _15977 = _15670;
                }
                else
                {
                    _15977 = mix(float4(_1039._m26, _1039._m26, _1039._m26, _1039._m27), _3820, float4(((1.0 - _12610) * (1.0 - _15958)) * _15965));
                }
                _15976 = _15977;
                break;
            } while(false);
            out.m_3483 = _15976;
        }
        if (_336._m26 == 1)
        {
            float3 _16690;
            do
            {
                int3 _13335 = clamp(int3(floor(((_3489._m0 - _336._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_336._m5._m3.xyz) - int3(1));
                int _13362 = (((((_13335.z * int(_336._m5._m3.y)) + _13335.y) * int(_336._m5._m3.x)) + _13335.x) * 2) + 1;
                if (_1391._m0[_13362] < 3)
                {
                    _16690 = float3(0.0, 0.20000000298023223876953125, 1.0);
                    break;
                }
                else
                {
                    if (_1391._m0[_13362] < 6)
                    {
                        _16690 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                        break;
                    }
                    else
                    {
                        if (_1391._m0[_13362] < 9)
                        {
                            _16690 = float3(1.0, 0.60000002384185791015625, 0.0);
                            break;
                        }
                    }
                }
                _16690 = float3(1.0, 0.100000001490116119384765625, 0.0);
                break;
            } while(false);
            out.m_3483.x = _16690.x;
            out.m_3483.y = _16690.y;
            out.m_3483.z = _16690.z;
        }
        break;
    } while(false);
    return out;
}


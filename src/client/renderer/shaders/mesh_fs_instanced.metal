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
    float _m31;
    int _m32;
    float4 _m33[2];
    float4 _m34[3];
};

struct _1382
{
    int _m0[1];
};

struct _1399
{
    int _m0[1];
};

struct _2843
{
    float4 _m0;
    float4 _m1;
    float2 _m2;
};

struct _2845
{
    int _m0;
    _2843 _m1[1];
};

struct _2875
{
    int _m0;
    _2843 _m1[1];
};

struct _2882
{
    uint4 _m0[4];
    float _m1;
};

constant float _15684 = {};
constant float3 _15693 = {};
constant float4 _15718 = {};
constant float4 _17602 = {};

constant spvUnsafeArray<float2, 16> _2462 = spvUnsafeArray<float2, 16>({ float2(0.2770744860172271728515625, 0.69514548778533935546875), float2(-0.59327852725982666015625, -0.1203283965587615966796875), float2(0.449474990367889404296875, 0.246909797191619873046875), float2(-0.1460638940334320068359375, -0.5679666996002197265625), float2(0.64004981517791748046875, -0.407194793224334716796875), float2(-0.3631913959980010986328125, 0.79357779026031494140625), float2(0.124885700643062591552734375, -0.897523820400238037109375), float2(-0.7720317840576171875, 0.443845808506011962890625), float2(0.88518059253692626953125, 0.1653372943401336669921875), float2(-0.52380120754241943359375, -0.726029574871063232421875), float2(0.3642682135105133056640625, 0.596805393695831298828125), float2(-0.833170115947723388671875, -0.33283460140228271484375), float2(0.552725970745086669921875, -0.698580920696258544921875), float2(-0.24071229994297027587890625, 0.3153156936168670654296875), float2(0.72694051265716552734375, -0.14306400716304779052734375), float2(-0.64446747303009033203125, 0.64446747303009033203125) });

struct main0_out
{
    float4 m_3478 [[color(0)]];
    float m_3437 [[color(1)]];
};

struct main0_in
{
    float3 m_3484_m0 [[user(locn0)]];
    float3 m_3484_m1 [[user(locn1)]];
    float3 m_3484_m2 [[user(locn2)]];
    float3 m_3484_m3 [[user(locn3)]];
    float3 m_3484_m4 [[user(locn4)]];
    float3 m_3484_m5 [[user(locn5)]];
    float2 m_3484_m6 [[user(locn6)]];
    float3 m_3484_m7 [[user(locn7)]];
    float4 m_3484_m8 [[user(locn8)]];
    float3 m_3484_m9 [[user(locn9)]];
    float3 m_3484_m10 [[user(locn10)]];
    float m_3484_m11 [[user(locn11)]];
    float m_3442 [[user(locn12), flat]];
    float m_3426 [[user(locn13)]];
};

fragment main0_out main0(main0_in in [[stage_in]], constant _334& _336 [[buffer(0)]], constant _2882& _2884 [[buffer(1)]], constant _1037& _1039 [[buffer(2)]], const device _2845& _2847 [[buffer(3)]], const device _2875& _2877 [[buffer(4)]], const device _1382& _1384 [[buffer(5)]], const device _1399& _1401 [[buffer(6)]], texture2d_array<float> _1014 [[texture(0)]], depth2d<float> _2195 [[texture(1)]], depth2d<float> _2206 [[texture(2)]], depth2d<float> _2217 [[texture(3)]], depth2d<float> _2228 [[texture(4)]], depth2d<float> _2239 [[texture(5)]], depth2d<float> _2246 [[texture(6)]], texture3d<float> _1458 [[texture(7)]], texture3d<float> _1473 [[texture(8)]], texturecube<float> _909 [[texture(9)]], texture2d<float> _1176 [[texture(10)]], texture2d<float> _1180 [[texture(11)]], depth2d_array<float> _1765 [[texture(12)]], texture2d<float> _1650 [[texture(13)]], sampler _1014Smplr [[sampler(0)]], sampler _2195Smplr [[sampler(1)]], sampler _2206Smplr [[sampler(2)]], sampler _2217Smplr [[sampler(3)]], sampler _2228Smplr [[sampler(4)]], sampler _2239Smplr [[sampler(5)]], sampler _2246Smplr [[sampler(6)]], sampler _1458Smplr [[sampler(7)]], sampler _1473Smplr [[sampler(8)]], sampler _909Smplr [[sampler(9)]], sampler _1176Smplr [[sampler(10)]], sampler _1180Smplr [[sampler(11)]], sampler _1765Smplr [[sampler(12)]], sampler _1650Smplr [[sampler(13)]], float4 gl_FragCoord [[position]])
{
    main0_out out = {};
    _259 _3484 = {};
    _3484._m0 = in.m_3484_m0;
    _3484._m1 = in.m_3484_m1;
    _3484._m2 = in.m_3484_m2;
    _3484._m3 = in.m_3484_m3;
    _3484._m4 = in.m_3484_m4;
    _3484._m5 = in.m_3484_m5;
    _3484._m6 = in.m_3484_m6;
    _3484._m7 = in.m_3484_m7;
    _3484._m8 = in.m_3484_m8;
    _3484._m9 = in.m_3484_m9;
    _3484._m10 = in.m_3484_m10;
    _3484._m11 = in.m_3484_m11;
    do
    {
        out.m_3437 = gl_FragCoord.z;
        bool _3444 = in.m_3442 > 0.0;
        bool _3453;
        if (_3444)
        {
            _3453 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy, float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) < in.m_3442;
        }
        else
        {
            _3453 = _3444;
        }
        if (_3453)
        {
            discard_fragment();
        }
        bool _3458 = in.m_3442 < 0.0;
        bool _3468;
        if (_3458)
        {
            _3468 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy, float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) >= (1.0 + in.m_3442);
        }
        else
        {
            _3468 = _3458;
        }
        if (_3468)
        {
            discard_fragment();
        }
        if (_336._m25 != 0)
        {
            out.m_3478 = float4(1.0);
            break;
        }
        float3 _3489 = fast::normalize(-_3484._m2);
        float _3494 = length(_3484._m2);
        bool _3504 = _1039._m14 == 0;
        if (_3504)
        {
            float3 _3944 = float3(_3484._m6, 0.0);
            float4 _3945 = _1014.sample(_1014Smplr, _3944.xy, uint(rint(_3944.z)));
            float4 _16461;
            do
            {
                if (int3(_1014.get_width(), _1014.get_height(), _1014.get_array_size()).z < 4)
                {
                    _16461 = float4(0.0);
                    break;
                }
                float3 _3962 = float3(_3484._m6, 3.0);
                _16461 = _1014.sample(_1014Smplr, _3962.xy, uint(rint(_3962.z)));
                break;
            } while(false);
            float3 _3524 = _3945.xyz * (1.0 - _16461.w);
            _3945.x = _3524.x;
            _3945.y = _3524.y;
            _3945.z = _3524.z;
            float3 _3543 = _3945.xyz + ((_1039._m34[0] * _16461.x).xyz * _16461.w);
            float4 _15053 = _3945;
            _15053.x = _3543.x;
            _15053.y = _3543.y;
            _15053.z = _3543.z;
            float3 _3562 = _15053.xyz + ((_1039._m34[1] * _16461.y).xyz * _16461.w);
            float4 _15061 = _15053;
            _15061.x = _3562.x;
            _15061.y = _3562.y;
            _15061.z = _3562.z;
            float3 _3581 = _15061.xyz + ((_1039._m34[2] * _16461.z).xyz * _16461.w);
            float4 _15069 = _15061;
            _15069.x = _3581.x;
            _15069.y = _3581.y;
            _15069.z = _3581.z;
            float4 _16465;
            if (_336._m26 == 2)
            {
                float3 _16463;
                do
                {
                    int3 _4025 = clamp(int3(floor(((_3484._m0 - _336._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_336._m5._m3.xyz) - int3(1));
                    int _4052 = (((((_4025.z * int(_336._m5._m3.y)) + _4025.y) * int(_336._m5._m3.x)) + _4025.x) * 2) + 1;
                    if (_1384._m0[_4052] < 3)
                    {
                        _16463 = float3(0.0, 0.20000000298023223876953125, 1.0);
                        break;
                    }
                    else
                    {
                        if (_1384._m0[_4052] < 6)
                        {
                            _16463 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                            break;
                        }
                        else
                        {
                            if (_1384._m0[_4052] < 9)
                            {
                                _16463 = float3(1.0, 0.60000002384185791015625, 0.0);
                                break;
                            }
                        }
                    }
                    _16463 = float3(1.0, 0.100000001490116119384765625, 0.0);
                    break;
                } while(false);
                float3 _3974 = _16463 * (0.5 + dot(_15069.xyz, float3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625)));
                float4 _15078 = _15069;
                _15078.x = _3974.x;
                _15078.y = _3974.y;
                _15078.z = _3974.z;
                _16465 = _15078;
            }
            else
            {
                _16465 = _15069;
            }
            out.m_3478 = _16465 * _3484._m8;
            float _4089 = fast::clamp((_3494 - _336._m17) * 0.0078125, 0.0, 1.0);
            float3 _16588;
            float3 _16589;
            float3 _16594;
            float4 _16609;
            float3 _16613;
            if (_4089 < 1.0)
            {
                float4 _16516;
                float3 _16517;
                if ((_1039._m14 & 131072) == 131072)
                {
                    _16517 = fast::normalize(_3484._m3);
                    _16516 = float4(_16465.xyz, powr(1.0 + _1039._m11, 4.0));
                }
                else
                {
                    float3 _4221 = float3(_3484._m6, 1.0);
                    float3 _4232 = float3(_1039._m9, _1039._m9, 1.0);
                    float3 _4257 = float3(_3484._m6, 2.0);
                    float4 _4258 = _1014.sample(_1014Smplr, _4257.xy, uint(rint(_4257.z)));
                    float3 _4263 = _4258.xyz * _1039._m10;
                    float4 _15084;
                    _15084.x = _4263.x;
                    _15084.y = _4263.y;
                    _15084.z = _4263.z;
                    float2 _4290;
                    _4290.x = _1014.calculate_clamped_lod(_1014Smplr, _3484._m6);
                    _4290.y = _1014.calculate_unclamped_lod(_1014Smplr, _3484._m6);
                    float _4312 = powr(1.0 + (_1039._m11 * _4258.w), 4.0);
                    _16517 = fast::normalize(float3x3(_3484._m4, _3484._m5, _3484._m3) * (((_1014.sample(_1014Smplr, _4221.xy, uint(rint(_4221.z))).xyz * 2.0) - float3(1.0)) * _4232));
                    _16516 = float4(_15084.xyz * powr((_4312 + 8.0) / (powr(1.0 + _1039._m11, 4.0) + 8.0), 0.4545454680919647216796875), _4312 * fast::min(1.0 / (1.0 + (_4312 * ((1.0 / fast::clamp(length(((_1014.sample(_1014Smplr, _4221.xy, uint(rint(_4221.z)), level(0.0)).xyz * 2.0) - float3(1.0)) * _4232), 0.0, 1.0)) - 1.0))), 1.0 / (1.0 + (_4312 * ((1.0 / fast::clamp(length(((_1014.sample(_1014Smplr, _4221.xy, uint(rint(_4221.z)), level(fast::max(1.0, _4290.x))).xyz * 2.0) - float3(1.0)) * _4232), 0.0, 1.0)) - 1.0)))));
                }
                float3 _4383 = powr(fast::max(_16516.xyz, float3(0.0)), float3(2.2000000476837158203125));
                float4 _15099 = _16516;
                _15099.x = _4383.x;
                _15099.y = _4383.y;
                _15099.z = _4383.z;
                float _4391 = fract(sin(dot(_3484._m0, float3(12.98980045318603515625, 78.233001708984375, 45.16400146484375))) * 43758.546875) * 6.28318500518798828125;
                float _4101 = sin(_4391);
                float _4103 = cos(_4391);
                float3 _4506 = fast::normalize(_3484._m1);
                float _4527 = 0.5 * _4506.z;
                float4 _4565 = _1473.sample(_1473Smplr, _3484._m7);
                float4 _4572 = _1473.sample(_1473Smplr, _3484._m7);
                float _4537 = fast::max(0.25, _4565.y) * (1.0 - (_4572.x * _336._m16));
                float3 _16519;
                _16519 = float3(0.0);
                for (int _16518 = 0; _16518 < _336._m27; )
                {
                    float3 _4625 = (_336._m29[_16518]._m1.xyz * _336._m29[_16518]._m1.w) * _336._m13;
                    _16519 += (powr(fast::max(mix(float3(dot(_4625, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _4625, float3(_336._m14)), float3(0.0)), float3(2.2000000476837158203125)) * fast::max(_336._m29[_16518]._m0.z, 0.0));
                    _16518++;
                    continue;
                }
                float3 _4560 = (powr(fast::max((powr(float3(2.0) + _909.sample(_909Smplr, _4506, level(6.0)).xyz, float3(2.0)) * float3(_336._m12)) * _4537, float3(0.0)), float3(2.2000000476837158203125)) * mix(0.5, 1.0, 0.5 + _4527)) + (((_16519 * float3(0.1500000059604644775390625, 0.1599999964237213134765625, 0.0900000035762786865234375)) * powr(fast::max(float3(_4537), float3(0.0)), float3(2.2000000476837158203125))) * (0.5 - _4527));
                float3 _16531;
                float3 _16534;
                if (_336._m23 == 0)
                {
                    int3 _4666 = clamp(int3(floor(((_3484._m0 - _336._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_336._m5._m3.xyz) - int3(1));
                    int _4687 = ((((_4666.z * int(_336._m5._m3.y)) + _4666.y) * int(_336._m5._m3.x)) + _4666.x) * 2;
                    int _4693 = _4687 + 1;
                    float3 _16532;
                    float3 _16535;
                    _16535 = float3(0.0);
                    _16532 = float3(0.0);
                    float3 _17141;
                    float3 _17142;
                    for (int _16520 = 0; _16520 < _1384._m0[_4693]; _16535 = _17142, _16532 = _17141, _16520++)
                    {
                        int _4436 = _1384._m0[_4687] + _16520;
                        do
                        {
                            float3 _4730 = _2847._m1[_1401._m0[_4436]]._m0.xyz - _3484._m0;
                            float _4739 = fast::clamp(1.0 - (length(_4730) / _2847._m1[_1401._m0[_4436]]._m0.w), 0.0, 1.0);
                            if (_4739 <= 0.0)
                            {
                                _17142 = _16535;
                                _17141 = _16532;
                                break;
                            }
                            float3 _4753 = fast::normalize(_336._m2 * float4(_4730, 0.0)).xyz;
                            float _4768 = dot(_4753, _16517);
                            float _16989;
                            if ((((_1039._m7 & 112) != int(0u)) || ((_1039._m7 & 8) != int(0u))) || (_1039._m14 != 0))
                            {
                                _16989 = abs(_4768);
                            }
                            else
                            {
                                _16989 = fast::max(0.0, _4768);
                            }
                            if ((_4739 * _16989) <= 0.0)
                            {
                                _17142 = _16535;
                                _17141 = _16532;
                                break;
                            }
                            float3 _4840 = (_2847._m1[_1401._m0[_4436]]._m1.xyz * _2847._m1[_1401._m0[_4436]]._m1.w) * _336._m13;
                            float3 _4853 = powr(fast::max(mix(float3(dot(_4840, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _4840, float3(_336._m14)) * _4739, float3(0.0)), float3(2.2000000476837158203125));
                            float _17047;
                            do
                            {
                                if (_2847._m1[_1401._m0[_4436]]._m2.x < 0.0)
                                {
                                    _17047 = 1.0;
                                    break;
                                }
                                float2 _4916 = float2(int2(_2195.get_width(), _2195.get_height()));
                                float2 _4923 = _2847._m1[_1401._m0[_4436]]._m2 / _4916;
                                float3 _4933 = _3484._m0 - _2847._m1[_1401._m0[_4436]]._m0.xyz;
                                float _4945 = ((_2847._m1[_1401._m0[_4436]]._m0.w * 3.0) * (length(_4933) / _2847._m1[_1401._m0[_4436]]._m0.w)) * 0.004999999888241291046142578125;
                                float3 _4967 = (_3484._m0 + ((_3484._m1 * _4945) * (1.0 - fast::max(dot(_3484._m1, fast::normalize(-_4933)), 0.0)))) - _2847._m1[_1401._m0[_4436]]._m0.xyz;
                                float _4973 = length(_4967) / _2847._m1[_1401._m0[_4436]]._m0.w;
                                float3 _5104 = abs(_4967);
                                float _5106 = _5104.x;
                                float _5108 = _5104.y;
                                bool _5109 = _5106 >= _5108;
                                bool _5117;
                                if (_5109)
                                {
                                    _5117 = _5106 >= _5104.z;
                                }
                                else
                                {
                                    _5117 = _5109;
                                }
                                int _16992;
                                if (_5117)
                                {
                                    _16992 = (_4967.x > 0.0) ? 0 : 1;
                                }
                                else
                                {
                                    bool _5143 = _5108 >= _5106;
                                    bool _5151;
                                    if (_5143)
                                    {
                                        _5151 = _5108 >= _5104.z;
                                    }
                                    else
                                    {
                                        _5151 = _5143;
                                    }
                                    int _16994;
                                    if (_5151)
                                    {
                                        _16994 = (_4967.y > 0.0) ? 2 : 3;
                                    }
                                    else
                                    {
                                        _16994 = (_4967.z > 0.0) ? 4 : 5;
                                    }
                                    _16992 = _16994;
                                }
                                float3 _16997;
                                float3 _17002;
                                if (_16992 == 0)
                                {
                                    _17002 = float3(0.0, -1.0, 0.0);
                                    _16997 = float3(0.0, 0.0, -1.0);
                                }
                                else
                                {
                                    float3 _16998;
                                    float3 _17003;
                                    if (_16992 == 1)
                                    {
                                        _17003 = float3(0.0, -1.0, 0.0);
                                        _16998 = float3(0.0, 0.0, 1.0);
                                    }
                                    else
                                    {
                                        float3 _16999;
                                        float3 _17004;
                                        if (_16992 == 2)
                                        {
                                            _17004 = float3(0.0, 0.0, 1.0);
                                            _16999 = float3(1.0, 0.0, 0.0);
                                        }
                                        else
                                        {
                                            bool _5215 = _16992 == 3;
                                            float3 _17000;
                                            if (_5215)
                                            {
                                                _17000 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                _17000 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_16992 == 4));
                                            }
                                            _17004 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_5215));
                                            _16999 = _17000;
                                        }
                                        _17003 = _17004;
                                        _16998 = _16999;
                                    }
                                    _17002 = _17003;
                                    _16997 = _16998;
                                }
                                float2 _4985 = float2(0.5) / _4916;
                                float2 _4988 = _4923 + _4985;
                                float2 _4994 = (_4923 + float2(0.03125)) - _4985;
                                float _5001 = _4739 * fast::clamp(1.0 - (_3494 * 0.00048828125), 0.0, 1.0);
                                int _17007;
                                if (_5001 > 0.300000011920928955078125)
                                {
                                    _17007 = 1;
                                }
                                else
                                {
                                    _17007 = (_5001 > 0.100000001490116119384765625) ? 2 : 4;
                                }
                                int _5014 = max(1, (_336._m18 / _17007));
                                float _17009;
                                _17009 = 0.0;
                                float _5088;
                                for (int _17008 = 0; _17008 < _5014; _17009 = _5088, _17008++)
                                {
                                    float3 _5060 = _4967 + (((_16997 * ((_4103 * _2462[_17008].x) - (_4101 * _2462[_17008].y))) - (_17002 * ((_4101 * _2462[_17008].x) + (_4103 * _2462[_17008].y)))) * _4945);
                                    float3 _5232 = abs(_5060);
                                    float _5234 = _5232.x;
                                    float _5236 = _5232.y;
                                    bool _5237 = _5234 >= _5236;
                                    bool _5245;
                                    if (_5237)
                                    {
                                        _5245 = _5234 >= _5232.z;
                                    }
                                    else
                                    {
                                        _5245 = _5237;
                                    }
                                    float _17010;
                                    float _17015;
                                    float _17020;
                                    int _17025;
                                    if (_5245)
                                    {
                                        bool _5251 = _5060.x > 0.0;
                                        float _17011;
                                        if (_5251)
                                        {
                                            _17011 = -_5060.z;
                                        }
                                        else
                                        {
                                            _17011 = _5060.z;
                                        }
                                        _17025 = _5251 ? 0 : 1;
                                        _17020 = _5234;
                                        _17015 = -_5060.y;
                                        _17010 = _17011;
                                    }
                                    else
                                    {
                                        bool _5271 = _5236 >= _5234;
                                        bool _5279;
                                        if (_5271)
                                        {
                                            _5279 = _5236 >= _5232.z;
                                        }
                                        else
                                        {
                                            _5279 = _5271;
                                        }
                                        float _17012;
                                        float _17017;
                                        float _17022;
                                        int _17027;
                                        if (_5279)
                                        {
                                            bool _5285 = _5060.y > 0.0;
                                            float _17018;
                                            if (_5285)
                                            {
                                                _17018 = _5060.z;
                                            }
                                            else
                                            {
                                                _17018 = -_5060.z;
                                            }
                                            _17027 = _5285 ? 2 : 3;
                                            _17022 = _5236;
                                            _17017 = _17018;
                                            _17012 = _5060.x;
                                        }
                                        else
                                        {
                                            bool _5303 = _5060.z > 0.0;
                                            float _17014;
                                            if (_5303)
                                            {
                                                _17014 = _5060.x;
                                            }
                                            else
                                            {
                                                _17014 = -_5060.x;
                                            }
                                            _17027 = _5303 ? 4 : 5;
                                            _17022 = _5232.z;
                                            _17017 = -_5060.y;
                                            _17012 = _17014;
                                        }
                                        _17025 = _17027;
                                        _17020 = _17022;
                                        _17015 = _17017;
                                        _17010 = _17012;
                                    }
                                    float2 _5328 = (float2(_17010, _17015) / float2(2.0 * _17020)) + float2(0.5);
                                    _5328.y = 1.0 - _5328.y;
                                    float3 _5084 = float3(fast::clamp(_4923 + (_5328 * float2(0.03125)), _4988, _4994), _4973);
                                    float _17030;
                                    do
                                    {
                                        if (_17025 == 0)
                                        {
                                            _17030 = _2195.sample_compare(_2195Smplr, _5084.xy, _4973);
                                            break;
                                        }
                                        else
                                        {
                                            if (_17025 == 1)
                                            {
                                                _17030 = _2206.sample_compare(_2206Smplr, _5084.xy, _4973);
                                                break;
                                            }
                                            else
                                            {
                                                if (_17025 == 2)
                                                {
                                                    _17030 = _2217.sample_compare(_2217Smplr, _5084.xy, _4973);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_17025 == 3)
                                                    {
                                                        _17030 = _2228.sample_compare(_2228Smplr, _5084.xy, _4973);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_17025 == 4)
                                                        {
                                                            _17030 = _2239.sample_compare(_2239Smplr, _5084.xy, _4973);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            _17030 = _2246.sample_compare(_2246Smplr, _5084.xy, _4973);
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
                                    _5088 = _17009 + _17030;
                                }
                                _17047 = _17009 / float(_5014);
                                break;
                            } while(false);
                            if (_17047 <= 0.0)
                            {
                                _17142 = _16535;
                                _17141 = _16532;
                                break;
                            }
                            _17142 = _16535 + ((_4853 * _16989) * _17047);
                            _17141 = _16532 + (((_4853 * _17047) * _15099.xyz) * powr(fast::max(0.0, dot(fast::normalize(_4753 + _3489), _16517)), _16516.w));
                            break;
                        } while(false);
                    }
                    _16534 = _16535;
                    _16531 = _16532;
                }
                else
                {
                    _16534 = float3(0.0);
                    _16531 = float3(0.0);
                }
                float3 _16530;
                float3 _16533;
                _16533 = _16534;
                _16530 = _16531;
                spvUnsafeArray<uint4, 4> _4404;
                float3 _17334;
                float3 _17335;
                for (int _16521 = 0; _16521 < _2877._m0; _16533 = _17335, _16530 = _17334, _16521++)
                {
                    _4404[0] = _2884._m0[0u];
                    _4404[1] = _2884._m0[1u];
                    _4404[2] = _2884._m0[2u];
                    _4404[3] = _2884._m0[3u];
                    if ((_4404[_16521 >> 7][(_16521 >> 5) & 3] & (1u << uint(_16521 & 31))) != 0u)
                    {
                        float3 _16961;
                        float3 _16962;
                        do
                        {
                            float3 _5454 = _2877._m1[_16521]._m0.xyz - _3484._m0;
                            float _5463 = fast::clamp(1.0 - (length(_5454) / _2877._m1[_16521]._m0.w), 0.0, 1.0);
                            if (_5463 <= 0.0)
                            {
                                _16962 = _16533;
                                _16961 = _16530;
                                break;
                            }
                            float3 _5477 = fast::normalize(_336._m2 * float4(_5454, 0.0)).xyz;
                            float _5492 = dot(_5477, _16517);
                            float _16809;
                            if ((((_1039._m7 & 112) != int(0u)) || ((_1039._m7 & 8) != int(0u))) || (_1039._m14 != 0))
                            {
                                _16809 = abs(_5492);
                            }
                            else
                            {
                                _16809 = fast::max(0.0, _5492);
                            }
                            if ((_5463 * _16809) <= 0.0)
                            {
                                _16962 = _16533;
                                _16961 = _16530;
                                break;
                            }
                            float3 _5564 = (_2877._m1[_16521]._m1.xyz * _2877._m1[_16521]._m1.w) * _336._m13;
                            float3 _5577 = powr(fast::max(mix(float3(dot(_5564, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _5564, float3(_336._m14)) * _5463, float3(0.0)), float3(2.2000000476837158203125));
                            float _16867;
                            do
                            {
                                if (_2877._m1[_16521]._m2.x < 0.0)
                                {
                                    _16867 = 1.0;
                                    break;
                                }
                                float2 _5640 = float2(int2(_2195.get_width(), _2195.get_height()));
                                float2 _5647 = _2877._m1[_16521]._m2 / _5640;
                                float3 _5657 = _3484._m0 - _2877._m1[_16521]._m0.xyz;
                                float _5669 = ((_2877._m1[_16521]._m0.w * 3.0) * (length(_5657) / _2877._m1[_16521]._m0.w)) * 0.004999999888241291046142578125;
                                float3 _5691 = (_3484._m0 + ((_3484._m1 * _5669) * (1.0 - fast::max(dot(_3484._m1, fast::normalize(-_5657)), 0.0)))) - _2877._m1[_16521]._m0.xyz;
                                float _5697 = length(_5691) / _2877._m1[_16521]._m0.w;
                                float3 _5828 = abs(_5691);
                                float _5830 = _5828.x;
                                float _5832 = _5828.y;
                                bool _5833 = _5830 >= _5832;
                                bool _5841;
                                if (_5833)
                                {
                                    _5841 = _5830 >= _5828.z;
                                }
                                else
                                {
                                    _5841 = _5833;
                                }
                                int _16812;
                                if (_5841)
                                {
                                    _16812 = (_5691.x > 0.0) ? 0 : 1;
                                }
                                else
                                {
                                    bool _5867 = _5832 >= _5830;
                                    bool _5875;
                                    if (_5867)
                                    {
                                        _5875 = _5832 >= _5828.z;
                                    }
                                    else
                                    {
                                        _5875 = _5867;
                                    }
                                    int _16814;
                                    if (_5875)
                                    {
                                        _16814 = (_5691.y > 0.0) ? 2 : 3;
                                    }
                                    else
                                    {
                                        _16814 = (_5691.z > 0.0) ? 4 : 5;
                                    }
                                    _16812 = _16814;
                                }
                                float3 _16817;
                                float3 _16822;
                                if (_16812 == 0)
                                {
                                    _16822 = float3(0.0, -1.0, 0.0);
                                    _16817 = float3(0.0, 0.0, -1.0);
                                }
                                else
                                {
                                    float3 _16818;
                                    float3 _16823;
                                    if (_16812 == 1)
                                    {
                                        _16823 = float3(0.0, -1.0, 0.0);
                                        _16818 = float3(0.0, 0.0, 1.0);
                                    }
                                    else
                                    {
                                        float3 _16819;
                                        float3 _16824;
                                        if (_16812 == 2)
                                        {
                                            _16824 = float3(0.0, 0.0, 1.0);
                                            _16819 = float3(1.0, 0.0, 0.0);
                                        }
                                        else
                                        {
                                            bool _5939 = _16812 == 3;
                                            float3 _16820;
                                            if (_5939)
                                            {
                                                _16820 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                _16820 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_16812 == 4));
                                            }
                                            _16824 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_5939));
                                            _16819 = _16820;
                                        }
                                        _16823 = _16824;
                                        _16818 = _16819;
                                    }
                                    _16822 = _16823;
                                    _16817 = _16818;
                                }
                                float2 _5709 = float2(0.5) / _5640;
                                float2 _5712 = _5647 + _5709;
                                float2 _5718 = (_5647 + float2(0.03125)) - _5709;
                                float _5725 = _5463 * fast::clamp(1.0 - (_3494 * 0.00048828125), 0.0, 1.0);
                                int _16827;
                                if (_5725 > 0.300000011920928955078125)
                                {
                                    _16827 = 1;
                                }
                                else
                                {
                                    _16827 = (_5725 > 0.100000001490116119384765625) ? 2 : 4;
                                }
                                int _5738 = max(1, (_336._m18 / _16827));
                                float _16829;
                                _16829 = 0.0;
                                float _5812;
                                for (int _16828 = 0; _16828 < _5738; _16829 = _5812, _16828++)
                                {
                                    float3 _5784 = _5691 + (((_16817 * ((_4103 * _2462[_16828].x) - (_4101 * _2462[_16828].y))) - (_16822 * ((_4101 * _2462[_16828].x) + (_4103 * _2462[_16828].y)))) * _5669);
                                    float3 _5956 = abs(_5784);
                                    float _5958 = _5956.x;
                                    float _5960 = _5956.y;
                                    bool _5961 = _5958 >= _5960;
                                    bool _5969;
                                    if (_5961)
                                    {
                                        _5969 = _5958 >= _5956.z;
                                    }
                                    else
                                    {
                                        _5969 = _5961;
                                    }
                                    float _16830;
                                    float _16835;
                                    float _16840;
                                    int _16845;
                                    if (_5969)
                                    {
                                        bool _5975 = _5784.x > 0.0;
                                        float _16831;
                                        if (_5975)
                                        {
                                            _16831 = -_5784.z;
                                        }
                                        else
                                        {
                                            _16831 = _5784.z;
                                        }
                                        _16845 = _5975 ? 0 : 1;
                                        _16840 = _5958;
                                        _16835 = -_5784.y;
                                        _16830 = _16831;
                                    }
                                    else
                                    {
                                        bool _5995 = _5960 >= _5958;
                                        bool _6003;
                                        if (_5995)
                                        {
                                            _6003 = _5960 >= _5956.z;
                                        }
                                        else
                                        {
                                            _6003 = _5995;
                                        }
                                        float _16832;
                                        float _16837;
                                        float _16842;
                                        int _16847;
                                        if (_6003)
                                        {
                                            bool _6009 = _5784.y > 0.0;
                                            float _16838;
                                            if (_6009)
                                            {
                                                _16838 = _5784.z;
                                            }
                                            else
                                            {
                                                _16838 = -_5784.z;
                                            }
                                            _16847 = _6009 ? 2 : 3;
                                            _16842 = _5960;
                                            _16837 = _16838;
                                            _16832 = _5784.x;
                                        }
                                        else
                                        {
                                            bool _6027 = _5784.z > 0.0;
                                            float _16834;
                                            if (_6027)
                                            {
                                                _16834 = _5784.x;
                                            }
                                            else
                                            {
                                                _16834 = -_5784.x;
                                            }
                                            _16847 = _6027 ? 4 : 5;
                                            _16842 = _5956.z;
                                            _16837 = -_5784.y;
                                            _16832 = _16834;
                                        }
                                        _16845 = _16847;
                                        _16840 = _16842;
                                        _16835 = _16837;
                                        _16830 = _16832;
                                    }
                                    float2 _6052 = (float2(_16830, _16835) / float2(2.0 * _16840)) + float2(0.5);
                                    _6052.y = 1.0 - _6052.y;
                                    float3 _5808 = float3(fast::clamp(_5647 + (_6052 * float2(0.03125)), _5712, _5718), _5697);
                                    float _16850;
                                    do
                                    {
                                        if (_16845 == 0)
                                        {
                                            _16850 = _2195.sample_compare(_2195Smplr, _5808.xy, _5697);
                                            break;
                                        }
                                        else
                                        {
                                            if (_16845 == 1)
                                            {
                                                _16850 = _2206.sample_compare(_2206Smplr, _5808.xy, _5697);
                                                break;
                                            }
                                            else
                                            {
                                                if (_16845 == 2)
                                                {
                                                    _16850 = _2217.sample_compare(_2217Smplr, _5808.xy, _5697);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_16845 == 3)
                                                    {
                                                        _16850 = _2228.sample_compare(_2228Smplr, _5808.xy, _5697);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_16845 == 4)
                                                        {
                                                            _16850 = _2239.sample_compare(_2239Smplr, _5808.xy, _5697);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            _16850 = _2246.sample_compare(_2246Smplr, _5808.xy, _5697);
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
                                    _5812 = _16829 + _16850;
                                }
                                _16867 = _16829 / float(_5738);
                                break;
                            } while(false);
                            if (_16867 <= 0.0)
                            {
                                _16962 = _16533;
                                _16961 = _16530;
                                break;
                            }
                            _16962 = _16533 + ((_5577 * _16809) * _16867);
                            _16961 = _16530 + (((_5577 * _16867) * _15099.xyz) * powr(fast::max(0.0, dot(fast::normalize(_5477 + _3489), _16517)), _16516.w));
                            break;
                        } while(false);
                        _17335 = _16962;
                        _17334 = _16961;
                    }
                    else
                    {
                        _17335 = _16533;
                        _17334 = _16530;
                    }
                }
                float3 _16584;
                do
                {
                    float4 _6228 = _1458.sample(_1458Smplr, _3484._m7);
                    float3 _6236 = ((_6228.xyz * 2.0) - float3(1.0)) * _336._m15;
                    float _6154 = length(_6236);
                    if (_6154 == 0.0)
                    {
                        _16584 = _16533;
                        break;
                    }
                    float _6180 = _6154 * ((dot(_3484._m3, fast::normalize(float3x3(_336._m2[0].xyz, _336._m2[1].xyz, _336._m2[2].xyz) * _6236)) < (-0.25)) ? 0.25 : 1.0);
                    if (_6180 == 0.0)
                    {
                        _16584 = _16533;
                        break;
                    }
                    float3 _6196 = (_3484._m0 * 0.0500000007450580596923828125) + float3(float(_336._m11) * 0.0005000000237487256526947021484375);
                    float3 _6251 = floor(_6196);
                    float3 _6254 = _6196 - _6251;
                    float3 _6262 = (_6254 * _6254) * (float3(3.0) - (_6254 * 2.0));
                    float3 _6336 = fract(_6251 * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6345 = _6336 + float3(dot(_6336, _6336.yxz + float3(19.1900005340576171875)));
                    float _6347 = _6345.x;
                    float _6349 = _6345.y;
                    float _6352 = _6345.z;
                    float3 _6379 = fract((_6251 + float3(1.0, 0.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6388 = _6379 + float3(dot(_6379, _6379.yxz + float3(19.1900005340576171875)));
                    float _6390 = _6388.x;
                    float _6392 = _6388.y;
                    float _6395 = _6388.z;
                    float _6276 = _6262.x;
                    float3 _6422 = fract((_6251 + float3(0.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6431 = _6422 + float3(dot(_6422, _6422.yxz + float3(19.1900005340576171875)));
                    float _6433 = _6431.x;
                    float _6435 = _6431.y;
                    float _6438 = _6431.z;
                    float3 _6465 = fract((_6251 + float3(1.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6474 = _6465 + float3(dot(_6465, _6465.yxz + float3(19.1900005340576171875)));
                    float _6476 = _6474.x;
                    float _6478 = _6474.y;
                    float _6481 = _6474.z;
                    float _6294 = _6262.z;
                    float3 _6508 = fract((_6251 + float3(0.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6517 = _6508 + float3(dot(_6508, _6508.yxz + float3(19.1900005340576171875)));
                    float _6519 = _6517.x;
                    float _6521 = _6517.y;
                    float _6524 = _6517.z;
                    float3 _6551 = fract((_6251 + float3(1.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6560 = _6551 + float3(dot(_6551, _6551.yxz + float3(19.1900005340576171875)));
                    float _6562 = _6560.x;
                    float _6564 = _6560.y;
                    float _6567 = _6560.z;
                    float3 _6594 = fract((_6251 + float3(0.0, 1.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6603 = _6594 + float3(dot(_6594, _6594.yxz + float3(19.1900005340576171875)));
                    float _6605 = _6603.x;
                    float _6607 = _6603.y;
                    float _6610 = _6603.z;
                    float3 _6637 = fract((_6251 + float3(1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6646 = _6637 + float3(dot(_6637, _6637.yxz + float3(19.1900005340576171875)));
                    float _6648 = _6646.x;
                    float _6650 = _6646.y;
                    float _6653 = _6646.z;
                    float _6331 = mix(mix(mix(dot(_6254, float3(-1.0) + (fract(float3((_6347 + _6349) * _6352, (_6347 + _6352) * _6349, (_6349 + _6352) * _6347)) * 2.0)), dot(_6254 - float3(1.0, 0.0, 0.0), float3(-1.0) + (fract(float3((_6390 + _6392) * _6395, (_6390 + _6395) * _6392, (_6392 + _6395) * _6390)) * 2.0)), _6276), mix(dot(_6254 - float3(0.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_6433 + _6435) * _6438, (_6433 + _6438) * _6435, (_6435 + _6438) * _6433)) * 2.0)), dot(_6254 - float3(1.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_6476 + _6478) * _6481, (_6476 + _6481) * _6478, (_6478 + _6481) * _6476)) * 2.0)), _6276), _6294), mix(mix(dot(_6254 - float3(0.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_6519 + _6521) * _6524, (_6519 + _6524) * _6521, (_6521 + _6524) * _6519)) * 2.0)), dot(_6254 - float3(1.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_6562 + _6564) * _6567, (_6562 + _6567) * _6564, (_6564 + _6567) * _6562)) * 2.0)), _6276), mix(dot(_6254 - float3(0.0, 1.0, 1.0), float3(-1.0) + (fract(float3((_6605 + _6607) * _6610, (_6605 + _6610) * _6607, (_6607 + _6610) * _6605)) * 2.0)), dot(_6254 - float3(1.0), float3(-1.0) + (fract(float3((_6648 + _6650) * _6653, (_6648 + _6653) * _6650, (_6650 + _6653) * _6648)) * 2.0)), _6276), _6294), _6262.y);
                    _16584 = _16533 + fast::max(float3(0.0), ((_4560 + _16533) * _6180) * fast::clamp(powr(1.019999980926513671875 - abs(_6331), 5.0), 0.0, 1.0));
                    break;
                } while(false);
                bool _6698 = (_1039._m7 & 112) != int(0u);
                bool _6702 = (_1039._m7 & 8) != int(0u);
                bool _6705 = _1039._m14 != 0;
                float3 _16586;
                float3 _16587;
                _16587 = _16584;
                _16586 = _16530;
                float3 _17348;
                float3 _17349;
                float _17494;
                float _16725;
                for (int _16585 = 0; _16585 < _336._m27; _16725 = _17494, _16587 = _17349, _16586 = _17348, _16585++)
                {
                    float3 _6725 = fast::normalize(_336._m2 * float4(_336._m29[_16585]._m0.xyz, 0.0)).xyz;
                    float _6729 = dot(_6725, _16517);
                    float _16693;
                    if ((_6698 || _6702) || _6705)
                    {
                        _16693 = abs(_6729);
                    }
                    else
                    {
                        _16693 = fast::max(0.0, _6729);
                    }
                    if (_16693 <= 0.0)
                    {
                        _17494 = _16725;
                        _17349 = _16587;
                        _17348 = _16586;
                        continue;
                    }
                    float _16738;
                    if (_336._m29[_16585]._m5 > 0.0)
                    {
                        float _6844 = mix(1.0, _1650.sample(_1650Smplr, (((_3484._m0.xy + (_336._m41.xy * (_336._m41.z - _3484._m0.z))) - _336._m40.xy) * _336._m40.zw), level(0.0)).x, _336._m29[_16585]._m5 * fast::clamp(1.0 - ((_3484._m0.z - _336._m41.z) * _336._m41.w), 0.0, 1.0));
                        if (_6844 <= 0.0)
                        {
                            _17494 = _16725;
                            _17349 = _16587;
                            _17348 = _16586;
                            continue;
                        }
                        _16738 = _6844;
                    }
                    else
                    {
                        _16738 = 1.0;
                    }
                    float _16720;
                    do
                    {
                        if (_336._m29[_16585]._m3 == 0)
                        {
                            _16720 = 1.0;
                            break;
                        }
                        float2 _6896 = float2(1.0) / float2(int3(_1765.get_width(), _1765.get_height(), _1765.get_array_size()).xy);
                        bool _16712;
                        float _16721;
                        int _16696 = 0;
                        for (;;)
                        {
                            if (_16696 < _336._m29[_16585]._m3)
                            {
                                int _6979 = _16696 / 4;
                                int _6981 = spvSMod(_16696, 4);
                                float4 _6997 = _336._m29[_16585]._m7[_16696] * float4(_3484._m0 + (_4506 * _336._m29[_16585]._m2[_6979][_6981]), 1.0);
                                float _7000 = _6997.x * 0.5;
                                float _7001 = _7000 + 0.5;
                                float _7004 = _6997.y * 0.5;
                                float _7005 = 0.5 - _7004;
                                float _7007 = _6997.z;
                                float3 _7008 = float3(_7001, _7005, _7007);
                                float _7024 = _6896.x * 2.0;
                                float _7025 = fast::min(fast::min(_7001, _7005), fast::min(0.5 - _7000, _7004 + 0.5)) - _7024;
                                if ((isunordered(_7025, 0.0) || _7025 < 0.0))
                                {
                                    _16696++;
                                    continue;
                                }
                                float _7073 = float(_336._m29[_16585]._m4 + _16696);
                                int _16697;
                                float _16698;
                                _16698 = 0.0;
                                _16697 = -1;
                                float _16719;
                                for (; _16697 <= 1; _16698 = _16719, _16697++)
                                {
                                    _16719 = _16698;
                                    for (int _16717 = -1; _16717 <= 1; )
                                    {
                                        float4 _7100 = float4(_7008.xy + (float2(float(_16697), float(_16717)) * _6896), _7073, _7007);
                                        _16719 += _1765.sample_compare(_1765Smplr, _7100.xy, uint(rint(_7100.z)), _7007);
                                        _16717++;
                                        continue;
                                    }
                                }
                                float _7114 = _16698 * 0.111111111938953399658203125;
                                int _7045 = _16696 + 1;
                                bool _7051 = _336._m29[_16585]._m6 > 0.0;
                                float _16699;
                                if ((_7045 == _336._m29[_16585]._m3) && _7051)
                                {
                                    _16699 = mix(1.0, _7114, fast::clamp(_7025 / _336._m29[_16585]._m6, 0.0, 1.0));
                                }
                                else
                                {
                                    _16699 = _7114;
                                }
                                float _6921 = _7025 * 10.0;
                                bool _6923 = _6921 < 1.0;
                                bool _6930;
                                if (_6923)
                                {
                                    _6930 = _7045 < _336._m29[_16585]._m3;
                                }
                                else
                                {
                                    _6930 = _6923;
                                }
                                float _16709;
                                if (_6930)
                                {
                                    float4 _7139 = _336._m29[_16585]._m7[_7045] * float4(_3484._m0 + (_4506 * _336._m29[_16585]._m2[_7045 / 4][spvSMod(_7045, 4)]), 1.0);
                                    float _7142 = _7139.x * 0.5;
                                    float _7143 = _7142 + 0.5;
                                    float _7146 = _7139.y * 0.5;
                                    float _7147 = 0.5 - _7146;
                                    float _7149 = _7139.z;
                                    float3 _7150 = float3(_7143, _7147, _7149);
                                    float _7167 = fast::min(fast::min(_7143, _7147), fast::min(0.5 - _7142, _7146 + 0.5)) - _7024;
                                    float _16710;
                                    if (_7167 >= 0.0)
                                    {
                                        float _7215 = float(_336._m29[_16585]._m4 + _7045);
                                        int _16704;
                                        float _16705;
                                        _16705 = 0.0;
                                        _16704 = -1;
                                        float _16716;
                                        for (; _16704 <= 1; _16705 = _16716, _16704++)
                                        {
                                            _16716 = _16705;
                                            for (int _16714 = -1; _16714 <= 1; )
                                            {
                                                float4 _7242 = float4(_7150.xy + (float2(float(_16704), float(_16714)) * _6896), _7215, _7149);
                                                _16716 += _1765.sample_compare(_1765Smplr, _7242.xy, uint(rint(_7242.z)), _7149);
                                                _16714++;
                                                continue;
                                            }
                                        }
                                        float _7256 = _16705 * 0.111111111938953399658203125;
                                        float _16706;
                                        if (((_16696 + 2) == _336._m29[_16585]._m3) && _7051)
                                        {
                                            _16706 = mix(1.0, _7256, fast::clamp(_7167 / _336._m29[_16585]._m6, 0.0, 1.0));
                                        }
                                        else
                                        {
                                            _16706 = _7256;
                                        }
                                        _16710 = mix(_16706, _16699, _6921);
                                    }
                                    else
                                    {
                                        float _16711;
                                        if (_7051)
                                        {
                                            _16711 = mix(1.0, _16699, _6921);
                                        }
                                        else
                                        {
                                            _16711 = _16699;
                                        }
                                        _16710 = _16711;
                                    }
                                    _16709 = _16710;
                                }
                                else
                                {
                                    _16709 = _16699;
                                }
                                _16721 = _16709;
                                _16712 = true;
                                break;
                            }
                            else
                            {
                                _16721 = _16725;
                                _16712 = false;
                                break;
                            }
                        }
                        if (_16712)
                        {
                            _16720 = _16721;
                            break;
                        }
                        _16720 = 1.0;
                        break;
                    } while(false);
                    float _6771 = _16738 * _16720;
                    if (_6771 <= 0.0)
                    {
                        _17494 = _16720;
                        _17349 = _16587;
                        _17348 = _16586;
                        continue;
                    }
                    float3 _7276 = (_336._m29[_16585]._m1.xyz * _336._m29[_16585]._m1.w) * _336._m13;
                    float3 _7289 = powr(fast::max(mix(float3(dot(_7276, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _7276, float3(_336._m14)), float3(0.0)), float3(2.2000000476837158203125));
                    _17494 = _16720;
                    _17349 = _16587 + ((_7289 * _16693) * _6771);
                    _17348 = _16586 + (((_7289 * _6771) * _15099.xyz) * powr(fast::max(0.0, dot(fast::normalize(_6725 + _3489), _16517)), _16516.w));
                }
                _16613 = _16517;
                _16609 = _15099;
                _16594 = _16586;
                _16589 = _16587;
                _16588 = _4560;
            }
            else
            {
                _16613 = _15693;
                _16609 = _15718;
                _16594 = float3(0.0);
                _16589 = float3(0.0);
                _16588 = float3(0.0);
            }
            float3 _16603;
            float3 _16604;
            float3 _16605;
            if (_4089 > 0.0)
            {
                float3 _4127 = float3(_4089);
                bool _7341;
                if (_3504)
                {
                    _7341 = (_1039._m7 & 120) == 0;
                }
                else
                {
                    _7341 = _3504;
                }
                float3 _7344 = fast::normalize(_3484._m1);
                float3 _16591;
                _16591 = float3(0.0);
                float3 _17350;
                for (int _16590 = 0; _16590 < _336._m27; _16591 = _17350, _16590++)
                {
                    float _7357 = dot(_336._m29[_16590]._m0.xyz, _7344);
                    float _16671;
                    if (_7341)
                    {
                        _16671 = fast::max(0.0, _7357);
                    }
                    else
                    {
                        _16671 = abs(_7357);
                    }
                    if (_16671 <= 0.0)
                    {
                        _17350 = _16591;
                        continue;
                    }
                    float _16673;
                    if (_336._m29[_16590]._m5 > 0.0)
                    {
                        _16673 = mix(1.0, _1650.sample(_1650Smplr, (((_3484._m0.xy + (_336._m41.xy * (_336._m41.z - _3484._m0.z))) - _336._m40.xy) * _336._m40.zw), level(0.0)).x, _336._m29[_16590]._m5 * fast::clamp(1.0 - ((_3484._m0.z - _336._m41.z) * _336._m41.w), 0.0, 1.0));
                    }
                    else
                    {
                        _16673 = 1.0;
                    }
                    float _16686;
                    if (_16673 > 0.0)
                    {
                        float _16676;
                        do
                        {
                            int _7473 = _336._m29[_16590]._m3 - 1;
                            if (_7473 < 0)
                            {
                                _16676 = 1.0;
                                break;
                            }
                            float4 _7554 = _336._m29[_16590]._m7[_7473] * float4(_3484._m0 + (_7344 * _336._m29[_16590]._m2[_7473 / 4][spvSMod(_7473, 4)]), 1.0);
                            float _7557 = _7554.x * 0.5;
                            float _7558 = _7557 + 0.5;
                            float _7561 = _7554.y * 0.5;
                            float _7562 = 0.5 - _7561;
                            float _7564 = _7554.z;
                            float _7582 = fast::min(fast::min(_7558, _7562), fast::min(0.5 - _7557, _7561 + 0.5)) - ((float2(1.0) / float2(int3(_1765.get_width(), _1765.get_height(), _1765.get_array_size()).xy)).x * 2.0);
                            if ((isunordered(_7582, 0.0) || _7582 < 0.0))
                            {
                                _16676 = 1.0;
                                break;
                            }
                            float4 _7509 = float4(_7558, _7562, float(_336._m29[_16590]._m4 + _7473), _7564);
                            float _7511 = _1765.sample_compare(_1765Smplr, _7509.xy, uint(rint(_7509.z)), _7564);
                            float _16675;
                            if (_336._m29[_16590]._m6 > 0.0)
                            {
                                _16675 = mix(1.0, _7511, fast::clamp(_7582 / _336._m29[_16590]._m6, 0.0, 1.0));
                            }
                            else
                            {
                                _16675 = _7511;
                            }
                            _16676 = _16675;
                            break;
                        } while(false);
                        _16686 = _16673 * _16676;
                    }
                    else
                    {
                        _16686 = _16673;
                    }
                    float3 _7604 = (_336._m29[_16590]._m1.xyz * _336._m29[_16590]._m1.w) * _336._m13;
                    _17350 = _16591 + ((powr(fast::max(mix(float3(dot(_7604, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _7604, float3(_336._m14)), float3(0.0)), float3(2.2000000476837158203125)) * _16671) * _16686);
                }
                _16605 = mix(_16588, _3484._m9, _4127);
                _16604 = mix(_16589, _3484._m10 + _16591, _4127);
                _16603 = _16594 * (1.0 - _4089);
            }
            else
            {
                _16605 = _16588;
                _16604 = _16589;
                _16603 = _16594;
            }
            float _4067 = 1.0 - (in.m_3426 * _336._m16);
            float4 _3624 = out.m_3478;
            float3 _7638 = powr(fast::max((powr(fast::max(_3624.xyz, float3(0.0)), float3(2.2000000476837158203125)) * ((_16605 * _4067) + _16604)) + _16603, float3(0.0)), float3(0.4545454680919647216796875));
            out.m_3478.x = _7638.x;
            out.m_3478.y = _7638.y;
            out.m_3478.z = _7638.z;
            if (_1039._m31 > 0.0)
            {
                float3 _16656;
                do
                {
                    float _7669 = 1.0 - _4089;
                    if (_7669 <= 0.0)
                    {
                        _16656 = out.m_3478.xyz;
                        break;
                    }
                    float3 _7680 = float3(_3484._m6, 2.0);
                    float4 _7681 = _1014.sample(_1014Smplr, _7680.xy, uint(rint(_7680.z)));
                    float3x3 _7694 = transpose(float3x3(_336._m2[0].xyz, _336._m2[1].xyz, _336._m2[2].xyz));
                    float3 _7701 = _7694 * reflect(-_3489, _16613);
                    float _7785 = _7701.z;
                    float _7811 = fast::max(dot(_7701, _336._m31.xyz), 0.0);
                    float _7815 = 1.0 - abs(_7785);
                    float _16653;
                    do
                    {
                        if (_336._m7.z <= 0.0)
                        {
                            _16653 = 0.0;
                            break;
                        }
                        float3 _7870 = fast::normalize(_7701);
                        float _7872 = _7870.z;
                        float _16652;
                        if (_7872 > 0.0)
                        {
                            float3 _7936 = -(_7694 * _336._m2[3].xyz);
                            float _7876 = _7936.z;
                            _16652 = fast::clamp((fast::max(_336._m35 - _7876, 0.0) + (_336._m37 * exp((-fast::max(fast::max(_7876, _336._m35) - _336._m35, 0.0)) / _336._m37))) / (_7872 * _336._m7.y), 0.0, 1.0);
                        }
                        else
                        {
                            _16652 = 1.0;
                        }
                        _16653 = ((_336._m6.w * _336._m34) * (1.0 - smoothstep(0.0, _336._m7.z, _7872))) * mix(_16652, 1.0, _336._m36);
                        break;
                    } while(false);
                    float3 _16655;
                    _16655 = float3(0.0);
                    for (int _16654 = 0; _16654 < _336._m27; )
                    {
                        float3 _8000 = (_336._m29[_16654]._m1.xyz * _336._m29[_16654]._m1.w) * _336._m13;
                        _16655 += (powr(fast::max(mix(float3(dot(_8000, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _8000, float3(_336._m14)), float3(0.0)), float3(2.2000000476837158203125)) * fast::max(_336._m29[_16654]._m0.z, 0.0));
                        _16654++;
                        continue;
                    }
                    float3 _7718 = mix(_16655 * float3(0.1500000059604644775390625, 0.1599999964237213134765625, 0.0900000035762786865234375), powr(fast::max(mix((_909.sample(_909Smplr, float3(-_7701.x, _7701.y, _7785), level(fast::clamp(7.0 - log2(_16609.w + 1.0), 0.0, 6.0))).xyz * _336._m30.xyz) + (_336._m33.xyz * ((((((_7811 * _7811) * _7811) * _7811) * _7815) * _7815) + (0.5 * powr(_7811, 64.0)))), _336._m6.xyz, float3(fast::max(_16653, _336._m6.w * _336._m30.w))), float3(0.0)), float3(2.2000000476837158203125)), float3(smoothstep(-0.100000001490116119384765625, 0.100000001490116119384765625, _7785)));
                    float _7731 = 1.0 - fast::clamp(dot(_16613, _3489), 0.0, 1.0);
                    float _7734 = _7731 * _7731;
                    float3 _7741 = fast::clamp(powr(fast::max(_7681.xyz, float3(0.0)), float3(2.2000000476837158203125)) * _1039._m31, float3(0.0), float3(1.0));
                    _16656 = powr(fast::max(powr(fast::max(out.m_3478.xyz, float3(0.0)), float3(2.2000000476837158203125)) + (((((_7741 + ((float3(1.0) - _7741) * ((_7734 * _7734) * _7731))) * mix(float3(dot(_7718, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _7718, float3(0.1500000059604644775390625))) * powr(_7681.w, 4.0)) * _4067) * _7669), float3(0.0)), float3(0.4545454680919647216796875));
                    break;
                } while(false);
                out.m_3478.x = _16656.x;
                out.m_3478.y = _16656.y;
                out.m_3478.z = _16656.z;
            }
            float4 _3656 = out.m_3478;
            float _8036 = _336._m6.w * _336._m34;
            float3 _8110 = transpose(float3x3(_336._m2[0].xyz, _336._m2[1].xyz, _336._m2[2].xyz)) * _336._m2[3].xyz;
            float3 _8111 = -_8110;
            float _8063 = _8111.z;
            float _8067 = fast::min(_8063, _3484._m0.z);
            float _8071 = fast::max(_8063, _3484._m0.z);
            float _8074 = _8071 - _8067;
            float _16662;
            if (_8074 > 1.0)
            {
                _16662 = ((fast::min(_8071, _336._m35) - fast::min(_8067, _336._m35)) + (_336._m37 * (exp((-fast::max(fast::max(_8067, _336._m35) - _336._m35, 0.0)) / _336._m37) - exp((-fast::max(fast::max(_8071, _336._m35) - _336._m35, 0.0)) / _336._m37)))) / _8074;
            }
            else
            {
                _16662 = exp((-fast::max((0.5 * (_8067 + _8071)) - _336._m35, 0.0)) / _336._m37);
            }
            float3 _3669 = mix(_3656.xyz, _336._m6.xyz, float3(_8036 * smoothstep(_336._m7.x, fast::max(_336._m7.y, _336._m7.x + 1.0), _3494 * mix(_16662, 1.0, _336._m36))));
            out.m_3478.x = _3669.x;
            out.m_3478.y = _3669.y;
            out.m_3478.z = _3669.z;
            float _16667;
            do
            {
                if (_336._m6.w <= 0.0)
                {
                    _16667 = 0.0;
                    break;
                }
                float _16663;
                do
                {
                    if (_336._m28.y <= 0.0)
                    {
                        _16663 = 0.0;
                        break;
                    }
                    _16663 = smoothstep(_336._m28.x, fast::max(_336._m28.y, _336._m28.x + 1.0), distance(_8111, _3484._m0));
                    break;
                } while(false);
                float _16666;
                do
                {
                    if (_336._m7.w <= 0.0)
                    {
                        _16666 = 0.0;
                        break;
                    }
                    float _16665;
                    _16665 = 0.0;
                    for (int _16664 = 0; _16664 < 16; )
                    {
                        float2 _8278 = mix(_8111.xy, _3484._m0.xy, float2((float(_16664) + 0.5) * 0.0625));
                        float2 _8289 = fast::min(_8278 - _336._m8.xy, _336._m8.zw - _8278);
                        _16665 += (1.0 - smoothstep(0.0, _336._m7.w, fast::min(_8289.x, _8289.y)));
                        _16664++;
                        continue;
                    }
                    _16666 = 1.0 - exp(-(((_16665 * 0.375) * distance(_8111.xy, _3484._m0.xy)) / _336._m7.w));
                    break;
                } while(false);
                _16667 = _336._m6.w * fast::max(_16663, _16666);
                break;
            } while(false);
            if (_16667 > 0.0)
            {
                float4 _3685 = out.m_3478;
                float3 _8329 = fast::normalize(_3484._m0 + _8110);
                float4 _8363 = _909.sample(_909Smplr, float3(-_8329.x, _8329.yz));
                float _8386 = fast::max(dot(_8329, _336._m31.xyz), 0.0);
                float _8390 = 1.0 - abs(_8329.z);
                float _16669;
                do
                {
                    if (_336._m7.z <= 0.0)
                    {
                        _16669 = 0.0;
                        break;
                    }
                    float3 _8445 = fast::normalize(_8329);
                    float _8447 = _8445.z;
                    float _16668;
                    if (_8447 > 0.0)
                    {
                        _16668 = fast::clamp((fast::max(_336._m35 - _8063, 0.0) + (_336._m37 * exp((-fast::max(fast::max(_8063, _336._m35) - _336._m35, 0.0)) / _336._m37))) / (_8447 * _336._m7.y), 0.0, 1.0);
                    }
                    else
                    {
                        _16668 = 1.0;
                    }
                    _16669 = (_8036 * (1.0 - smoothstep(0.0, _336._m7.z, _8447))) * mix(_16668, 1.0, _336._m36);
                    break;
                } while(false);
                float3 _3693 = mix(_3685.xyz, mix((_8363.xyz * _336._m30.xyz) + (_336._m33.xyz * ((((((_8386 * _8386) * _8386) * _8386) * _8390) * _8390) + (0.5 * powr(_8386, 64.0)))), _336._m6.xyz, float3(fast::max(_16669, _336._m6.w * _336._m30.w))), float3(_16667));
                out.m_3478.x = _3693.x;
                out.m_3478.y = _3693.y;
                out.m_3478.z = _3693.z;
            }
        }
        else
        {
            float4 _15666;
            if ((_1039._m14 & 33554432) == 33554432)
            {
                float3 _8577 = transpose(float3x3(_336._m2[0].xyz, _336._m2[1].xyz, _336._m2[2].xyz)) * _336._m2[3].xyz;
                float3 _8578 = -_8577;
                float3 _8533 = fast::normalize(_3484._m0 + _8577);
                float3 _8538 = faceforward(fast::normalize(_3484._m1), _8533, _3484._m1);
                float _8543 = fast::clamp(1.0 + dot(_8538, _8533), 0.0, 1.0);
                float3 _8546 = reflect(_8533, _8538);
                float4 _8594 = _909.sample(_909Smplr, float3(-_8546.x, _8546.yz));
                float _8617 = fast::max(dot(_8546, _336._m31.xyz), 0.0);
                float _8621 = 1.0 - abs(_8546.z);
                float _15665;
                do
                {
                    if (_336._m7.z <= 0.0)
                    {
                        _15665 = 0.0;
                        break;
                    }
                    float3 _8676 = fast::normalize(_8546);
                    float _8678 = _8676.z;
                    float _15664;
                    if (_8678 > 0.0)
                    {
                        float _8682 = _8578.z;
                        _15664 = fast::clamp((fast::max(_336._m35 - _8682, 0.0) + (_336._m37 * exp((-fast::max(fast::max(_8682, _336._m35) - _336._m35, 0.0)) / _336._m37))) / (_8678 * _336._m7.y), 0.0, 1.0);
                    }
                    else
                    {
                        _15664 = 1.0;
                    }
                    _15665 = ((_336._m6.w * _336._m34) * (1.0 - smoothstep(0.0, _336._m7.z, _8678))) * mix(_15664, 1.0, _336._m36);
                    break;
                } while(false);
                float3 _8605 = mix((_8594.xyz * _336._m30.xyz) + (_336._m33.xyz * ((((((_8617 * _8617) * _8617) * _8617) * _8621) * _8621) + (0.5 * powr(_8617, 64.0)))), _336._m6.xyz, float3(fast::max(_15665, _336._m6.w * _336._m30.w)));
                _15666 = float4(_8605, mix(0.07999999821186065673828125, 1.0, (((_8543 * _8543) * _8543) * _8543) * _8543)) * _3484._m8;
            }
            else
            {
                float4 _15663;
                do
                {
                    if ((_1039._m14 & 2048) == 2048)
                    {
                        _15663 = mix(_1176.sample(_1176Smplr, _3484._m6), _1180.sample(_1180Smplr, _3484._m6), float4(_1039._m21));
                        break;
                    }
                    _15663 = _1176.sample(_1176Smplr, _3484._m6);
                    break;
                } while(false);
                _15666 = _15663 * _3484._m8;
            }
            float4 _15669;
            if (_336._m26 == 2)
            {
                float3 _15667;
                do
                {
                    int3 _8840 = clamp(int3(floor(((_3484._m0 - _336._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_336._m5._m3.xyz) - int3(1));
                    int _8867 = (((((_8840.z * int(_336._m5._m3.y)) + _8840.y) * int(_336._m5._m3.x)) + _8840.x) * 2) + 1;
                    if (_1384._m0[_8867] < 3)
                    {
                        _15667 = float3(0.0, 0.20000000298023223876953125, 1.0);
                        break;
                    }
                    else
                    {
                        if (_1384._m0[_8867] < 6)
                        {
                            _15667 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                            break;
                        }
                        else
                        {
                            if (_1384._m0[_8867] < 9)
                            {
                                _15667 = float3(1.0, 0.60000002384185791015625, 0.0);
                                break;
                            }
                        }
                    }
                    _15667 = float3(1.0, 0.100000001490116119384765625, 0.0);
                    break;
                } while(false);
                float3 _8789 = _15667 * (0.5 + dot(_15666.xyz, float3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625)));
                float4 _15363 = _15666;
                _15363.x = _8789.x;
                _15363.y = _8789.y;
                _15363.z = _8789.z;
                _15669 = _15363;
            }
            else
            {
                _15669 = _15666;
            }
            out.m_3478 = _15669;
            if ((_1039._m14 & 65536) == 65536)
            {
                float _8904 = fast::clamp((_3494 - _336._m17) * 0.0078125, 0.0, 1.0);
                float3 _15869;
                float3 _15870;
                float3 _15875;
                if (_8904 < 1.0)
                {
                    float4 _15797;
                    float3 _15798;
                    if ((_1039._m14 & 131072) == 131072)
                    {
                        _15798 = fast::normalize(_3484._m3);
                        _15797 = float4(_15669.xyz, powr(1.0 + _1039._m11, 4.0));
                    }
                    else
                    {
                        float3 _9036 = float3(_3484._m6, 1.0);
                        float3 _9047 = float3(_1039._m9, _1039._m9, 1.0);
                        float3 _9072 = float3(_3484._m6, 2.0);
                        float4 _9073 = _1014.sample(_1014Smplr, _9072.xy, uint(rint(_9072.z)));
                        float3 _9078 = _9073.xyz * _1039._m10;
                        float4 _15369;
                        _15369.x = _9078.x;
                        _15369.y = _9078.y;
                        _15369.z = _9078.z;
                        float2 _9105;
                        _9105.x = _1014.calculate_clamped_lod(_1014Smplr, _3484._m6);
                        _9105.y = _1014.calculate_unclamped_lod(_1014Smplr, _3484._m6);
                        float _9127 = powr(1.0 + (_1039._m11 * _9073.w), 4.0);
                        _15798 = fast::normalize(float3x3(_3484._m4, _3484._m5, _3484._m3) * (((_1014.sample(_1014Smplr, _9036.xy, uint(rint(_9036.z))).xyz * 2.0) - float3(1.0)) * _9047));
                        _15797 = float4(_15369.xyz * powr((_9127 + 8.0) / (powr(1.0 + _1039._m11, 4.0) + 8.0), 0.4545454680919647216796875), _9127 * fast::min(1.0 / (1.0 + (_9127 * ((1.0 / fast::clamp(length(((_1014.sample(_1014Smplr, _9036.xy, uint(rint(_9036.z)), level(0.0)).xyz * 2.0) - float3(1.0)) * _9047), 0.0, 1.0)) - 1.0))), 1.0 / (1.0 + (_9127 * ((1.0 / fast::clamp(length(((_1014.sample(_1014Smplr, _9036.xy, uint(rint(_9036.z)), level(fast::max(1.0, _9105.x))).xyz * 2.0) - float3(1.0)) * _9047), 0.0, 1.0)) - 1.0)))));
                    }
                    float3 _9198 = powr(fast::max(_15797.xyz, float3(0.0)), float3(2.2000000476837158203125));
                    float4 _15384;
                    _15384.x = _9198.x;
                    _15384.y = _9198.y;
                    _15384.z = _9198.z;
                    float _9206 = fract(sin(dot(_3484._m0, float3(12.98980045318603515625, 78.233001708984375, 45.16400146484375))) * 43758.546875) * 6.28318500518798828125;
                    float _8916 = sin(_9206);
                    float _8918 = cos(_9206);
                    float3 _9321 = fast::normalize(_3484._m1);
                    float _9342 = 0.5 * _9321.z;
                    float4 _9380 = _1473.sample(_1473Smplr, _3484._m7);
                    float4 _9387 = _1473.sample(_1473Smplr, _3484._m7);
                    float _9352 = fast::max(0.25, _9380.y) * (1.0 - (_9387.x * _336._m16));
                    float3 _15800;
                    _15800 = float3(0.0);
                    for (int _15799 = 0; _15799 < _336._m27; )
                    {
                        float3 _9440 = (_336._m29[_15799]._m1.xyz * _336._m29[_15799]._m1.w) * _336._m13;
                        _15800 += (powr(fast::max(mix(float3(dot(_9440, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _9440, float3(_336._m14)), float3(0.0)), float3(2.2000000476837158203125)) * fast::max(_336._m29[_15799]._m0.z, 0.0));
                        _15799++;
                        continue;
                    }
                    float3 _9375 = (powr(fast::max((powr(float3(2.0) + _909.sample(_909Smplr, _9321, level(6.0)).xyz, float3(2.0)) * float3(_336._m12)) * _9352, float3(0.0)), float3(2.2000000476837158203125)) * mix(0.5, 1.0, 0.5 + _9342)) + (((_15800 * float3(0.1500000059604644775390625, 0.1599999964237213134765625, 0.0900000035762786865234375)) * powr(fast::max(float3(_9352), float3(0.0)), float3(2.2000000476837158203125))) * (0.5 - _9342));
                    float3 _15812;
                    float3 _15815;
                    if (_336._m23 == 0)
                    {
                        int3 _9481 = clamp(int3(floor(((_3484._m0 - _336._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_336._m5._m3.xyz) - int3(1));
                        int _9502 = ((((_9481.z * int(_336._m5._m3.y)) + _9481.y) * int(_336._m5._m3.x)) + _9481.x) * 2;
                        int _9508 = _9502 + 1;
                        float3 _15813;
                        float3 _15816;
                        _15816 = float3(0.0);
                        _15813 = float3(0.0);
                        float3 _16434;
                        float3 _16435;
                        for (int _15801 = 0; _15801 < _1384._m0[_9508]; _15816 = _16435, _15813 = _16434, _15801++)
                        {
                            int _9251 = _1384._m0[_9502] + _15801;
                            do
                            {
                                float3 _9545 = _2847._m1[_1401._m0[_9251]]._m0.xyz - _3484._m0;
                                float _9554 = fast::clamp(1.0 - (length(_9545) / _2847._m1[_1401._m0[_9251]]._m0.w), 0.0, 1.0);
                                if (_9554 <= 0.0)
                                {
                                    _16435 = _15816;
                                    _16434 = _15813;
                                    break;
                                }
                                float3 _9568 = fast::normalize(_336._m2 * float4(_9545, 0.0)).xyz;
                                float _9583 = dot(_9568, _15798);
                                float _16282;
                                if ((((_1039._m7 & 112) != int(0u)) || ((_1039._m7 & 8) != int(0u))) || (_1039._m14 != 0))
                                {
                                    _16282 = abs(_9583);
                                }
                                else
                                {
                                    _16282 = fast::max(0.0, _9583);
                                }
                                if ((_9554 * _16282) <= 0.0)
                                {
                                    _16435 = _15816;
                                    _16434 = _15813;
                                    break;
                                }
                                float3 _9655 = (_2847._m1[_1401._m0[_9251]]._m1.xyz * _2847._m1[_1401._m0[_9251]]._m1.w) * _336._m13;
                                float3 _9668 = powr(fast::max(mix(float3(dot(_9655, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _9655, float3(_336._m14)) * _9554, float3(0.0)), float3(2.2000000476837158203125));
                                float _16340;
                                do
                                {
                                    if (_2847._m1[_1401._m0[_9251]]._m2.x < 0.0)
                                    {
                                        _16340 = 1.0;
                                        break;
                                    }
                                    float2 _9731 = float2(int2(_2195.get_width(), _2195.get_height()));
                                    float2 _9738 = _2847._m1[_1401._m0[_9251]]._m2 / _9731;
                                    float3 _9748 = _3484._m0 - _2847._m1[_1401._m0[_9251]]._m0.xyz;
                                    float _9760 = ((_2847._m1[_1401._m0[_9251]]._m0.w * 3.0) * (length(_9748) / _2847._m1[_1401._m0[_9251]]._m0.w)) * 0.004999999888241291046142578125;
                                    float3 _9782 = (_3484._m0 + ((_3484._m1 * _9760) * (1.0 - fast::max(dot(_3484._m1, fast::normalize(-_9748)), 0.0)))) - _2847._m1[_1401._m0[_9251]]._m0.xyz;
                                    float _9788 = length(_9782) / _2847._m1[_1401._m0[_9251]]._m0.w;
                                    float3 _9919 = abs(_9782);
                                    float _9921 = _9919.x;
                                    float _9923 = _9919.y;
                                    bool _9924 = _9921 >= _9923;
                                    bool _9932;
                                    if (_9924)
                                    {
                                        _9932 = _9921 >= _9919.z;
                                    }
                                    else
                                    {
                                        _9932 = _9924;
                                    }
                                    int _16285;
                                    if (_9932)
                                    {
                                        _16285 = (_9782.x > 0.0) ? 0 : 1;
                                    }
                                    else
                                    {
                                        bool _9958 = _9923 >= _9921;
                                        bool _9966;
                                        if (_9958)
                                        {
                                            _9966 = _9923 >= _9919.z;
                                        }
                                        else
                                        {
                                            _9966 = _9958;
                                        }
                                        int _16287;
                                        if (_9966)
                                        {
                                            _16287 = (_9782.y > 0.0) ? 2 : 3;
                                        }
                                        else
                                        {
                                            _16287 = (_9782.z > 0.0) ? 4 : 5;
                                        }
                                        _16285 = _16287;
                                    }
                                    float3 _16290;
                                    float3 _16295;
                                    if (_16285 == 0)
                                    {
                                        _16295 = float3(0.0, -1.0, 0.0);
                                        _16290 = float3(0.0, 0.0, -1.0);
                                    }
                                    else
                                    {
                                        float3 _16291;
                                        float3 _16296;
                                        if (_16285 == 1)
                                        {
                                            _16296 = float3(0.0, -1.0, 0.0);
                                            _16291 = float3(0.0, 0.0, 1.0);
                                        }
                                        else
                                        {
                                            float3 _16292;
                                            float3 _16297;
                                            if (_16285 == 2)
                                            {
                                                _16297 = float3(0.0, 0.0, 1.0);
                                                _16292 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                bool _10030 = _16285 == 3;
                                                float3 _16293;
                                                if (_10030)
                                                {
                                                    _16293 = float3(1.0, 0.0, 0.0);
                                                }
                                                else
                                                {
                                                    _16293 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_16285 == 4));
                                                }
                                                _16297 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_10030));
                                                _16292 = _16293;
                                            }
                                            _16296 = _16297;
                                            _16291 = _16292;
                                        }
                                        _16295 = _16296;
                                        _16290 = _16291;
                                    }
                                    float2 _9800 = float2(0.5) / _9731;
                                    float2 _9803 = _9738 + _9800;
                                    float2 _9809 = (_9738 + float2(0.03125)) - _9800;
                                    float _9816 = _9554 * fast::clamp(1.0 - (_3494 * 0.00048828125), 0.0, 1.0);
                                    int _16300;
                                    if (_9816 > 0.300000011920928955078125)
                                    {
                                        _16300 = 1;
                                    }
                                    else
                                    {
                                        _16300 = (_9816 > 0.100000001490116119384765625) ? 2 : 4;
                                    }
                                    int _9829 = max(1, (_336._m18 / _16300));
                                    float _16302;
                                    _16302 = 0.0;
                                    float _9903;
                                    for (int _16301 = 0; _16301 < _9829; _16302 = _9903, _16301++)
                                    {
                                        float3 _9875 = _9782 + (((_16290 * ((_8918 * _2462[_16301].x) - (_8916 * _2462[_16301].y))) - (_16295 * ((_8916 * _2462[_16301].x) + (_8918 * _2462[_16301].y)))) * _9760);
                                        float3 _10047 = abs(_9875);
                                        float _10049 = _10047.x;
                                        float _10051 = _10047.y;
                                        bool _10052 = _10049 >= _10051;
                                        bool _10060;
                                        if (_10052)
                                        {
                                            _10060 = _10049 >= _10047.z;
                                        }
                                        else
                                        {
                                            _10060 = _10052;
                                        }
                                        float _16303;
                                        float _16308;
                                        float _16313;
                                        int _16318;
                                        if (_10060)
                                        {
                                            bool _10066 = _9875.x > 0.0;
                                            float _16304;
                                            if (_10066)
                                            {
                                                _16304 = -_9875.z;
                                            }
                                            else
                                            {
                                                _16304 = _9875.z;
                                            }
                                            _16318 = _10066 ? 0 : 1;
                                            _16313 = _10049;
                                            _16308 = -_9875.y;
                                            _16303 = _16304;
                                        }
                                        else
                                        {
                                            bool _10086 = _10051 >= _10049;
                                            bool _10094;
                                            if (_10086)
                                            {
                                                _10094 = _10051 >= _10047.z;
                                            }
                                            else
                                            {
                                                _10094 = _10086;
                                            }
                                            float _16305;
                                            float _16310;
                                            float _16315;
                                            int _16320;
                                            if (_10094)
                                            {
                                                bool _10100 = _9875.y > 0.0;
                                                float _16311;
                                                if (_10100)
                                                {
                                                    _16311 = _9875.z;
                                                }
                                                else
                                                {
                                                    _16311 = -_9875.z;
                                                }
                                                _16320 = _10100 ? 2 : 3;
                                                _16315 = _10051;
                                                _16310 = _16311;
                                                _16305 = _9875.x;
                                            }
                                            else
                                            {
                                                bool _10118 = _9875.z > 0.0;
                                                float _16307;
                                                if (_10118)
                                                {
                                                    _16307 = _9875.x;
                                                }
                                                else
                                                {
                                                    _16307 = -_9875.x;
                                                }
                                                _16320 = _10118 ? 4 : 5;
                                                _16315 = _10047.z;
                                                _16310 = -_9875.y;
                                                _16305 = _16307;
                                            }
                                            _16318 = _16320;
                                            _16313 = _16315;
                                            _16308 = _16310;
                                            _16303 = _16305;
                                        }
                                        float2 _10143 = (float2(_16303, _16308) / float2(2.0 * _16313)) + float2(0.5);
                                        _10143.y = 1.0 - _10143.y;
                                        float3 _9899 = float3(fast::clamp(_9738 + (_10143 * float2(0.03125)), _9803, _9809), _9788);
                                        float _16323;
                                        do
                                        {
                                            if (_16318 == 0)
                                            {
                                                _16323 = _2195.sample_compare(_2195Smplr, _9899.xy, _9788);
                                                break;
                                            }
                                            else
                                            {
                                                if (_16318 == 1)
                                                {
                                                    _16323 = _2206.sample_compare(_2206Smplr, _9899.xy, _9788);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_16318 == 2)
                                                    {
                                                        _16323 = _2217.sample_compare(_2217Smplr, _9899.xy, _9788);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_16318 == 3)
                                                        {
                                                            _16323 = _2228.sample_compare(_2228Smplr, _9899.xy, _9788);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            if (_16318 == 4)
                                                            {
                                                                _16323 = _2239.sample_compare(_2239Smplr, _9899.xy, _9788);
                                                                break;
                                                            }
                                                            else
                                                            {
                                                                _16323 = _2246.sample_compare(_2246Smplr, _9899.xy, _9788);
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
                                        _9903 = _16302 + _16323;
                                    }
                                    _16340 = _16302 / float(_9829);
                                    break;
                                } while(false);
                                if (_16340 <= 0.0)
                                {
                                    _16435 = _15816;
                                    _16434 = _15813;
                                    break;
                                }
                                _16435 = _15816 + ((_9668 * _16282) * _16340);
                                _16434 = _15813 + (((_9668 * _16340) * _15384.xyz) * powr(fast::max(0.0, dot(fast::normalize(_9568 + _3489), _15798)), _15797.w));
                                break;
                            } while(false);
                        }
                        _15815 = _15816;
                        _15812 = _15813;
                    }
                    else
                    {
                        _15815 = float3(0.0);
                        _15812 = float3(0.0);
                    }
                    float3 _15811;
                    float3 _15814;
                    _15814 = _15815;
                    _15811 = _15812;
                    spvUnsafeArray<uint4, 4> _9219;
                    float3 _17170;
                    float3 _17171;
                    for (int _15802 = 0; _15802 < _2877._m0; _15814 = _17171, _15811 = _17170, _15802++)
                    {
                        _9219[0] = _2884._m0[0u];
                        _9219[1] = _2884._m0[1u];
                        _9219[2] = _2884._m0[2u];
                        _9219[3] = _2884._m0[3u];
                        if ((_9219[_15802 >> 7][(_15802 >> 5) & 3] & (1u << uint(_15802 & 31))) != 0u)
                        {
                            float3 _16254;
                            float3 _16255;
                            do
                            {
                                float3 _10269 = _2877._m1[_15802]._m0.xyz - _3484._m0;
                                float _10278 = fast::clamp(1.0 - (length(_10269) / _2877._m1[_15802]._m0.w), 0.0, 1.0);
                                if (_10278 <= 0.0)
                                {
                                    _16255 = _15814;
                                    _16254 = _15811;
                                    break;
                                }
                                float3 _10292 = fast::normalize(_336._m2 * float4(_10269, 0.0)).xyz;
                                float _10307 = dot(_10292, _15798);
                                float _16102;
                                if ((((_1039._m7 & 112) != int(0u)) || ((_1039._m7 & 8) != int(0u))) || (_1039._m14 != 0))
                                {
                                    _16102 = abs(_10307);
                                }
                                else
                                {
                                    _16102 = fast::max(0.0, _10307);
                                }
                                if ((_10278 * _16102) <= 0.0)
                                {
                                    _16255 = _15814;
                                    _16254 = _15811;
                                    break;
                                }
                                float3 _10379 = (_2877._m1[_15802]._m1.xyz * _2877._m1[_15802]._m1.w) * _336._m13;
                                float3 _10392 = powr(fast::max(mix(float3(dot(_10379, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _10379, float3(_336._m14)) * _10278, float3(0.0)), float3(2.2000000476837158203125));
                                float _16160;
                                do
                                {
                                    if (_2877._m1[_15802]._m2.x < 0.0)
                                    {
                                        _16160 = 1.0;
                                        break;
                                    }
                                    float2 _10455 = float2(int2(_2195.get_width(), _2195.get_height()));
                                    float2 _10462 = _2877._m1[_15802]._m2 / _10455;
                                    float3 _10472 = _3484._m0 - _2877._m1[_15802]._m0.xyz;
                                    float _10484 = ((_2877._m1[_15802]._m0.w * 3.0) * (length(_10472) / _2877._m1[_15802]._m0.w)) * 0.004999999888241291046142578125;
                                    float3 _10506 = (_3484._m0 + ((_3484._m1 * _10484) * (1.0 - fast::max(dot(_3484._m1, fast::normalize(-_10472)), 0.0)))) - _2877._m1[_15802]._m0.xyz;
                                    float _10512 = length(_10506) / _2877._m1[_15802]._m0.w;
                                    float3 _10643 = abs(_10506);
                                    float _10645 = _10643.x;
                                    float _10647 = _10643.y;
                                    bool _10648 = _10645 >= _10647;
                                    bool _10656;
                                    if (_10648)
                                    {
                                        _10656 = _10645 >= _10643.z;
                                    }
                                    else
                                    {
                                        _10656 = _10648;
                                    }
                                    int _16105;
                                    if (_10656)
                                    {
                                        _16105 = (_10506.x > 0.0) ? 0 : 1;
                                    }
                                    else
                                    {
                                        bool _10682 = _10647 >= _10645;
                                        bool _10690;
                                        if (_10682)
                                        {
                                            _10690 = _10647 >= _10643.z;
                                        }
                                        else
                                        {
                                            _10690 = _10682;
                                        }
                                        int _16107;
                                        if (_10690)
                                        {
                                            _16107 = (_10506.y > 0.0) ? 2 : 3;
                                        }
                                        else
                                        {
                                            _16107 = (_10506.z > 0.0) ? 4 : 5;
                                        }
                                        _16105 = _16107;
                                    }
                                    float3 _16110;
                                    float3 _16115;
                                    if (_16105 == 0)
                                    {
                                        _16115 = float3(0.0, -1.0, 0.0);
                                        _16110 = float3(0.0, 0.0, -1.0);
                                    }
                                    else
                                    {
                                        float3 _16111;
                                        float3 _16116;
                                        if (_16105 == 1)
                                        {
                                            _16116 = float3(0.0, -1.0, 0.0);
                                            _16111 = float3(0.0, 0.0, 1.0);
                                        }
                                        else
                                        {
                                            float3 _16112;
                                            float3 _16117;
                                            if (_16105 == 2)
                                            {
                                                _16117 = float3(0.0, 0.0, 1.0);
                                                _16112 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                bool _10754 = _16105 == 3;
                                                float3 _16113;
                                                if (_10754)
                                                {
                                                    _16113 = float3(1.0, 0.0, 0.0);
                                                }
                                                else
                                                {
                                                    _16113 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_16105 == 4));
                                                }
                                                _16117 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_10754));
                                                _16112 = _16113;
                                            }
                                            _16116 = _16117;
                                            _16111 = _16112;
                                        }
                                        _16115 = _16116;
                                        _16110 = _16111;
                                    }
                                    float2 _10524 = float2(0.5) / _10455;
                                    float2 _10527 = _10462 + _10524;
                                    float2 _10533 = (_10462 + float2(0.03125)) - _10524;
                                    float _10540 = _10278 * fast::clamp(1.0 - (_3494 * 0.00048828125), 0.0, 1.0);
                                    int _16120;
                                    if (_10540 > 0.300000011920928955078125)
                                    {
                                        _16120 = 1;
                                    }
                                    else
                                    {
                                        _16120 = (_10540 > 0.100000001490116119384765625) ? 2 : 4;
                                    }
                                    int _10553 = max(1, (_336._m18 / _16120));
                                    float _16122;
                                    _16122 = 0.0;
                                    float _10627;
                                    for (int _16121 = 0; _16121 < _10553; _16122 = _10627, _16121++)
                                    {
                                        float3 _10599 = _10506 + (((_16110 * ((_8918 * _2462[_16121].x) - (_8916 * _2462[_16121].y))) - (_16115 * ((_8916 * _2462[_16121].x) + (_8918 * _2462[_16121].y)))) * _10484);
                                        float3 _10771 = abs(_10599);
                                        float _10773 = _10771.x;
                                        float _10775 = _10771.y;
                                        bool _10776 = _10773 >= _10775;
                                        bool _10784;
                                        if (_10776)
                                        {
                                            _10784 = _10773 >= _10771.z;
                                        }
                                        else
                                        {
                                            _10784 = _10776;
                                        }
                                        float _16123;
                                        float _16128;
                                        float _16133;
                                        int _16138;
                                        if (_10784)
                                        {
                                            bool _10790 = _10599.x > 0.0;
                                            float _16124;
                                            if (_10790)
                                            {
                                                _16124 = -_10599.z;
                                            }
                                            else
                                            {
                                                _16124 = _10599.z;
                                            }
                                            _16138 = _10790 ? 0 : 1;
                                            _16133 = _10773;
                                            _16128 = -_10599.y;
                                            _16123 = _16124;
                                        }
                                        else
                                        {
                                            bool _10810 = _10775 >= _10773;
                                            bool _10818;
                                            if (_10810)
                                            {
                                                _10818 = _10775 >= _10771.z;
                                            }
                                            else
                                            {
                                                _10818 = _10810;
                                            }
                                            float _16125;
                                            float _16130;
                                            float _16135;
                                            int _16140;
                                            if (_10818)
                                            {
                                                bool _10824 = _10599.y > 0.0;
                                                float _16131;
                                                if (_10824)
                                                {
                                                    _16131 = _10599.z;
                                                }
                                                else
                                                {
                                                    _16131 = -_10599.z;
                                                }
                                                _16140 = _10824 ? 2 : 3;
                                                _16135 = _10775;
                                                _16130 = _16131;
                                                _16125 = _10599.x;
                                            }
                                            else
                                            {
                                                bool _10842 = _10599.z > 0.0;
                                                float _16127;
                                                if (_10842)
                                                {
                                                    _16127 = _10599.x;
                                                }
                                                else
                                                {
                                                    _16127 = -_10599.x;
                                                }
                                                _16140 = _10842 ? 4 : 5;
                                                _16135 = _10771.z;
                                                _16130 = -_10599.y;
                                                _16125 = _16127;
                                            }
                                            _16138 = _16140;
                                            _16133 = _16135;
                                            _16128 = _16130;
                                            _16123 = _16125;
                                        }
                                        float2 _10867 = (float2(_16123, _16128) / float2(2.0 * _16133)) + float2(0.5);
                                        _10867.y = 1.0 - _10867.y;
                                        float3 _10623 = float3(fast::clamp(_10462 + (_10867 * float2(0.03125)), _10527, _10533), _10512);
                                        float _16143;
                                        do
                                        {
                                            if (_16138 == 0)
                                            {
                                                _16143 = _2195.sample_compare(_2195Smplr, _10623.xy, _10512);
                                                break;
                                            }
                                            else
                                            {
                                                if (_16138 == 1)
                                                {
                                                    _16143 = _2206.sample_compare(_2206Smplr, _10623.xy, _10512);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_16138 == 2)
                                                    {
                                                        _16143 = _2217.sample_compare(_2217Smplr, _10623.xy, _10512);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_16138 == 3)
                                                        {
                                                            _16143 = _2228.sample_compare(_2228Smplr, _10623.xy, _10512);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            if (_16138 == 4)
                                                            {
                                                                _16143 = _2239.sample_compare(_2239Smplr, _10623.xy, _10512);
                                                                break;
                                                            }
                                                            else
                                                            {
                                                                _16143 = _2246.sample_compare(_2246Smplr, _10623.xy, _10512);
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
                                        _10627 = _16122 + _16143;
                                    }
                                    _16160 = _16122 / float(_10553);
                                    break;
                                } while(false);
                                if (_16160 <= 0.0)
                                {
                                    _16255 = _15814;
                                    _16254 = _15811;
                                    break;
                                }
                                _16255 = _15814 + ((_10392 * _16102) * _16160);
                                _16254 = _15811 + (((_10392 * _16160) * _15384.xyz) * powr(fast::max(0.0, dot(fast::normalize(_10292 + _3489), _15798)), _15797.w));
                                break;
                            } while(false);
                            _17171 = _16255;
                            _17170 = _16254;
                        }
                        else
                        {
                            _17171 = _15814;
                            _17170 = _15811;
                        }
                    }
                    float3 _15865;
                    do
                    {
                        float4 _11043 = _1458.sample(_1458Smplr, _3484._m7);
                        float3 _11051 = ((_11043.xyz * 2.0) - float3(1.0)) * _336._m15;
                        float _10969 = length(_11051);
                        if (_10969 == 0.0)
                        {
                            _15865 = _15814;
                            break;
                        }
                        float _10995 = _10969 * ((dot(_3484._m3, fast::normalize(float3x3(_336._m2[0].xyz, _336._m2[1].xyz, _336._m2[2].xyz) * _11051)) < (-0.25)) ? 0.25 : 1.0);
                        if (_10995 == 0.0)
                        {
                            _15865 = _15814;
                            break;
                        }
                        float3 _11011 = (_3484._m0 * 0.0500000007450580596923828125) + float3(float(_336._m11) * 0.0005000000237487256526947021484375);
                        float3 _11066 = floor(_11011);
                        float3 _11069 = _11011 - _11066;
                        float3 _11077 = (_11069 * _11069) * (float3(3.0) - (_11069 * 2.0));
                        float3 _11151 = fract(_11066 * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11160 = _11151 + float3(dot(_11151, _11151.yxz + float3(19.1900005340576171875)));
                        float _11162 = _11160.x;
                        float _11164 = _11160.y;
                        float _11167 = _11160.z;
                        float3 _11194 = fract((_11066 + float3(1.0, 0.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11203 = _11194 + float3(dot(_11194, _11194.yxz + float3(19.1900005340576171875)));
                        float _11205 = _11203.x;
                        float _11207 = _11203.y;
                        float _11210 = _11203.z;
                        float _11091 = _11077.x;
                        float3 _11237 = fract((_11066 + float3(0.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11246 = _11237 + float3(dot(_11237, _11237.yxz + float3(19.1900005340576171875)));
                        float _11248 = _11246.x;
                        float _11250 = _11246.y;
                        float _11253 = _11246.z;
                        float3 _11280 = fract((_11066 + float3(1.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11289 = _11280 + float3(dot(_11280, _11280.yxz + float3(19.1900005340576171875)));
                        float _11291 = _11289.x;
                        float _11293 = _11289.y;
                        float _11296 = _11289.z;
                        float _11109 = _11077.z;
                        float3 _11323 = fract((_11066 + float3(0.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11332 = _11323 + float3(dot(_11323, _11323.yxz + float3(19.1900005340576171875)));
                        float _11334 = _11332.x;
                        float _11336 = _11332.y;
                        float _11339 = _11332.z;
                        float3 _11366 = fract((_11066 + float3(1.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11375 = _11366 + float3(dot(_11366, _11366.yxz + float3(19.1900005340576171875)));
                        float _11377 = _11375.x;
                        float _11379 = _11375.y;
                        float _11382 = _11375.z;
                        float3 _11409 = fract((_11066 + float3(0.0, 1.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11418 = _11409 + float3(dot(_11409, _11409.yxz + float3(19.1900005340576171875)));
                        float _11420 = _11418.x;
                        float _11422 = _11418.y;
                        float _11425 = _11418.z;
                        float3 _11452 = fract((_11066 + float3(1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11461 = _11452 + float3(dot(_11452, _11452.yxz + float3(19.1900005340576171875)));
                        float _11463 = _11461.x;
                        float _11465 = _11461.y;
                        float _11468 = _11461.z;
                        float _11146 = mix(mix(mix(dot(_11069, float3(-1.0) + (fract(float3((_11162 + _11164) * _11167, (_11162 + _11167) * _11164, (_11164 + _11167) * _11162)) * 2.0)), dot(_11069 - float3(1.0, 0.0, 0.0), float3(-1.0) + (fract(float3((_11205 + _11207) * _11210, (_11205 + _11210) * _11207, (_11207 + _11210) * _11205)) * 2.0)), _11091), mix(dot(_11069 - float3(0.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_11248 + _11250) * _11253, (_11248 + _11253) * _11250, (_11250 + _11253) * _11248)) * 2.0)), dot(_11069 - float3(1.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_11291 + _11293) * _11296, (_11291 + _11296) * _11293, (_11293 + _11296) * _11291)) * 2.0)), _11091), _11109), mix(mix(dot(_11069 - float3(0.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_11334 + _11336) * _11339, (_11334 + _11339) * _11336, (_11336 + _11339) * _11334)) * 2.0)), dot(_11069 - float3(1.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_11377 + _11379) * _11382, (_11377 + _11382) * _11379, (_11379 + _11382) * _11377)) * 2.0)), _11091), mix(dot(_11069 - float3(0.0, 1.0, 1.0), float3(-1.0) + (fract(float3((_11420 + _11422) * _11425, (_11420 + _11425) * _11422, (_11422 + _11425) * _11420)) * 2.0)), dot(_11069 - float3(1.0), float3(-1.0) + (fract(float3((_11463 + _11465) * _11468, (_11463 + _11468) * _11465, (_11465 + _11468) * _11463)) * 2.0)), _11091), _11109), _11077.y);
                        _15865 = _15814 + fast::max(float3(0.0), ((_9375 + _15814) * _10995) * fast::clamp(powr(1.019999980926513671875 - abs(_11146), 5.0), 0.0, 1.0));
                        break;
                    } while(false);
                    bool _11513 = (_1039._m7 & 112) != int(0u);
                    bool _11517 = (_1039._m7 & 8) != int(0u);
                    bool _11520 = _1039._m14 != 0;
                    float3 _15867;
                    float3 _15868;
                    _15868 = _15865;
                    _15867 = _15811;
                    float3 _17184;
                    float3 _17185;
                    float _17330;
                    float _16015;
                    for (int _15866 = 0; _15866 < _336._m27; _16015 = _17330, _15868 = _17185, _15867 = _17184, _15866++)
                    {
                        float3 _11540 = fast::normalize(_336._m2 * float4(_336._m29[_15866]._m0.xyz, 0.0)).xyz;
                        float _11544 = dot(_11540, _15798);
                        float _15983;
                        if ((_11513 || _11517) || _11520)
                        {
                            _15983 = abs(_11544);
                        }
                        else
                        {
                            _15983 = fast::max(0.0, _11544);
                        }
                        if (_15983 <= 0.0)
                        {
                            _17330 = _16015;
                            _17185 = _15868;
                            _17184 = _15867;
                            continue;
                        }
                        float _16031;
                        if (_336._m29[_15866]._m5 > 0.0)
                        {
                            float _11659 = mix(1.0, _1650.sample(_1650Smplr, (((_3484._m0.xy + (_336._m41.xy * (_336._m41.z - _3484._m0.z))) - _336._m40.xy) * _336._m40.zw), level(0.0)).x, _336._m29[_15866]._m5 * fast::clamp(1.0 - ((_3484._m0.z - _336._m41.z) * _336._m41.w), 0.0, 1.0));
                            if (_11659 <= 0.0)
                            {
                                _17330 = _16015;
                                _17185 = _15868;
                                _17184 = _15867;
                                continue;
                            }
                            _16031 = _11659;
                        }
                        else
                        {
                            _16031 = 1.0;
                        }
                        float _16010;
                        do
                        {
                            if (_336._m29[_15866]._m3 == 0)
                            {
                                _16010 = 1.0;
                                break;
                            }
                            float2 _11711 = float2(1.0) / float2(int3(_1765.get_width(), _1765.get_height(), _1765.get_array_size()).xy);
                            bool _16002;
                            float _16011;
                            int _15986 = 0;
                            for (;;)
                            {
                                if (_15986 < _336._m29[_15866]._m3)
                                {
                                    int _11794 = _15986 / 4;
                                    int _11796 = spvSMod(_15986, 4);
                                    float4 _11812 = _336._m29[_15866]._m7[_15986] * float4(_3484._m0 + (_9321 * _336._m29[_15866]._m2[_11794][_11796]), 1.0);
                                    float _11815 = _11812.x * 0.5;
                                    float _11816 = _11815 + 0.5;
                                    float _11819 = _11812.y * 0.5;
                                    float _11820 = 0.5 - _11819;
                                    float _11822 = _11812.z;
                                    float3 _11823 = float3(_11816, _11820, _11822);
                                    float _11839 = _11711.x * 2.0;
                                    float _11840 = fast::min(fast::min(_11816, _11820), fast::min(0.5 - _11815, _11819 + 0.5)) - _11839;
                                    if ((isunordered(_11840, 0.0) || _11840 < 0.0))
                                    {
                                        _15986++;
                                        continue;
                                    }
                                    float _11888 = float(_336._m29[_15866]._m4 + _15986);
                                    int _15987;
                                    float _15988;
                                    _15988 = 0.0;
                                    _15987 = -1;
                                    float _16009;
                                    for (; _15987 <= 1; _15988 = _16009, _15987++)
                                    {
                                        _16009 = _15988;
                                        for (int _16007 = -1; _16007 <= 1; )
                                        {
                                            float4 _11915 = float4(_11823.xy + (float2(float(_15987), float(_16007)) * _11711), _11888, _11822);
                                            _16009 += _1765.sample_compare(_1765Smplr, _11915.xy, uint(rint(_11915.z)), _11822);
                                            _16007++;
                                            continue;
                                        }
                                    }
                                    float _11929 = _15988 * 0.111111111938953399658203125;
                                    int _11860 = _15986 + 1;
                                    bool _11866 = _336._m29[_15866]._m6 > 0.0;
                                    float _15989;
                                    if ((_11860 == _336._m29[_15866]._m3) && _11866)
                                    {
                                        _15989 = mix(1.0, _11929, fast::clamp(_11840 / _336._m29[_15866]._m6, 0.0, 1.0));
                                    }
                                    else
                                    {
                                        _15989 = _11929;
                                    }
                                    float _11736 = _11840 * 10.0;
                                    bool _11738 = _11736 < 1.0;
                                    bool _11745;
                                    if (_11738)
                                    {
                                        _11745 = _11860 < _336._m29[_15866]._m3;
                                    }
                                    else
                                    {
                                        _11745 = _11738;
                                    }
                                    float _15999;
                                    if (_11745)
                                    {
                                        float4 _11954 = _336._m29[_15866]._m7[_11860] * float4(_3484._m0 + (_9321 * _336._m29[_15866]._m2[_11860 / 4][spvSMod(_11860, 4)]), 1.0);
                                        float _11957 = _11954.x * 0.5;
                                        float _11958 = _11957 + 0.5;
                                        float _11961 = _11954.y * 0.5;
                                        float _11962 = 0.5 - _11961;
                                        float _11964 = _11954.z;
                                        float3 _11965 = float3(_11958, _11962, _11964);
                                        float _11982 = fast::min(fast::min(_11958, _11962), fast::min(0.5 - _11957, _11961 + 0.5)) - _11839;
                                        float _16000;
                                        if (_11982 >= 0.0)
                                        {
                                            float _12030 = float(_336._m29[_15866]._m4 + _11860);
                                            int _15994;
                                            float _15995;
                                            _15995 = 0.0;
                                            _15994 = -1;
                                            float _16006;
                                            for (; _15994 <= 1; _15995 = _16006, _15994++)
                                            {
                                                _16006 = _15995;
                                                for (int _16004 = -1; _16004 <= 1; )
                                                {
                                                    float4 _12057 = float4(_11965.xy + (float2(float(_15994), float(_16004)) * _11711), _12030, _11964);
                                                    _16006 += _1765.sample_compare(_1765Smplr, _12057.xy, uint(rint(_12057.z)), _11964);
                                                    _16004++;
                                                    continue;
                                                }
                                            }
                                            float _12071 = _15995 * 0.111111111938953399658203125;
                                            float _15996;
                                            if (((_15986 + 2) == _336._m29[_15866]._m3) && _11866)
                                            {
                                                _15996 = mix(1.0, _12071, fast::clamp(_11982 / _336._m29[_15866]._m6, 0.0, 1.0));
                                            }
                                            else
                                            {
                                                _15996 = _12071;
                                            }
                                            _16000 = mix(_15996, _15989, _11736);
                                        }
                                        else
                                        {
                                            float _16001;
                                            if (_11866)
                                            {
                                                _16001 = mix(1.0, _15989, _11736);
                                            }
                                            else
                                            {
                                                _16001 = _15989;
                                            }
                                            _16000 = _16001;
                                        }
                                        _15999 = _16000;
                                    }
                                    else
                                    {
                                        _15999 = _15989;
                                    }
                                    _16011 = _15999;
                                    _16002 = true;
                                    break;
                                }
                                else
                                {
                                    _16011 = _16015;
                                    _16002 = false;
                                    break;
                                }
                            }
                            if (_16002)
                            {
                                _16010 = _16011;
                                break;
                            }
                            _16010 = 1.0;
                            break;
                        } while(false);
                        float _11586 = _16031 * _16010;
                        if (_11586 <= 0.0)
                        {
                            _17330 = _16010;
                            _17185 = _15868;
                            _17184 = _15867;
                            continue;
                        }
                        float3 _12091 = (_336._m29[_15866]._m1.xyz * _336._m29[_15866]._m1.w) * _336._m13;
                        float3 _12104 = powr(fast::max(mix(float3(dot(_12091, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _12091, float3(_336._m14)), float3(0.0)), float3(2.2000000476837158203125));
                        _17330 = _16010;
                        _17185 = _15868 + ((_12104 * _15983) * _11586);
                        _17184 = _15867 + (((_12104 * _11586) * _15384.xyz) * powr(fast::max(0.0, dot(fast::normalize(_11540 + _3489), _15798)), _15797.w));
                    }
                    _15875 = _15867;
                    _15870 = _15868;
                    _15869 = _9375;
                }
                else
                {
                    _15875 = float3(0.0);
                    _15870 = float3(0.0);
                    _15869 = float3(0.0);
                }
                float3 _15884;
                float3 _15885;
                float3 _15886;
                if (_8904 > 0.0)
                {
                    float3 _8942 = float3(_8904);
                    bool _12156;
                    if (_3504)
                    {
                        _12156 = (_1039._m7 & 120) == 0;
                    }
                    else
                    {
                        _12156 = _3504;
                    }
                    float3 _12159 = fast::normalize(_3484._m1);
                    float3 _15872;
                    _15872 = float3(0.0);
                    float3 _17186;
                    for (int _15871 = 0; _15871 < _336._m27; _15872 = _17186, _15871++)
                    {
                        float _12172 = dot(_336._m29[_15871]._m0.xyz, _12159);
                        float _15961;
                        if (_12156)
                        {
                            _15961 = fast::max(0.0, _12172);
                        }
                        else
                        {
                            _15961 = abs(_12172);
                        }
                        if (_15961 <= 0.0)
                        {
                            _17186 = _15872;
                            continue;
                        }
                        float _15963;
                        if (_336._m29[_15871]._m5 > 0.0)
                        {
                            _15963 = mix(1.0, _1650.sample(_1650Smplr, (((_3484._m0.xy + (_336._m41.xy * (_336._m41.z - _3484._m0.z))) - _336._m40.xy) * _336._m40.zw), level(0.0)).x, _336._m29[_15871]._m5 * fast::clamp(1.0 - ((_3484._m0.z - _336._m41.z) * _336._m41.w), 0.0, 1.0));
                        }
                        else
                        {
                            _15963 = 1.0;
                        }
                        float _15976;
                        if (_15963 > 0.0)
                        {
                            float _15966;
                            do
                            {
                                int _12288 = _336._m29[_15871]._m3 - 1;
                                if (_12288 < 0)
                                {
                                    _15966 = 1.0;
                                    break;
                                }
                                float4 _12369 = _336._m29[_15871]._m7[_12288] * float4(_3484._m0 + (_12159 * _336._m29[_15871]._m2[_12288 / 4][spvSMod(_12288, 4)]), 1.0);
                                float _12372 = _12369.x * 0.5;
                                float _12373 = _12372 + 0.5;
                                float _12376 = _12369.y * 0.5;
                                float _12377 = 0.5 - _12376;
                                float _12379 = _12369.z;
                                float _12397 = fast::min(fast::min(_12373, _12377), fast::min(0.5 - _12372, _12376 + 0.5)) - ((float2(1.0) / float2(int3(_1765.get_width(), _1765.get_height(), _1765.get_array_size()).xy)).x * 2.0);
                                if ((isunordered(_12397, 0.0) || _12397 < 0.0))
                                {
                                    _15966 = 1.0;
                                    break;
                                }
                                float4 _12324 = float4(_12373, _12377, float(_336._m29[_15871]._m4 + _12288), _12379);
                                float _12326 = _1765.sample_compare(_1765Smplr, _12324.xy, uint(rint(_12324.z)), _12379);
                                float _15965;
                                if (_336._m29[_15871]._m6 > 0.0)
                                {
                                    _15965 = mix(1.0, _12326, fast::clamp(_12397 / _336._m29[_15871]._m6, 0.0, 1.0));
                                }
                                else
                                {
                                    _15965 = _12326;
                                }
                                _15966 = _15965;
                                break;
                            } while(false);
                            _15976 = _15963 * _15966;
                        }
                        else
                        {
                            _15976 = _15963;
                        }
                        float3 _12419 = (_336._m29[_15871]._m1.xyz * _336._m29[_15871]._m1.w) * _336._m13;
                        _17186 = _15872 + ((powr(fast::max(mix(float3(dot(_12419, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _12419, float3(_336._m14)), float3(0.0)), float3(2.2000000476837158203125)) * _15961) * _15976);
                    }
                    _15886 = mix(_15869, _3484._m9, _8942);
                    _15885 = mix(_15870, _3484._m10 + _15872, _8942);
                    _15884 = _15875 * (1.0 - _8904);
                }
                else
                {
                    _15886 = _15869;
                    _15885 = _15870;
                    _15884 = _15875;
                }
                float4 _3779 = out.m_3478;
                float3 _12453 = powr(fast::max((powr(fast::max(_3779.xyz, float3(0.0)), float3(2.2000000476837158203125)) * mix(float3(1.0), (_15886 * (1.0 - (in.m_3426 * _336._m16))) + _15885, float3(_1039._m19))) + (_15884 * _1039._m19), float3(0.0)), float3(0.4545454680919647216796875));
                out.m_3478.x = _12453.x;
                out.m_3478.y = _12453.y;
                out.m_3478.z = _12453.z;
            }
            if ((_1039._m14 & 262144) == 262144)
            {
                float4 _3805 = out.m_3478;
                float3 _3807 = _3805.xyz + (_15669.xyz * _1039._m20);
                out.m_3478.x = _3807.x;
                out.m_3478.y = _3807.y;
                out.m_3478.z = _3807.z;
            }
            float4 _3815 = out.m_3478;
            float4 _15959;
            do
            {
                float _12581 = _336._m6.w * _336._m34;
                float3 _12655 = transpose(float3x3(_336._m2[0].xyz, _336._m2[1].xyz, _336._m2[2].xyz)) * _336._m2[3].xyz;
                float3 _12656 = -_12655;
                float _12608 = _12656.z;
                float _12612 = fast::min(_12608, _3484._m0.z);
                float _12616 = fast::max(_12608, _3484._m0.z);
                float _12619 = _12616 - _12612;
                float _15936;
                if (_12619 > 1.0)
                {
                    _15936 = ((fast::min(_12616, _336._m35) - fast::min(_12612, _336._m35)) + (_336._m37 * (exp((-fast::max(fast::max(_12612, _336._m35) - _336._m35, 0.0)) / _336._m37) - exp((-fast::max(fast::max(_12616, _336._m35) - _336._m35, 0.0)) / _336._m37)))) / _12619;
                }
                else
                {
                    _15936 = exp((-fast::max((0.5 * (_12612 + _12616)) - _336._m35, 0.0)) / _336._m37);
                }
                float _12595 = _12581 * smoothstep(_336._m7.x, fast::max(_336._m7.y, _336._m7.x + 1.0), _3494 * mix(_15936, 1.0, _336._m36));
                float _15941;
                do
                {
                    if (_336._m6.w <= 0.0)
                    {
                        _15941 = 0.0;
                        break;
                    }
                    float _15937;
                    do
                    {
                        if (_336._m28.y <= 0.0)
                        {
                            _15937 = 0.0;
                            break;
                        }
                        _15937 = smoothstep(_336._m28.x, fast::max(_336._m28.y, _336._m28.x + 1.0), distance(_12656, _3484._m0));
                        break;
                    } while(false);
                    float _15940;
                    do
                    {
                        if (_336._m7.w <= 0.0)
                        {
                            _15940 = 0.0;
                            break;
                        }
                        float _15939;
                        _15939 = 0.0;
                        for (int _15938 = 0; _15938 < 16; )
                        {
                            float2 _12823 = mix(_12656.xy, _3484._m0.xy, float2((float(_15938) + 0.5) * 0.0625));
                            float2 _12834 = fast::min(_12823 - _336._m8.xy, _336._m8.zw - _12823);
                            _15939 += (1.0 - smoothstep(0.0, _336._m7.w, fast::min(_12834.x, _12834.y)));
                            _15938++;
                            continue;
                        }
                        _15940 = 1.0 - exp(-(((_15939 * 0.375) * distance(_12656.xy, _3484._m0.xy)) / _336._m7.w));
                        break;
                    } while(false);
                    _15941 = _336._m6.w * fast::max(_15937, _15940);
                    break;
                } while(false);
                float _15948;
                if ((_1039._m14 & 16777216) == 16777216)
                {
                    _15948 = 1.0 - smoothstep(_1039._m24, _1039._m25, _3494);
                }
                else
                {
                    _15948 = 1.0;
                }
                if ((_1039._m14 & 67108864) == 67108864)
                {
                    float3 _12495 = mix(_3815.xyz, _336._m6.xyz, float3(_12595));
                    float4 _15620;
                    _15620.x = _12495.x;
                    _15620.y = _12495.y;
                    _15620.z = _12495.z;
                    float3 _12874 = fast::normalize(_3484._m0 + _12655);
                    float4 _12908 = _909.sample(_909Smplr, float3(-_12874.x, _12874.yz));
                    float _12931 = fast::max(dot(_12874, _336._m31.xyz), 0.0);
                    float _12935 = 1.0 - abs(_12874.z);
                    float _15954;
                    do
                    {
                        if (_336._m7.z <= 0.0)
                        {
                            _15954 = 0.0;
                            break;
                        }
                        float3 _12990 = fast::normalize(_12874);
                        float _12992 = _12990.z;
                        float _15953;
                        if (_12992 > 0.0)
                        {
                            _15953 = fast::clamp((fast::max(_336._m35 - _12608, 0.0) + (_336._m37 * exp((-fast::max(fast::max(_12608, _336._m35) - _336._m35, 0.0)) / _336._m37))) / (_12992 * _336._m7.y), 0.0, 1.0);
                        }
                        else
                        {
                            _15953 = 1.0;
                        }
                        _15954 = (_12581 * (1.0 - smoothstep(0.0, _336._m7.z, _12992))) * mix(_15953, 1.0, _336._m36);
                        break;
                    } while(false);
                    _15959 = float4(mix(_15620.xyz, mix((_12908.xyz * _336._m30.xyz) + (_336._m33.xyz * ((((((_12931 * _12931) * _12931) * _12931) * _12935) * _12935) + (0.5 * powr(_12931, 64.0)))), _336._m6.xyz, float3(fast::max(_15954, _336._m6.w * _336._m30.w))), float3(_15941)), _3815.w * _15948);
                    break;
                }
                float4 _15960;
                if (_1039._m26 < 0.0)
                {
                    float3 _12532 = mix(_3815.xyz, _336._m6.xyz, float3(_12595));
                    float4 _15642 = _3815;
                    _15642.x = _12532.x;
                    _15642.y = _12532.y;
                    _15642.z = _12532.z;
                    float3 _13075 = fast::normalize(_3484._m0 + _12655);
                    float4 _13109 = _909.sample(_909Smplr, float3(-_13075.x, _13075.yz));
                    float _13132 = fast::max(dot(_13075, _336._m31.xyz), 0.0);
                    float _13136 = 1.0 - abs(_13075.z);
                    float _15950;
                    do
                    {
                        if (_336._m7.z <= 0.0)
                        {
                            _15950 = 0.0;
                            break;
                        }
                        float3 _13191 = fast::normalize(_13075);
                        float _13193 = _13191.z;
                        float _15949;
                        if (_13193 > 0.0)
                        {
                            _15949 = fast::clamp((fast::max(_336._m35 - _12608, 0.0) + (_336._m37 * exp((-fast::max(fast::max(_12608, _336._m35) - _336._m35, 0.0)) / _336._m37))) / (_13193 * _336._m7.y), 0.0, 1.0);
                        }
                        else
                        {
                            _15949 = 1.0;
                        }
                        _15950 = (_12581 * (1.0 - smoothstep(0.0, _336._m7.z, _13193))) * mix(_15949, 1.0, _336._m36);
                        break;
                    } while(false);
                    float3 _12545 = mix(_15642.xyz, mix((_13109.xyz * _336._m30.xyz) + (_336._m33.xyz * ((((((_13132 * _13132) * _13132) * _13132) * _13136) * _13136) + (0.5 * powr(_13132, 64.0)))), _336._m6.xyz, float3(fast::max(_15950, _336._m6.w * _336._m30.w))), float3(_15941));
                    float4 _15655 = _15642;
                    _15655.x = _12545.x;
                    _15655.y = _12545.y;
                    _15655.z = _12545.z;
                    _15960 = _15655;
                }
                else
                {
                    _15960 = mix(float4(_1039._m26, _1039._m26, _1039._m26, _1039._m27), _3815, float4(((1.0 - _12595) * (1.0 - _15941)) * _15948));
                }
                _15959 = _15960;
                break;
            } while(false);
            out.m_3478 = _15959;
        }
        if (_336._m26 == 1)
        {
            float3 _16670;
            do
            {
                int3 _13320 = clamp(int3(floor(((_3484._m0 - _336._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_336._m5._m3.xyz) - int3(1));
                int _13347 = (((((_13320.z * int(_336._m5._m3.y)) + _13320.y) * int(_336._m5._m3.x)) + _13320.x) * 2) + 1;
                if (_1384._m0[_13347] < 3)
                {
                    _16670 = float3(0.0, 0.20000000298023223876953125, 1.0);
                    break;
                }
                else
                {
                    if (_1384._m0[_13347] < 6)
                    {
                        _16670 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                        break;
                    }
                    else
                    {
                        if (_1384._m0[_13347] < 9)
                        {
                            _16670 = float3(1.0, 0.60000002384185791015625, 0.0);
                            break;
                        }
                    }
                }
                _16670 = float3(1.0, 0.100000001490116119384765625, 0.0);
                break;
            } while(false);
            out.m_3478.x = _16670.x;
            out.m_3478.y = _16670.y;
            out.m_3478.z = _16670.z;
        }
        break;
    } while(false);
    return out;
}


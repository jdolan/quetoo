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

struct _1394
{
    int _m0[1];
};

struct _1411
{
    int _m0[1];
};

struct _2855
{
    float4 _m0;
    float4 _m1;
    float2 _m2;
};

struct _2857
{
    int _m0;
    _2855 _m1[1];
};

struct _2887
{
    int _m0;
    _2855 _m1[1];
};

struct _2894
{
    uint4 _m0[4];
    float _m1;
};

constant float _15726 = {};
constant float3 _15735 = {};
constant float4 _15760 = {};
constant float4 _17666 = {};

constant spvUnsafeArray<float2, 16> _2474 = spvUnsafeArray<float2, 16>({ float2(0.2770744860172271728515625, 0.69514548778533935546875), float2(-0.59327852725982666015625, -0.1203283965587615966796875), float2(0.449474990367889404296875, 0.246909797191619873046875), float2(-0.1460638940334320068359375, -0.5679666996002197265625), float2(0.64004981517791748046875, -0.407194793224334716796875), float2(-0.3631913959980010986328125, 0.79357779026031494140625), float2(0.124885700643062591552734375, -0.897523820400238037109375), float2(-0.7720317840576171875, 0.443845808506011962890625), float2(0.88518059253692626953125, 0.1653372943401336669921875), float2(-0.52380120754241943359375, -0.726029574871063232421875), float2(0.3642682135105133056640625, 0.596805393695831298828125), float2(-0.833170115947723388671875, -0.33283460140228271484375), float2(0.552725970745086669921875, -0.698580920696258544921875), float2(-0.24071229994297027587890625, 0.3153156936168670654296875), float2(0.72694051265716552734375, -0.14306400716304779052734375), float2(-0.64446747303009033203125, 0.64446747303009033203125) });

struct main0_out
{
    float4 m_3488 [[color(0)]];
    float m_3447 [[color(1)]];
};

struct main0_in
{
    float3 m_3494_m0 [[user(locn0)]];
    float3 m_3494_m1 [[user(locn1)]];
    float3 m_3494_m2 [[user(locn2)]];
    float3 m_3494_m3 [[user(locn3)]];
    float3 m_3494_m4 [[user(locn4)]];
    float3 m_3494_m5 [[user(locn5)]];
    float2 m_3494_m6 [[user(locn6)]];
    float3 m_3494_m7 [[user(locn7)]];
    float4 m_3494_m8 [[user(locn8)]];
    float3 m_3494_m9 [[user(locn9)]];
    float3 m_3494_m10 [[user(locn10)]];
    float m_3494_m11 [[user(locn11)]];
    float m_3452 [[user(locn12), flat]];
    float m_3436 [[user(locn13)]];
};

fragment main0_out main0(main0_in in [[stage_in]], constant _334& _336 [[buffer(0)]], constant _2894& _2896 [[buffer(1)]], constant _1037& _1039 [[buffer(2)]], const device _2857& _2859 [[buffer(3)]], const device _2887& _2889 [[buffer(4)]], const device _1394& _1396 [[buffer(5)]], const device _1411& _1413 [[buffer(6)]], texture2d_array<float> _1014 [[texture(0)]], depth2d<float> _2207 [[texture(1)]], depth2d<float> _2218 [[texture(2)]], depth2d<float> _2229 [[texture(3)]], depth2d<float> _2240 [[texture(4)]], depth2d<float> _2251 [[texture(5)]], depth2d<float> _2258 [[texture(6)]], texture3d<float> _1470 [[texture(7)]], texture3d<float> _1485 [[texture(8)]], texturecube<float> _909 [[texture(9)]], texture2d<float> _1183 [[texture(10)]], texture2d<float> _1187 [[texture(11)]], depth2d_array<float> _1777 [[texture(12)]], texture2d<float> _1662 [[texture(13)]], sampler _1014Smplr [[sampler(0)]], sampler _2207Smplr [[sampler(1)]], sampler _2218Smplr [[sampler(2)]], sampler _2229Smplr [[sampler(3)]], sampler _2240Smplr [[sampler(4)]], sampler _2251Smplr [[sampler(5)]], sampler _2258Smplr [[sampler(6)]], sampler _1470Smplr [[sampler(7)]], sampler _1485Smplr [[sampler(8)]], sampler _909Smplr [[sampler(9)]], sampler _1183Smplr [[sampler(10)]], sampler _1187Smplr [[sampler(11)]], sampler _1777Smplr [[sampler(12)]], sampler _1662Smplr [[sampler(13)]], float4 gl_FragCoord [[position]])
{
    main0_out out = {};
    _259 _3494 = {};
    _3494._m0 = in.m_3494_m0;
    _3494._m1 = in.m_3494_m1;
    _3494._m2 = in.m_3494_m2;
    _3494._m3 = in.m_3494_m3;
    _3494._m4 = in.m_3494_m4;
    _3494._m5 = in.m_3494_m5;
    _3494._m6 = in.m_3494_m6;
    _3494._m7 = in.m_3494_m7;
    _3494._m8 = in.m_3494_m8;
    _3494._m9 = in.m_3494_m9;
    _3494._m10 = in.m_3494_m10;
    _3494._m11 = in.m_3494_m11;
    do
    {
        out.m_3447 = gl_FragCoord.z;
        bool _3454 = in.m_3452 > 0.0;
        bool _3463;
        if (_3454)
        {
            _3463 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy, float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) < in.m_3452;
        }
        else
        {
            _3463 = _3454;
        }
        if (_3463)
        {
            discard_fragment();
        }
        bool _3468 = in.m_3452 < 0.0;
        bool _3478;
        if (_3468)
        {
            _3478 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy, float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) >= (1.0 + in.m_3452);
        }
        else
        {
            _3478 = _3468;
        }
        if (_3478)
        {
            discard_fragment();
        }
        if (_336._m25 != 0)
        {
            out.m_3488 = float4(1.0);
            break;
        }
        float3 _3499 = fast::normalize(-_3494._m2);
        float _3504 = length(_3494._m2);
        bool _3514 = _1039._m14 == 0;
        if (_3514)
        {
            float3 _3969 = float3(_3494._m6, 0.0);
            float4 _3970 = _1014.sample(_1014Smplr, _3969.xy, uint(rint(_3969.z)));
            if ((_1039._m7 & 1024) == 1024)
            {
                if (_3970.w < _1039._m8)
                {
                    discard_fragment();
                }
            }
            float4 _16507;
            do
            {
                if (int3(_1014.get_width(), _1014.get_height(), _1014.get_array_size()).z < 4)
                {
                    _16507 = float4(0.0);
                    break;
                }
                float3 _3987 = float3(_3494._m6, 3.0);
                _16507 = _1014.sample(_1014Smplr, _3987.xy, uint(rint(_3987.z)));
                break;
            } while(false);
            float3 _3549 = _3970.xyz * (1.0 - _16507.w);
            _3970.x = _3549.x;
            _3970.y = _3549.y;
            _3970.z = _3549.z;
            float3 _3568 = _3970.xyz + ((_1039._m33[0] * _16507.x).xyz * _16507.w);
            float4 _15095 = _3970;
            _15095.x = _3568.x;
            _15095.y = _3568.y;
            _15095.z = _3568.z;
            float3 _3587 = _15095.xyz + ((_1039._m33[1] * _16507.y).xyz * _16507.w);
            float4 _15103 = _15095;
            _15103.x = _3587.x;
            _15103.y = _3587.y;
            _15103.z = _3587.z;
            float3 _3606 = _15103.xyz + ((_1039._m33[2] * _16507.z).xyz * _16507.w);
            float4 _15111 = _15103;
            _15111.x = _3606.x;
            _15111.y = _3606.y;
            _15111.z = _3606.z;
            float4 _16512;
            if (_336._m26 == 2)
            {
                float3 _16510;
                do
                {
                    int3 _4050 = clamp(int3(floor(((_3494._m0 - _336._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_336._m5._m3.xyz) - int3(1));
                    int _4077 = (((((_4050.z * int(_336._m5._m3.y)) + _4050.y) * int(_336._m5._m3.x)) + _4050.x) * 2) + 1;
                    if (_1396._m0[_4077] < 3)
                    {
                        _16510 = float3(0.0, 0.20000000298023223876953125, 1.0);
                        break;
                    }
                    else
                    {
                        if (_1396._m0[_4077] < 6)
                        {
                            _16510 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                            break;
                        }
                        else
                        {
                            if (_1396._m0[_4077] < 9)
                            {
                                _16510 = float3(1.0, 0.60000002384185791015625, 0.0);
                                break;
                            }
                        }
                    }
                    _16510 = float3(1.0, 0.100000001490116119384765625, 0.0);
                    break;
                } while(false);
                float3 _3999 = _16510 * (0.5 + dot(_15111.xyz, float3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625)));
                float4 _15120 = _15111;
                _15120.x = _3999.x;
                _15120.y = _3999.y;
                _15120.z = _3999.z;
                _16512 = _15120;
            }
            else
            {
                _16512 = _15111;
            }
            out.m_3488 = _16512 * _3494._m8;
            float _4114 = fast::clamp((_3504 - _336._m17) * 0.0078125, 0.0, 1.0);
            float3 _16652;
            float3 _16653;
            float3 _16658;
            float4 _16673;
            float3 _16677;
            if (_4114 < 1.0)
            {
                float4 _16579;
                float3 _16580;
                if ((_1039._m14 & 131072) == 131072)
                {
                    _16580 = fast::normalize(_3494._m3);
                    _16579 = float4(_16512.xyz, powr(1.0 + _1039._m11, 4.0));
                }
                else
                {
                    float3 _4246 = float3(_3494._m6, 1.0);
                    float4 _4247 = _1014.sample(_1014Smplr, _4246.xy, uint(rint(_4246.z)));
                    float3 _4257 = float3(_1039._m9, _1039._m9, 1.0);
                    float3 _4282 = float3(_3494._m6, 2.0);
                    float4 _4283 = _1014.sample(_1014Smplr, _4282.xy, uint(rint(_4282.z)));
                    float3 _4288 = _4283.xyz * _1039._m10;
                    float4 _15126;
                    _15126.x = _4288.x;
                    _15126.y = _4288.y;
                    _15126.z = _4288.z;
                    float2 _4315;
                    _4315.x = _1014.calculate_clamped_lod(_1014Smplr, _3494._m6);
                    _4315.y = _1014.calculate_unclamped_lod(_1014Smplr, _3494._m6);
                    float _4337 = powr(1.0 + (_1039._m11 * _4283.w), 4.0);
                    float4 _16578;
                    if ((_1039._m7 & 65536) != int(0u))
                    {
                        float3 _4355 = _15126.xyz * powr((_4337 + 8.0) / (powr(1.0 + _1039._m11, 4.0) + 8.0), 0.4545454680919647216796875);
                        float4 _15133;
                        _15133.x = _4355.x;
                        _15133.y = _4355.y;
                        _15133.z = _4355.z;
                        _16578 = _15133;
                    }
                    else
                    {
                        _16578 = _15126;
                    }
                    float4 _15139 = _16578;
                    _15139.w = _4337 * fast::min(1.0 / (1.0 + (_4337 * ((1.0 / fast::clamp(length(((_1014.sample(_1014Smplr, _4246.xy, uint(rint(_4246.z)), level(0.0)).xyz * 2.0) - float3(1.0)) * _4257), 0.0, 1.0)) - 1.0))), 1.0 / (1.0 + (_4337 * ((1.0 / fast::clamp(length(((_1014.sample(_1014Smplr, _4246.xy, uint(rint(_4246.z)), level(fast::max(1.0, _4315.x))).xyz * 2.0) - float3(1.0)) * _4257), 0.0, 1.0)) - 1.0))));
                    _16580 = fast::normalize(float3x3(_3494._m4, _3494._m5, _3494._m3) * (((_4247.xyz * 2.0) - float3(1.0)) * _4257));
                    _16579 = _15139;
                }
                float3 _4414 = powr(fast::max(_16579.xyz, float3(0.0)), float3(2.2000000476837158203125));
                float4 _15141 = _16579;
                _15141.x = _4414.x;
                _15141.y = _4414.y;
                _15141.z = _4414.z;
                float _4422 = fract(sin(dot(_3494._m0, float3(12.98980045318603515625, 78.233001708984375, 45.16400146484375))) * 43758.546875) * 6.28318500518798828125;
                float _4126 = sin(_4422);
                float _4128 = cos(_4422);
                float3 _4537 = fast::normalize(_3494._m1);
                float _4558 = 0.5 * _4537.z;
                float4 _4596 = _1485.sample(_1485Smplr, _3494._m7);
                float4 _4603 = _1485.sample(_1485Smplr, _3494._m7);
                float _4568 = fast::max(0.25, _4596.y) * (1.0 - (_4603.x * _336._m16));
                float3 _16583;
                _16583 = float3(0.0);
                for (int _16582 = 0; _16582 < _336._m27; )
                {
                    float3 _4656 = (_336._m29[_16582]._m1.xyz * _336._m29[_16582]._m1.w) * _336._m13;
                    _16583 += (powr(fast::max(mix(float3(dot(_4656, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _4656, float3(_336._m14)), float3(0.0)), float3(2.2000000476837158203125)) * fast::max(_336._m29[_16582]._m0.z, 0.0));
                    _16582++;
                    continue;
                }
                float3 _4591 = (powr(fast::max((powr(float3(2.0) + _909.sample(_909Smplr, _4537, level(6.0)).xyz, float3(2.0)) * float3(_336._m12)) * _4568, float3(0.0)), float3(2.2000000476837158203125)) * mix(0.5, 1.0, 0.5 + _4558)) + (((_16583 * float3(0.1500000059604644775390625, 0.1599999964237213134765625, 0.0900000035762786865234375)) * powr(fast::max(float3(_4568), float3(0.0)), float3(2.2000000476837158203125))) * (0.5 - _4558));
                float3 _16595;
                float3 _16598;
                if (_336._m23 == 0)
                {
                    int3 _4697 = clamp(int3(floor(((_3494._m0 - _336._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_336._m5._m3.xyz) - int3(1));
                    int _4718 = ((((_4697.z * int(_336._m5._m3.y)) + _4697.y) * int(_336._m5._m3.x)) + _4697.x) * 2;
                    int _4724 = _4718 + 1;
                    float3 _16596;
                    float3 _16599;
                    _16599 = float3(0.0);
                    _16596 = float3(0.0);
                    float3 _17207;
                    float3 _17208;
                    for (int _16584 = 0; _16584 < _1396._m0[_4724]; _16599 = _17208, _16596 = _17207, _16584++)
                    {
                        int _4467 = _1396._m0[_4718] + _16584;
                        do
                        {
                            float3 _4761 = _2859._m1[_1413._m0[_4467]]._m0.xyz - _3494._m0;
                            float _4770 = fast::clamp(1.0 - (length(_4761) / _2859._m1[_1413._m0[_4467]]._m0.w), 0.0, 1.0);
                            if (_4770 <= 0.0)
                            {
                                _17208 = _16599;
                                _17207 = _16596;
                                break;
                            }
                            float3 _4784 = fast::normalize(_336._m2 * float4(_4761, 0.0)).xyz;
                            float _4799 = dot(_4784, _16580);
                            float _17055;
                            if ((((_1039._m7 & 112) != int(0u)) || ((_1039._m7 & 8) != int(0u))) || (_1039._m14 != 0))
                            {
                                _17055 = abs(_4799);
                            }
                            else
                            {
                                _17055 = fast::max(0.0, _4799);
                            }
                            if ((_4770 * _17055) <= 0.0)
                            {
                                _17208 = _16599;
                                _17207 = _16596;
                                break;
                            }
                            float3 _4871 = (_2859._m1[_1413._m0[_4467]]._m1.xyz * _2859._m1[_1413._m0[_4467]]._m1.w) * _336._m13;
                            float3 _4884 = powr(fast::max(mix(float3(dot(_4871, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _4871, float3(_336._m14)) * _4770, float3(0.0)), float3(2.2000000476837158203125));
                            float _17113;
                            do
                            {
                                if (_2859._m1[_1413._m0[_4467]]._m2.x < 0.0)
                                {
                                    _17113 = 1.0;
                                    break;
                                }
                                float2 _4947 = float2(int2(_2207.get_width(), _2207.get_height()));
                                float2 _4954 = _2859._m1[_1413._m0[_4467]]._m2 / _4947;
                                float3 _4964 = _3494._m0 - _2859._m1[_1413._m0[_4467]]._m0.xyz;
                                float _4976 = ((_2859._m1[_1413._m0[_4467]]._m0.w * 3.0) * (length(_4964) / _2859._m1[_1413._m0[_4467]]._m0.w)) * 0.004999999888241291046142578125;
                                float3 _4998 = (_3494._m0 + ((_3494._m1 * _4976) * (1.0 - fast::max(dot(_3494._m1, fast::normalize(-_4964)), 0.0)))) - _2859._m1[_1413._m0[_4467]]._m0.xyz;
                                float _5004 = length(_4998) / _2859._m1[_1413._m0[_4467]]._m0.w;
                                float3 _5135 = abs(_4998);
                                float _5137 = _5135.x;
                                float _5139 = _5135.y;
                                bool _5140 = _5137 >= _5139;
                                bool _5148;
                                if (_5140)
                                {
                                    _5148 = _5137 >= _5135.z;
                                }
                                else
                                {
                                    _5148 = _5140;
                                }
                                int _17058;
                                if (_5148)
                                {
                                    _17058 = (_4998.x > 0.0) ? 0 : 1;
                                }
                                else
                                {
                                    bool _5174 = _5139 >= _5137;
                                    bool _5182;
                                    if (_5174)
                                    {
                                        _5182 = _5139 >= _5135.z;
                                    }
                                    else
                                    {
                                        _5182 = _5174;
                                    }
                                    int _17060;
                                    if (_5182)
                                    {
                                        _17060 = (_4998.y > 0.0) ? 2 : 3;
                                    }
                                    else
                                    {
                                        _17060 = (_4998.z > 0.0) ? 4 : 5;
                                    }
                                    _17058 = _17060;
                                }
                                float3 _17063;
                                float3 _17068;
                                if (_17058 == 0)
                                {
                                    _17068 = float3(0.0, -1.0, 0.0);
                                    _17063 = float3(0.0, 0.0, -1.0);
                                }
                                else
                                {
                                    float3 _17064;
                                    float3 _17069;
                                    if (_17058 == 1)
                                    {
                                        _17069 = float3(0.0, -1.0, 0.0);
                                        _17064 = float3(0.0, 0.0, 1.0);
                                    }
                                    else
                                    {
                                        float3 _17065;
                                        float3 _17070;
                                        if (_17058 == 2)
                                        {
                                            _17070 = float3(0.0, 0.0, 1.0);
                                            _17065 = float3(1.0, 0.0, 0.0);
                                        }
                                        else
                                        {
                                            bool _5246 = _17058 == 3;
                                            float3 _17066;
                                            if (_5246)
                                            {
                                                _17066 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                _17066 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_17058 == 4));
                                            }
                                            _17070 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_5246));
                                            _17065 = _17066;
                                        }
                                        _17069 = _17070;
                                        _17064 = _17065;
                                    }
                                    _17068 = _17069;
                                    _17063 = _17064;
                                }
                                float2 _5016 = float2(0.5) / _4947;
                                float2 _5019 = _4954 + _5016;
                                float2 _5025 = (_4954 + float2(0.03125)) - _5016;
                                float _5032 = _4770 * fast::clamp(1.0 - (_3504 * 0.00048828125), 0.0, 1.0);
                                int _17073;
                                if (_5032 > 0.300000011920928955078125)
                                {
                                    _17073 = 1;
                                }
                                else
                                {
                                    _17073 = (_5032 > 0.100000001490116119384765625) ? 2 : 4;
                                }
                                int _5045 = max(1, (_336._m18 / _17073));
                                float _17075;
                                _17075 = 0.0;
                                float _5119;
                                for (int _17074 = 0; _17074 < _5045; _17075 = _5119, _17074++)
                                {
                                    float3 _5091 = _4998 + (((_17063 * ((_4128 * _2474[_17074].x) - (_4126 * _2474[_17074].y))) - (_17068 * ((_4126 * _2474[_17074].x) + (_4128 * _2474[_17074].y)))) * _4976);
                                    float3 _5263 = abs(_5091);
                                    float _5265 = _5263.x;
                                    float _5267 = _5263.y;
                                    bool _5268 = _5265 >= _5267;
                                    bool _5276;
                                    if (_5268)
                                    {
                                        _5276 = _5265 >= _5263.z;
                                    }
                                    else
                                    {
                                        _5276 = _5268;
                                    }
                                    float _17076;
                                    float _17081;
                                    float _17086;
                                    int _17091;
                                    if (_5276)
                                    {
                                        bool _5282 = _5091.x > 0.0;
                                        float _17077;
                                        if (_5282)
                                        {
                                            _17077 = -_5091.z;
                                        }
                                        else
                                        {
                                            _17077 = _5091.z;
                                        }
                                        _17091 = _5282 ? 0 : 1;
                                        _17086 = _5265;
                                        _17081 = -_5091.y;
                                        _17076 = _17077;
                                    }
                                    else
                                    {
                                        bool _5302 = _5267 >= _5265;
                                        bool _5310;
                                        if (_5302)
                                        {
                                            _5310 = _5267 >= _5263.z;
                                        }
                                        else
                                        {
                                            _5310 = _5302;
                                        }
                                        float _17078;
                                        float _17083;
                                        float _17088;
                                        int _17093;
                                        if (_5310)
                                        {
                                            bool _5316 = _5091.y > 0.0;
                                            float _17084;
                                            if (_5316)
                                            {
                                                _17084 = _5091.z;
                                            }
                                            else
                                            {
                                                _17084 = -_5091.z;
                                            }
                                            _17093 = _5316 ? 2 : 3;
                                            _17088 = _5267;
                                            _17083 = _17084;
                                            _17078 = _5091.x;
                                        }
                                        else
                                        {
                                            bool _5334 = _5091.z > 0.0;
                                            float _17080;
                                            if (_5334)
                                            {
                                                _17080 = _5091.x;
                                            }
                                            else
                                            {
                                                _17080 = -_5091.x;
                                            }
                                            _17093 = _5334 ? 4 : 5;
                                            _17088 = _5263.z;
                                            _17083 = -_5091.y;
                                            _17078 = _17080;
                                        }
                                        _17091 = _17093;
                                        _17086 = _17088;
                                        _17081 = _17083;
                                        _17076 = _17078;
                                    }
                                    float2 _5359 = (float2(_17076, _17081) / float2(2.0 * _17086)) + float2(0.5);
                                    _5359.y = 1.0 - _5359.y;
                                    float3 _5115 = float3(fast::clamp(_4954 + (_5359 * float2(0.03125)), _5019, _5025), _5004);
                                    float _17096;
                                    do
                                    {
                                        if (_17091 == 0)
                                        {
                                            _17096 = _2207.sample_compare(_2207Smplr, _5115.xy, _5004);
                                            break;
                                        }
                                        else
                                        {
                                            if (_17091 == 1)
                                            {
                                                _17096 = _2218.sample_compare(_2218Smplr, _5115.xy, _5004);
                                                break;
                                            }
                                            else
                                            {
                                                if (_17091 == 2)
                                                {
                                                    _17096 = _2229.sample_compare(_2229Smplr, _5115.xy, _5004);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_17091 == 3)
                                                    {
                                                        _17096 = _2240.sample_compare(_2240Smplr, _5115.xy, _5004);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_17091 == 4)
                                                        {
                                                            _17096 = _2251.sample_compare(_2251Smplr, _5115.xy, _5004);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            _17096 = _2258.sample_compare(_2258Smplr, _5115.xy, _5004);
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
                                    _5119 = _17075 + _17096;
                                }
                                _17113 = _17075 / float(_5045);
                                break;
                            } while(false);
                            if (_17113 <= 0.0)
                            {
                                _17208 = _16599;
                                _17207 = _16596;
                                break;
                            }
                            _17208 = _16599 + ((_4884 * _17055) * _17113);
                            _17207 = _16596 + (((_4884 * _17113) * _15141.xyz) * powr(fast::max(0.0, dot(fast::normalize(_4784 + _3499), _16580)), _16579.w));
                            break;
                        } while(false);
                    }
                    _16598 = _16599;
                    _16595 = _16596;
                }
                else
                {
                    _16598 = float3(0.0);
                    _16595 = float3(0.0);
                }
                float3 _16594;
                float3 _16597;
                _16597 = _16598;
                _16594 = _16595;
                spvUnsafeArray<uint4, 4> _4435;
                float3 _17400;
                float3 _17401;
                for (int _16585 = 0; _16585 < _2889._m0; _16597 = _17401, _16594 = _17400, _16585++)
                {
                    _4435[0] = _2896._m0[0u];
                    _4435[1] = _2896._m0[1u];
                    _4435[2] = _2896._m0[2u];
                    _4435[3] = _2896._m0[3u];
                    if ((_4435[_16585 >> 7][(_16585 >> 5) & 3] & (1u << uint(_16585 & 31))) != 0u)
                    {
                        float3 _17027;
                        float3 _17028;
                        do
                        {
                            float3 _5485 = _2889._m1[_16585]._m0.xyz - _3494._m0;
                            float _5494 = fast::clamp(1.0 - (length(_5485) / _2889._m1[_16585]._m0.w), 0.0, 1.0);
                            if (_5494 <= 0.0)
                            {
                                _17028 = _16597;
                                _17027 = _16594;
                                break;
                            }
                            float3 _5508 = fast::normalize(_336._m2 * float4(_5485, 0.0)).xyz;
                            float _5523 = dot(_5508, _16580);
                            float _16875;
                            if ((((_1039._m7 & 112) != int(0u)) || ((_1039._m7 & 8) != int(0u))) || (_1039._m14 != 0))
                            {
                                _16875 = abs(_5523);
                            }
                            else
                            {
                                _16875 = fast::max(0.0, _5523);
                            }
                            if ((_5494 * _16875) <= 0.0)
                            {
                                _17028 = _16597;
                                _17027 = _16594;
                                break;
                            }
                            float3 _5595 = (_2889._m1[_16585]._m1.xyz * _2889._m1[_16585]._m1.w) * _336._m13;
                            float3 _5608 = powr(fast::max(mix(float3(dot(_5595, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _5595, float3(_336._m14)) * _5494, float3(0.0)), float3(2.2000000476837158203125));
                            float _16933;
                            do
                            {
                                if (_2889._m1[_16585]._m2.x < 0.0)
                                {
                                    _16933 = 1.0;
                                    break;
                                }
                                float2 _5671 = float2(int2(_2207.get_width(), _2207.get_height()));
                                float2 _5678 = _2889._m1[_16585]._m2 / _5671;
                                float3 _5688 = _3494._m0 - _2889._m1[_16585]._m0.xyz;
                                float _5700 = ((_2889._m1[_16585]._m0.w * 3.0) * (length(_5688) / _2889._m1[_16585]._m0.w)) * 0.004999999888241291046142578125;
                                float3 _5722 = (_3494._m0 + ((_3494._m1 * _5700) * (1.0 - fast::max(dot(_3494._m1, fast::normalize(-_5688)), 0.0)))) - _2889._m1[_16585]._m0.xyz;
                                float _5728 = length(_5722) / _2889._m1[_16585]._m0.w;
                                float3 _5859 = abs(_5722);
                                float _5861 = _5859.x;
                                float _5863 = _5859.y;
                                bool _5864 = _5861 >= _5863;
                                bool _5872;
                                if (_5864)
                                {
                                    _5872 = _5861 >= _5859.z;
                                }
                                else
                                {
                                    _5872 = _5864;
                                }
                                int _16878;
                                if (_5872)
                                {
                                    _16878 = (_5722.x > 0.0) ? 0 : 1;
                                }
                                else
                                {
                                    bool _5898 = _5863 >= _5861;
                                    bool _5906;
                                    if (_5898)
                                    {
                                        _5906 = _5863 >= _5859.z;
                                    }
                                    else
                                    {
                                        _5906 = _5898;
                                    }
                                    int _16880;
                                    if (_5906)
                                    {
                                        _16880 = (_5722.y > 0.0) ? 2 : 3;
                                    }
                                    else
                                    {
                                        _16880 = (_5722.z > 0.0) ? 4 : 5;
                                    }
                                    _16878 = _16880;
                                }
                                float3 _16883;
                                float3 _16888;
                                if (_16878 == 0)
                                {
                                    _16888 = float3(0.0, -1.0, 0.0);
                                    _16883 = float3(0.0, 0.0, -1.0);
                                }
                                else
                                {
                                    float3 _16884;
                                    float3 _16889;
                                    if (_16878 == 1)
                                    {
                                        _16889 = float3(0.0, -1.0, 0.0);
                                        _16884 = float3(0.0, 0.0, 1.0);
                                    }
                                    else
                                    {
                                        float3 _16885;
                                        float3 _16890;
                                        if (_16878 == 2)
                                        {
                                            _16890 = float3(0.0, 0.0, 1.0);
                                            _16885 = float3(1.0, 0.0, 0.0);
                                        }
                                        else
                                        {
                                            bool _5970 = _16878 == 3;
                                            float3 _16886;
                                            if (_5970)
                                            {
                                                _16886 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                _16886 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_16878 == 4));
                                            }
                                            _16890 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_5970));
                                            _16885 = _16886;
                                        }
                                        _16889 = _16890;
                                        _16884 = _16885;
                                    }
                                    _16888 = _16889;
                                    _16883 = _16884;
                                }
                                float2 _5740 = float2(0.5) / _5671;
                                float2 _5743 = _5678 + _5740;
                                float2 _5749 = (_5678 + float2(0.03125)) - _5740;
                                float _5756 = _5494 * fast::clamp(1.0 - (_3504 * 0.00048828125), 0.0, 1.0);
                                int _16893;
                                if (_5756 > 0.300000011920928955078125)
                                {
                                    _16893 = 1;
                                }
                                else
                                {
                                    _16893 = (_5756 > 0.100000001490116119384765625) ? 2 : 4;
                                }
                                int _5769 = max(1, (_336._m18 / _16893));
                                float _16895;
                                _16895 = 0.0;
                                float _5843;
                                for (int _16894 = 0; _16894 < _5769; _16895 = _5843, _16894++)
                                {
                                    float3 _5815 = _5722 + (((_16883 * ((_4128 * _2474[_16894].x) - (_4126 * _2474[_16894].y))) - (_16888 * ((_4126 * _2474[_16894].x) + (_4128 * _2474[_16894].y)))) * _5700);
                                    float3 _5987 = abs(_5815);
                                    float _5989 = _5987.x;
                                    float _5991 = _5987.y;
                                    bool _5992 = _5989 >= _5991;
                                    bool _6000;
                                    if (_5992)
                                    {
                                        _6000 = _5989 >= _5987.z;
                                    }
                                    else
                                    {
                                        _6000 = _5992;
                                    }
                                    float _16896;
                                    float _16901;
                                    float _16906;
                                    int _16911;
                                    if (_6000)
                                    {
                                        bool _6006 = _5815.x > 0.0;
                                        float _16897;
                                        if (_6006)
                                        {
                                            _16897 = -_5815.z;
                                        }
                                        else
                                        {
                                            _16897 = _5815.z;
                                        }
                                        _16911 = _6006 ? 0 : 1;
                                        _16906 = _5989;
                                        _16901 = -_5815.y;
                                        _16896 = _16897;
                                    }
                                    else
                                    {
                                        bool _6026 = _5991 >= _5989;
                                        bool _6034;
                                        if (_6026)
                                        {
                                            _6034 = _5991 >= _5987.z;
                                        }
                                        else
                                        {
                                            _6034 = _6026;
                                        }
                                        float _16898;
                                        float _16903;
                                        float _16908;
                                        int _16913;
                                        if (_6034)
                                        {
                                            bool _6040 = _5815.y > 0.0;
                                            float _16904;
                                            if (_6040)
                                            {
                                                _16904 = _5815.z;
                                            }
                                            else
                                            {
                                                _16904 = -_5815.z;
                                            }
                                            _16913 = _6040 ? 2 : 3;
                                            _16908 = _5991;
                                            _16903 = _16904;
                                            _16898 = _5815.x;
                                        }
                                        else
                                        {
                                            bool _6058 = _5815.z > 0.0;
                                            float _16900;
                                            if (_6058)
                                            {
                                                _16900 = _5815.x;
                                            }
                                            else
                                            {
                                                _16900 = -_5815.x;
                                            }
                                            _16913 = _6058 ? 4 : 5;
                                            _16908 = _5987.z;
                                            _16903 = -_5815.y;
                                            _16898 = _16900;
                                        }
                                        _16911 = _16913;
                                        _16906 = _16908;
                                        _16901 = _16903;
                                        _16896 = _16898;
                                    }
                                    float2 _6083 = (float2(_16896, _16901) / float2(2.0 * _16906)) + float2(0.5);
                                    _6083.y = 1.0 - _6083.y;
                                    float3 _5839 = float3(fast::clamp(_5678 + (_6083 * float2(0.03125)), _5743, _5749), _5728);
                                    float _16916;
                                    do
                                    {
                                        if (_16911 == 0)
                                        {
                                            _16916 = _2207.sample_compare(_2207Smplr, _5839.xy, _5728);
                                            break;
                                        }
                                        else
                                        {
                                            if (_16911 == 1)
                                            {
                                                _16916 = _2218.sample_compare(_2218Smplr, _5839.xy, _5728);
                                                break;
                                            }
                                            else
                                            {
                                                if (_16911 == 2)
                                                {
                                                    _16916 = _2229.sample_compare(_2229Smplr, _5839.xy, _5728);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_16911 == 3)
                                                    {
                                                        _16916 = _2240.sample_compare(_2240Smplr, _5839.xy, _5728);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_16911 == 4)
                                                        {
                                                            _16916 = _2251.sample_compare(_2251Smplr, _5839.xy, _5728);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            _16916 = _2258.sample_compare(_2258Smplr, _5839.xy, _5728);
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
                                    _5843 = _16895 + _16916;
                                }
                                _16933 = _16895 / float(_5769);
                                break;
                            } while(false);
                            if (_16933 <= 0.0)
                            {
                                _17028 = _16597;
                                _17027 = _16594;
                                break;
                            }
                            _17028 = _16597 + ((_5608 * _16875) * _16933);
                            _17027 = _16594 + (((_5608 * _16933) * _15141.xyz) * powr(fast::max(0.0, dot(fast::normalize(_5508 + _3499), _16580)), _16579.w));
                            break;
                        } while(false);
                        _17401 = _17028;
                        _17400 = _17027;
                    }
                    else
                    {
                        _17401 = _16597;
                        _17400 = _16594;
                    }
                }
                float3 _16648;
                do
                {
                    float4 _6259 = _1470.sample(_1470Smplr, _3494._m7);
                    float3 _6267 = ((_6259.xyz * 2.0) - float3(1.0)) * _336._m15;
                    float _6185 = length(_6267);
                    if (_6185 == 0.0)
                    {
                        _16648 = _16597;
                        break;
                    }
                    float _6211 = _6185 * ((dot(_3494._m3, fast::normalize(float3x3(_336._m2[0].xyz, _336._m2[1].xyz, _336._m2[2].xyz) * _6267)) < (-0.25)) ? 0.25 : 1.0);
                    if (_6211 == 0.0)
                    {
                        _16648 = _16597;
                        break;
                    }
                    float3 _6227 = (_3494._m0 * 0.0500000007450580596923828125) + float3(float(_336._m11) * 0.0005000000237487256526947021484375);
                    float3 _6282 = floor(_6227);
                    float3 _6285 = _6227 - _6282;
                    float3 _6293 = (_6285 * _6285) * (float3(3.0) - (_6285 * 2.0));
                    float3 _6367 = fract(_6282 * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6376 = _6367 + float3(dot(_6367, _6367.yxz + float3(19.1900005340576171875)));
                    float _6378 = _6376.x;
                    float _6380 = _6376.y;
                    float _6383 = _6376.z;
                    float3 _6410 = fract((_6282 + float3(1.0, 0.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6419 = _6410 + float3(dot(_6410, _6410.yxz + float3(19.1900005340576171875)));
                    float _6421 = _6419.x;
                    float _6423 = _6419.y;
                    float _6426 = _6419.z;
                    float _6307 = _6293.x;
                    float3 _6453 = fract((_6282 + float3(0.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6462 = _6453 + float3(dot(_6453, _6453.yxz + float3(19.1900005340576171875)));
                    float _6464 = _6462.x;
                    float _6466 = _6462.y;
                    float _6469 = _6462.z;
                    float3 _6496 = fract((_6282 + float3(1.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6505 = _6496 + float3(dot(_6496, _6496.yxz + float3(19.1900005340576171875)));
                    float _6507 = _6505.x;
                    float _6509 = _6505.y;
                    float _6512 = _6505.z;
                    float _6325 = _6293.z;
                    float3 _6539 = fract((_6282 + float3(0.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6548 = _6539 + float3(dot(_6539, _6539.yxz + float3(19.1900005340576171875)));
                    float _6550 = _6548.x;
                    float _6552 = _6548.y;
                    float _6555 = _6548.z;
                    float3 _6582 = fract((_6282 + float3(1.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6591 = _6582 + float3(dot(_6582, _6582.yxz + float3(19.1900005340576171875)));
                    float _6593 = _6591.x;
                    float _6595 = _6591.y;
                    float _6598 = _6591.z;
                    float3 _6625 = fract((_6282 + float3(0.0, 1.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6634 = _6625 + float3(dot(_6625, _6625.yxz + float3(19.1900005340576171875)));
                    float _6636 = _6634.x;
                    float _6638 = _6634.y;
                    float _6641 = _6634.z;
                    float3 _6668 = fract((_6282 + float3(1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6677 = _6668 + float3(dot(_6668, _6668.yxz + float3(19.1900005340576171875)));
                    float _6679 = _6677.x;
                    float _6681 = _6677.y;
                    float _6684 = _6677.z;
                    float _6362 = mix(mix(mix(dot(_6285, float3(-1.0) + (fract(float3((_6378 + _6380) * _6383, (_6378 + _6383) * _6380, (_6380 + _6383) * _6378)) * 2.0)), dot(_6285 - float3(1.0, 0.0, 0.0), float3(-1.0) + (fract(float3((_6421 + _6423) * _6426, (_6421 + _6426) * _6423, (_6423 + _6426) * _6421)) * 2.0)), _6307), mix(dot(_6285 - float3(0.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_6464 + _6466) * _6469, (_6464 + _6469) * _6466, (_6466 + _6469) * _6464)) * 2.0)), dot(_6285 - float3(1.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_6507 + _6509) * _6512, (_6507 + _6512) * _6509, (_6509 + _6512) * _6507)) * 2.0)), _6307), _6325), mix(mix(dot(_6285 - float3(0.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_6550 + _6552) * _6555, (_6550 + _6555) * _6552, (_6552 + _6555) * _6550)) * 2.0)), dot(_6285 - float3(1.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_6593 + _6595) * _6598, (_6593 + _6598) * _6595, (_6595 + _6598) * _6593)) * 2.0)), _6307), mix(dot(_6285 - float3(0.0, 1.0, 1.0), float3(-1.0) + (fract(float3((_6636 + _6638) * _6641, (_6636 + _6641) * _6638, (_6638 + _6641) * _6636)) * 2.0)), dot(_6285 - float3(1.0), float3(-1.0) + (fract(float3((_6679 + _6681) * _6684, (_6679 + _6684) * _6681, (_6681 + _6684) * _6679)) * 2.0)), _6307), _6325), _6293.y);
                    _16648 = _16597 + fast::max(float3(0.0), ((_4591 + _16597) * _6211) * fast::clamp(powr(1.019999980926513671875 - abs(_6362), 5.0), 0.0, 1.0));
                    break;
                } while(false);
                bool _6729 = (_1039._m7 & 112) != int(0u);
                bool _6733 = (_1039._m7 & 8) != int(0u);
                bool _6736 = _1039._m14 != 0;
                float3 _16650;
                float3 _16651;
                _16651 = _16648;
                _16650 = _16594;
                float3 _17414;
                float3 _17415;
                float _17560;
                float _16789;
                for (int _16649 = 0; _16649 < _336._m27; _16789 = _17560, _16651 = _17415, _16650 = _17414, _16649++)
                {
                    float3 _6756 = fast::normalize(_336._m2 * float4(_336._m29[_16649]._m0.xyz, 0.0)).xyz;
                    float _6760 = dot(_6756, _16580);
                    float _16757;
                    if ((_6729 || _6733) || _6736)
                    {
                        _16757 = abs(_6760);
                    }
                    else
                    {
                        _16757 = fast::max(0.0, _6760);
                    }
                    if (_16757 <= 0.0)
                    {
                        _17560 = _16789;
                        _17415 = _16651;
                        _17414 = _16650;
                        continue;
                    }
                    float _16804;
                    if (_336._m29[_16649]._m5 > 0.0)
                    {
                        float _6875 = mix(1.0, _1662.sample(_1662Smplr, (((_3494._m0.xy + (_336._m41.xy * (_336._m41.z - _3494._m0.z))) - _336._m40.xy) * _336._m40.zw), level(0.0)).x, _336._m29[_16649]._m5 * fast::clamp(1.0 - ((_3494._m0.z - _336._m41.z) * _336._m41.w), 0.0, 1.0));
                        if (_6875 <= 0.0)
                        {
                            _17560 = _16789;
                            _17415 = _16651;
                            _17414 = _16650;
                            continue;
                        }
                        _16804 = _6875;
                    }
                    else
                    {
                        _16804 = 1.0;
                    }
                    float _16784;
                    do
                    {
                        if (_336._m29[_16649]._m3 == 0)
                        {
                            _16784 = 1.0;
                            break;
                        }
                        float2 _6927 = float2(1.0) / float2(int3(_1777.get_width(), _1777.get_height(), _1777.get_array_size()).xy);
                        bool _16776;
                        float _16785;
                        int _16760 = 0;
                        for (;;)
                        {
                            if (_16760 < _336._m29[_16649]._m3)
                            {
                                int _7010 = _16760 / 4;
                                int _7012 = spvSMod(_16760, 4);
                                float4 _7028 = _336._m29[_16649]._m7[_16760] * float4(_3494._m0 + (_4537 * _336._m29[_16649]._m2[_7010][_7012]), 1.0);
                                float _7031 = _7028.x * 0.5;
                                float _7032 = _7031 + 0.5;
                                float _7035 = _7028.y * 0.5;
                                float _7036 = 0.5 - _7035;
                                float _7038 = _7028.z;
                                float3 _7039 = float3(_7032, _7036, _7038);
                                float _7055 = _6927.x * 2.0;
                                float _7056 = fast::min(fast::min(_7032, _7036), fast::min(0.5 - _7031, _7035 + 0.5)) - _7055;
                                if ((isunordered(_7056, 0.0) || _7056 < 0.0))
                                {
                                    _16760++;
                                    continue;
                                }
                                float _7104 = float(_336._m29[_16649]._m4 + _16760);
                                int _16761;
                                float _16762;
                                _16762 = 0.0;
                                _16761 = -1;
                                float _16783;
                                for (; _16761 <= 1; _16762 = _16783, _16761++)
                                {
                                    _16783 = _16762;
                                    for (int _16781 = -1; _16781 <= 1; )
                                    {
                                        float4 _7131 = float4(_7039.xy + (float2(float(_16761), float(_16781)) * _6927), _7104, _7038);
                                        _16783 += _1777.sample_compare(_1777Smplr, _7131.xy, uint(rint(_7131.z)), _7038);
                                        _16781++;
                                        continue;
                                    }
                                }
                                float _7145 = _16762 * 0.111111111938953399658203125;
                                int _7076 = _16760 + 1;
                                bool _7082 = _336._m29[_16649]._m6 > 0.0;
                                float _16763;
                                if ((_7076 == _336._m29[_16649]._m3) && _7082)
                                {
                                    _16763 = mix(1.0, _7145, fast::clamp(_7056 / _336._m29[_16649]._m6, 0.0, 1.0));
                                }
                                else
                                {
                                    _16763 = _7145;
                                }
                                float _6952 = _7056 * 10.0;
                                bool _6954 = _6952 < 1.0;
                                bool _6961;
                                if (_6954)
                                {
                                    _6961 = _7076 < _336._m29[_16649]._m3;
                                }
                                else
                                {
                                    _6961 = _6954;
                                }
                                float _16773;
                                if (_6961)
                                {
                                    float4 _7170 = _336._m29[_16649]._m7[_7076] * float4(_3494._m0 + (_4537 * _336._m29[_16649]._m2[_7076 / 4][spvSMod(_7076, 4)]), 1.0);
                                    float _7173 = _7170.x * 0.5;
                                    float _7174 = _7173 + 0.5;
                                    float _7177 = _7170.y * 0.5;
                                    float _7178 = 0.5 - _7177;
                                    float _7180 = _7170.z;
                                    float3 _7181 = float3(_7174, _7178, _7180);
                                    float _7198 = fast::min(fast::min(_7174, _7178), fast::min(0.5 - _7173, _7177 + 0.5)) - _7055;
                                    float _16774;
                                    if (_7198 >= 0.0)
                                    {
                                        float _7246 = float(_336._m29[_16649]._m4 + _7076);
                                        int _16768;
                                        float _16769;
                                        _16769 = 0.0;
                                        _16768 = -1;
                                        float _16780;
                                        for (; _16768 <= 1; _16769 = _16780, _16768++)
                                        {
                                            _16780 = _16769;
                                            for (int _16778 = -1; _16778 <= 1; )
                                            {
                                                float4 _7273 = float4(_7181.xy + (float2(float(_16768), float(_16778)) * _6927), _7246, _7180);
                                                _16780 += _1777.sample_compare(_1777Smplr, _7273.xy, uint(rint(_7273.z)), _7180);
                                                _16778++;
                                                continue;
                                            }
                                        }
                                        float _7287 = _16769 * 0.111111111938953399658203125;
                                        float _16770;
                                        if (((_16760 + 2) == _336._m29[_16649]._m3) && _7082)
                                        {
                                            _16770 = mix(1.0, _7287, fast::clamp(_7198 / _336._m29[_16649]._m6, 0.0, 1.0));
                                        }
                                        else
                                        {
                                            _16770 = _7287;
                                        }
                                        _16774 = mix(_16770, _16763, _6952);
                                    }
                                    else
                                    {
                                        float _16775;
                                        if (_7082)
                                        {
                                            _16775 = mix(1.0, _16763, _6952);
                                        }
                                        else
                                        {
                                            _16775 = _16763;
                                        }
                                        _16774 = _16775;
                                    }
                                    _16773 = _16774;
                                }
                                else
                                {
                                    _16773 = _16763;
                                }
                                _16785 = _16773;
                                _16776 = true;
                                break;
                            }
                            else
                            {
                                _16785 = _16789;
                                _16776 = false;
                                break;
                            }
                        }
                        if (_16776)
                        {
                            _16784 = _16785;
                            break;
                        }
                        _16784 = 1.0;
                        break;
                    } while(false);
                    float _6802 = _16804 * _16784;
                    if (_6802 <= 0.0)
                    {
                        _17560 = _16784;
                        _17415 = _16651;
                        _17414 = _16650;
                        continue;
                    }
                    float3 _7307 = (_336._m29[_16649]._m1.xyz * _336._m29[_16649]._m1.w) * _336._m13;
                    float3 _7320 = powr(fast::max(mix(float3(dot(_7307, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _7307, float3(_336._m14)), float3(0.0)), float3(2.2000000476837158203125));
                    _17560 = _16784;
                    _17415 = _16651 + ((_7320 * _16757) * _6802);
                    _17414 = _16650 + (((_7320 * _6802) * _15141.xyz) * powr(fast::max(0.0, dot(fast::normalize(_6756 + _3499), _16580)), _16579.w));
                }
                _16677 = _16580;
                _16673 = _15141;
                _16658 = _16650;
                _16653 = _16651;
                _16652 = _4591;
            }
            else
            {
                _16677 = _15735;
                _16673 = _15760;
                _16658 = float3(0.0);
                _16653 = float3(0.0);
                _16652 = float3(0.0);
            }
            float3 _16667;
            float3 _16668;
            float3 _16669;
            if (_4114 > 0.0)
            {
                float3 _4152 = float3(_4114);
                bool _7372;
                if (_3514)
                {
                    _7372 = (_1039._m7 & 120) == 0;
                }
                else
                {
                    _7372 = _3514;
                }
                float3 _7375 = fast::normalize(_3494._m1);
                float3 _16655;
                _16655 = float3(0.0);
                float3 _17416;
                for (int _16654 = 0; _16654 < _336._m27; _16655 = _17416, _16654++)
                {
                    float _7388 = dot(_336._m29[_16654]._m0.xyz, _7375);
                    float _16735;
                    if (_7372)
                    {
                        _16735 = fast::max(0.0, _7388);
                    }
                    else
                    {
                        _16735 = abs(_7388);
                    }
                    if (_16735 <= 0.0)
                    {
                        _17416 = _16655;
                        continue;
                    }
                    float _16737;
                    if (_336._m29[_16654]._m5 > 0.0)
                    {
                        _16737 = mix(1.0, _1662.sample(_1662Smplr, (((_3494._m0.xy + (_336._m41.xy * (_336._m41.z - _3494._m0.z))) - _336._m40.xy) * _336._m40.zw), level(0.0)).x, _336._m29[_16654]._m5 * fast::clamp(1.0 - ((_3494._m0.z - _336._m41.z) * _336._m41.w), 0.0, 1.0));
                    }
                    else
                    {
                        _16737 = 1.0;
                    }
                    float _16750;
                    if (_16737 > 0.0)
                    {
                        float _16740;
                        do
                        {
                            int _7504 = _336._m29[_16654]._m3 - 1;
                            if (_7504 < 0)
                            {
                                _16740 = 1.0;
                                break;
                            }
                            float4 _7585 = _336._m29[_16654]._m7[_7504] * float4(_3494._m0 + (_7375 * _336._m29[_16654]._m2[_7504 / 4][spvSMod(_7504, 4)]), 1.0);
                            float _7588 = _7585.x * 0.5;
                            float _7589 = _7588 + 0.5;
                            float _7592 = _7585.y * 0.5;
                            float _7593 = 0.5 - _7592;
                            float _7595 = _7585.z;
                            float _7613 = fast::min(fast::min(_7589, _7593), fast::min(0.5 - _7588, _7592 + 0.5)) - ((float2(1.0) / float2(int3(_1777.get_width(), _1777.get_height(), _1777.get_array_size()).xy)).x * 2.0);
                            if ((isunordered(_7613, 0.0) || _7613 < 0.0))
                            {
                                _16740 = 1.0;
                                break;
                            }
                            float4 _7540 = float4(_7589, _7593, float(_336._m29[_16654]._m4 + _7504), _7595);
                            float _7542 = _1777.sample_compare(_1777Smplr, _7540.xy, uint(rint(_7540.z)), _7595);
                            float _16739;
                            if (_336._m29[_16654]._m6 > 0.0)
                            {
                                _16739 = mix(1.0, _7542, fast::clamp(_7613 / _336._m29[_16654]._m6, 0.0, 1.0));
                            }
                            else
                            {
                                _16739 = _7542;
                            }
                            _16740 = _16739;
                            break;
                        } while(false);
                        _16750 = _16737 * _16740;
                    }
                    else
                    {
                        _16750 = _16737;
                    }
                    float3 _7635 = (_336._m29[_16654]._m1.xyz * _336._m29[_16654]._m1.w) * _336._m13;
                    _17416 = _16655 + ((powr(fast::max(mix(float3(dot(_7635, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _7635, float3(_336._m14)), float3(0.0)), float3(2.2000000476837158203125)) * _16735) * _16750);
                }
                _16669 = mix(_16652, _3494._m9, _4152);
                _16668 = mix(_16653, _3494._m10 + _16655, _4152);
                _16667 = _16658 * (1.0 - _4114);
            }
            else
            {
                _16669 = _16652;
                _16668 = _16653;
                _16667 = _16658;
            }
            float _4092 = 1.0 - (in.m_3436 * _336._m16);
            float4 _3649 = out.m_3488;
            float3 _7669 = powr(fast::max((powr(fast::max(_3649.xyz, float3(0.0)), float3(2.2000000476837158203125)) * ((_16669 * _4092) + _16668)) + _16667, float3(0.0)), float3(0.4545454680919647216796875));
            out.m_3488.x = _7669.x;
            out.m_3488.y = _7669.y;
            out.m_3488.z = _7669.z;
            if ((_1039._m7 & 65536) != int(0u))
            {
                float3 _16720;
                do
                {
                    float _7700 = 1.0 - _4114;
                    if (_7700 <= 0.0)
                    {
                        _16720 = out.m_3488.xyz;
                        break;
                    }
                    float3 _7711 = float3(_3494._m6, 2.0);
                    float4 _7712 = _1014.sample(_1014Smplr, _7711.xy, uint(rint(_7711.z)));
                    float3x3 _7725 = transpose(float3x3(_336._m2[0].xyz, _336._m2[1].xyz, _336._m2[2].xyz));
                    float3 _7732 = _7725 * reflect(-_3499, _16677);
                    float _7814 = _7732.z;
                    float _7840 = fast::max(dot(_7732, _336._m31.xyz), 0.0);
                    float _7844 = 1.0 - abs(_7814);
                    float _16717;
                    do
                    {
                        if (_336._m7.z <= 0.0)
                        {
                            _16717 = 0.0;
                            break;
                        }
                        float3 _7899 = fast::normalize(_7732);
                        float _7901 = _7899.z;
                        float _16716;
                        if (_7901 > 0.0)
                        {
                            float3 _7965 = -(_7725 * _336._m2[3].xyz);
                            float _7905 = _7965.z;
                            _16716 = fast::clamp((fast::max(_336._m35 - _7905, 0.0) + (_336._m37 * exp((-fast::max(fast::max(_7905, _336._m35) - _336._m35, 0.0)) / _336._m37))) / (_7901 * _336._m7.y), 0.0, 1.0);
                        }
                        else
                        {
                            _16716 = 1.0;
                        }
                        _16717 = ((_336._m6.w * _336._m34) * (1.0 - smoothstep(0.0, _336._m7.z, _7901))) * mix(_16716, 1.0, _336._m36);
                        break;
                    } while(false);
                    float3 _16719;
                    _16719 = float3(0.0);
                    for (int _16718 = 0; _16718 < _336._m27; )
                    {
                        float3 _8029 = (_336._m29[_16718]._m1.xyz * _336._m29[_16718]._m1.w) * _336._m13;
                        _16719 += (powr(fast::max(mix(float3(dot(_8029, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _8029, float3(_336._m14)), float3(0.0)), float3(2.2000000476837158203125)) * fast::max(_336._m29[_16718]._m0.z, 0.0));
                        _16718++;
                        continue;
                    }
                    float3 _7749 = mix(_16719 * float3(0.1500000059604644775390625, 0.1599999964237213134765625, 0.0900000035762786865234375), powr(fast::max(mix((_909.sample(_909Smplr, float3(-_7732.x, _7732.y, _7814), level(fast::clamp(7.0 - log2(_16673.w + 1.0), 0.0, 6.0))).xyz * _336._m30.xyz) + (_336._m33.xyz * ((((((_7840 * _7840) * _7840) * _7840) * _7844) * _7844) + (0.5 * powr(_7840, 64.0)))), _336._m6.xyz, float3(fast::max(_16717, _336._m6.w * _336._m30.w))), float3(0.0)), float3(2.2000000476837158203125)), float3(smoothstep(-0.100000001490116119384765625, 0.100000001490116119384765625, _7814)));
                    float _7762 = 1.0 - fast::clamp(dot(_16677, _3499), 0.0, 1.0);
                    float _7765 = _7762 * _7762;
                    float3 _7770 = fast::clamp(powr(fast::max(_7712.xyz, float3(0.0)), float3(2.2000000476837158203125)) * 2.0, float3(0.0), float3(1.0));
                    _16720 = powr(fast::max(powr(fast::max(out.m_3488.xyz, float3(0.0)), float3(2.2000000476837158203125)) + (((((_7770 + ((float3(1.0) - _7770) * ((_7765 * _7765) * _7762))) * mix(float3(dot(_7749, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _7749, float3(0.1500000059604644775390625))) * powr(_7712.w, 4.0)) * _4092) * _7700), float3(0.0)), float3(0.4545454680919647216796875));
                    break;
                } while(false);
                out.m_3488.x = _16720.x;
                out.m_3488.y = _16720.y;
                out.m_3488.z = _16720.z;
            }
            float4 _3682 = out.m_3488;
            float _8065 = _336._m6.w * _336._m34;
            float3 _8139 = transpose(float3x3(_336._m2[0].xyz, _336._m2[1].xyz, _336._m2[2].xyz)) * _336._m2[3].xyz;
            float3 _8140 = -_8139;
            float _8092 = _8140.z;
            float _8096 = fast::min(_8092, _3494._m0.z);
            float _8100 = fast::max(_8092, _3494._m0.z);
            float _8103 = _8100 - _8096;
            float _16726;
            if (_8103 > 1.0)
            {
                _16726 = ((fast::min(_8100, _336._m35) - fast::min(_8096, _336._m35)) + (_336._m37 * (exp((-fast::max(fast::max(_8096, _336._m35) - _336._m35, 0.0)) / _336._m37) - exp((-fast::max(fast::max(_8100, _336._m35) - _336._m35, 0.0)) / _336._m37)))) / _8103;
            }
            else
            {
                _16726 = exp((-fast::max((0.5 * (_8096 + _8100)) - _336._m35, 0.0)) / _336._m37);
            }
            float3 _3695 = mix(_3682.xyz, _336._m6.xyz, float3(_8065 * smoothstep(_336._m7.x, fast::max(_336._m7.y, _336._m7.x + 1.0), _3504 * mix(_16726, 1.0, _336._m36))));
            out.m_3488.x = _3695.x;
            out.m_3488.y = _3695.y;
            out.m_3488.z = _3695.z;
            float _16731;
            do
            {
                if (_336._m6.w <= 0.0)
                {
                    _16731 = 0.0;
                    break;
                }
                float _16727;
                do
                {
                    if (_336._m28.y <= 0.0)
                    {
                        _16727 = 0.0;
                        break;
                    }
                    _16727 = smoothstep(_336._m28.x, fast::max(_336._m28.y, _336._m28.x + 1.0), distance(_8140, _3494._m0));
                    break;
                } while(false);
                float _16730;
                do
                {
                    if (_336._m7.w <= 0.0)
                    {
                        _16730 = 0.0;
                        break;
                    }
                    float _16729;
                    _16729 = 0.0;
                    for (int _16728 = 0; _16728 < 16; )
                    {
                        float2 _8307 = mix(_8140.xy, _3494._m0.xy, float2((float(_16728) + 0.5) * 0.0625));
                        float2 _8318 = fast::min(_8307 - _336._m8.xy, _336._m8.zw - _8307);
                        _16729 += (1.0 - smoothstep(0.0, _336._m7.w, fast::min(_8318.x, _8318.y)));
                        _16728++;
                        continue;
                    }
                    _16730 = 1.0 - exp(-(((_16729 * 0.375) * distance(_8140.xy, _3494._m0.xy)) / _336._m7.w));
                    break;
                } while(false);
                _16731 = _336._m6.w * fast::max(_16727, _16730);
                break;
            } while(false);
            if (_16731 > 0.0)
            {
                float4 _3711 = out.m_3488;
                float3 _8358 = fast::normalize(_3494._m0 + _8139);
                float4 _8392 = _909.sample(_909Smplr, float3(-_8358.x, _8358.yz));
                float _8415 = fast::max(dot(_8358, _336._m31.xyz), 0.0);
                float _8419 = 1.0 - abs(_8358.z);
                float _16733;
                do
                {
                    if (_336._m7.z <= 0.0)
                    {
                        _16733 = 0.0;
                        break;
                    }
                    float3 _8474 = fast::normalize(_8358);
                    float _8476 = _8474.z;
                    float _16732;
                    if (_8476 > 0.0)
                    {
                        _16732 = fast::clamp((fast::max(_336._m35 - _8092, 0.0) + (_336._m37 * exp((-fast::max(fast::max(_8092, _336._m35) - _336._m35, 0.0)) / _336._m37))) / (_8476 * _336._m7.y), 0.0, 1.0);
                    }
                    else
                    {
                        _16732 = 1.0;
                    }
                    _16733 = (_8065 * (1.0 - smoothstep(0.0, _336._m7.z, _8476))) * mix(_16732, 1.0, _336._m36);
                    break;
                } while(false);
                float3 _3719 = mix(_3711.xyz, mix((_8392.xyz * _336._m30.xyz) + (_336._m33.xyz * ((((((_8415 * _8415) * _8415) * _8415) * _8419) * _8419) + (0.5 * powr(_8415, 64.0)))), _336._m6.xyz, float3(fast::max(_16733, _336._m6.w * _336._m30.w))), float3(_16731));
                out.m_3488.x = _3719.x;
                out.m_3488.y = _3719.y;
                out.m_3488.z = _3719.z;
            }
        }
        else
        {
            float4 _15708;
            if ((_1039._m14 & 33554432) == 33554432)
            {
                float3 _8606 = transpose(float3x3(_336._m2[0].xyz, _336._m2[1].xyz, _336._m2[2].xyz)) * _336._m2[3].xyz;
                float3 _8607 = -_8606;
                float3 _8562 = fast::normalize(_3494._m0 + _8606);
                float3 _8567 = faceforward(fast::normalize(_3494._m1), _8562, _3494._m1);
                float _8572 = fast::clamp(1.0 + dot(_8567, _8562), 0.0, 1.0);
                float3 _8575 = reflect(_8562, _8567);
                float4 _8623 = _909.sample(_909Smplr, float3(-_8575.x, _8575.yz));
                float _8646 = fast::max(dot(_8575, _336._m31.xyz), 0.0);
                float _8650 = 1.0 - abs(_8575.z);
                float _15707;
                do
                {
                    if (_336._m7.z <= 0.0)
                    {
                        _15707 = 0.0;
                        break;
                    }
                    float3 _8705 = fast::normalize(_8575);
                    float _8707 = _8705.z;
                    float _15706;
                    if (_8707 > 0.0)
                    {
                        float _8711 = _8607.z;
                        _15706 = fast::clamp((fast::max(_336._m35 - _8711, 0.0) + (_336._m37 * exp((-fast::max(fast::max(_8711, _336._m35) - _336._m35, 0.0)) / _336._m37))) / (_8707 * _336._m7.y), 0.0, 1.0);
                    }
                    else
                    {
                        _15706 = 1.0;
                    }
                    _15707 = ((_336._m6.w * _336._m34) * (1.0 - smoothstep(0.0, _336._m7.z, _8707))) * mix(_15706, 1.0, _336._m36);
                    break;
                } while(false);
                float3 _8634 = mix((_8623.xyz * _336._m30.xyz) + (_336._m33.xyz * ((((((_8646 * _8646) * _8646) * _8646) * _8650) * _8650) + (0.5 * powr(_8646, 64.0)))), _336._m6.xyz, float3(fast::max(_15707, _336._m6.w * _336._m30.w)));
                _15708 = float4(_8634, mix(0.07999999821186065673828125, 1.0, (((_8572 * _8572) * _8572) * _8572) * _8572)) * _3494._m8;
            }
            else
            {
                float4 _15705;
                do
                {
                    if ((_1039._m14 & 2048) == 2048)
                    {
                        _15705 = mix(_1183.sample(_1183Smplr, _3494._m6), _1187.sample(_1187Smplr, _3494._m6), float4(_1039._m21));
                        break;
                    }
                    _15705 = _1183.sample(_1183Smplr, _3494._m6);
                    break;
                } while(false);
                _15708 = _15705 * _3494._m8;
            }
            float4 _15711;
            if (_336._m26 == 2)
            {
                float3 _15709;
                do
                {
                    int3 _8869 = clamp(int3(floor(((_3494._m0 - _336._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_336._m5._m3.xyz) - int3(1));
                    int _8896 = (((((_8869.z * int(_336._m5._m3.y)) + _8869.y) * int(_336._m5._m3.x)) + _8869.x) * 2) + 1;
                    if (_1396._m0[_8896] < 3)
                    {
                        _15709 = float3(0.0, 0.20000000298023223876953125, 1.0);
                        break;
                    }
                    else
                    {
                        if (_1396._m0[_8896] < 6)
                        {
                            _15709 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                            break;
                        }
                        else
                        {
                            if (_1396._m0[_8896] < 9)
                            {
                                _15709 = float3(1.0, 0.60000002384185791015625, 0.0);
                                break;
                            }
                        }
                    }
                    _15709 = float3(1.0, 0.100000001490116119384765625, 0.0);
                    break;
                } while(false);
                float3 _8818 = _15709 * (0.5 + dot(_15708.xyz, float3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625)));
                float4 _15405 = _15708;
                _15405.x = _8818.x;
                _15405.y = _8818.y;
                _15405.z = _8818.z;
                _15711 = _15405;
            }
            else
            {
                _15711 = _15708;
            }
            out.m_3488 = _15711;
            if ((_1039._m14 & 65536) == 65536)
            {
                float _8933 = fast::clamp((_3504 - _336._m17) * 0.0078125, 0.0, 1.0);
                float3 _15913;
                float3 _15914;
                float3 _15919;
                if (_8933 < 1.0)
                {
                    float4 _15840;
                    float3 _15841;
                    if ((_1039._m14 & 131072) == 131072)
                    {
                        _15841 = fast::normalize(_3494._m3);
                        _15840 = float4(_15711.xyz, powr(1.0 + _1039._m11, 4.0));
                    }
                    else
                    {
                        float3 _9065 = float3(_3494._m6, 1.0);
                        float4 _9066 = _1014.sample(_1014Smplr, _9065.xy, uint(rint(_9065.z)));
                        float3 _9076 = float3(_1039._m9, _1039._m9, 1.0);
                        float3 _9101 = float3(_3494._m6, 2.0);
                        float4 _9102 = _1014.sample(_1014Smplr, _9101.xy, uint(rint(_9101.z)));
                        float3 _9107 = _9102.xyz * _1039._m10;
                        float4 _15411;
                        _15411.x = _9107.x;
                        _15411.y = _9107.y;
                        _15411.z = _9107.z;
                        float2 _9134;
                        _9134.x = _1014.calculate_clamped_lod(_1014Smplr, _3494._m6);
                        _9134.y = _1014.calculate_unclamped_lod(_1014Smplr, _3494._m6);
                        float _9156 = powr(1.0 + (_1039._m11 * _9102.w), 4.0);
                        float4 _15839;
                        if ((_1039._m7 & 65536) != int(0u))
                        {
                            float3 _9174 = _15411.xyz * powr((_9156 + 8.0) / (powr(1.0 + _1039._m11, 4.0) + 8.0), 0.4545454680919647216796875);
                            float4 _15418;
                            _15418.x = _9174.x;
                            _15418.y = _9174.y;
                            _15418.z = _9174.z;
                            _15839 = _15418;
                        }
                        else
                        {
                            _15839 = _15411;
                        }
                        float4 _15424 = _15839;
                        _15424.w = _9156 * fast::min(1.0 / (1.0 + (_9156 * ((1.0 / fast::clamp(length(((_1014.sample(_1014Smplr, _9065.xy, uint(rint(_9065.z)), level(0.0)).xyz * 2.0) - float3(1.0)) * _9076), 0.0, 1.0)) - 1.0))), 1.0 / (1.0 + (_9156 * ((1.0 / fast::clamp(length(((_1014.sample(_1014Smplr, _9065.xy, uint(rint(_9065.z)), level(fast::max(1.0, _9134.x))).xyz * 2.0) - float3(1.0)) * _9076), 0.0, 1.0)) - 1.0))));
                        _15841 = fast::normalize(float3x3(_3494._m4, _3494._m5, _3494._m3) * (((_9066.xyz * 2.0) - float3(1.0)) * _9076));
                        _15840 = _15424;
                    }
                    float3 _9233 = powr(fast::max(_15840.xyz, float3(0.0)), float3(2.2000000476837158203125));
                    float4 _15426;
                    _15426.x = _9233.x;
                    _15426.y = _9233.y;
                    _15426.z = _9233.z;
                    float _9241 = fract(sin(dot(_3494._m0, float3(12.98980045318603515625, 78.233001708984375, 45.16400146484375))) * 43758.546875) * 6.28318500518798828125;
                    float _8945 = sin(_9241);
                    float _8947 = cos(_9241);
                    float3 _9356 = fast::normalize(_3494._m1);
                    float _9377 = 0.5 * _9356.z;
                    float4 _9415 = _1485.sample(_1485Smplr, _3494._m7);
                    float4 _9422 = _1485.sample(_1485Smplr, _3494._m7);
                    float _9387 = fast::max(0.25, _9415.y) * (1.0 - (_9422.x * _336._m16));
                    float3 _15844;
                    _15844 = float3(0.0);
                    for (int _15843 = 0; _15843 < _336._m27; )
                    {
                        float3 _9475 = (_336._m29[_15843]._m1.xyz * _336._m29[_15843]._m1.w) * _336._m13;
                        _15844 += (powr(fast::max(mix(float3(dot(_9475, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _9475, float3(_336._m14)), float3(0.0)), float3(2.2000000476837158203125)) * fast::max(_336._m29[_15843]._m0.z, 0.0));
                        _15843++;
                        continue;
                    }
                    float3 _9410 = (powr(fast::max((powr(float3(2.0) + _909.sample(_909Smplr, _9356, level(6.0)).xyz, float3(2.0)) * float3(_336._m12)) * _9387, float3(0.0)), float3(2.2000000476837158203125)) * mix(0.5, 1.0, 0.5 + _9377)) + (((_15844 * float3(0.1500000059604644775390625, 0.1599999964237213134765625, 0.0900000035762786865234375)) * powr(fast::max(float3(_9387), float3(0.0)), float3(2.2000000476837158203125))) * (0.5 - _9377));
                    float3 _15856;
                    float3 _15859;
                    if (_336._m23 == 0)
                    {
                        int3 _9516 = clamp(int3(floor(((_3494._m0 - _336._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_336._m5._m3.xyz) - int3(1));
                        int _9537 = ((((_9516.z * int(_336._m5._m3.y)) + _9516.y) * int(_336._m5._m3.x)) + _9516.x) * 2;
                        int _9543 = _9537 + 1;
                        float3 _15857;
                        float3 _15860;
                        _15860 = float3(0.0);
                        _15857 = float3(0.0);
                        float3 _16479;
                        float3 _16480;
                        for (int _15845 = 0; _15845 < _1396._m0[_9543]; _15860 = _16480, _15857 = _16479, _15845++)
                        {
                            int _9286 = _1396._m0[_9537] + _15845;
                            do
                            {
                                float3 _9580 = _2859._m1[_1413._m0[_9286]]._m0.xyz - _3494._m0;
                                float _9589 = fast::clamp(1.0 - (length(_9580) / _2859._m1[_1413._m0[_9286]]._m0.w), 0.0, 1.0);
                                if (_9589 <= 0.0)
                                {
                                    _16480 = _15860;
                                    _16479 = _15857;
                                    break;
                                }
                                float3 _9603 = fast::normalize(_336._m2 * float4(_9580, 0.0)).xyz;
                                float _9618 = dot(_9603, _15841);
                                float _16327;
                                if ((((_1039._m7 & 112) != int(0u)) || ((_1039._m7 & 8) != int(0u))) || (_1039._m14 != 0))
                                {
                                    _16327 = abs(_9618);
                                }
                                else
                                {
                                    _16327 = fast::max(0.0, _9618);
                                }
                                if ((_9589 * _16327) <= 0.0)
                                {
                                    _16480 = _15860;
                                    _16479 = _15857;
                                    break;
                                }
                                float3 _9690 = (_2859._m1[_1413._m0[_9286]]._m1.xyz * _2859._m1[_1413._m0[_9286]]._m1.w) * _336._m13;
                                float3 _9703 = powr(fast::max(mix(float3(dot(_9690, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _9690, float3(_336._m14)) * _9589, float3(0.0)), float3(2.2000000476837158203125));
                                float _16385;
                                do
                                {
                                    if (_2859._m1[_1413._m0[_9286]]._m2.x < 0.0)
                                    {
                                        _16385 = 1.0;
                                        break;
                                    }
                                    float2 _9766 = float2(int2(_2207.get_width(), _2207.get_height()));
                                    float2 _9773 = _2859._m1[_1413._m0[_9286]]._m2 / _9766;
                                    float3 _9783 = _3494._m0 - _2859._m1[_1413._m0[_9286]]._m0.xyz;
                                    float _9795 = ((_2859._m1[_1413._m0[_9286]]._m0.w * 3.0) * (length(_9783) / _2859._m1[_1413._m0[_9286]]._m0.w)) * 0.004999999888241291046142578125;
                                    float3 _9817 = (_3494._m0 + ((_3494._m1 * _9795) * (1.0 - fast::max(dot(_3494._m1, fast::normalize(-_9783)), 0.0)))) - _2859._m1[_1413._m0[_9286]]._m0.xyz;
                                    float _9823 = length(_9817) / _2859._m1[_1413._m0[_9286]]._m0.w;
                                    float3 _9954 = abs(_9817);
                                    float _9956 = _9954.x;
                                    float _9958 = _9954.y;
                                    bool _9959 = _9956 >= _9958;
                                    bool _9967;
                                    if (_9959)
                                    {
                                        _9967 = _9956 >= _9954.z;
                                    }
                                    else
                                    {
                                        _9967 = _9959;
                                    }
                                    int _16330;
                                    if (_9967)
                                    {
                                        _16330 = (_9817.x > 0.0) ? 0 : 1;
                                    }
                                    else
                                    {
                                        bool _9993 = _9958 >= _9956;
                                        bool _10001;
                                        if (_9993)
                                        {
                                            _10001 = _9958 >= _9954.z;
                                        }
                                        else
                                        {
                                            _10001 = _9993;
                                        }
                                        int _16332;
                                        if (_10001)
                                        {
                                            _16332 = (_9817.y > 0.0) ? 2 : 3;
                                        }
                                        else
                                        {
                                            _16332 = (_9817.z > 0.0) ? 4 : 5;
                                        }
                                        _16330 = _16332;
                                    }
                                    float3 _16335;
                                    float3 _16340;
                                    if (_16330 == 0)
                                    {
                                        _16340 = float3(0.0, -1.0, 0.0);
                                        _16335 = float3(0.0, 0.0, -1.0);
                                    }
                                    else
                                    {
                                        float3 _16336;
                                        float3 _16341;
                                        if (_16330 == 1)
                                        {
                                            _16341 = float3(0.0, -1.0, 0.0);
                                            _16336 = float3(0.0, 0.0, 1.0);
                                        }
                                        else
                                        {
                                            float3 _16337;
                                            float3 _16342;
                                            if (_16330 == 2)
                                            {
                                                _16342 = float3(0.0, 0.0, 1.0);
                                                _16337 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                bool _10065 = _16330 == 3;
                                                float3 _16338;
                                                if (_10065)
                                                {
                                                    _16338 = float3(1.0, 0.0, 0.0);
                                                }
                                                else
                                                {
                                                    _16338 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_16330 == 4));
                                                }
                                                _16342 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_10065));
                                                _16337 = _16338;
                                            }
                                            _16341 = _16342;
                                            _16336 = _16337;
                                        }
                                        _16340 = _16341;
                                        _16335 = _16336;
                                    }
                                    float2 _9835 = float2(0.5) / _9766;
                                    float2 _9838 = _9773 + _9835;
                                    float2 _9844 = (_9773 + float2(0.03125)) - _9835;
                                    float _9851 = _9589 * fast::clamp(1.0 - (_3504 * 0.00048828125), 0.0, 1.0);
                                    int _16345;
                                    if (_9851 > 0.300000011920928955078125)
                                    {
                                        _16345 = 1;
                                    }
                                    else
                                    {
                                        _16345 = (_9851 > 0.100000001490116119384765625) ? 2 : 4;
                                    }
                                    int _9864 = max(1, (_336._m18 / _16345));
                                    float _16347;
                                    _16347 = 0.0;
                                    float _9938;
                                    for (int _16346 = 0; _16346 < _9864; _16347 = _9938, _16346++)
                                    {
                                        float3 _9910 = _9817 + (((_16335 * ((_8947 * _2474[_16346].x) - (_8945 * _2474[_16346].y))) - (_16340 * ((_8945 * _2474[_16346].x) + (_8947 * _2474[_16346].y)))) * _9795);
                                        float3 _10082 = abs(_9910);
                                        float _10084 = _10082.x;
                                        float _10086 = _10082.y;
                                        bool _10087 = _10084 >= _10086;
                                        bool _10095;
                                        if (_10087)
                                        {
                                            _10095 = _10084 >= _10082.z;
                                        }
                                        else
                                        {
                                            _10095 = _10087;
                                        }
                                        float _16348;
                                        float _16353;
                                        float _16358;
                                        int _16363;
                                        if (_10095)
                                        {
                                            bool _10101 = _9910.x > 0.0;
                                            float _16349;
                                            if (_10101)
                                            {
                                                _16349 = -_9910.z;
                                            }
                                            else
                                            {
                                                _16349 = _9910.z;
                                            }
                                            _16363 = _10101 ? 0 : 1;
                                            _16358 = _10084;
                                            _16353 = -_9910.y;
                                            _16348 = _16349;
                                        }
                                        else
                                        {
                                            bool _10121 = _10086 >= _10084;
                                            bool _10129;
                                            if (_10121)
                                            {
                                                _10129 = _10086 >= _10082.z;
                                            }
                                            else
                                            {
                                                _10129 = _10121;
                                            }
                                            float _16350;
                                            float _16355;
                                            float _16360;
                                            int _16365;
                                            if (_10129)
                                            {
                                                bool _10135 = _9910.y > 0.0;
                                                float _16356;
                                                if (_10135)
                                                {
                                                    _16356 = _9910.z;
                                                }
                                                else
                                                {
                                                    _16356 = -_9910.z;
                                                }
                                                _16365 = _10135 ? 2 : 3;
                                                _16360 = _10086;
                                                _16355 = _16356;
                                                _16350 = _9910.x;
                                            }
                                            else
                                            {
                                                bool _10153 = _9910.z > 0.0;
                                                float _16352;
                                                if (_10153)
                                                {
                                                    _16352 = _9910.x;
                                                }
                                                else
                                                {
                                                    _16352 = -_9910.x;
                                                }
                                                _16365 = _10153 ? 4 : 5;
                                                _16360 = _10082.z;
                                                _16355 = -_9910.y;
                                                _16350 = _16352;
                                            }
                                            _16363 = _16365;
                                            _16358 = _16360;
                                            _16353 = _16355;
                                            _16348 = _16350;
                                        }
                                        float2 _10178 = (float2(_16348, _16353) / float2(2.0 * _16358)) + float2(0.5);
                                        _10178.y = 1.0 - _10178.y;
                                        float3 _9934 = float3(fast::clamp(_9773 + (_10178 * float2(0.03125)), _9838, _9844), _9823);
                                        float _16368;
                                        do
                                        {
                                            if (_16363 == 0)
                                            {
                                                _16368 = _2207.sample_compare(_2207Smplr, _9934.xy, _9823);
                                                break;
                                            }
                                            else
                                            {
                                                if (_16363 == 1)
                                                {
                                                    _16368 = _2218.sample_compare(_2218Smplr, _9934.xy, _9823);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_16363 == 2)
                                                    {
                                                        _16368 = _2229.sample_compare(_2229Smplr, _9934.xy, _9823);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_16363 == 3)
                                                        {
                                                            _16368 = _2240.sample_compare(_2240Smplr, _9934.xy, _9823);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            if (_16363 == 4)
                                                            {
                                                                _16368 = _2251.sample_compare(_2251Smplr, _9934.xy, _9823);
                                                                break;
                                                            }
                                                            else
                                                            {
                                                                _16368 = _2258.sample_compare(_2258Smplr, _9934.xy, _9823);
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
                                        _9938 = _16347 + _16368;
                                    }
                                    _16385 = _16347 / float(_9864);
                                    break;
                                } while(false);
                                if (_16385 <= 0.0)
                                {
                                    _16480 = _15860;
                                    _16479 = _15857;
                                    break;
                                }
                                _16480 = _15860 + ((_9703 * _16327) * _16385);
                                _16479 = _15857 + (((_9703 * _16385) * _15426.xyz) * powr(fast::max(0.0, dot(fast::normalize(_9603 + _3499), _15841)), _15840.w));
                                break;
                            } while(false);
                        }
                        _15859 = _15860;
                        _15856 = _15857;
                    }
                    else
                    {
                        _15859 = float3(0.0);
                        _15856 = float3(0.0);
                    }
                    float3 _15855;
                    float3 _15858;
                    _15858 = _15859;
                    _15855 = _15856;
                    spvUnsafeArray<uint4, 4> _9254;
                    float3 _17236;
                    float3 _17237;
                    for (int _15846 = 0; _15846 < _2889._m0; _15858 = _17237, _15855 = _17236, _15846++)
                    {
                        _9254[0] = _2896._m0[0u];
                        _9254[1] = _2896._m0[1u];
                        _9254[2] = _2896._m0[2u];
                        _9254[3] = _2896._m0[3u];
                        if ((_9254[_15846 >> 7][(_15846 >> 5) & 3] & (1u << uint(_15846 & 31))) != 0u)
                        {
                            float3 _16299;
                            float3 _16300;
                            do
                            {
                                float3 _10304 = _2889._m1[_15846]._m0.xyz - _3494._m0;
                                float _10313 = fast::clamp(1.0 - (length(_10304) / _2889._m1[_15846]._m0.w), 0.0, 1.0);
                                if (_10313 <= 0.0)
                                {
                                    _16300 = _15858;
                                    _16299 = _15855;
                                    break;
                                }
                                float3 _10327 = fast::normalize(_336._m2 * float4(_10304, 0.0)).xyz;
                                float _10342 = dot(_10327, _15841);
                                float _16147;
                                if ((((_1039._m7 & 112) != int(0u)) || ((_1039._m7 & 8) != int(0u))) || (_1039._m14 != 0))
                                {
                                    _16147 = abs(_10342);
                                }
                                else
                                {
                                    _16147 = fast::max(0.0, _10342);
                                }
                                if ((_10313 * _16147) <= 0.0)
                                {
                                    _16300 = _15858;
                                    _16299 = _15855;
                                    break;
                                }
                                float3 _10414 = (_2889._m1[_15846]._m1.xyz * _2889._m1[_15846]._m1.w) * _336._m13;
                                float3 _10427 = powr(fast::max(mix(float3(dot(_10414, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _10414, float3(_336._m14)) * _10313, float3(0.0)), float3(2.2000000476837158203125));
                                float _16205;
                                do
                                {
                                    if (_2889._m1[_15846]._m2.x < 0.0)
                                    {
                                        _16205 = 1.0;
                                        break;
                                    }
                                    float2 _10490 = float2(int2(_2207.get_width(), _2207.get_height()));
                                    float2 _10497 = _2889._m1[_15846]._m2 / _10490;
                                    float3 _10507 = _3494._m0 - _2889._m1[_15846]._m0.xyz;
                                    float _10519 = ((_2889._m1[_15846]._m0.w * 3.0) * (length(_10507) / _2889._m1[_15846]._m0.w)) * 0.004999999888241291046142578125;
                                    float3 _10541 = (_3494._m0 + ((_3494._m1 * _10519) * (1.0 - fast::max(dot(_3494._m1, fast::normalize(-_10507)), 0.0)))) - _2889._m1[_15846]._m0.xyz;
                                    float _10547 = length(_10541) / _2889._m1[_15846]._m0.w;
                                    float3 _10678 = abs(_10541);
                                    float _10680 = _10678.x;
                                    float _10682 = _10678.y;
                                    bool _10683 = _10680 >= _10682;
                                    bool _10691;
                                    if (_10683)
                                    {
                                        _10691 = _10680 >= _10678.z;
                                    }
                                    else
                                    {
                                        _10691 = _10683;
                                    }
                                    int _16150;
                                    if (_10691)
                                    {
                                        _16150 = (_10541.x > 0.0) ? 0 : 1;
                                    }
                                    else
                                    {
                                        bool _10717 = _10682 >= _10680;
                                        bool _10725;
                                        if (_10717)
                                        {
                                            _10725 = _10682 >= _10678.z;
                                        }
                                        else
                                        {
                                            _10725 = _10717;
                                        }
                                        int _16152;
                                        if (_10725)
                                        {
                                            _16152 = (_10541.y > 0.0) ? 2 : 3;
                                        }
                                        else
                                        {
                                            _16152 = (_10541.z > 0.0) ? 4 : 5;
                                        }
                                        _16150 = _16152;
                                    }
                                    float3 _16155;
                                    float3 _16160;
                                    if (_16150 == 0)
                                    {
                                        _16160 = float3(0.0, -1.0, 0.0);
                                        _16155 = float3(0.0, 0.0, -1.0);
                                    }
                                    else
                                    {
                                        float3 _16156;
                                        float3 _16161;
                                        if (_16150 == 1)
                                        {
                                            _16161 = float3(0.0, -1.0, 0.0);
                                            _16156 = float3(0.0, 0.0, 1.0);
                                        }
                                        else
                                        {
                                            float3 _16157;
                                            float3 _16162;
                                            if (_16150 == 2)
                                            {
                                                _16162 = float3(0.0, 0.0, 1.0);
                                                _16157 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                bool _10789 = _16150 == 3;
                                                float3 _16158;
                                                if (_10789)
                                                {
                                                    _16158 = float3(1.0, 0.0, 0.0);
                                                }
                                                else
                                                {
                                                    _16158 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_16150 == 4));
                                                }
                                                _16162 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_10789));
                                                _16157 = _16158;
                                            }
                                            _16161 = _16162;
                                            _16156 = _16157;
                                        }
                                        _16160 = _16161;
                                        _16155 = _16156;
                                    }
                                    float2 _10559 = float2(0.5) / _10490;
                                    float2 _10562 = _10497 + _10559;
                                    float2 _10568 = (_10497 + float2(0.03125)) - _10559;
                                    float _10575 = _10313 * fast::clamp(1.0 - (_3504 * 0.00048828125), 0.0, 1.0);
                                    int _16165;
                                    if (_10575 > 0.300000011920928955078125)
                                    {
                                        _16165 = 1;
                                    }
                                    else
                                    {
                                        _16165 = (_10575 > 0.100000001490116119384765625) ? 2 : 4;
                                    }
                                    int _10588 = max(1, (_336._m18 / _16165));
                                    float _16167;
                                    _16167 = 0.0;
                                    float _10662;
                                    for (int _16166 = 0; _16166 < _10588; _16167 = _10662, _16166++)
                                    {
                                        float3 _10634 = _10541 + (((_16155 * ((_8947 * _2474[_16166].x) - (_8945 * _2474[_16166].y))) - (_16160 * ((_8945 * _2474[_16166].x) + (_8947 * _2474[_16166].y)))) * _10519);
                                        float3 _10806 = abs(_10634);
                                        float _10808 = _10806.x;
                                        float _10810 = _10806.y;
                                        bool _10811 = _10808 >= _10810;
                                        bool _10819;
                                        if (_10811)
                                        {
                                            _10819 = _10808 >= _10806.z;
                                        }
                                        else
                                        {
                                            _10819 = _10811;
                                        }
                                        float _16168;
                                        float _16173;
                                        float _16178;
                                        int _16183;
                                        if (_10819)
                                        {
                                            bool _10825 = _10634.x > 0.0;
                                            float _16169;
                                            if (_10825)
                                            {
                                                _16169 = -_10634.z;
                                            }
                                            else
                                            {
                                                _16169 = _10634.z;
                                            }
                                            _16183 = _10825 ? 0 : 1;
                                            _16178 = _10808;
                                            _16173 = -_10634.y;
                                            _16168 = _16169;
                                        }
                                        else
                                        {
                                            bool _10845 = _10810 >= _10808;
                                            bool _10853;
                                            if (_10845)
                                            {
                                                _10853 = _10810 >= _10806.z;
                                            }
                                            else
                                            {
                                                _10853 = _10845;
                                            }
                                            float _16170;
                                            float _16175;
                                            float _16180;
                                            int _16185;
                                            if (_10853)
                                            {
                                                bool _10859 = _10634.y > 0.0;
                                                float _16176;
                                                if (_10859)
                                                {
                                                    _16176 = _10634.z;
                                                }
                                                else
                                                {
                                                    _16176 = -_10634.z;
                                                }
                                                _16185 = _10859 ? 2 : 3;
                                                _16180 = _10810;
                                                _16175 = _16176;
                                                _16170 = _10634.x;
                                            }
                                            else
                                            {
                                                bool _10877 = _10634.z > 0.0;
                                                float _16172;
                                                if (_10877)
                                                {
                                                    _16172 = _10634.x;
                                                }
                                                else
                                                {
                                                    _16172 = -_10634.x;
                                                }
                                                _16185 = _10877 ? 4 : 5;
                                                _16180 = _10806.z;
                                                _16175 = -_10634.y;
                                                _16170 = _16172;
                                            }
                                            _16183 = _16185;
                                            _16178 = _16180;
                                            _16173 = _16175;
                                            _16168 = _16170;
                                        }
                                        float2 _10902 = (float2(_16168, _16173) / float2(2.0 * _16178)) + float2(0.5);
                                        _10902.y = 1.0 - _10902.y;
                                        float3 _10658 = float3(fast::clamp(_10497 + (_10902 * float2(0.03125)), _10562, _10568), _10547);
                                        float _16188;
                                        do
                                        {
                                            if (_16183 == 0)
                                            {
                                                _16188 = _2207.sample_compare(_2207Smplr, _10658.xy, _10547);
                                                break;
                                            }
                                            else
                                            {
                                                if (_16183 == 1)
                                                {
                                                    _16188 = _2218.sample_compare(_2218Smplr, _10658.xy, _10547);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_16183 == 2)
                                                    {
                                                        _16188 = _2229.sample_compare(_2229Smplr, _10658.xy, _10547);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_16183 == 3)
                                                        {
                                                            _16188 = _2240.sample_compare(_2240Smplr, _10658.xy, _10547);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            if (_16183 == 4)
                                                            {
                                                                _16188 = _2251.sample_compare(_2251Smplr, _10658.xy, _10547);
                                                                break;
                                                            }
                                                            else
                                                            {
                                                                _16188 = _2258.sample_compare(_2258Smplr, _10658.xy, _10547);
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
                                        _10662 = _16167 + _16188;
                                    }
                                    _16205 = _16167 / float(_10588);
                                    break;
                                } while(false);
                                if (_16205 <= 0.0)
                                {
                                    _16300 = _15858;
                                    _16299 = _15855;
                                    break;
                                }
                                _16300 = _15858 + ((_10427 * _16147) * _16205);
                                _16299 = _15855 + (((_10427 * _16205) * _15426.xyz) * powr(fast::max(0.0, dot(fast::normalize(_10327 + _3499), _15841)), _15840.w));
                                break;
                            } while(false);
                            _17237 = _16300;
                            _17236 = _16299;
                        }
                        else
                        {
                            _17237 = _15858;
                            _17236 = _15855;
                        }
                    }
                    float3 _15909;
                    do
                    {
                        float4 _11078 = _1470.sample(_1470Smplr, _3494._m7);
                        float3 _11086 = ((_11078.xyz * 2.0) - float3(1.0)) * _336._m15;
                        float _11004 = length(_11086);
                        if (_11004 == 0.0)
                        {
                            _15909 = _15858;
                            break;
                        }
                        float _11030 = _11004 * ((dot(_3494._m3, fast::normalize(float3x3(_336._m2[0].xyz, _336._m2[1].xyz, _336._m2[2].xyz) * _11086)) < (-0.25)) ? 0.25 : 1.0);
                        if (_11030 == 0.0)
                        {
                            _15909 = _15858;
                            break;
                        }
                        float3 _11046 = (_3494._m0 * 0.0500000007450580596923828125) + float3(float(_336._m11) * 0.0005000000237487256526947021484375);
                        float3 _11101 = floor(_11046);
                        float3 _11104 = _11046 - _11101;
                        float3 _11112 = (_11104 * _11104) * (float3(3.0) - (_11104 * 2.0));
                        float3 _11186 = fract(_11101 * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11195 = _11186 + float3(dot(_11186, _11186.yxz + float3(19.1900005340576171875)));
                        float _11197 = _11195.x;
                        float _11199 = _11195.y;
                        float _11202 = _11195.z;
                        float3 _11229 = fract((_11101 + float3(1.0, 0.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11238 = _11229 + float3(dot(_11229, _11229.yxz + float3(19.1900005340576171875)));
                        float _11240 = _11238.x;
                        float _11242 = _11238.y;
                        float _11245 = _11238.z;
                        float _11126 = _11112.x;
                        float3 _11272 = fract((_11101 + float3(0.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11281 = _11272 + float3(dot(_11272, _11272.yxz + float3(19.1900005340576171875)));
                        float _11283 = _11281.x;
                        float _11285 = _11281.y;
                        float _11288 = _11281.z;
                        float3 _11315 = fract((_11101 + float3(1.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11324 = _11315 + float3(dot(_11315, _11315.yxz + float3(19.1900005340576171875)));
                        float _11326 = _11324.x;
                        float _11328 = _11324.y;
                        float _11331 = _11324.z;
                        float _11144 = _11112.z;
                        float3 _11358 = fract((_11101 + float3(0.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11367 = _11358 + float3(dot(_11358, _11358.yxz + float3(19.1900005340576171875)));
                        float _11369 = _11367.x;
                        float _11371 = _11367.y;
                        float _11374 = _11367.z;
                        float3 _11401 = fract((_11101 + float3(1.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11410 = _11401 + float3(dot(_11401, _11401.yxz + float3(19.1900005340576171875)));
                        float _11412 = _11410.x;
                        float _11414 = _11410.y;
                        float _11417 = _11410.z;
                        float3 _11444 = fract((_11101 + float3(0.0, 1.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11453 = _11444 + float3(dot(_11444, _11444.yxz + float3(19.1900005340576171875)));
                        float _11455 = _11453.x;
                        float _11457 = _11453.y;
                        float _11460 = _11453.z;
                        float3 _11487 = fract((_11101 + float3(1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11496 = _11487 + float3(dot(_11487, _11487.yxz + float3(19.1900005340576171875)));
                        float _11498 = _11496.x;
                        float _11500 = _11496.y;
                        float _11503 = _11496.z;
                        float _11181 = mix(mix(mix(dot(_11104, float3(-1.0) + (fract(float3((_11197 + _11199) * _11202, (_11197 + _11202) * _11199, (_11199 + _11202) * _11197)) * 2.0)), dot(_11104 - float3(1.0, 0.0, 0.0), float3(-1.0) + (fract(float3((_11240 + _11242) * _11245, (_11240 + _11245) * _11242, (_11242 + _11245) * _11240)) * 2.0)), _11126), mix(dot(_11104 - float3(0.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_11283 + _11285) * _11288, (_11283 + _11288) * _11285, (_11285 + _11288) * _11283)) * 2.0)), dot(_11104 - float3(1.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_11326 + _11328) * _11331, (_11326 + _11331) * _11328, (_11328 + _11331) * _11326)) * 2.0)), _11126), _11144), mix(mix(dot(_11104 - float3(0.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_11369 + _11371) * _11374, (_11369 + _11374) * _11371, (_11371 + _11374) * _11369)) * 2.0)), dot(_11104 - float3(1.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_11412 + _11414) * _11417, (_11412 + _11417) * _11414, (_11414 + _11417) * _11412)) * 2.0)), _11126), mix(dot(_11104 - float3(0.0, 1.0, 1.0), float3(-1.0) + (fract(float3((_11455 + _11457) * _11460, (_11455 + _11460) * _11457, (_11457 + _11460) * _11455)) * 2.0)), dot(_11104 - float3(1.0), float3(-1.0) + (fract(float3((_11498 + _11500) * _11503, (_11498 + _11503) * _11500, (_11500 + _11503) * _11498)) * 2.0)), _11126), _11144), _11112.y);
                        _15909 = _15858 + fast::max(float3(0.0), ((_9410 + _15858) * _11030) * fast::clamp(powr(1.019999980926513671875 - abs(_11181), 5.0), 0.0, 1.0));
                        break;
                    } while(false);
                    bool _11548 = (_1039._m7 & 112) != int(0u);
                    bool _11552 = (_1039._m7 & 8) != int(0u);
                    bool _11555 = _1039._m14 != 0;
                    float3 _15911;
                    float3 _15912;
                    _15912 = _15909;
                    _15911 = _15855;
                    float3 _17250;
                    float3 _17251;
                    float _17396;
                    float _16059;
                    for (int _15910 = 0; _15910 < _336._m27; _16059 = _17396, _15912 = _17251, _15911 = _17250, _15910++)
                    {
                        float3 _11575 = fast::normalize(_336._m2 * float4(_336._m29[_15910]._m0.xyz, 0.0)).xyz;
                        float _11579 = dot(_11575, _15841);
                        float _16027;
                        if ((_11548 || _11552) || _11555)
                        {
                            _16027 = abs(_11579);
                        }
                        else
                        {
                            _16027 = fast::max(0.0, _11579);
                        }
                        if (_16027 <= 0.0)
                        {
                            _17396 = _16059;
                            _17251 = _15912;
                            _17250 = _15911;
                            continue;
                        }
                        float _16076;
                        if (_336._m29[_15910]._m5 > 0.0)
                        {
                            float _11694 = mix(1.0, _1662.sample(_1662Smplr, (((_3494._m0.xy + (_336._m41.xy * (_336._m41.z - _3494._m0.z))) - _336._m40.xy) * _336._m40.zw), level(0.0)).x, _336._m29[_15910]._m5 * fast::clamp(1.0 - ((_3494._m0.z - _336._m41.z) * _336._m41.w), 0.0, 1.0));
                            if (_11694 <= 0.0)
                            {
                                _17396 = _16059;
                                _17251 = _15912;
                                _17250 = _15911;
                                continue;
                            }
                            _16076 = _11694;
                        }
                        else
                        {
                            _16076 = 1.0;
                        }
                        float _16054;
                        do
                        {
                            if (_336._m29[_15910]._m3 == 0)
                            {
                                _16054 = 1.0;
                                break;
                            }
                            float2 _11746 = float2(1.0) / float2(int3(_1777.get_width(), _1777.get_height(), _1777.get_array_size()).xy);
                            bool _16046;
                            float _16055;
                            int _16030 = 0;
                            for (;;)
                            {
                                if (_16030 < _336._m29[_15910]._m3)
                                {
                                    int _11829 = _16030 / 4;
                                    int _11831 = spvSMod(_16030, 4);
                                    float4 _11847 = _336._m29[_15910]._m7[_16030] * float4(_3494._m0 + (_9356 * _336._m29[_15910]._m2[_11829][_11831]), 1.0);
                                    float _11850 = _11847.x * 0.5;
                                    float _11851 = _11850 + 0.5;
                                    float _11854 = _11847.y * 0.5;
                                    float _11855 = 0.5 - _11854;
                                    float _11857 = _11847.z;
                                    float3 _11858 = float3(_11851, _11855, _11857);
                                    float _11874 = _11746.x * 2.0;
                                    float _11875 = fast::min(fast::min(_11851, _11855), fast::min(0.5 - _11850, _11854 + 0.5)) - _11874;
                                    if ((isunordered(_11875, 0.0) || _11875 < 0.0))
                                    {
                                        _16030++;
                                        continue;
                                    }
                                    float _11923 = float(_336._m29[_15910]._m4 + _16030);
                                    int _16031;
                                    float _16032;
                                    _16032 = 0.0;
                                    _16031 = -1;
                                    float _16053;
                                    for (; _16031 <= 1; _16032 = _16053, _16031++)
                                    {
                                        _16053 = _16032;
                                        for (int _16051 = -1; _16051 <= 1; )
                                        {
                                            float4 _11950 = float4(_11858.xy + (float2(float(_16031), float(_16051)) * _11746), _11923, _11857);
                                            _16053 += _1777.sample_compare(_1777Smplr, _11950.xy, uint(rint(_11950.z)), _11857);
                                            _16051++;
                                            continue;
                                        }
                                    }
                                    float _11964 = _16032 * 0.111111111938953399658203125;
                                    int _11895 = _16030 + 1;
                                    bool _11901 = _336._m29[_15910]._m6 > 0.0;
                                    float _16033;
                                    if ((_11895 == _336._m29[_15910]._m3) && _11901)
                                    {
                                        _16033 = mix(1.0, _11964, fast::clamp(_11875 / _336._m29[_15910]._m6, 0.0, 1.0));
                                    }
                                    else
                                    {
                                        _16033 = _11964;
                                    }
                                    float _11771 = _11875 * 10.0;
                                    bool _11773 = _11771 < 1.0;
                                    bool _11780;
                                    if (_11773)
                                    {
                                        _11780 = _11895 < _336._m29[_15910]._m3;
                                    }
                                    else
                                    {
                                        _11780 = _11773;
                                    }
                                    float _16043;
                                    if (_11780)
                                    {
                                        float4 _11989 = _336._m29[_15910]._m7[_11895] * float4(_3494._m0 + (_9356 * _336._m29[_15910]._m2[_11895 / 4][spvSMod(_11895, 4)]), 1.0);
                                        float _11992 = _11989.x * 0.5;
                                        float _11993 = _11992 + 0.5;
                                        float _11996 = _11989.y * 0.5;
                                        float _11997 = 0.5 - _11996;
                                        float _11999 = _11989.z;
                                        float3 _12000 = float3(_11993, _11997, _11999);
                                        float _12017 = fast::min(fast::min(_11993, _11997), fast::min(0.5 - _11992, _11996 + 0.5)) - _11874;
                                        float _16044;
                                        if (_12017 >= 0.0)
                                        {
                                            float _12065 = float(_336._m29[_15910]._m4 + _11895);
                                            int _16038;
                                            float _16039;
                                            _16039 = 0.0;
                                            _16038 = -1;
                                            float _16050;
                                            for (; _16038 <= 1; _16039 = _16050, _16038++)
                                            {
                                                _16050 = _16039;
                                                for (int _16048 = -1; _16048 <= 1; )
                                                {
                                                    float4 _12092 = float4(_12000.xy + (float2(float(_16038), float(_16048)) * _11746), _12065, _11999);
                                                    _16050 += _1777.sample_compare(_1777Smplr, _12092.xy, uint(rint(_12092.z)), _11999);
                                                    _16048++;
                                                    continue;
                                                }
                                            }
                                            float _12106 = _16039 * 0.111111111938953399658203125;
                                            float _16040;
                                            if (((_16030 + 2) == _336._m29[_15910]._m3) && _11901)
                                            {
                                                _16040 = mix(1.0, _12106, fast::clamp(_12017 / _336._m29[_15910]._m6, 0.0, 1.0));
                                            }
                                            else
                                            {
                                                _16040 = _12106;
                                            }
                                            _16044 = mix(_16040, _16033, _11771);
                                        }
                                        else
                                        {
                                            float _16045;
                                            if (_11901)
                                            {
                                                _16045 = mix(1.0, _16033, _11771);
                                            }
                                            else
                                            {
                                                _16045 = _16033;
                                            }
                                            _16044 = _16045;
                                        }
                                        _16043 = _16044;
                                    }
                                    else
                                    {
                                        _16043 = _16033;
                                    }
                                    _16055 = _16043;
                                    _16046 = true;
                                    break;
                                }
                                else
                                {
                                    _16055 = _16059;
                                    _16046 = false;
                                    break;
                                }
                            }
                            if (_16046)
                            {
                                _16054 = _16055;
                                break;
                            }
                            _16054 = 1.0;
                            break;
                        } while(false);
                        float _11621 = _16076 * _16054;
                        if (_11621 <= 0.0)
                        {
                            _17396 = _16054;
                            _17251 = _15912;
                            _17250 = _15911;
                            continue;
                        }
                        float3 _12126 = (_336._m29[_15910]._m1.xyz * _336._m29[_15910]._m1.w) * _336._m13;
                        float3 _12139 = powr(fast::max(mix(float3(dot(_12126, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _12126, float3(_336._m14)), float3(0.0)), float3(2.2000000476837158203125));
                        _17396 = _16054;
                        _17251 = _15912 + ((_12139 * _16027) * _11621);
                        _17250 = _15911 + (((_12139 * _11621) * _15426.xyz) * powr(fast::max(0.0, dot(fast::normalize(_11575 + _3499), _15841)), _15840.w));
                    }
                    _15919 = _15911;
                    _15914 = _15912;
                    _15913 = _9410;
                }
                else
                {
                    _15919 = float3(0.0);
                    _15914 = float3(0.0);
                    _15913 = float3(0.0);
                }
                float3 _15928;
                float3 _15929;
                float3 _15930;
                if (_8933 > 0.0)
                {
                    float3 _8971 = float3(_8933);
                    bool _12191;
                    if (_3514)
                    {
                        _12191 = (_1039._m7 & 120) == 0;
                    }
                    else
                    {
                        _12191 = _3514;
                    }
                    float3 _12194 = fast::normalize(_3494._m1);
                    float3 _15916;
                    _15916 = float3(0.0);
                    float3 _17252;
                    for (int _15915 = 0; _15915 < _336._m27; _15916 = _17252, _15915++)
                    {
                        float _12207 = dot(_336._m29[_15915]._m0.xyz, _12194);
                        float _16005;
                        if (_12191)
                        {
                            _16005 = fast::max(0.0, _12207);
                        }
                        else
                        {
                            _16005 = abs(_12207);
                        }
                        if (_16005 <= 0.0)
                        {
                            _17252 = _15916;
                            continue;
                        }
                        float _16007;
                        if (_336._m29[_15915]._m5 > 0.0)
                        {
                            _16007 = mix(1.0, _1662.sample(_1662Smplr, (((_3494._m0.xy + (_336._m41.xy * (_336._m41.z - _3494._m0.z))) - _336._m40.xy) * _336._m40.zw), level(0.0)).x, _336._m29[_15915]._m5 * fast::clamp(1.0 - ((_3494._m0.z - _336._m41.z) * _336._m41.w), 0.0, 1.0));
                        }
                        else
                        {
                            _16007 = 1.0;
                        }
                        float _16020;
                        if (_16007 > 0.0)
                        {
                            float _16010;
                            do
                            {
                                int _12323 = _336._m29[_15915]._m3 - 1;
                                if (_12323 < 0)
                                {
                                    _16010 = 1.0;
                                    break;
                                }
                                float4 _12404 = _336._m29[_15915]._m7[_12323] * float4(_3494._m0 + (_12194 * _336._m29[_15915]._m2[_12323 / 4][spvSMod(_12323, 4)]), 1.0);
                                float _12407 = _12404.x * 0.5;
                                float _12408 = _12407 + 0.5;
                                float _12411 = _12404.y * 0.5;
                                float _12412 = 0.5 - _12411;
                                float _12414 = _12404.z;
                                float _12432 = fast::min(fast::min(_12408, _12412), fast::min(0.5 - _12407, _12411 + 0.5)) - ((float2(1.0) / float2(int3(_1777.get_width(), _1777.get_height(), _1777.get_array_size()).xy)).x * 2.0);
                                if ((isunordered(_12432, 0.0) || _12432 < 0.0))
                                {
                                    _16010 = 1.0;
                                    break;
                                }
                                float4 _12359 = float4(_12408, _12412, float(_336._m29[_15915]._m4 + _12323), _12414);
                                float _12361 = _1777.sample_compare(_1777Smplr, _12359.xy, uint(rint(_12359.z)), _12414);
                                float _16009;
                                if (_336._m29[_15915]._m6 > 0.0)
                                {
                                    _16009 = mix(1.0, _12361, fast::clamp(_12432 / _336._m29[_15915]._m6, 0.0, 1.0));
                                }
                                else
                                {
                                    _16009 = _12361;
                                }
                                _16010 = _16009;
                                break;
                            } while(false);
                            _16020 = _16007 * _16010;
                        }
                        else
                        {
                            _16020 = _16007;
                        }
                        float3 _12454 = (_336._m29[_15915]._m1.xyz * _336._m29[_15915]._m1.w) * _336._m13;
                        _17252 = _15916 + ((powr(fast::max(mix(float3(dot(_12454, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _12454, float3(_336._m14)), float3(0.0)), float3(2.2000000476837158203125)) * _16005) * _16020);
                    }
                    _15930 = mix(_15913, _3494._m9, _8971);
                    _15929 = mix(_15914, _3494._m10 + _15916, _8971);
                    _15928 = _15919 * (1.0 - _8933);
                }
                else
                {
                    _15930 = _15913;
                    _15929 = _15914;
                    _15928 = _15919;
                }
                float4 _3804 = out.m_3488;
                float3 _12488 = powr(fast::max((powr(fast::max(_3804.xyz, float3(0.0)), float3(2.2000000476837158203125)) * mix(float3(1.0), (_15930 * (1.0 - (in.m_3436 * _336._m16))) + _15929, float3(_1039._m19))) + (_15928 * _1039._m19), float3(0.0)), float3(0.4545454680919647216796875));
                out.m_3488.x = _12488.x;
                out.m_3488.y = _12488.y;
                out.m_3488.z = _12488.z;
            }
            if ((_1039._m14 & 262144) == 262144)
            {
                float4 _3830 = out.m_3488;
                float3 _3832 = _3830.xyz + (_15711.xyz * _1039._m20);
                out.m_3488.x = _3832.x;
                out.m_3488.y = _3832.y;
                out.m_3488.z = _3832.z;
            }
            float4 _3840 = out.m_3488;
            float4 _16003;
            do
            {
                float _12621 = _336._m6.w * _336._m34;
                float3 _12695 = transpose(float3x3(_336._m2[0].xyz, _336._m2[1].xyz, _336._m2[2].xyz)) * _336._m2[3].xyz;
                float3 _12696 = -_12695;
                float _12648 = _12696.z;
                float _12652 = fast::min(_12648, _3494._m0.z);
                float _12656 = fast::max(_12648, _3494._m0.z);
                float _12659 = _12656 - _12652;
                float _15980;
                if (_12659 > 1.0)
                {
                    _15980 = ((fast::min(_12656, _336._m35) - fast::min(_12652, _336._m35)) + (_336._m37 * (exp((-fast::max(fast::max(_12652, _336._m35) - _336._m35, 0.0)) / _336._m37) - exp((-fast::max(fast::max(_12656, _336._m35) - _336._m35, 0.0)) / _336._m37)))) / _12659;
                }
                else
                {
                    _15980 = exp((-fast::max((0.5 * (_12652 + _12656)) - _336._m35, 0.0)) / _336._m37);
                }
                float _12635 = _12621 * smoothstep(_336._m7.x, fast::max(_336._m7.y, _336._m7.x + 1.0), _3504 * mix(_15980, 1.0, _336._m36));
                float _15985;
                do
                {
                    if (_336._m6.w <= 0.0)
                    {
                        _15985 = 0.0;
                        break;
                    }
                    float _15981;
                    do
                    {
                        if (_336._m28.y <= 0.0)
                        {
                            _15981 = 0.0;
                            break;
                        }
                        _15981 = smoothstep(_336._m28.x, fast::max(_336._m28.y, _336._m28.x + 1.0), distance(_12696, _3494._m0));
                        break;
                    } while(false);
                    float _15984;
                    do
                    {
                        if (_336._m7.w <= 0.0)
                        {
                            _15984 = 0.0;
                            break;
                        }
                        float _15983;
                        _15983 = 0.0;
                        for (int _15982 = 0; _15982 < 16; )
                        {
                            float2 _12863 = mix(_12696.xy, _3494._m0.xy, float2((float(_15982) + 0.5) * 0.0625));
                            float2 _12874 = fast::min(_12863 - _336._m8.xy, _336._m8.zw - _12863);
                            _15983 += (1.0 - smoothstep(0.0, _336._m7.w, fast::min(_12874.x, _12874.y)));
                            _15982++;
                            continue;
                        }
                        _15984 = 1.0 - exp(-(((_15983 * 0.375) * distance(_12696.xy, _3494._m0.xy)) / _336._m7.w));
                        break;
                    } while(false);
                    _15985 = _336._m6.w * fast::max(_15981, _15984);
                    break;
                } while(false);
                float _15992;
                if ((_1039._m14 & 16777216) == 16777216)
                {
                    _15992 = 1.0 - smoothstep(_1039._m24, _1039._m25, _3504);
                }
                else
                {
                    _15992 = 1.0;
                }
                if ((_1039._m14 & 67108864) == 67108864)
                {
                    float3 _12530 = mix(_3840.xyz, _336._m6.xyz, float3(_12635));
                    float4 _15662;
                    _15662.x = _12530.x;
                    _15662.y = _12530.y;
                    _15662.z = _12530.z;
                    float3 _12914 = fast::normalize(_3494._m0 + _12695);
                    float4 _12948 = _909.sample(_909Smplr, float3(-_12914.x, _12914.yz));
                    float _12971 = fast::max(dot(_12914, _336._m31.xyz), 0.0);
                    float _12975 = 1.0 - abs(_12914.z);
                    float _15998;
                    do
                    {
                        if (_336._m7.z <= 0.0)
                        {
                            _15998 = 0.0;
                            break;
                        }
                        float3 _13030 = fast::normalize(_12914);
                        float _13032 = _13030.z;
                        float _15997;
                        if (_13032 > 0.0)
                        {
                            _15997 = fast::clamp((fast::max(_336._m35 - _12648, 0.0) + (_336._m37 * exp((-fast::max(fast::max(_12648, _336._m35) - _336._m35, 0.0)) / _336._m37))) / (_13032 * _336._m7.y), 0.0, 1.0);
                        }
                        else
                        {
                            _15997 = 1.0;
                        }
                        _15998 = (_12621 * (1.0 - smoothstep(0.0, _336._m7.z, _13032))) * mix(_15997, 1.0, _336._m36);
                        break;
                    } while(false);
                    _16003 = float4(mix(_15662.xyz, mix((_12948.xyz * _336._m30.xyz) + (_336._m33.xyz * ((((((_12971 * _12971) * _12971) * _12971) * _12975) * _12975) + (0.5 * powr(_12971, 64.0)))), _336._m6.xyz, float3(fast::max(_15998, _336._m6.w * _336._m30.w))), float3(_15985)), _3840.w * _15992);
                    break;
                }
                float4 _16004;
                if (_1039._m26 < 0.0)
                {
                    if (_15992 < 0.5)
                    {
                        discard_fragment();
                    }
                    float3 _12571 = mix(_3840.xyz, _336._m6.xyz, float3(_12635));
                    float4 _15684 = _3840;
                    _15684.x = _12571.x;
                    _15684.y = _12571.y;
                    _15684.z = _12571.z;
                    float3 _13115 = fast::normalize(_3494._m0 + _12695);
                    float4 _13149 = _909.sample(_909Smplr, float3(-_13115.x, _13115.yz));
                    float _13172 = fast::max(dot(_13115, _336._m31.xyz), 0.0);
                    float _13176 = 1.0 - abs(_13115.z);
                    float _15994;
                    do
                    {
                        if (_336._m7.z <= 0.0)
                        {
                            _15994 = 0.0;
                            break;
                        }
                        float3 _13231 = fast::normalize(_13115);
                        float _13233 = _13231.z;
                        float _15993;
                        if (_13233 > 0.0)
                        {
                            _15993 = fast::clamp((fast::max(_336._m35 - _12648, 0.0) + (_336._m37 * exp((-fast::max(fast::max(_12648, _336._m35) - _336._m35, 0.0)) / _336._m37))) / (_13233 * _336._m7.y), 0.0, 1.0);
                        }
                        else
                        {
                            _15993 = 1.0;
                        }
                        _15994 = (_12621 * (1.0 - smoothstep(0.0, _336._m7.z, _13233))) * mix(_15993, 1.0, _336._m36);
                        break;
                    } while(false);
                    float3 _12584 = mix(_15684.xyz, mix((_13149.xyz * _336._m30.xyz) + (_336._m33.xyz * ((((((_13172 * _13172) * _13172) * _13172) * _13176) * _13176) + (0.5 * powr(_13172, 64.0)))), _336._m6.xyz, float3(fast::max(_15994, _336._m6.w * _336._m30.w))), float3(_15985));
                    float4 _15697 = _15684;
                    _15697.x = _12584.x;
                    _15697.y = _12584.y;
                    _15697.z = _12584.z;
                    _16004 = _15697;
                }
                else
                {
                    _16004 = mix(float4(_1039._m26, _1039._m26, _1039._m26, _1039._m27), _3840, float4(((1.0 - _12635) * (1.0 - _15985)) * _15992));
                }
                _16003 = _16004;
                break;
            } while(false);
            out.m_3488 = _16003;
        }
        if (_336._m26 == 1)
        {
            float3 _16734;
            do
            {
                int3 _13360 = clamp(int3(floor(((_3494._m0 - _336._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_336._m5._m3.xyz) - int3(1));
                int _13387 = (((((_13360.z * int(_336._m5._m3.y)) + _13360.y) * int(_336._m5._m3.x)) + _13360.x) * 2) + 1;
                if (_1396._m0[_13387] < 3)
                {
                    _16734 = float3(0.0, 0.20000000298023223876953125, 1.0);
                    break;
                }
                else
                {
                    if (_1396._m0[_13387] < 6)
                    {
                        _16734 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                        break;
                    }
                    else
                    {
                        if (_1396._m0[_13387] < 9)
                        {
                            _16734 = float3(1.0, 0.60000002384185791015625, 0.0);
                            break;
                        }
                    }
                }
                _16734 = float3(1.0, 0.100000001490116119384765625, 0.0);
                break;
            } while(false);
            out.m_3488.x = _16734.x;
            out.m_3488.y = _16734.y;
            out.m_3488.z = _16734.z;
        }
        break;
    } while(false);
    return out;
}


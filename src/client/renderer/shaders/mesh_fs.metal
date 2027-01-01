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
};

struct _1018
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
    int _m13;
    float _m14;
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
    int _m30;
    float4 _m31[2];
    float4 _m32[3];
};

struct _1332
{
    int _m0[1];
};

struct _1349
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

constant float _15810 = {};
constant float3 _15817 = {};
constant float4 _15836 = {};
constant float4 _17690 = {};

constant spvUnsafeArray<float2, 16> _2414 = spvUnsafeArray<float2, 16>({ float2(0.2770744860172271728515625, 0.69514548778533935546875), float2(-0.59327852725982666015625, -0.1203283965587615966796875), float2(0.449474990367889404296875, 0.246909797191619873046875), float2(-0.1460638940334320068359375, -0.5679666996002197265625), float2(0.64004981517791748046875, -0.407194793224334716796875), float2(-0.3631913959980010986328125, 0.79357779026031494140625), float2(0.124885700643062591552734375, -0.897523820400238037109375), float2(-0.7720317840576171875, 0.443845808506011962890625), float2(0.88518059253692626953125, 0.1653372943401336669921875), float2(-0.52380120754241943359375, -0.726029574871063232421875), float2(0.3642682135105133056640625, 0.596805393695831298828125), float2(-0.833170115947723388671875, -0.33283460140228271484375), float2(0.552725970745086669921875, -0.698580920696258544921875), float2(-0.24071229994297027587890625, 0.3153156936168670654296875), float2(0.72694051265716552734375, -0.14306400716304779052734375), float2(-0.64446747303009033203125, 0.64446747303009033203125) });

struct main0_out
{
    float4 m_3442 [[color(0)]];
    float m_3431 [[color(1)]];
};

struct main0_in
{
    float3 m_3448_m0 [[user(locn0)]];
    float3 m_3448_m1 [[user(locn1)]];
    float3 m_3448_m2 [[user(locn2)]];
    float3 m_3448_m3 [[user(locn3)]];
    float3 m_3448_m4 [[user(locn4)]];
    float3 m_3448_m5 [[user(locn5)]];
    float2 m_3448_m6 [[user(locn6)]];
    float3 m_3448_m7 [[user(locn7)]];
    float4 m_3448_m8 [[user(locn8)]];
    float3 m_3448_m9 [[user(locn9)]];
    float3 m_3448_m10 [[user(locn10)]];
    float m_3448_m11 [[user(locn11)]];
    float m_3420 [[user(locn13)]];
};

fragment main0_out main0(main0_in in [[stage_in]], constant _326& _328 [[buffer(0)]], constant _2881& _2883 [[buffer(1)]], constant _1018& _1020 [[buffer(2)]], const device _2844& _2846 [[buffer(3)]], const device _2874& _2876 [[buffer(4)]], const device _1332& _1334 [[buffer(5)]], const device _1349& _1351 [[buffer(6)]], texture2d_array<float> _995 [[texture(0)]], depth2d<float> _2147 [[texture(1)]], depth2d<float> _2158 [[texture(2)]], depth2d<float> _2169 [[texture(3)]], depth2d<float> _2180 [[texture(4)]], depth2d<float> _2191 [[texture(5)]], depth2d<float> _2198 [[texture(6)]], texture3d<float> _1408 [[texture(7)]], texture3d<float> _1423 [[texture(8)]], texturecube<float> _890 [[texture(9)]], texture2d<float> _1126 [[texture(10)]], texture2d<float> _1130 [[texture(11)]], depth2d_array<float> _1717 [[texture(12)]], texture2d<float> _1602 [[texture(13)]], sampler _995Smplr [[sampler(0)]], sampler _2147Smplr [[sampler(1)]], sampler _2158Smplr [[sampler(2)]], sampler _2169Smplr [[sampler(3)]], sampler _2180Smplr [[sampler(4)]], sampler _2191Smplr [[sampler(5)]], sampler _2198Smplr [[sampler(6)]], sampler _1408Smplr [[sampler(7)]], sampler _1423Smplr [[sampler(8)]], sampler _890Smplr [[sampler(9)]], sampler _1126Smplr [[sampler(10)]], sampler _1130Smplr [[sampler(11)]], sampler _1717Smplr [[sampler(12)]], sampler _1602Smplr [[sampler(13)]], float4 gl_FragCoord [[position]])
{
    main0_out out = {};
    _255 _3448 = {};
    _3448._m0 = in.m_3448_m0;
    _3448._m1 = in.m_3448_m1;
    _3448._m2 = in.m_3448_m2;
    _3448._m3 = in.m_3448_m3;
    _3448._m4 = in.m_3448_m4;
    _3448._m5 = in.m_3448_m5;
    _3448._m6 = in.m_3448_m6;
    _3448._m7 = in.m_3448_m7;
    _3448._m8 = in.m_3448_m8;
    _3448._m9 = in.m_3448_m9;
    _3448._m10 = in.m_3448_m10;
    _3448._m11 = in.m_3448_m11;
    do
    {
        out.m_3431 = gl_FragCoord.z;
        if (_328._m25 != 0)
        {
            out.m_3442 = float4(1.0);
            break;
        }
        float3 _3453 = fast::normalize(-_3448._m2);
        float _3458 = length(_3448._m2);
        bool _3468 = _1020._m13 == 0;
        if (_3468)
        {
            float3 _3895 = float3(_3448._m6, 0.0);
            float4 _3896 = _995.sample(_995Smplr, _3895.xy, uint(rint(_3895.z)));
            float4 _16557;
            do
            {
                if (int3(_995.get_width(), _995.get_height(), _995.get_array_size()).z < 4)
                {
                    _16557 = float4(0.0);
                    break;
                }
                float3 _3913 = float3(_3448._m6, 3.0);
                _16557 = _995.sample(_995Smplr, _3913.xy, uint(rint(_3913.z)));
                break;
            } while(false);
            float3 _3488 = _3896.xyz * (1.0 - _16557.w);
            _3896.x = _3488.x;
            _3896.y = _3488.y;
            _3896.z = _3488.z;
            float3 _3508 = _3896.xyz + ((_1020._m32[0] * _16557.x).xyz * _16557.w);
            float4 _15194 = _3896;
            _15194.x = _3508.x;
            _15194.y = _3508.y;
            _15194.z = _3508.z;
            float3 _3527 = _15194.xyz + ((_1020._m32[1] * _16557.y).xyz * _16557.w);
            float4 _15202 = _15194;
            _15202.x = _3527.x;
            _15202.y = _3527.y;
            _15202.z = _3527.z;
            float3 _3546 = _15202.xyz + ((_1020._m32[2] * _16557.z).xyz * _16557.w);
            float4 _15210 = _15202;
            _15210.x = _3546.x;
            _15210.y = _3546.y;
            _15210.z = _3546.z;
            float4 _16561;
            if (_328._m26 == 2)
            {
                float3 _16559;
                do
                {
                    int3 _3976 = clamp(int3(floor(((_3448._m0 - _328._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_328._m5._m3.xyz) - int3(1));
                    int _4003 = (((((_3976.z * int(_328._m5._m3.y)) + _3976.y) * int(_328._m5._m3.x)) + _3976.x) * 2) + 1;
                    if (_1334._m0[_4003] < 3)
                    {
                        _16559 = float3(0.0, 0.20000000298023223876953125, 1.0);
                        break;
                    }
                    else
                    {
                        if (_1334._m0[_4003] < 6)
                        {
                            _16559 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                            break;
                        }
                        else
                        {
                            if (_1334._m0[_4003] < 9)
                            {
                                _16559 = float3(1.0, 0.60000002384185791015625, 0.0);
                                break;
                            }
                        }
                    }
                    _16559 = float3(1.0, 0.100000001490116119384765625, 0.0);
                    break;
                } while(false);
                float3 _3925 = _16559 * (0.5 + dot(_15210.xyz, float3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625)));
                float4 _15219 = _15210;
                _15219.x = _3925.x;
                _15219.y = _3925.y;
                _15219.z = _3925.z;
                _16561 = _15219;
            }
            else
            {
                _16561 = _15210;
            }
            out.m_3442 = _16561 * _3448._m8;
            float _4040 = fast::clamp((_3458 - _328._m17) * 0.0078125, 0.0, 1.0);
            float3 _16679;
            float3 _16680;
            float3 _16685;
            float4 _16700;
            float3 _16704;
            if (_4040 < 1.0)
            {
                float4 _16607;
                float3 _16608;
                if ((_1020._m13 & 131072) == 131072)
                {
                    _16608 = fast::normalize(_3448._m3);
                    _16607 = float4(_16561.xyz, powr(1.0 + _1020._m10, 4.0));
                }
                else
                {
                    float3 _4172 = float3(_3448._m6, 1.0);
                    float3 _4183 = float3(_1020._m9, _1020._m9, 1.0);
                    float3 _4206 = float3(_3448._m6, 2.0);
                    float4 _4207 = _995.sample(_995Smplr, _4206.xy, uint(rint(_4206.z)));
                    float2 _4228;
                    _4228.x = _995.calculate_clamped_lod(_995Smplr, _3448._m6);
                    _4228.y = _995.calculate_unclamped_lod(_995Smplr, _3448._m6);
                    float _4250 = powr(1.0 + (_1020._m10 * _4207.w), 4.0);
                    _16608 = fast::normalize(float3x3(_3448._m4, _3448._m5, _3448._m3) * (((_995.sample(_995Smplr, _4172.xy, uint(rint(_4172.z))).xyz * 2.0) - float3(1.0)) * _4183));
                    _16607 = float4(_4207.xyz, _4250 * fast::min(1.0 / (1.0 + (_4250 * ((1.0 / fast::clamp(length(((_995.sample(_995Smplr, _4172.xy, uint(rint(_4172.z)), level(0.0)).xyz * 2.0) - float3(1.0)) * _4183), 0.0, 1.0)) - 1.0))), 1.0 / (1.0 + (_4250 * ((1.0 / fast::clamp(length(((_995.sample(_995Smplr, _4172.xy, uint(rint(_4172.z)), level(fast::max(1.0, _4228.x))).xyz * 2.0) - float3(1.0)) * _4183), 0.0, 1.0)) - 1.0)))));
                }
                float3 _4306 = powr(fast::max(_16607.xyz, float3(0.0)), float3(2.2000000476837158203125));
                float _4159 = _4306.x;
                float4 _15226 = _16607;
                _15226.x = _4159;
                float _4161 = _4306.y;
                _15226.y = _4161;
                float _4163 = _4306.z;
                _15226.z = _4163;
                float _4314 = fract(sin(dot(_3448._m0, float3(12.98980045318603515625, 78.233001708984375, 45.16400146484375))) * 43758.546875) * 6.28318500518798828125;
                float _4052 = sin(_4314);
                float _4054 = cos(_4314);
                float3 _4429 = fast::normalize(_3448._m1);
                float _4450 = 0.5 * _4429.z;
                float4 _4488 = _1423.sample(_1423Smplr, _3448._m7);
                float4 _4495 = _1423.sample(_1423Smplr, _3448._m7);
                float _4460 = fast::max(0.25, _4488.y) * (1.0 - (_4495.x * _328._m16));
                float3 _16610;
                _16610 = float3(0.0);
                for (int _16609 = 0; _16609 < _328._m27; )
                {
                    float3 _4548 = (_328._m29[_16609]._m1.xyz * _328._m29[_16609]._m1.w) * _328._m13;
                    _16610 += (powr(fast::max(mix(float3(dot(_4548, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _4548, float3(_328._m14)), float3(0.0)), float3(2.2000000476837158203125)) * fast::max(_328._m29[_16609]._m0.z, 0.0));
                    _16609++;
                    continue;
                }
                float3 _4483 = (powr(fast::max((powr(float3(2.0) + _890.sample(_890Smplr, _4429, level(6.0)).xyz, float3(2.0)) * float3(_328._m12)) * _4460, float3(0.0)), float3(2.2000000476837158203125)) * mix(0.5, 1.0, 0.5 + _4450)) + (((_16610 * float3(0.1500000059604644775390625, 0.1599999964237213134765625, 0.0900000035762786865234375)) * powr(fast::max(float3(_4460), float3(0.0)), float3(2.2000000476837158203125))) * (0.5 - _4450));
                float3 _16622;
                float3 _16625;
                if (_328._m23 == 0)
                {
                    int3 _4589 = clamp(int3(floor(((_3448._m0 - _328._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_328._m5._m3.xyz) - int3(1));
                    int _4610 = ((((_4589.z * int(_328._m5._m3.y)) + _4589.y) * int(_328._m5._m3.x)) + _4589.x) * 2;
                    int _4616 = _4610 + 1;
                    float3 _16623;
                    float3 _16626;
                    _16626 = float3(0.0);
                    _16623 = float3(0.0);
                    float3 _17230;
                    float3 _17231;
                    for (int _16611 = 0; _16611 < _1334._m0[_4616]; _16626 = _17231, _16623 = _17230, _16611++)
                    {
                        int _4359 = _1334._m0[_4610] + _16611;
                        do
                        {
                            float3 _4654 = _2846._m1[_1351._m0[_4359]]._m0.xyz - _3448._m0;
                            float _4663 = fast::clamp(1.0 - (length(_4654) / _2846._m1[_1351._m0[_4359]]._m0.w), 0.0, 1.0);
                            if (_4663 <= 0.0)
                            {
                                _17231 = _16626;
                                _17230 = _16623;
                                break;
                            }
                            float3 _4677 = fast::normalize(_328._m2 * float4(_4654, 0.0)).xyz;
                            float _4692 = dot(_4677, _16608);
                            float _17078;
                            if ((((_1020._m7 & 112) != int(0u)) || ((_1020._m7 & 8) != int(0u))) || (_1020._m13 != 0))
                            {
                                _17078 = abs(_4692);
                            }
                            else
                            {
                                _17078 = fast::max(0.0, _4692);
                            }
                            if ((_4663 * _17078) <= 0.0)
                            {
                                _17231 = _16626;
                                _17230 = _16623;
                                break;
                            }
                            float3 _4765 = (_2846._m1[_1351._m0[_4359]]._m1.xyz * _2846._m1[_1351._m0[_4359]]._m1.w) * _328._m13;
                            float3 _4778 = powr(fast::max(mix(float3(dot(_4765, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _4765, float3(_328._m14)) * _4663, float3(0.0)), float3(2.2000000476837158203125));
                            float _17136;
                            do
                            {
                                if (_2846._m1[_1351._m0[_4359]]._m2.x < 0.0)
                                {
                                    _17136 = 1.0;
                                    break;
                                }
                                float2 _4841 = float2(int2(_2147.get_width(), _2147.get_height()));
                                float2 _4848 = _2846._m1[_1351._m0[_4359]]._m2 / _4841;
                                float3 _4858 = _3448._m0 - _2846._m1[_1351._m0[_4359]]._m0.xyz;
                                float _4870 = ((_2846._m1[_1351._m0[_4359]]._m0.w * 3.0) * (length(_4858) / _2846._m1[_1351._m0[_4359]]._m0.w)) * 0.004999999888241291046142578125;
                                float3 _4892 = (_3448._m0 + ((_3448._m1 * _4870) * (1.0 - fast::max(dot(_3448._m1, fast::normalize(-_4858)), 0.0)))) - _2846._m1[_1351._m0[_4359]]._m0.xyz;
                                float _4898 = length(_4892) / _2846._m1[_1351._m0[_4359]]._m0.w;
                                float3 _5029 = abs(_4892);
                                float _5031 = _5029.x;
                                float _5033 = _5029.y;
                                bool _5034 = _5031 >= _5033;
                                bool _5042;
                                if (_5034)
                                {
                                    _5042 = _5031 >= _5029.z;
                                }
                                else
                                {
                                    _5042 = _5034;
                                }
                                int _17081;
                                if (_5042)
                                {
                                    _17081 = (_4892.x > 0.0) ? 0 : 1;
                                }
                                else
                                {
                                    bool _5068 = _5033 >= _5031;
                                    bool _5076;
                                    if (_5068)
                                    {
                                        _5076 = _5033 >= _5029.z;
                                    }
                                    else
                                    {
                                        _5076 = _5068;
                                    }
                                    int _17083;
                                    if (_5076)
                                    {
                                        _17083 = (_4892.y > 0.0) ? 2 : 3;
                                    }
                                    else
                                    {
                                        _17083 = (_4892.z > 0.0) ? 4 : 5;
                                    }
                                    _17081 = _17083;
                                }
                                float3 _17086;
                                float3 _17091;
                                if (_17081 == 0)
                                {
                                    _17091 = float3(0.0, -1.0, 0.0);
                                    _17086 = float3(0.0, 0.0, -1.0);
                                }
                                else
                                {
                                    float3 _17087;
                                    float3 _17092;
                                    if (_17081 == 1)
                                    {
                                        _17092 = float3(0.0, -1.0, 0.0);
                                        _17087 = float3(0.0, 0.0, 1.0);
                                    }
                                    else
                                    {
                                        float3 _17088;
                                        float3 _17093;
                                        if (_17081 == 2)
                                        {
                                            _17093 = float3(0.0, 0.0, 1.0);
                                            _17088 = float3(1.0, 0.0, 0.0);
                                        }
                                        else
                                        {
                                            bool _5140 = _17081 == 3;
                                            float3 _17089;
                                            if (_5140)
                                            {
                                                _17089 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                _17089 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_17081 == 4));
                                            }
                                            _17093 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_5140));
                                            _17088 = _17089;
                                        }
                                        _17092 = _17093;
                                        _17087 = _17088;
                                    }
                                    _17091 = _17092;
                                    _17086 = _17087;
                                }
                                float2 _4910 = float2(0.5) / _4841;
                                float2 _4913 = _4848 + _4910;
                                float2 _4919 = (_4848 + float2(0.03125)) - _4910;
                                float _4926 = _4663 * fast::clamp(1.0 - (_3458 * 0.00048828125), 0.0, 1.0);
                                int _17096;
                                if (_4926 > 0.300000011920928955078125)
                                {
                                    _17096 = 1;
                                }
                                else
                                {
                                    _17096 = (_4926 > 0.100000001490116119384765625) ? 2 : 4;
                                }
                                int _4939 = max(1, (_328._m18 / _17096));
                                float _17098;
                                _17098 = 0.0;
                                float _5013;
                                for (int _17097 = 0; _17097 < _4939; _17098 = _5013, _17097++)
                                {
                                    float3 _4985 = _4892 + (((_17086 * ((_4054 * _2414[_17097].x) - (_4052 * _2414[_17097].y))) - (_17091 * ((_4052 * _2414[_17097].x) + (_4054 * _2414[_17097].y)))) * _4870);
                                    float3 _5157 = abs(_4985);
                                    float _5159 = _5157.x;
                                    float _5161 = _5157.y;
                                    bool _5162 = _5159 >= _5161;
                                    bool _5170;
                                    if (_5162)
                                    {
                                        _5170 = _5159 >= _5157.z;
                                    }
                                    else
                                    {
                                        _5170 = _5162;
                                    }
                                    float _17099;
                                    float _17104;
                                    float _17109;
                                    int _17114;
                                    if (_5170)
                                    {
                                        bool _5176 = _4985.x > 0.0;
                                        float _17100;
                                        if (_5176)
                                        {
                                            _17100 = -_4985.z;
                                        }
                                        else
                                        {
                                            _17100 = _4985.z;
                                        }
                                        _17114 = _5176 ? 0 : 1;
                                        _17109 = _5159;
                                        _17104 = -_4985.y;
                                        _17099 = _17100;
                                    }
                                    else
                                    {
                                        bool _5196 = _5161 >= _5159;
                                        bool _5204;
                                        if (_5196)
                                        {
                                            _5204 = _5161 >= _5157.z;
                                        }
                                        else
                                        {
                                            _5204 = _5196;
                                        }
                                        float _17101;
                                        float _17106;
                                        float _17111;
                                        int _17116;
                                        if (_5204)
                                        {
                                            bool _5210 = _4985.y > 0.0;
                                            float _17107;
                                            if (_5210)
                                            {
                                                _17107 = _4985.z;
                                            }
                                            else
                                            {
                                                _17107 = -_4985.z;
                                            }
                                            _17116 = _5210 ? 2 : 3;
                                            _17111 = _5161;
                                            _17106 = _17107;
                                            _17101 = _4985.x;
                                        }
                                        else
                                        {
                                            bool _5228 = _4985.z > 0.0;
                                            float _17103;
                                            if (_5228)
                                            {
                                                _17103 = _4985.x;
                                            }
                                            else
                                            {
                                                _17103 = -_4985.x;
                                            }
                                            _17116 = _5228 ? 4 : 5;
                                            _17111 = _5157.z;
                                            _17106 = -_4985.y;
                                            _17101 = _17103;
                                        }
                                        _17114 = _17116;
                                        _17109 = _17111;
                                        _17104 = _17106;
                                        _17099 = _17101;
                                    }
                                    float2 _5253 = (float2(_17099, _17104) / float2(2.0 * _17109)) + float2(0.5);
                                    _5253.y = 1.0 - _5253.y;
                                    float3 _5009 = float3(fast::clamp(_4848 + (_5253 * float2(0.03125)), _4913, _4919), _4898);
                                    float _17119;
                                    do
                                    {
                                        if (_17114 == 0)
                                        {
                                            _17119 = _2147.sample_compare(_2147Smplr, _5009.xy, _4898);
                                            break;
                                        }
                                        else
                                        {
                                            if (_17114 == 1)
                                            {
                                                _17119 = _2158.sample_compare(_2158Smplr, _5009.xy, _4898);
                                                break;
                                            }
                                            else
                                            {
                                                if (_17114 == 2)
                                                {
                                                    _17119 = _2169.sample_compare(_2169Smplr, _5009.xy, _4898);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_17114 == 3)
                                                    {
                                                        _17119 = _2180.sample_compare(_2180Smplr, _5009.xy, _4898);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_17114 == 4)
                                                        {
                                                            _17119 = _2191.sample_compare(_2191Smplr, _5009.xy, _4898);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            _17119 = _2198.sample_compare(_2198Smplr, _5009.xy, _4898);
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
                                    _5013 = _17098 + _17119;
                                }
                                _17136 = _17098 / float(_4939);
                                break;
                            } while(false);
                            if (_17136 <= 0.0)
                            {
                                _17231 = _16626;
                                _17230 = _16623;
                                break;
                            }
                            float3 _5324 = fast::normalize(_4677 + _3453);
                            float _5335 = 1.0 - fast::clamp(dot(_5324, _3453), 0.0, 1.0);
                            float _5338 = _5335 * _5335;
                            _17231 = _16626 + ((_4778 * _17078) * _17136);
                            _17230 = _16623 + (((_4778 * _17136) * (_15226.xyz + (fast::max(float3(0.0), float3(fast::clamp(50.0 * fast::max(_4159, fast::max(_4161, _4163)), 0.0, 1.0)) - _15226.xyz) * ((_5338 * _5338) * _5335)))) * ((((_16607.w + 8.0) * 0.125) * powr(fast::max(0.0, dot(_5324, _16608)), _16607.w)) * _17078));
                            break;
                        } while(false);
                    }
                    _16625 = _16626;
                    _16622 = _16623;
                }
                else
                {
                    _16625 = float3(0.0);
                    _16622 = float3(0.0);
                }
                float3 _16621;
                float3 _16624;
                _16624 = _16625;
                _16621 = _16622;
                spvUnsafeArray<uint4, 4> _4327;
                float3 _17423;
                float3 _17424;
                for (int _16612 = 0; _16612 < _2876._m0; _16624 = _17424, _16621 = _17423, _16612++)
                {
                    _4327[0] = _2883._m0[0u];
                    _4327[1] = _2883._m0[1u];
                    _4327[2] = _2883._m0[2u];
                    _4327[3] = _2883._m0[3u];
                    if ((_4327[_16612 >> 7][(_16612 >> 5) & 3] & (1u << uint(_16612 & 31))) != 0u)
                    {
                        float3 _17050;
                        float3 _17051;
                        do
                        {
                            float3 _5423 = _2876._m1[_16612]._m0.xyz - _3448._m0;
                            float _5432 = fast::clamp(1.0 - (length(_5423) / _2876._m1[_16612]._m0.w), 0.0, 1.0);
                            if (_5432 <= 0.0)
                            {
                                _17051 = _16624;
                                _17050 = _16621;
                                break;
                            }
                            float3 _5446 = fast::normalize(_328._m2 * float4(_5423, 0.0)).xyz;
                            float _5461 = dot(_5446, _16608);
                            float _16898;
                            if ((((_1020._m7 & 112) != int(0u)) || ((_1020._m7 & 8) != int(0u))) || (_1020._m13 != 0))
                            {
                                _16898 = abs(_5461);
                            }
                            else
                            {
                                _16898 = fast::max(0.0, _5461);
                            }
                            if ((_5432 * _16898) <= 0.0)
                            {
                                _17051 = _16624;
                                _17050 = _16621;
                                break;
                            }
                            float3 _5534 = (_2876._m1[_16612]._m1.xyz * _2876._m1[_16612]._m1.w) * _328._m13;
                            float3 _5547 = powr(fast::max(mix(float3(dot(_5534, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _5534, float3(_328._m14)) * _5432, float3(0.0)), float3(2.2000000476837158203125));
                            float _16956;
                            do
                            {
                                if (_2876._m1[_16612]._m2.x < 0.0)
                                {
                                    _16956 = 1.0;
                                    break;
                                }
                                float2 _5610 = float2(int2(_2147.get_width(), _2147.get_height()));
                                float2 _5617 = _2876._m1[_16612]._m2 / _5610;
                                float3 _5627 = _3448._m0 - _2876._m1[_16612]._m0.xyz;
                                float _5639 = ((_2876._m1[_16612]._m0.w * 3.0) * (length(_5627) / _2876._m1[_16612]._m0.w)) * 0.004999999888241291046142578125;
                                float3 _5661 = (_3448._m0 + ((_3448._m1 * _5639) * (1.0 - fast::max(dot(_3448._m1, fast::normalize(-_5627)), 0.0)))) - _2876._m1[_16612]._m0.xyz;
                                float _5667 = length(_5661) / _2876._m1[_16612]._m0.w;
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
                                int _16901;
                                if (_5811)
                                {
                                    _16901 = (_5661.x > 0.0) ? 0 : 1;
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
                                    int _16903;
                                    if (_5845)
                                    {
                                        _16903 = (_5661.y > 0.0) ? 2 : 3;
                                    }
                                    else
                                    {
                                        _16903 = (_5661.z > 0.0) ? 4 : 5;
                                    }
                                    _16901 = _16903;
                                }
                                float3 _16906;
                                float3 _16911;
                                if (_16901 == 0)
                                {
                                    _16911 = float3(0.0, -1.0, 0.0);
                                    _16906 = float3(0.0, 0.0, -1.0);
                                }
                                else
                                {
                                    float3 _16907;
                                    float3 _16912;
                                    if (_16901 == 1)
                                    {
                                        _16912 = float3(0.0, -1.0, 0.0);
                                        _16907 = float3(0.0, 0.0, 1.0);
                                    }
                                    else
                                    {
                                        float3 _16908;
                                        float3 _16913;
                                        if (_16901 == 2)
                                        {
                                            _16913 = float3(0.0, 0.0, 1.0);
                                            _16908 = float3(1.0, 0.0, 0.0);
                                        }
                                        else
                                        {
                                            bool _5909 = _16901 == 3;
                                            float3 _16909;
                                            if (_5909)
                                            {
                                                _16909 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                _16909 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_16901 == 4));
                                            }
                                            _16913 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_5909));
                                            _16908 = _16909;
                                        }
                                        _16912 = _16913;
                                        _16907 = _16908;
                                    }
                                    _16911 = _16912;
                                    _16906 = _16907;
                                }
                                float2 _5679 = float2(0.5) / _5610;
                                float2 _5682 = _5617 + _5679;
                                float2 _5688 = (_5617 + float2(0.03125)) - _5679;
                                float _5695 = _5432 * fast::clamp(1.0 - (_3458 * 0.00048828125), 0.0, 1.0);
                                int _16916;
                                if (_5695 > 0.300000011920928955078125)
                                {
                                    _16916 = 1;
                                }
                                else
                                {
                                    _16916 = (_5695 > 0.100000001490116119384765625) ? 2 : 4;
                                }
                                int _5708 = max(1, (_328._m18 / _16916));
                                float _16918;
                                _16918 = 0.0;
                                float _5782;
                                for (int _16917 = 0; _16917 < _5708; _16918 = _5782, _16917++)
                                {
                                    float3 _5754 = _5661 + (((_16906 * ((_4054 * _2414[_16917].x) - (_4052 * _2414[_16917].y))) - (_16911 * ((_4052 * _2414[_16917].x) + (_4054 * _2414[_16917].y)))) * _5639);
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
                                    float _16919;
                                    float _16924;
                                    float _16929;
                                    int _16934;
                                    if (_5939)
                                    {
                                        bool _5945 = _5754.x > 0.0;
                                        float _16920;
                                        if (_5945)
                                        {
                                            _16920 = -_5754.z;
                                        }
                                        else
                                        {
                                            _16920 = _5754.z;
                                        }
                                        _16934 = _5945 ? 0 : 1;
                                        _16929 = _5928;
                                        _16924 = -_5754.y;
                                        _16919 = _16920;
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
                                        float _16921;
                                        float _16926;
                                        float _16931;
                                        int _16936;
                                        if (_5973)
                                        {
                                            bool _5979 = _5754.y > 0.0;
                                            float _16927;
                                            if (_5979)
                                            {
                                                _16927 = _5754.z;
                                            }
                                            else
                                            {
                                                _16927 = -_5754.z;
                                            }
                                            _16936 = _5979 ? 2 : 3;
                                            _16931 = _5930;
                                            _16926 = _16927;
                                            _16921 = _5754.x;
                                        }
                                        else
                                        {
                                            bool _5997 = _5754.z > 0.0;
                                            float _16923;
                                            if (_5997)
                                            {
                                                _16923 = _5754.x;
                                            }
                                            else
                                            {
                                                _16923 = -_5754.x;
                                            }
                                            _16936 = _5997 ? 4 : 5;
                                            _16931 = _5926.z;
                                            _16926 = -_5754.y;
                                            _16921 = _16923;
                                        }
                                        _16934 = _16936;
                                        _16929 = _16931;
                                        _16924 = _16926;
                                        _16919 = _16921;
                                    }
                                    float2 _6022 = (float2(_16919, _16924) / float2(2.0 * _16929)) + float2(0.5);
                                    _6022.y = 1.0 - _6022.y;
                                    float3 _5778 = float3(fast::clamp(_5617 + (_6022 * float2(0.03125)), _5682, _5688), _5667);
                                    float _16939;
                                    do
                                    {
                                        if (_16934 == 0)
                                        {
                                            _16939 = _2147.sample_compare(_2147Smplr, _5778.xy, _5667);
                                            break;
                                        }
                                        else
                                        {
                                            if (_16934 == 1)
                                            {
                                                _16939 = _2158.sample_compare(_2158Smplr, _5778.xy, _5667);
                                                break;
                                            }
                                            else
                                            {
                                                if (_16934 == 2)
                                                {
                                                    _16939 = _2169.sample_compare(_2169Smplr, _5778.xy, _5667);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_16934 == 3)
                                                    {
                                                        _16939 = _2180.sample_compare(_2180Smplr, _5778.xy, _5667);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_16934 == 4)
                                                        {
                                                            _16939 = _2191.sample_compare(_2191Smplr, _5778.xy, _5667);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            _16939 = _2198.sample_compare(_2198Smplr, _5778.xy, _5667);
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
                                    _5782 = _16918 + _16939;
                                }
                                _16956 = _16918 / float(_5708);
                                break;
                            } while(false);
                            if (_16956 <= 0.0)
                            {
                                _17051 = _16624;
                                _17050 = _16621;
                                break;
                            }
                            float3 _6093 = fast::normalize(_5446 + _3453);
                            float _6104 = 1.0 - fast::clamp(dot(_6093, _3453), 0.0, 1.0);
                            float _6107 = _6104 * _6104;
                            _17051 = _16624 + ((_5547 * _16898) * _16956);
                            _17050 = _16621 + (((_5547 * _16956) * (_15226.xyz + (fast::max(float3(0.0), float3(fast::clamp(50.0 * fast::max(_4159, fast::max(_4161, _4163)), 0.0, 1.0)) - _15226.xyz) * ((_6107 * _6107) * _6104)))) * ((((_16607.w + 8.0) * 0.125) * powr(fast::max(0.0, dot(_6093, _16608)), _16607.w)) * _16898));
                            break;
                        } while(false);
                        _17424 = _17051;
                        _17423 = _17050;
                    }
                    else
                    {
                        _17424 = _16624;
                        _17423 = _16621;
                    }
                }
                float3 _16675;
                do
                {
                    float4 _6241 = _1408.sample(_1408Smplr, _3448._m7);
                    float3 _6249 = ((_6241.xyz * 2.0) - float3(1.0)) * _328._m15;
                    float _6167 = length(_6249);
                    if (_6167 == 0.0)
                    {
                        _16675 = _16624;
                        break;
                    }
                    float _6193 = _6167 * ((dot(_3448._m3, fast::normalize(float3x3(_328._m2[0].xyz, _328._m2[1].xyz, _328._m2[2].xyz) * _6249)) < (-0.25)) ? 0.25 : 1.0);
                    if (_6193 == 0.0)
                    {
                        _16675 = _16624;
                        break;
                    }
                    float3 _6209 = (_3448._m0 * 0.0500000007450580596923828125) + float3(float(_328._m11) * 0.0005000000237487256526947021484375);
                    float3 _6264 = floor(_6209);
                    float3 _6267 = _6209 - _6264;
                    float3 _6275 = (_6267 * _6267) * (float3(3.0) - (_6267 * 2.0));
                    float3 _6349 = fract(_6264 * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6358 = _6349 + float3(dot(_6349, _6349.yxz + float3(19.1900005340576171875)));
                    float _6360 = _6358.x;
                    float _6362 = _6358.y;
                    float _6365 = _6358.z;
                    float3 _6392 = fract((_6264 + float3(1.0, 0.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6401 = _6392 + float3(dot(_6392, _6392.yxz + float3(19.1900005340576171875)));
                    float _6403 = _6401.x;
                    float _6405 = _6401.y;
                    float _6408 = _6401.z;
                    float _6289 = _6275.x;
                    float3 _6435 = fract((_6264 + float3(0.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6444 = _6435 + float3(dot(_6435, _6435.yxz + float3(19.1900005340576171875)));
                    float _6446 = _6444.x;
                    float _6448 = _6444.y;
                    float _6451 = _6444.z;
                    float3 _6478 = fract((_6264 + float3(1.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6487 = _6478 + float3(dot(_6478, _6478.yxz + float3(19.1900005340576171875)));
                    float _6489 = _6487.x;
                    float _6491 = _6487.y;
                    float _6494 = _6487.z;
                    float _6307 = _6275.z;
                    float3 _6521 = fract((_6264 + float3(0.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6530 = _6521 + float3(dot(_6521, _6521.yxz + float3(19.1900005340576171875)));
                    float _6532 = _6530.x;
                    float _6534 = _6530.y;
                    float _6537 = _6530.z;
                    float3 _6564 = fract((_6264 + float3(1.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6573 = _6564 + float3(dot(_6564, _6564.yxz + float3(19.1900005340576171875)));
                    float _6575 = _6573.x;
                    float _6577 = _6573.y;
                    float _6580 = _6573.z;
                    float3 _6607 = fract((_6264 + float3(0.0, 1.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6616 = _6607 + float3(dot(_6607, _6607.yxz + float3(19.1900005340576171875)));
                    float _6618 = _6616.x;
                    float _6620 = _6616.y;
                    float _6623 = _6616.z;
                    float3 _6650 = fract((_6264 + float3(1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6659 = _6650 + float3(dot(_6650, _6650.yxz + float3(19.1900005340576171875)));
                    float _6661 = _6659.x;
                    float _6663 = _6659.y;
                    float _6666 = _6659.z;
                    float _6344 = mix(mix(mix(dot(_6267, float3(-1.0) + (fract(float3((_6360 + _6362) * _6365, (_6360 + _6365) * _6362, (_6362 + _6365) * _6360)) * 2.0)), dot(_6267 - float3(1.0, 0.0, 0.0), float3(-1.0) + (fract(float3((_6403 + _6405) * _6408, (_6403 + _6408) * _6405, (_6405 + _6408) * _6403)) * 2.0)), _6289), mix(dot(_6267 - float3(0.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_6446 + _6448) * _6451, (_6446 + _6451) * _6448, (_6448 + _6451) * _6446)) * 2.0)), dot(_6267 - float3(1.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_6489 + _6491) * _6494, (_6489 + _6494) * _6491, (_6491 + _6494) * _6489)) * 2.0)), _6289), _6307), mix(mix(dot(_6267 - float3(0.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_6532 + _6534) * _6537, (_6532 + _6537) * _6534, (_6534 + _6537) * _6532)) * 2.0)), dot(_6267 - float3(1.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_6575 + _6577) * _6580, (_6575 + _6580) * _6577, (_6577 + _6580) * _6575)) * 2.0)), _6289), mix(dot(_6267 - float3(0.0, 1.0, 1.0), float3(-1.0) + (fract(float3((_6618 + _6620) * _6623, (_6618 + _6623) * _6620, (_6620 + _6623) * _6618)) * 2.0)), dot(_6267 - float3(1.0), float3(-1.0) + (fract(float3((_6661 + _6663) * _6666, (_6661 + _6666) * _6663, (_6663 + _6666) * _6661)) * 2.0)), _6289), _6307), _6275.y);
                    _16675 = _16624 + fast::max(float3(0.0), ((_4483 + _16624) * _6193) * fast::clamp(powr(1.019999980926513671875 - abs(_6344), 5.0), 0.0, 1.0));
                    break;
                } while(false);
                bool _6712 = (_1020._m7 & 112) != int(0u);
                bool _6716 = (_1020._m7 & 8) != int(0u);
                bool _6719 = _1020._m13 != 0;
                float3 _16677;
                float3 _16678;
                _16678 = _16675;
                _16677 = _16621;
                float3 _17437;
                float3 _17438;
                float _17583;
                float _16816;
                for (int _16676 = 0; _16676 < _328._m27; _16816 = _17583, _16678 = _17438, _16677 = _17437, _16676++)
                {
                    float3 _6739 = fast::normalize(_328._m2 * float4(_328._m29[_16676]._m0.xyz, 0.0)).xyz;
                    float _6743 = dot(_6739, _16608);
                    float _16784;
                    if ((_6712 || _6716) || _6719)
                    {
                        _16784 = abs(_6743);
                    }
                    else
                    {
                        _16784 = fast::max(0.0, _6743);
                    }
                    if (_16784 <= 0.0)
                    {
                        _17583 = _16816;
                        _17438 = _16678;
                        _17437 = _16677;
                        continue;
                    }
                    float _16827;
                    if (_328._m29[_16676]._m5 > 0.0)
                    {
                        float _6859 = mix(1.0, _1602.sample(_1602Smplr, (((_3448._m0.xy + (_328._m41.xy * (_328._m41.z - _3448._m0.z))) - _328._m40.xy) * _328._m40.zw), level(0.0)).x, _328._m29[_16676]._m5 * fast::clamp(1.0 - ((_3448._m0.z - _328._m41.z) * _328._m41.w), 0.0, 1.0));
                        if (_6859 <= 0.0)
                        {
                            _17583 = _16816;
                            _17438 = _16678;
                            _17437 = _16677;
                            continue;
                        }
                        _16827 = _6859;
                    }
                    else
                    {
                        _16827 = 1.0;
                    }
                    float _16811;
                    do
                    {
                        if (_328._m29[_16676]._m3 == 0)
                        {
                            _16811 = 1.0;
                            break;
                        }
                        float2 _6911 = float2(1.0) / float2(int3(_1717.get_width(), _1717.get_height(), _1717.get_array_size()).xy);
                        bool _16803;
                        float _16812;
                        int _16787 = 0;
                        for (;;)
                        {
                            if (_16787 < _328._m29[_16676]._m3)
                            {
                                int _6994 = _16787 / 4;
                                int _6996 = spvSMod(_16787, 4);
                                float4 _7012 = _328._m29[_16676]._m7[_16787] * float4(_3448._m0 + (_4429 * _328._m29[_16676]._m2[_6994][_6996]), 1.0);
                                float _7015 = _7012.x * 0.5;
                                float _7016 = _7015 + 0.5;
                                float _7019 = _7012.y * 0.5;
                                float _7020 = 0.5 - _7019;
                                float _7022 = _7012.z;
                                float3 _7023 = float3(_7016, _7020, _7022);
                                float _7039 = _6911.x * 2.0;
                                float _7040 = fast::min(fast::min(_7016, _7020), fast::min(0.5 - _7015, _7019 + 0.5)) - _7039;
                                if ((isunordered(_7040, 0.0) || _7040 < 0.0))
                                {
                                    _16787++;
                                    continue;
                                }
                                float _7088 = float(_328._m29[_16676]._m4 + _16787);
                                int _16788;
                                float _16789;
                                _16789 = 0.0;
                                _16788 = -1;
                                float _16810;
                                for (; _16788 <= 1; _16789 = _16810, _16788++)
                                {
                                    _16810 = _16789;
                                    for (int _16808 = -1; _16808 <= 1; )
                                    {
                                        float4 _7115 = float4(_7023.xy + (float2(float(_16788), float(_16808)) * _6911), _7088, _7022);
                                        _16810 += _1717.sample_compare(_1717Smplr, _7115.xy, uint(rint(_7115.z)), _7022);
                                        _16808++;
                                        continue;
                                    }
                                }
                                float _7129 = _16789 * 0.111111111938953399658203125;
                                int _7060 = _16787 + 1;
                                bool _7066 = _328._m29[_16676]._m6 > 0.0;
                                float _16790;
                                if ((_7060 == _328._m29[_16676]._m3) && _7066)
                                {
                                    _16790 = mix(1.0, _7129, fast::clamp(_7040 / _328._m29[_16676]._m6, 0.0, 1.0));
                                }
                                else
                                {
                                    _16790 = _7129;
                                }
                                float _6936 = _7040 * 10.0;
                                bool _6938 = _6936 < 1.0;
                                bool _6945;
                                if (_6938)
                                {
                                    _6945 = _7060 < _328._m29[_16676]._m3;
                                }
                                else
                                {
                                    _6945 = _6938;
                                }
                                float _16800;
                                if (_6945)
                                {
                                    float4 _7154 = _328._m29[_16676]._m7[_7060] * float4(_3448._m0 + (_4429 * _328._m29[_16676]._m2[_7060 / 4][spvSMod(_7060, 4)]), 1.0);
                                    float _7157 = _7154.x * 0.5;
                                    float _7158 = _7157 + 0.5;
                                    float _7161 = _7154.y * 0.5;
                                    float _7162 = 0.5 - _7161;
                                    float _7164 = _7154.z;
                                    float3 _7165 = float3(_7158, _7162, _7164);
                                    float _7182 = fast::min(fast::min(_7158, _7162), fast::min(0.5 - _7157, _7161 + 0.5)) - _7039;
                                    float _16801;
                                    if (_7182 >= 0.0)
                                    {
                                        float _7230 = float(_328._m29[_16676]._m4 + _7060);
                                        int _16795;
                                        float _16796;
                                        _16796 = 0.0;
                                        _16795 = -1;
                                        float _16807;
                                        for (; _16795 <= 1; _16796 = _16807, _16795++)
                                        {
                                            _16807 = _16796;
                                            for (int _16805 = -1; _16805 <= 1; )
                                            {
                                                float4 _7257 = float4(_7165.xy + (float2(float(_16795), float(_16805)) * _6911), _7230, _7164);
                                                _16807 += _1717.sample_compare(_1717Smplr, _7257.xy, uint(rint(_7257.z)), _7164);
                                                _16805++;
                                                continue;
                                            }
                                        }
                                        float _7271 = _16796 * 0.111111111938953399658203125;
                                        float _16797;
                                        if (((_16787 + 2) == _328._m29[_16676]._m3) && _7066)
                                        {
                                            _16797 = mix(1.0, _7271, fast::clamp(_7182 / _328._m29[_16676]._m6, 0.0, 1.0));
                                        }
                                        else
                                        {
                                            _16797 = _7271;
                                        }
                                        _16801 = mix(_16797, _16790, _6936);
                                    }
                                    else
                                    {
                                        float _16802;
                                        if (_7066)
                                        {
                                            _16802 = mix(1.0, _16790, _6936);
                                        }
                                        else
                                        {
                                            _16802 = _16790;
                                        }
                                        _16801 = _16802;
                                    }
                                    _16800 = _16801;
                                }
                                else
                                {
                                    _16800 = _16790;
                                }
                                _16812 = _16800;
                                _16803 = true;
                                break;
                            }
                            else
                            {
                                _16812 = _16816;
                                _16803 = false;
                                break;
                            }
                        }
                        if (_16803)
                        {
                            _16811 = _16812;
                            break;
                        }
                        _16811 = 1.0;
                        break;
                    } while(false);
                    float _6785 = _16827 * _16811;
                    if (_6785 <= 0.0)
                    {
                        _17583 = _16811;
                        _17438 = _16678;
                        _17437 = _16677;
                        continue;
                    }
                    float3 _7291 = (_328._m29[_16676]._m1.xyz * _328._m29[_16676]._m1.w) * _328._m13;
                    float3 _7304 = powr(fast::max(mix(float3(dot(_7291, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _7291, float3(_328._m14)), float3(0.0)), float3(2.2000000476837158203125));
                    float3 _7319 = fast::normalize(_6739 + _3453);
                    float _7330 = 1.0 - fast::clamp(dot(_7319, _3453), 0.0, 1.0);
                    float _7333 = _7330 * _7330;
                    _17583 = _16811;
                    _17438 = _16678 + ((_7304 * _16784) * _6785);
                    _17437 = _16677 + (((_7304 * _6785) * (_15226.xyz + (fast::max(float3(0.0), float3(fast::clamp(50.0 * fast::max(_4159, fast::max(_4161, _4163)), 0.0, 1.0)) - _15226.xyz) * ((_7333 * _7333) * _7330)))) * ((((_16607.w + 8.0) * 0.125) * powr(fast::max(0.0, dot(_7319, _16608)), _16607.w)) * _16784));
                }
                _16704 = _16608;
                _16700 = _15226;
                _16685 = _16677;
                _16680 = _16678;
                _16679 = _4483;
            }
            else
            {
                _16704 = _15817;
                _16700 = _15836;
                _16685 = float3(0.0);
                _16680 = float3(0.0);
                _16679 = float3(0.0);
            }
            float3 _16694;
            float3 _16695;
            float3 _16696;
            if (_4040 > 0.0)
            {
                float3 _4078 = float3(_4040);
                bool _7399;
                if (_3468)
                {
                    _7399 = (_1020._m7 & 120) == 0;
                }
                else
                {
                    _7399 = _3468;
                }
                float3 _7402 = fast::normalize(_3448._m1);
                float3 _16682;
                _16682 = float3(0.0);
                float3 _17439;
                for (int _16681 = 0; _16681 < _328._m27; _16682 = _17439, _16681++)
                {
                    float _7415 = dot(_328._m29[_16681]._m0.xyz, _7402);
                    float _16762;
                    if (_7399)
                    {
                        _16762 = fast::max(0.0, _7415);
                    }
                    else
                    {
                        _16762 = abs(_7415);
                    }
                    if (_16762 <= 0.0)
                    {
                        _17439 = _16682;
                        continue;
                    }
                    float _16764;
                    if (_328._m29[_16681]._m5 > 0.0)
                    {
                        _16764 = mix(1.0, _1602.sample(_1602Smplr, (((_3448._m0.xy + (_328._m41.xy * (_328._m41.z - _3448._m0.z))) - _328._m40.xy) * _328._m40.zw), level(0.0)).x, _328._m29[_16681]._m5 * fast::clamp(1.0 - ((_3448._m0.z - _328._m41.z) * _328._m41.w), 0.0, 1.0));
                    }
                    else
                    {
                        _16764 = 1.0;
                    }
                    float _16777;
                    if (_16764 > 0.0)
                    {
                        float _16767;
                        do
                        {
                            int _7531 = _328._m29[_16681]._m3 - 1;
                            if (_7531 < 0)
                            {
                                _16767 = 1.0;
                                break;
                            }
                            float4 _7612 = _328._m29[_16681]._m7[_7531] * float4(_3448._m0 + (_7402 * _328._m29[_16681]._m2[_7531 / 4][spvSMod(_7531, 4)]), 1.0);
                            float _7615 = _7612.x * 0.5;
                            float _7616 = _7615 + 0.5;
                            float _7619 = _7612.y * 0.5;
                            float _7620 = 0.5 - _7619;
                            float _7622 = _7612.z;
                            float _7640 = fast::min(fast::min(_7616, _7620), fast::min(0.5 - _7615, _7619 + 0.5)) - ((float2(1.0) / float2(int3(_1717.get_width(), _1717.get_height(), _1717.get_array_size()).xy)).x * 2.0);
                            if ((isunordered(_7640, 0.0) || _7640 < 0.0))
                            {
                                _16767 = 1.0;
                                break;
                            }
                            float4 _7567 = float4(_7616, _7620, float(_328._m29[_16681]._m4 + _7531), _7622);
                            float _7569 = _1717.sample_compare(_1717Smplr, _7567.xy, uint(rint(_7567.z)), _7622);
                            float _16766;
                            if (_328._m29[_16681]._m6 > 0.0)
                            {
                                _16766 = mix(1.0, _7569, fast::clamp(_7640 / _328._m29[_16681]._m6, 0.0, 1.0));
                            }
                            else
                            {
                                _16766 = _7569;
                            }
                            _16767 = _16766;
                            break;
                        } while(false);
                        _16777 = _16764 * _16767;
                    }
                    else
                    {
                        _16777 = _16764;
                    }
                    float3 _7662 = (_328._m29[_16681]._m1.xyz * _328._m29[_16681]._m1.w) * _328._m13;
                    _17439 = _16682 + ((powr(fast::max(mix(float3(dot(_7662, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _7662, float3(_328._m14)), float3(0.0)), float3(2.2000000476837158203125)) * _16762) * _16777);
                }
                _16696 = mix(_16679, _3448._m9, _4078);
                _16695 = mix(_16680, _3448._m10 + _16682, _4078);
                _16694 = _16685 * (1.0 - _4040);
            }
            else
            {
                _16696 = _16679;
                _16695 = _16680;
                _16694 = _16685;
            }
            float _4018 = 1.0 - (in.m_3420 * _328._m16);
            float4 _3589 = out.m_3442;
            float3 _7696 = powr(fast::max((powr(fast::max(_3589.xyz, float3(0.0)), float3(2.2000000476837158203125)) * ((_16696 * _4018) + _16695)) + _16694, float3(0.0)), float3(0.4545454680919647216796875));
            out.m_3442.x = _7696.x;
            out.m_3442.y = _7696.y;
            out.m_3442.z = _7696.z;
            if ((_1020._m7 & 65536) != int(0u))
            {
                float3 _16747;
                do
                {
                    float _7725 = 1.0 - _4040;
                    if (_7725 <= 0.0)
                    {
                        _16747 = out.m_3442.xyz;
                        break;
                    }
                    float3 _7736 = float3(_3448._m6, 2.0);
                    float4 _7737 = _995.sample(_995Smplr, _7736.xy, uint(rint(_7736.z)));
                    float3x3 _7749 = transpose(float3x3(_328._m2[0].xyz, _328._m2[1].xyz, _328._m2[2].xyz));
                    float3 _7756 = _7749 * reflect(-_3453, _16704);
                    float _7836 = _7756.z;
                    float _7862 = fast::max(dot(_7756, _328._m31.xyz), 0.0);
                    float _7866 = 1.0 - abs(_7836);
                    float _16744;
                    do
                    {
                        if (_328._m7.z <= 0.0)
                        {
                            _16744 = 0.0;
                            break;
                        }
                        float3 _7921 = fast::normalize(_7756);
                        float _7923 = _7921.z;
                        float _16743;
                        if (_7923 > 0.0)
                        {
                            float3 _7987 = -(_7749 * _328._m2[3].xyz);
                            float _7927 = _7987.z;
                            _16743 = fast::clamp((fast::max(_328._m35 - _7927, 0.0) + (_328._m37 * exp((-fast::max(fast::max(_7927, _328._m35) - _328._m35, 0.0)) / _328._m37))) / (_7923 * _328._m7.y), 0.0, 1.0);
                        }
                        else
                        {
                            _16743 = 1.0;
                        }
                        _16744 = ((_328._m6.w * _328._m34) * (1.0 - smoothstep(0.0, _328._m7.z, _7923))) * mix(_16743, 1.0, _328._m36);
                        break;
                    } while(false);
                    float3 _16746;
                    _16746 = float3(0.0);
                    for (int _16745 = 0; _16745 < _328._m27; )
                    {
                        float3 _8051 = (_328._m29[_16745]._m1.xyz * _328._m29[_16745]._m1.w) * _328._m13;
                        _16746 += (powr(fast::max(mix(float3(dot(_8051, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _8051, float3(_328._m14)), float3(0.0)), float3(2.2000000476837158203125)) * fast::max(_328._m29[_16745]._m0.z, 0.0));
                        _16745++;
                        continue;
                    }
                    float3 _7773 = mix(_16746 * float3(0.1500000059604644775390625, 0.1599999964237213134765625, 0.0900000035762786865234375), powr(fast::max(mix((_890.sample(_890Smplr, float3(-_7756.x, _7756.y, _7836), level(fast::clamp(7.0 - log2(_16700.w + 1.0), 0.0, 6.0))).xyz * _328._m30.xyz) + (_328._m33.xyz * ((((((_7862 * _7862) * _7862) * _7862) * _7866) * _7866) + (0.5 * powr(_7862, 64.0)))), _328._m6.xyz, float3(fast::max(_16744, _328._m6.w * _328._m30.w))), float3(0.0)), float3(2.2000000476837158203125)), float3(smoothstep(-0.100000001490116119384765625, 0.100000001490116119384765625, _7836)));
                    float _7786 = 1.0 - fast::clamp(dot(_16704, _3453), 0.0, 1.0);
                    float _7789 = _7786 * _7786;
                    _16747 = powr(fast::max(powr(fast::max(out.m_3442.xyz, float3(0.0)), float3(2.2000000476837158203125)) + (((((_16700.xyz + ((float3(1.0) - _16700.xyz) * ((_7789 * _7789) * _7786))) * mix(float3(dot(_7773, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _7773, float3(0.1500000059604644775390625))) * powr(_7737.w, 4.0)) * _4018) * _7725), float3(0.0)), float3(0.4545454680919647216796875));
                    break;
                } while(false);
                out.m_3442.x = _16747.x;
                out.m_3442.y = _16747.y;
                out.m_3442.z = _16747.z;
            }
            float4 _3623 = out.m_3442;
            float _8082 = _328._m6.w * _328._m34;
            float3 _8156 = transpose(float3x3(_328._m2[0].xyz, _328._m2[1].xyz, _328._m2[2].xyz)) * _328._m2[3].xyz;
            float3 _8157 = -_8156;
            float _8109 = _8157.z;
            float _8113 = fast::min(_8109, _3448._m0.z);
            float _8117 = fast::max(_8109, _3448._m0.z);
            float _8120 = _8117 - _8113;
            float _16753;
            if (_8120 > 1.0)
            {
                _16753 = ((fast::min(_8117, _328._m35) - fast::min(_8113, _328._m35)) + (_328._m37 * (exp((-fast::max(fast::max(_8113, _328._m35) - _328._m35, 0.0)) / _328._m37) - exp((-fast::max(fast::max(_8117, _328._m35) - _328._m35, 0.0)) / _328._m37)))) / _8120;
            }
            else
            {
                _16753 = exp((-fast::max((0.5 * (_8113 + _8117)) - _328._m35, 0.0)) / _328._m37);
            }
            float3 _3636 = mix(_3623.xyz, _328._m6.xyz, float3(_8082 * smoothstep(_328._m7.x, fast::max(_328._m7.y, _328._m7.x + 1.0), _3458 * mix(_16753, 1.0, _328._m36))));
            out.m_3442.x = _3636.x;
            out.m_3442.y = _3636.y;
            out.m_3442.z = _3636.z;
            float _16758;
            do
            {
                if (_328._m6.w <= 0.0)
                {
                    _16758 = 0.0;
                    break;
                }
                float _16754;
                do
                {
                    if (_328._m28.y <= 0.0)
                    {
                        _16754 = 0.0;
                        break;
                    }
                    _16754 = smoothstep(_328._m28.x, fast::max(_328._m28.y, _328._m28.x + 1.0), distance(_8157, _3448._m0));
                    break;
                } while(false);
                float _16757;
                do
                {
                    if (_328._m7.w <= 0.0)
                    {
                        _16757 = 0.0;
                        break;
                    }
                    float _16756;
                    _16756 = 0.0;
                    for (int _16755 = 0; _16755 < 16; )
                    {
                        float2 _8324 = mix(_8157.xy, _3448._m0.xy, float2((float(_16755) + 0.5) * 0.0625));
                        float2 _8335 = fast::min(_8324 - _328._m8.xy, _328._m8.zw - _8324);
                        _16756 += (1.0 - smoothstep(0.0, _328._m7.w, fast::min(_8335.x, _8335.y)));
                        _16755++;
                        continue;
                    }
                    _16757 = 1.0 - exp(-(((_16756 * 0.375) * distance(_8157.xy, _3448._m0.xy)) / _328._m7.w));
                    break;
                } while(false);
                _16758 = _328._m6.w * fast::max(_16754, _16757);
                break;
            } while(false);
            if (_16758 > 0.0)
            {
                float4 _3652 = out.m_3442;
                float3 _8375 = fast::normalize(_3448._m0 + _8156);
                float4 _8409 = _890.sample(_890Smplr, float3(-_8375.x, _8375.yz));
                float _8432 = fast::max(dot(_8375, _328._m31.xyz), 0.0);
                float _8436 = 1.0 - abs(_8375.z);
                float _16760;
                do
                {
                    if (_328._m7.z <= 0.0)
                    {
                        _16760 = 0.0;
                        break;
                    }
                    float3 _8491 = fast::normalize(_8375);
                    float _8493 = _8491.z;
                    float _16759;
                    if (_8493 > 0.0)
                    {
                        _16759 = fast::clamp((fast::max(_328._m35 - _8109, 0.0) + (_328._m37 * exp((-fast::max(fast::max(_8109, _328._m35) - _328._m35, 0.0)) / _328._m37))) / (_8493 * _328._m7.y), 0.0, 1.0);
                    }
                    else
                    {
                        _16759 = 1.0;
                    }
                    _16760 = (_8082 * (1.0 - smoothstep(0.0, _328._m7.z, _8493))) * mix(_16759, 1.0, _328._m36);
                    break;
                } while(false);
                float3 _3660 = mix(_3652.xyz, mix((_8409.xyz * _328._m30.xyz) + (_328._m33.xyz * ((((((_8432 * _8432) * _8432) * _8432) * _8436) * _8436) + (0.5 * powr(_8432, 64.0)))), _328._m6.xyz, float3(fast::max(_16760, _328._m6.w * _328._m30.w))), float3(_16758));
                out.m_3442.x = _3660.x;
                out.m_3442.y = _3660.y;
                out.m_3442.z = _3660.z;
            }
        }
        else
        {
            float4 _15796;
            if ((_1020._m13 & 33554432) == 33554432)
            {
                float3 _8623 = transpose(float3x3(_328._m2[0].xyz, _328._m2[1].xyz, _328._m2[2].xyz)) * _328._m2[3].xyz;
                float3 _8624 = -_8623;
                float3 _8579 = fast::normalize(_3448._m0 + _8623);
                float3 _8584 = faceforward(fast::normalize(_3448._m1), _8579, _3448._m1);
                float _8589 = fast::clamp(1.0 + dot(_8584, _8579), 0.0, 1.0);
                float3 _8592 = reflect(_8579, _8584);
                float4 _8640 = _890.sample(_890Smplr, float3(-_8592.x, _8592.yz));
                float _8663 = fast::max(dot(_8592, _328._m31.xyz), 0.0);
                float _8667 = 1.0 - abs(_8592.z);
                float _15795;
                do
                {
                    if (_328._m7.z <= 0.0)
                    {
                        _15795 = 0.0;
                        break;
                    }
                    float3 _8722 = fast::normalize(_8592);
                    float _8724 = _8722.z;
                    float _15794;
                    if (_8724 > 0.0)
                    {
                        float _8728 = _8624.z;
                        _15794 = fast::clamp((fast::max(_328._m35 - _8728, 0.0) + (_328._m37 * exp((-fast::max(fast::max(_8728, _328._m35) - _328._m35, 0.0)) / _328._m37))) / (_8724 * _328._m7.y), 0.0, 1.0);
                    }
                    else
                    {
                        _15794 = 1.0;
                    }
                    _15795 = ((_328._m6.w * _328._m34) * (1.0 - smoothstep(0.0, _328._m7.z, _8724))) * mix(_15794, 1.0, _328._m36);
                    break;
                } while(false);
                float3 _8651 = mix((_8640.xyz * _328._m30.xyz) + (_328._m33.xyz * ((((((_8663 * _8663) * _8663) * _8663) * _8667) * _8667) + (0.5 * powr(_8663, 64.0)))), _328._m6.xyz, float3(fast::max(_15795, _328._m6.w * _328._m30.w)));
                _15796 = float4(_8651, mix(0.07999999821186065673828125, 1.0, (((_8589 * _8589) * _8589) * _8589) * _8589)) * _3448._m8;
            }
            else
            {
                float4 _15793;
                do
                {
                    if ((_1020._m13 & 2048) == 2048)
                    {
                        _15793 = mix(_1126.sample(_1126Smplr, _3448._m6), _1130.sample(_1130Smplr, _3448._m6), float4(_1020._m20));
                        break;
                    }
                    _15793 = _1126.sample(_1126Smplr, _3448._m6);
                    break;
                } while(false);
                _15796 = _15793 * _3448._m8;
            }
            float4 _15799;
            if (_328._m26 == 2)
            {
                float3 _15797;
                do
                {
                    int3 _8886 = clamp(int3(floor(((_3448._m0 - _328._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_328._m5._m3.xyz) - int3(1));
                    int _8913 = (((((_8886.z * int(_328._m5._m3.y)) + _8886.y) * int(_328._m5._m3.x)) + _8886.x) * 2) + 1;
                    if (_1334._m0[_8913] < 3)
                    {
                        _15797 = float3(0.0, 0.20000000298023223876953125, 1.0);
                        break;
                    }
                    else
                    {
                        if (_1334._m0[_8913] < 6)
                        {
                            _15797 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                            break;
                        }
                        else
                        {
                            if (_1334._m0[_8913] < 9)
                            {
                                _15797 = float3(1.0, 0.60000002384185791015625, 0.0);
                                break;
                            }
                        }
                    }
                    _15797 = float3(1.0, 0.100000001490116119384765625, 0.0);
                    break;
                } while(false);
                float3 _8835 = _15797 * (0.5 + dot(_15796.xyz, float3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625)));
                float4 _15498 = _15796;
                _15498.x = _8835.x;
                _15498.y = _8835.y;
                _15498.z = _8835.z;
                _15799 = _15498;
            }
            else
            {
                _15799 = _15796;
            }
            out.m_3442 = _15799;
            if ((_1020._m13 & 65536) == 65536)
            {
                float _8950 = fast::clamp((_3458 - _328._m17) * 0.0078125, 0.0, 1.0);
                float3 _15967;
                float3 _15968;
                float3 _15973;
                if (_8950 < 1.0)
                {
                    float4 _15895;
                    float3 _15896;
                    if ((_1020._m13 & 131072) == 131072)
                    {
                        _15896 = fast::normalize(_3448._m3);
                        _15895 = float4(_15799.xyz, powr(1.0 + _1020._m10, 4.0));
                    }
                    else
                    {
                        float3 _9082 = float3(_3448._m6, 1.0);
                        float3 _9093 = float3(_1020._m9, _1020._m9, 1.0);
                        float3 _9116 = float3(_3448._m6, 2.0);
                        float4 _9117 = _995.sample(_995Smplr, _9116.xy, uint(rint(_9116.z)));
                        float2 _9138;
                        _9138.x = _995.calculate_clamped_lod(_995Smplr, _3448._m6);
                        _9138.y = _995.calculate_unclamped_lod(_995Smplr, _3448._m6);
                        float _9160 = powr(1.0 + (_1020._m10 * _9117.w), 4.0);
                        _15896 = fast::normalize(float3x3(_3448._m4, _3448._m5, _3448._m3) * (((_995.sample(_995Smplr, _9082.xy, uint(rint(_9082.z))).xyz * 2.0) - float3(1.0)) * _9093));
                        _15895 = float4(_9117.xyz, _9160 * fast::min(1.0 / (1.0 + (_9160 * ((1.0 / fast::clamp(length(((_995.sample(_995Smplr, _9082.xy, uint(rint(_9082.z)), level(0.0)).xyz * 2.0) - float3(1.0)) * _9093), 0.0, 1.0)) - 1.0))), 1.0 / (1.0 + (_9160 * ((1.0 / fast::clamp(length(((_995.sample(_995Smplr, _9082.xy, uint(rint(_9082.z)), level(fast::max(1.0, _9138.x))).xyz * 2.0) - float3(1.0)) * _9093), 0.0, 1.0)) - 1.0)))));
                    }
                    float3 _9216 = powr(fast::max(_15895.xyz, float3(0.0)), float3(2.2000000476837158203125));
                    float _9069 = _9216.x;
                    float4 _15505;
                    _15505.x = _9069;
                    float _9071 = _9216.y;
                    _15505.y = _9071;
                    float _9073 = _9216.z;
                    _15505.z = _9073;
                    float _9224 = fract(sin(dot(_3448._m0, float3(12.98980045318603515625, 78.233001708984375, 45.16400146484375))) * 43758.546875) * 6.28318500518798828125;
                    float _8962 = sin(_9224);
                    float _8964 = cos(_9224);
                    float3 _9339 = fast::normalize(_3448._m1);
                    float _9360 = 0.5 * _9339.z;
                    float4 _9398 = _1423.sample(_1423Smplr, _3448._m7);
                    float4 _9405 = _1423.sample(_1423Smplr, _3448._m7);
                    float _9370 = fast::max(0.25, _9398.y) * (1.0 - (_9405.x * _328._m16));
                    float3 _15898;
                    _15898 = float3(0.0);
                    for (int _15897 = 0; _15897 < _328._m27; )
                    {
                        float3 _9458 = (_328._m29[_15897]._m1.xyz * _328._m29[_15897]._m1.w) * _328._m13;
                        _15898 += (powr(fast::max(mix(float3(dot(_9458, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _9458, float3(_328._m14)), float3(0.0)), float3(2.2000000476837158203125)) * fast::max(_328._m29[_15897]._m0.z, 0.0));
                        _15897++;
                        continue;
                    }
                    float3 _9393 = (powr(fast::max((powr(float3(2.0) + _890.sample(_890Smplr, _9339, level(6.0)).xyz, float3(2.0)) * float3(_328._m12)) * _9370, float3(0.0)), float3(2.2000000476837158203125)) * mix(0.5, 1.0, 0.5 + _9360)) + (((_15898 * float3(0.1500000059604644775390625, 0.1599999964237213134765625, 0.0900000035762786865234375)) * powr(fast::max(float3(_9370), float3(0.0)), float3(2.2000000476837158203125))) * (0.5 - _9360));
                    float3 _15910;
                    float3 _15913;
                    if (_328._m23 == 0)
                    {
                        int3 _9499 = clamp(int3(floor(((_3448._m0 - _328._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_328._m5._m3.xyz) - int3(1));
                        int _9520 = ((((_9499.z * int(_328._m5._m3.y)) + _9499.y) * int(_328._m5._m3.x)) + _9499.x) * 2;
                        int _9526 = _9520 + 1;
                        float3 _15911;
                        float3 _15914;
                        _15914 = float3(0.0);
                        _15911 = float3(0.0);
                        float3 _16530;
                        float3 _16531;
                        for (int _15899 = 0; _15899 < _1334._m0[_9526]; _15914 = _16531, _15911 = _16530, _15899++)
                        {
                            int _9269 = _1334._m0[_9520] + _15899;
                            do
                            {
                                float3 _9564 = _2846._m1[_1351._m0[_9269]]._m0.xyz - _3448._m0;
                                float _9573 = fast::clamp(1.0 - (length(_9564) / _2846._m1[_1351._m0[_9269]]._m0.w), 0.0, 1.0);
                                if (_9573 <= 0.0)
                                {
                                    _16531 = _15914;
                                    _16530 = _15911;
                                    break;
                                }
                                float3 _9587 = fast::normalize(_328._m2 * float4(_9564, 0.0)).xyz;
                                float _9602 = dot(_9587, _15896);
                                float _16378;
                                if ((((_1020._m7 & 112) != int(0u)) || ((_1020._m7 & 8) != int(0u))) || (_1020._m13 != 0))
                                {
                                    _16378 = abs(_9602);
                                }
                                else
                                {
                                    _16378 = fast::max(0.0, _9602);
                                }
                                if ((_9573 * _16378) <= 0.0)
                                {
                                    _16531 = _15914;
                                    _16530 = _15911;
                                    break;
                                }
                                float3 _9675 = (_2846._m1[_1351._m0[_9269]]._m1.xyz * _2846._m1[_1351._m0[_9269]]._m1.w) * _328._m13;
                                float3 _9688 = powr(fast::max(mix(float3(dot(_9675, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _9675, float3(_328._m14)) * _9573, float3(0.0)), float3(2.2000000476837158203125));
                                float _16436;
                                do
                                {
                                    if (_2846._m1[_1351._m0[_9269]]._m2.x < 0.0)
                                    {
                                        _16436 = 1.0;
                                        break;
                                    }
                                    float2 _9751 = float2(int2(_2147.get_width(), _2147.get_height()));
                                    float2 _9758 = _2846._m1[_1351._m0[_9269]]._m2 / _9751;
                                    float3 _9768 = _3448._m0 - _2846._m1[_1351._m0[_9269]]._m0.xyz;
                                    float _9780 = ((_2846._m1[_1351._m0[_9269]]._m0.w * 3.0) * (length(_9768) / _2846._m1[_1351._m0[_9269]]._m0.w)) * 0.004999999888241291046142578125;
                                    float3 _9802 = (_3448._m0 + ((_3448._m1 * _9780) * (1.0 - fast::max(dot(_3448._m1, fast::normalize(-_9768)), 0.0)))) - _2846._m1[_1351._m0[_9269]]._m0.xyz;
                                    float _9808 = length(_9802) / _2846._m1[_1351._m0[_9269]]._m0.w;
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
                                    int _16381;
                                    if (_9952)
                                    {
                                        _16381 = (_9802.x > 0.0) ? 0 : 1;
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
                                        int _16383;
                                        if (_9986)
                                        {
                                            _16383 = (_9802.y > 0.0) ? 2 : 3;
                                        }
                                        else
                                        {
                                            _16383 = (_9802.z > 0.0) ? 4 : 5;
                                        }
                                        _16381 = _16383;
                                    }
                                    float3 _16386;
                                    float3 _16391;
                                    if (_16381 == 0)
                                    {
                                        _16391 = float3(0.0, -1.0, 0.0);
                                        _16386 = float3(0.0, 0.0, -1.0);
                                    }
                                    else
                                    {
                                        float3 _16387;
                                        float3 _16392;
                                        if (_16381 == 1)
                                        {
                                            _16392 = float3(0.0, -1.0, 0.0);
                                            _16387 = float3(0.0, 0.0, 1.0);
                                        }
                                        else
                                        {
                                            float3 _16388;
                                            float3 _16393;
                                            if (_16381 == 2)
                                            {
                                                _16393 = float3(0.0, 0.0, 1.0);
                                                _16388 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                bool _10050 = _16381 == 3;
                                                float3 _16389;
                                                if (_10050)
                                                {
                                                    _16389 = float3(1.0, 0.0, 0.0);
                                                }
                                                else
                                                {
                                                    _16389 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_16381 == 4));
                                                }
                                                _16393 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_10050));
                                                _16388 = _16389;
                                            }
                                            _16392 = _16393;
                                            _16387 = _16388;
                                        }
                                        _16391 = _16392;
                                        _16386 = _16387;
                                    }
                                    float2 _9820 = float2(0.5) / _9751;
                                    float2 _9823 = _9758 + _9820;
                                    float2 _9829 = (_9758 + float2(0.03125)) - _9820;
                                    float _9836 = _9573 * fast::clamp(1.0 - (_3458 * 0.00048828125), 0.0, 1.0);
                                    int _16396;
                                    if (_9836 > 0.300000011920928955078125)
                                    {
                                        _16396 = 1;
                                    }
                                    else
                                    {
                                        _16396 = (_9836 > 0.100000001490116119384765625) ? 2 : 4;
                                    }
                                    int _9849 = max(1, (_328._m18 / _16396));
                                    float _16398;
                                    _16398 = 0.0;
                                    float _9923;
                                    for (int _16397 = 0; _16397 < _9849; _16398 = _9923, _16397++)
                                    {
                                        float3 _9895 = _9802 + (((_16386 * ((_8964 * _2414[_16397].x) - (_8962 * _2414[_16397].y))) - (_16391 * ((_8962 * _2414[_16397].x) + (_8964 * _2414[_16397].y)))) * _9780);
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
                                        float _16399;
                                        float _16404;
                                        float _16409;
                                        int _16414;
                                        if (_10080)
                                        {
                                            bool _10086 = _9895.x > 0.0;
                                            float _16400;
                                            if (_10086)
                                            {
                                                _16400 = -_9895.z;
                                            }
                                            else
                                            {
                                                _16400 = _9895.z;
                                            }
                                            _16414 = _10086 ? 0 : 1;
                                            _16409 = _10069;
                                            _16404 = -_9895.y;
                                            _16399 = _16400;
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
                                            float _16401;
                                            float _16406;
                                            float _16411;
                                            int _16416;
                                            if (_10114)
                                            {
                                                bool _10120 = _9895.y > 0.0;
                                                float _16407;
                                                if (_10120)
                                                {
                                                    _16407 = _9895.z;
                                                }
                                                else
                                                {
                                                    _16407 = -_9895.z;
                                                }
                                                _16416 = _10120 ? 2 : 3;
                                                _16411 = _10071;
                                                _16406 = _16407;
                                                _16401 = _9895.x;
                                            }
                                            else
                                            {
                                                bool _10138 = _9895.z > 0.0;
                                                float _16403;
                                                if (_10138)
                                                {
                                                    _16403 = _9895.x;
                                                }
                                                else
                                                {
                                                    _16403 = -_9895.x;
                                                }
                                                _16416 = _10138 ? 4 : 5;
                                                _16411 = _10067.z;
                                                _16406 = -_9895.y;
                                                _16401 = _16403;
                                            }
                                            _16414 = _16416;
                                            _16409 = _16411;
                                            _16404 = _16406;
                                            _16399 = _16401;
                                        }
                                        float2 _10163 = (float2(_16399, _16404) / float2(2.0 * _16409)) + float2(0.5);
                                        _10163.y = 1.0 - _10163.y;
                                        float3 _9919 = float3(fast::clamp(_9758 + (_10163 * float2(0.03125)), _9823, _9829), _9808);
                                        float _16419;
                                        do
                                        {
                                            if (_16414 == 0)
                                            {
                                                _16419 = _2147.sample_compare(_2147Smplr, _9919.xy, _9808);
                                                break;
                                            }
                                            else
                                            {
                                                if (_16414 == 1)
                                                {
                                                    _16419 = _2158.sample_compare(_2158Smplr, _9919.xy, _9808);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_16414 == 2)
                                                    {
                                                        _16419 = _2169.sample_compare(_2169Smplr, _9919.xy, _9808);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_16414 == 3)
                                                        {
                                                            _16419 = _2180.sample_compare(_2180Smplr, _9919.xy, _9808);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            if (_16414 == 4)
                                                            {
                                                                _16419 = _2191.sample_compare(_2191Smplr, _9919.xy, _9808);
                                                                break;
                                                            }
                                                            else
                                                            {
                                                                _16419 = _2198.sample_compare(_2198Smplr, _9919.xy, _9808);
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
                                        _9923 = _16398 + _16419;
                                    }
                                    _16436 = _16398 / float(_9849);
                                    break;
                                } while(false);
                                if (_16436 <= 0.0)
                                {
                                    _16531 = _15914;
                                    _16530 = _15911;
                                    break;
                                }
                                float3 _10234 = fast::normalize(_9587 + _3453);
                                float _10245 = 1.0 - fast::clamp(dot(_10234, _3453), 0.0, 1.0);
                                float _10248 = _10245 * _10245;
                                _16531 = _15914 + ((_9688 * _16378) * _16436);
                                _16530 = _15911 + (((_9688 * _16436) * (_15505.xyz + (fast::max(float3(0.0), float3(fast::clamp(50.0 * fast::max(_9069, fast::max(_9071, _9073)), 0.0, 1.0)) - _15505.xyz) * ((_10248 * _10248) * _10245)))) * ((((_15895.w + 8.0) * 0.125) * powr(fast::max(0.0, dot(_10234, _15896)), _15895.w)) * _16378));
                                break;
                            } while(false);
                        }
                        _15913 = _15914;
                        _15910 = _15911;
                    }
                    else
                    {
                        _15913 = float3(0.0);
                        _15910 = float3(0.0);
                    }
                    float3 _15909;
                    float3 _15912;
                    _15912 = _15913;
                    _15909 = _15910;
                    spvUnsafeArray<uint4, 4> _9237;
                    float3 _17259;
                    float3 _17260;
                    for (int _15900 = 0; _15900 < _2876._m0; _15912 = _17260, _15909 = _17259, _15900++)
                    {
                        _9237[0] = _2883._m0[0u];
                        _9237[1] = _2883._m0[1u];
                        _9237[2] = _2883._m0[2u];
                        _9237[3] = _2883._m0[3u];
                        if ((_9237[_15900 >> 7][(_15900 >> 5) & 3] & (1u << uint(_15900 & 31))) != 0u)
                        {
                            float3 _16350;
                            float3 _16351;
                            do
                            {
                                float3 _10333 = _2876._m1[_15900]._m0.xyz - _3448._m0;
                                float _10342 = fast::clamp(1.0 - (length(_10333) / _2876._m1[_15900]._m0.w), 0.0, 1.0);
                                if (_10342 <= 0.0)
                                {
                                    _16351 = _15912;
                                    _16350 = _15909;
                                    break;
                                }
                                float3 _10356 = fast::normalize(_328._m2 * float4(_10333, 0.0)).xyz;
                                float _10371 = dot(_10356, _15896);
                                float _16198;
                                if ((((_1020._m7 & 112) != int(0u)) || ((_1020._m7 & 8) != int(0u))) || (_1020._m13 != 0))
                                {
                                    _16198 = abs(_10371);
                                }
                                else
                                {
                                    _16198 = fast::max(0.0, _10371);
                                }
                                if ((_10342 * _16198) <= 0.0)
                                {
                                    _16351 = _15912;
                                    _16350 = _15909;
                                    break;
                                }
                                float3 _10444 = (_2876._m1[_15900]._m1.xyz * _2876._m1[_15900]._m1.w) * _328._m13;
                                float3 _10457 = powr(fast::max(mix(float3(dot(_10444, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _10444, float3(_328._m14)) * _10342, float3(0.0)), float3(2.2000000476837158203125));
                                float _16256;
                                do
                                {
                                    if (_2876._m1[_15900]._m2.x < 0.0)
                                    {
                                        _16256 = 1.0;
                                        break;
                                    }
                                    float2 _10520 = float2(int2(_2147.get_width(), _2147.get_height()));
                                    float2 _10527 = _2876._m1[_15900]._m2 / _10520;
                                    float3 _10537 = _3448._m0 - _2876._m1[_15900]._m0.xyz;
                                    float _10549 = ((_2876._m1[_15900]._m0.w * 3.0) * (length(_10537) / _2876._m1[_15900]._m0.w)) * 0.004999999888241291046142578125;
                                    float3 _10571 = (_3448._m0 + ((_3448._m1 * _10549) * (1.0 - fast::max(dot(_3448._m1, fast::normalize(-_10537)), 0.0)))) - _2876._m1[_15900]._m0.xyz;
                                    float _10577 = length(_10571) / _2876._m1[_15900]._m0.w;
                                    float3 _10708 = abs(_10571);
                                    float _10710 = _10708.x;
                                    float _10712 = _10708.y;
                                    bool _10713 = _10710 >= _10712;
                                    bool _10721;
                                    if (_10713)
                                    {
                                        _10721 = _10710 >= _10708.z;
                                    }
                                    else
                                    {
                                        _10721 = _10713;
                                    }
                                    int _16201;
                                    if (_10721)
                                    {
                                        _16201 = (_10571.x > 0.0) ? 0 : 1;
                                    }
                                    else
                                    {
                                        bool _10747 = _10712 >= _10710;
                                        bool _10755;
                                        if (_10747)
                                        {
                                            _10755 = _10712 >= _10708.z;
                                        }
                                        else
                                        {
                                            _10755 = _10747;
                                        }
                                        int _16203;
                                        if (_10755)
                                        {
                                            _16203 = (_10571.y > 0.0) ? 2 : 3;
                                        }
                                        else
                                        {
                                            _16203 = (_10571.z > 0.0) ? 4 : 5;
                                        }
                                        _16201 = _16203;
                                    }
                                    float3 _16206;
                                    float3 _16211;
                                    if (_16201 == 0)
                                    {
                                        _16211 = float3(0.0, -1.0, 0.0);
                                        _16206 = float3(0.0, 0.0, -1.0);
                                    }
                                    else
                                    {
                                        float3 _16207;
                                        float3 _16212;
                                        if (_16201 == 1)
                                        {
                                            _16212 = float3(0.0, -1.0, 0.0);
                                            _16207 = float3(0.0, 0.0, 1.0);
                                        }
                                        else
                                        {
                                            float3 _16208;
                                            float3 _16213;
                                            if (_16201 == 2)
                                            {
                                                _16213 = float3(0.0, 0.0, 1.0);
                                                _16208 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                bool _10819 = _16201 == 3;
                                                float3 _16209;
                                                if (_10819)
                                                {
                                                    _16209 = float3(1.0, 0.0, 0.0);
                                                }
                                                else
                                                {
                                                    _16209 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_16201 == 4));
                                                }
                                                _16213 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_10819));
                                                _16208 = _16209;
                                            }
                                            _16212 = _16213;
                                            _16207 = _16208;
                                        }
                                        _16211 = _16212;
                                        _16206 = _16207;
                                    }
                                    float2 _10589 = float2(0.5) / _10520;
                                    float2 _10592 = _10527 + _10589;
                                    float2 _10598 = (_10527 + float2(0.03125)) - _10589;
                                    float _10605 = _10342 * fast::clamp(1.0 - (_3458 * 0.00048828125), 0.0, 1.0);
                                    int _16216;
                                    if (_10605 > 0.300000011920928955078125)
                                    {
                                        _16216 = 1;
                                    }
                                    else
                                    {
                                        _16216 = (_10605 > 0.100000001490116119384765625) ? 2 : 4;
                                    }
                                    int _10618 = max(1, (_328._m18 / _16216));
                                    float _16218;
                                    _16218 = 0.0;
                                    float _10692;
                                    for (int _16217 = 0; _16217 < _10618; _16218 = _10692, _16217++)
                                    {
                                        float3 _10664 = _10571 + (((_16206 * ((_8964 * _2414[_16217].x) - (_8962 * _2414[_16217].y))) - (_16211 * ((_8962 * _2414[_16217].x) + (_8964 * _2414[_16217].y)))) * _10549);
                                        float3 _10836 = abs(_10664);
                                        float _10838 = _10836.x;
                                        float _10840 = _10836.y;
                                        bool _10841 = _10838 >= _10840;
                                        bool _10849;
                                        if (_10841)
                                        {
                                            _10849 = _10838 >= _10836.z;
                                        }
                                        else
                                        {
                                            _10849 = _10841;
                                        }
                                        float _16219;
                                        float _16224;
                                        float _16229;
                                        int _16234;
                                        if (_10849)
                                        {
                                            bool _10855 = _10664.x > 0.0;
                                            float _16220;
                                            if (_10855)
                                            {
                                                _16220 = -_10664.z;
                                            }
                                            else
                                            {
                                                _16220 = _10664.z;
                                            }
                                            _16234 = _10855 ? 0 : 1;
                                            _16229 = _10838;
                                            _16224 = -_10664.y;
                                            _16219 = _16220;
                                        }
                                        else
                                        {
                                            bool _10875 = _10840 >= _10838;
                                            bool _10883;
                                            if (_10875)
                                            {
                                                _10883 = _10840 >= _10836.z;
                                            }
                                            else
                                            {
                                                _10883 = _10875;
                                            }
                                            float _16221;
                                            float _16226;
                                            float _16231;
                                            int _16236;
                                            if (_10883)
                                            {
                                                bool _10889 = _10664.y > 0.0;
                                                float _16227;
                                                if (_10889)
                                                {
                                                    _16227 = _10664.z;
                                                }
                                                else
                                                {
                                                    _16227 = -_10664.z;
                                                }
                                                _16236 = _10889 ? 2 : 3;
                                                _16231 = _10840;
                                                _16226 = _16227;
                                                _16221 = _10664.x;
                                            }
                                            else
                                            {
                                                bool _10907 = _10664.z > 0.0;
                                                float _16223;
                                                if (_10907)
                                                {
                                                    _16223 = _10664.x;
                                                }
                                                else
                                                {
                                                    _16223 = -_10664.x;
                                                }
                                                _16236 = _10907 ? 4 : 5;
                                                _16231 = _10836.z;
                                                _16226 = -_10664.y;
                                                _16221 = _16223;
                                            }
                                            _16234 = _16236;
                                            _16229 = _16231;
                                            _16224 = _16226;
                                            _16219 = _16221;
                                        }
                                        float2 _10932 = (float2(_16219, _16224) / float2(2.0 * _16229)) + float2(0.5);
                                        _10932.y = 1.0 - _10932.y;
                                        float3 _10688 = float3(fast::clamp(_10527 + (_10932 * float2(0.03125)), _10592, _10598), _10577);
                                        float _16239;
                                        do
                                        {
                                            if (_16234 == 0)
                                            {
                                                _16239 = _2147.sample_compare(_2147Smplr, _10688.xy, _10577);
                                                break;
                                            }
                                            else
                                            {
                                                if (_16234 == 1)
                                                {
                                                    _16239 = _2158.sample_compare(_2158Smplr, _10688.xy, _10577);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_16234 == 2)
                                                    {
                                                        _16239 = _2169.sample_compare(_2169Smplr, _10688.xy, _10577);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_16234 == 3)
                                                        {
                                                            _16239 = _2180.sample_compare(_2180Smplr, _10688.xy, _10577);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            if (_16234 == 4)
                                                            {
                                                                _16239 = _2191.sample_compare(_2191Smplr, _10688.xy, _10577);
                                                                break;
                                                            }
                                                            else
                                                            {
                                                                _16239 = _2198.sample_compare(_2198Smplr, _10688.xy, _10577);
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
                                        _10692 = _16218 + _16239;
                                    }
                                    _16256 = _16218 / float(_10618);
                                    break;
                                } while(false);
                                if (_16256 <= 0.0)
                                {
                                    _16351 = _15912;
                                    _16350 = _15909;
                                    break;
                                }
                                float3 _11003 = fast::normalize(_10356 + _3453);
                                float _11014 = 1.0 - fast::clamp(dot(_11003, _3453), 0.0, 1.0);
                                float _11017 = _11014 * _11014;
                                _16351 = _15912 + ((_10457 * _16198) * _16256);
                                _16350 = _15909 + (((_10457 * _16256) * (_15505.xyz + (fast::max(float3(0.0), float3(fast::clamp(50.0 * fast::max(_9069, fast::max(_9071, _9073)), 0.0, 1.0)) - _15505.xyz) * ((_11017 * _11017) * _11014)))) * ((((_15895.w + 8.0) * 0.125) * powr(fast::max(0.0, dot(_11003, _15896)), _15895.w)) * _16198));
                                break;
                            } while(false);
                            _17260 = _16351;
                            _17259 = _16350;
                        }
                        else
                        {
                            _17260 = _15912;
                            _17259 = _15909;
                        }
                    }
                    float3 _15963;
                    do
                    {
                        float4 _11151 = _1408.sample(_1408Smplr, _3448._m7);
                        float3 _11159 = ((_11151.xyz * 2.0) - float3(1.0)) * _328._m15;
                        float _11077 = length(_11159);
                        if (_11077 == 0.0)
                        {
                            _15963 = _15912;
                            break;
                        }
                        float _11103 = _11077 * ((dot(_3448._m3, fast::normalize(float3x3(_328._m2[0].xyz, _328._m2[1].xyz, _328._m2[2].xyz) * _11159)) < (-0.25)) ? 0.25 : 1.0);
                        if (_11103 == 0.0)
                        {
                            _15963 = _15912;
                            break;
                        }
                        float3 _11119 = (_3448._m0 * 0.0500000007450580596923828125) + float3(float(_328._m11) * 0.0005000000237487256526947021484375);
                        float3 _11174 = floor(_11119);
                        float3 _11177 = _11119 - _11174;
                        float3 _11185 = (_11177 * _11177) * (float3(3.0) - (_11177 * 2.0));
                        float3 _11259 = fract(_11174 * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11268 = _11259 + float3(dot(_11259, _11259.yxz + float3(19.1900005340576171875)));
                        float _11270 = _11268.x;
                        float _11272 = _11268.y;
                        float _11275 = _11268.z;
                        float3 _11302 = fract((_11174 + float3(1.0, 0.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11311 = _11302 + float3(dot(_11302, _11302.yxz + float3(19.1900005340576171875)));
                        float _11313 = _11311.x;
                        float _11315 = _11311.y;
                        float _11318 = _11311.z;
                        float _11199 = _11185.x;
                        float3 _11345 = fract((_11174 + float3(0.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11354 = _11345 + float3(dot(_11345, _11345.yxz + float3(19.1900005340576171875)));
                        float _11356 = _11354.x;
                        float _11358 = _11354.y;
                        float _11361 = _11354.z;
                        float3 _11388 = fract((_11174 + float3(1.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11397 = _11388 + float3(dot(_11388, _11388.yxz + float3(19.1900005340576171875)));
                        float _11399 = _11397.x;
                        float _11401 = _11397.y;
                        float _11404 = _11397.z;
                        float _11217 = _11185.z;
                        float3 _11431 = fract((_11174 + float3(0.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11440 = _11431 + float3(dot(_11431, _11431.yxz + float3(19.1900005340576171875)));
                        float _11442 = _11440.x;
                        float _11444 = _11440.y;
                        float _11447 = _11440.z;
                        float3 _11474 = fract((_11174 + float3(1.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11483 = _11474 + float3(dot(_11474, _11474.yxz + float3(19.1900005340576171875)));
                        float _11485 = _11483.x;
                        float _11487 = _11483.y;
                        float _11490 = _11483.z;
                        float3 _11517 = fract((_11174 + float3(0.0, 1.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11526 = _11517 + float3(dot(_11517, _11517.yxz + float3(19.1900005340576171875)));
                        float _11528 = _11526.x;
                        float _11530 = _11526.y;
                        float _11533 = _11526.z;
                        float3 _11560 = fract((_11174 + float3(1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11569 = _11560 + float3(dot(_11560, _11560.yxz + float3(19.1900005340576171875)));
                        float _11571 = _11569.x;
                        float _11573 = _11569.y;
                        float _11576 = _11569.z;
                        float _11254 = mix(mix(mix(dot(_11177, float3(-1.0) + (fract(float3((_11270 + _11272) * _11275, (_11270 + _11275) * _11272, (_11272 + _11275) * _11270)) * 2.0)), dot(_11177 - float3(1.0, 0.0, 0.0), float3(-1.0) + (fract(float3((_11313 + _11315) * _11318, (_11313 + _11318) * _11315, (_11315 + _11318) * _11313)) * 2.0)), _11199), mix(dot(_11177 - float3(0.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_11356 + _11358) * _11361, (_11356 + _11361) * _11358, (_11358 + _11361) * _11356)) * 2.0)), dot(_11177 - float3(1.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_11399 + _11401) * _11404, (_11399 + _11404) * _11401, (_11401 + _11404) * _11399)) * 2.0)), _11199), _11217), mix(mix(dot(_11177 - float3(0.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_11442 + _11444) * _11447, (_11442 + _11447) * _11444, (_11444 + _11447) * _11442)) * 2.0)), dot(_11177 - float3(1.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_11485 + _11487) * _11490, (_11485 + _11490) * _11487, (_11487 + _11490) * _11485)) * 2.0)), _11199), mix(dot(_11177 - float3(0.0, 1.0, 1.0), float3(-1.0) + (fract(float3((_11528 + _11530) * _11533, (_11528 + _11533) * _11530, (_11530 + _11533) * _11528)) * 2.0)), dot(_11177 - float3(1.0), float3(-1.0) + (fract(float3((_11571 + _11573) * _11576, (_11571 + _11576) * _11573, (_11573 + _11576) * _11571)) * 2.0)), _11199), _11217), _11185.y);
                        _15963 = _15912 + fast::max(float3(0.0), ((_9393 + _15912) * _11103) * fast::clamp(powr(1.019999980926513671875 - abs(_11254), 5.0), 0.0, 1.0));
                        break;
                    } while(false);
                    bool _11622 = (_1020._m7 & 112) != int(0u);
                    bool _11626 = (_1020._m7 & 8) != int(0u);
                    bool _11629 = _1020._m13 != 0;
                    float3 _15965;
                    float3 _15966;
                    _15966 = _15963;
                    _15965 = _15909;
                    float3 _17273;
                    float3 _17274;
                    float _17419;
                    float _16113;
                    for (int _15964 = 0; _15964 < _328._m27; _16113 = _17419, _15966 = _17274, _15965 = _17273, _15964++)
                    {
                        float3 _11649 = fast::normalize(_328._m2 * float4(_328._m29[_15964]._m0.xyz, 0.0)).xyz;
                        float _11653 = dot(_11649, _15896);
                        float _16081;
                        if ((_11622 || _11626) || _11629)
                        {
                            _16081 = abs(_11653);
                        }
                        else
                        {
                            _16081 = fast::max(0.0, _11653);
                        }
                        if (_16081 <= 0.0)
                        {
                            _17419 = _16113;
                            _17274 = _15966;
                            _17273 = _15965;
                            continue;
                        }
                        float _16127;
                        if (_328._m29[_15964]._m5 > 0.0)
                        {
                            float _11769 = mix(1.0, _1602.sample(_1602Smplr, (((_3448._m0.xy + (_328._m41.xy * (_328._m41.z - _3448._m0.z))) - _328._m40.xy) * _328._m40.zw), level(0.0)).x, _328._m29[_15964]._m5 * fast::clamp(1.0 - ((_3448._m0.z - _328._m41.z) * _328._m41.w), 0.0, 1.0));
                            if (_11769 <= 0.0)
                            {
                                _17419 = _16113;
                                _17274 = _15966;
                                _17273 = _15965;
                                continue;
                            }
                            _16127 = _11769;
                        }
                        else
                        {
                            _16127 = 1.0;
                        }
                        float _16108;
                        do
                        {
                            if (_328._m29[_15964]._m3 == 0)
                            {
                                _16108 = 1.0;
                                break;
                            }
                            float2 _11821 = float2(1.0) / float2(int3(_1717.get_width(), _1717.get_height(), _1717.get_array_size()).xy);
                            bool _16100;
                            float _16109;
                            int _16084 = 0;
                            for (;;)
                            {
                                if (_16084 < _328._m29[_15964]._m3)
                                {
                                    int _11904 = _16084 / 4;
                                    int _11906 = spvSMod(_16084, 4);
                                    float4 _11922 = _328._m29[_15964]._m7[_16084] * float4(_3448._m0 + (_9339 * _328._m29[_15964]._m2[_11904][_11906]), 1.0);
                                    float _11925 = _11922.x * 0.5;
                                    float _11926 = _11925 + 0.5;
                                    float _11929 = _11922.y * 0.5;
                                    float _11930 = 0.5 - _11929;
                                    float _11932 = _11922.z;
                                    float3 _11933 = float3(_11926, _11930, _11932);
                                    float _11949 = _11821.x * 2.0;
                                    float _11950 = fast::min(fast::min(_11926, _11930), fast::min(0.5 - _11925, _11929 + 0.5)) - _11949;
                                    if ((isunordered(_11950, 0.0) || _11950 < 0.0))
                                    {
                                        _16084++;
                                        continue;
                                    }
                                    float _11998 = float(_328._m29[_15964]._m4 + _16084);
                                    int _16085;
                                    float _16086;
                                    _16086 = 0.0;
                                    _16085 = -1;
                                    float _16107;
                                    for (; _16085 <= 1; _16086 = _16107, _16085++)
                                    {
                                        _16107 = _16086;
                                        for (int _16105 = -1; _16105 <= 1; )
                                        {
                                            float4 _12025 = float4(_11933.xy + (float2(float(_16085), float(_16105)) * _11821), _11998, _11932);
                                            _16107 += _1717.sample_compare(_1717Smplr, _12025.xy, uint(rint(_12025.z)), _11932);
                                            _16105++;
                                            continue;
                                        }
                                    }
                                    float _12039 = _16086 * 0.111111111938953399658203125;
                                    int _11970 = _16084 + 1;
                                    bool _11976 = _328._m29[_15964]._m6 > 0.0;
                                    float _16087;
                                    if ((_11970 == _328._m29[_15964]._m3) && _11976)
                                    {
                                        _16087 = mix(1.0, _12039, fast::clamp(_11950 / _328._m29[_15964]._m6, 0.0, 1.0));
                                    }
                                    else
                                    {
                                        _16087 = _12039;
                                    }
                                    float _11846 = _11950 * 10.0;
                                    bool _11848 = _11846 < 1.0;
                                    bool _11855;
                                    if (_11848)
                                    {
                                        _11855 = _11970 < _328._m29[_15964]._m3;
                                    }
                                    else
                                    {
                                        _11855 = _11848;
                                    }
                                    float _16097;
                                    if (_11855)
                                    {
                                        float4 _12064 = _328._m29[_15964]._m7[_11970] * float4(_3448._m0 + (_9339 * _328._m29[_15964]._m2[_11970 / 4][spvSMod(_11970, 4)]), 1.0);
                                        float _12067 = _12064.x * 0.5;
                                        float _12068 = _12067 + 0.5;
                                        float _12071 = _12064.y * 0.5;
                                        float _12072 = 0.5 - _12071;
                                        float _12074 = _12064.z;
                                        float3 _12075 = float3(_12068, _12072, _12074);
                                        float _12092 = fast::min(fast::min(_12068, _12072), fast::min(0.5 - _12067, _12071 + 0.5)) - _11949;
                                        float _16098;
                                        if (_12092 >= 0.0)
                                        {
                                            float _12140 = float(_328._m29[_15964]._m4 + _11970);
                                            int _16092;
                                            float _16093;
                                            _16093 = 0.0;
                                            _16092 = -1;
                                            float _16104;
                                            for (; _16092 <= 1; _16093 = _16104, _16092++)
                                            {
                                                _16104 = _16093;
                                                for (int _16102 = -1; _16102 <= 1; )
                                                {
                                                    float4 _12167 = float4(_12075.xy + (float2(float(_16092), float(_16102)) * _11821), _12140, _12074);
                                                    _16104 += _1717.sample_compare(_1717Smplr, _12167.xy, uint(rint(_12167.z)), _12074);
                                                    _16102++;
                                                    continue;
                                                }
                                            }
                                            float _12181 = _16093 * 0.111111111938953399658203125;
                                            float _16094;
                                            if (((_16084 + 2) == _328._m29[_15964]._m3) && _11976)
                                            {
                                                _16094 = mix(1.0, _12181, fast::clamp(_12092 / _328._m29[_15964]._m6, 0.0, 1.0));
                                            }
                                            else
                                            {
                                                _16094 = _12181;
                                            }
                                            _16098 = mix(_16094, _16087, _11846);
                                        }
                                        else
                                        {
                                            float _16099;
                                            if (_11976)
                                            {
                                                _16099 = mix(1.0, _16087, _11846);
                                            }
                                            else
                                            {
                                                _16099 = _16087;
                                            }
                                            _16098 = _16099;
                                        }
                                        _16097 = _16098;
                                    }
                                    else
                                    {
                                        _16097 = _16087;
                                    }
                                    _16109 = _16097;
                                    _16100 = true;
                                    break;
                                }
                                else
                                {
                                    _16109 = _16113;
                                    _16100 = false;
                                    break;
                                }
                            }
                            if (_16100)
                            {
                                _16108 = _16109;
                                break;
                            }
                            _16108 = 1.0;
                            break;
                        } while(false);
                        float _11695 = _16127 * _16108;
                        if (_11695 <= 0.0)
                        {
                            _17419 = _16108;
                            _17274 = _15966;
                            _17273 = _15965;
                            continue;
                        }
                        float3 _12201 = (_328._m29[_15964]._m1.xyz * _328._m29[_15964]._m1.w) * _328._m13;
                        float3 _12214 = powr(fast::max(mix(float3(dot(_12201, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _12201, float3(_328._m14)), float3(0.0)), float3(2.2000000476837158203125));
                        float3 _12229 = fast::normalize(_11649 + _3453);
                        float _12240 = 1.0 - fast::clamp(dot(_12229, _3453), 0.0, 1.0);
                        float _12243 = _12240 * _12240;
                        _17419 = _16108;
                        _17274 = _15966 + ((_12214 * _16081) * _11695);
                        _17273 = _15965 + (((_12214 * _11695) * (_15505.xyz + (fast::max(float3(0.0), float3(fast::clamp(50.0 * fast::max(_9069, fast::max(_9071, _9073)), 0.0, 1.0)) - _15505.xyz) * ((_12243 * _12243) * _12240)))) * ((((_15895.w + 8.0) * 0.125) * powr(fast::max(0.0, dot(_12229, _15896)), _15895.w)) * _16081));
                    }
                    _15973 = _15965;
                    _15968 = _15966;
                    _15967 = _9393;
                }
                else
                {
                    _15973 = float3(0.0);
                    _15968 = float3(0.0);
                    _15967 = float3(0.0);
                }
                float3 _15982;
                float3 _15983;
                float3 _15984;
                if (_8950 > 0.0)
                {
                    float3 _8988 = float3(_8950);
                    bool _12309;
                    if (_3468)
                    {
                        _12309 = (_1020._m7 & 120) == 0;
                    }
                    else
                    {
                        _12309 = _3468;
                    }
                    float3 _12312 = fast::normalize(_3448._m1);
                    float3 _15970;
                    _15970 = float3(0.0);
                    float3 _17275;
                    for (int _15969 = 0; _15969 < _328._m27; _15970 = _17275, _15969++)
                    {
                        float _12325 = dot(_328._m29[_15969]._m0.xyz, _12312);
                        float _16059;
                        if (_12309)
                        {
                            _16059 = fast::max(0.0, _12325);
                        }
                        else
                        {
                            _16059 = abs(_12325);
                        }
                        if (_16059 <= 0.0)
                        {
                            _17275 = _15970;
                            continue;
                        }
                        float _16061;
                        if (_328._m29[_15969]._m5 > 0.0)
                        {
                            _16061 = mix(1.0, _1602.sample(_1602Smplr, (((_3448._m0.xy + (_328._m41.xy * (_328._m41.z - _3448._m0.z))) - _328._m40.xy) * _328._m40.zw), level(0.0)).x, _328._m29[_15969]._m5 * fast::clamp(1.0 - ((_3448._m0.z - _328._m41.z) * _328._m41.w), 0.0, 1.0));
                        }
                        else
                        {
                            _16061 = 1.0;
                        }
                        float _16074;
                        if (_16061 > 0.0)
                        {
                            float _16064;
                            do
                            {
                                int _12441 = _328._m29[_15969]._m3 - 1;
                                if (_12441 < 0)
                                {
                                    _16064 = 1.0;
                                    break;
                                }
                                float4 _12522 = _328._m29[_15969]._m7[_12441] * float4(_3448._m0 + (_12312 * _328._m29[_15969]._m2[_12441 / 4][spvSMod(_12441, 4)]), 1.0);
                                float _12525 = _12522.x * 0.5;
                                float _12526 = _12525 + 0.5;
                                float _12529 = _12522.y * 0.5;
                                float _12530 = 0.5 - _12529;
                                float _12532 = _12522.z;
                                float _12550 = fast::min(fast::min(_12526, _12530), fast::min(0.5 - _12525, _12529 + 0.5)) - ((float2(1.0) / float2(int3(_1717.get_width(), _1717.get_height(), _1717.get_array_size()).xy)).x * 2.0);
                                if ((isunordered(_12550, 0.0) || _12550 < 0.0))
                                {
                                    _16064 = 1.0;
                                    break;
                                }
                                float4 _12477 = float4(_12526, _12530, float(_328._m29[_15969]._m4 + _12441), _12532);
                                float _12479 = _1717.sample_compare(_1717Smplr, _12477.xy, uint(rint(_12477.z)), _12532);
                                float _16063;
                                if (_328._m29[_15969]._m6 > 0.0)
                                {
                                    _16063 = mix(1.0, _12479, fast::clamp(_12550 / _328._m29[_15969]._m6, 0.0, 1.0));
                                }
                                else
                                {
                                    _16063 = _12479;
                                }
                                _16064 = _16063;
                                break;
                            } while(false);
                            _16074 = _16061 * _16064;
                        }
                        else
                        {
                            _16074 = _16061;
                        }
                        float3 _12572 = (_328._m29[_15969]._m1.xyz * _328._m29[_15969]._m1.w) * _328._m13;
                        _17275 = _15970 + ((powr(fast::max(mix(float3(dot(_12572, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _12572, float3(_328._m14)), float3(0.0)), float3(2.2000000476837158203125)) * _16059) * _16074);
                    }
                    _15984 = mix(_15967, _3448._m9, _8988);
                    _15983 = mix(_15968, _3448._m10 + _15970, _8988);
                    _15982 = _15973 * (1.0 - _8950);
                }
                else
                {
                    _15984 = _15967;
                    _15983 = _15968;
                    _15982 = _15973;
                }
                float4 _3744 = out.m_3442;
                float3 _12606 = powr(fast::max((powr(fast::max(_3744.xyz, float3(0.0)), float3(2.2000000476837158203125)) * mix(float3(1.0), (_15984 * (1.0 - (in.m_3420 * _328._m16))) + _15983, float3(_1020._m18))) + (_15982 * _1020._m18), float3(0.0)), float3(0.4545454680919647216796875));
                out.m_3442.x = _12606.x;
                out.m_3442.y = _12606.y;
                out.m_3442.z = _12606.z;
            }
            if ((_1020._m13 & 262144) == 262144)
            {
                float4 _3770 = out.m_3442;
                float3 _3772 = _3770.xyz + (_15799.xyz * _1020._m19);
                out.m_3442.x = _3772.x;
                out.m_3442.y = _3772.y;
                out.m_3442.z = _3772.z;
            }
            float4 _3780 = out.m_3442;
            float4 _16057;
            do
            {
                float _12734 = _328._m6.w * _328._m34;
                float3 _12808 = transpose(float3x3(_328._m2[0].xyz, _328._m2[1].xyz, _328._m2[2].xyz)) * _328._m2[3].xyz;
                float3 _12809 = -_12808;
                float _12761 = _12809.z;
                float _12765 = fast::min(_12761, _3448._m0.z);
                float _12769 = fast::max(_12761, _3448._m0.z);
                float _12772 = _12769 - _12765;
                float _16034;
                if (_12772 > 1.0)
                {
                    _16034 = ((fast::min(_12769, _328._m35) - fast::min(_12765, _328._m35)) + (_328._m37 * (exp((-fast::max(fast::max(_12765, _328._m35) - _328._m35, 0.0)) / _328._m37) - exp((-fast::max(fast::max(_12769, _328._m35) - _328._m35, 0.0)) / _328._m37)))) / _12772;
                }
                else
                {
                    _16034 = exp((-fast::max((0.5 * (_12765 + _12769)) - _328._m35, 0.0)) / _328._m37);
                }
                float _12748 = _12734 * smoothstep(_328._m7.x, fast::max(_328._m7.y, _328._m7.x + 1.0), _3458 * mix(_16034, 1.0, _328._m36));
                float _16039;
                do
                {
                    if (_328._m6.w <= 0.0)
                    {
                        _16039 = 0.0;
                        break;
                    }
                    float _16035;
                    do
                    {
                        if (_328._m28.y <= 0.0)
                        {
                            _16035 = 0.0;
                            break;
                        }
                        _16035 = smoothstep(_328._m28.x, fast::max(_328._m28.y, _328._m28.x + 1.0), distance(_12809, _3448._m0));
                        break;
                    } while(false);
                    float _16038;
                    do
                    {
                        if (_328._m7.w <= 0.0)
                        {
                            _16038 = 0.0;
                            break;
                        }
                        float _16037;
                        _16037 = 0.0;
                        for (int _16036 = 0; _16036 < 16; )
                        {
                            float2 _12976 = mix(_12809.xy, _3448._m0.xy, float2((float(_16036) + 0.5) * 0.0625));
                            float2 _12987 = fast::min(_12976 - _328._m8.xy, _328._m8.zw - _12976);
                            _16037 += (1.0 - smoothstep(0.0, _328._m7.w, fast::min(_12987.x, _12987.y)));
                            _16036++;
                            continue;
                        }
                        _16038 = 1.0 - exp(-(((_16037 * 0.375) * distance(_12809.xy, _3448._m0.xy)) / _328._m7.w));
                        break;
                    } while(false);
                    _16039 = _328._m6.w * fast::max(_16035, _16038);
                    break;
                } while(false);
                float _16046;
                if ((_1020._m13 & 16777216) == 16777216)
                {
                    _16046 = 1.0 - smoothstep(_1020._m23, _1020._m24, _3458);
                }
                else
                {
                    _16046 = 1.0;
                }
                if ((_1020._m13 & 67108864) == 67108864)
                {
                    float3 _12648 = mix(_3780.xyz, _328._m6.xyz, float3(_12748));
                    float4 _15750;
                    _15750.x = _12648.x;
                    _15750.y = _12648.y;
                    _15750.z = _12648.z;
                    float3 _13027 = fast::normalize(_3448._m0 + _12808);
                    float4 _13061 = _890.sample(_890Smplr, float3(-_13027.x, _13027.yz));
                    float _13084 = fast::max(dot(_13027, _328._m31.xyz), 0.0);
                    float _13088 = 1.0 - abs(_13027.z);
                    float _16052;
                    do
                    {
                        if (_328._m7.z <= 0.0)
                        {
                            _16052 = 0.0;
                            break;
                        }
                        float3 _13143 = fast::normalize(_13027);
                        float _13145 = _13143.z;
                        float _16051;
                        if (_13145 > 0.0)
                        {
                            _16051 = fast::clamp((fast::max(_328._m35 - _12761, 0.0) + (_328._m37 * exp((-fast::max(fast::max(_12761, _328._m35) - _328._m35, 0.0)) / _328._m37))) / (_13145 * _328._m7.y), 0.0, 1.0);
                        }
                        else
                        {
                            _16051 = 1.0;
                        }
                        _16052 = (_12734 * (1.0 - smoothstep(0.0, _328._m7.z, _13145))) * mix(_16051, 1.0, _328._m36);
                        break;
                    } while(false);
                    _16057 = float4(mix(_15750.xyz, mix((_13061.xyz * _328._m30.xyz) + (_328._m33.xyz * ((((((_13084 * _13084) * _13084) * _13084) * _13088) * _13088) + (0.5 * powr(_13084, 64.0)))), _328._m6.xyz, float3(fast::max(_16052, _328._m6.w * _328._m30.w))), float3(_16039)), _3780.w * _16046);
                    break;
                }
                float4 _16058;
                if (_1020._m25 < 0.0)
                {
                    float3 _12685 = mix(_3780.xyz, _328._m6.xyz, float3(_12748));
                    float4 _15772 = _3780;
                    _15772.x = _12685.x;
                    _15772.y = _12685.y;
                    _15772.z = _12685.z;
                    float3 _13228 = fast::normalize(_3448._m0 + _12808);
                    float4 _13262 = _890.sample(_890Smplr, float3(-_13228.x, _13228.yz));
                    float _13285 = fast::max(dot(_13228, _328._m31.xyz), 0.0);
                    float _13289 = 1.0 - abs(_13228.z);
                    float _16048;
                    do
                    {
                        if (_328._m7.z <= 0.0)
                        {
                            _16048 = 0.0;
                            break;
                        }
                        float3 _13344 = fast::normalize(_13228);
                        float _13346 = _13344.z;
                        float _16047;
                        if (_13346 > 0.0)
                        {
                            _16047 = fast::clamp((fast::max(_328._m35 - _12761, 0.0) + (_328._m37 * exp((-fast::max(fast::max(_12761, _328._m35) - _328._m35, 0.0)) / _328._m37))) / (_13346 * _328._m7.y), 0.0, 1.0);
                        }
                        else
                        {
                            _16047 = 1.0;
                        }
                        _16048 = (_12734 * (1.0 - smoothstep(0.0, _328._m7.z, _13346))) * mix(_16047, 1.0, _328._m36);
                        break;
                    } while(false);
                    float3 _12698 = mix(_15772.xyz, mix((_13262.xyz * _328._m30.xyz) + (_328._m33.xyz * ((((((_13285 * _13285) * _13285) * _13285) * _13289) * _13289) + (0.5 * powr(_13285, 64.0)))), _328._m6.xyz, float3(fast::max(_16048, _328._m6.w * _328._m30.w))), float3(_16039));
                    float4 _15785 = _15772;
                    _15785.x = _12698.x;
                    _15785.y = _12698.y;
                    _15785.z = _12698.z;
                    _16058 = _15785;
                }
                else
                {
                    _16058 = mix(float4(_1020._m25, _1020._m25, _1020._m25, _1020._m26), _3780, float4(((1.0 - _12748) * (1.0 - _16039)) * _16046));
                }
                _16057 = _16058;
                break;
            } while(false);
            out.m_3442 = _16057;
        }
        if (_328._m26 == 1)
        {
            float3 _16761;
            do
            {
                int3 _13473 = clamp(int3(floor(((_3448._m0 - _328._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_328._m5._m3.xyz) - int3(1));
                int _13500 = (((((_13473.z * int(_328._m5._m3.y)) + _13473.y) * int(_328._m5._m3.x)) + _13473.x) * 2) + 1;
                if (_1334._m0[_13500] < 3)
                {
                    _16761 = float3(0.0, 0.20000000298023223876953125, 1.0);
                    break;
                }
                else
                {
                    if (_1334._m0[_13500] < 6)
                    {
                        _16761 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                        break;
                    }
                    else
                    {
                        if (_1334._m0[_13500] < 9)
                        {
                            _16761 = float3(1.0, 0.60000002384185791015625, 0.0);
                            break;
                        }
                    }
                }
                _16761 = float3(1.0, 0.100000001490116119384765625, 0.0);
                break;
            } while(false);
            out.m_3442.x = _16761.x;
            out.m_3442.y = _16761.y;
            out.m_3442.z = _16761.z;
        }
        break;
    } while(false);
    return out;
}


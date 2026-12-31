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

struct _253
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

struct _315
{
    float4 _m0;
    float4 _m1;
    float4 _m2;
    float4 _m3;
};

struct _320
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

struct _322
{
    int4 _m0;
    float4x4 _m1;
    float4x4 _m2;
    float4x4 _m3;
    float4x4 _m4;
    _315 _m5;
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
    _320 _m29[2];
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

struct _986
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

struct _1309
{
    int _m0[1];
};

struct _1326
{
    int _m0[1];
};

struct _2926
{
    float4 _m0;
    float4 _m1;
    float2 _m2;
};

struct _2928
{
    int _m0;
    _2926 _m1[1];
};

struct _2958
{
    int _m0;
    _2926 _m1[1];
};

struct _2965
{
    uint4 _m0[4];
    float _m1;
};

constant float _15569 = {};
constant float4 _17559 = {};

constant spvUnsafeArray<float2, 16> _2547 = spvUnsafeArray<float2, 16>({ float2(0.2770744860172271728515625, 0.69514548778533935546875), float2(-0.59327852725982666015625, -0.1203283965587615966796875), float2(0.449474990367889404296875, 0.246909797191619873046875), float2(-0.1460638940334320068359375, -0.5679666996002197265625), float2(0.64004981517791748046875, -0.407194793224334716796875), float2(-0.3631913959980010986328125, 0.79357779026031494140625), float2(0.124885700643062591552734375, -0.897523820400238037109375), float2(-0.7720317840576171875, 0.443845808506011962890625), float2(0.88518059253692626953125, 0.1653372943401336669921875), float2(-0.52380120754241943359375, -0.726029574871063232421875), float2(0.3642682135105133056640625, 0.596805393695831298828125), float2(-0.833170115947723388671875, -0.33283460140228271484375), float2(0.552725970745086669921875, -0.698580920696258544921875), float2(-0.24071229994297027587890625, 0.3153156936168670654296875), float2(0.72694051265716552734375, -0.14306400716304779052734375), float2(-0.64446747303009033203125, 0.64446747303009033203125) });

struct main0_out
{
    float4 m_3402 [[color(0)]];
    float m_3393 [[color(1)]];
};

struct main0_in
{
    float3 m_3408_m0 [[user(locn0)]];
    float3 m_3408_m1 [[user(locn1)]];
    float3 m_3408_m2 [[user(locn2)]];
    float3 m_3408_m3 [[user(locn3)]];
    float3 m_3408_m4 [[user(locn4)]];
    float3 m_3408_m5 [[user(locn5)]];
    float2 m_3408_m6 [[user(locn6)]];
    float3 m_3408_m7 [[user(locn7)]];
    float4 m_3408_m8 [[user(locn8)]];
    float3 m_3408_m9 [[user(locn9)]];
    float3 m_3408_m10 [[user(locn10)]];
    float m_3408_m11 [[user(locn11)]];
    float m_3377 [[user(locn13)]];
};

fragment main0_out main0(main0_in in [[stage_in]], constant _322& _324 [[buffer(0)]], constant _2965& _2967 [[buffer(1)]], constant _986& _988 [[buffer(2)]], const device _2928& _2930 [[buffer(3)]], const device _2958& _2960 [[buffer(4)]], const device _1309& _1311 [[buffer(5)]], const device _1326& _1328 [[buffer(6)]], texture2d_array<float> _963 [[texture(0)]], depth2d<float> _2280 [[texture(1)]], depth2d<float> _2291 [[texture(2)]], depth2d<float> _2302 [[texture(3)]], depth2d<float> _2313 [[texture(4)]], depth2d<float> _2324 [[texture(5)]], depth2d<float> _2331 [[texture(6)]], texture3d<float> _1385 [[texture(7)]], texture3d<float> _1400 [[texture(8)]], texturecube<float> _886 [[texture(9)]], texture2d<float> _1103 [[texture(10)]], texture2d<float> _1107 [[texture(11)]], depth2d_array<float> _1850 [[texture(12)]], texture2d<float> _1735 [[texture(13)]], texture2d<float> _1462 [[texture(14)]], sampler _963Smplr [[sampler(0)]], sampler _2280Smplr [[sampler(1)]], sampler _2291Smplr [[sampler(2)]], sampler _2302Smplr [[sampler(3)]], sampler _2313Smplr [[sampler(4)]], sampler _2324Smplr [[sampler(5)]], sampler _2331Smplr [[sampler(6)]], sampler _1385Smplr [[sampler(7)]], sampler _1400Smplr [[sampler(8)]], sampler _886Smplr [[sampler(9)]], sampler _1103Smplr [[sampler(10)]], sampler _1107Smplr [[sampler(11)]], sampler _1850Smplr [[sampler(12)]], sampler _1735Smplr [[sampler(13)]], sampler _1462Smplr [[sampler(14)]], float4 gl_FragCoord [[position]])
{
    main0_out out = {};
    _253 _3408 = {};
    _3408._m0 = in.m_3408_m0;
    _3408._m1 = in.m_3408_m1;
    _3408._m2 = in.m_3408_m2;
    _3408._m3 = in.m_3408_m3;
    _3408._m4 = in.m_3408_m4;
    _3408._m5 = in.m_3408_m5;
    _3408._m6 = in.m_3408_m6;
    _3408._m7 = in.m_3408_m7;
    _3408._m8 = in.m_3408_m8;
    _3408._m9 = in.m_3408_m9;
    _3408._m10 = in.m_3408_m10;
    _3408._m11 = in.m_3408_m11;
    do
    {
        out.m_3393 = gl_FragCoord.z;
        if (_324._m25 != 0)
        {
            out.m_3402 = float4(1.0);
            break;
        }
        float3 _3413 = fast::normalize(-_3408._m2);
        float _3418 = length(_3408._m2);
        bool _3428 = _988._m14 == 0;
        if (_3428)
        {
            float3 _3848 = float3(_3408._m6, 0.0);
            float4 _3849 = _963.sample(_963Smplr, _3848.xy, uint(rint(_3848.z)));
            float4 _16375;
            do
            {
                if (int3(_963.get_width(), _963.get_height(), _963.get_array_size()).z < 4)
                {
                    _16375 = float4(0.0);
                    break;
                }
                float3 _3866 = float3(_3408._m6, 3.0);
                _16375 = _963.sample(_963Smplr, _3866.xy, uint(rint(_3866.z)));
                break;
            } while(false);
            float3 _3448 = _3849.xyz * (1.0 - _16375.w);
            _3849.x = _3448.x;
            _3849.y = _3448.y;
            _3849.z = _3448.z;
            float3 _3467 = _3849.xyz + ((_988._m33[0] * _16375.x).xyz * _16375.w);
            float4 _14953 = _3849;
            _14953.x = _3467.x;
            _14953.y = _3467.y;
            _14953.z = _3467.z;
            float3 _3486 = _14953.xyz + ((_988._m33[1] * _16375.y).xyz * _16375.w);
            float4 _14961 = _14953;
            _14961.x = _3486.x;
            _14961.y = _3486.y;
            _14961.z = _3486.z;
            float3 _3505 = _14961.xyz + ((_988._m33[2] * _16375.z).xyz * _16375.w);
            float4 _14969 = _14961;
            _14969.x = _3505.x;
            _14969.y = _3505.y;
            _14969.z = _3505.z;
            float4 _16379;
            if (_324._m26 == 2)
            {
                float3 _16377;
                do
                {
                    int3 _3929 = clamp(int3(floor(((_3408._m0 - _324._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_324._m5._m3.xyz) - int3(1));
                    int _3956 = (((((_3929.z * int(_324._m5._m3.y)) + _3929.y) * int(_324._m5._m3.x)) + _3929.x) * 2) + 1;
                    if (_1311._m0[_3956] < 3)
                    {
                        _16377 = float3(0.0, 0.20000000298023223876953125, 1.0);
                        break;
                    }
                    else
                    {
                        if (_1311._m0[_3956] < 6)
                        {
                            _16377 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                            break;
                        }
                        else
                        {
                            if (_1311._m0[_3956] < 9)
                            {
                                _16377 = float3(1.0, 0.60000002384185791015625, 0.0);
                                break;
                            }
                        }
                    }
                    _16377 = float3(1.0, 0.100000001490116119384765625, 0.0);
                    break;
                } while(false);
                float3 _3878 = _16377 * (0.5 + dot(_14969.xyz, float3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625)));
                float4 _14978 = _14969;
                _14978.x = _3878.x;
                _14978.y = _3878.y;
                _14978.z = _3878.z;
                _16379 = _14978;
            }
            else
            {
                _16379 = _14969;
            }
            out.m_3402 = _16379 * _3408._m8;
            float _3998 = fast::clamp((_3418 - _324._m17) * 0.0078125, 0.0, 1.0);
            float3 _16500;
            float3 _16501;
            float3 _16506;
            if (_3998 < 1.0)
            {
                float4 _16428;
                float3 _16429;
                if ((_988._m14 & 131072) == 131072)
                {
                    _16429 = fast::normalize(_3408._m3);
                    _16428 = float4(_16379.xyz, powr(1.0 + _988._m11, 4.0));
                }
                else
                {
                    float3 _4130 = float3(_3408._m6, 1.0);
                    float3 _4141 = float3(_988._m9, _988._m9, 1.0);
                    float3 _4165 = float3(_3408._m6, 2.0);
                    float4 _4166 = _963.sample(_963Smplr, _4165.xy, uint(rint(_4165.z)));
                    float2 _4198;
                    _4198.x = _963.calculate_clamped_lod(_963Smplr, _3408._m6);
                    _4198.y = _963.calculate_unclamped_lod(_963Smplr, _3408._m6);
                    float _4220 = powr(1.0 + (_988._m11 * _4166.w), 4.0);
                    _16429 = fast::normalize(float3x3(_3408._m4, _3408._m5, _3408._m3) * (((_963.sample(_963Smplr, _4130.xy, uint(rint(_4130.z))).xyz * 2.0) - float3(1.0)) * _4141));
                    _16428 = float4(_4166.xyz * _988._m10, _4220 * fast::min(1.0 / (1.0 + (_4220 * ((1.0 / fast::clamp(length(((_963.sample(_963Smplr, _4130.xy, uint(rint(_4130.z)), level(0.0)).xyz * 2.0) - float3(1.0)) * _4141), 0.0, 1.0)) - 1.0))), 1.0 / (1.0 + (_4220 * ((1.0 / fast::clamp(length(((_963.sample(_963Smplr, _4130.xy, uint(rint(_4130.z)), level(fast::max(1.0, _4198.x))).xyz * 2.0) - float3(1.0)) * _4141), 0.0, 1.0)) - 1.0)))));
                }
                float3 _4272 = powr(fast::max(_16428.xyz, float3(0.0)), float3(2.2000000476837158203125));
                float4 _14993;
                _14993.x = _4272.x;
                _14993.y = _4272.y;
                _14993.z = _4272.z;
                float _4280 = fract(sin(dot(_3408._m0, float3(12.98980045318603515625, 78.233001708984375, 45.16400146484375))) * 43758.546875) * 6.28318500518798828125;
                float _4010 = sin(_4280);
                float _4012 = cos(_4280);
                float3 _4395 = fast::normalize(_3408._m1);
                float _4416 = 0.5 * _4395.z;
                float4 _4454 = _1400.sample(_1400Smplr, _3408._m7);
                float4 _4461 = _1400.sample(_1400Smplr, _3408._m7);
                float _4426 = fast::max(0.25, _4454.y) * (1.0 - (_4461.x * _324._m16));
                float3 _16431;
                _16431 = float3(0.0);
                for (int _16430 = 0; _16430 < _324._m27; )
                {
                    float3 _4514 = (_324._m29[_16430]._m1.xyz * _324._m29[_16430]._m1.w) * _324._m13;
                    _16431 += (powr(fast::max(mix(float3(dot(_4514, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _4514, float3(_324._m14)), float3(0.0)), float3(2.2000000476837158203125)) * fast::max(_324._m29[_16430]._m0.z, 0.0));
                    _16430++;
                    continue;
                }
                float3 _4449 = (powr(fast::max((powr(float3(2.0) + _886.sample(_886Smplr, _4395, level(6.0)).xyz, float3(2.0)) * float3(_324._m12)) * _4426, float3(0.0)), float3(2.2000000476837158203125)) * mix(0.5, 1.0, 0.5 + _4416)) + (((_16431 * float3(0.1500000059604644775390625, 0.1599999964237213134765625, 0.0900000035762786865234375)) * powr(fast::max(float3(_4426), float3(0.0)), float3(2.2000000476837158203125))) * (0.5 - _4416));
                float3 _16443;
                float3 _16446;
                if (_324._m23 == 0)
                {
                    int3 _4555 = clamp(int3(floor(((_3408._m0 - _324._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_324._m5._m3.xyz) - int3(1));
                    int _4576 = ((((_4555.z * int(_324._m5._m3.y)) + _4555.y) * int(_324._m5._m3.x)) + _4555.x) * 2;
                    int _4582 = _4576 + 1;
                    float3 _16444;
                    float3 _16447;
                    _16447 = float3(0.0);
                    _16444 = float3(0.0);
                    float3 _17099;
                    float3 _17100;
                    for (int _16432 = 0; _16432 < _1311._m0[_4582]; _16447 = _17100, _16444 = _17099, _16432++)
                    {
                        int _4325 = _1311._m0[_4576] + _16432;
                        do
                        {
                            float3 _4619 = _2930._m1[_1328._m0[_4325]]._m0.xyz - _3408._m0;
                            float _4628 = fast::clamp(1.0 - (length(_4619) / _2930._m1[_1328._m0[_4325]]._m0.w), 0.0, 1.0);
                            if (_4628 <= 0.0)
                            {
                                _17100 = _16447;
                                _17099 = _16444;
                                break;
                            }
                            float3 _4642 = fast::normalize(_324._m2 * float4(_4619, 0.0)).xyz;
                            float _4657 = dot(_4642, _16429);
                            float _16947;
                            if ((((_988._m7 & 112) != int(0u)) || ((_988._m7 & 8) != int(0u))) || (_988._m14 != 0))
                            {
                                _16947 = abs(_4657);
                            }
                            else
                            {
                                _16947 = fast::max(0.0, _4657);
                            }
                            if ((_4628 * _16947) <= 0.0)
                            {
                                _17100 = _16447;
                                _17099 = _16444;
                                break;
                            }
                            float3 _4729 = (_2930._m1[_1328._m0[_4325]]._m1.xyz * _2930._m1[_1328._m0[_4325]]._m1.w) * _324._m13;
                            float3 _4742 = powr(fast::max(mix(float3(dot(_4729, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _4729, float3(_324._m14)) * _4628, float3(0.0)), float3(2.2000000476837158203125));
                            float _17005;
                            do
                            {
                                if (_2930._m1[_1328._m0[_4325]]._m2.x < 0.0)
                                {
                                    _17005 = 1.0;
                                    break;
                                }
                                float2 _4805 = float2(int2(_2280.get_width(), _2280.get_height()));
                                float2 _4812 = _2930._m1[_1328._m0[_4325]]._m2 / _4805;
                                float3 _4822 = _3408._m0 - _2930._m1[_1328._m0[_4325]]._m0.xyz;
                                float _4834 = ((_2930._m1[_1328._m0[_4325]]._m0.w * 3.0) * (length(_4822) / _2930._m1[_1328._m0[_4325]]._m0.w)) * 0.004999999888241291046142578125;
                                float3 _4856 = (_3408._m0 + ((_3408._m1 * _4834) * (1.0 - fast::max(dot(_3408._m1, fast::normalize(-_4822)), 0.0)))) - _2930._m1[_1328._m0[_4325]]._m0.xyz;
                                float _4862 = length(_4856) / _2930._m1[_1328._m0[_4325]]._m0.w;
                                float3 _4993 = abs(_4856);
                                float _4995 = _4993.x;
                                float _4997 = _4993.y;
                                bool _4998 = _4995 >= _4997;
                                bool _5006;
                                if (_4998)
                                {
                                    _5006 = _4995 >= _4993.z;
                                }
                                else
                                {
                                    _5006 = _4998;
                                }
                                int _16950;
                                if (_5006)
                                {
                                    _16950 = (_4856.x > 0.0) ? 0 : 1;
                                }
                                else
                                {
                                    bool _5032 = _4997 >= _4995;
                                    bool _5040;
                                    if (_5032)
                                    {
                                        _5040 = _4997 >= _4993.z;
                                    }
                                    else
                                    {
                                        _5040 = _5032;
                                    }
                                    int _16952;
                                    if (_5040)
                                    {
                                        _16952 = (_4856.y > 0.0) ? 2 : 3;
                                    }
                                    else
                                    {
                                        _16952 = (_4856.z > 0.0) ? 4 : 5;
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
                                            bool _5104 = _16950 == 3;
                                            float3 _16958;
                                            if (_5104)
                                            {
                                                _16958 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                _16958 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_16950 == 4));
                                            }
                                            _16962 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_5104));
                                            _16957 = _16958;
                                        }
                                        _16961 = _16962;
                                        _16956 = _16957;
                                    }
                                    _16960 = _16961;
                                    _16955 = _16956;
                                }
                                float2 _4874 = float2(0.5) / _4805;
                                float2 _4877 = _4812 + _4874;
                                float2 _4883 = (_4812 + float2(0.03125)) - _4874;
                                float _4890 = _4628 * fast::clamp(1.0 - (_3418 * 0.00048828125), 0.0, 1.0);
                                int _16965;
                                if (_4890 > 0.300000011920928955078125)
                                {
                                    _16965 = 1;
                                }
                                else
                                {
                                    _16965 = (_4890 > 0.100000001490116119384765625) ? 2 : 4;
                                }
                                int _4903 = max(1, (_324._m18 / _16965));
                                float _16967;
                                _16967 = 0.0;
                                float _4977;
                                for (int _16966 = 0; _16966 < _4903; _16967 = _4977, _16966++)
                                {
                                    float3 _4949 = _4856 + (((_16955 * ((_4012 * _2547[_16966].x) - (_4010 * _2547[_16966].y))) - (_16960 * ((_4010 * _2547[_16966].x) + (_4012 * _2547[_16966].y)))) * _4834);
                                    float3 _5121 = abs(_4949);
                                    float _5123 = _5121.x;
                                    float _5125 = _5121.y;
                                    bool _5126 = _5123 >= _5125;
                                    bool _5134;
                                    if (_5126)
                                    {
                                        _5134 = _5123 >= _5121.z;
                                    }
                                    else
                                    {
                                        _5134 = _5126;
                                    }
                                    float _16968;
                                    float _16973;
                                    float _16978;
                                    int _16983;
                                    if (_5134)
                                    {
                                        bool _5140 = _4949.x > 0.0;
                                        float _16969;
                                        if (_5140)
                                        {
                                            _16969 = -_4949.z;
                                        }
                                        else
                                        {
                                            _16969 = _4949.z;
                                        }
                                        _16983 = _5140 ? 0 : 1;
                                        _16978 = _5123;
                                        _16973 = -_4949.y;
                                        _16968 = _16969;
                                    }
                                    else
                                    {
                                        bool _5160 = _5125 >= _5123;
                                        bool _5168;
                                        if (_5160)
                                        {
                                            _5168 = _5125 >= _5121.z;
                                        }
                                        else
                                        {
                                            _5168 = _5160;
                                        }
                                        float _16970;
                                        float _16975;
                                        float _16980;
                                        int _16985;
                                        if (_5168)
                                        {
                                            bool _5174 = _4949.y > 0.0;
                                            float _16976;
                                            if (_5174)
                                            {
                                                _16976 = _4949.z;
                                            }
                                            else
                                            {
                                                _16976 = -_4949.z;
                                            }
                                            _16985 = _5174 ? 2 : 3;
                                            _16980 = _5125;
                                            _16975 = _16976;
                                            _16970 = _4949.x;
                                        }
                                        else
                                        {
                                            bool _5192 = _4949.z > 0.0;
                                            float _16972;
                                            if (_5192)
                                            {
                                                _16972 = _4949.x;
                                            }
                                            else
                                            {
                                                _16972 = -_4949.x;
                                            }
                                            _16985 = _5192 ? 4 : 5;
                                            _16980 = _5121.z;
                                            _16975 = -_4949.y;
                                            _16970 = _16972;
                                        }
                                        _16983 = _16985;
                                        _16978 = _16980;
                                        _16973 = _16975;
                                        _16968 = _16970;
                                    }
                                    float2 _5217 = (float2(_16968, _16973) / float2(2.0 * _16978)) + float2(0.5);
                                    _5217.y = 1.0 - _5217.y;
                                    float3 _4973 = float3(fast::clamp(_4812 + (_5217 * float2(0.03125)), _4877, _4883), _4862);
                                    float _16988;
                                    do
                                    {
                                        if (_16983 == 0)
                                        {
                                            _16988 = _2280.sample_compare(_2280Smplr, _4973.xy, _4862);
                                            break;
                                        }
                                        else
                                        {
                                            if (_16983 == 1)
                                            {
                                                _16988 = _2291.sample_compare(_2291Smplr, _4973.xy, _4862);
                                                break;
                                            }
                                            else
                                            {
                                                if (_16983 == 2)
                                                {
                                                    _16988 = _2302.sample_compare(_2302Smplr, _4973.xy, _4862);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_16983 == 3)
                                                    {
                                                        _16988 = _2313.sample_compare(_2313Smplr, _4973.xy, _4862);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_16983 == 4)
                                                        {
                                                            _16988 = _2324.sample_compare(_2324Smplr, _4973.xy, _4862);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            _16988 = _2331.sample_compare(_2331Smplr, _4973.xy, _4862);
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
                                    _4977 = _16967 + _16988;
                                }
                                _17005 = _16967 / float(_4903);
                                break;
                            } while(false);
                            if (_17005 <= 0.0)
                            {
                                _17100 = _16447;
                                _17099 = _16444;
                                break;
                            }
                            _17100 = _16447 + ((_4742 * _16947) * _17005);
                            _17099 = _16444 + (((_4742 * _17005) * _14993.xyz) * powr(fast::max(0.0, dot(fast::normalize(_4642 + _3413), _16429)), _16428.w));
                            break;
                        } while(false);
                    }
                    _16446 = _16447;
                    _16443 = _16444;
                }
                else
                {
                    _16446 = float3(0.0);
                    _16443 = float3(0.0);
                }
                float3 _16442;
                float3 _16445;
                _16445 = _16446;
                _16442 = _16443;
                spvUnsafeArray<uint4, 4> _4293;
                float3 _17292;
                float3 _17293;
                for (int _16433 = 0; _16433 < _2960._m0; _16445 = _17293, _16442 = _17292, _16433++)
                {
                    _4293[0] = _2967._m0[0u];
                    _4293[1] = _2967._m0[1u];
                    _4293[2] = _2967._m0[2u];
                    _4293[3] = _2967._m0[3u];
                    if ((_4293[_16433 >> 7][(_16433 >> 5) & 3] & (1u << uint(_16433 & 31))) != 0u)
                    {
                        float3 _16919;
                        float3 _16920;
                        do
                        {
                            float3 _5343 = _2960._m1[_16433]._m0.xyz - _3408._m0;
                            float _5352 = fast::clamp(1.0 - (length(_5343) / _2960._m1[_16433]._m0.w), 0.0, 1.0);
                            if (_5352 <= 0.0)
                            {
                                _16920 = _16445;
                                _16919 = _16442;
                                break;
                            }
                            float3 _5366 = fast::normalize(_324._m2 * float4(_5343, 0.0)).xyz;
                            float _5381 = dot(_5366, _16429);
                            float _16767;
                            if ((((_988._m7 & 112) != int(0u)) || ((_988._m7 & 8) != int(0u))) || (_988._m14 != 0))
                            {
                                _16767 = abs(_5381);
                            }
                            else
                            {
                                _16767 = fast::max(0.0, _5381);
                            }
                            if ((_5352 * _16767) <= 0.0)
                            {
                                _16920 = _16445;
                                _16919 = _16442;
                                break;
                            }
                            float3 _5453 = (_2960._m1[_16433]._m1.xyz * _2960._m1[_16433]._m1.w) * _324._m13;
                            float3 _5466 = powr(fast::max(mix(float3(dot(_5453, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _5453, float3(_324._m14)) * _5352, float3(0.0)), float3(2.2000000476837158203125));
                            float _16825;
                            do
                            {
                                if (_2960._m1[_16433]._m2.x < 0.0)
                                {
                                    _16825 = 1.0;
                                    break;
                                }
                                float2 _5529 = float2(int2(_2280.get_width(), _2280.get_height()));
                                float2 _5536 = _2960._m1[_16433]._m2 / _5529;
                                float3 _5546 = _3408._m0 - _2960._m1[_16433]._m0.xyz;
                                float _5558 = ((_2960._m1[_16433]._m0.w * 3.0) * (length(_5546) / _2960._m1[_16433]._m0.w)) * 0.004999999888241291046142578125;
                                float3 _5580 = (_3408._m0 + ((_3408._m1 * _5558) * (1.0 - fast::max(dot(_3408._m1, fast::normalize(-_5546)), 0.0)))) - _2960._m1[_16433]._m0.xyz;
                                float _5586 = length(_5580) / _2960._m1[_16433]._m0.w;
                                float3 _5717 = abs(_5580);
                                float _5719 = _5717.x;
                                float _5721 = _5717.y;
                                bool _5722 = _5719 >= _5721;
                                bool _5730;
                                if (_5722)
                                {
                                    _5730 = _5719 >= _5717.z;
                                }
                                else
                                {
                                    _5730 = _5722;
                                }
                                int _16770;
                                if (_5730)
                                {
                                    _16770 = (_5580.x > 0.0) ? 0 : 1;
                                }
                                else
                                {
                                    bool _5756 = _5721 >= _5719;
                                    bool _5764;
                                    if (_5756)
                                    {
                                        _5764 = _5721 >= _5717.z;
                                    }
                                    else
                                    {
                                        _5764 = _5756;
                                    }
                                    int _16772;
                                    if (_5764)
                                    {
                                        _16772 = (_5580.y > 0.0) ? 2 : 3;
                                    }
                                    else
                                    {
                                        _16772 = (_5580.z > 0.0) ? 4 : 5;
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
                                            bool _5828 = _16770 == 3;
                                            float3 _16778;
                                            if (_5828)
                                            {
                                                _16778 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                _16778 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_16770 == 4));
                                            }
                                            _16782 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_5828));
                                            _16777 = _16778;
                                        }
                                        _16781 = _16782;
                                        _16776 = _16777;
                                    }
                                    _16780 = _16781;
                                    _16775 = _16776;
                                }
                                float2 _5598 = float2(0.5) / _5529;
                                float2 _5601 = _5536 + _5598;
                                float2 _5607 = (_5536 + float2(0.03125)) - _5598;
                                float _5614 = _5352 * fast::clamp(1.0 - (_3418 * 0.00048828125), 0.0, 1.0);
                                int _16785;
                                if (_5614 > 0.300000011920928955078125)
                                {
                                    _16785 = 1;
                                }
                                else
                                {
                                    _16785 = (_5614 > 0.100000001490116119384765625) ? 2 : 4;
                                }
                                int _5627 = max(1, (_324._m18 / _16785));
                                float _16787;
                                _16787 = 0.0;
                                float _5701;
                                for (int _16786 = 0; _16786 < _5627; _16787 = _5701, _16786++)
                                {
                                    float3 _5673 = _5580 + (((_16775 * ((_4012 * _2547[_16786].x) - (_4010 * _2547[_16786].y))) - (_16780 * ((_4010 * _2547[_16786].x) + (_4012 * _2547[_16786].y)))) * _5558);
                                    float3 _5845 = abs(_5673);
                                    float _5847 = _5845.x;
                                    float _5849 = _5845.y;
                                    bool _5850 = _5847 >= _5849;
                                    bool _5858;
                                    if (_5850)
                                    {
                                        _5858 = _5847 >= _5845.z;
                                    }
                                    else
                                    {
                                        _5858 = _5850;
                                    }
                                    float _16788;
                                    float _16793;
                                    float _16798;
                                    int _16803;
                                    if (_5858)
                                    {
                                        bool _5864 = _5673.x > 0.0;
                                        float _16789;
                                        if (_5864)
                                        {
                                            _16789 = -_5673.z;
                                        }
                                        else
                                        {
                                            _16789 = _5673.z;
                                        }
                                        _16803 = _5864 ? 0 : 1;
                                        _16798 = _5847;
                                        _16793 = -_5673.y;
                                        _16788 = _16789;
                                    }
                                    else
                                    {
                                        bool _5884 = _5849 >= _5847;
                                        bool _5892;
                                        if (_5884)
                                        {
                                            _5892 = _5849 >= _5845.z;
                                        }
                                        else
                                        {
                                            _5892 = _5884;
                                        }
                                        float _16790;
                                        float _16795;
                                        float _16800;
                                        int _16805;
                                        if (_5892)
                                        {
                                            bool _5898 = _5673.y > 0.0;
                                            float _16796;
                                            if (_5898)
                                            {
                                                _16796 = _5673.z;
                                            }
                                            else
                                            {
                                                _16796 = -_5673.z;
                                            }
                                            _16805 = _5898 ? 2 : 3;
                                            _16800 = _5849;
                                            _16795 = _16796;
                                            _16790 = _5673.x;
                                        }
                                        else
                                        {
                                            bool _5916 = _5673.z > 0.0;
                                            float _16792;
                                            if (_5916)
                                            {
                                                _16792 = _5673.x;
                                            }
                                            else
                                            {
                                                _16792 = -_5673.x;
                                            }
                                            _16805 = _5916 ? 4 : 5;
                                            _16800 = _5845.z;
                                            _16795 = -_5673.y;
                                            _16790 = _16792;
                                        }
                                        _16803 = _16805;
                                        _16798 = _16800;
                                        _16793 = _16795;
                                        _16788 = _16790;
                                    }
                                    float2 _5941 = (float2(_16788, _16793) / float2(2.0 * _16798)) + float2(0.5);
                                    _5941.y = 1.0 - _5941.y;
                                    float3 _5697 = float3(fast::clamp(_5536 + (_5941 * float2(0.03125)), _5601, _5607), _5586);
                                    float _16808;
                                    do
                                    {
                                        if (_16803 == 0)
                                        {
                                            _16808 = _2280.sample_compare(_2280Smplr, _5697.xy, _5586);
                                            break;
                                        }
                                        else
                                        {
                                            if (_16803 == 1)
                                            {
                                                _16808 = _2291.sample_compare(_2291Smplr, _5697.xy, _5586);
                                                break;
                                            }
                                            else
                                            {
                                                if (_16803 == 2)
                                                {
                                                    _16808 = _2302.sample_compare(_2302Smplr, _5697.xy, _5586);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_16803 == 3)
                                                    {
                                                        _16808 = _2313.sample_compare(_2313Smplr, _5697.xy, _5586);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_16803 == 4)
                                                        {
                                                            _16808 = _2324.sample_compare(_2324Smplr, _5697.xy, _5586);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            _16808 = _2331.sample_compare(_2331Smplr, _5697.xy, _5586);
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
                                    _5701 = _16787 + _16808;
                                }
                                _16825 = _16787 / float(_5627);
                                break;
                            } while(false);
                            if (_16825 <= 0.0)
                            {
                                _16920 = _16445;
                                _16919 = _16442;
                                break;
                            }
                            _16920 = _16445 + ((_5466 * _16767) * _16825);
                            _16919 = _16442 + (((_5466 * _16825) * _14993.xyz) * powr(fast::max(0.0, dot(fast::normalize(_5366 + _3413), _16429)), _16428.w));
                            break;
                        } while(false);
                        _17293 = _16920;
                        _17292 = _16919;
                    }
                    else
                    {
                        _17293 = _16445;
                        _17292 = _16442;
                    }
                }
                float3 _16496;
                do
                {
                    float4 _6117 = _1385.sample(_1385Smplr, _3408._m7);
                    float3 _6125 = ((_6117.xyz * 2.0) - float3(1.0)) * _324._m15;
                    float _6043 = length(_6125);
                    if (_6043 == 0.0)
                    {
                        _16496 = _16445;
                        break;
                    }
                    float _6069 = _6043 * ((dot(_3408._m3, fast::normalize(float3x3(_324._m2[0].xyz, _324._m2[1].xyz, _324._m2[2].xyz) * _6125)) < (-0.25)) ? 0.25 : 1.0);
                    if (_6069 == 0.0)
                    {
                        _16496 = _16445;
                        break;
                    }
                    float3 _6085 = (_3408._m0 * 0.0500000007450580596923828125) + float3(float(_324._m11) * 0.0005000000237487256526947021484375);
                    float3 _6140 = floor(_6085);
                    float3 _6143 = _6085 - _6140;
                    float3 _6151 = (_6143 * _6143) * (float3(3.0) - (_6143 * 2.0));
                    float3 _6225 = fract(_6140 * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6234 = _6225 + float3(dot(_6225, _6225.yxz + float3(19.1900005340576171875)));
                    float _6236 = _6234.x;
                    float _6238 = _6234.y;
                    float _6241 = _6234.z;
                    float3 _6268 = fract((_6140 + float3(1.0, 0.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6277 = _6268 + float3(dot(_6268, _6268.yxz + float3(19.1900005340576171875)));
                    float _6279 = _6277.x;
                    float _6281 = _6277.y;
                    float _6284 = _6277.z;
                    float _6165 = _6151.x;
                    float3 _6311 = fract((_6140 + float3(0.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6320 = _6311 + float3(dot(_6311, _6311.yxz + float3(19.1900005340576171875)));
                    float _6322 = _6320.x;
                    float _6324 = _6320.y;
                    float _6327 = _6320.z;
                    float3 _6354 = fract((_6140 + float3(1.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6363 = _6354 + float3(dot(_6354, _6354.yxz + float3(19.1900005340576171875)));
                    float _6365 = _6363.x;
                    float _6367 = _6363.y;
                    float _6370 = _6363.z;
                    float _6183 = _6151.z;
                    float3 _6397 = fract((_6140 + float3(0.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6406 = _6397 + float3(dot(_6397, _6397.yxz + float3(19.1900005340576171875)));
                    float _6408 = _6406.x;
                    float _6410 = _6406.y;
                    float _6413 = _6406.z;
                    float3 _6440 = fract((_6140 + float3(1.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6449 = _6440 + float3(dot(_6440, _6440.yxz + float3(19.1900005340576171875)));
                    float _6451 = _6449.x;
                    float _6453 = _6449.y;
                    float _6456 = _6449.z;
                    float3 _6483 = fract((_6140 + float3(0.0, 1.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6492 = _6483 + float3(dot(_6483, _6483.yxz + float3(19.1900005340576171875)));
                    float _6494 = _6492.x;
                    float _6496 = _6492.y;
                    float _6499 = _6492.z;
                    float3 _6526 = fract((_6140 + float3(1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6535 = _6526 + float3(dot(_6526, _6526.yxz + float3(19.1900005340576171875)));
                    float _6537 = _6535.x;
                    float _6539 = _6535.y;
                    float _6542 = _6535.z;
                    float _6220 = mix(mix(mix(dot(_6143, float3(-1.0) + (fract(float3((_6236 + _6238) * _6241, (_6236 + _6241) * _6238, (_6238 + _6241) * _6236)) * 2.0)), dot(_6143 - float3(1.0, 0.0, 0.0), float3(-1.0) + (fract(float3((_6279 + _6281) * _6284, (_6279 + _6284) * _6281, (_6281 + _6284) * _6279)) * 2.0)), _6165), mix(dot(_6143 - float3(0.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_6322 + _6324) * _6327, (_6322 + _6327) * _6324, (_6324 + _6327) * _6322)) * 2.0)), dot(_6143 - float3(1.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_6365 + _6367) * _6370, (_6365 + _6370) * _6367, (_6367 + _6370) * _6365)) * 2.0)), _6165), _6183), mix(mix(dot(_6143 - float3(0.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_6408 + _6410) * _6413, (_6408 + _6413) * _6410, (_6410 + _6413) * _6408)) * 2.0)), dot(_6143 - float3(1.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_6451 + _6453) * _6456, (_6451 + _6456) * _6453, (_6453 + _6456) * _6451)) * 2.0)), _6165), mix(dot(_6143 - float3(0.0, 1.0, 1.0), float3(-1.0) + (fract(float3((_6494 + _6496) * _6499, (_6494 + _6499) * _6496, (_6496 + _6499) * _6494)) * 2.0)), dot(_6143 - float3(1.0), float3(-1.0) + (fract(float3((_6537 + _6539) * _6542, (_6537 + _6542) * _6539, (_6539 + _6542) * _6537)) * 2.0)), _6165), _6183), _6151.y);
                    _16496 = _16445 + fast::max(float3(0.0), ((_4449 + _16445) * _6069) * fast::clamp(powr(1.019999980926513671875 - abs(_6220), 5.0), 0.0, 1.0));
                    break;
                } while(false);
                bool _6587 = (_988._m7 & 112) != int(0u);
                bool _6591 = (_988._m7 & 8) != int(0u);
                bool _6594 = _988._m14 != 0;
                float3 _16498;
                float3 _16499;
                _16499 = _16496;
                _16498 = _16442;
                float3 _17306;
                float3 _17307;
                float _17452;
                float _16685;
                for (int _16497 = 0; _16497 < _324._m27; _16685 = _17452, _16499 = _17307, _16498 = _17306, _16497++)
                {
                    float3 _6614 = fast::normalize(_324._m2 * float4(_324._m29[_16497]._m0.xyz, 0.0)).xyz;
                    float _6618 = dot(_6614, _16429);
                    float _16653;
                    if ((_6587 || _6591) || _6594)
                    {
                        _16653 = abs(_6618);
                    }
                    else
                    {
                        _16653 = fast::max(0.0, _6618);
                    }
                    if (_16653 <= 0.0)
                    {
                        _17452 = _16685;
                        _17307 = _16499;
                        _17306 = _16498;
                        continue;
                    }
                    float _16696;
                    if (_324._m29[_16497]._m5 > 0.0)
                    {
                        float _6733 = mix(1.0, _1735.sample(_1735Smplr, (((_3408._m0.xy + (_324._m41.xy * (_324._m41.z - _3408._m0.z))) - _324._m40.xy) * _324._m40.zw), level(0.0)).x, _324._m29[_16497]._m5 * fast::clamp(1.0 - ((_3408._m0.z - _324._m41.z) * _324._m41.w), 0.0, 1.0));
                        if (_6733 <= 0.0)
                        {
                            _17452 = _16685;
                            _17307 = _16499;
                            _17306 = _16498;
                            continue;
                        }
                        _16696 = _6733;
                    }
                    else
                    {
                        _16696 = 1.0;
                    }
                    float _16680;
                    do
                    {
                        if (_324._m29[_16497]._m3 == 0)
                        {
                            _16680 = 1.0;
                            break;
                        }
                        float2 _6785 = float2(1.0) / float2(int3(_1850.get_width(), _1850.get_height(), _1850.get_array_size()).xy);
                        bool _16672;
                        float _16681;
                        int _16656 = 0;
                        for (;;)
                        {
                            if (_16656 < _324._m29[_16497]._m3)
                            {
                                int _6868 = _16656 / 4;
                                int _6870 = spvSMod(_16656, 4);
                                float4 _6886 = _324._m29[_16497]._m7[_16656] * float4(_3408._m0 + (_4395 * _324._m29[_16497]._m2[_6868][_6870]), 1.0);
                                float _6889 = _6886.x * 0.5;
                                float _6890 = _6889 + 0.5;
                                float _6893 = _6886.y * 0.5;
                                float _6894 = 0.5 - _6893;
                                float _6896 = _6886.z;
                                float3 _6897 = float3(_6890, _6894, _6896);
                                float _6913 = _6785.x * 2.0;
                                float _6914 = fast::min(fast::min(_6890, _6894), fast::min(0.5 - _6889, _6893 + 0.5)) - _6913;
                                if ((isunordered(_6914, 0.0) || _6914 < 0.0))
                                {
                                    _16656++;
                                    continue;
                                }
                                float _6962 = float(_324._m29[_16497]._m4 + _16656);
                                int _16657;
                                float _16658;
                                _16658 = 0.0;
                                _16657 = -1;
                                float _16679;
                                for (; _16657 <= 1; _16658 = _16679, _16657++)
                                {
                                    _16679 = _16658;
                                    for (int _16677 = -1; _16677 <= 1; )
                                    {
                                        float4 _6989 = float4(_6897.xy + (float2(float(_16657), float(_16677)) * _6785), _6962, _6896);
                                        _16679 += _1850.sample_compare(_1850Smplr, _6989.xy, uint(rint(_6989.z)), _6896);
                                        _16677++;
                                        continue;
                                    }
                                }
                                float _7003 = _16658 * 0.111111111938953399658203125;
                                int _6934 = _16656 + 1;
                                bool _6940 = _324._m29[_16497]._m6 > 0.0;
                                float _16659;
                                if ((_6934 == _324._m29[_16497]._m3) && _6940)
                                {
                                    _16659 = mix(1.0, _7003, fast::clamp(_6914 / _324._m29[_16497]._m6, 0.0, 1.0));
                                }
                                else
                                {
                                    _16659 = _7003;
                                }
                                float _6810 = _6914 * 10.0;
                                bool _6812 = _6810 < 1.0;
                                bool _6819;
                                if (_6812)
                                {
                                    _6819 = _6934 < _324._m29[_16497]._m3;
                                }
                                else
                                {
                                    _6819 = _6812;
                                }
                                float _16669;
                                if (_6819)
                                {
                                    float4 _7028 = _324._m29[_16497]._m7[_6934] * float4(_3408._m0 + (_4395 * _324._m29[_16497]._m2[_6934 / 4][spvSMod(_6934, 4)]), 1.0);
                                    float _7031 = _7028.x * 0.5;
                                    float _7032 = _7031 + 0.5;
                                    float _7035 = _7028.y * 0.5;
                                    float _7036 = 0.5 - _7035;
                                    float _7038 = _7028.z;
                                    float3 _7039 = float3(_7032, _7036, _7038);
                                    float _7056 = fast::min(fast::min(_7032, _7036), fast::min(0.5 - _7031, _7035 + 0.5)) - _6913;
                                    float _16670;
                                    if (_7056 >= 0.0)
                                    {
                                        float _7104 = float(_324._m29[_16497]._m4 + _6934);
                                        int _16664;
                                        float _16665;
                                        _16665 = 0.0;
                                        _16664 = -1;
                                        float _16676;
                                        for (; _16664 <= 1; _16665 = _16676, _16664++)
                                        {
                                            _16676 = _16665;
                                            for (int _16674 = -1; _16674 <= 1; )
                                            {
                                                float4 _7131 = float4(_7039.xy + (float2(float(_16664), float(_16674)) * _6785), _7104, _7038);
                                                _16676 += _1850.sample_compare(_1850Smplr, _7131.xy, uint(rint(_7131.z)), _7038);
                                                _16674++;
                                                continue;
                                            }
                                        }
                                        float _7145 = _16665 * 0.111111111938953399658203125;
                                        float _16666;
                                        if (((_16656 + 2) == _324._m29[_16497]._m3) && _6940)
                                        {
                                            _16666 = mix(1.0, _7145, fast::clamp(_7056 / _324._m29[_16497]._m6, 0.0, 1.0));
                                        }
                                        else
                                        {
                                            _16666 = _7145;
                                        }
                                        _16670 = mix(_16666, _16659, _6810);
                                    }
                                    else
                                    {
                                        float _16671;
                                        if (_6940)
                                        {
                                            _16671 = mix(1.0, _16659, _6810);
                                        }
                                        else
                                        {
                                            _16671 = _16659;
                                        }
                                        _16670 = _16671;
                                    }
                                    _16669 = _16670;
                                }
                                else
                                {
                                    _16669 = _16659;
                                }
                                _16681 = _16669;
                                _16672 = true;
                                break;
                            }
                            else
                            {
                                _16681 = _16685;
                                _16672 = false;
                                break;
                            }
                        }
                        if (_16672)
                        {
                            _16680 = _16681;
                            break;
                        }
                        _16680 = 1.0;
                        break;
                    } while(false);
                    float _6660 = _16696 * _16680;
                    if (_6660 <= 0.0)
                    {
                        _17452 = _16680;
                        _17307 = _16499;
                        _17306 = _16498;
                        continue;
                    }
                    float3 _7165 = (_324._m29[_16497]._m1.xyz * _324._m29[_16497]._m1.w) * _324._m13;
                    float3 _7178 = powr(fast::max(mix(float3(dot(_7165, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _7165, float3(_324._m14)), float3(0.0)), float3(2.2000000476837158203125));
                    _17452 = _16680;
                    _17307 = _16499 + ((_7178 * _16653) * _6660);
                    _17306 = _16498 + (((_7178 * _6660) * _14993.xyz) * powr(fast::max(0.0, dot(fast::normalize(_6614 + _3413), _16429)), _16428.w));
                }
                _16506 = _16498;
                _16501 = _16499;
                _16500 = _4449;
            }
            else
            {
                _16506 = float3(0.0);
                _16501 = float3(0.0);
                _16500 = float3(0.0);
            }
            float3 _16515;
            float3 _16516;
            float3 _16517;
            if (_3998 > 0.0)
            {
                float3 _4036 = float3(_3998);
                bool _7230;
                if (_3428)
                {
                    _7230 = (_988._m7 & 120) == 0;
                }
                else
                {
                    _7230 = _3428;
                }
                float3 _7233 = fast::normalize(_3408._m1);
                float3 _16503;
                _16503 = float3(0.0);
                float3 _17308;
                for (int _16502 = 0; _16502 < _324._m27; _16503 = _17308, _16502++)
                {
                    float _7246 = dot(_324._m29[_16502]._m0.xyz, _7233);
                    float _16631;
                    if (_7230)
                    {
                        _16631 = fast::max(0.0, _7246);
                    }
                    else
                    {
                        _16631 = abs(_7246);
                    }
                    if (_16631 <= 0.0)
                    {
                        _17308 = _16503;
                        continue;
                    }
                    float _16633;
                    if (_324._m29[_16502]._m5 > 0.0)
                    {
                        _16633 = mix(1.0, _1735.sample(_1735Smplr, (((_3408._m0.xy + (_324._m41.xy * (_324._m41.z - _3408._m0.z))) - _324._m40.xy) * _324._m40.zw), level(0.0)).x, _324._m29[_16502]._m5 * fast::clamp(1.0 - ((_3408._m0.z - _324._m41.z) * _324._m41.w), 0.0, 1.0));
                    }
                    else
                    {
                        _16633 = 1.0;
                    }
                    float _16646;
                    if (_16633 > 0.0)
                    {
                        float _16636;
                        do
                        {
                            int _7362 = _324._m29[_16502]._m3 - 1;
                            if (_7362 < 0)
                            {
                                _16636 = 1.0;
                                break;
                            }
                            float4 _7443 = _324._m29[_16502]._m7[_7362] * float4(_3408._m0 + (_7233 * _324._m29[_16502]._m2[_7362 / 4][spvSMod(_7362, 4)]), 1.0);
                            float _7446 = _7443.x * 0.5;
                            float _7447 = _7446 + 0.5;
                            float _7450 = _7443.y * 0.5;
                            float _7451 = 0.5 - _7450;
                            float _7453 = _7443.z;
                            float _7471 = fast::min(fast::min(_7447, _7451), fast::min(0.5 - _7446, _7450 + 0.5)) - ((float2(1.0) / float2(int3(_1850.get_width(), _1850.get_height(), _1850.get_array_size()).xy)).x * 2.0);
                            if ((isunordered(_7471, 0.0) || _7471 < 0.0))
                            {
                                _16636 = 1.0;
                                break;
                            }
                            float4 _7398 = float4(_7447, _7451, float(_324._m29[_16502]._m4 + _7362), _7453);
                            float _7400 = _1850.sample_compare(_1850Smplr, _7398.xy, uint(rint(_7398.z)), _7453);
                            float _16635;
                            if (_324._m29[_16502]._m6 > 0.0)
                            {
                                _16635 = mix(1.0, _7400, fast::clamp(_7471 / _324._m29[_16502]._m6, 0.0, 1.0));
                            }
                            else
                            {
                                _16635 = _7400;
                            }
                            _16636 = _16635;
                            break;
                        } while(false);
                        _16646 = _16633 * _16636;
                    }
                    else
                    {
                        _16646 = _16633;
                    }
                    float3 _7493 = (_324._m29[_16502]._m1.xyz * _324._m29[_16502]._m1.w) * _324._m13;
                    _17308 = _16503 + ((powr(fast::max(mix(float3(dot(_7493, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _7493, float3(_324._m14)), float3(0.0)), float3(2.2000000476837158203125)) * _16631) * _16646);
                }
                _16517 = mix(_16500, _3408._m9, _4036);
                _16516 = mix(_16501, _3408._m10 + _16503, _4036);
                _16515 = _16506 * (1.0 - _3998);
            }
            else
            {
                _16517 = _16500;
                _16516 = _16501;
                _16515 = _16506;
            }
            bool _7532;
            float _16568;
            do
            {
                _7532 = _324._m42.x <= 0.0;
                if (_7532)
                {
                    _16568 = 1.0;
                    break;
                }
                float _16564;
                if (gl_FragCoord.z >= 0.89999997615814208984375)
                {
                    _16564 = (gl_FragCoord.z - 0.89999997615814208984375) * 10.0;
                }
                else
                {
                    _16564 = gl_FragCoord.z;
                }
                float _7562 = (_324._m9.x * _324._m9.y) / ((_16564 * (_324._m9.y - _324._m9.x)) + _324._m9.x);
                int2 _7565 = int2(_1462.get_width(), _1462.get_height());
                float2 _7577 = ((gl_FragCoord.xy / float2(_324._m0.zw)) * float2(_7565)) - float2(0.5);
                int2 _7580 = int2(floor(_7577));
                float2 _7584 = _7577 - float2(_7580);
                float _7587 = (0.02999999932944774627685546875 * _7562) + 0.0500000007450580596923828125;
                float _16566;
                float _16567;
                _16567 = 0.0;
                _16566 = 0.0;
                for (int _16565 = 0; _16565 < 4; )
                {
                    int2 _7597 = int2(_16565 & 1, _16565 >> 1);
                    float4 _7607 = _1462.read(uint2(clamp(_7580 + _7597, int2(0), _7565 - int2(1))), 0);
                    float2 _7614 = mix(float2(1.0) - _7584, _7584, float2(_7597));
                    float _7620 = (_7607.y - _7562) / _7587;
                    float _7630 = 1.0 + (_7620 * _7620);
                    float _7636 = ((_7614.x * _7614.y) + 0.001000000047497451305389404296875) / (_7630 * _7630);
                    _16567 += _7636;
                    _16566 += (_7607.x * _7636);
                    _16565++;
                    continue;
                }
                _16568 = _16566 / _16567;
                break;
            } while(false);
            float4 _3548 = out.m_3402;
            float3 _7675 = powr(fast::max((powr(fast::max(_3548.xyz, float3(0.0)), float3(2.2000000476837158203125)) * (((_16517 * (1.0 - (in.m_3377 * _324._m16))) * _16568) + _16516)) + _16515, float3(0.0)), float3(0.4545454680919647216796875));
            out.m_3402.x = _7675.x;
            out.m_3402.y = _7675.y;
            out.m_3402.z = _7675.z;
            float4 _3561 = out.m_3402;
            float _7683 = _324._m6.w * _324._m34;
            float3 _7757 = transpose(float3x3(_324._m2[0].xyz, _324._m2[1].xyz, _324._m2[2].xyz)) * _324._m2[3].xyz;
            float3 _7758 = -_7757;
            float _7710 = _7758.z;
            float _7714 = fast::min(_7710, _3408._m0.z);
            float _7718 = fast::max(_7710, _3408._m0.z);
            float _7721 = _7718 - _7714;
            float _16617;
            if (_7721 > 1.0)
            {
                _16617 = ((fast::min(_7718, _324._m35) - fast::min(_7714, _324._m35)) + (_324._m37 * (exp((-fast::max(fast::max(_7714, _324._m35) - _324._m35, 0.0)) / _324._m37) - exp((-fast::max(fast::max(_7718, _324._m35) - _324._m35, 0.0)) / _324._m37)))) / _7721;
            }
            else
            {
                _16617 = exp((-fast::max((0.5 * (_7714 + _7718)) - _324._m35, 0.0)) / _324._m37);
            }
            float3 _3574 = mix(_3561.xyz, _324._m6.xyz, float3(_7683 * smoothstep(_324._m7.x, fast::max(_324._m7.y, _324._m7.x + 1.0), _3418 * mix(_16617, 1.0, _324._m36))));
            out.m_3402.x = _3574.x;
            out.m_3402.y = _3574.y;
            out.m_3402.z = _3574.z;
            if (_324._m42.z > 0.0)
            {
                float _16622;
                do
                {
                    if (_7532)
                    {
                        _16622 = 1.0;
                        break;
                    }
                    float _16618;
                    if (gl_FragCoord.z >= 0.89999997615814208984375)
                    {
                        _16618 = (gl_FragCoord.z - 0.89999997615814208984375) * 10.0;
                    }
                    else
                    {
                        _16618 = gl_FragCoord.z;
                    }
                    float _7882 = (_324._m9.x * _324._m9.y) / ((_16618 * (_324._m9.y - _324._m9.x)) + _324._m9.x);
                    int2 _7885 = int2(_1462.get_width(), _1462.get_height());
                    float2 _7897 = ((gl_FragCoord.xy / float2(_324._m0.zw)) * float2(_7885)) - float2(0.5);
                    int2 _7900 = int2(floor(_7897));
                    float2 _7904 = _7897 - float2(_7900);
                    float _7907 = (0.02999999932944774627685546875 * _7882) + 0.0500000007450580596923828125;
                    float _16620;
                    float _16621;
                    _16621 = 0.0;
                    _16620 = 0.0;
                    for (int _16619 = 0; _16619 < 4; )
                    {
                        int2 _7917 = int2(_16619 & 1, _16619 >> 1);
                        float4 _7927 = _1462.read(uint2(clamp(_7900 + _7917, int2(0), _7885 - int2(1))), 0);
                        float2 _7934 = mix(float2(1.0) - _7904, _7904, float2(_7917));
                        float _7940 = (_7927.y - _7882) / _7907;
                        float _7950 = 1.0 + (_7940 * _7940);
                        float _7956 = ((_7934.x * _7934.y) + 0.001000000047497451305389404296875) / (_7950 * _7950);
                        _16621 += _7956;
                        _16620 += (_7927.x * _7956);
                        _16619++;
                        continue;
                    }
                    _16622 = _16620 / _16621;
                    break;
                } while(false);
                out.m_3402.x = _16622;
                out.m_3402.y = _16622;
                out.m_3402.z = _16622;
            }
            float _16627;
            do
            {
                if (_324._m6.w <= 0.0)
                {
                    _16627 = 0.0;
                    break;
                }
                float _16623;
                do
                {
                    if (_324._m28.y <= 0.0)
                    {
                        _16623 = 0.0;
                        break;
                    }
                    _16623 = smoothstep(_324._m28.x, fast::max(_324._m28.y, _324._m28.x + 1.0), distance(_7758, _3408._m0));
                    break;
                } while(false);
                float _16626;
                do
                {
                    if (_324._m7.w <= 0.0)
                    {
                        _16626 = 0.0;
                        break;
                    }
                    float _16625;
                    _16625 = 0.0;
                    for (int _16624 = 0; _16624 < 16; )
                    {
                        float2 _8073 = mix(_7758.xy, _3408._m0.xy, float2((float(_16624) + 0.5) * 0.0625));
                        float2 _8084 = fast::min(_8073 - _324._m8.xy, _324._m8.zw - _8073);
                        _16625 += (1.0 - smoothstep(0.0, _324._m7.w, fast::min(_8084.x, _8084.y)));
                        _16624++;
                        continue;
                    }
                    _16626 = 1.0 - exp(-(((_16625 * 0.375) * distance(_7758.xy, _3408._m0.xy)) / _324._m7.w));
                    break;
                } while(false);
                _16627 = _324._m6.w * fast::max(_16623, _16626);
                break;
            } while(false);
            if (_16627 > 0.0)
            {
                float4 _3603 = out.m_3402;
                float3 _8124 = fast::normalize(_3408._m0 + _7757);
                float4 _8158 = _886.sample(_886Smplr, float3(-_8124.x, _8124.yz));
                float _8181 = fast::max(dot(_8124, _324._m31.xyz), 0.0);
                float _8185 = 1.0 - abs(_8124.z);
                float _16629;
                do
                {
                    if (_324._m7.z <= 0.0)
                    {
                        _16629 = 0.0;
                        break;
                    }
                    float3 _8240 = fast::normalize(_8124);
                    float _8242 = _8240.z;
                    float _16628;
                    if (_8242 > 0.0)
                    {
                        _16628 = fast::clamp((fast::max(_324._m35 - _7710, 0.0) + (_324._m37 * exp((-fast::max(fast::max(_7710, _324._m35) - _324._m35, 0.0)) / _324._m37))) / (_8242 * _324._m7.y), 0.0, 1.0);
                    }
                    else
                    {
                        _16628 = 1.0;
                    }
                    _16629 = (_7683 * (1.0 - smoothstep(0.0, _324._m7.z, _8242))) * mix(_16628, 1.0, _324._m36);
                    break;
                } while(false);
                float3 _3611 = mix(_3603.xyz, mix((_8158.xyz * _324._m30.xyz) + (_324._m33.xyz * ((((((_8181 * _8181) * _8181) * _8181) * _8185) * _8185) + (0.5 * powr(_8181, 64.0)))), _324._m6.xyz, float3(fast::max(_16629, _324._m6.w * _324._m30.w))), float3(_16627));
                out.m_3402.x = _3611.x;
                out.m_3402.y = _3611.y;
                out.m_3402.z = _3611.z;
            }
        }
        else
        {
            float4 _15555;
            if ((_988._m14 & 33554432) == 33554432)
            {
                float3 _8372 = transpose(float3x3(_324._m2[0].xyz, _324._m2[1].xyz, _324._m2[2].xyz)) * _324._m2[3].xyz;
                float3 _8373 = -_8372;
                float3 _8328 = fast::normalize(_3408._m0 + _8372);
                float3 _8333 = faceforward(fast::normalize(_3408._m1), _8328, _3408._m1);
                float _8338 = fast::clamp(1.0 + dot(_8333, _8328), 0.0, 1.0);
                float3 _8341 = reflect(_8328, _8333);
                float4 _8389 = _886.sample(_886Smplr, float3(-_8341.x, _8341.yz));
                float _8412 = fast::max(dot(_8341, _324._m31.xyz), 0.0);
                float _8416 = 1.0 - abs(_8341.z);
                float _15554;
                do
                {
                    if (_324._m7.z <= 0.0)
                    {
                        _15554 = 0.0;
                        break;
                    }
                    float3 _8471 = fast::normalize(_8341);
                    float _8473 = _8471.z;
                    float _15553;
                    if (_8473 > 0.0)
                    {
                        float _8477 = _8373.z;
                        _15553 = fast::clamp((fast::max(_324._m35 - _8477, 0.0) + (_324._m37 * exp((-fast::max(fast::max(_8477, _324._m35) - _324._m35, 0.0)) / _324._m37))) / (_8473 * _324._m7.y), 0.0, 1.0);
                    }
                    else
                    {
                        _15553 = 1.0;
                    }
                    _15554 = ((_324._m6.w * _324._m34) * (1.0 - smoothstep(0.0, _324._m7.z, _8473))) * mix(_15553, 1.0, _324._m36);
                    break;
                } while(false);
                float3 _8400 = mix((_8389.xyz * _324._m30.xyz) + (_324._m33.xyz * ((((((_8412 * _8412) * _8412) * _8412) * _8416) * _8416) + (0.5 * powr(_8412, 64.0)))), _324._m6.xyz, float3(fast::max(_15554, _324._m6.w * _324._m30.w)));
                _15555 = float4(_8400, mix(0.07999999821186065673828125, 1.0, (((_8338 * _8338) * _8338) * _8338) * _8338)) * _3408._m8;
            }
            else
            {
                float4 _15552;
                do
                {
                    if ((_988._m14 & 2048) == 2048)
                    {
                        _15552 = mix(_1103.sample(_1103Smplr, _3408._m6), _1107.sample(_1107Smplr, _3408._m6), float4(_988._m21));
                        break;
                    }
                    _15552 = _1103.sample(_1103Smplr, _3408._m6);
                    break;
                } while(false);
                _15555 = _15552 * _3408._m8;
            }
            float4 _15558;
            if (_324._m26 == 2)
            {
                float3 _15556;
                do
                {
                    int3 _8635 = clamp(int3(floor(((_3408._m0 - _324._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_324._m5._m3.xyz) - int3(1));
                    int _8662 = (((((_8635.z * int(_324._m5._m3.y)) + _8635.y) * int(_324._m5._m3.x)) + _8635.x) * 2) + 1;
                    if (_1311._m0[_8662] < 3)
                    {
                        _15556 = float3(0.0, 0.20000000298023223876953125, 1.0);
                        break;
                    }
                    else
                    {
                        if (_1311._m0[_8662] < 6)
                        {
                            _15556 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                            break;
                        }
                        else
                        {
                            if (_1311._m0[_8662] < 9)
                            {
                                _15556 = float3(1.0, 0.60000002384185791015625, 0.0);
                                break;
                            }
                        }
                    }
                    _15556 = float3(1.0, 0.100000001490116119384765625, 0.0);
                    break;
                } while(false);
                float3 _8584 = _15556 * (0.5 + dot(_15555.xyz, float3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625)));
                float4 _15254 = _15555;
                _15254.x = _8584.x;
                _15254.y = _8584.y;
                _15254.z = _8584.z;
                _15558 = _15254;
            }
            else
            {
                _15558 = _15555;
            }
            out.m_3402 = _15558;
            if ((_988._m14 & 65536) == 65536)
            {
                float _8704 = fast::clamp((_3418 - _324._m17) * 0.0078125, 0.0, 1.0);
                float3 _15732;
                float3 _15733;
                float3 _15738;
                if (_8704 < 1.0)
                {
                    float4 _15660;
                    float3 _15661;
                    if ((_988._m14 & 131072) == 131072)
                    {
                        _15661 = fast::normalize(_3408._m3);
                        _15660 = float4(_15558.xyz, powr(1.0 + _988._m11, 4.0));
                    }
                    else
                    {
                        float3 _8836 = float3(_3408._m6, 1.0);
                        float3 _8847 = float3(_988._m9, _988._m9, 1.0);
                        float3 _8871 = float3(_3408._m6, 2.0);
                        float4 _8872 = _963.sample(_963Smplr, _8871.xy, uint(rint(_8871.z)));
                        float2 _8904;
                        _8904.x = _963.calculate_clamped_lod(_963Smplr, _3408._m6);
                        _8904.y = _963.calculate_unclamped_lod(_963Smplr, _3408._m6);
                        float _8926 = powr(1.0 + (_988._m11 * _8872.w), 4.0);
                        _15661 = fast::normalize(float3x3(_3408._m4, _3408._m5, _3408._m3) * (((_963.sample(_963Smplr, _8836.xy, uint(rint(_8836.z))).xyz * 2.0) - float3(1.0)) * _8847));
                        _15660 = float4(_8872.xyz * _988._m10, _8926 * fast::min(1.0 / (1.0 + (_8926 * ((1.0 / fast::clamp(length(((_963.sample(_963Smplr, _8836.xy, uint(rint(_8836.z)), level(0.0)).xyz * 2.0) - float3(1.0)) * _8847), 0.0, 1.0)) - 1.0))), 1.0 / (1.0 + (_8926 * ((1.0 / fast::clamp(length(((_963.sample(_963Smplr, _8836.xy, uint(rint(_8836.z)), level(fast::max(1.0, _8904.x))).xyz * 2.0) - float3(1.0)) * _8847), 0.0, 1.0)) - 1.0)))));
                    }
                    float3 _8978 = powr(fast::max(_15660.xyz, float3(0.0)), float3(2.2000000476837158203125));
                    float4 _15269;
                    _15269.x = _8978.x;
                    _15269.y = _8978.y;
                    _15269.z = _8978.z;
                    float _8986 = fract(sin(dot(_3408._m0, float3(12.98980045318603515625, 78.233001708984375, 45.16400146484375))) * 43758.546875) * 6.28318500518798828125;
                    float _8716 = sin(_8986);
                    float _8718 = cos(_8986);
                    float3 _9101 = fast::normalize(_3408._m1);
                    float _9122 = 0.5 * _9101.z;
                    float4 _9160 = _1400.sample(_1400Smplr, _3408._m7);
                    float4 _9167 = _1400.sample(_1400Smplr, _3408._m7);
                    float _9132 = fast::max(0.25, _9160.y) * (1.0 - (_9167.x * _324._m16));
                    float3 _15663;
                    _15663 = float3(0.0);
                    for (int _15662 = 0; _15662 < _324._m27; )
                    {
                        float3 _9220 = (_324._m29[_15662]._m1.xyz * _324._m29[_15662]._m1.w) * _324._m13;
                        _15663 += (powr(fast::max(mix(float3(dot(_9220, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _9220, float3(_324._m14)), float3(0.0)), float3(2.2000000476837158203125)) * fast::max(_324._m29[_15662]._m0.z, 0.0));
                        _15662++;
                        continue;
                    }
                    float3 _9155 = (powr(fast::max((powr(float3(2.0) + _886.sample(_886Smplr, _9101, level(6.0)).xyz, float3(2.0)) * float3(_324._m12)) * _9132, float3(0.0)), float3(2.2000000476837158203125)) * mix(0.5, 1.0, 0.5 + _9122)) + (((_15663 * float3(0.1500000059604644775390625, 0.1599999964237213134765625, 0.0900000035762786865234375)) * powr(fast::max(float3(_9132), float3(0.0)), float3(2.2000000476837158203125))) * (0.5 - _9122));
                    float3 _15675;
                    float3 _15678;
                    if (_324._m23 == 0)
                    {
                        int3 _9261 = clamp(int3(floor(((_3408._m0 - _324._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_324._m5._m3.xyz) - int3(1));
                        int _9282 = ((((_9261.z * int(_324._m5._m3.y)) + _9261.y) * int(_324._m5._m3.x)) + _9261.x) * 2;
                        int _9288 = _9282 + 1;
                        float3 _15676;
                        float3 _15679;
                        _15679 = float3(0.0);
                        _15676 = float3(0.0);
                        float3 _16348;
                        float3 _16349;
                        for (int _15664 = 0; _15664 < _1311._m0[_9288]; _15679 = _16349, _15676 = _16348, _15664++)
                        {
                            int _9031 = _1311._m0[_9282] + _15664;
                            do
                            {
                                float3 _9325 = _2930._m1[_1328._m0[_9031]]._m0.xyz - _3408._m0;
                                float _9334 = fast::clamp(1.0 - (length(_9325) / _2930._m1[_1328._m0[_9031]]._m0.w), 0.0, 1.0);
                                if (_9334 <= 0.0)
                                {
                                    _16349 = _15679;
                                    _16348 = _15676;
                                    break;
                                }
                                float3 _9348 = fast::normalize(_324._m2 * float4(_9325, 0.0)).xyz;
                                float _9363 = dot(_9348, _15661);
                                float _16196;
                                if ((((_988._m7 & 112) != int(0u)) || ((_988._m7 & 8) != int(0u))) || (_988._m14 != 0))
                                {
                                    _16196 = abs(_9363);
                                }
                                else
                                {
                                    _16196 = fast::max(0.0, _9363);
                                }
                                if ((_9334 * _16196) <= 0.0)
                                {
                                    _16349 = _15679;
                                    _16348 = _15676;
                                    break;
                                }
                                float3 _9435 = (_2930._m1[_1328._m0[_9031]]._m1.xyz * _2930._m1[_1328._m0[_9031]]._m1.w) * _324._m13;
                                float3 _9448 = powr(fast::max(mix(float3(dot(_9435, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _9435, float3(_324._m14)) * _9334, float3(0.0)), float3(2.2000000476837158203125));
                                float _16254;
                                do
                                {
                                    if (_2930._m1[_1328._m0[_9031]]._m2.x < 0.0)
                                    {
                                        _16254 = 1.0;
                                        break;
                                    }
                                    float2 _9511 = float2(int2(_2280.get_width(), _2280.get_height()));
                                    float2 _9518 = _2930._m1[_1328._m0[_9031]]._m2 / _9511;
                                    float3 _9528 = _3408._m0 - _2930._m1[_1328._m0[_9031]]._m0.xyz;
                                    float _9540 = ((_2930._m1[_1328._m0[_9031]]._m0.w * 3.0) * (length(_9528) / _2930._m1[_1328._m0[_9031]]._m0.w)) * 0.004999999888241291046142578125;
                                    float3 _9562 = (_3408._m0 + ((_3408._m1 * _9540) * (1.0 - fast::max(dot(_3408._m1, fast::normalize(-_9528)), 0.0)))) - _2930._m1[_1328._m0[_9031]]._m0.xyz;
                                    float _9568 = length(_9562) / _2930._m1[_1328._m0[_9031]]._m0.w;
                                    float3 _9699 = abs(_9562);
                                    float _9701 = _9699.x;
                                    float _9703 = _9699.y;
                                    bool _9704 = _9701 >= _9703;
                                    bool _9712;
                                    if (_9704)
                                    {
                                        _9712 = _9701 >= _9699.z;
                                    }
                                    else
                                    {
                                        _9712 = _9704;
                                    }
                                    int _16199;
                                    if (_9712)
                                    {
                                        _16199 = (_9562.x > 0.0) ? 0 : 1;
                                    }
                                    else
                                    {
                                        bool _9738 = _9703 >= _9701;
                                        bool _9746;
                                        if (_9738)
                                        {
                                            _9746 = _9703 >= _9699.z;
                                        }
                                        else
                                        {
                                            _9746 = _9738;
                                        }
                                        int _16201;
                                        if (_9746)
                                        {
                                            _16201 = (_9562.y > 0.0) ? 2 : 3;
                                        }
                                        else
                                        {
                                            _16201 = (_9562.z > 0.0) ? 4 : 5;
                                        }
                                        _16199 = _16201;
                                    }
                                    float3 _16204;
                                    float3 _16209;
                                    if (_16199 == 0)
                                    {
                                        _16209 = float3(0.0, -1.0, 0.0);
                                        _16204 = float3(0.0, 0.0, -1.0);
                                    }
                                    else
                                    {
                                        float3 _16205;
                                        float3 _16210;
                                        if (_16199 == 1)
                                        {
                                            _16210 = float3(0.0, -1.0, 0.0);
                                            _16205 = float3(0.0, 0.0, 1.0);
                                        }
                                        else
                                        {
                                            float3 _16206;
                                            float3 _16211;
                                            if (_16199 == 2)
                                            {
                                                _16211 = float3(0.0, 0.0, 1.0);
                                                _16206 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                bool _9810 = _16199 == 3;
                                                float3 _16207;
                                                if (_9810)
                                                {
                                                    _16207 = float3(1.0, 0.0, 0.0);
                                                }
                                                else
                                                {
                                                    _16207 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_16199 == 4));
                                                }
                                                _16211 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_9810));
                                                _16206 = _16207;
                                            }
                                            _16210 = _16211;
                                            _16205 = _16206;
                                        }
                                        _16209 = _16210;
                                        _16204 = _16205;
                                    }
                                    float2 _9580 = float2(0.5) / _9511;
                                    float2 _9583 = _9518 + _9580;
                                    float2 _9589 = (_9518 + float2(0.03125)) - _9580;
                                    float _9596 = _9334 * fast::clamp(1.0 - (_3418 * 0.00048828125), 0.0, 1.0);
                                    int _16214;
                                    if (_9596 > 0.300000011920928955078125)
                                    {
                                        _16214 = 1;
                                    }
                                    else
                                    {
                                        _16214 = (_9596 > 0.100000001490116119384765625) ? 2 : 4;
                                    }
                                    int _9609 = max(1, (_324._m18 / _16214));
                                    float _16216;
                                    _16216 = 0.0;
                                    float _9683;
                                    for (int _16215 = 0; _16215 < _9609; _16216 = _9683, _16215++)
                                    {
                                        float3 _9655 = _9562 + (((_16204 * ((_8718 * _2547[_16215].x) - (_8716 * _2547[_16215].y))) - (_16209 * ((_8716 * _2547[_16215].x) + (_8718 * _2547[_16215].y)))) * _9540);
                                        float3 _9827 = abs(_9655);
                                        float _9829 = _9827.x;
                                        float _9831 = _9827.y;
                                        bool _9832 = _9829 >= _9831;
                                        bool _9840;
                                        if (_9832)
                                        {
                                            _9840 = _9829 >= _9827.z;
                                        }
                                        else
                                        {
                                            _9840 = _9832;
                                        }
                                        float _16217;
                                        float _16222;
                                        float _16227;
                                        int _16232;
                                        if (_9840)
                                        {
                                            bool _9846 = _9655.x > 0.0;
                                            float _16218;
                                            if (_9846)
                                            {
                                                _16218 = -_9655.z;
                                            }
                                            else
                                            {
                                                _16218 = _9655.z;
                                            }
                                            _16232 = _9846 ? 0 : 1;
                                            _16227 = _9829;
                                            _16222 = -_9655.y;
                                            _16217 = _16218;
                                        }
                                        else
                                        {
                                            bool _9866 = _9831 >= _9829;
                                            bool _9874;
                                            if (_9866)
                                            {
                                                _9874 = _9831 >= _9827.z;
                                            }
                                            else
                                            {
                                                _9874 = _9866;
                                            }
                                            float _16219;
                                            float _16224;
                                            float _16229;
                                            int _16234;
                                            if (_9874)
                                            {
                                                bool _9880 = _9655.y > 0.0;
                                                float _16225;
                                                if (_9880)
                                                {
                                                    _16225 = _9655.z;
                                                }
                                                else
                                                {
                                                    _16225 = -_9655.z;
                                                }
                                                _16234 = _9880 ? 2 : 3;
                                                _16229 = _9831;
                                                _16224 = _16225;
                                                _16219 = _9655.x;
                                            }
                                            else
                                            {
                                                bool _9898 = _9655.z > 0.0;
                                                float _16221;
                                                if (_9898)
                                                {
                                                    _16221 = _9655.x;
                                                }
                                                else
                                                {
                                                    _16221 = -_9655.x;
                                                }
                                                _16234 = _9898 ? 4 : 5;
                                                _16229 = _9827.z;
                                                _16224 = -_9655.y;
                                                _16219 = _16221;
                                            }
                                            _16232 = _16234;
                                            _16227 = _16229;
                                            _16222 = _16224;
                                            _16217 = _16219;
                                        }
                                        float2 _9923 = (float2(_16217, _16222) / float2(2.0 * _16227)) + float2(0.5);
                                        _9923.y = 1.0 - _9923.y;
                                        float3 _9679 = float3(fast::clamp(_9518 + (_9923 * float2(0.03125)), _9583, _9589), _9568);
                                        float _16237;
                                        do
                                        {
                                            if (_16232 == 0)
                                            {
                                                _16237 = _2280.sample_compare(_2280Smplr, _9679.xy, _9568);
                                                break;
                                            }
                                            else
                                            {
                                                if (_16232 == 1)
                                                {
                                                    _16237 = _2291.sample_compare(_2291Smplr, _9679.xy, _9568);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_16232 == 2)
                                                    {
                                                        _16237 = _2302.sample_compare(_2302Smplr, _9679.xy, _9568);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_16232 == 3)
                                                        {
                                                            _16237 = _2313.sample_compare(_2313Smplr, _9679.xy, _9568);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            if (_16232 == 4)
                                                            {
                                                                _16237 = _2324.sample_compare(_2324Smplr, _9679.xy, _9568);
                                                                break;
                                                            }
                                                            else
                                                            {
                                                                _16237 = _2331.sample_compare(_2331Smplr, _9679.xy, _9568);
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
                                        _9683 = _16216 + _16237;
                                    }
                                    _16254 = _16216 / float(_9609);
                                    break;
                                } while(false);
                                if (_16254 <= 0.0)
                                {
                                    _16349 = _15679;
                                    _16348 = _15676;
                                    break;
                                }
                                _16349 = _15679 + ((_9448 * _16196) * _16254);
                                _16348 = _15676 + (((_9448 * _16254) * _15269.xyz) * powr(fast::max(0.0, dot(fast::normalize(_9348 + _3413), _15661)), _15660.w));
                                break;
                            } while(false);
                        }
                        _15678 = _15679;
                        _15675 = _15676;
                    }
                    else
                    {
                        _15678 = float3(0.0);
                        _15675 = float3(0.0);
                    }
                    float3 _15674;
                    float3 _15677;
                    _15677 = _15678;
                    _15674 = _15675;
                    spvUnsafeArray<uint4, 4> _8999;
                    float3 _17128;
                    float3 _17129;
                    for (int _15665 = 0; _15665 < _2960._m0; _15677 = _17129, _15674 = _17128, _15665++)
                    {
                        _8999[0] = _2967._m0[0u];
                        _8999[1] = _2967._m0[1u];
                        _8999[2] = _2967._m0[2u];
                        _8999[3] = _2967._m0[3u];
                        if ((_8999[_15665 >> 7][(_15665 >> 5) & 3] & (1u << uint(_15665 & 31))) != 0u)
                        {
                            float3 _16168;
                            float3 _16169;
                            do
                            {
                                float3 _10049 = _2960._m1[_15665]._m0.xyz - _3408._m0;
                                float _10058 = fast::clamp(1.0 - (length(_10049) / _2960._m1[_15665]._m0.w), 0.0, 1.0);
                                if (_10058 <= 0.0)
                                {
                                    _16169 = _15677;
                                    _16168 = _15674;
                                    break;
                                }
                                float3 _10072 = fast::normalize(_324._m2 * float4(_10049, 0.0)).xyz;
                                float _10087 = dot(_10072, _15661);
                                float _16016;
                                if ((((_988._m7 & 112) != int(0u)) || ((_988._m7 & 8) != int(0u))) || (_988._m14 != 0))
                                {
                                    _16016 = abs(_10087);
                                }
                                else
                                {
                                    _16016 = fast::max(0.0, _10087);
                                }
                                if ((_10058 * _16016) <= 0.0)
                                {
                                    _16169 = _15677;
                                    _16168 = _15674;
                                    break;
                                }
                                float3 _10159 = (_2960._m1[_15665]._m1.xyz * _2960._m1[_15665]._m1.w) * _324._m13;
                                float3 _10172 = powr(fast::max(mix(float3(dot(_10159, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _10159, float3(_324._m14)) * _10058, float3(0.0)), float3(2.2000000476837158203125));
                                float _16074;
                                do
                                {
                                    if (_2960._m1[_15665]._m2.x < 0.0)
                                    {
                                        _16074 = 1.0;
                                        break;
                                    }
                                    float2 _10235 = float2(int2(_2280.get_width(), _2280.get_height()));
                                    float2 _10242 = _2960._m1[_15665]._m2 / _10235;
                                    float3 _10252 = _3408._m0 - _2960._m1[_15665]._m0.xyz;
                                    float _10264 = ((_2960._m1[_15665]._m0.w * 3.0) * (length(_10252) / _2960._m1[_15665]._m0.w)) * 0.004999999888241291046142578125;
                                    float3 _10286 = (_3408._m0 + ((_3408._m1 * _10264) * (1.0 - fast::max(dot(_3408._m1, fast::normalize(-_10252)), 0.0)))) - _2960._m1[_15665]._m0.xyz;
                                    float _10292 = length(_10286) / _2960._m1[_15665]._m0.w;
                                    float3 _10423 = abs(_10286);
                                    float _10425 = _10423.x;
                                    float _10427 = _10423.y;
                                    bool _10428 = _10425 >= _10427;
                                    bool _10436;
                                    if (_10428)
                                    {
                                        _10436 = _10425 >= _10423.z;
                                    }
                                    else
                                    {
                                        _10436 = _10428;
                                    }
                                    int _16019;
                                    if (_10436)
                                    {
                                        _16019 = (_10286.x > 0.0) ? 0 : 1;
                                    }
                                    else
                                    {
                                        bool _10462 = _10427 >= _10425;
                                        bool _10470;
                                        if (_10462)
                                        {
                                            _10470 = _10427 >= _10423.z;
                                        }
                                        else
                                        {
                                            _10470 = _10462;
                                        }
                                        int _16021;
                                        if (_10470)
                                        {
                                            _16021 = (_10286.y > 0.0) ? 2 : 3;
                                        }
                                        else
                                        {
                                            _16021 = (_10286.z > 0.0) ? 4 : 5;
                                        }
                                        _16019 = _16021;
                                    }
                                    float3 _16024;
                                    float3 _16029;
                                    if (_16019 == 0)
                                    {
                                        _16029 = float3(0.0, -1.0, 0.0);
                                        _16024 = float3(0.0, 0.0, -1.0);
                                    }
                                    else
                                    {
                                        float3 _16025;
                                        float3 _16030;
                                        if (_16019 == 1)
                                        {
                                            _16030 = float3(0.0, -1.0, 0.0);
                                            _16025 = float3(0.0, 0.0, 1.0);
                                        }
                                        else
                                        {
                                            float3 _16026;
                                            float3 _16031;
                                            if (_16019 == 2)
                                            {
                                                _16031 = float3(0.0, 0.0, 1.0);
                                                _16026 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                bool _10534 = _16019 == 3;
                                                float3 _16027;
                                                if (_10534)
                                                {
                                                    _16027 = float3(1.0, 0.0, 0.0);
                                                }
                                                else
                                                {
                                                    _16027 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_16019 == 4));
                                                }
                                                _16031 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_10534));
                                                _16026 = _16027;
                                            }
                                            _16030 = _16031;
                                            _16025 = _16026;
                                        }
                                        _16029 = _16030;
                                        _16024 = _16025;
                                    }
                                    float2 _10304 = float2(0.5) / _10235;
                                    float2 _10307 = _10242 + _10304;
                                    float2 _10313 = (_10242 + float2(0.03125)) - _10304;
                                    float _10320 = _10058 * fast::clamp(1.0 - (_3418 * 0.00048828125), 0.0, 1.0);
                                    int _16034;
                                    if (_10320 > 0.300000011920928955078125)
                                    {
                                        _16034 = 1;
                                    }
                                    else
                                    {
                                        _16034 = (_10320 > 0.100000001490116119384765625) ? 2 : 4;
                                    }
                                    int _10333 = max(1, (_324._m18 / _16034));
                                    float _16036;
                                    _16036 = 0.0;
                                    float _10407;
                                    for (int _16035 = 0; _16035 < _10333; _16036 = _10407, _16035++)
                                    {
                                        float3 _10379 = _10286 + (((_16024 * ((_8718 * _2547[_16035].x) - (_8716 * _2547[_16035].y))) - (_16029 * ((_8716 * _2547[_16035].x) + (_8718 * _2547[_16035].y)))) * _10264);
                                        float3 _10551 = abs(_10379);
                                        float _10553 = _10551.x;
                                        float _10555 = _10551.y;
                                        bool _10556 = _10553 >= _10555;
                                        bool _10564;
                                        if (_10556)
                                        {
                                            _10564 = _10553 >= _10551.z;
                                        }
                                        else
                                        {
                                            _10564 = _10556;
                                        }
                                        float _16037;
                                        float _16042;
                                        float _16047;
                                        int _16052;
                                        if (_10564)
                                        {
                                            bool _10570 = _10379.x > 0.0;
                                            float _16038;
                                            if (_10570)
                                            {
                                                _16038 = -_10379.z;
                                            }
                                            else
                                            {
                                                _16038 = _10379.z;
                                            }
                                            _16052 = _10570 ? 0 : 1;
                                            _16047 = _10553;
                                            _16042 = -_10379.y;
                                            _16037 = _16038;
                                        }
                                        else
                                        {
                                            bool _10590 = _10555 >= _10553;
                                            bool _10598;
                                            if (_10590)
                                            {
                                                _10598 = _10555 >= _10551.z;
                                            }
                                            else
                                            {
                                                _10598 = _10590;
                                            }
                                            float _16039;
                                            float _16044;
                                            float _16049;
                                            int _16054;
                                            if (_10598)
                                            {
                                                bool _10604 = _10379.y > 0.0;
                                                float _16045;
                                                if (_10604)
                                                {
                                                    _16045 = _10379.z;
                                                }
                                                else
                                                {
                                                    _16045 = -_10379.z;
                                                }
                                                _16054 = _10604 ? 2 : 3;
                                                _16049 = _10555;
                                                _16044 = _16045;
                                                _16039 = _10379.x;
                                            }
                                            else
                                            {
                                                bool _10622 = _10379.z > 0.0;
                                                float _16041;
                                                if (_10622)
                                                {
                                                    _16041 = _10379.x;
                                                }
                                                else
                                                {
                                                    _16041 = -_10379.x;
                                                }
                                                _16054 = _10622 ? 4 : 5;
                                                _16049 = _10551.z;
                                                _16044 = -_10379.y;
                                                _16039 = _16041;
                                            }
                                            _16052 = _16054;
                                            _16047 = _16049;
                                            _16042 = _16044;
                                            _16037 = _16039;
                                        }
                                        float2 _10647 = (float2(_16037, _16042) / float2(2.0 * _16047)) + float2(0.5);
                                        _10647.y = 1.0 - _10647.y;
                                        float3 _10403 = float3(fast::clamp(_10242 + (_10647 * float2(0.03125)), _10307, _10313), _10292);
                                        float _16057;
                                        do
                                        {
                                            if (_16052 == 0)
                                            {
                                                _16057 = _2280.sample_compare(_2280Smplr, _10403.xy, _10292);
                                                break;
                                            }
                                            else
                                            {
                                                if (_16052 == 1)
                                                {
                                                    _16057 = _2291.sample_compare(_2291Smplr, _10403.xy, _10292);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_16052 == 2)
                                                    {
                                                        _16057 = _2302.sample_compare(_2302Smplr, _10403.xy, _10292);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_16052 == 3)
                                                        {
                                                            _16057 = _2313.sample_compare(_2313Smplr, _10403.xy, _10292);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            if (_16052 == 4)
                                                            {
                                                                _16057 = _2324.sample_compare(_2324Smplr, _10403.xy, _10292);
                                                                break;
                                                            }
                                                            else
                                                            {
                                                                _16057 = _2331.sample_compare(_2331Smplr, _10403.xy, _10292);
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
                                        _10407 = _16036 + _16057;
                                    }
                                    _16074 = _16036 / float(_10333);
                                    break;
                                } while(false);
                                if (_16074 <= 0.0)
                                {
                                    _16169 = _15677;
                                    _16168 = _15674;
                                    break;
                                }
                                _16169 = _15677 + ((_10172 * _16016) * _16074);
                                _16168 = _15674 + (((_10172 * _16074) * _15269.xyz) * powr(fast::max(0.0, dot(fast::normalize(_10072 + _3413), _15661)), _15660.w));
                                break;
                            } while(false);
                            _17129 = _16169;
                            _17128 = _16168;
                        }
                        else
                        {
                            _17129 = _15677;
                            _17128 = _15674;
                        }
                    }
                    float3 _15728;
                    do
                    {
                        float4 _10823 = _1385.sample(_1385Smplr, _3408._m7);
                        float3 _10831 = ((_10823.xyz * 2.0) - float3(1.0)) * _324._m15;
                        float _10749 = length(_10831);
                        if (_10749 == 0.0)
                        {
                            _15728 = _15677;
                            break;
                        }
                        float _10775 = _10749 * ((dot(_3408._m3, fast::normalize(float3x3(_324._m2[0].xyz, _324._m2[1].xyz, _324._m2[2].xyz) * _10831)) < (-0.25)) ? 0.25 : 1.0);
                        if (_10775 == 0.0)
                        {
                            _15728 = _15677;
                            break;
                        }
                        float3 _10791 = (_3408._m0 * 0.0500000007450580596923828125) + float3(float(_324._m11) * 0.0005000000237487256526947021484375);
                        float3 _10846 = floor(_10791);
                        float3 _10849 = _10791 - _10846;
                        float3 _10857 = (_10849 * _10849) * (float3(3.0) - (_10849 * 2.0));
                        float3 _10931 = fract(_10846 * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _10940 = _10931 + float3(dot(_10931, _10931.yxz + float3(19.1900005340576171875)));
                        float _10942 = _10940.x;
                        float _10944 = _10940.y;
                        float _10947 = _10940.z;
                        float3 _10974 = fract((_10846 + float3(1.0, 0.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _10983 = _10974 + float3(dot(_10974, _10974.yxz + float3(19.1900005340576171875)));
                        float _10985 = _10983.x;
                        float _10987 = _10983.y;
                        float _10990 = _10983.z;
                        float _10871 = _10857.x;
                        float3 _11017 = fract((_10846 + float3(0.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11026 = _11017 + float3(dot(_11017, _11017.yxz + float3(19.1900005340576171875)));
                        float _11028 = _11026.x;
                        float _11030 = _11026.y;
                        float _11033 = _11026.z;
                        float3 _11060 = fract((_10846 + float3(1.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11069 = _11060 + float3(dot(_11060, _11060.yxz + float3(19.1900005340576171875)));
                        float _11071 = _11069.x;
                        float _11073 = _11069.y;
                        float _11076 = _11069.z;
                        float _10889 = _10857.z;
                        float3 _11103 = fract((_10846 + float3(0.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11112 = _11103 + float3(dot(_11103, _11103.yxz + float3(19.1900005340576171875)));
                        float _11114 = _11112.x;
                        float _11116 = _11112.y;
                        float _11119 = _11112.z;
                        float3 _11146 = fract((_10846 + float3(1.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11155 = _11146 + float3(dot(_11146, _11146.yxz + float3(19.1900005340576171875)));
                        float _11157 = _11155.x;
                        float _11159 = _11155.y;
                        float _11162 = _11155.z;
                        float3 _11189 = fract((_10846 + float3(0.0, 1.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11198 = _11189 + float3(dot(_11189, _11189.yxz + float3(19.1900005340576171875)));
                        float _11200 = _11198.x;
                        float _11202 = _11198.y;
                        float _11205 = _11198.z;
                        float3 _11232 = fract((_10846 + float3(1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11241 = _11232 + float3(dot(_11232, _11232.yxz + float3(19.1900005340576171875)));
                        float _11243 = _11241.x;
                        float _11245 = _11241.y;
                        float _11248 = _11241.z;
                        float _10926 = mix(mix(mix(dot(_10849, float3(-1.0) + (fract(float3((_10942 + _10944) * _10947, (_10942 + _10947) * _10944, (_10944 + _10947) * _10942)) * 2.0)), dot(_10849 - float3(1.0, 0.0, 0.0), float3(-1.0) + (fract(float3((_10985 + _10987) * _10990, (_10985 + _10990) * _10987, (_10987 + _10990) * _10985)) * 2.0)), _10871), mix(dot(_10849 - float3(0.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_11028 + _11030) * _11033, (_11028 + _11033) * _11030, (_11030 + _11033) * _11028)) * 2.0)), dot(_10849 - float3(1.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_11071 + _11073) * _11076, (_11071 + _11076) * _11073, (_11073 + _11076) * _11071)) * 2.0)), _10871), _10889), mix(mix(dot(_10849 - float3(0.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_11114 + _11116) * _11119, (_11114 + _11119) * _11116, (_11116 + _11119) * _11114)) * 2.0)), dot(_10849 - float3(1.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_11157 + _11159) * _11162, (_11157 + _11162) * _11159, (_11159 + _11162) * _11157)) * 2.0)), _10871), mix(dot(_10849 - float3(0.0, 1.0, 1.0), float3(-1.0) + (fract(float3((_11200 + _11202) * _11205, (_11200 + _11205) * _11202, (_11202 + _11205) * _11200)) * 2.0)), dot(_10849 - float3(1.0), float3(-1.0) + (fract(float3((_11243 + _11245) * _11248, (_11243 + _11248) * _11245, (_11245 + _11248) * _11243)) * 2.0)), _10871), _10889), _10857.y);
                        _15728 = _15677 + fast::max(float3(0.0), ((_9155 + _15677) * _10775) * fast::clamp(powr(1.019999980926513671875 - abs(_10926), 5.0), 0.0, 1.0));
                        break;
                    } while(false);
                    bool _11293 = (_988._m7 & 112) != int(0u);
                    bool _11297 = (_988._m7 & 8) != int(0u);
                    bool _11300 = _988._m14 != 0;
                    float3 _15730;
                    float3 _15731;
                    _15731 = _15728;
                    _15730 = _15674;
                    float3 _17142;
                    float3 _17143;
                    float _17288;
                    float _15931;
                    for (int _15729 = 0; _15729 < _324._m27; _15931 = _17288, _15731 = _17143, _15730 = _17142, _15729++)
                    {
                        float3 _11320 = fast::normalize(_324._m2 * float4(_324._m29[_15729]._m0.xyz, 0.0)).xyz;
                        float _11324 = dot(_11320, _15661);
                        float _15899;
                        if ((_11293 || _11297) || _11300)
                        {
                            _15899 = abs(_11324);
                        }
                        else
                        {
                            _15899 = fast::max(0.0, _11324);
                        }
                        if (_15899 <= 0.0)
                        {
                            _17288 = _15931;
                            _17143 = _15731;
                            _17142 = _15730;
                            continue;
                        }
                        float _15945;
                        if (_324._m29[_15729]._m5 > 0.0)
                        {
                            float _11439 = mix(1.0, _1735.sample(_1735Smplr, (((_3408._m0.xy + (_324._m41.xy * (_324._m41.z - _3408._m0.z))) - _324._m40.xy) * _324._m40.zw), level(0.0)).x, _324._m29[_15729]._m5 * fast::clamp(1.0 - ((_3408._m0.z - _324._m41.z) * _324._m41.w), 0.0, 1.0));
                            if (_11439 <= 0.0)
                            {
                                _17288 = _15931;
                                _17143 = _15731;
                                _17142 = _15730;
                                continue;
                            }
                            _15945 = _11439;
                        }
                        else
                        {
                            _15945 = 1.0;
                        }
                        float _15926;
                        do
                        {
                            if (_324._m29[_15729]._m3 == 0)
                            {
                                _15926 = 1.0;
                                break;
                            }
                            float2 _11491 = float2(1.0) / float2(int3(_1850.get_width(), _1850.get_height(), _1850.get_array_size()).xy);
                            bool _15918;
                            float _15927;
                            int _15902 = 0;
                            for (;;)
                            {
                                if (_15902 < _324._m29[_15729]._m3)
                                {
                                    int _11574 = _15902 / 4;
                                    int _11576 = spvSMod(_15902, 4);
                                    float4 _11592 = _324._m29[_15729]._m7[_15902] * float4(_3408._m0 + (_9101 * _324._m29[_15729]._m2[_11574][_11576]), 1.0);
                                    float _11595 = _11592.x * 0.5;
                                    float _11596 = _11595 + 0.5;
                                    float _11599 = _11592.y * 0.5;
                                    float _11600 = 0.5 - _11599;
                                    float _11602 = _11592.z;
                                    float3 _11603 = float3(_11596, _11600, _11602);
                                    float _11619 = _11491.x * 2.0;
                                    float _11620 = fast::min(fast::min(_11596, _11600), fast::min(0.5 - _11595, _11599 + 0.5)) - _11619;
                                    if ((isunordered(_11620, 0.0) || _11620 < 0.0))
                                    {
                                        _15902++;
                                        continue;
                                    }
                                    float _11668 = float(_324._m29[_15729]._m4 + _15902);
                                    int _15903;
                                    float _15904;
                                    _15904 = 0.0;
                                    _15903 = -1;
                                    float _15925;
                                    for (; _15903 <= 1; _15904 = _15925, _15903++)
                                    {
                                        _15925 = _15904;
                                        for (int _15923 = -1; _15923 <= 1; )
                                        {
                                            float4 _11695 = float4(_11603.xy + (float2(float(_15903), float(_15923)) * _11491), _11668, _11602);
                                            _15925 += _1850.sample_compare(_1850Smplr, _11695.xy, uint(rint(_11695.z)), _11602);
                                            _15923++;
                                            continue;
                                        }
                                    }
                                    float _11709 = _15904 * 0.111111111938953399658203125;
                                    int _11640 = _15902 + 1;
                                    bool _11646 = _324._m29[_15729]._m6 > 0.0;
                                    float _15905;
                                    if ((_11640 == _324._m29[_15729]._m3) && _11646)
                                    {
                                        _15905 = mix(1.0, _11709, fast::clamp(_11620 / _324._m29[_15729]._m6, 0.0, 1.0));
                                    }
                                    else
                                    {
                                        _15905 = _11709;
                                    }
                                    float _11516 = _11620 * 10.0;
                                    bool _11518 = _11516 < 1.0;
                                    bool _11525;
                                    if (_11518)
                                    {
                                        _11525 = _11640 < _324._m29[_15729]._m3;
                                    }
                                    else
                                    {
                                        _11525 = _11518;
                                    }
                                    float _15915;
                                    if (_11525)
                                    {
                                        float4 _11734 = _324._m29[_15729]._m7[_11640] * float4(_3408._m0 + (_9101 * _324._m29[_15729]._m2[_11640 / 4][spvSMod(_11640, 4)]), 1.0);
                                        float _11737 = _11734.x * 0.5;
                                        float _11738 = _11737 + 0.5;
                                        float _11741 = _11734.y * 0.5;
                                        float _11742 = 0.5 - _11741;
                                        float _11744 = _11734.z;
                                        float3 _11745 = float3(_11738, _11742, _11744);
                                        float _11762 = fast::min(fast::min(_11738, _11742), fast::min(0.5 - _11737, _11741 + 0.5)) - _11619;
                                        float _15916;
                                        if (_11762 >= 0.0)
                                        {
                                            float _11810 = float(_324._m29[_15729]._m4 + _11640);
                                            int _15910;
                                            float _15911;
                                            _15911 = 0.0;
                                            _15910 = -1;
                                            float _15922;
                                            for (; _15910 <= 1; _15911 = _15922, _15910++)
                                            {
                                                _15922 = _15911;
                                                for (int _15920 = -1; _15920 <= 1; )
                                                {
                                                    float4 _11837 = float4(_11745.xy + (float2(float(_15910), float(_15920)) * _11491), _11810, _11744);
                                                    _15922 += _1850.sample_compare(_1850Smplr, _11837.xy, uint(rint(_11837.z)), _11744);
                                                    _15920++;
                                                    continue;
                                                }
                                            }
                                            float _11851 = _15911 * 0.111111111938953399658203125;
                                            float _15912;
                                            if (((_15902 + 2) == _324._m29[_15729]._m3) && _11646)
                                            {
                                                _15912 = mix(1.0, _11851, fast::clamp(_11762 / _324._m29[_15729]._m6, 0.0, 1.0));
                                            }
                                            else
                                            {
                                                _15912 = _11851;
                                            }
                                            _15916 = mix(_15912, _15905, _11516);
                                        }
                                        else
                                        {
                                            float _15917;
                                            if (_11646)
                                            {
                                                _15917 = mix(1.0, _15905, _11516);
                                            }
                                            else
                                            {
                                                _15917 = _15905;
                                            }
                                            _15916 = _15917;
                                        }
                                        _15915 = _15916;
                                    }
                                    else
                                    {
                                        _15915 = _15905;
                                    }
                                    _15927 = _15915;
                                    _15918 = true;
                                    break;
                                }
                                else
                                {
                                    _15927 = _15931;
                                    _15918 = false;
                                    break;
                                }
                            }
                            if (_15918)
                            {
                                _15926 = _15927;
                                break;
                            }
                            _15926 = 1.0;
                            break;
                        } while(false);
                        float _11366 = _15945 * _15926;
                        if (_11366 <= 0.0)
                        {
                            _17288 = _15926;
                            _17143 = _15731;
                            _17142 = _15730;
                            continue;
                        }
                        float3 _11871 = (_324._m29[_15729]._m1.xyz * _324._m29[_15729]._m1.w) * _324._m13;
                        float3 _11884 = powr(fast::max(mix(float3(dot(_11871, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _11871, float3(_324._m14)), float3(0.0)), float3(2.2000000476837158203125));
                        _17288 = _15926;
                        _17143 = _15731 + ((_11884 * _15899) * _11366);
                        _17142 = _15730 + (((_11884 * _11366) * _15269.xyz) * powr(fast::max(0.0, dot(fast::normalize(_11320 + _3413), _15661)), _15660.w));
                    }
                    _15738 = _15730;
                    _15733 = _15731;
                    _15732 = _9155;
                }
                else
                {
                    _15738 = float3(0.0);
                    _15733 = float3(0.0);
                    _15732 = float3(0.0);
                }
                float3 _15747;
                float3 _15748;
                float3 _15749;
                if (_8704 > 0.0)
                {
                    float3 _8742 = float3(_8704);
                    bool _11936;
                    if (_3428)
                    {
                        _11936 = (_988._m7 & 120) == 0;
                    }
                    else
                    {
                        _11936 = _3428;
                    }
                    float3 _11939 = fast::normalize(_3408._m1);
                    float3 _15735;
                    _15735 = float3(0.0);
                    float3 _17144;
                    for (int _15734 = 0; _15734 < _324._m27; _15735 = _17144, _15734++)
                    {
                        float _11952 = dot(_324._m29[_15734]._m0.xyz, _11939);
                        float _15877;
                        if (_11936)
                        {
                            _15877 = fast::max(0.0, _11952);
                        }
                        else
                        {
                            _15877 = abs(_11952);
                        }
                        if (_15877 <= 0.0)
                        {
                            _17144 = _15735;
                            continue;
                        }
                        float _15879;
                        if (_324._m29[_15734]._m5 > 0.0)
                        {
                            _15879 = mix(1.0, _1735.sample(_1735Smplr, (((_3408._m0.xy + (_324._m41.xy * (_324._m41.z - _3408._m0.z))) - _324._m40.xy) * _324._m40.zw), level(0.0)).x, _324._m29[_15734]._m5 * fast::clamp(1.0 - ((_3408._m0.z - _324._m41.z) * _324._m41.w), 0.0, 1.0));
                        }
                        else
                        {
                            _15879 = 1.0;
                        }
                        float _15892;
                        if (_15879 > 0.0)
                        {
                            float _15882;
                            do
                            {
                                int _12068 = _324._m29[_15734]._m3 - 1;
                                if (_12068 < 0)
                                {
                                    _15882 = 1.0;
                                    break;
                                }
                                float4 _12149 = _324._m29[_15734]._m7[_12068] * float4(_3408._m0 + (_11939 * _324._m29[_15734]._m2[_12068 / 4][spvSMod(_12068, 4)]), 1.0);
                                float _12152 = _12149.x * 0.5;
                                float _12153 = _12152 + 0.5;
                                float _12156 = _12149.y * 0.5;
                                float _12157 = 0.5 - _12156;
                                float _12159 = _12149.z;
                                float _12177 = fast::min(fast::min(_12153, _12157), fast::min(0.5 - _12152, _12156 + 0.5)) - ((float2(1.0) / float2(int3(_1850.get_width(), _1850.get_height(), _1850.get_array_size()).xy)).x * 2.0);
                                if ((isunordered(_12177, 0.0) || _12177 < 0.0))
                                {
                                    _15882 = 1.0;
                                    break;
                                }
                                float4 _12104 = float4(_12153, _12157, float(_324._m29[_15734]._m4 + _12068), _12159);
                                float _12106 = _1850.sample_compare(_1850Smplr, _12104.xy, uint(rint(_12104.z)), _12159);
                                float _15881;
                                if (_324._m29[_15734]._m6 > 0.0)
                                {
                                    _15881 = mix(1.0, _12106, fast::clamp(_12177 / _324._m29[_15734]._m6, 0.0, 1.0));
                                }
                                else
                                {
                                    _15881 = _12106;
                                }
                                _15882 = _15881;
                                break;
                            } while(false);
                            _15892 = _15879 * _15882;
                        }
                        else
                        {
                            _15892 = _15879;
                        }
                        float3 _12199 = (_324._m29[_15734]._m1.xyz * _324._m29[_15734]._m1.w) * _324._m13;
                        _17144 = _15735 + ((powr(fast::max(mix(float3(dot(_12199, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _12199, float3(_324._m14)), float3(0.0)), float3(2.2000000476837158203125)) * _15877) * _15892);
                    }
                    _15749 = mix(_15732, _3408._m9, _8742);
                    _15748 = mix(_15733, _3408._m10 + _15735, _8742);
                    _15747 = _15738 * (1.0 - _8704);
                }
                else
                {
                    _15749 = _15732;
                    _15748 = _15733;
                    _15747 = _15738;
                }
                float _15800;
                do
                {
                    if (_324._m42.x <= 0.0)
                    {
                        _15800 = 1.0;
                        break;
                    }
                    float _15796;
                    if (gl_FragCoord.z >= 0.89999997615814208984375)
                    {
                        _15796 = (gl_FragCoord.z - 0.89999997615814208984375) * 10.0;
                    }
                    else
                    {
                        _15796 = gl_FragCoord.z;
                    }
                    float _12268 = (_324._m9.x * _324._m9.y) / ((_15796 * (_324._m9.y - _324._m9.x)) + _324._m9.x);
                    int2 _12271 = int2(_1462.get_width(), _1462.get_height());
                    float2 _12283 = ((gl_FragCoord.xy / float2(_324._m0.zw)) * float2(_12271)) - float2(0.5);
                    int2 _12286 = int2(floor(_12283));
                    float2 _12290 = _12283 - float2(_12286);
                    float _12293 = (0.02999999932944774627685546875 * _12268) + 0.0500000007450580596923828125;
                    float _15798;
                    float _15799;
                    _15799 = 0.0;
                    _15798 = 0.0;
                    for (int _15797 = 0; _15797 < 4; )
                    {
                        int2 _12303 = int2(_15797 & 1, _15797 >> 1);
                        float4 _12313 = _1462.read(uint2(clamp(_12286 + _12303, int2(0), _12271 - int2(1))), 0);
                        float2 _12320 = mix(float2(1.0) - _12290, _12290, float2(_12303));
                        float _12326 = (_12313.y - _12268) / _12293;
                        float _12336 = 1.0 + (_12326 * _12326);
                        float _12342 = ((_12320.x * _12320.y) + 0.001000000047497451305389404296875) / (_12336 * _12336);
                        _15799 += _12342;
                        _15798 += (_12313.x * _12342);
                        _15797++;
                        continue;
                    }
                    _15800 = _15798 / _15799;
                    break;
                } while(false);
                float4 _3697 = out.m_3402;
                float3 _12381 = powr(fast::max((powr(fast::max(_3697.xyz, float3(0.0)), float3(2.2000000476837158203125)) * mix(float3(1.0), ((_15749 * (1.0 - (in.m_3377 * _324._m16))) * _15800) + _15748, float3(_988._m19))) + (_15747 * _988._m19), float3(0.0)), float3(0.4545454680919647216796875));
                out.m_3402.x = _12381.x;
                out.m_3402.y = _12381.y;
                out.m_3402.z = _12381.z;
            }
            if ((_988._m14 & 262144) == 262144)
            {
                float4 _3723 = out.m_3402;
                float3 _3725 = _3723.xyz + (_15558.xyz * _988._m20);
                out.m_3402.x = _3725.x;
                out.m_3402.y = _3725.y;
                out.m_3402.z = _3725.z;
            }
            float4 _3733 = out.m_3402;
            float4 _15875;
            do
            {
                float _12509 = _324._m6.w * _324._m34;
                float3 _12583 = transpose(float3x3(_324._m2[0].xyz, _324._m2[1].xyz, _324._m2[2].xyz)) * _324._m2[3].xyz;
                float3 _12584 = -_12583;
                float _12536 = _12584.z;
                float _12540 = fast::min(_12536, _3408._m0.z);
                float _12544 = fast::max(_12536, _3408._m0.z);
                float _12547 = _12544 - _12540;
                float _15852;
                if (_12547 > 1.0)
                {
                    _15852 = ((fast::min(_12544, _324._m35) - fast::min(_12540, _324._m35)) + (_324._m37 * (exp((-fast::max(fast::max(_12540, _324._m35) - _324._m35, 0.0)) / _324._m37) - exp((-fast::max(fast::max(_12544, _324._m35) - _324._m35, 0.0)) / _324._m37)))) / _12547;
                }
                else
                {
                    _15852 = exp((-fast::max((0.5 * (_12540 + _12544)) - _324._m35, 0.0)) / _324._m37);
                }
                float _12523 = _12509 * smoothstep(_324._m7.x, fast::max(_324._m7.y, _324._m7.x + 1.0), _3418 * mix(_15852, 1.0, _324._m36));
                float _15857;
                do
                {
                    if (_324._m6.w <= 0.0)
                    {
                        _15857 = 0.0;
                        break;
                    }
                    float _15853;
                    do
                    {
                        if (_324._m28.y <= 0.0)
                        {
                            _15853 = 0.0;
                            break;
                        }
                        _15853 = smoothstep(_324._m28.x, fast::max(_324._m28.y, _324._m28.x + 1.0), distance(_12584, _3408._m0));
                        break;
                    } while(false);
                    float _15856;
                    do
                    {
                        if (_324._m7.w <= 0.0)
                        {
                            _15856 = 0.0;
                            break;
                        }
                        float _15855;
                        _15855 = 0.0;
                        for (int _15854 = 0; _15854 < 16; )
                        {
                            float2 _12751 = mix(_12584.xy, _3408._m0.xy, float2((float(_15854) + 0.5) * 0.0625));
                            float2 _12762 = fast::min(_12751 - _324._m8.xy, _324._m8.zw - _12751);
                            _15855 += (1.0 - smoothstep(0.0, _324._m7.w, fast::min(_12762.x, _12762.y)));
                            _15854++;
                            continue;
                        }
                        _15856 = 1.0 - exp(-(((_15855 * 0.375) * distance(_12584.xy, _3408._m0.xy)) / _324._m7.w));
                        break;
                    } while(false);
                    _15857 = _324._m6.w * fast::max(_15853, _15856);
                    break;
                } while(false);
                float _15864;
                if ((_988._m14 & 16777216) == 16777216)
                {
                    _15864 = 1.0 - smoothstep(_988._m24, _988._m25, _3418);
                }
                else
                {
                    _15864 = 1.0;
                }
                if ((_988._m14 & 67108864) == 67108864)
                {
                    float3 _12423 = mix(_3733.xyz, _324._m6.xyz, float3(_12523));
                    float4 _15509;
                    _15509.x = _12423.x;
                    _15509.y = _12423.y;
                    _15509.z = _12423.z;
                    float3 _12802 = fast::normalize(_3408._m0 + _12583);
                    float4 _12836 = _886.sample(_886Smplr, float3(-_12802.x, _12802.yz));
                    float _12859 = fast::max(dot(_12802, _324._m31.xyz), 0.0);
                    float _12863 = 1.0 - abs(_12802.z);
                    float _15870;
                    do
                    {
                        if (_324._m7.z <= 0.0)
                        {
                            _15870 = 0.0;
                            break;
                        }
                        float3 _12918 = fast::normalize(_12802);
                        float _12920 = _12918.z;
                        float _15869;
                        if (_12920 > 0.0)
                        {
                            _15869 = fast::clamp((fast::max(_324._m35 - _12536, 0.0) + (_324._m37 * exp((-fast::max(fast::max(_12536, _324._m35) - _324._m35, 0.0)) / _324._m37))) / (_12920 * _324._m7.y), 0.0, 1.0);
                        }
                        else
                        {
                            _15869 = 1.0;
                        }
                        _15870 = (_12509 * (1.0 - smoothstep(0.0, _324._m7.z, _12920))) * mix(_15869, 1.0, _324._m36);
                        break;
                    } while(false);
                    _15875 = float4(mix(_15509.xyz, mix((_12836.xyz * _324._m30.xyz) + (_324._m33.xyz * ((((((_12859 * _12859) * _12859) * _12859) * _12863) * _12863) + (0.5 * powr(_12859, 64.0)))), _324._m6.xyz, float3(fast::max(_15870, _324._m6.w * _324._m30.w))), float3(_15857)), _3733.w * _15864);
                    break;
                }
                float4 _15876;
                if (_988._m26 < 0.0)
                {
                    float3 _12460 = mix(_3733.xyz, _324._m6.xyz, float3(_12523));
                    float4 _15531 = _3733;
                    _15531.x = _12460.x;
                    _15531.y = _12460.y;
                    _15531.z = _12460.z;
                    float3 _13003 = fast::normalize(_3408._m0 + _12583);
                    float4 _13037 = _886.sample(_886Smplr, float3(-_13003.x, _13003.yz));
                    float _13060 = fast::max(dot(_13003, _324._m31.xyz), 0.0);
                    float _13064 = 1.0 - abs(_13003.z);
                    float _15866;
                    do
                    {
                        if (_324._m7.z <= 0.0)
                        {
                            _15866 = 0.0;
                            break;
                        }
                        float3 _13119 = fast::normalize(_13003);
                        float _13121 = _13119.z;
                        float _15865;
                        if (_13121 > 0.0)
                        {
                            _15865 = fast::clamp((fast::max(_324._m35 - _12536, 0.0) + (_324._m37 * exp((-fast::max(fast::max(_12536, _324._m35) - _324._m35, 0.0)) / _324._m37))) / (_13121 * _324._m7.y), 0.0, 1.0);
                        }
                        else
                        {
                            _15865 = 1.0;
                        }
                        _15866 = (_12509 * (1.0 - smoothstep(0.0, _324._m7.z, _13121))) * mix(_15865, 1.0, _324._m36);
                        break;
                    } while(false);
                    float3 _12473 = mix(_15531.xyz, mix((_13037.xyz * _324._m30.xyz) + (_324._m33.xyz * ((((((_13060 * _13060) * _13060) * _13060) * _13064) * _13064) + (0.5 * powr(_13060, 64.0)))), _324._m6.xyz, float3(fast::max(_15866, _324._m6.w * _324._m30.w))), float3(_15857));
                    float4 _15544 = _15531;
                    _15544.x = _12473.x;
                    _15544.y = _12473.y;
                    _15544.z = _12473.z;
                    _15876 = _15544;
                }
                else
                {
                    _15876 = mix(float4(_988._m26, _988._m26, _988._m26, _988._m27), _3733, float4(((1.0 - _12523) * (1.0 - _15857)) * _15864));
                }
                _15875 = _15876;
                break;
            } while(false);
            out.m_3402 = _15875;
        }
        if (_324._m26 == 1)
        {
            float3 _16630;
            do
            {
                int3 _13248 = clamp(int3(floor(((_3408._m0 - _324._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_324._m5._m3.xyz) - int3(1));
                int _13275 = (((((_13248.z * int(_324._m5._m3.y)) + _13248.y) * int(_324._m5._m3.x)) + _13248.x) * 2) + 1;
                if (_1311._m0[_13275] < 3)
                {
                    _16630 = float3(0.0, 0.20000000298023223876953125, 1.0);
                    break;
                }
                else
                {
                    if (_1311._m0[_13275] < 6)
                    {
                        _16630 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                        break;
                    }
                    else
                    {
                        if (_1311._m0[_13275] < 9)
                        {
                            _16630 = float3(1.0, 0.60000002384185791015625, 0.0);
                            break;
                        }
                    }
                }
                _16630 = float3(1.0, 0.100000001490116119384765625, 0.0);
                break;
            } while(false);
            out.m_3402.x = _16630.x;
            out.m_3402.y = _16630.y;
            out.m_3402.z = _16630.z;
        }
        break;
    } while(false);
    return out;
}


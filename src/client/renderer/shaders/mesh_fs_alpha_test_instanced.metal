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

struct _1355
{
    int _m0[1];
};

struct _1372
{
    int _m0[1];
};

struct _2918
{
    float4 _m0;
    float4 _m1;
    float2 _m2;
};

struct _2920
{
    int _m0;
    _2918 _m1[1];
};

struct _2950
{
    int _m0;
    _2918 _m1[1];
};

struct _2957
{
    uint4 _m0[4];
    float _m1;
};

constant float _16301 = {};
constant float3 _16310 = {};
constant float4 _16335 = {};
constant float4 _18221 = {};

constant spvUnsafeArray<float2, 16> _2437 = spvUnsafeArray<float2, 16>({ float2(0.2770744860172271728515625, 0.69514548778533935546875), float2(-0.59327852725982666015625, -0.1203283965587615966796875), float2(0.449474990367889404296875, 0.246909797191619873046875), float2(-0.1460638940334320068359375, -0.5679666996002197265625), float2(0.64004981517791748046875, -0.407194793224334716796875), float2(-0.3631913959980010986328125, 0.79357779026031494140625), float2(0.124885700643062591552734375, -0.897523820400238037109375), float2(-0.7720317840576171875, 0.443845808506011962890625), float2(0.88518059253692626953125, 0.1653372943401336669921875), float2(-0.52380120754241943359375, -0.726029574871063232421875), float2(0.3642682135105133056640625, 0.596805393695831298828125), float2(-0.833170115947723388671875, -0.33283460140228271484375), float2(0.552725970745086669921875, -0.698580920696258544921875), float2(-0.24071229994297027587890625, 0.3153156936168670654296875), float2(0.72694051265716552734375, -0.14306400716304779052734375), float2(-0.64446747303009033203125, 0.64446747303009033203125) });

struct main0_out
{
    float4 m_3539 [[color(0)]];
    float m_3498 [[color(1)]];
};

struct main0_in
{
    float3 m_3545_m0 [[user(locn0)]];
    float3 m_3545_m1 [[user(locn1)]];
    float3 m_3545_m2 [[user(locn2)]];
    float3 m_3545_m3 [[user(locn3)]];
    float3 m_3545_m4 [[user(locn4)]];
    float3 m_3545_m5 [[user(locn5)]];
    float2 m_3545_m6 [[user(locn6)]];
    float3 m_3545_m7 [[user(locn7)]];
    float4 m_3545_m8 [[user(locn8)]];
    float3 m_3545_m9 [[user(locn9)]];
    float3 m_3545_m10 [[user(locn10)]];
    float m_3545_m11 [[user(locn11)]];
    float m_3503 [[user(locn12), flat]];
    float m_3487 [[user(locn13)]];
};

fragment main0_out main0(main0_in in [[stage_in]], constant _333& _335 [[buffer(0)]], constant _2957& _2959 [[buffer(1)]], constant _1036& _1038 [[buffer(2)]], const device _2920& _2922 [[buffer(3)]], const device _2950& _2952 [[buffer(4)]], const device _1355& _1357 [[buffer(5)]], const device _1372& _1374 [[buffer(6)]], texture2d_array<float> _1013 [[texture(0)]], depth2d<float> _2170 [[texture(1)]], depth2d<float> _2181 [[texture(2)]], depth2d<float> _2192 [[texture(3)]], depth2d<float> _2203 [[texture(4)]], depth2d<float> _2214 [[texture(5)]], depth2d<float> _2221 [[texture(6)]], texture3d<float> _1431 [[texture(7)]], texture3d<float> _1446 [[texture(8)]], texturecube<float> _908 [[texture(9)]], texture2d<float> _1144 [[texture(10)]], texture2d<float> _1148 [[texture(11)]], depth2d_array<float> _1740 [[texture(12)]], texture2d<float> _1625 [[texture(13)]], sampler _1013Smplr [[sampler(0)]], sampler _2170Smplr [[sampler(1)]], sampler _2181Smplr [[sampler(2)]], sampler _2192Smplr [[sampler(3)]], sampler _2203Smplr [[sampler(4)]], sampler _2214Smplr [[sampler(5)]], sampler _2221Smplr [[sampler(6)]], sampler _1431Smplr [[sampler(7)]], sampler _1446Smplr [[sampler(8)]], sampler _908Smplr [[sampler(9)]], sampler _1144Smplr [[sampler(10)]], sampler _1148Smplr [[sampler(11)]], sampler _1740Smplr [[sampler(12)]], sampler _1625Smplr [[sampler(13)]], float4 gl_FragCoord [[position]])
{
    main0_out out = {};
    _259 _3545 = {};
    _3545._m0 = in.m_3545_m0;
    _3545._m1 = in.m_3545_m1;
    _3545._m2 = in.m_3545_m2;
    _3545._m3 = in.m_3545_m3;
    _3545._m4 = in.m_3545_m4;
    _3545._m5 = in.m_3545_m5;
    _3545._m6 = in.m_3545_m6;
    _3545._m7 = in.m_3545_m7;
    _3545._m8 = in.m_3545_m8;
    _3545._m9 = in.m_3545_m9;
    _3545._m10 = in.m_3545_m10;
    _3545._m11 = in.m_3545_m11;
    do
    {
        out.m_3498 = gl_FragCoord.z;
        bool _3505 = in.m_3503 > 0.0;
        bool _3514;
        if (_3505)
        {
            _3514 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy, float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) < in.m_3503;
        }
        else
        {
            _3514 = _3505;
        }
        if (_3514)
        {
            discard_fragment();
        }
        bool _3519 = in.m_3503 < 0.0;
        bool _3529;
        if (_3519)
        {
            _3529 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy, float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) >= (1.0 + in.m_3503);
        }
        else
        {
            _3529 = _3519;
        }
        if (_3529)
        {
            discard_fragment();
        }
        if (_335._m25 != 0)
        {
            out.m_3539 = float4(1.0);
            break;
        }
        float3 _3550 = fast::normalize(-_3545._m2);
        float _3555 = length(_3545._m2);
        bool _3565 = _1038._m13 == 0;
        if (_3565)
        {
            float3 _4021 = float3(_3545._m6, 0.0);
            float4 _4022 = _1013.sample(_1013Smplr, _4021.xy, uint(rint(_4021.z)));
            if ((_1038._m7 & 1024) == 1024)
            {
                if (_4022.w < _1038._m8)
                {
                    discard_fragment();
                }
            }
            float4 _17071;
            do
            {
                if (int3(_1013.get_width(), _1013.get_height(), _1013.get_array_size()).z < 4)
                {
                    _17071 = float4(0.0);
                    break;
                }
                float3 _4039 = float3(_3545._m6, 3.0);
                _17071 = _1013.sample(_1013Smplr, _4039.xy, uint(rint(_4039.z)));
                break;
            } while(false);
            float3 _3600 = _4022.xyz * (1.0 - _17071.w);
            _4022.x = _3600.x;
            _4022.y = _3600.y;
            _4022.z = _3600.z;
            float3 _3620 = _4022.xyz + ((_1038._m32[0] * _17071.x).xyz * _17071.w);
            float4 _15678 = _4022;
            _15678.x = _3620.x;
            _15678.y = _3620.y;
            _15678.z = _3620.z;
            float3 _3639 = _15678.xyz + ((_1038._m32[1] * _17071.y).xyz * _17071.w);
            float4 _15686 = _15678;
            _15686.x = _3639.x;
            _15686.y = _3639.y;
            _15686.z = _3639.z;
            float3 _3658 = _15686.xyz + ((_1038._m32[2] * _17071.z).xyz * _17071.w);
            float4 _15694 = _15686;
            _15694.x = _3658.x;
            _15694.y = _3658.y;
            _15694.z = _3658.z;
            float4 _17076;
            if (_335._m26 == 2)
            {
                float3 _17074;
                do
                {
                    int3 _4102 = clamp(int3(floor(((_3545._m0 - _335._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_335._m5._m3.xyz) - int3(1));
                    int _4129 = (((((_4102.z * int(_335._m5._m3.y)) + _4102.y) * int(_335._m5._m3.x)) + _4102.x) * 2) + 1;
                    if (_1357._m0[_4129] < 3)
                    {
                        _17074 = float3(0.0, 0.20000000298023223876953125, 1.0);
                        break;
                    }
                    else
                    {
                        if (_1357._m0[_4129] < 6)
                        {
                            _17074 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                            break;
                        }
                        else
                        {
                            if (_1357._m0[_4129] < 9)
                            {
                                _17074 = float3(1.0, 0.60000002384185791015625, 0.0);
                                break;
                            }
                        }
                    }
                    _17074 = float3(1.0, 0.100000001490116119384765625, 0.0);
                    break;
                } while(false);
                float3 _4051 = _17074 * (0.5 + dot(_15694.xyz, float3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625)));
                float4 _15703 = _15694;
                _15703.x = _4051.x;
                _15703.y = _4051.y;
                _15703.z = _4051.z;
                _17076 = _15703;
            }
            else
            {
                _17076 = _15694;
            }
            out.m_3539 = _17076 * _3545._m8;
            float _4166 = fast::clamp((_3555 - _335._m17) * 0.0078125, 0.0, 1.0);
            float3 _17208;
            float3 _17209;
            float3 _17214;
            float4 _17229;
            float3 _17233;
            if (_4166 < 1.0)
            {
                float4 _17136;
                float3 _17137;
                if ((_1038._m13 & 131072) == 131072)
                {
                    float _4243 = powr(1.0 + _1038._m10, 4.0);
                    _17137 = fast::normalize(_3545._m3);
                    _17136 = float4(_17076.xyz * powr(8.0 / (_4243 + 2.0), 0.4545454680919647216796875), _4243);
                }
                else
                {
                    float3 _4305 = float3(_3545._m6, 1.0);
                    float3 _4316 = float3(_1038._m9, _1038._m9, 1.0);
                    float3 _4339 = float3(_3545._m6, 2.0);
                    float4 _4340 = _1013.sample(_1013Smplr, _4339.xy, uint(rint(_4339.z)));
                    float2 _4361;
                    _4361.x = _1013.calculate_clamped_lod(_1013Smplr, _3545._m6);
                    _4361.y = _1013.calculate_unclamped_lod(_1013Smplr, _3545._m6);
                    float _4383 = powr(1.0 + (_1038._m10 * _4340.w), 4.0);
                    _17137 = fast::normalize(float3x3(_3545._m4, _3545._m5, _3545._m3) * (((_1013.sample(_1013Smplr, _4305.xy, uint(rint(_4305.z))).xyz * 2.0) - float3(1.0)) * _4316));
                    _17136 = float4(_4340.xyz, _4383 * fast::min(1.0 / (1.0 + (_4383 * ((1.0 / fast::clamp(length(((_1013.sample(_1013Smplr, _4305.xy, uint(rint(_4305.z)), level(0.0)).xyz * 2.0) - float3(1.0)) * _4316), 0.0, 1.0)) - 1.0))), 1.0 / (1.0 + (_4383 * ((1.0 / fast::clamp(length(((_1013.sample(_1013Smplr, _4305.xy, uint(rint(_4305.z)), level(fast::max(1.0, _4361.x))).xyz * 2.0) - float3(1.0)) * _4316), 0.0, 1.0)) - 1.0)))));
                }
                float3 _4439 = powr(fast::max(_17136.xyz, float3(0.0)), float3(2.2000000476837158203125));
                float _4292 = _4439.x;
                float4 _15710 = _17136;
                _15710.x = _4292;
                float _4294 = _4439.y;
                _15710.y = _4294;
                float _4296 = _4439.z;
                _15710.z = _4296;
                float _4447 = fract(sin(dot(_3545._m0, float3(12.98980045318603515625, 78.233001708984375, 45.16400146484375))) * 43758.546875) * 6.28318500518798828125;
                float _4178 = sin(_4447);
                float _4180 = cos(_4447);
                float3 _4562 = fast::normalize(_3545._m1);
                float _4583 = 0.5 * _4562.z;
                float4 _4621 = _1446.sample(_1446Smplr, _3545._m7);
                float4 _4628 = _1446.sample(_1446Smplr, _3545._m7);
                float _4593 = fast::max(0.25, _4621.y) * (1.0 - (_4628.x * _335._m16));
                float3 _17139;
                _17139 = float3(0.0);
                for (int _17138 = 0; _17138 < _335._m27; )
                {
                    float3 _4681 = (_335._m29[_17138]._m1.xyz * _335._m29[_17138]._m1.w) * _335._m13;
                    _17139 += (powr(fast::max(mix(float3(dot(_4681, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _4681, float3(_335._m14)), float3(0.0)), float3(2.2000000476837158203125)) * fast::max(_335._m29[_17138]._m0.z, 0.0));
                    _17138++;
                    continue;
                }
                float3 _4616 = (powr(fast::max((powr(float3(2.0) + _908.sample(_908Smplr, _4562, level(6.0)).xyz, float3(2.0)) * float3(_335._m12)) * _4593, float3(0.0)), float3(2.2000000476837158203125)) * mix(0.5, 1.0, 0.5 + _4583)) + (((_17139 * float3(0.1500000059604644775390625, 0.1599999964237213134765625, 0.0900000035762786865234375)) * powr(fast::max(float3(_4593), float3(0.0)), float3(2.2000000476837158203125))) * (0.5 - _4583));
                float3 _17151;
                float3 _17154;
                if (_335._m23 == 0)
                {
                    int3 _4722 = clamp(int3(floor(((_3545._m0 - _335._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_335._m5._m3.xyz) - int3(1));
                    int _4743 = ((((_4722.z * int(_335._m5._m3.y)) + _4722.y) * int(_335._m5._m3.x)) + _4722.x) * 2;
                    int _4749 = _4743 + 1;
                    float3 _17152;
                    float3 _17155;
                    _17155 = float3(0.0);
                    _17152 = float3(0.0);
                    float3 _17762;
                    float3 _17763;
                    for (int _17140 = 0; _17140 < _1357._m0[_4749]; _17155 = _17763, _17152 = _17762, _17140++)
                    {
                        int _4492 = _1357._m0[_4743] + _17140;
                        do
                        {
                            float3 _4786 = _2922._m1[_1374._m0[_4492]]._m0.xyz - _3545._m0;
                            float _4795 = fast::clamp(1.0 - (length(_4786) / _2922._m1[_1374._m0[_4492]]._m0.w), 0.0, 1.0);
                            if (_4795 <= 0.0)
                            {
                                _17763 = _17155;
                                _17762 = _17152;
                                break;
                            }
                            float3 _4809 = fast::normalize(_335._m2 * float4(_4786, 0.0)).xyz;
                            float _4824 = dot(_4809, _17137);
                            float _17610;
                            if ((((_1038._m7 & 112) != int(0u)) || ((_1038._m7 & 8) != int(0u))) || (_1038._m13 != 0))
                            {
                                _17610 = abs(_4824);
                            }
                            else
                            {
                                _17610 = fast::max(0.0, _4824);
                            }
                            if ((_4795 * _17610) <= 0.0)
                            {
                                _17763 = _17155;
                                _17762 = _17152;
                                break;
                            }
                            float3 _4896 = (_2922._m1[_1374._m0[_4492]]._m1.xyz * _2922._m1[_1374._m0[_4492]]._m1.w) * _335._m13;
                            float3 _4909 = powr(fast::max(mix(float3(dot(_4896, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _4896, float3(_335._m14)) * _4795, float3(0.0)), float3(2.2000000476837158203125));
                            float _17668;
                            do
                            {
                                if (_2922._m1[_1374._m0[_4492]]._m2.x < 0.0)
                                {
                                    _17668 = 1.0;
                                    break;
                                }
                                float2 _4972 = float2(int2(_2170.get_width(), _2170.get_height()));
                                float2 _4979 = _2922._m1[_1374._m0[_4492]]._m2 / _4972;
                                float3 _4989 = _3545._m0 - _2922._m1[_1374._m0[_4492]]._m0.xyz;
                                float _5001 = ((_2922._m1[_1374._m0[_4492]]._m0.w * 3.0) * (length(_4989) / _2922._m1[_1374._m0[_4492]]._m0.w)) * 0.004999999888241291046142578125;
                                float3 _5023 = (_3545._m0 + ((_3545._m1 * _5001) * (1.0 - fast::max(dot(_3545._m1, fast::normalize(-_4989)), 0.0)))) - _2922._m1[_1374._m0[_4492]]._m0.xyz;
                                float _5029 = length(_5023) / _2922._m1[_1374._m0[_4492]]._m0.w;
                                float3 _5160 = abs(_5023);
                                float _5162 = _5160.x;
                                float _5164 = _5160.y;
                                bool _5165 = _5162 >= _5164;
                                bool _5173;
                                if (_5165)
                                {
                                    _5173 = _5162 >= _5160.z;
                                }
                                else
                                {
                                    _5173 = _5165;
                                }
                                int _17613;
                                if (_5173)
                                {
                                    _17613 = (_5023.x > 0.0) ? 0 : 1;
                                }
                                else
                                {
                                    bool _5199 = _5164 >= _5162;
                                    bool _5207;
                                    if (_5199)
                                    {
                                        _5207 = _5164 >= _5160.z;
                                    }
                                    else
                                    {
                                        _5207 = _5199;
                                    }
                                    int _17615;
                                    if (_5207)
                                    {
                                        _17615 = (_5023.y > 0.0) ? 2 : 3;
                                    }
                                    else
                                    {
                                        _17615 = (_5023.z > 0.0) ? 4 : 5;
                                    }
                                    _17613 = _17615;
                                }
                                float3 _17618;
                                float3 _17623;
                                if (_17613 == 0)
                                {
                                    _17623 = float3(0.0, -1.0, 0.0);
                                    _17618 = float3(0.0, 0.0, -1.0);
                                }
                                else
                                {
                                    float3 _17619;
                                    float3 _17624;
                                    if (_17613 == 1)
                                    {
                                        _17624 = float3(0.0, -1.0, 0.0);
                                        _17619 = float3(0.0, 0.0, 1.0);
                                    }
                                    else
                                    {
                                        float3 _17620;
                                        float3 _17625;
                                        if (_17613 == 2)
                                        {
                                            _17625 = float3(0.0, 0.0, 1.0);
                                            _17620 = float3(1.0, 0.0, 0.0);
                                        }
                                        else
                                        {
                                            bool _5271 = _17613 == 3;
                                            float3 _17621;
                                            if (_5271)
                                            {
                                                _17621 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                _17621 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_17613 == 4));
                                            }
                                            _17625 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_5271));
                                            _17620 = _17621;
                                        }
                                        _17624 = _17625;
                                        _17619 = _17620;
                                    }
                                    _17623 = _17624;
                                    _17618 = _17619;
                                }
                                float2 _5041 = float2(0.5) / _4972;
                                float2 _5044 = _4979 + _5041;
                                float2 _5050 = (_4979 + float2(0.03125)) - _5041;
                                float _5057 = _4795 * fast::clamp(1.0 - (_3555 * 0.00048828125), 0.0, 1.0);
                                int _17628;
                                if (_5057 > 0.300000011920928955078125)
                                {
                                    _17628 = 1;
                                }
                                else
                                {
                                    _17628 = (_5057 > 0.100000001490116119384765625) ? 2 : 4;
                                }
                                int _5070 = max(1, (_335._m18 / _17628));
                                float _17630;
                                _17630 = 0.0;
                                float _5144;
                                for (int _17629 = 0; _17629 < _5070; _17630 = _5144, _17629++)
                                {
                                    float3 _5116 = _5023 + (((_17618 * ((_4180 * _2437[_17629].x) - (_4178 * _2437[_17629].y))) - (_17623 * ((_4178 * _2437[_17629].x) + (_4180 * _2437[_17629].y)))) * _5001);
                                    float3 _5288 = abs(_5116);
                                    float _5290 = _5288.x;
                                    float _5292 = _5288.y;
                                    bool _5293 = _5290 >= _5292;
                                    bool _5301;
                                    if (_5293)
                                    {
                                        _5301 = _5290 >= _5288.z;
                                    }
                                    else
                                    {
                                        _5301 = _5293;
                                    }
                                    float _17631;
                                    float _17636;
                                    float _17641;
                                    int _17646;
                                    if (_5301)
                                    {
                                        bool _5307 = _5116.x > 0.0;
                                        float _17632;
                                        if (_5307)
                                        {
                                            _17632 = -_5116.z;
                                        }
                                        else
                                        {
                                            _17632 = _5116.z;
                                        }
                                        _17646 = _5307 ? 0 : 1;
                                        _17641 = _5290;
                                        _17636 = -_5116.y;
                                        _17631 = _17632;
                                    }
                                    else
                                    {
                                        bool _5327 = _5292 >= _5290;
                                        bool _5335;
                                        if (_5327)
                                        {
                                            _5335 = _5292 >= _5288.z;
                                        }
                                        else
                                        {
                                            _5335 = _5327;
                                        }
                                        float _17633;
                                        float _17638;
                                        float _17643;
                                        int _17648;
                                        if (_5335)
                                        {
                                            bool _5341 = _5116.y > 0.0;
                                            float _17639;
                                            if (_5341)
                                            {
                                                _17639 = _5116.z;
                                            }
                                            else
                                            {
                                                _17639 = -_5116.z;
                                            }
                                            _17648 = _5341 ? 2 : 3;
                                            _17643 = _5292;
                                            _17638 = _17639;
                                            _17633 = _5116.x;
                                        }
                                        else
                                        {
                                            bool _5359 = _5116.z > 0.0;
                                            float _17635;
                                            if (_5359)
                                            {
                                                _17635 = _5116.x;
                                            }
                                            else
                                            {
                                                _17635 = -_5116.x;
                                            }
                                            _17648 = _5359 ? 4 : 5;
                                            _17643 = _5288.z;
                                            _17638 = -_5116.y;
                                            _17633 = _17635;
                                        }
                                        _17646 = _17648;
                                        _17641 = _17643;
                                        _17636 = _17638;
                                        _17631 = _17633;
                                    }
                                    float2 _5384 = (float2(_17631, _17636) / float2(2.0 * _17641)) + float2(0.5);
                                    _5384.y = 1.0 - _5384.y;
                                    float3 _5140 = float3(fast::clamp(_4979 + (_5384 * float2(0.03125)), _5044, _5050), _5029);
                                    float _17651;
                                    do
                                    {
                                        if (_17646 == 0)
                                        {
                                            _17651 = _2170.sample_compare(_2170Smplr, _5140.xy, _5029);
                                            break;
                                        }
                                        else
                                        {
                                            if (_17646 == 1)
                                            {
                                                _17651 = _2181.sample_compare(_2181Smplr, _5140.xy, _5029);
                                                break;
                                            }
                                            else
                                            {
                                                if (_17646 == 2)
                                                {
                                                    _17651 = _2192.sample_compare(_2192Smplr, _5140.xy, _5029);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_17646 == 3)
                                                    {
                                                        _17651 = _2203.sample_compare(_2203Smplr, _5140.xy, _5029);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_17646 == 4)
                                                        {
                                                            _17651 = _2214.sample_compare(_2214Smplr, _5140.xy, _5029);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            _17651 = _2221.sample_compare(_2221Smplr, _5140.xy, _5029);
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
                                    _5144 = _17630 + _17651;
                                }
                                _17668 = _17630 / float(_5070);
                                break;
                            } while(false);
                            if (_17668 <= 0.0)
                            {
                                _17763 = _17155;
                                _17762 = _17152;
                                break;
                            }
                            float _5459 = fast::max(0.0, _4824);
                            float3 _5464 = fast::normalize(_4809 + _3550);
                            float _5477 = fast::max(0.0, dot(_3550, _17137));
                            float _5479 = _17136.w + 2.0;
                            float _5480 = 2.0 / _5479;
                            float _5486 = 1.0 - _5480;
                            float _5539 = 1.0 - fast::clamp(fast::max(0.0, dot(_5464, _3550)), 0.0, 1.0);
                            float _5542 = _5539 * _5539;
                            _17763 = _17155 + ((_4909 * _17610) * _17668);
                            _17762 = _17152 + (((_4909 * _17668) * (_15710.xyz + (fast::max(float3(0.0), float3(fast::clamp(50.0 * fast::max(_4292, fast::max(_4294, _4296)), 0.0, 1.0)) - _15710.xyz) * ((_5542 * _5542) * _5539)))) * ((((_5479 * 0.5) * powr(fast::max(0.0, dot(_5464, _17137)), _17136.w)) * (0.5 / fast::max((_5477 * sqrt(((_5459 * _5459) * _5486) + _5480)) + (_5459 * sqrt(((_5477 * _5477) * _5486) + _5480)), 9.9999997473787516355514526367188e-05))) * _5459));
                            break;
                        } while(false);
                    }
                    _17154 = _17155;
                    _17151 = _17152;
                }
                else
                {
                    _17154 = float3(0.0);
                    _17151 = float3(0.0);
                }
                float3 _17150;
                float3 _17153;
                _17153 = _17154;
                _17150 = _17151;
                spvUnsafeArray<uint4, 4> _4460;
                float3 _17955;
                float3 _17956;
                for (int _17141 = 0; _17141 < _2952._m0; _17153 = _17956, _17150 = _17955, _17141++)
                {
                    _4460[0] = _2959._m0[0u];
                    _4460[1] = _2959._m0[1u];
                    _4460[2] = _2959._m0[2u];
                    _4460[3] = _2959._m0[3u];
                    if ((_4460[_17141 >> 7][(_17141 >> 5) & 3] & (1u << uint(_17141 & 31))) != 0u)
                    {
                        float3 _17582;
                        float3 _17583;
                        do
                        {
                            float3 _5608 = _2952._m1[_17141]._m0.xyz - _3545._m0;
                            float _5617 = fast::clamp(1.0 - (length(_5608) / _2952._m1[_17141]._m0.w), 0.0, 1.0);
                            if (_5617 <= 0.0)
                            {
                                _17583 = _17153;
                                _17582 = _17150;
                                break;
                            }
                            float3 _5631 = fast::normalize(_335._m2 * float4(_5608, 0.0)).xyz;
                            float _5646 = dot(_5631, _17137);
                            float _17430;
                            if ((((_1038._m7 & 112) != int(0u)) || ((_1038._m7 & 8) != int(0u))) || (_1038._m13 != 0))
                            {
                                _17430 = abs(_5646);
                            }
                            else
                            {
                                _17430 = fast::max(0.0, _5646);
                            }
                            if ((_5617 * _17430) <= 0.0)
                            {
                                _17583 = _17153;
                                _17582 = _17150;
                                break;
                            }
                            float3 _5718 = (_2952._m1[_17141]._m1.xyz * _2952._m1[_17141]._m1.w) * _335._m13;
                            float3 _5731 = powr(fast::max(mix(float3(dot(_5718, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _5718, float3(_335._m14)) * _5617, float3(0.0)), float3(2.2000000476837158203125));
                            float _17488;
                            do
                            {
                                if (_2952._m1[_17141]._m2.x < 0.0)
                                {
                                    _17488 = 1.0;
                                    break;
                                }
                                float2 _5794 = float2(int2(_2170.get_width(), _2170.get_height()));
                                float2 _5801 = _2952._m1[_17141]._m2 / _5794;
                                float3 _5811 = _3545._m0 - _2952._m1[_17141]._m0.xyz;
                                float _5823 = ((_2952._m1[_17141]._m0.w * 3.0) * (length(_5811) / _2952._m1[_17141]._m0.w)) * 0.004999999888241291046142578125;
                                float3 _5845 = (_3545._m0 + ((_3545._m1 * _5823) * (1.0 - fast::max(dot(_3545._m1, fast::normalize(-_5811)), 0.0)))) - _2952._m1[_17141]._m0.xyz;
                                float _5851 = length(_5845) / _2952._m1[_17141]._m0.w;
                                float3 _5982 = abs(_5845);
                                float _5984 = _5982.x;
                                float _5986 = _5982.y;
                                bool _5987 = _5984 >= _5986;
                                bool _5995;
                                if (_5987)
                                {
                                    _5995 = _5984 >= _5982.z;
                                }
                                else
                                {
                                    _5995 = _5987;
                                }
                                int _17433;
                                if (_5995)
                                {
                                    _17433 = (_5845.x > 0.0) ? 0 : 1;
                                }
                                else
                                {
                                    bool _6021 = _5986 >= _5984;
                                    bool _6029;
                                    if (_6021)
                                    {
                                        _6029 = _5986 >= _5982.z;
                                    }
                                    else
                                    {
                                        _6029 = _6021;
                                    }
                                    int _17435;
                                    if (_6029)
                                    {
                                        _17435 = (_5845.y > 0.0) ? 2 : 3;
                                    }
                                    else
                                    {
                                        _17435 = (_5845.z > 0.0) ? 4 : 5;
                                    }
                                    _17433 = _17435;
                                }
                                float3 _17438;
                                float3 _17443;
                                if (_17433 == 0)
                                {
                                    _17443 = float3(0.0, -1.0, 0.0);
                                    _17438 = float3(0.0, 0.0, -1.0);
                                }
                                else
                                {
                                    float3 _17439;
                                    float3 _17444;
                                    if (_17433 == 1)
                                    {
                                        _17444 = float3(0.0, -1.0, 0.0);
                                        _17439 = float3(0.0, 0.0, 1.0);
                                    }
                                    else
                                    {
                                        float3 _17440;
                                        float3 _17445;
                                        if (_17433 == 2)
                                        {
                                            _17445 = float3(0.0, 0.0, 1.0);
                                            _17440 = float3(1.0, 0.0, 0.0);
                                        }
                                        else
                                        {
                                            bool _6093 = _17433 == 3;
                                            float3 _17441;
                                            if (_6093)
                                            {
                                                _17441 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                _17441 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_17433 == 4));
                                            }
                                            _17445 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_6093));
                                            _17440 = _17441;
                                        }
                                        _17444 = _17445;
                                        _17439 = _17440;
                                    }
                                    _17443 = _17444;
                                    _17438 = _17439;
                                }
                                float2 _5863 = float2(0.5) / _5794;
                                float2 _5866 = _5801 + _5863;
                                float2 _5872 = (_5801 + float2(0.03125)) - _5863;
                                float _5879 = _5617 * fast::clamp(1.0 - (_3555 * 0.00048828125), 0.0, 1.0);
                                int _17448;
                                if (_5879 > 0.300000011920928955078125)
                                {
                                    _17448 = 1;
                                }
                                else
                                {
                                    _17448 = (_5879 > 0.100000001490116119384765625) ? 2 : 4;
                                }
                                int _5892 = max(1, (_335._m18 / _17448));
                                float _17450;
                                _17450 = 0.0;
                                float _5966;
                                for (int _17449 = 0; _17449 < _5892; _17450 = _5966, _17449++)
                                {
                                    float3 _5938 = _5845 + (((_17438 * ((_4180 * _2437[_17449].x) - (_4178 * _2437[_17449].y))) - (_17443 * ((_4178 * _2437[_17449].x) + (_4180 * _2437[_17449].y)))) * _5823);
                                    float3 _6110 = abs(_5938);
                                    float _6112 = _6110.x;
                                    float _6114 = _6110.y;
                                    bool _6115 = _6112 >= _6114;
                                    bool _6123;
                                    if (_6115)
                                    {
                                        _6123 = _6112 >= _6110.z;
                                    }
                                    else
                                    {
                                        _6123 = _6115;
                                    }
                                    float _17451;
                                    float _17456;
                                    float _17461;
                                    int _17466;
                                    if (_6123)
                                    {
                                        bool _6129 = _5938.x > 0.0;
                                        float _17452;
                                        if (_6129)
                                        {
                                            _17452 = -_5938.z;
                                        }
                                        else
                                        {
                                            _17452 = _5938.z;
                                        }
                                        _17466 = _6129 ? 0 : 1;
                                        _17461 = _6112;
                                        _17456 = -_5938.y;
                                        _17451 = _17452;
                                    }
                                    else
                                    {
                                        bool _6149 = _6114 >= _6112;
                                        bool _6157;
                                        if (_6149)
                                        {
                                            _6157 = _6114 >= _6110.z;
                                        }
                                        else
                                        {
                                            _6157 = _6149;
                                        }
                                        float _17453;
                                        float _17458;
                                        float _17463;
                                        int _17468;
                                        if (_6157)
                                        {
                                            bool _6163 = _5938.y > 0.0;
                                            float _17459;
                                            if (_6163)
                                            {
                                                _17459 = _5938.z;
                                            }
                                            else
                                            {
                                                _17459 = -_5938.z;
                                            }
                                            _17468 = _6163 ? 2 : 3;
                                            _17463 = _6114;
                                            _17458 = _17459;
                                            _17453 = _5938.x;
                                        }
                                        else
                                        {
                                            bool _6181 = _5938.z > 0.0;
                                            float _17455;
                                            if (_6181)
                                            {
                                                _17455 = _5938.x;
                                            }
                                            else
                                            {
                                                _17455 = -_5938.x;
                                            }
                                            _17468 = _6181 ? 4 : 5;
                                            _17463 = _6110.z;
                                            _17458 = -_5938.y;
                                            _17453 = _17455;
                                        }
                                        _17466 = _17468;
                                        _17461 = _17463;
                                        _17456 = _17458;
                                        _17451 = _17453;
                                    }
                                    float2 _6206 = (float2(_17451, _17456) / float2(2.0 * _17461)) + float2(0.5);
                                    _6206.y = 1.0 - _6206.y;
                                    float3 _5962 = float3(fast::clamp(_5801 + (_6206 * float2(0.03125)), _5866, _5872), _5851);
                                    float _17471;
                                    do
                                    {
                                        if (_17466 == 0)
                                        {
                                            _17471 = _2170.sample_compare(_2170Smplr, _5962.xy, _5851);
                                            break;
                                        }
                                        else
                                        {
                                            if (_17466 == 1)
                                            {
                                                _17471 = _2181.sample_compare(_2181Smplr, _5962.xy, _5851);
                                                break;
                                            }
                                            else
                                            {
                                                if (_17466 == 2)
                                                {
                                                    _17471 = _2192.sample_compare(_2192Smplr, _5962.xy, _5851);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_17466 == 3)
                                                    {
                                                        _17471 = _2203.sample_compare(_2203Smplr, _5962.xy, _5851);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_17466 == 4)
                                                        {
                                                            _17471 = _2214.sample_compare(_2214Smplr, _5962.xy, _5851);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            _17471 = _2221.sample_compare(_2221Smplr, _5962.xy, _5851);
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
                                    _5966 = _17450 + _17471;
                                }
                                _17488 = _17450 / float(_5892);
                                break;
                            } while(false);
                            if (_17488 <= 0.0)
                            {
                                _17583 = _17153;
                                _17582 = _17150;
                                break;
                            }
                            float _6281 = fast::max(0.0, _5646);
                            float3 _6286 = fast::normalize(_5631 + _3550);
                            float _6299 = fast::max(0.0, dot(_3550, _17137));
                            float _6301 = _17136.w + 2.0;
                            float _6302 = 2.0 / _6301;
                            float _6308 = 1.0 - _6302;
                            float _6361 = 1.0 - fast::clamp(fast::max(0.0, dot(_6286, _3550)), 0.0, 1.0);
                            float _6364 = _6361 * _6361;
                            _17583 = _17153 + ((_5731 * _17430) * _17488);
                            _17582 = _17150 + (((_5731 * _17488) * (_15710.xyz + (fast::max(float3(0.0), float3(fast::clamp(50.0 * fast::max(_4292, fast::max(_4294, _4296)), 0.0, 1.0)) - _15710.xyz) * ((_6364 * _6364) * _6361)))) * ((((_6301 * 0.5) * powr(fast::max(0.0, dot(_6286, _17137)), _17136.w)) * (0.5 / fast::max((_6299 * sqrt(((_6281 * _6281) * _6308) + _6302)) + (_6281 * sqrt(((_6299 * _6299) * _6308) + _6302)), 9.9999997473787516355514526367188e-05))) * _6281));
                            break;
                        } while(false);
                        _17956 = _17583;
                        _17955 = _17582;
                    }
                    else
                    {
                        _17956 = _17153;
                        _17955 = _17150;
                    }
                }
                float3 _17204;
                do
                {
                    float4 _6480 = _1431.sample(_1431Smplr, _3545._m7);
                    float3 _6488 = ((_6480.xyz * 2.0) - float3(1.0)) * _335._m15;
                    float _6406 = length(_6488);
                    if (_6406 == 0.0)
                    {
                        _17204 = _17153;
                        break;
                    }
                    float _6432 = _6406 * ((dot(_3545._m3, fast::normalize(float3x3(_335._m2[0].xyz, _335._m2[1].xyz, _335._m2[2].xyz) * _6488)) < (-0.25)) ? 0.25 : 1.0);
                    if (_6432 == 0.0)
                    {
                        _17204 = _17153;
                        break;
                    }
                    float3 _6448 = (_3545._m0 * 0.0500000007450580596923828125) + float3(float(_335._m11) * 0.0005000000237487256526947021484375);
                    float3 _6503 = floor(_6448);
                    float3 _6506 = _6448 - _6503;
                    float3 _6514 = (_6506 * _6506) * (float3(3.0) - (_6506 * 2.0));
                    float3 _6588 = fract(_6503 * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6597 = _6588 + float3(dot(_6588, _6588.yxz + float3(19.1900005340576171875)));
                    float _6599 = _6597.x;
                    float _6601 = _6597.y;
                    float _6604 = _6597.z;
                    float3 _6631 = fract((_6503 + float3(1.0, 0.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6640 = _6631 + float3(dot(_6631, _6631.yxz + float3(19.1900005340576171875)));
                    float _6642 = _6640.x;
                    float _6644 = _6640.y;
                    float _6647 = _6640.z;
                    float _6528 = _6514.x;
                    float3 _6674 = fract((_6503 + float3(0.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6683 = _6674 + float3(dot(_6674, _6674.yxz + float3(19.1900005340576171875)));
                    float _6685 = _6683.x;
                    float _6687 = _6683.y;
                    float _6690 = _6683.z;
                    float3 _6717 = fract((_6503 + float3(1.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6726 = _6717 + float3(dot(_6717, _6717.yxz + float3(19.1900005340576171875)));
                    float _6728 = _6726.x;
                    float _6730 = _6726.y;
                    float _6733 = _6726.z;
                    float _6546 = _6514.z;
                    float3 _6760 = fract((_6503 + float3(0.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6769 = _6760 + float3(dot(_6760, _6760.yxz + float3(19.1900005340576171875)));
                    float _6771 = _6769.x;
                    float _6773 = _6769.y;
                    float _6776 = _6769.z;
                    float3 _6803 = fract((_6503 + float3(1.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6812 = _6803 + float3(dot(_6803, _6803.yxz + float3(19.1900005340576171875)));
                    float _6814 = _6812.x;
                    float _6816 = _6812.y;
                    float _6819 = _6812.z;
                    float3 _6846 = fract((_6503 + float3(0.0, 1.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6855 = _6846 + float3(dot(_6846, _6846.yxz + float3(19.1900005340576171875)));
                    float _6857 = _6855.x;
                    float _6859 = _6855.y;
                    float _6862 = _6855.z;
                    float3 _6889 = fract((_6503 + float3(1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6898 = _6889 + float3(dot(_6889, _6889.yxz + float3(19.1900005340576171875)));
                    float _6900 = _6898.x;
                    float _6902 = _6898.y;
                    float _6905 = _6898.z;
                    float _6583 = mix(mix(mix(dot(_6506, float3(-1.0) + (fract(float3((_6599 + _6601) * _6604, (_6599 + _6604) * _6601, (_6601 + _6604) * _6599)) * 2.0)), dot(_6506 - float3(1.0, 0.0, 0.0), float3(-1.0) + (fract(float3((_6642 + _6644) * _6647, (_6642 + _6647) * _6644, (_6644 + _6647) * _6642)) * 2.0)), _6528), mix(dot(_6506 - float3(0.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_6685 + _6687) * _6690, (_6685 + _6690) * _6687, (_6687 + _6690) * _6685)) * 2.0)), dot(_6506 - float3(1.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_6728 + _6730) * _6733, (_6728 + _6733) * _6730, (_6730 + _6733) * _6728)) * 2.0)), _6528), _6546), mix(mix(dot(_6506 - float3(0.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_6771 + _6773) * _6776, (_6771 + _6776) * _6773, (_6773 + _6776) * _6771)) * 2.0)), dot(_6506 - float3(1.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_6814 + _6816) * _6819, (_6814 + _6819) * _6816, (_6816 + _6819) * _6814)) * 2.0)), _6528), mix(dot(_6506 - float3(0.0, 1.0, 1.0), float3(-1.0) + (fract(float3((_6857 + _6859) * _6862, (_6857 + _6862) * _6859, (_6859 + _6862) * _6857)) * 2.0)), dot(_6506 - float3(1.0), float3(-1.0) + (fract(float3((_6900 + _6902) * _6905, (_6900 + _6905) * _6902, (_6902 + _6905) * _6900)) * 2.0)), _6528), _6546), _6514.y);
                    _17204 = _17153 + fast::max(float3(0.0), ((_4616 + _17153) * _6432) * fast::clamp(powr(1.019999980926513671875 - abs(_6583), 5.0), 0.0, 1.0));
                    break;
                } while(false);
                bool _6950 = (_1038._m7 & 112) != int(0u);
                bool _6954 = (_1038._m7 & 8) != int(0u);
                bool _6957 = _1038._m13 != 0;
                float3 _17206;
                float3 _17207;
                _17207 = _17204;
                _17206 = _17150;
                float3 _17969;
                float3 _17970;
                float _18115;
                float _17345;
                for (int _17205 = 0; _17205 < _335._m27; _17345 = _18115, _17207 = _17970, _17206 = _17969, _17205++)
                {
                    float3 _6977 = fast::normalize(_335._m2 * float4(_335._m29[_17205]._m0.xyz, 0.0)).xyz;
                    float _6981 = dot(_6977, _17137);
                    float _17313;
                    if ((_6950 || _6954) || _6957)
                    {
                        _17313 = abs(_6981);
                    }
                    else
                    {
                        _17313 = fast::max(0.0, _6981);
                    }
                    if (_17313 <= 0.0)
                    {
                        _18115 = _17345;
                        _17970 = _17207;
                        _17969 = _17206;
                        continue;
                    }
                    float _17359;
                    if (_335._m29[_17205]._m5 > 0.0)
                    {
                        float _7096 = mix(1.0, _1625.sample(_1625Smplr, (((_3545._m0.xy + (_335._m41.xy * (_335._m41.z - _3545._m0.z))) - _335._m40.xy) * _335._m40.zw), level(0.0)).x, _335._m29[_17205]._m5 * fast::clamp(1.0 - ((_3545._m0.z - _335._m41.z) * _335._m41.w), 0.0, 1.0));
                        if (_7096 <= 0.0)
                        {
                            _18115 = _17345;
                            _17970 = _17207;
                            _17969 = _17206;
                            continue;
                        }
                        _17359 = _7096;
                    }
                    else
                    {
                        _17359 = 1.0;
                    }
                    float _17340;
                    do
                    {
                        if (_335._m29[_17205]._m3 == 0)
                        {
                            _17340 = 1.0;
                            break;
                        }
                        float2 _7148 = float2(1.0) / float2(int3(_1740.get_width(), _1740.get_height(), _1740.get_array_size()).xy);
                        bool _17332;
                        float _17341;
                        int _17316 = 0;
                        for (;;)
                        {
                            if (_17316 < _335._m29[_17205]._m3)
                            {
                                int _7231 = _17316 / 4;
                                int _7233 = spvSMod(_17316, 4);
                                float4 _7249 = _335._m29[_17205]._m7[_17316] * float4(_3545._m0 + (_4562 * _335._m29[_17205]._m2[_7231][_7233]), 1.0);
                                float _7252 = _7249.x * 0.5;
                                float _7253 = _7252 + 0.5;
                                float _7256 = _7249.y * 0.5;
                                float _7257 = 0.5 - _7256;
                                float _7259 = _7249.z;
                                float3 _7260 = float3(_7253, _7257, _7259);
                                float _7276 = _7148.x * 2.0;
                                float _7277 = fast::min(fast::min(_7253, _7257), fast::min(0.5 - _7252, _7256 + 0.5)) - _7276;
                                if ((isunordered(_7277, 0.0) || _7277 < 0.0))
                                {
                                    _17316++;
                                    continue;
                                }
                                float _7325 = float(_335._m29[_17205]._m4 + _17316);
                                int _17317;
                                float _17318;
                                _17318 = 0.0;
                                _17317 = -1;
                                float _17339;
                                for (; _17317 <= 1; _17318 = _17339, _17317++)
                                {
                                    _17339 = _17318;
                                    for (int _17337 = -1; _17337 <= 1; )
                                    {
                                        float4 _7352 = float4(_7260.xy + (float2(float(_17317), float(_17337)) * _7148), _7325, _7259);
                                        _17339 += _1740.sample_compare(_1740Smplr, _7352.xy, uint(rint(_7352.z)), _7259);
                                        _17337++;
                                        continue;
                                    }
                                }
                                float _7366 = _17318 * 0.111111111938953399658203125;
                                int _7297 = _17316 + 1;
                                bool _7303 = _335._m29[_17205]._m6 > 0.0;
                                float _17319;
                                if ((_7297 == _335._m29[_17205]._m3) && _7303)
                                {
                                    _17319 = mix(1.0, _7366, fast::clamp(_7277 / _335._m29[_17205]._m6, 0.0, 1.0));
                                }
                                else
                                {
                                    _17319 = _7366;
                                }
                                float _7173 = _7277 * 10.0;
                                bool _7175 = _7173 < 1.0;
                                bool _7182;
                                if (_7175)
                                {
                                    _7182 = _7297 < _335._m29[_17205]._m3;
                                }
                                else
                                {
                                    _7182 = _7175;
                                }
                                float _17329;
                                if (_7182)
                                {
                                    float4 _7391 = _335._m29[_17205]._m7[_7297] * float4(_3545._m0 + (_4562 * _335._m29[_17205]._m2[_7297 / 4][spvSMod(_7297, 4)]), 1.0);
                                    float _7394 = _7391.x * 0.5;
                                    float _7395 = _7394 + 0.5;
                                    float _7398 = _7391.y * 0.5;
                                    float _7399 = 0.5 - _7398;
                                    float _7401 = _7391.z;
                                    float3 _7402 = float3(_7395, _7399, _7401);
                                    float _7419 = fast::min(fast::min(_7395, _7399), fast::min(0.5 - _7394, _7398 + 0.5)) - _7276;
                                    float _17330;
                                    if (_7419 >= 0.0)
                                    {
                                        float _7467 = float(_335._m29[_17205]._m4 + _7297);
                                        int _17324;
                                        float _17325;
                                        _17325 = 0.0;
                                        _17324 = -1;
                                        float _17336;
                                        for (; _17324 <= 1; _17325 = _17336, _17324++)
                                        {
                                            _17336 = _17325;
                                            for (int _17334 = -1; _17334 <= 1; )
                                            {
                                                float4 _7494 = float4(_7402.xy + (float2(float(_17324), float(_17334)) * _7148), _7467, _7401);
                                                _17336 += _1740.sample_compare(_1740Smplr, _7494.xy, uint(rint(_7494.z)), _7401);
                                                _17334++;
                                                continue;
                                            }
                                        }
                                        float _7508 = _17325 * 0.111111111938953399658203125;
                                        float _17326;
                                        if (((_17316 + 2) == _335._m29[_17205]._m3) && _7303)
                                        {
                                            _17326 = mix(1.0, _7508, fast::clamp(_7419 / _335._m29[_17205]._m6, 0.0, 1.0));
                                        }
                                        else
                                        {
                                            _17326 = _7508;
                                        }
                                        _17330 = mix(_17326, _17319, _7173);
                                    }
                                    else
                                    {
                                        float _17331;
                                        if (_7303)
                                        {
                                            _17331 = mix(1.0, _17319, _7173);
                                        }
                                        else
                                        {
                                            _17331 = _17319;
                                        }
                                        _17330 = _17331;
                                    }
                                    _17329 = _17330;
                                }
                                else
                                {
                                    _17329 = _17319;
                                }
                                _17341 = _17329;
                                _17332 = true;
                                break;
                            }
                            else
                            {
                                _17341 = _17345;
                                _17332 = false;
                                break;
                            }
                        }
                        if (_17332)
                        {
                            _17340 = _17341;
                            break;
                        }
                        _17340 = 1.0;
                        break;
                    } while(false);
                    float _7023 = _17359 * _17340;
                    if (_7023 <= 0.0)
                    {
                        _18115 = _17340;
                        _17970 = _17207;
                        _17969 = _17206;
                        continue;
                    }
                    float3 _7528 = (_335._m29[_17205]._m1.xyz * _335._m29[_17205]._m1.w) * _335._m13;
                    float3 _7541 = powr(fast::max(mix(float3(dot(_7528, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _7528, float3(_335._m14)), float3(0.0)), float3(2.2000000476837158203125));
                    float _7560 = fast::max(0.0, _6981);
                    float3 _7565 = fast::normalize(_6977 + _3550);
                    float _7578 = fast::max(0.0, dot(_3550, _17137));
                    float _7580 = _17136.w + 2.0;
                    float _7581 = 2.0 / _7580;
                    float _7587 = 1.0 - _7581;
                    float _7640 = 1.0 - fast::clamp(fast::max(0.0, dot(_7565, _3550)), 0.0, 1.0);
                    float _7643 = _7640 * _7640;
                    _18115 = _17340;
                    _17970 = _17207 + ((_7541 * _17313) * _7023);
                    _17969 = _17206 + (((_7541 * _7023) * (_15710.xyz + (fast::max(float3(0.0), float3(fast::clamp(50.0 * fast::max(_4292, fast::max(_4294, _4296)), 0.0, 1.0)) - _15710.xyz) * ((_7643 * _7643) * _7640)))) * ((((_7580 * 0.5) * powr(fast::max(0.0, dot(_7565, _17137)), _17136.w)) * (0.5 / fast::max((_7578 * sqrt(((_7560 * _7560) * _7587) + _7581)) + (_7560 * sqrt(((_7578 * _7578) * _7587) + _7581)), 9.9999997473787516355514526367188e-05))) * _7560));
                }
                _17233 = _17137;
                _17229 = _15710;
                _17214 = _17206;
                _17209 = _17207;
                _17208 = _4616;
            }
            else
            {
                _17233 = _16310;
                _17229 = _16335;
                _17214 = float3(0.0);
                _17209 = float3(0.0);
                _17208 = float3(0.0);
            }
            float3 _17223;
            float3 _17224;
            float3 _17225;
            if (_4166 > 0.0)
            {
                float3 _4204 = float3(_4166);
                bool _7691;
                if (_3565)
                {
                    _7691 = (_1038._m7 & 120) == 0;
                }
                else
                {
                    _7691 = _3565;
                }
                float3 _7694 = fast::normalize(_3545._m1);
                float3 _17211;
                _17211 = float3(0.0);
                float3 _17971;
                for (int _17210 = 0; _17210 < _335._m27; _17211 = _17971, _17210++)
                {
                    float _7707 = dot(_335._m29[_17210]._m0.xyz, _7694);
                    float _17291;
                    if (_7691)
                    {
                        _17291 = fast::max(0.0, _7707);
                    }
                    else
                    {
                        _17291 = abs(_7707);
                    }
                    if (_17291 <= 0.0)
                    {
                        _17971 = _17211;
                        continue;
                    }
                    float _17293;
                    if (_335._m29[_17210]._m5 > 0.0)
                    {
                        _17293 = mix(1.0, _1625.sample(_1625Smplr, (((_3545._m0.xy + (_335._m41.xy * (_335._m41.z - _3545._m0.z))) - _335._m40.xy) * _335._m40.zw), level(0.0)).x, _335._m29[_17210]._m5 * fast::clamp(1.0 - ((_3545._m0.z - _335._m41.z) * _335._m41.w), 0.0, 1.0));
                    }
                    else
                    {
                        _17293 = 1.0;
                    }
                    float _17306;
                    if (_17293 > 0.0)
                    {
                        float _17296;
                        do
                        {
                            int _7823 = _335._m29[_17210]._m3 - 1;
                            if (_7823 < 0)
                            {
                                _17296 = 1.0;
                                break;
                            }
                            float4 _7904 = _335._m29[_17210]._m7[_7823] * float4(_3545._m0 + (_7694 * _335._m29[_17210]._m2[_7823 / 4][spvSMod(_7823, 4)]), 1.0);
                            float _7907 = _7904.x * 0.5;
                            float _7908 = _7907 + 0.5;
                            float _7911 = _7904.y * 0.5;
                            float _7912 = 0.5 - _7911;
                            float _7914 = _7904.z;
                            float _7932 = fast::min(fast::min(_7908, _7912), fast::min(0.5 - _7907, _7911 + 0.5)) - ((float2(1.0) / float2(int3(_1740.get_width(), _1740.get_height(), _1740.get_array_size()).xy)).x * 2.0);
                            if ((isunordered(_7932, 0.0) || _7932 < 0.0))
                            {
                                _17296 = 1.0;
                                break;
                            }
                            float4 _7859 = float4(_7908, _7912, float(_335._m29[_17210]._m4 + _7823), _7914);
                            float _7861 = _1740.sample_compare(_1740Smplr, _7859.xy, uint(rint(_7859.z)), _7914);
                            float _17295;
                            if (_335._m29[_17210]._m6 > 0.0)
                            {
                                _17295 = mix(1.0, _7861, fast::clamp(_7932 / _335._m29[_17210]._m6, 0.0, 1.0));
                            }
                            else
                            {
                                _17295 = _7861;
                            }
                            _17296 = _17295;
                            break;
                        } while(false);
                        _17306 = _17293 * _17296;
                    }
                    else
                    {
                        _17306 = _17293;
                    }
                    float3 _7954 = (_335._m29[_17210]._m1.xyz * _335._m29[_17210]._m1.w) * _335._m13;
                    _17971 = _17211 + ((powr(fast::max(mix(float3(dot(_7954, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _7954, float3(_335._m14)), float3(0.0)), float3(2.2000000476837158203125)) * _17291) * _17306);
                }
                _17225 = mix(_17208, _3545._m9, _4204);
                _17224 = mix(_17209, _3545._m10 + _17211, _4204);
                _17223 = _17214 * (1.0 - _4166);
            }
            else
            {
                _17225 = _17208;
                _17224 = _17209;
                _17223 = _17214;
            }
            float _4144 = 1.0 - (in.m_3487 * _335._m16);
            float4 _3701 = out.m_3539;
            float3 _7988 = powr(fast::max((powr(fast::max(_3701.xyz, float3(0.0)), float3(2.2000000476837158203125)) * ((_17225 * _4144) + _17224)) + _17223, float3(0.0)), float3(0.4545454680919647216796875));
            out.m_3539.x = _7988.x;
            out.m_3539.y = _7988.y;
            out.m_3539.z = _7988.z;
            if ((_1038._m7 & 65536) != int(0u))
            {
                float3 _17276;
                do
                {
                    float _8016 = 1.0 - _4166;
                    if (_8016 <= 0.0)
                    {
                        _17276 = out.m_3539.xyz;
                        break;
                    }
                    float3 _8027 = float3(_3545._m6, 2.0);
                    float4 _8028 = _1013.sample(_1013Smplr, _8027.xy, uint(rint(_8027.z)));
                    float3x3 _8040 = transpose(float3x3(_335._m2[0].xyz, _335._m2[1].xyz, _335._m2[2].xyz));
                    float3 _8047 = _8040 * reflect(-_3550, _17233);
                    float _8113 = _8047.z;
                    float _8139 = fast::max(dot(_8047, _335._m31.xyz), 0.0);
                    float _8143 = 1.0 - abs(_8113);
                    float _17273;
                    do
                    {
                        if (_335._m7.z <= 0.0)
                        {
                            _17273 = 0.0;
                            break;
                        }
                        float3 _8198 = fast::normalize(_8047);
                        float _8200 = _8198.z;
                        float _17272;
                        if (_8200 > 0.0)
                        {
                            float3 _8264 = -(_8040 * _335._m2[3].xyz);
                            float _8204 = _8264.z;
                            _17272 = fast::clamp((fast::max(_335._m35 - _8204, 0.0) + (_335._m37 * exp((-fast::max(fast::max(_8204, _335._m35) - _335._m35, 0.0)) / _335._m37))) / (_8200 * _335._m7.y), 0.0, 1.0);
                        }
                        else
                        {
                            _17272 = 1.0;
                        }
                        _17273 = ((_335._m6.w * _335._m34) * (1.0 - smoothstep(0.0, _335._m7.z, _8200))) * mix(_17272, 1.0, _335._m36);
                        break;
                    } while(false);
                    float3 _17275;
                    _17275 = float3(0.0);
                    for (int _17274 = 0; _17274 < _335._m27; )
                    {
                        float3 _8328 = (_335._m29[_17274]._m1.xyz * _335._m29[_17274]._m1.w) * _335._m13;
                        _17275 += (powr(fast::max(mix(float3(dot(_8328, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _8328, float3(_335._m14)), float3(0.0)), float3(2.2000000476837158203125)) * fast::max(_335._m29[_17274]._m0.z, 0.0));
                        _17274++;
                        continue;
                    }
                    float3 _8064 = mix(_17275 * float3(0.1500000059604644775390625, 0.1599999964237213134765625, 0.0900000035762786865234375), powr(fast::max(mix((_908.sample(_908Smplr, float3(-_8047.x, _8047.y, _8113), level(fast::clamp(7.0 - log2(_17229.w + 1.0), 0.0, 6.0))).xyz * _335._m30.xyz) + (_335._m33.xyz * ((((((_8139 * _8139) * _8139) * _8139) * _8143) * _8143) + (0.5 * powr(_8139, 64.0)))), _335._m6.xyz, float3(fast::max(_17273, _335._m6.w * _335._m30.w))), float3(0.0)), float3(2.2000000476837158203125)), float3(smoothstep(-0.100000001490116119384765625, 0.100000001490116119384765625, _8113)));
                    float _8349 = 1.0 - fast::clamp(dot(_17233, _3550), 0.0, 1.0);
                    float _8352 = _8349 * _8349;
                    _17276 = powr(fast::max(powr(fast::max(out.m_3539.xyz, float3(0.0)), float3(2.2000000476837158203125)) + (((((_17229.xyz + (fast::max(float3(0.0), float3(fast::clamp(50.0 * fast::max(_17229.x, fast::max(_17229.y, _17229.z)), 0.0, 1.0)) - _17229.xyz) * ((_8352 * _8352) * _8349))) * mix(float3(dot(_8064, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _8064, float3(0.1500000059604644775390625))) * powr(_8028.w, 4.0)) * _4144) * _8016), float3(0.0)), float3(0.4545454680919647216796875));
                    break;
                } while(false);
                out.m_3539.x = _17276.x;
                out.m_3539.y = _17276.y;
                out.m_3539.z = _17276.z;
            }
            float4 _3735 = out.m_3539;
            float _8393 = _335._m6.w * _335._m34;
            float3 _8467 = transpose(float3x3(_335._m2[0].xyz, _335._m2[1].xyz, _335._m2[2].xyz)) * _335._m2[3].xyz;
            float3 _8468 = -_8467;
            float _8420 = _8468.z;
            float _8424 = fast::min(_8420, _3545._m0.z);
            float _8428 = fast::max(_8420, _3545._m0.z);
            float _8431 = _8428 - _8424;
            float _17282;
            if (_8431 > 1.0)
            {
                _17282 = ((fast::min(_8428, _335._m35) - fast::min(_8424, _335._m35)) + (_335._m37 * (exp((-fast::max(fast::max(_8424, _335._m35) - _335._m35, 0.0)) / _335._m37) - exp((-fast::max(fast::max(_8428, _335._m35) - _335._m35, 0.0)) / _335._m37)))) / _8431;
            }
            else
            {
                _17282 = exp((-fast::max((0.5 * (_8424 + _8428)) - _335._m35, 0.0)) / _335._m37);
            }
            float3 _3748 = mix(_3735.xyz, _335._m6.xyz, float3(_8393 * smoothstep(_335._m7.x, fast::max(_335._m7.y, _335._m7.x + 1.0), _3555 * mix(_17282, 1.0, _335._m36))));
            out.m_3539.x = _3748.x;
            out.m_3539.y = _3748.y;
            out.m_3539.z = _3748.z;
            float _17287;
            do
            {
                if (_335._m6.w <= 0.0)
                {
                    _17287 = 0.0;
                    break;
                }
                float _17283;
                do
                {
                    if (_335._m28.y <= 0.0)
                    {
                        _17283 = 0.0;
                        break;
                    }
                    _17283 = smoothstep(_335._m28.x, fast::max(_335._m28.y, _335._m28.x + 1.0), distance(_8468, _3545._m0));
                    break;
                } while(false);
                float _17286;
                do
                {
                    if (_335._m7.w <= 0.0)
                    {
                        _17286 = 0.0;
                        break;
                    }
                    float _17285;
                    _17285 = 0.0;
                    for (int _17284 = 0; _17284 < 16; )
                    {
                        float2 _8635 = mix(_8468.xy, _3545._m0.xy, float2((float(_17284) + 0.5) * 0.0625));
                        float2 _8646 = fast::min(_8635 - _335._m8.xy, _335._m8.zw - _8635);
                        _17285 += (1.0 - smoothstep(0.0, _335._m7.w, fast::min(_8646.x, _8646.y)));
                        _17284++;
                        continue;
                    }
                    _17286 = 1.0 - exp(-(((_17285 * 0.375) * distance(_8468.xy, _3545._m0.xy)) / _335._m7.w));
                    break;
                } while(false);
                _17287 = _335._m6.w * fast::max(_17283, _17286);
                break;
            } while(false);
            if (_17287 > 0.0)
            {
                float4 _3764 = out.m_3539;
                float3 _8686 = fast::normalize(_3545._m0 + _8467);
                float4 _8720 = _908.sample(_908Smplr, float3(-_8686.x, _8686.yz));
                float _8743 = fast::max(dot(_8686, _335._m31.xyz), 0.0);
                float _8747 = 1.0 - abs(_8686.z);
                float _17289;
                do
                {
                    if (_335._m7.z <= 0.0)
                    {
                        _17289 = 0.0;
                        break;
                    }
                    float3 _8802 = fast::normalize(_8686);
                    float _8804 = _8802.z;
                    float _17288;
                    if (_8804 > 0.0)
                    {
                        _17288 = fast::clamp((fast::max(_335._m35 - _8420, 0.0) + (_335._m37 * exp((-fast::max(fast::max(_8420, _335._m35) - _335._m35, 0.0)) / _335._m37))) / (_8804 * _335._m7.y), 0.0, 1.0);
                    }
                    else
                    {
                        _17288 = 1.0;
                    }
                    _17289 = (_8393 * (1.0 - smoothstep(0.0, _335._m7.z, _8804))) * mix(_17288, 1.0, _335._m36);
                    break;
                } while(false);
                float3 _3772 = mix(_3764.xyz, mix((_8720.xyz * _335._m30.xyz) + (_335._m33.xyz * ((((((_8743 * _8743) * _8743) * _8743) * _8747) * _8747) + (0.5 * powr(_8743, 64.0)))), _335._m6.xyz, float3(fast::max(_17289, _335._m6.w * _335._m30.w))), float3(_17287));
                out.m_3539.x = _3772.x;
                out.m_3539.y = _3772.y;
                out.m_3539.z = _3772.z;
            }
        }
        else
        {
            float4 _16283;
            if ((_1038._m13 & 33554432) == 33554432)
            {
                float3 _8934 = transpose(float3x3(_335._m2[0].xyz, _335._m2[1].xyz, _335._m2[2].xyz)) * _335._m2[3].xyz;
                float3 _8935 = -_8934;
                float3 _8890 = fast::normalize(_3545._m0 + _8934);
                float3 _8895 = faceforward(fast::normalize(_3545._m1), _8890, _3545._m1);
                float _8900 = fast::clamp(1.0 + dot(_8895, _8890), 0.0, 1.0);
                float3 _8903 = reflect(_8890, _8895);
                float4 _8951 = _908.sample(_908Smplr, float3(-_8903.x, _8903.yz));
                float _8974 = fast::max(dot(_8903, _335._m31.xyz), 0.0);
                float _8978 = 1.0 - abs(_8903.z);
                float _16282;
                do
                {
                    if (_335._m7.z <= 0.0)
                    {
                        _16282 = 0.0;
                        break;
                    }
                    float3 _9033 = fast::normalize(_8903);
                    float _9035 = _9033.z;
                    float _16281;
                    if (_9035 > 0.0)
                    {
                        float _9039 = _8935.z;
                        _16281 = fast::clamp((fast::max(_335._m35 - _9039, 0.0) + (_335._m37 * exp((-fast::max(fast::max(_9039, _335._m35) - _335._m35, 0.0)) / _335._m37))) / (_9035 * _335._m7.y), 0.0, 1.0);
                    }
                    else
                    {
                        _16281 = 1.0;
                    }
                    _16282 = ((_335._m6.w * _335._m34) * (1.0 - smoothstep(0.0, _335._m7.z, _9035))) * mix(_16281, 1.0, _335._m36);
                    break;
                } while(false);
                float3 _8962 = mix((_8951.xyz * _335._m30.xyz) + (_335._m33.xyz * ((((((_8974 * _8974) * _8974) * _8974) * _8978) * _8978) + (0.5 * powr(_8974, 64.0)))), _335._m6.xyz, float3(fast::max(_16282, _335._m6.w * _335._m30.w)));
                _16283 = float4(_8962, mix(0.07999999821186065673828125, 1.0, (((_8900 * _8900) * _8900) * _8900) * _8900)) * _3545._m8;
            }
            else
            {
                float4 _16280;
                do
                {
                    if ((_1038._m13 & 2048) == 2048)
                    {
                        _16280 = mix(_1144.sample(_1144Smplr, _3545._m6), _1148.sample(_1148Smplr, _3545._m6), float4(_1038._m20));
                        break;
                    }
                    _16280 = _1144.sample(_1144Smplr, _3545._m6);
                    break;
                } while(false);
                _16283 = _16280 * _3545._m8;
            }
            float4 _16286;
            if (_335._m26 == 2)
            {
                float3 _16284;
                do
                {
                    int3 _9197 = clamp(int3(floor(((_3545._m0 - _335._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_335._m5._m3.xyz) - int3(1));
                    int _9224 = (((((_9197.z * int(_335._m5._m3.y)) + _9197.y) * int(_335._m5._m3.x)) + _9197.x) * 2) + 1;
                    if (_1357._m0[_9224] < 3)
                    {
                        _16284 = float3(0.0, 0.20000000298023223876953125, 1.0);
                        break;
                    }
                    else
                    {
                        if (_1357._m0[_9224] < 6)
                        {
                            _16284 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                            break;
                        }
                        else
                        {
                            if (_1357._m0[_9224] < 9)
                            {
                                _16284 = float3(1.0, 0.60000002384185791015625, 0.0);
                                break;
                            }
                        }
                    }
                    _16284 = float3(1.0, 0.100000001490116119384765625, 0.0);
                    break;
                } while(false);
                float3 _9146 = _16284 * (0.5 + dot(_16283.xyz, float3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625)));
                float4 _15985 = _16283;
                _15985.x = _9146.x;
                _15985.y = _9146.y;
                _15985.z = _9146.z;
                _16286 = _15985;
            }
            else
            {
                _16286 = _16283;
            }
            out.m_3539 = _16286;
            if ((_1038._m13 & 65536) == 65536)
            {
                float _9261 = fast::clamp((_3555 - _335._m17) * 0.0078125, 0.0, 1.0);
                float3 _16478;
                float3 _16479;
                float3 _16484;
                if (_9261 < 1.0)
                {
                    float4 _16406;
                    float3 _16407;
                    if ((_1038._m13 & 131072) == 131072)
                    {
                        float _9338 = powr(1.0 + _1038._m10, 4.0);
                        _16407 = fast::normalize(_3545._m3);
                        _16406 = float4(_16286.xyz * powr(8.0 / (_9338 + 2.0), 0.4545454680919647216796875), _9338);
                    }
                    else
                    {
                        float3 _9400 = float3(_3545._m6, 1.0);
                        float3 _9411 = float3(_1038._m9, _1038._m9, 1.0);
                        float3 _9434 = float3(_3545._m6, 2.0);
                        float4 _9435 = _1013.sample(_1013Smplr, _9434.xy, uint(rint(_9434.z)));
                        float2 _9456;
                        _9456.x = _1013.calculate_clamped_lod(_1013Smplr, _3545._m6);
                        _9456.y = _1013.calculate_unclamped_lod(_1013Smplr, _3545._m6);
                        float _9478 = powr(1.0 + (_1038._m10 * _9435.w), 4.0);
                        _16407 = fast::normalize(float3x3(_3545._m4, _3545._m5, _3545._m3) * (((_1013.sample(_1013Smplr, _9400.xy, uint(rint(_9400.z))).xyz * 2.0) - float3(1.0)) * _9411));
                        _16406 = float4(_9435.xyz, _9478 * fast::min(1.0 / (1.0 + (_9478 * ((1.0 / fast::clamp(length(((_1013.sample(_1013Smplr, _9400.xy, uint(rint(_9400.z)), level(0.0)).xyz * 2.0) - float3(1.0)) * _9411), 0.0, 1.0)) - 1.0))), 1.0 / (1.0 + (_9478 * ((1.0 / fast::clamp(length(((_1013.sample(_1013Smplr, _9400.xy, uint(rint(_9400.z)), level(fast::max(1.0, _9456.x))).xyz * 2.0) - float3(1.0)) * _9411), 0.0, 1.0)) - 1.0)))));
                    }
                    float3 _9534 = powr(fast::max(_16406.xyz, float3(0.0)), float3(2.2000000476837158203125));
                    float _9387 = _9534.x;
                    float4 _15992;
                    _15992.x = _9387;
                    float _9389 = _9534.y;
                    _15992.y = _9389;
                    float _9391 = _9534.z;
                    _15992.z = _9391;
                    float _9542 = fract(sin(dot(_3545._m0, float3(12.98980045318603515625, 78.233001708984375, 45.16400146484375))) * 43758.546875) * 6.28318500518798828125;
                    float _9273 = sin(_9542);
                    float _9275 = cos(_9542);
                    float3 _9657 = fast::normalize(_3545._m1);
                    float _9678 = 0.5 * _9657.z;
                    float4 _9716 = _1446.sample(_1446Smplr, _3545._m7);
                    float4 _9723 = _1446.sample(_1446Smplr, _3545._m7);
                    float _9688 = fast::max(0.25, _9716.y) * (1.0 - (_9723.x * _335._m16));
                    float3 _16409;
                    _16409 = float3(0.0);
                    for (int _16408 = 0; _16408 < _335._m27; )
                    {
                        float3 _9776 = (_335._m29[_16408]._m1.xyz * _335._m29[_16408]._m1.w) * _335._m13;
                        _16409 += (powr(fast::max(mix(float3(dot(_9776, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _9776, float3(_335._m14)), float3(0.0)), float3(2.2000000476837158203125)) * fast::max(_335._m29[_16408]._m0.z, 0.0));
                        _16408++;
                        continue;
                    }
                    float3 _9711 = (powr(fast::max((powr(float3(2.0) + _908.sample(_908Smplr, _9657, level(6.0)).xyz, float3(2.0)) * float3(_335._m12)) * _9688, float3(0.0)), float3(2.2000000476837158203125)) * mix(0.5, 1.0, 0.5 + _9678)) + (((_16409 * float3(0.1500000059604644775390625, 0.1599999964237213134765625, 0.0900000035762786865234375)) * powr(fast::max(float3(_9688), float3(0.0)), float3(2.2000000476837158203125))) * (0.5 - _9678));
                    float3 _16421;
                    float3 _16424;
                    if (_335._m23 == 0)
                    {
                        int3 _9817 = clamp(int3(floor(((_3545._m0 - _335._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_335._m5._m3.xyz) - int3(1));
                        int _9838 = ((((_9817.z * int(_335._m5._m3.y)) + _9817.y) * int(_335._m5._m3.x)) + _9817.x) * 2;
                        int _9844 = _9838 + 1;
                        float3 _16422;
                        float3 _16425;
                        _16425 = float3(0.0);
                        _16422 = float3(0.0);
                        float3 _17043;
                        float3 _17044;
                        for (int _16410 = 0; _16410 < _1357._m0[_9844]; _16425 = _17044, _16422 = _17043, _16410++)
                        {
                            int _9587 = _1357._m0[_9838] + _16410;
                            do
                            {
                                float3 _9881 = _2922._m1[_1374._m0[_9587]]._m0.xyz - _3545._m0;
                                float _9890 = fast::clamp(1.0 - (length(_9881) / _2922._m1[_1374._m0[_9587]]._m0.w), 0.0, 1.0);
                                if (_9890 <= 0.0)
                                {
                                    _17044 = _16425;
                                    _17043 = _16422;
                                    break;
                                }
                                float3 _9904 = fast::normalize(_335._m2 * float4(_9881, 0.0)).xyz;
                                float _9919 = dot(_9904, _16407);
                                float _16891;
                                if ((((_1038._m7 & 112) != int(0u)) || ((_1038._m7 & 8) != int(0u))) || (_1038._m13 != 0))
                                {
                                    _16891 = abs(_9919);
                                }
                                else
                                {
                                    _16891 = fast::max(0.0, _9919);
                                }
                                if ((_9890 * _16891) <= 0.0)
                                {
                                    _17044 = _16425;
                                    _17043 = _16422;
                                    break;
                                }
                                float3 _9991 = (_2922._m1[_1374._m0[_9587]]._m1.xyz * _2922._m1[_1374._m0[_9587]]._m1.w) * _335._m13;
                                float3 _10004 = powr(fast::max(mix(float3(dot(_9991, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _9991, float3(_335._m14)) * _9890, float3(0.0)), float3(2.2000000476837158203125));
                                float _16949;
                                do
                                {
                                    if (_2922._m1[_1374._m0[_9587]]._m2.x < 0.0)
                                    {
                                        _16949 = 1.0;
                                        break;
                                    }
                                    float2 _10067 = float2(int2(_2170.get_width(), _2170.get_height()));
                                    float2 _10074 = _2922._m1[_1374._m0[_9587]]._m2 / _10067;
                                    float3 _10084 = _3545._m0 - _2922._m1[_1374._m0[_9587]]._m0.xyz;
                                    float _10096 = ((_2922._m1[_1374._m0[_9587]]._m0.w * 3.0) * (length(_10084) / _2922._m1[_1374._m0[_9587]]._m0.w)) * 0.004999999888241291046142578125;
                                    float3 _10118 = (_3545._m0 + ((_3545._m1 * _10096) * (1.0 - fast::max(dot(_3545._m1, fast::normalize(-_10084)), 0.0)))) - _2922._m1[_1374._m0[_9587]]._m0.xyz;
                                    float _10124 = length(_10118) / _2922._m1[_1374._m0[_9587]]._m0.w;
                                    float3 _10255 = abs(_10118);
                                    float _10257 = _10255.x;
                                    float _10259 = _10255.y;
                                    bool _10260 = _10257 >= _10259;
                                    bool _10268;
                                    if (_10260)
                                    {
                                        _10268 = _10257 >= _10255.z;
                                    }
                                    else
                                    {
                                        _10268 = _10260;
                                    }
                                    int _16894;
                                    if (_10268)
                                    {
                                        _16894 = (_10118.x > 0.0) ? 0 : 1;
                                    }
                                    else
                                    {
                                        bool _10294 = _10259 >= _10257;
                                        bool _10302;
                                        if (_10294)
                                        {
                                            _10302 = _10259 >= _10255.z;
                                        }
                                        else
                                        {
                                            _10302 = _10294;
                                        }
                                        int _16896;
                                        if (_10302)
                                        {
                                            _16896 = (_10118.y > 0.0) ? 2 : 3;
                                        }
                                        else
                                        {
                                            _16896 = (_10118.z > 0.0) ? 4 : 5;
                                        }
                                        _16894 = _16896;
                                    }
                                    float3 _16899;
                                    float3 _16904;
                                    if (_16894 == 0)
                                    {
                                        _16904 = float3(0.0, -1.0, 0.0);
                                        _16899 = float3(0.0, 0.0, -1.0);
                                    }
                                    else
                                    {
                                        float3 _16900;
                                        float3 _16905;
                                        if (_16894 == 1)
                                        {
                                            _16905 = float3(0.0, -1.0, 0.0);
                                            _16900 = float3(0.0, 0.0, 1.0);
                                        }
                                        else
                                        {
                                            float3 _16901;
                                            float3 _16906;
                                            if (_16894 == 2)
                                            {
                                                _16906 = float3(0.0, 0.0, 1.0);
                                                _16901 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                bool _10366 = _16894 == 3;
                                                float3 _16902;
                                                if (_10366)
                                                {
                                                    _16902 = float3(1.0, 0.0, 0.0);
                                                }
                                                else
                                                {
                                                    _16902 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_16894 == 4));
                                                }
                                                _16906 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_10366));
                                                _16901 = _16902;
                                            }
                                            _16905 = _16906;
                                            _16900 = _16901;
                                        }
                                        _16904 = _16905;
                                        _16899 = _16900;
                                    }
                                    float2 _10136 = float2(0.5) / _10067;
                                    float2 _10139 = _10074 + _10136;
                                    float2 _10145 = (_10074 + float2(0.03125)) - _10136;
                                    float _10152 = _9890 * fast::clamp(1.0 - (_3555 * 0.00048828125), 0.0, 1.0);
                                    int _16909;
                                    if (_10152 > 0.300000011920928955078125)
                                    {
                                        _16909 = 1;
                                    }
                                    else
                                    {
                                        _16909 = (_10152 > 0.100000001490116119384765625) ? 2 : 4;
                                    }
                                    int _10165 = max(1, (_335._m18 / _16909));
                                    float _16911;
                                    _16911 = 0.0;
                                    float _10239;
                                    for (int _16910 = 0; _16910 < _10165; _16911 = _10239, _16910++)
                                    {
                                        float3 _10211 = _10118 + (((_16899 * ((_9275 * _2437[_16910].x) - (_9273 * _2437[_16910].y))) - (_16904 * ((_9273 * _2437[_16910].x) + (_9275 * _2437[_16910].y)))) * _10096);
                                        float3 _10383 = abs(_10211);
                                        float _10385 = _10383.x;
                                        float _10387 = _10383.y;
                                        bool _10388 = _10385 >= _10387;
                                        bool _10396;
                                        if (_10388)
                                        {
                                            _10396 = _10385 >= _10383.z;
                                        }
                                        else
                                        {
                                            _10396 = _10388;
                                        }
                                        float _16912;
                                        float _16917;
                                        float _16922;
                                        int _16927;
                                        if (_10396)
                                        {
                                            bool _10402 = _10211.x > 0.0;
                                            float _16913;
                                            if (_10402)
                                            {
                                                _16913 = -_10211.z;
                                            }
                                            else
                                            {
                                                _16913 = _10211.z;
                                            }
                                            _16927 = _10402 ? 0 : 1;
                                            _16922 = _10385;
                                            _16917 = -_10211.y;
                                            _16912 = _16913;
                                        }
                                        else
                                        {
                                            bool _10422 = _10387 >= _10385;
                                            bool _10430;
                                            if (_10422)
                                            {
                                                _10430 = _10387 >= _10383.z;
                                            }
                                            else
                                            {
                                                _10430 = _10422;
                                            }
                                            float _16914;
                                            float _16919;
                                            float _16924;
                                            int _16929;
                                            if (_10430)
                                            {
                                                bool _10436 = _10211.y > 0.0;
                                                float _16920;
                                                if (_10436)
                                                {
                                                    _16920 = _10211.z;
                                                }
                                                else
                                                {
                                                    _16920 = -_10211.z;
                                                }
                                                _16929 = _10436 ? 2 : 3;
                                                _16924 = _10387;
                                                _16919 = _16920;
                                                _16914 = _10211.x;
                                            }
                                            else
                                            {
                                                bool _10454 = _10211.z > 0.0;
                                                float _16916;
                                                if (_10454)
                                                {
                                                    _16916 = _10211.x;
                                                }
                                                else
                                                {
                                                    _16916 = -_10211.x;
                                                }
                                                _16929 = _10454 ? 4 : 5;
                                                _16924 = _10383.z;
                                                _16919 = -_10211.y;
                                                _16914 = _16916;
                                            }
                                            _16927 = _16929;
                                            _16922 = _16924;
                                            _16917 = _16919;
                                            _16912 = _16914;
                                        }
                                        float2 _10479 = (float2(_16912, _16917) / float2(2.0 * _16922)) + float2(0.5);
                                        _10479.y = 1.0 - _10479.y;
                                        float3 _10235 = float3(fast::clamp(_10074 + (_10479 * float2(0.03125)), _10139, _10145), _10124);
                                        float _16932;
                                        do
                                        {
                                            if (_16927 == 0)
                                            {
                                                _16932 = _2170.sample_compare(_2170Smplr, _10235.xy, _10124);
                                                break;
                                            }
                                            else
                                            {
                                                if (_16927 == 1)
                                                {
                                                    _16932 = _2181.sample_compare(_2181Smplr, _10235.xy, _10124);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_16927 == 2)
                                                    {
                                                        _16932 = _2192.sample_compare(_2192Smplr, _10235.xy, _10124);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_16927 == 3)
                                                        {
                                                            _16932 = _2203.sample_compare(_2203Smplr, _10235.xy, _10124);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            if (_16927 == 4)
                                                            {
                                                                _16932 = _2214.sample_compare(_2214Smplr, _10235.xy, _10124);
                                                                break;
                                                            }
                                                            else
                                                            {
                                                                _16932 = _2221.sample_compare(_2221Smplr, _10235.xy, _10124);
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
                                        _10239 = _16911 + _16932;
                                    }
                                    _16949 = _16911 / float(_10165);
                                    break;
                                } while(false);
                                if (_16949 <= 0.0)
                                {
                                    _17044 = _16425;
                                    _17043 = _16422;
                                    break;
                                }
                                float _10554 = fast::max(0.0, _9919);
                                float3 _10559 = fast::normalize(_9904 + _3550);
                                float _10572 = fast::max(0.0, dot(_3550, _16407));
                                float _10574 = _16406.w + 2.0;
                                float _10575 = 2.0 / _10574;
                                float _10581 = 1.0 - _10575;
                                float _10634 = 1.0 - fast::clamp(fast::max(0.0, dot(_10559, _3550)), 0.0, 1.0);
                                float _10637 = _10634 * _10634;
                                _17044 = _16425 + ((_10004 * _16891) * _16949);
                                _17043 = _16422 + (((_10004 * _16949) * (_15992.xyz + (fast::max(float3(0.0), float3(fast::clamp(50.0 * fast::max(_9387, fast::max(_9389, _9391)), 0.0, 1.0)) - _15992.xyz) * ((_10637 * _10637) * _10634)))) * ((((_10574 * 0.5) * powr(fast::max(0.0, dot(_10559, _16407)), _16406.w)) * (0.5 / fast::max((_10572 * sqrt(((_10554 * _10554) * _10581) + _10575)) + (_10554 * sqrt(((_10572 * _10572) * _10581) + _10575)), 9.9999997473787516355514526367188e-05))) * _10554));
                                break;
                            } while(false);
                        }
                        _16424 = _16425;
                        _16421 = _16422;
                    }
                    else
                    {
                        _16424 = float3(0.0);
                        _16421 = float3(0.0);
                    }
                    float3 _16420;
                    float3 _16423;
                    _16423 = _16424;
                    _16420 = _16421;
                    spvUnsafeArray<uint4, 4> _9555;
                    float3 _17791;
                    float3 _17792;
                    for (int _16411 = 0; _16411 < _2952._m0; _16423 = _17792, _16420 = _17791, _16411++)
                    {
                        _9555[0] = _2959._m0[0u];
                        _9555[1] = _2959._m0[1u];
                        _9555[2] = _2959._m0[2u];
                        _9555[3] = _2959._m0[3u];
                        if ((_9555[_16411 >> 7][(_16411 >> 5) & 3] & (1u << uint(_16411 & 31))) != 0u)
                        {
                            float3 _16863;
                            float3 _16864;
                            do
                            {
                                float3 _10703 = _2952._m1[_16411]._m0.xyz - _3545._m0;
                                float _10712 = fast::clamp(1.0 - (length(_10703) / _2952._m1[_16411]._m0.w), 0.0, 1.0);
                                if (_10712 <= 0.0)
                                {
                                    _16864 = _16423;
                                    _16863 = _16420;
                                    break;
                                }
                                float3 _10726 = fast::normalize(_335._m2 * float4(_10703, 0.0)).xyz;
                                float _10741 = dot(_10726, _16407);
                                float _16711;
                                if ((((_1038._m7 & 112) != int(0u)) || ((_1038._m7 & 8) != int(0u))) || (_1038._m13 != 0))
                                {
                                    _16711 = abs(_10741);
                                }
                                else
                                {
                                    _16711 = fast::max(0.0, _10741);
                                }
                                if ((_10712 * _16711) <= 0.0)
                                {
                                    _16864 = _16423;
                                    _16863 = _16420;
                                    break;
                                }
                                float3 _10813 = (_2952._m1[_16411]._m1.xyz * _2952._m1[_16411]._m1.w) * _335._m13;
                                float3 _10826 = powr(fast::max(mix(float3(dot(_10813, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _10813, float3(_335._m14)) * _10712, float3(0.0)), float3(2.2000000476837158203125));
                                float _16769;
                                do
                                {
                                    if (_2952._m1[_16411]._m2.x < 0.0)
                                    {
                                        _16769 = 1.0;
                                        break;
                                    }
                                    float2 _10889 = float2(int2(_2170.get_width(), _2170.get_height()));
                                    float2 _10896 = _2952._m1[_16411]._m2 / _10889;
                                    float3 _10906 = _3545._m0 - _2952._m1[_16411]._m0.xyz;
                                    float _10918 = ((_2952._m1[_16411]._m0.w * 3.0) * (length(_10906) / _2952._m1[_16411]._m0.w)) * 0.004999999888241291046142578125;
                                    float3 _10940 = (_3545._m0 + ((_3545._m1 * _10918) * (1.0 - fast::max(dot(_3545._m1, fast::normalize(-_10906)), 0.0)))) - _2952._m1[_16411]._m0.xyz;
                                    float _10946 = length(_10940) / _2952._m1[_16411]._m0.w;
                                    float3 _11077 = abs(_10940);
                                    float _11079 = _11077.x;
                                    float _11081 = _11077.y;
                                    bool _11082 = _11079 >= _11081;
                                    bool _11090;
                                    if (_11082)
                                    {
                                        _11090 = _11079 >= _11077.z;
                                    }
                                    else
                                    {
                                        _11090 = _11082;
                                    }
                                    int _16714;
                                    if (_11090)
                                    {
                                        _16714 = (_10940.x > 0.0) ? 0 : 1;
                                    }
                                    else
                                    {
                                        bool _11116 = _11081 >= _11079;
                                        bool _11124;
                                        if (_11116)
                                        {
                                            _11124 = _11081 >= _11077.z;
                                        }
                                        else
                                        {
                                            _11124 = _11116;
                                        }
                                        int _16716;
                                        if (_11124)
                                        {
                                            _16716 = (_10940.y > 0.0) ? 2 : 3;
                                        }
                                        else
                                        {
                                            _16716 = (_10940.z > 0.0) ? 4 : 5;
                                        }
                                        _16714 = _16716;
                                    }
                                    float3 _16719;
                                    float3 _16724;
                                    if (_16714 == 0)
                                    {
                                        _16724 = float3(0.0, -1.0, 0.0);
                                        _16719 = float3(0.0, 0.0, -1.0);
                                    }
                                    else
                                    {
                                        float3 _16720;
                                        float3 _16725;
                                        if (_16714 == 1)
                                        {
                                            _16725 = float3(0.0, -1.0, 0.0);
                                            _16720 = float3(0.0, 0.0, 1.0);
                                        }
                                        else
                                        {
                                            float3 _16721;
                                            float3 _16726;
                                            if (_16714 == 2)
                                            {
                                                _16726 = float3(0.0, 0.0, 1.0);
                                                _16721 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                bool _11188 = _16714 == 3;
                                                float3 _16722;
                                                if (_11188)
                                                {
                                                    _16722 = float3(1.0, 0.0, 0.0);
                                                }
                                                else
                                                {
                                                    _16722 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_16714 == 4));
                                                }
                                                _16726 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_11188));
                                                _16721 = _16722;
                                            }
                                            _16725 = _16726;
                                            _16720 = _16721;
                                        }
                                        _16724 = _16725;
                                        _16719 = _16720;
                                    }
                                    float2 _10958 = float2(0.5) / _10889;
                                    float2 _10961 = _10896 + _10958;
                                    float2 _10967 = (_10896 + float2(0.03125)) - _10958;
                                    float _10974 = _10712 * fast::clamp(1.0 - (_3555 * 0.00048828125), 0.0, 1.0);
                                    int _16729;
                                    if (_10974 > 0.300000011920928955078125)
                                    {
                                        _16729 = 1;
                                    }
                                    else
                                    {
                                        _16729 = (_10974 > 0.100000001490116119384765625) ? 2 : 4;
                                    }
                                    int _10987 = max(1, (_335._m18 / _16729));
                                    float _16731;
                                    _16731 = 0.0;
                                    float _11061;
                                    for (int _16730 = 0; _16730 < _10987; _16731 = _11061, _16730++)
                                    {
                                        float3 _11033 = _10940 + (((_16719 * ((_9275 * _2437[_16730].x) - (_9273 * _2437[_16730].y))) - (_16724 * ((_9273 * _2437[_16730].x) + (_9275 * _2437[_16730].y)))) * _10918);
                                        float3 _11205 = abs(_11033);
                                        float _11207 = _11205.x;
                                        float _11209 = _11205.y;
                                        bool _11210 = _11207 >= _11209;
                                        bool _11218;
                                        if (_11210)
                                        {
                                            _11218 = _11207 >= _11205.z;
                                        }
                                        else
                                        {
                                            _11218 = _11210;
                                        }
                                        float _16732;
                                        float _16737;
                                        float _16742;
                                        int _16747;
                                        if (_11218)
                                        {
                                            bool _11224 = _11033.x > 0.0;
                                            float _16733;
                                            if (_11224)
                                            {
                                                _16733 = -_11033.z;
                                            }
                                            else
                                            {
                                                _16733 = _11033.z;
                                            }
                                            _16747 = _11224 ? 0 : 1;
                                            _16742 = _11207;
                                            _16737 = -_11033.y;
                                            _16732 = _16733;
                                        }
                                        else
                                        {
                                            bool _11244 = _11209 >= _11207;
                                            bool _11252;
                                            if (_11244)
                                            {
                                                _11252 = _11209 >= _11205.z;
                                            }
                                            else
                                            {
                                                _11252 = _11244;
                                            }
                                            float _16734;
                                            float _16739;
                                            float _16744;
                                            int _16749;
                                            if (_11252)
                                            {
                                                bool _11258 = _11033.y > 0.0;
                                                float _16740;
                                                if (_11258)
                                                {
                                                    _16740 = _11033.z;
                                                }
                                                else
                                                {
                                                    _16740 = -_11033.z;
                                                }
                                                _16749 = _11258 ? 2 : 3;
                                                _16744 = _11209;
                                                _16739 = _16740;
                                                _16734 = _11033.x;
                                            }
                                            else
                                            {
                                                bool _11276 = _11033.z > 0.0;
                                                float _16736;
                                                if (_11276)
                                                {
                                                    _16736 = _11033.x;
                                                }
                                                else
                                                {
                                                    _16736 = -_11033.x;
                                                }
                                                _16749 = _11276 ? 4 : 5;
                                                _16744 = _11205.z;
                                                _16739 = -_11033.y;
                                                _16734 = _16736;
                                            }
                                            _16747 = _16749;
                                            _16742 = _16744;
                                            _16737 = _16739;
                                            _16732 = _16734;
                                        }
                                        float2 _11301 = (float2(_16732, _16737) / float2(2.0 * _16742)) + float2(0.5);
                                        _11301.y = 1.0 - _11301.y;
                                        float3 _11057 = float3(fast::clamp(_10896 + (_11301 * float2(0.03125)), _10961, _10967), _10946);
                                        float _16752;
                                        do
                                        {
                                            if (_16747 == 0)
                                            {
                                                _16752 = _2170.sample_compare(_2170Smplr, _11057.xy, _10946);
                                                break;
                                            }
                                            else
                                            {
                                                if (_16747 == 1)
                                                {
                                                    _16752 = _2181.sample_compare(_2181Smplr, _11057.xy, _10946);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_16747 == 2)
                                                    {
                                                        _16752 = _2192.sample_compare(_2192Smplr, _11057.xy, _10946);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_16747 == 3)
                                                        {
                                                            _16752 = _2203.sample_compare(_2203Smplr, _11057.xy, _10946);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            if (_16747 == 4)
                                                            {
                                                                _16752 = _2214.sample_compare(_2214Smplr, _11057.xy, _10946);
                                                                break;
                                                            }
                                                            else
                                                            {
                                                                _16752 = _2221.sample_compare(_2221Smplr, _11057.xy, _10946);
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
                                        _11061 = _16731 + _16752;
                                    }
                                    _16769 = _16731 / float(_10987);
                                    break;
                                } while(false);
                                if (_16769 <= 0.0)
                                {
                                    _16864 = _16423;
                                    _16863 = _16420;
                                    break;
                                }
                                float _11376 = fast::max(0.0, _10741);
                                float3 _11381 = fast::normalize(_10726 + _3550);
                                float _11394 = fast::max(0.0, dot(_3550, _16407));
                                float _11396 = _16406.w + 2.0;
                                float _11397 = 2.0 / _11396;
                                float _11403 = 1.0 - _11397;
                                float _11456 = 1.0 - fast::clamp(fast::max(0.0, dot(_11381, _3550)), 0.0, 1.0);
                                float _11459 = _11456 * _11456;
                                _16864 = _16423 + ((_10826 * _16711) * _16769);
                                _16863 = _16420 + (((_10826 * _16769) * (_15992.xyz + (fast::max(float3(0.0), float3(fast::clamp(50.0 * fast::max(_9387, fast::max(_9389, _9391)), 0.0, 1.0)) - _15992.xyz) * ((_11459 * _11459) * _11456)))) * ((((_11396 * 0.5) * powr(fast::max(0.0, dot(_11381, _16407)), _16406.w)) * (0.5 / fast::max((_11394 * sqrt(((_11376 * _11376) * _11403) + _11397)) + (_11376 * sqrt(((_11394 * _11394) * _11403) + _11397)), 9.9999997473787516355514526367188e-05))) * _11376));
                                break;
                            } while(false);
                            _17792 = _16864;
                            _17791 = _16863;
                        }
                        else
                        {
                            _17792 = _16423;
                            _17791 = _16420;
                        }
                    }
                    float3 _16474;
                    do
                    {
                        float4 _11575 = _1431.sample(_1431Smplr, _3545._m7);
                        float3 _11583 = ((_11575.xyz * 2.0) - float3(1.0)) * _335._m15;
                        float _11501 = length(_11583);
                        if (_11501 == 0.0)
                        {
                            _16474 = _16423;
                            break;
                        }
                        float _11527 = _11501 * ((dot(_3545._m3, fast::normalize(float3x3(_335._m2[0].xyz, _335._m2[1].xyz, _335._m2[2].xyz) * _11583)) < (-0.25)) ? 0.25 : 1.0);
                        if (_11527 == 0.0)
                        {
                            _16474 = _16423;
                            break;
                        }
                        float3 _11543 = (_3545._m0 * 0.0500000007450580596923828125) + float3(float(_335._m11) * 0.0005000000237487256526947021484375);
                        float3 _11598 = floor(_11543);
                        float3 _11601 = _11543 - _11598;
                        float3 _11609 = (_11601 * _11601) * (float3(3.0) - (_11601 * 2.0));
                        float3 _11683 = fract(_11598 * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11692 = _11683 + float3(dot(_11683, _11683.yxz + float3(19.1900005340576171875)));
                        float _11694 = _11692.x;
                        float _11696 = _11692.y;
                        float _11699 = _11692.z;
                        float3 _11726 = fract((_11598 + float3(1.0, 0.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11735 = _11726 + float3(dot(_11726, _11726.yxz + float3(19.1900005340576171875)));
                        float _11737 = _11735.x;
                        float _11739 = _11735.y;
                        float _11742 = _11735.z;
                        float _11623 = _11609.x;
                        float3 _11769 = fract((_11598 + float3(0.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11778 = _11769 + float3(dot(_11769, _11769.yxz + float3(19.1900005340576171875)));
                        float _11780 = _11778.x;
                        float _11782 = _11778.y;
                        float _11785 = _11778.z;
                        float3 _11812 = fract((_11598 + float3(1.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11821 = _11812 + float3(dot(_11812, _11812.yxz + float3(19.1900005340576171875)));
                        float _11823 = _11821.x;
                        float _11825 = _11821.y;
                        float _11828 = _11821.z;
                        float _11641 = _11609.z;
                        float3 _11855 = fract((_11598 + float3(0.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11864 = _11855 + float3(dot(_11855, _11855.yxz + float3(19.1900005340576171875)));
                        float _11866 = _11864.x;
                        float _11868 = _11864.y;
                        float _11871 = _11864.z;
                        float3 _11898 = fract((_11598 + float3(1.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11907 = _11898 + float3(dot(_11898, _11898.yxz + float3(19.1900005340576171875)));
                        float _11909 = _11907.x;
                        float _11911 = _11907.y;
                        float _11914 = _11907.z;
                        float3 _11941 = fract((_11598 + float3(0.0, 1.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11950 = _11941 + float3(dot(_11941, _11941.yxz + float3(19.1900005340576171875)));
                        float _11952 = _11950.x;
                        float _11954 = _11950.y;
                        float _11957 = _11950.z;
                        float3 _11984 = fract((_11598 + float3(1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11993 = _11984 + float3(dot(_11984, _11984.yxz + float3(19.1900005340576171875)));
                        float _11995 = _11993.x;
                        float _11997 = _11993.y;
                        float _12000 = _11993.z;
                        float _11678 = mix(mix(mix(dot(_11601, float3(-1.0) + (fract(float3((_11694 + _11696) * _11699, (_11694 + _11699) * _11696, (_11696 + _11699) * _11694)) * 2.0)), dot(_11601 - float3(1.0, 0.0, 0.0), float3(-1.0) + (fract(float3((_11737 + _11739) * _11742, (_11737 + _11742) * _11739, (_11739 + _11742) * _11737)) * 2.0)), _11623), mix(dot(_11601 - float3(0.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_11780 + _11782) * _11785, (_11780 + _11785) * _11782, (_11782 + _11785) * _11780)) * 2.0)), dot(_11601 - float3(1.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_11823 + _11825) * _11828, (_11823 + _11828) * _11825, (_11825 + _11828) * _11823)) * 2.0)), _11623), _11641), mix(mix(dot(_11601 - float3(0.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_11866 + _11868) * _11871, (_11866 + _11871) * _11868, (_11868 + _11871) * _11866)) * 2.0)), dot(_11601 - float3(1.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_11909 + _11911) * _11914, (_11909 + _11914) * _11911, (_11911 + _11914) * _11909)) * 2.0)), _11623), mix(dot(_11601 - float3(0.0, 1.0, 1.0), float3(-1.0) + (fract(float3((_11952 + _11954) * _11957, (_11952 + _11957) * _11954, (_11954 + _11957) * _11952)) * 2.0)), dot(_11601 - float3(1.0), float3(-1.0) + (fract(float3((_11995 + _11997) * _12000, (_11995 + _12000) * _11997, (_11997 + _12000) * _11995)) * 2.0)), _11623), _11641), _11609.y);
                        _16474 = _16423 + fast::max(float3(0.0), ((_9711 + _16423) * _11527) * fast::clamp(powr(1.019999980926513671875 - abs(_11678), 5.0), 0.0, 1.0));
                        break;
                    } while(false);
                    bool _12045 = (_1038._m7 & 112) != int(0u);
                    bool _12049 = (_1038._m7 & 8) != int(0u);
                    bool _12052 = _1038._m13 != 0;
                    float3 _16476;
                    float3 _16477;
                    _16477 = _16474;
                    _16476 = _16420;
                    float3 _17805;
                    float3 _17806;
                    float _17951;
                    float _16624;
                    for (int _16475 = 0; _16475 < _335._m27; _16624 = _17951, _16477 = _17806, _16476 = _17805, _16475++)
                    {
                        float3 _12072 = fast::normalize(_335._m2 * float4(_335._m29[_16475]._m0.xyz, 0.0)).xyz;
                        float _12076 = dot(_12072, _16407);
                        float _16592;
                        if ((_12045 || _12049) || _12052)
                        {
                            _16592 = abs(_12076);
                        }
                        else
                        {
                            _16592 = fast::max(0.0, _12076);
                        }
                        if (_16592 <= 0.0)
                        {
                            _17951 = _16624;
                            _17806 = _16477;
                            _17805 = _16476;
                            continue;
                        }
                        float _16640;
                        if (_335._m29[_16475]._m5 > 0.0)
                        {
                            float _12191 = mix(1.0, _1625.sample(_1625Smplr, (((_3545._m0.xy + (_335._m41.xy * (_335._m41.z - _3545._m0.z))) - _335._m40.xy) * _335._m40.zw), level(0.0)).x, _335._m29[_16475]._m5 * fast::clamp(1.0 - ((_3545._m0.z - _335._m41.z) * _335._m41.w), 0.0, 1.0));
                            if (_12191 <= 0.0)
                            {
                                _17951 = _16624;
                                _17806 = _16477;
                                _17805 = _16476;
                                continue;
                            }
                            _16640 = _12191;
                        }
                        else
                        {
                            _16640 = 1.0;
                        }
                        float _16619;
                        do
                        {
                            if (_335._m29[_16475]._m3 == 0)
                            {
                                _16619 = 1.0;
                                break;
                            }
                            float2 _12243 = float2(1.0) / float2(int3(_1740.get_width(), _1740.get_height(), _1740.get_array_size()).xy);
                            bool _16611;
                            float _16620;
                            int _16595 = 0;
                            for (;;)
                            {
                                if (_16595 < _335._m29[_16475]._m3)
                                {
                                    int _12326 = _16595 / 4;
                                    int _12328 = spvSMod(_16595, 4);
                                    float4 _12344 = _335._m29[_16475]._m7[_16595] * float4(_3545._m0 + (_9657 * _335._m29[_16475]._m2[_12326][_12328]), 1.0);
                                    float _12347 = _12344.x * 0.5;
                                    float _12348 = _12347 + 0.5;
                                    float _12351 = _12344.y * 0.5;
                                    float _12352 = 0.5 - _12351;
                                    float _12354 = _12344.z;
                                    float3 _12355 = float3(_12348, _12352, _12354);
                                    float _12371 = _12243.x * 2.0;
                                    float _12372 = fast::min(fast::min(_12348, _12352), fast::min(0.5 - _12347, _12351 + 0.5)) - _12371;
                                    if ((isunordered(_12372, 0.0) || _12372 < 0.0))
                                    {
                                        _16595++;
                                        continue;
                                    }
                                    float _12420 = float(_335._m29[_16475]._m4 + _16595);
                                    int _16596;
                                    float _16597;
                                    _16597 = 0.0;
                                    _16596 = -1;
                                    float _16618;
                                    for (; _16596 <= 1; _16597 = _16618, _16596++)
                                    {
                                        _16618 = _16597;
                                        for (int _16616 = -1; _16616 <= 1; )
                                        {
                                            float4 _12447 = float4(_12355.xy + (float2(float(_16596), float(_16616)) * _12243), _12420, _12354);
                                            _16618 += _1740.sample_compare(_1740Smplr, _12447.xy, uint(rint(_12447.z)), _12354);
                                            _16616++;
                                            continue;
                                        }
                                    }
                                    float _12461 = _16597 * 0.111111111938953399658203125;
                                    int _12392 = _16595 + 1;
                                    bool _12398 = _335._m29[_16475]._m6 > 0.0;
                                    float _16598;
                                    if ((_12392 == _335._m29[_16475]._m3) && _12398)
                                    {
                                        _16598 = mix(1.0, _12461, fast::clamp(_12372 / _335._m29[_16475]._m6, 0.0, 1.0));
                                    }
                                    else
                                    {
                                        _16598 = _12461;
                                    }
                                    float _12268 = _12372 * 10.0;
                                    bool _12270 = _12268 < 1.0;
                                    bool _12277;
                                    if (_12270)
                                    {
                                        _12277 = _12392 < _335._m29[_16475]._m3;
                                    }
                                    else
                                    {
                                        _12277 = _12270;
                                    }
                                    float _16608;
                                    if (_12277)
                                    {
                                        float4 _12486 = _335._m29[_16475]._m7[_12392] * float4(_3545._m0 + (_9657 * _335._m29[_16475]._m2[_12392 / 4][spvSMod(_12392, 4)]), 1.0);
                                        float _12489 = _12486.x * 0.5;
                                        float _12490 = _12489 + 0.5;
                                        float _12493 = _12486.y * 0.5;
                                        float _12494 = 0.5 - _12493;
                                        float _12496 = _12486.z;
                                        float3 _12497 = float3(_12490, _12494, _12496);
                                        float _12514 = fast::min(fast::min(_12490, _12494), fast::min(0.5 - _12489, _12493 + 0.5)) - _12371;
                                        float _16609;
                                        if (_12514 >= 0.0)
                                        {
                                            float _12562 = float(_335._m29[_16475]._m4 + _12392);
                                            int _16603;
                                            float _16604;
                                            _16604 = 0.0;
                                            _16603 = -1;
                                            float _16615;
                                            for (; _16603 <= 1; _16604 = _16615, _16603++)
                                            {
                                                _16615 = _16604;
                                                for (int _16613 = -1; _16613 <= 1; )
                                                {
                                                    float4 _12589 = float4(_12497.xy + (float2(float(_16603), float(_16613)) * _12243), _12562, _12496);
                                                    _16615 += _1740.sample_compare(_1740Smplr, _12589.xy, uint(rint(_12589.z)), _12496);
                                                    _16613++;
                                                    continue;
                                                }
                                            }
                                            float _12603 = _16604 * 0.111111111938953399658203125;
                                            float _16605;
                                            if (((_16595 + 2) == _335._m29[_16475]._m3) && _12398)
                                            {
                                                _16605 = mix(1.0, _12603, fast::clamp(_12514 / _335._m29[_16475]._m6, 0.0, 1.0));
                                            }
                                            else
                                            {
                                                _16605 = _12603;
                                            }
                                            _16609 = mix(_16605, _16598, _12268);
                                        }
                                        else
                                        {
                                            float _16610;
                                            if (_12398)
                                            {
                                                _16610 = mix(1.0, _16598, _12268);
                                            }
                                            else
                                            {
                                                _16610 = _16598;
                                            }
                                            _16609 = _16610;
                                        }
                                        _16608 = _16609;
                                    }
                                    else
                                    {
                                        _16608 = _16598;
                                    }
                                    _16620 = _16608;
                                    _16611 = true;
                                    break;
                                }
                                else
                                {
                                    _16620 = _16624;
                                    _16611 = false;
                                    break;
                                }
                            }
                            if (_16611)
                            {
                                _16619 = _16620;
                                break;
                            }
                            _16619 = 1.0;
                            break;
                        } while(false);
                        float _12118 = _16640 * _16619;
                        if (_12118 <= 0.0)
                        {
                            _17951 = _16619;
                            _17806 = _16477;
                            _17805 = _16476;
                            continue;
                        }
                        float3 _12623 = (_335._m29[_16475]._m1.xyz * _335._m29[_16475]._m1.w) * _335._m13;
                        float3 _12636 = powr(fast::max(mix(float3(dot(_12623, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _12623, float3(_335._m14)), float3(0.0)), float3(2.2000000476837158203125));
                        float _12655 = fast::max(0.0, _12076);
                        float3 _12660 = fast::normalize(_12072 + _3550);
                        float _12673 = fast::max(0.0, dot(_3550, _16407));
                        float _12675 = _16406.w + 2.0;
                        float _12676 = 2.0 / _12675;
                        float _12682 = 1.0 - _12676;
                        float _12735 = 1.0 - fast::clamp(fast::max(0.0, dot(_12660, _3550)), 0.0, 1.0);
                        float _12738 = _12735 * _12735;
                        _17951 = _16619;
                        _17806 = _16477 + ((_12636 * _16592) * _12118);
                        _17805 = _16476 + (((_12636 * _12118) * (_15992.xyz + (fast::max(float3(0.0), float3(fast::clamp(50.0 * fast::max(_9387, fast::max(_9389, _9391)), 0.0, 1.0)) - _15992.xyz) * ((_12738 * _12738) * _12735)))) * ((((_12675 * 0.5) * powr(fast::max(0.0, dot(_12660, _16407)), _16406.w)) * (0.5 / fast::max((_12673 * sqrt(((_12655 * _12655) * _12682) + _12676)) + (_12655 * sqrt(((_12673 * _12673) * _12682) + _12676)), 9.9999997473787516355514526367188e-05))) * _12655));
                    }
                    _16484 = _16476;
                    _16479 = _16477;
                    _16478 = _9711;
                }
                else
                {
                    _16484 = float3(0.0);
                    _16479 = float3(0.0);
                    _16478 = float3(0.0);
                }
                float3 _16493;
                float3 _16494;
                float3 _16495;
                if (_9261 > 0.0)
                {
                    float3 _9299 = float3(_9261);
                    bool _12786;
                    if (_3565)
                    {
                        _12786 = (_1038._m7 & 120) == 0;
                    }
                    else
                    {
                        _12786 = _3565;
                    }
                    float3 _12789 = fast::normalize(_3545._m1);
                    float3 _16481;
                    _16481 = float3(0.0);
                    float3 _17807;
                    for (int _16480 = 0; _16480 < _335._m27; _16481 = _17807, _16480++)
                    {
                        float _12802 = dot(_335._m29[_16480]._m0.xyz, _12789);
                        float _16570;
                        if (_12786)
                        {
                            _16570 = fast::max(0.0, _12802);
                        }
                        else
                        {
                            _16570 = abs(_12802);
                        }
                        if (_16570 <= 0.0)
                        {
                            _17807 = _16481;
                            continue;
                        }
                        float _16572;
                        if (_335._m29[_16480]._m5 > 0.0)
                        {
                            _16572 = mix(1.0, _1625.sample(_1625Smplr, (((_3545._m0.xy + (_335._m41.xy * (_335._m41.z - _3545._m0.z))) - _335._m40.xy) * _335._m40.zw), level(0.0)).x, _335._m29[_16480]._m5 * fast::clamp(1.0 - ((_3545._m0.z - _335._m41.z) * _335._m41.w), 0.0, 1.0));
                        }
                        else
                        {
                            _16572 = 1.0;
                        }
                        float _16585;
                        if (_16572 > 0.0)
                        {
                            float _16575;
                            do
                            {
                                int _12918 = _335._m29[_16480]._m3 - 1;
                                if (_12918 < 0)
                                {
                                    _16575 = 1.0;
                                    break;
                                }
                                float4 _12999 = _335._m29[_16480]._m7[_12918] * float4(_3545._m0 + (_12789 * _335._m29[_16480]._m2[_12918 / 4][spvSMod(_12918, 4)]), 1.0);
                                float _13002 = _12999.x * 0.5;
                                float _13003 = _13002 + 0.5;
                                float _13006 = _12999.y * 0.5;
                                float _13007 = 0.5 - _13006;
                                float _13009 = _12999.z;
                                float _13027 = fast::min(fast::min(_13003, _13007), fast::min(0.5 - _13002, _13006 + 0.5)) - ((float2(1.0) / float2(int3(_1740.get_width(), _1740.get_height(), _1740.get_array_size()).xy)).x * 2.0);
                                if ((isunordered(_13027, 0.0) || _13027 < 0.0))
                                {
                                    _16575 = 1.0;
                                    break;
                                }
                                float4 _12954 = float4(_13003, _13007, float(_335._m29[_16480]._m4 + _12918), _13009);
                                float _12956 = _1740.sample_compare(_1740Smplr, _12954.xy, uint(rint(_12954.z)), _13009);
                                float _16574;
                                if (_335._m29[_16480]._m6 > 0.0)
                                {
                                    _16574 = mix(1.0, _12956, fast::clamp(_13027 / _335._m29[_16480]._m6, 0.0, 1.0));
                                }
                                else
                                {
                                    _16574 = _12956;
                                }
                                _16575 = _16574;
                                break;
                            } while(false);
                            _16585 = _16572 * _16575;
                        }
                        else
                        {
                            _16585 = _16572;
                        }
                        float3 _13049 = (_335._m29[_16480]._m1.xyz * _335._m29[_16480]._m1.w) * _335._m13;
                        _17807 = _16481 + ((powr(fast::max(mix(float3(dot(_13049, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _13049, float3(_335._m14)), float3(0.0)), float3(2.2000000476837158203125)) * _16570) * _16585);
                    }
                    _16495 = mix(_16478, _3545._m9, _9299);
                    _16494 = mix(_16479, _3545._m10 + _16481, _9299);
                    _16493 = _16484 * (1.0 - _9261);
                }
                else
                {
                    _16495 = _16478;
                    _16494 = _16479;
                    _16493 = _16484;
                }
                float4 _3856 = out.m_3539;
                float3 _13083 = powr(fast::max((powr(fast::max(_3856.xyz, float3(0.0)), float3(2.2000000476837158203125)) * mix(float3(1.0), (_16495 * (1.0 - (in.m_3487 * _335._m16))) + _16494, float3(_1038._m18))) + (_16493 * _1038._m18), float3(0.0)), float3(0.4545454680919647216796875));
                out.m_3539.x = _13083.x;
                out.m_3539.y = _13083.y;
                out.m_3539.z = _13083.z;
            }
            if ((_1038._m13 & 262144) == 262144)
            {
                float4 _3882 = out.m_3539;
                float3 _3884 = _3882.xyz + (_16286.xyz * _1038._m19);
                out.m_3539.x = _3884.x;
                out.m_3539.y = _3884.y;
                out.m_3539.z = _3884.z;
            }
            float4 _3892 = out.m_3539;
            float4 _16568;
            do
            {
                float _13216 = _335._m6.w * _335._m34;
                float3 _13290 = transpose(float3x3(_335._m2[0].xyz, _335._m2[1].xyz, _335._m2[2].xyz)) * _335._m2[3].xyz;
                float3 _13291 = -_13290;
                float _13243 = _13291.z;
                float _13247 = fast::min(_13243, _3545._m0.z);
                float _13251 = fast::max(_13243, _3545._m0.z);
                float _13254 = _13251 - _13247;
                float _16545;
                if (_13254 > 1.0)
                {
                    _16545 = ((fast::min(_13251, _335._m35) - fast::min(_13247, _335._m35)) + (_335._m37 * (exp((-fast::max(fast::max(_13247, _335._m35) - _335._m35, 0.0)) / _335._m37) - exp((-fast::max(fast::max(_13251, _335._m35) - _335._m35, 0.0)) / _335._m37)))) / _13254;
                }
                else
                {
                    _16545 = exp((-fast::max((0.5 * (_13247 + _13251)) - _335._m35, 0.0)) / _335._m37);
                }
                float _13230 = _13216 * smoothstep(_335._m7.x, fast::max(_335._m7.y, _335._m7.x + 1.0), _3555 * mix(_16545, 1.0, _335._m36));
                float _16550;
                do
                {
                    if (_335._m6.w <= 0.0)
                    {
                        _16550 = 0.0;
                        break;
                    }
                    float _16546;
                    do
                    {
                        if (_335._m28.y <= 0.0)
                        {
                            _16546 = 0.0;
                            break;
                        }
                        _16546 = smoothstep(_335._m28.x, fast::max(_335._m28.y, _335._m28.x + 1.0), distance(_13291, _3545._m0));
                        break;
                    } while(false);
                    float _16549;
                    do
                    {
                        if (_335._m7.w <= 0.0)
                        {
                            _16549 = 0.0;
                            break;
                        }
                        float _16548;
                        _16548 = 0.0;
                        for (int _16547 = 0; _16547 < 16; )
                        {
                            float2 _13458 = mix(_13291.xy, _3545._m0.xy, float2((float(_16547) + 0.5) * 0.0625));
                            float2 _13469 = fast::min(_13458 - _335._m8.xy, _335._m8.zw - _13458);
                            _16548 += (1.0 - smoothstep(0.0, _335._m7.w, fast::min(_13469.x, _13469.y)));
                            _16547++;
                            continue;
                        }
                        _16549 = 1.0 - exp(-(((_16548 * 0.375) * distance(_13291.xy, _3545._m0.xy)) / _335._m7.w));
                        break;
                    } while(false);
                    _16550 = _335._m6.w * fast::max(_16546, _16549);
                    break;
                } while(false);
                float _16557;
                if ((_1038._m13 & 16777216) == 16777216)
                {
                    _16557 = 1.0 - smoothstep(_1038._m23, _1038._m24, _3555);
                }
                else
                {
                    _16557 = 1.0;
                }
                if ((_1038._m13 & 67108864) == 67108864)
                {
                    float3 _13125 = mix(_3892.xyz, _335._m6.xyz, float3(_13230));
                    float4 _16237;
                    _16237.x = _13125.x;
                    _16237.y = _13125.y;
                    _16237.z = _13125.z;
                    float3 _13509 = fast::normalize(_3545._m0 + _13290);
                    float4 _13543 = _908.sample(_908Smplr, float3(-_13509.x, _13509.yz));
                    float _13566 = fast::max(dot(_13509, _335._m31.xyz), 0.0);
                    float _13570 = 1.0 - abs(_13509.z);
                    float _16563;
                    do
                    {
                        if (_335._m7.z <= 0.0)
                        {
                            _16563 = 0.0;
                            break;
                        }
                        float3 _13625 = fast::normalize(_13509);
                        float _13627 = _13625.z;
                        float _16562;
                        if (_13627 > 0.0)
                        {
                            _16562 = fast::clamp((fast::max(_335._m35 - _13243, 0.0) + (_335._m37 * exp((-fast::max(fast::max(_13243, _335._m35) - _335._m35, 0.0)) / _335._m37))) / (_13627 * _335._m7.y), 0.0, 1.0);
                        }
                        else
                        {
                            _16562 = 1.0;
                        }
                        _16563 = (_13216 * (1.0 - smoothstep(0.0, _335._m7.z, _13627))) * mix(_16562, 1.0, _335._m36);
                        break;
                    } while(false);
                    _16568 = float4(mix(_16237.xyz, mix((_13543.xyz * _335._m30.xyz) + (_335._m33.xyz * ((((((_13566 * _13566) * _13566) * _13566) * _13570) * _13570) + (0.5 * powr(_13566, 64.0)))), _335._m6.xyz, float3(fast::max(_16563, _335._m6.w * _335._m30.w))), float3(_16550)), _3892.w * _16557);
                    break;
                }
                float4 _16569;
                if (_1038._m25 < 0.0)
                {
                    if (_16557 < 0.5)
                    {
                        discard_fragment();
                    }
                    float3 _13166 = mix(_3892.xyz, _335._m6.xyz, float3(_13230));
                    float4 _16259 = _3892;
                    _16259.x = _13166.x;
                    _16259.y = _13166.y;
                    _16259.z = _13166.z;
                    float3 _13710 = fast::normalize(_3545._m0 + _13290);
                    float4 _13744 = _908.sample(_908Smplr, float3(-_13710.x, _13710.yz));
                    float _13767 = fast::max(dot(_13710, _335._m31.xyz), 0.0);
                    float _13771 = 1.0 - abs(_13710.z);
                    float _16559;
                    do
                    {
                        if (_335._m7.z <= 0.0)
                        {
                            _16559 = 0.0;
                            break;
                        }
                        float3 _13826 = fast::normalize(_13710);
                        float _13828 = _13826.z;
                        float _16558;
                        if (_13828 > 0.0)
                        {
                            _16558 = fast::clamp((fast::max(_335._m35 - _13243, 0.0) + (_335._m37 * exp((-fast::max(fast::max(_13243, _335._m35) - _335._m35, 0.0)) / _335._m37))) / (_13828 * _335._m7.y), 0.0, 1.0);
                        }
                        else
                        {
                            _16558 = 1.0;
                        }
                        _16559 = (_13216 * (1.0 - smoothstep(0.0, _335._m7.z, _13828))) * mix(_16558, 1.0, _335._m36);
                        break;
                    } while(false);
                    float3 _13179 = mix(_16259.xyz, mix((_13744.xyz * _335._m30.xyz) + (_335._m33.xyz * ((((((_13767 * _13767) * _13767) * _13767) * _13771) * _13771) + (0.5 * powr(_13767, 64.0)))), _335._m6.xyz, float3(fast::max(_16559, _335._m6.w * _335._m30.w))), float3(_16550));
                    float4 _16272 = _16259;
                    _16272.x = _13179.x;
                    _16272.y = _13179.y;
                    _16272.z = _13179.z;
                    _16569 = _16272;
                }
                else
                {
                    _16569 = mix(float4(_1038._m25, _1038._m25, _1038._m25, _1038._m26), _3892, float4(((1.0 - _13230) * (1.0 - _16550)) * _16557));
                }
                _16568 = _16569;
                break;
            } while(false);
            out.m_3539 = _16568;
        }
        if (_335._m26 == 1)
        {
            float3 _17290;
            do
            {
                int3 _13955 = clamp(int3(floor(((_3545._m0 - _335._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_335._m5._m3.xyz) - int3(1));
                int _13982 = (((((_13955.z * int(_335._m5._m3.y)) + _13955.y) * int(_335._m5._m3.x)) + _13955.x) * 2) + 1;
                if (_1357._m0[_13982] < 3)
                {
                    _17290 = float3(0.0, 0.20000000298023223876953125, 1.0);
                    break;
                }
                else
                {
                    if (_1357._m0[_13982] < 6)
                    {
                        _17290 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                        break;
                    }
                    else
                    {
                        if (_1357._m0[_13982] < 9)
                        {
                            _17290 = float3(1.0, 0.60000002384185791015625, 0.0);
                            break;
                        }
                    }
                }
                _17290 = float3(1.0, 0.100000001490116119384765625, 0.0);
                break;
            } while(false);
            out.m_3539.x = _17290.x;
            out.m_3539.y = _17290.y;
            out.m_3539.z = _17290.z;
        }
        break;
    } while(false);
    return out;
}


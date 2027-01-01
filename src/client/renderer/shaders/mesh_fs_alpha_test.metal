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

constant float _16304 = {};
constant float3 _16313 = {};
constant float4 _16338 = {};
constant float4 _18224 = {};

constant spvUnsafeArray<float2, 16> _2437 = spvUnsafeArray<float2, 16>({ float2(0.2770744860172271728515625, 0.69514548778533935546875), float2(-0.59327852725982666015625, -0.1203283965587615966796875), float2(0.449474990367889404296875, 0.246909797191619873046875), float2(-0.1460638940334320068359375, -0.5679666996002197265625), float2(0.64004981517791748046875, -0.407194793224334716796875), float2(-0.3631913959980010986328125, 0.79357779026031494140625), float2(0.124885700643062591552734375, -0.897523820400238037109375), float2(-0.7720317840576171875, 0.443845808506011962890625), float2(0.88518059253692626953125, 0.1653372943401336669921875), float2(-0.52380120754241943359375, -0.726029574871063232421875), float2(0.3642682135105133056640625, 0.596805393695831298828125), float2(-0.833170115947723388671875, -0.33283460140228271484375), float2(0.552725970745086669921875, -0.698580920696258544921875), float2(-0.24071229994297027587890625, 0.3153156936168670654296875), float2(0.72694051265716552734375, -0.14306400716304779052734375), float2(-0.64446747303009033203125, 0.64446747303009033203125) });

struct main0_out
{
    float4 m_3542 [[color(0)]];
    float m_3498 [[color(1)]];
};

struct main0_in
{
    float3 m_3548_m0 [[user(locn0)]];
    float3 m_3548_m1 [[user(locn1)]];
    float3 m_3548_m2 [[user(locn2)]];
    float3 m_3548_m3 [[user(locn3)]];
    float3 m_3548_m4 [[user(locn4)]];
    float3 m_3548_m5 [[user(locn5)]];
    float2 m_3548_m6 [[user(locn6)]];
    float3 m_3548_m7 [[user(locn7)]];
    float4 m_3548_m8 [[user(locn8)]];
    float3 m_3548_m9 [[user(locn9)]];
    float3 m_3548_m10 [[user(locn10)]];
    float m_3548_m11 [[user(locn11)]];
    float m_3487 [[user(locn13)]];
};

fragment main0_out main0(main0_in in [[stage_in]], constant _333& _335 [[buffer(0)]], constant _2957& _2959 [[buffer(1)]], constant _1036& _1038 [[buffer(2)]], const device _2920& _2922 [[buffer(3)]], const device _2950& _2952 [[buffer(4)]], const device _1355& _1357 [[buffer(5)]], const device _1372& _1374 [[buffer(6)]], texture2d_array<float> _1013 [[texture(0)]], depth2d<float> _2170 [[texture(1)]], depth2d<float> _2181 [[texture(2)]], depth2d<float> _2192 [[texture(3)]], depth2d<float> _2203 [[texture(4)]], depth2d<float> _2214 [[texture(5)]], depth2d<float> _2221 [[texture(6)]], texture3d<float> _1431 [[texture(7)]], texture3d<float> _1446 [[texture(8)]], texturecube<float> _908 [[texture(9)]], texture2d<float> _1144 [[texture(10)]], texture2d<float> _1148 [[texture(11)]], depth2d_array<float> _1740 [[texture(12)]], texture2d<float> _1625 [[texture(13)]], sampler _1013Smplr [[sampler(0)]], sampler _2170Smplr [[sampler(1)]], sampler _2181Smplr [[sampler(2)]], sampler _2192Smplr [[sampler(3)]], sampler _2203Smplr [[sampler(4)]], sampler _2214Smplr [[sampler(5)]], sampler _2221Smplr [[sampler(6)]], sampler _1431Smplr [[sampler(7)]], sampler _1446Smplr [[sampler(8)]], sampler _908Smplr [[sampler(9)]], sampler _1144Smplr [[sampler(10)]], sampler _1148Smplr [[sampler(11)]], sampler _1740Smplr [[sampler(12)]], sampler _1625Smplr [[sampler(13)]], float4 gl_FragCoord [[position]])
{
    main0_out out = {};
    _259 _3548 = {};
    _3548._m0 = in.m_3548_m0;
    _3548._m1 = in.m_3548_m1;
    _3548._m2 = in.m_3548_m2;
    _3548._m3 = in.m_3548_m3;
    _3548._m4 = in.m_3548_m4;
    _3548._m5 = in.m_3548_m5;
    _3548._m6 = in.m_3548_m6;
    _3548._m7 = in.m_3548_m7;
    _3548._m8 = in.m_3548_m8;
    _3548._m9 = in.m_3548_m9;
    _3548._m10 = in.m_3548_m10;
    _3548._m11 = in.m_3548_m11;
    do
    {
        out.m_3498 = gl_FragCoord.z;
        bool _3505 = _2959._m1 > 0.0;
        bool _3515;
        if (_3505)
        {
            _3515 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy, float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) < _2959._m1;
        }
        else
        {
            _3515 = _3505;
        }
        if (_3515)
        {
            discard_fragment();
        }
        bool _3521 = _2959._m1 < 0.0;
        bool _3532;
        if (_3521)
        {
            _3532 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy, float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) >= (1.0 + _2959._m1);
        }
        else
        {
            _3532 = _3521;
        }
        if (_3532)
        {
            discard_fragment();
        }
        if (_335._m25 != 0)
        {
            out.m_3542 = float4(1.0);
            break;
        }
        float3 _3553 = fast::normalize(-_3548._m2);
        float _3558 = length(_3548._m2);
        bool _3568 = _1038._m13 == 0;
        if (_3568)
        {
            float3 _4024 = float3(_3548._m6, 0.0);
            float4 _4025 = _1013.sample(_1013Smplr, _4024.xy, uint(rint(_4024.z)));
            if ((_1038._m7 & 1024) == 1024)
            {
                if (_4025.w < _1038._m8)
                {
                    discard_fragment();
                }
            }
            float4 _17074;
            do
            {
                if (int3(_1013.get_width(), _1013.get_height(), _1013.get_array_size()).z < 4)
                {
                    _17074 = float4(0.0);
                    break;
                }
                float3 _4042 = float3(_3548._m6, 3.0);
                _17074 = _1013.sample(_1013Smplr, _4042.xy, uint(rint(_4042.z)));
                break;
            } while(false);
            float3 _3603 = _4025.xyz * (1.0 - _17074.w);
            _4025.x = _3603.x;
            _4025.y = _3603.y;
            _4025.z = _3603.z;
            float3 _3623 = _4025.xyz + ((_1038._m32[0] * _17074.x).xyz * _17074.w);
            float4 _15681 = _4025;
            _15681.x = _3623.x;
            _15681.y = _3623.y;
            _15681.z = _3623.z;
            float3 _3642 = _15681.xyz + ((_1038._m32[1] * _17074.y).xyz * _17074.w);
            float4 _15689 = _15681;
            _15689.x = _3642.x;
            _15689.y = _3642.y;
            _15689.z = _3642.z;
            float3 _3661 = _15689.xyz + ((_1038._m32[2] * _17074.z).xyz * _17074.w);
            float4 _15697 = _15689;
            _15697.x = _3661.x;
            _15697.y = _3661.y;
            _15697.z = _3661.z;
            float4 _17079;
            if (_335._m26 == 2)
            {
                float3 _17077;
                do
                {
                    int3 _4105 = clamp(int3(floor(((_3548._m0 - _335._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_335._m5._m3.xyz) - int3(1));
                    int _4132 = (((((_4105.z * int(_335._m5._m3.y)) + _4105.y) * int(_335._m5._m3.x)) + _4105.x) * 2) + 1;
                    if (_1357._m0[_4132] < 3)
                    {
                        _17077 = float3(0.0, 0.20000000298023223876953125, 1.0);
                        break;
                    }
                    else
                    {
                        if (_1357._m0[_4132] < 6)
                        {
                            _17077 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                            break;
                        }
                        else
                        {
                            if (_1357._m0[_4132] < 9)
                            {
                                _17077 = float3(1.0, 0.60000002384185791015625, 0.0);
                                break;
                            }
                        }
                    }
                    _17077 = float3(1.0, 0.100000001490116119384765625, 0.0);
                    break;
                } while(false);
                float3 _4054 = _17077 * (0.5 + dot(_15697.xyz, float3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625)));
                float4 _15706 = _15697;
                _15706.x = _4054.x;
                _15706.y = _4054.y;
                _15706.z = _4054.z;
                _17079 = _15706;
            }
            else
            {
                _17079 = _15697;
            }
            out.m_3542 = _17079 * _3548._m8;
            float _4169 = fast::clamp((_3558 - _335._m17) * 0.0078125, 0.0, 1.0);
            float3 _17211;
            float3 _17212;
            float3 _17217;
            float4 _17232;
            float3 _17236;
            if (_4169 < 1.0)
            {
                float4 _17139;
                float3 _17140;
                if ((_1038._m13 & 131072) == 131072)
                {
                    float _4246 = powr(1.0 + _1038._m10, 4.0);
                    _17140 = fast::normalize(_3548._m3);
                    _17139 = float4(_17079.xyz * powr(8.0 / (_4246 + 2.0), 0.4545454680919647216796875), _4246);
                }
                else
                {
                    float3 _4308 = float3(_3548._m6, 1.0);
                    float3 _4319 = float3(_1038._m9, _1038._m9, 1.0);
                    float3 _4342 = float3(_3548._m6, 2.0);
                    float4 _4343 = _1013.sample(_1013Smplr, _4342.xy, uint(rint(_4342.z)));
                    float2 _4364;
                    _4364.x = _1013.calculate_clamped_lod(_1013Smplr, _3548._m6);
                    _4364.y = _1013.calculate_unclamped_lod(_1013Smplr, _3548._m6);
                    float _4386 = powr(1.0 + (_1038._m10 * _4343.w), 4.0);
                    _17140 = fast::normalize(float3x3(_3548._m4, _3548._m5, _3548._m3) * (((_1013.sample(_1013Smplr, _4308.xy, uint(rint(_4308.z))).xyz * 2.0) - float3(1.0)) * _4319));
                    _17139 = float4(_4343.xyz, _4386 * fast::min(1.0 / (1.0 + (_4386 * ((1.0 / fast::clamp(length(((_1013.sample(_1013Smplr, _4308.xy, uint(rint(_4308.z)), level(0.0)).xyz * 2.0) - float3(1.0)) * _4319), 0.0, 1.0)) - 1.0))), 1.0 / (1.0 + (_4386 * ((1.0 / fast::clamp(length(((_1013.sample(_1013Smplr, _4308.xy, uint(rint(_4308.z)), level(fast::max(1.0, _4364.x))).xyz * 2.0) - float3(1.0)) * _4319), 0.0, 1.0)) - 1.0)))));
                }
                float3 _4442 = powr(fast::max(_17139.xyz, float3(0.0)), float3(2.2000000476837158203125));
                float _4295 = _4442.x;
                float4 _15713 = _17139;
                _15713.x = _4295;
                float _4297 = _4442.y;
                _15713.y = _4297;
                float _4299 = _4442.z;
                _15713.z = _4299;
                float _4450 = fract(sin(dot(_3548._m0, float3(12.98980045318603515625, 78.233001708984375, 45.16400146484375))) * 43758.546875) * 6.28318500518798828125;
                float _4181 = sin(_4450);
                float _4183 = cos(_4450);
                float3 _4565 = fast::normalize(_3548._m1);
                float _4586 = 0.5 * _4565.z;
                float4 _4624 = _1446.sample(_1446Smplr, _3548._m7);
                float4 _4631 = _1446.sample(_1446Smplr, _3548._m7);
                float _4596 = fast::max(0.25, _4624.y) * (1.0 - (_4631.x * _335._m16));
                float3 _17142;
                _17142 = float3(0.0);
                for (int _17141 = 0; _17141 < _335._m27; )
                {
                    float3 _4684 = (_335._m29[_17141]._m1.xyz * _335._m29[_17141]._m1.w) * _335._m13;
                    _17142 += (powr(fast::max(mix(float3(dot(_4684, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _4684, float3(_335._m14)), float3(0.0)), float3(2.2000000476837158203125)) * fast::max(_335._m29[_17141]._m0.z, 0.0));
                    _17141++;
                    continue;
                }
                float3 _4619 = (powr(fast::max((powr(float3(2.0) + _908.sample(_908Smplr, _4565, level(6.0)).xyz, float3(2.0)) * float3(_335._m12)) * _4596, float3(0.0)), float3(2.2000000476837158203125)) * mix(0.5, 1.0, 0.5 + _4586)) + (((_17142 * float3(0.1500000059604644775390625, 0.1599999964237213134765625, 0.0900000035762786865234375)) * powr(fast::max(float3(_4596), float3(0.0)), float3(2.2000000476837158203125))) * (0.5 - _4586));
                float3 _17154;
                float3 _17157;
                if (_335._m23 == 0)
                {
                    int3 _4725 = clamp(int3(floor(((_3548._m0 - _335._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_335._m5._m3.xyz) - int3(1));
                    int _4746 = ((((_4725.z * int(_335._m5._m3.y)) + _4725.y) * int(_335._m5._m3.x)) + _4725.x) * 2;
                    int _4752 = _4746 + 1;
                    float3 _17155;
                    float3 _17158;
                    _17158 = float3(0.0);
                    _17155 = float3(0.0);
                    float3 _17765;
                    float3 _17766;
                    for (int _17143 = 0; _17143 < _1357._m0[_4752]; _17158 = _17766, _17155 = _17765, _17143++)
                    {
                        int _4495 = _1357._m0[_4746] + _17143;
                        do
                        {
                            float3 _4789 = _2922._m1[_1374._m0[_4495]]._m0.xyz - _3548._m0;
                            float _4798 = fast::clamp(1.0 - (length(_4789) / _2922._m1[_1374._m0[_4495]]._m0.w), 0.0, 1.0);
                            if (_4798 <= 0.0)
                            {
                                _17766 = _17158;
                                _17765 = _17155;
                                break;
                            }
                            float3 _4812 = fast::normalize(_335._m2 * float4(_4789, 0.0)).xyz;
                            float _4827 = dot(_4812, _17140);
                            float _17613;
                            if ((((_1038._m7 & 112) != int(0u)) || ((_1038._m7 & 8) != int(0u))) || (_1038._m13 != 0))
                            {
                                _17613 = abs(_4827);
                            }
                            else
                            {
                                _17613 = fast::max(0.0, _4827);
                            }
                            if ((_4798 * _17613) <= 0.0)
                            {
                                _17766 = _17158;
                                _17765 = _17155;
                                break;
                            }
                            float3 _4899 = (_2922._m1[_1374._m0[_4495]]._m1.xyz * _2922._m1[_1374._m0[_4495]]._m1.w) * _335._m13;
                            float3 _4912 = powr(fast::max(mix(float3(dot(_4899, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _4899, float3(_335._m14)) * _4798, float3(0.0)), float3(2.2000000476837158203125));
                            float _17671;
                            do
                            {
                                if (_2922._m1[_1374._m0[_4495]]._m2.x < 0.0)
                                {
                                    _17671 = 1.0;
                                    break;
                                }
                                float2 _4975 = float2(int2(_2170.get_width(), _2170.get_height()));
                                float2 _4982 = _2922._m1[_1374._m0[_4495]]._m2 / _4975;
                                float3 _4992 = _3548._m0 - _2922._m1[_1374._m0[_4495]]._m0.xyz;
                                float _5004 = ((_2922._m1[_1374._m0[_4495]]._m0.w * 3.0) * (length(_4992) / _2922._m1[_1374._m0[_4495]]._m0.w)) * 0.004999999888241291046142578125;
                                float3 _5026 = (_3548._m0 + ((_3548._m1 * _5004) * (1.0 - fast::max(dot(_3548._m1, fast::normalize(-_4992)), 0.0)))) - _2922._m1[_1374._m0[_4495]]._m0.xyz;
                                float _5032 = length(_5026) / _2922._m1[_1374._m0[_4495]]._m0.w;
                                float3 _5163 = abs(_5026);
                                float _5165 = _5163.x;
                                float _5167 = _5163.y;
                                bool _5168 = _5165 >= _5167;
                                bool _5176;
                                if (_5168)
                                {
                                    _5176 = _5165 >= _5163.z;
                                }
                                else
                                {
                                    _5176 = _5168;
                                }
                                int _17616;
                                if (_5176)
                                {
                                    _17616 = (_5026.x > 0.0) ? 0 : 1;
                                }
                                else
                                {
                                    bool _5202 = _5167 >= _5165;
                                    bool _5210;
                                    if (_5202)
                                    {
                                        _5210 = _5167 >= _5163.z;
                                    }
                                    else
                                    {
                                        _5210 = _5202;
                                    }
                                    int _17618;
                                    if (_5210)
                                    {
                                        _17618 = (_5026.y > 0.0) ? 2 : 3;
                                    }
                                    else
                                    {
                                        _17618 = (_5026.z > 0.0) ? 4 : 5;
                                    }
                                    _17616 = _17618;
                                }
                                float3 _17621;
                                float3 _17626;
                                if (_17616 == 0)
                                {
                                    _17626 = float3(0.0, -1.0, 0.0);
                                    _17621 = float3(0.0, 0.0, -1.0);
                                }
                                else
                                {
                                    float3 _17622;
                                    float3 _17627;
                                    if (_17616 == 1)
                                    {
                                        _17627 = float3(0.0, -1.0, 0.0);
                                        _17622 = float3(0.0, 0.0, 1.0);
                                    }
                                    else
                                    {
                                        float3 _17623;
                                        float3 _17628;
                                        if (_17616 == 2)
                                        {
                                            _17628 = float3(0.0, 0.0, 1.0);
                                            _17623 = float3(1.0, 0.0, 0.0);
                                        }
                                        else
                                        {
                                            bool _5274 = _17616 == 3;
                                            float3 _17624;
                                            if (_5274)
                                            {
                                                _17624 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                _17624 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_17616 == 4));
                                            }
                                            _17628 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_5274));
                                            _17623 = _17624;
                                        }
                                        _17627 = _17628;
                                        _17622 = _17623;
                                    }
                                    _17626 = _17627;
                                    _17621 = _17622;
                                }
                                float2 _5044 = float2(0.5) / _4975;
                                float2 _5047 = _4982 + _5044;
                                float2 _5053 = (_4982 + float2(0.03125)) - _5044;
                                float _5060 = _4798 * fast::clamp(1.0 - (_3558 * 0.00048828125), 0.0, 1.0);
                                int _17631;
                                if (_5060 > 0.300000011920928955078125)
                                {
                                    _17631 = 1;
                                }
                                else
                                {
                                    _17631 = (_5060 > 0.100000001490116119384765625) ? 2 : 4;
                                }
                                int _5073 = max(1, (_335._m18 / _17631));
                                float _17633;
                                _17633 = 0.0;
                                float _5147;
                                for (int _17632 = 0; _17632 < _5073; _17633 = _5147, _17632++)
                                {
                                    float3 _5119 = _5026 + (((_17621 * ((_4183 * _2437[_17632].x) - (_4181 * _2437[_17632].y))) - (_17626 * ((_4181 * _2437[_17632].x) + (_4183 * _2437[_17632].y)))) * _5004);
                                    float3 _5291 = abs(_5119);
                                    float _5293 = _5291.x;
                                    float _5295 = _5291.y;
                                    bool _5296 = _5293 >= _5295;
                                    bool _5304;
                                    if (_5296)
                                    {
                                        _5304 = _5293 >= _5291.z;
                                    }
                                    else
                                    {
                                        _5304 = _5296;
                                    }
                                    float _17634;
                                    float _17639;
                                    float _17644;
                                    int _17649;
                                    if (_5304)
                                    {
                                        bool _5310 = _5119.x > 0.0;
                                        float _17635;
                                        if (_5310)
                                        {
                                            _17635 = -_5119.z;
                                        }
                                        else
                                        {
                                            _17635 = _5119.z;
                                        }
                                        _17649 = _5310 ? 0 : 1;
                                        _17644 = _5293;
                                        _17639 = -_5119.y;
                                        _17634 = _17635;
                                    }
                                    else
                                    {
                                        bool _5330 = _5295 >= _5293;
                                        bool _5338;
                                        if (_5330)
                                        {
                                            _5338 = _5295 >= _5291.z;
                                        }
                                        else
                                        {
                                            _5338 = _5330;
                                        }
                                        float _17636;
                                        float _17641;
                                        float _17646;
                                        int _17651;
                                        if (_5338)
                                        {
                                            bool _5344 = _5119.y > 0.0;
                                            float _17642;
                                            if (_5344)
                                            {
                                                _17642 = _5119.z;
                                            }
                                            else
                                            {
                                                _17642 = -_5119.z;
                                            }
                                            _17651 = _5344 ? 2 : 3;
                                            _17646 = _5295;
                                            _17641 = _17642;
                                            _17636 = _5119.x;
                                        }
                                        else
                                        {
                                            bool _5362 = _5119.z > 0.0;
                                            float _17638;
                                            if (_5362)
                                            {
                                                _17638 = _5119.x;
                                            }
                                            else
                                            {
                                                _17638 = -_5119.x;
                                            }
                                            _17651 = _5362 ? 4 : 5;
                                            _17646 = _5291.z;
                                            _17641 = -_5119.y;
                                            _17636 = _17638;
                                        }
                                        _17649 = _17651;
                                        _17644 = _17646;
                                        _17639 = _17641;
                                        _17634 = _17636;
                                    }
                                    float2 _5387 = (float2(_17634, _17639) / float2(2.0 * _17644)) + float2(0.5);
                                    _5387.y = 1.0 - _5387.y;
                                    float3 _5143 = float3(fast::clamp(_4982 + (_5387 * float2(0.03125)), _5047, _5053), _5032);
                                    float _17654;
                                    do
                                    {
                                        if (_17649 == 0)
                                        {
                                            _17654 = _2170.sample_compare(_2170Smplr, _5143.xy, _5032);
                                            break;
                                        }
                                        else
                                        {
                                            if (_17649 == 1)
                                            {
                                                _17654 = _2181.sample_compare(_2181Smplr, _5143.xy, _5032);
                                                break;
                                            }
                                            else
                                            {
                                                if (_17649 == 2)
                                                {
                                                    _17654 = _2192.sample_compare(_2192Smplr, _5143.xy, _5032);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_17649 == 3)
                                                    {
                                                        _17654 = _2203.sample_compare(_2203Smplr, _5143.xy, _5032);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_17649 == 4)
                                                        {
                                                            _17654 = _2214.sample_compare(_2214Smplr, _5143.xy, _5032);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            _17654 = _2221.sample_compare(_2221Smplr, _5143.xy, _5032);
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
                                    _5147 = _17633 + _17654;
                                }
                                _17671 = _17633 / float(_5073);
                                break;
                            } while(false);
                            if (_17671 <= 0.0)
                            {
                                _17766 = _17158;
                                _17765 = _17155;
                                break;
                            }
                            float _5462 = fast::max(0.0, _4827);
                            float3 _5467 = fast::normalize(_4812 + _3553);
                            float _5480 = fast::max(0.0, dot(_3553, _17140));
                            float _5482 = _17139.w + 2.0;
                            float _5483 = 2.0 / _5482;
                            float _5489 = 1.0 - _5483;
                            float _5542 = 1.0 - fast::clamp(fast::max(0.0, dot(_5467, _3553)), 0.0, 1.0);
                            float _5545 = _5542 * _5542;
                            _17766 = _17158 + ((_4912 * _17613) * _17671);
                            _17765 = _17155 + (((_4912 * _17671) * (_15713.xyz + (fast::max(float3(0.0), float3(fast::clamp(50.0 * fast::max(_4295, fast::max(_4297, _4299)), 0.0, 1.0)) - _15713.xyz) * ((_5545 * _5545) * _5542)))) * ((((_5482 * 0.5) * powr(fast::max(0.0, dot(_5467, _17140)), _17139.w)) * (0.5 / fast::max((_5480 * sqrt(((_5462 * _5462) * _5489) + _5483)) + (_5462 * sqrt(((_5480 * _5480) * _5489) + _5483)), 9.9999997473787516355514526367188e-05))) * _5462));
                            break;
                        } while(false);
                    }
                    _17157 = _17158;
                    _17154 = _17155;
                }
                else
                {
                    _17157 = float3(0.0);
                    _17154 = float3(0.0);
                }
                float3 _17153;
                float3 _17156;
                _17156 = _17157;
                _17153 = _17154;
                spvUnsafeArray<uint4, 4> _4463;
                float3 _17958;
                float3 _17959;
                for (int _17144 = 0; _17144 < _2952._m0; _17156 = _17959, _17153 = _17958, _17144++)
                {
                    _4463[0] = _2959._m0[0u];
                    _4463[1] = _2959._m0[1u];
                    _4463[2] = _2959._m0[2u];
                    _4463[3] = _2959._m0[3u];
                    if ((_4463[_17144 >> 7][(_17144 >> 5) & 3] & (1u << uint(_17144 & 31))) != 0u)
                    {
                        float3 _17585;
                        float3 _17586;
                        do
                        {
                            float3 _5611 = _2952._m1[_17144]._m0.xyz - _3548._m0;
                            float _5620 = fast::clamp(1.0 - (length(_5611) / _2952._m1[_17144]._m0.w), 0.0, 1.0);
                            if (_5620 <= 0.0)
                            {
                                _17586 = _17156;
                                _17585 = _17153;
                                break;
                            }
                            float3 _5634 = fast::normalize(_335._m2 * float4(_5611, 0.0)).xyz;
                            float _5649 = dot(_5634, _17140);
                            float _17433;
                            if ((((_1038._m7 & 112) != int(0u)) || ((_1038._m7 & 8) != int(0u))) || (_1038._m13 != 0))
                            {
                                _17433 = abs(_5649);
                            }
                            else
                            {
                                _17433 = fast::max(0.0, _5649);
                            }
                            if ((_5620 * _17433) <= 0.0)
                            {
                                _17586 = _17156;
                                _17585 = _17153;
                                break;
                            }
                            float3 _5721 = (_2952._m1[_17144]._m1.xyz * _2952._m1[_17144]._m1.w) * _335._m13;
                            float3 _5734 = powr(fast::max(mix(float3(dot(_5721, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _5721, float3(_335._m14)) * _5620, float3(0.0)), float3(2.2000000476837158203125));
                            float _17491;
                            do
                            {
                                if (_2952._m1[_17144]._m2.x < 0.0)
                                {
                                    _17491 = 1.0;
                                    break;
                                }
                                float2 _5797 = float2(int2(_2170.get_width(), _2170.get_height()));
                                float2 _5804 = _2952._m1[_17144]._m2 / _5797;
                                float3 _5814 = _3548._m0 - _2952._m1[_17144]._m0.xyz;
                                float _5826 = ((_2952._m1[_17144]._m0.w * 3.0) * (length(_5814) / _2952._m1[_17144]._m0.w)) * 0.004999999888241291046142578125;
                                float3 _5848 = (_3548._m0 + ((_3548._m1 * _5826) * (1.0 - fast::max(dot(_3548._m1, fast::normalize(-_5814)), 0.0)))) - _2952._m1[_17144]._m0.xyz;
                                float _5854 = length(_5848) / _2952._m1[_17144]._m0.w;
                                float3 _5985 = abs(_5848);
                                float _5987 = _5985.x;
                                float _5989 = _5985.y;
                                bool _5990 = _5987 >= _5989;
                                bool _5998;
                                if (_5990)
                                {
                                    _5998 = _5987 >= _5985.z;
                                }
                                else
                                {
                                    _5998 = _5990;
                                }
                                int _17436;
                                if (_5998)
                                {
                                    _17436 = (_5848.x > 0.0) ? 0 : 1;
                                }
                                else
                                {
                                    bool _6024 = _5989 >= _5987;
                                    bool _6032;
                                    if (_6024)
                                    {
                                        _6032 = _5989 >= _5985.z;
                                    }
                                    else
                                    {
                                        _6032 = _6024;
                                    }
                                    int _17438;
                                    if (_6032)
                                    {
                                        _17438 = (_5848.y > 0.0) ? 2 : 3;
                                    }
                                    else
                                    {
                                        _17438 = (_5848.z > 0.0) ? 4 : 5;
                                    }
                                    _17436 = _17438;
                                }
                                float3 _17441;
                                float3 _17446;
                                if (_17436 == 0)
                                {
                                    _17446 = float3(0.0, -1.0, 0.0);
                                    _17441 = float3(0.0, 0.0, -1.0);
                                }
                                else
                                {
                                    float3 _17442;
                                    float3 _17447;
                                    if (_17436 == 1)
                                    {
                                        _17447 = float3(0.0, -1.0, 0.0);
                                        _17442 = float3(0.0, 0.0, 1.0);
                                    }
                                    else
                                    {
                                        float3 _17443;
                                        float3 _17448;
                                        if (_17436 == 2)
                                        {
                                            _17448 = float3(0.0, 0.0, 1.0);
                                            _17443 = float3(1.0, 0.0, 0.0);
                                        }
                                        else
                                        {
                                            bool _6096 = _17436 == 3;
                                            float3 _17444;
                                            if (_6096)
                                            {
                                                _17444 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                _17444 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_17436 == 4));
                                            }
                                            _17448 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_6096));
                                            _17443 = _17444;
                                        }
                                        _17447 = _17448;
                                        _17442 = _17443;
                                    }
                                    _17446 = _17447;
                                    _17441 = _17442;
                                }
                                float2 _5866 = float2(0.5) / _5797;
                                float2 _5869 = _5804 + _5866;
                                float2 _5875 = (_5804 + float2(0.03125)) - _5866;
                                float _5882 = _5620 * fast::clamp(1.0 - (_3558 * 0.00048828125), 0.0, 1.0);
                                int _17451;
                                if (_5882 > 0.300000011920928955078125)
                                {
                                    _17451 = 1;
                                }
                                else
                                {
                                    _17451 = (_5882 > 0.100000001490116119384765625) ? 2 : 4;
                                }
                                int _5895 = max(1, (_335._m18 / _17451));
                                float _17453;
                                _17453 = 0.0;
                                float _5969;
                                for (int _17452 = 0; _17452 < _5895; _17453 = _5969, _17452++)
                                {
                                    float3 _5941 = _5848 + (((_17441 * ((_4183 * _2437[_17452].x) - (_4181 * _2437[_17452].y))) - (_17446 * ((_4181 * _2437[_17452].x) + (_4183 * _2437[_17452].y)))) * _5826);
                                    float3 _6113 = abs(_5941);
                                    float _6115 = _6113.x;
                                    float _6117 = _6113.y;
                                    bool _6118 = _6115 >= _6117;
                                    bool _6126;
                                    if (_6118)
                                    {
                                        _6126 = _6115 >= _6113.z;
                                    }
                                    else
                                    {
                                        _6126 = _6118;
                                    }
                                    float _17454;
                                    float _17459;
                                    float _17464;
                                    int _17469;
                                    if (_6126)
                                    {
                                        bool _6132 = _5941.x > 0.0;
                                        float _17455;
                                        if (_6132)
                                        {
                                            _17455 = -_5941.z;
                                        }
                                        else
                                        {
                                            _17455 = _5941.z;
                                        }
                                        _17469 = _6132 ? 0 : 1;
                                        _17464 = _6115;
                                        _17459 = -_5941.y;
                                        _17454 = _17455;
                                    }
                                    else
                                    {
                                        bool _6152 = _6117 >= _6115;
                                        bool _6160;
                                        if (_6152)
                                        {
                                            _6160 = _6117 >= _6113.z;
                                        }
                                        else
                                        {
                                            _6160 = _6152;
                                        }
                                        float _17456;
                                        float _17461;
                                        float _17466;
                                        int _17471;
                                        if (_6160)
                                        {
                                            bool _6166 = _5941.y > 0.0;
                                            float _17462;
                                            if (_6166)
                                            {
                                                _17462 = _5941.z;
                                            }
                                            else
                                            {
                                                _17462 = -_5941.z;
                                            }
                                            _17471 = _6166 ? 2 : 3;
                                            _17466 = _6117;
                                            _17461 = _17462;
                                            _17456 = _5941.x;
                                        }
                                        else
                                        {
                                            bool _6184 = _5941.z > 0.0;
                                            float _17458;
                                            if (_6184)
                                            {
                                                _17458 = _5941.x;
                                            }
                                            else
                                            {
                                                _17458 = -_5941.x;
                                            }
                                            _17471 = _6184 ? 4 : 5;
                                            _17466 = _6113.z;
                                            _17461 = -_5941.y;
                                            _17456 = _17458;
                                        }
                                        _17469 = _17471;
                                        _17464 = _17466;
                                        _17459 = _17461;
                                        _17454 = _17456;
                                    }
                                    float2 _6209 = (float2(_17454, _17459) / float2(2.0 * _17464)) + float2(0.5);
                                    _6209.y = 1.0 - _6209.y;
                                    float3 _5965 = float3(fast::clamp(_5804 + (_6209 * float2(0.03125)), _5869, _5875), _5854);
                                    float _17474;
                                    do
                                    {
                                        if (_17469 == 0)
                                        {
                                            _17474 = _2170.sample_compare(_2170Smplr, _5965.xy, _5854);
                                            break;
                                        }
                                        else
                                        {
                                            if (_17469 == 1)
                                            {
                                                _17474 = _2181.sample_compare(_2181Smplr, _5965.xy, _5854);
                                                break;
                                            }
                                            else
                                            {
                                                if (_17469 == 2)
                                                {
                                                    _17474 = _2192.sample_compare(_2192Smplr, _5965.xy, _5854);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_17469 == 3)
                                                    {
                                                        _17474 = _2203.sample_compare(_2203Smplr, _5965.xy, _5854);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_17469 == 4)
                                                        {
                                                            _17474 = _2214.sample_compare(_2214Smplr, _5965.xy, _5854);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            _17474 = _2221.sample_compare(_2221Smplr, _5965.xy, _5854);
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
                                    _5969 = _17453 + _17474;
                                }
                                _17491 = _17453 / float(_5895);
                                break;
                            } while(false);
                            if (_17491 <= 0.0)
                            {
                                _17586 = _17156;
                                _17585 = _17153;
                                break;
                            }
                            float _6284 = fast::max(0.0, _5649);
                            float3 _6289 = fast::normalize(_5634 + _3553);
                            float _6302 = fast::max(0.0, dot(_3553, _17140));
                            float _6304 = _17139.w + 2.0;
                            float _6305 = 2.0 / _6304;
                            float _6311 = 1.0 - _6305;
                            float _6364 = 1.0 - fast::clamp(fast::max(0.0, dot(_6289, _3553)), 0.0, 1.0);
                            float _6367 = _6364 * _6364;
                            _17586 = _17156 + ((_5734 * _17433) * _17491);
                            _17585 = _17153 + (((_5734 * _17491) * (_15713.xyz + (fast::max(float3(0.0), float3(fast::clamp(50.0 * fast::max(_4295, fast::max(_4297, _4299)), 0.0, 1.0)) - _15713.xyz) * ((_6367 * _6367) * _6364)))) * ((((_6304 * 0.5) * powr(fast::max(0.0, dot(_6289, _17140)), _17139.w)) * (0.5 / fast::max((_6302 * sqrt(((_6284 * _6284) * _6311) + _6305)) + (_6284 * sqrt(((_6302 * _6302) * _6311) + _6305)), 9.9999997473787516355514526367188e-05))) * _6284));
                            break;
                        } while(false);
                        _17959 = _17586;
                        _17958 = _17585;
                    }
                    else
                    {
                        _17959 = _17156;
                        _17958 = _17153;
                    }
                }
                float3 _17207;
                do
                {
                    float4 _6483 = _1431.sample(_1431Smplr, _3548._m7);
                    float3 _6491 = ((_6483.xyz * 2.0) - float3(1.0)) * _335._m15;
                    float _6409 = length(_6491);
                    if (_6409 == 0.0)
                    {
                        _17207 = _17156;
                        break;
                    }
                    float _6435 = _6409 * ((dot(_3548._m3, fast::normalize(float3x3(_335._m2[0].xyz, _335._m2[1].xyz, _335._m2[2].xyz) * _6491)) < (-0.25)) ? 0.25 : 1.0);
                    if (_6435 == 0.0)
                    {
                        _17207 = _17156;
                        break;
                    }
                    float3 _6451 = (_3548._m0 * 0.0500000007450580596923828125) + float3(float(_335._m11) * 0.0005000000237487256526947021484375);
                    float3 _6506 = floor(_6451);
                    float3 _6509 = _6451 - _6506;
                    float3 _6517 = (_6509 * _6509) * (float3(3.0) - (_6509 * 2.0));
                    float3 _6591 = fract(_6506 * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6600 = _6591 + float3(dot(_6591, _6591.yxz + float3(19.1900005340576171875)));
                    float _6602 = _6600.x;
                    float _6604 = _6600.y;
                    float _6607 = _6600.z;
                    float3 _6634 = fract((_6506 + float3(1.0, 0.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6643 = _6634 + float3(dot(_6634, _6634.yxz + float3(19.1900005340576171875)));
                    float _6645 = _6643.x;
                    float _6647 = _6643.y;
                    float _6650 = _6643.z;
                    float _6531 = _6517.x;
                    float3 _6677 = fract((_6506 + float3(0.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6686 = _6677 + float3(dot(_6677, _6677.yxz + float3(19.1900005340576171875)));
                    float _6688 = _6686.x;
                    float _6690 = _6686.y;
                    float _6693 = _6686.z;
                    float3 _6720 = fract((_6506 + float3(1.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6729 = _6720 + float3(dot(_6720, _6720.yxz + float3(19.1900005340576171875)));
                    float _6731 = _6729.x;
                    float _6733 = _6729.y;
                    float _6736 = _6729.z;
                    float _6549 = _6517.z;
                    float3 _6763 = fract((_6506 + float3(0.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6772 = _6763 + float3(dot(_6763, _6763.yxz + float3(19.1900005340576171875)));
                    float _6774 = _6772.x;
                    float _6776 = _6772.y;
                    float _6779 = _6772.z;
                    float3 _6806 = fract((_6506 + float3(1.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6815 = _6806 + float3(dot(_6806, _6806.yxz + float3(19.1900005340576171875)));
                    float _6817 = _6815.x;
                    float _6819 = _6815.y;
                    float _6822 = _6815.z;
                    float3 _6849 = fract((_6506 + float3(0.0, 1.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6858 = _6849 + float3(dot(_6849, _6849.yxz + float3(19.1900005340576171875)));
                    float _6860 = _6858.x;
                    float _6862 = _6858.y;
                    float _6865 = _6858.z;
                    float3 _6892 = fract((_6506 + float3(1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6901 = _6892 + float3(dot(_6892, _6892.yxz + float3(19.1900005340576171875)));
                    float _6903 = _6901.x;
                    float _6905 = _6901.y;
                    float _6908 = _6901.z;
                    float _6586 = mix(mix(mix(dot(_6509, float3(-1.0) + (fract(float3((_6602 + _6604) * _6607, (_6602 + _6607) * _6604, (_6604 + _6607) * _6602)) * 2.0)), dot(_6509 - float3(1.0, 0.0, 0.0), float3(-1.0) + (fract(float3((_6645 + _6647) * _6650, (_6645 + _6650) * _6647, (_6647 + _6650) * _6645)) * 2.0)), _6531), mix(dot(_6509 - float3(0.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_6688 + _6690) * _6693, (_6688 + _6693) * _6690, (_6690 + _6693) * _6688)) * 2.0)), dot(_6509 - float3(1.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_6731 + _6733) * _6736, (_6731 + _6736) * _6733, (_6733 + _6736) * _6731)) * 2.0)), _6531), _6549), mix(mix(dot(_6509 - float3(0.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_6774 + _6776) * _6779, (_6774 + _6779) * _6776, (_6776 + _6779) * _6774)) * 2.0)), dot(_6509 - float3(1.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_6817 + _6819) * _6822, (_6817 + _6822) * _6819, (_6819 + _6822) * _6817)) * 2.0)), _6531), mix(dot(_6509 - float3(0.0, 1.0, 1.0), float3(-1.0) + (fract(float3((_6860 + _6862) * _6865, (_6860 + _6865) * _6862, (_6862 + _6865) * _6860)) * 2.0)), dot(_6509 - float3(1.0), float3(-1.0) + (fract(float3((_6903 + _6905) * _6908, (_6903 + _6908) * _6905, (_6905 + _6908) * _6903)) * 2.0)), _6531), _6549), _6517.y);
                    _17207 = _17156 + fast::max(float3(0.0), ((_4619 + _17156) * _6435) * fast::clamp(powr(1.019999980926513671875 - abs(_6586), 5.0), 0.0, 1.0));
                    break;
                } while(false);
                bool _6953 = (_1038._m7 & 112) != int(0u);
                bool _6957 = (_1038._m7 & 8) != int(0u);
                bool _6960 = _1038._m13 != 0;
                float3 _17209;
                float3 _17210;
                _17210 = _17207;
                _17209 = _17153;
                float3 _17972;
                float3 _17973;
                float _18118;
                float _17348;
                for (int _17208 = 0; _17208 < _335._m27; _17348 = _18118, _17210 = _17973, _17209 = _17972, _17208++)
                {
                    float3 _6980 = fast::normalize(_335._m2 * float4(_335._m29[_17208]._m0.xyz, 0.0)).xyz;
                    float _6984 = dot(_6980, _17140);
                    float _17316;
                    if ((_6953 || _6957) || _6960)
                    {
                        _17316 = abs(_6984);
                    }
                    else
                    {
                        _17316 = fast::max(0.0, _6984);
                    }
                    if (_17316 <= 0.0)
                    {
                        _18118 = _17348;
                        _17973 = _17210;
                        _17972 = _17209;
                        continue;
                    }
                    float _17362;
                    if (_335._m29[_17208]._m5 > 0.0)
                    {
                        float _7099 = mix(1.0, _1625.sample(_1625Smplr, (((_3548._m0.xy + (_335._m41.xy * (_335._m41.z - _3548._m0.z))) - _335._m40.xy) * _335._m40.zw), level(0.0)).x, _335._m29[_17208]._m5 * fast::clamp(1.0 - ((_3548._m0.z - _335._m41.z) * _335._m41.w), 0.0, 1.0));
                        if (_7099 <= 0.0)
                        {
                            _18118 = _17348;
                            _17973 = _17210;
                            _17972 = _17209;
                            continue;
                        }
                        _17362 = _7099;
                    }
                    else
                    {
                        _17362 = 1.0;
                    }
                    float _17343;
                    do
                    {
                        if (_335._m29[_17208]._m3 == 0)
                        {
                            _17343 = 1.0;
                            break;
                        }
                        float2 _7151 = float2(1.0) / float2(int3(_1740.get_width(), _1740.get_height(), _1740.get_array_size()).xy);
                        bool _17335;
                        float _17344;
                        int _17319 = 0;
                        for (;;)
                        {
                            if (_17319 < _335._m29[_17208]._m3)
                            {
                                int _7234 = _17319 / 4;
                                int _7236 = spvSMod(_17319, 4);
                                float4 _7252 = _335._m29[_17208]._m7[_17319] * float4(_3548._m0 + (_4565 * _335._m29[_17208]._m2[_7234][_7236]), 1.0);
                                float _7255 = _7252.x * 0.5;
                                float _7256 = _7255 + 0.5;
                                float _7259 = _7252.y * 0.5;
                                float _7260 = 0.5 - _7259;
                                float _7262 = _7252.z;
                                float3 _7263 = float3(_7256, _7260, _7262);
                                float _7279 = _7151.x * 2.0;
                                float _7280 = fast::min(fast::min(_7256, _7260), fast::min(0.5 - _7255, _7259 + 0.5)) - _7279;
                                if ((isunordered(_7280, 0.0) || _7280 < 0.0))
                                {
                                    _17319++;
                                    continue;
                                }
                                float _7328 = float(_335._m29[_17208]._m4 + _17319);
                                int _17320;
                                float _17321;
                                _17321 = 0.0;
                                _17320 = -1;
                                float _17342;
                                for (; _17320 <= 1; _17321 = _17342, _17320++)
                                {
                                    _17342 = _17321;
                                    for (int _17340 = -1; _17340 <= 1; )
                                    {
                                        float4 _7355 = float4(_7263.xy + (float2(float(_17320), float(_17340)) * _7151), _7328, _7262);
                                        _17342 += _1740.sample_compare(_1740Smplr, _7355.xy, uint(rint(_7355.z)), _7262);
                                        _17340++;
                                        continue;
                                    }
                                }
                                float _7369 = _17321 * 0.111111111938953399658203125;
                                int _7300 = _17319 + 1;
                                bool _7306 = _335._m29[_17208]._m6 > 0.0;
                                float _17322;
                                if ((_7300 == _335._m29[_17208]._m3) && _7306)
                                {
                                    _17322 = mix(1.0, _7369, fast::clamp(_7280 / _335._m29[_17208]._m6, 0.0, 1.0));
                                }
                                else
                                {
                                    _17322 = _7369;
                                }
                                float _7176 = _7280 * 10.0;
                                bool _7178 = _7176 < 1.0;
                                bool _7185;
                                if (_7178)
                                {
                                    _7185 = _7300 < _335._m29[_17208]._m3;
                                }
                                else
                                {
                                    _7185 = _7178;
                                }
                                float _17332;
                                if (_7185)
                                {
                                    float4 _7394 = _335._m29[_17208]._m7[_7300] * float4(_3548._m0 + (_4565 * _335._m29[_17208]._m2[_7300 / 4][spvSMod(_7300, 4)]), 1.0);
                                    float _7397 = _7394.x * 0.5;
                                    float _7398 = _7397 + 0.5;
                                    float _7401 = _7394.y * 0.5;
                                    float _7402 = 0.5 - _7401;
                                    float _7404 = _7394.z;
                                    float3 _7405 = float3(_7398, _7402, _7404);
                                    float _7422 = fast::min(fast::min(_7398, _7402), fast::min(0.5 - _7397, _7401 + 0.5)) - _7279;
                                    float _17333;
                                    if (_7422 >= 0.0)
                                    {
                                        float _7470 = float(_335._m29[_17208]._m4 + _7300);
                                        int _17327;
                                        float _17328;
                                        _17328 = 0.0;
                                        _17327 = -1;
                                        float _17339;
                                        for (; _17327 <= 1; _17328 = _17339, _17327++)
                                        {
                                            _17339 = _17328;
                                            for (int _17337 = -1; _17337 <= 1; )
                                            {
                                                float4 _7497 = float4(_7405.xy + (float2(float(_17327), float(_17337)) * _7151), _7470, _7404);
                                                _17339 += _1740.sample_compare(_1740Smplr, _7497.xy, uint(rint(_7497.z)), _7404);
                                                _17337++;
                                                continue;
                                            }
                                        }
                                        float _7511 = _17328 * 0.111111111938953399658203125;
                                        float _17329;
                                        if (((_17319 + 2) == _335._m29[_17208]._m3) && _7306)
                                        {
                                            _17329 = mix(1.0, _7511, fast::clamp(_7422 / _335._m29[_17208]._m6, 0.0, 1.0));
                                        }
                                        else
                                        {
                                            _17329 = _7511;
                                        }
                                        _17333 = mix(_17329, _17322, _7176);
                                    }
                                    else
                                    {
                                        float _17334;
                                        if (_7306)
                                        {
                                            _17334 = mix(1.0, _17322, _7176);
                                        }
                                        else
                                        {
                                            _17334 = _17322;
                                        }
                                        _17333 = _17334;
                                    }
                                    _17332 = _17333;
                                }
                                else
                                {
                                    _17332 = _17322;
                                }
                                _17344 = _17332;
                                _17335 = true;
                                break;
                            }
                            else
                            {
                                _17344 = _17348;
                                _17335 = false;
                                break;
                            }
                        }
                        if (_17335)
                        {
                            _17343 = _17344;
                            break;
                        }
                        _17343 = 1.0;
                        break;
                    } while(false);
                    float _7026 = _17362 * _17343;
                    if (_7026 <= 0.0)
                    {
                        _18118 = _17343;
                        _17973 = _17210;
                        _17972 = _17209;
                        continue;
                    }
                    float3 _7531 = (_335._m29[_17208]._m1.xyz * _335._m29[_17208]._m1.w) * _335._m13;
                    float3 _7544 = powr(fast::max(mix(float3(dot(_7531, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _7531, float3(_335._m14)), float3(0.0)), float3(2.2000000476837158203125));
                    float _7563 = fast::max(0.0, _6984);
                    float3 _7568 = fast::normalize(_6980 + _3553);
                    float _7581 = fast::max(0.0, dot(_3553, _17140));
                    float _7583 = _17139.w + 2.0;
                    float _7584 = 2.0 / _7583;
                    float _7590 = 1.0 - _7584;
                    float _7643 = 1.0 - fast::clamp(fast::max(0.0, dot(_7568, _3553)), 0.0, 1.0);
                    float _7646 = _7643 * _7643;
                    _18118 = _17343;
                    _17973 = _17210 + ((_7544 * _17316) * _7026);
                    _17972 = _17209 + (((_7544 * _7026) * (_15713.xyz + (fast::max(float3(0.0), float3(fast::clamp(50.0 * fast::max(_4295, fast::max(_4297, _4299)), 0.0, 1.0)) - _15713.xyz) * ((_7646 * _7646) * _7643)))) * ((((_7583 * 0.5) * powr(fast::max(0.0, dot(_7568, _17140)), _17139.w)) * (0.5 / fast::max((_7581 * sqrt(((_7563 * _7563) * _7590) + _7584)) + (_7563 * sqrt(((_7581 * _7581) * _7590) + _7584)), 9.9999997473787516355514526367188e-05))) * _7563));
                }
                _17236 = _17140;
                _17232 = _15713;
                _17217 = _17209;
                _17212 = _17210;
                _17211 = _4619;
            }
            else
            {
                _17236 = _16313;
                _17232 = _16338;
                _17217 = float3(0.0);
                _17212 = float3(0.0);
                _17211 = float3(0.0);
            }
            float3 _17226;
            float3 _17227;
            float3 _17228;
            if (_4169 > 0.0)
            {
                float3 _4207 = float3(_4169);
                bool _7694;
                if (_3568)
                {
                    _7694 = (_1038._m7 & 120) == 0;
                }
                else
                {
                    _7694 = _3568;
                }
                float3 _7697 = fast::normalize(_3548._m1);
                float3 _17214;
                _17214 = float3(0.0);
                float3 _17974;
                for (int _17213 = 0; _17213 < _335._m27; _17214 = _17974, _17213++)
                {
                    float _7710 = dot(_335._m29[_17213]._m0.xyz, _7697);
                    float _17294;
                    if (_7694)
                    {
                        _17294 = fast::max(0.0, _7710);
                    }
                    else
                    {
                        _17294 = abs(_7710);
                    }
                    if (_17294 <= 0.0)
                    {
                        _17974 = _17214;
                        continue;
                    }
                    float _17296;
                    if (_335._m29[_17213]._m5 > 0.0)
                    {
                        _17296 = mix(1.0, _1625.sample(_1625Smplr, (((_3548._m0.xy + (_335._m41.xy * (_335._m41.z - _3548._m0.z))) - _335._m40.xy) * _335._m40.zw), level(0.0)).x, _335._m29[_17213]._m5 * fast::clamp(1.0 - ((_3548._m0.z - _335._m41.z) * _335._m41.w), 0.0, 1.0));
                    }
                    else
                    {
                        _17296 = 1.0;
                    }
                    float _17309;
                    if (_17296 > 0.0)
                    {
                        float _17299;
                        do
                        {
                            int _7826 = _335._m29[_17213]._m3 - 1;
                            if (_7826 < 0)
                            {
                                _17299 = 1.0;
                                break;
                            }
                            float4 _7907 = _335._m29[_17213]._m7[_7826] * float4(_3548._m0 + (_7697 * _335._m29[_17213]._m2[_7826 / 4][spvSMod(_7826, 4)]), 1.0);
                            float _7910 = _7907.x * 0.5;
                            float _7911 = _7910 + 0.5;
                            float _7914 = _7907.y * 0.5;
                            float _7915 = 0.5 - _7914;
                            float _7917 = _7907.z;
                            float _7935 = fast::min(fast::min(_7911, _7915), fast::min(0.5 - _7910, _7914 + 0.5)) - ((float2(1.0) / float2(int3(_1740.get_width(), _1740.get_height(), _1740.get_array_size()).xy)).x * 2.0);
                            if ((isunordered(_7935, 0.0) || _7935 < 0.0))
                            {
                                _17299 = 1.0;
                                break;
                            }
                            float4 _7862 = float4(_7911, _7915, float(_335._m29[_17213]._m4 + _7826), _7917);
                            float _7864 = _1740.sample_compare(_1740Smplr, _7862.xy, uint(rint(_7862.z)), _7917);
                            float _17298;
                            if (_335._m29[_17213]._m6 > 0.0)
                            {
                                _17298 = mix(1.0, _7864, fast::clamp(_7935 / _335._m29[_17213]._m6, 0.0, 1.0));
                            }
                            else
                            {
                                _17298 = _7864;
                            }
                            _17299 = _17298;
                            break;
                        } while(false);
                        _17309 = _17296 * _17299;
                    }
                    else
                    {
                        _17309 = _17296;
                    }
                    float3 _7957 = (_335._m29[_17213]._m1.xyz * _335._m29[_17213]._m1.w) * _335._m13;
                    _17974 = _17214 + ((powr(fast::max(mix(float3(dot(_7957, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _7957, float3(_335._m14)), float3(0.0)), float3(2.2000000476837158203125)) * _17294) * _17309);
                }
                _17228 = mix(_17211, _3548._m9, _4207);
                _17227 = mix(_17212, _3548._m10 + _17214, _4207);
                _17226 = _17217 * (1.0 - _4169);
            }
            else
            {
                _17228 = _17211;
                _17227 = _17212;
                _17226 = _17217;
            }
            float _4147 = 1.0 - (in.m_3487 * _335._m16);
            float4 _3704 = out.m_3542;
            float3 _7991 = powr(fast::max((powr(fast::max(_3704.xyz, float3(0.0)), float3(2.2000000476837158203125)) * ((_17228 * _4147) + _17227)) + _17226, float3(0.0)), float3(0.4545454680919647216796875));
            out.m_3542.x = _7991.x;
            out.m_3542.y = _7991.y;
            out.m_3542.z = _7991.z;
            if ((_1038._m7 & 65536) != int(0u))
            {
                float3 _17279;
                do
                {
                    float _8019 = 1.0 - _4169;
                    if (_8019 <= 0.0)
                    {
                        _17279 = out.m_3542.xyz;
                        break;
                    }
                    float3 _8030 = float3(_3548._m6, 2.0);
                    float4 _8031 = _1013.sample(_1013Smplr, _8030.xy, uint(rint(_8030.z)));
                    float3x3 _8043 = transpose(float3x3(_335._m2[0].xyz, _335._m2[1].xyz, _335._m2[2].xyz));
                    float3 _8050 = _8043 * reflect(-_3553, _17236);
                    float _8116 = _8050.z;
                    float _8142 = fast::max(dot(_8050, _335._m31.xyz), 0.0);
                    float _8146 = 1.0 - abs(_8116);
                    float _17276;
                    do
                    {
                        if (_335._m7.z <= 0.0)
                        {
                            _17276 = 0.0;
                            break;
                        }
                        float3 _8201 = fast::normalize(_8050);
                        float _8203 = _8201.z;
                        float _17275;
                        if (_8203 > 0.0)
                        {
                            float3 _8267 = -(_8043 * _335._m2[3].xyz);
                            float _8207 = _8267.z;
                            _17275 = fast::clamp((fast::max(_335._m35 - _8207, 0.0) + (_335._m37 * exp((-fast::max(fast::max(_8207, _335._m35) - _335._m35, 0.0)) / _335._m37))) / (_8203 * _335._m7.y), 0.0, 1.0);
                        }
                        else
                        {
                            _17275 = 1.0;
                        }
                        _17276 = ((_335._m6.w * _335._m34) * (1.0 - smoothstep(0.0, _335._m7.z, _8203))) * mix(_17275, 1.0, _335._m36);
                        break;
                    } while(false);
                    float3 _17278;
                    _17278 = float3(0.0);
                    for (int _17277 = 0; _17277 < _335._m27; )
                    {
                        float3 _8331 = (_335._m29[_17277]._m1.xyz * _335._m29[_17277]._m1.w) * _335._m13;
                        _17278 += (powr(fast::max(mix(float3(dot(_8331, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _8331, float3(_335._m14)), float3(0.0)), float3(2.2000000476837158203125)) * fast::max(_335._m29[_17277]._m0.z, 0.0));
                        _17277++;
                        continue;
                    }
                    float3 _8067 = mix(_17278 * float3(0.1500000059604644775390625, 0.1599999964237213134765625, 0.0900000035762786865234375), powr(fast::max(mix((_908.sample(_908Smplr, float3(-_8050.x, _8050.y, _8116), level(fast::clamp(7.0 - log2(_17232.w + 1.0), 0.0, 6.0))).xyz * _335._m30.xyz) + (_335._m33.xyz * ((((((_8142 * _8142) * _8142) * _8142) * _8146) * _8146) + (0.5 * powr(_8142, 64.0)))), _335._m6.xyz, float3(fast::max(_17276, _335._m6.w * _335._m30.w))), float3(0.0)), float3(2.2000000476837158203125)), float3(smoothstep(-0.100000001490116119384765625, 0.100000001490116119384765625, _8116)));
                    float _8352 = 1.0 - fast::clamp(dot(_17236, _3553), 0.0, 1.0);
                    float _8355 = _8352 * _8352;
                    _17279 = powr(fast::max(powr(fast::max(out.m_3542.xyz, float3(0.0)), float3(2.2000000476837158203125)) + (((((_17232.xyz + (fast::max(float3(0.0), float3(fast::clamp(50.0 * fast::max(_17232.x, fast::max(_17232.y, _17232.z)), 0.0, 1.0)) - _17232.xyz) * ((_8355 * _8355) * _8352))) * mix(float3(dot(_8067, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _8067, float3(0.1500000059604644775390625))) * powr(_8031.w, 4.0)) * _4147) * _8019), float3(0.0)), float3(0.4545454680919647216796875));
                    break;
                } while(false);
                out.m_3542.x = _17279.x;
                out.m_3542.y = _17279.y;
                out.m_3542.z = _17279.z;
            }
            float4 _3738 = out.m_3542;
            float _8396 = _335._m6.w * _335._m34;
            float3 _8470 = transpose(float3x3(_335._m2[0].xyz, _335._m2[1].xyz, _335._m2[2].xyz)) * _335._m2[3].xyz;
            float3 _8471 = -_8470;
            float _8423 = _8471.z;
            float _8427 = fast::min(_8423, _3548._m0.z);
            float _8431 = fast::max(_8423, _3548._m0.z);
            float _8434 = _8431 - _8427;
            float _17285;
            if (_8434 > 1.0)
            {
                _17285 = ((fast::min(_8431, _335._m35) - fast::min(_8427, _335._m35)) + (_335._m37 * (exp((-fast::max(fast::max(_8427, _335._m35) - _335._m35, 0.0)) / _335._m37) - exp((-fast::max(fast::max(_8431, _335._m35) - _335._m35, 0.0)) / _335._m37)))) / _8434;
            }
            else
            {
                _17285 = exp((-fast::max((0.5 * (_8427 + _8431)) - _335._m35, 0.0)) / _335._m37);
            }
            float3 _3751 = mix(_3738.xyz, _335._m6.xyz, float3(_8396 * smoothstep(_335._m7.x, fast::max(_335._m7.y, _335._m7.x + 1.0), _3558 * mix(_17285, 1.0, _335._m36))));
            out.m_3542.x = _3751.x;
            out.m_3542.y = _3751.y;
            out.m_3542.z = _3751.z;
            float _17290;
            do
            {
                if (_335._m6.w <= 0.0)
                {
                    _17290 = 0.0;
                    break;
                }
                float _17286;
                do
                {
                    if (_335._m28.y <= 0.0)
                    {
                        _17286 = 0.0;
                        break;
                    }
                    _17286 = smoothstep(_335._m28.x, fast::max(_335._m28.y, _335._m28.x + 1.0), distance(_8471, _3548._m0));
                    break;
                } while(false);
                float _17289;
                do
                {
                    if (_335._m7.w <= 0.0)
                    {
                        _17289 = 0.0;
                        break;
                    }
                    float _17288;
                    _17288 = 0.0;
                    for (int _17287 = 0; _17287 < 16; )
                    {
                        float2 _8638 = mix(_8471.xy, _3548._m0.xy, float2((float(_17287) + 0.5) * 0.0625));
                        float2 _8649 = fast::min(_8638 - _335._m8.xy, _335._m8.zw - _8638);
                        _17288 += (1.0 - smoothstep(0.0, _335._m7.w, fast::min(_8649.x, _8649.y)));
                        _17287++;
                        continue;
                    }
                    _17289 = 1.0 - exp(-(((_17288 * 0.375) * distance(_8471.xy, _3548._m0.xy)) / _335._m7.w));
                    break;
                } while(false);
                _17290 = _335._m6.w * fast::max(_17286, _17289);
                break;
            } while(false);
            if (_17290 > 0.0)
            {
                float4 _3767 = out.m_3542;
                float3 _8689 = fast::normalize(_3548._m0 + _8470);
                float4 _8723 = _908.sample(_908Smplr, float3(-_8689.x, _8689.yz));
                float _8746 = fast::max(dot(_8689, _335._m31.xyz), 0.0);
                float _8750 = 1.0 - abs(_8689.z);
                float _17292;
                do
                {
                    if (_335._m7.z <= 0.0)
                    {
                        _17292 = 0.0;
                        break;
                    }
                    float3 _8805 = fast::normalize(_8689);
                    float _8807 = _8805.z;
                    float _17291;
                    if (_8807 > 0.0)
                    {
                        _17291 = fast::clamp((fast::max(_335._m35 - _8423, 0.0) + (_335._m37 * exp((-fast::max(fast::max(_8423, _335._m35) - _335._m35, 0.0)) / _335._m37))) / (_8807 * _335._m7.y), 0.0, 1.0);
                    }
                    else
                    {
                        _17291 = 1.0;
                    }
                    _17292 = (_8396 * (1.0 - smoothstep(0.0, _335._m7.z, _8807))) * mix(_17291, 1.0, _335._m36);
                    break;
                } while(false);
                float3 _3775 = mix(_3767.xyz, mix((_8723.xyz * _335._m30.xyz) + (_335._m33.xyz * ((((((_8746 * _8746) * _8746) * _8746) * _8750) * _8750) + (0.5 * powr(_8746, 64.0)))), _335._m6.xyz, float3(fast::max(_17292, _335._m6.w * _335._m30.w))), float3(_17290));
                out.m_3542.x = _3775.x;
                out.m_3542.y = _3775.y;
                out.m_3542.z = _3775.z;
            }
        }
        else
        {
            float4 _16286;
            if ((_1038._m13 & 33554432) == 33554432)
            {
                float3 _8937 = transpose(float3x3(_335._m2[0].xyz, _335._m2[1].xyz, _335._m2[2].xyz)) * _335._m2[3].xyz;
                float3 _8938 = -_8937;
                float3 _8893 = fast::normalize(_3548._m0 + _8937);
                float3 _8898 = faceforward(fast::normalize(_3548._m1), _8893, _3548._m1);
                float _8903 = fast::clamp(1.0 + dot(_8898, _8893), 0.0, 1.0);
                float3 _8906 = reflect(_8893, _8898);
                float4 _8954 = _908.sample(_908Smplr, float3(-_8906.x, _8906.yz));
                float _8977 = fast::max(dot(_8906, _335._m31.xyz), 0.0);
                float _8981 = 1.0 - abs(_8906.z);
                float _16285;
                do
                {
                    if (_335._m7.z <= 0.0)
                    {
                        _16285 = 0.0;
                        break;
                    }
                    float3 _9036 = fast::normalize(_8906);
                    float _9038 = _9036.z;
                    float _16284;
                    if (_9038 > 0.0)
                    {
                        float _9042 = _8938.z;
                        _16284 = fast::clamp((fast::max(_335._m35 - _9042, 0.0) + (_335._m37 * exp((-fast::max(fast::max(_9042, _335._m35) - _335._m35, 0.0)) / _335._m37))) / (_9038 * _335._m7.y), 0.0, 1.0);
                    }
                    else
                    {
                        _16284 = 1.0;
                    }
                    _16285 = ((_335._m6.w * _335._m34) * (1.0 - smoothstep(0.0, _335._m7.z, _9038))) * mix(_16284, 1.0, _335._m36);
                    break;
                } while(false);
                float3 _8965 = mix((_8954.xyz * _335._m30.xyz) + (_335._m33.xyz * ((((((_8977 * _8977) * _8977) * _8977) * _8981) * _8981) + (0.5 * powr(_8977, 64.0)))), _335._m6.xyz, float3(fast::max(_16285, _335._m6.w * _335._m30.w)));
                _16286 = float4(_8965, mix(0.07999999821186065673828125, 1.0, (((_8903 * _8903) * _8903) * _8903) * _8903)) * _3548._m8;
            }
            else
            {
                float4 _16283;
                do
                {
                    if ((_1038._m13 & 2048) == 2048)
                    {
                        _16283 = mix(_1144.sample(_1144Smplr, _3548._m6), _1148.sample(_1148Smplr, _3548._m6), float4(_1038._m20));
                        break;
                    }
                    _16283 = _1144.sample(_1144Smplr, _3548._m6);
                    break;
                } while(false);
                _16286 = _16283 * _3548._m8;
            }
            float4 _16289;
            if (_335._m26 == 2)
            {
                float3 _16287;
                do
                {
                    int3 _9200 = clamp(int3(floor(((_3548._m0 - _335._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_335._m5._m3.xyz) - int3(1));
                    int _9227 = (((((_9200.z * int(_335._m5._m3.y)) + _9200.y) * int(_335._m5._m3.x)) + _9200.x) * 2) + 1;
                    if (_1357._m0[_9227] < 3)
                    {
                        _16287 = float3(0.0, 0.20000000298023223876953125, 1.0);
                        break;
                    }
                    else
                    {
                        if (_1357._m0[_9227] < 6)
                        {
                            _16287 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                            break;
                        }
                        else
                        {
                            if (_1357._m0[_9227] < 9)
                            {
                                _16287 = float3(1.0, 0.60000002384185791015625, 0.0);
                                break;
                            }
                        }
                    }
                    _16287 = float3(1.0, 0.100000001490116119384765625, 0.0);
                    break;
                } while(false);
                float3 _9149 = _16287 * (0.5 + dot(_16286.xyz, float3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625)));
                float4 _15988 = _16286;
                _15988.x = _9149.x;
                _15988.y = _9149.y;
                _15988.z = _9149.z;
                _16289 = _15988;
            }
            else
            {
                _16289 = _16286;
            }
            out.m_3542 = _16289;
            if ((_1038._m13 & 65536) == 65536)
            {
                float _9264 = fast::clamp((_3558 - _335._m17) * 0.0078125, 0.0, 1.0);
                float3 _16481;
                float3 _16482;
                float3 _16487;
                if (_9264 < 1.0)
                {
                    float4 _16409;
                    float3 _16410;
                    if ((_1038._m13 & 131072) == 131072)
                    {
                        float _9341 = powr(1.0 + _1038._m10, 4.0);
                        _16410 = fast::normalize(_3548._m3);
                        _16409 = float4(_16289.xyz * powr(8.0 / (_9341 + 2.0), 0.4545454680919647216796875), _9341);
                    }
                    else
                    {
                        float3 _9403 = float3(_3548._m6, 1.0);
                        float3 _9414 = float3(_1038._m9, _1038._m9, 1.0);
                        float3 _9437 = float3(_3548._m6, 2.0);
                        float4 _9438 = _1013.sample(_1013Smplr, _9437.xy, uint(rint(_9437.z)));
                        float2 _9459;
                        _9459.x = _1013.calculate_clamped_lod(_1013Smplr, _3548._m6);
                        _9459.y = _1013.calculate_unclamped_lod(_1013Smplr, _3548._m6);
                        float _9481 = powr(1.0 + (_1038._m10 * _9438.w), 4.0);
                        _16410 = fast::normalize(float3x3(_3548._m4, _3548._m5, _3548._m3) * (((_1013.sample(_1013Smplr, _9403.xy, uint(rint(_9403.z))).xyz * 2.0) - float3(1.0)) * _9414));
                        _16409 = float4(_9438.xyz, _9481 * fast::min(1.0 / (1.0 + (_9481 * ((1.0 / fast::clamp(length(((_1013.sample(_1013Smplr, _9403.xy, uint(rint(_9403.z)), level(0.0)).xyz * 2.0) - float3(1.0)) * _9414), 0.0, 1.0)) - 1.0))), 1.0 / (1.0 + (_9481 * ((1.0 / fast::clamp(length(((_1013.sample(_1013Smplr, _9403.xy, uint(rint(_9403.z)), level(fast::max(1.0, _9459.x))).xyz * 2.0) - float3(1.0)) * _9414), 0.0, 1.0)) - 1.0)))));
                    }
                    float3 _9537 = powr(fast::max(_16409.xyz, float3(0.0)), float3(2.2000000476837158203125));
                    float _9390 = _9537.x;
                    float4 _15995;
                    _15995.x = _9390;
                    float _9392 = _9537.y;
                    _15995.y = _9392;
                    float _9394 = _9537.z;
                    _15995.z = _9394;
                    float _9545 = fract(sin(dot(_3548._m0, float3(12.98980045318603515625, 78.233001708984375, 45.16400146484375))) * 43758.546875) * 6.28318500518798828125;
                    float _9276 = sin(_9545);
                    float _9278 = cos(_9545);
                    float3 _9660 = fast::normalize(_3548._m1);
                    float _9681 = 0.5 * _9660.z;
                    float4 _9719 = _1446.sample(_1446Smplr, _3548._m7);
                    float4 _9726 = _1446.sample(_1446Smplr, _3548._m7);
                    float _9691 = fast::max(0.25, _9719.y) * (1.0 - (_9726.x * _335._m16));
                    float3 _16412;
                    _16412 = float3(0.0);
                    for (int _16411 = 0; _16411 < _335._m27; )
                    {
                        float3 _9779 = (_335._m29[_16411]._m1.xyz * _335._m29[_16411]._m1.w) * _335._m13;
                        _16412 += (powr(fast::max(mix(float3(dot(_9779, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _9779, float3(_335._m14)), float3(0.0)), float3(2.2000000476837158203125)) * fast::max(_335._m29[_16411]._m0.z, 0.0));
                        _16411++;
                        continue;
                    }
                    float3 _9714 = (powr(fast::max((powr(float3(2.0) + _908.sample(_908Smplr, _9660, level(6.0)).xyz, float3(2.0)) * float3(_335._m12)) * _9691, float3(0.0)), float3(2.2000000476837158203125)) * mix(0.5, 1.0, 0.5 + _9681)) + (((_16412 * float3(0.1500000059604644775390625, 0.1599999964237213134765625, 0.0900000035762786865234375)) * powr(fast::max(float3(_9691), float3(0.0)), float3(2.2000000476837158203125))) * (0.5 - _9681));
                    float3 _16424;
                    float3 _16427;
                    if (_335._m23 == 0)
                    {
                        int3 _9820 = clamp(int3(floor(((_3548._m0 - _335._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_335._m5._m3.xyz) - int3(1));
                        int _9841 = ((((_9820.z * int(_335._m5._m3.y)) + _9820.y) * int(_335._m5._m3.x)) + _9820.x) * 2;
                        int _9847 = _9841 + 1;
                        float3 _16425;
                        float3 _16428;
                        _16428 = float3(0.0);
                        _16425 = float3(0.0);
                        float3 _17046;
                        float3 _17047;
                        for (int _16413 = 0; _16413 < _1357._m0[_9847]; _16428 = _17047, _16425 = _17046, _16413++)
                        {
                            int _9590 = _1357._m0[_9841] + _16413;
                            do
                            {
                                float3 _9884 = _2922._m1[_1374._m0[_9590]]._m0.xyz - _3548._m0;
                                float _9893 = fast::clamp(1.0 - (length(_9884) / _2922._m1[_1374._m0[_9590]]._m0.w), 0.0, 1.0);
                                if (_9893 <= 0.0)
                                {
                                    _17047 = _16428;
                                    _17046 = _16425;
                                    break;
                                }
                                float3 _9907 = fast::normalize(_335._m2 * float4(_9884, 0.0)).xyz;
                                float _9922 = dot(_9907, _16410);
                                float _16894;
                                if ((((_1038._m7 & 112) != int(0u)) || ((_1038._m7 & 8) != int(0u))) || (_1038._m13 != 0))
                                {
                                    _16894 = abs(_9922);
                                }
                                else
                                {
                                    _16894 = fast::max(0.0, _9922);
                                }
                                if ((_9893 * _16894) <= 0.0)
                                {
                                    _17047 = _16428;
                                    _17046 = _16425;
                                    break;
                                }
                                float3 _9994 = (_2922._m1[_1374._m0[_9590]]._m1.xyz * _2922._m1[_1374._m0[_9590]]._m1.w) * _335._m13;
                                float3 _10007 = powr(fast::max(mix(float3(dot(_9994, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _9994, float3(_335._m14)) * _9893, float3(0.0)), float3(2.2000000476837158203125));
                                float _16952;
                                do
                                {
                                    if (_2922._m1[_1374._m0[_9590]]._m2.x < 0.0)
                                    {
                                        _16952 = 1.0;
                                        break;
                                    }
                                    float2 _10070 = float2(int2(_2170.get_width(), _2170.get_height()));
                                    float2 _10077 = _2922._m1[_1374._m0[_9590]]._m2 / _10070;
                                    float3 _10087 = _3548._m0 - _2922._m1[_1374._m0[_9590]]._m0.xyz;
                                    float _10099 = ((_2922._m1[_1374._m0[_9590]]._m0.w * 3.0) * (length(_10087) / _2922._m1[_1374._m0[_9590]]._m0.w)) * 0.004999999888241291046142578125;
                                    float3 _10121 = (_3548._m0 + ((_3548._m1 * _10099) * (1.0 - fast::max(dot(_3548._m1, fast::normalize(-_10087)), 0.0)))) - _2922._m1[_1374._m0[_9590]]._m0.xyz;
                                    float _10127 = length(_10121) / _2922._m1[_1374._m0[_9590]]._m0.w;
                                    float3 _10258 = abs(_10121);
                                    float _10260 = _10258.x;
                                    float _10262 = _10258.y;
                                    bool _10263 = _10260 >= _10262;
                                    bool _10271;
                                    if (_10263)
                                    {
                                        _10271 = _10260 >= _10258.z;
                                    }
                                    else
                                    {
                                        _10271 = _10263;
                                    }
                                    int _16897;
                                    if (_10271)
                                    {
                                        _16897 = (_10121.x > 0.0) ? 0 : 1;
                                    }
                                    else
                                    {
                                        bool _10297 = _10262 >= _10260;
                                        bool _10305;
                                        if (_10297)
                                        {
                                            _10305 = _10262 >= _10258.z;
                                        }
                                        else
                                        {
                                            _10305 = _10297;
                                        }
                                        int _16899;
                                        if (_10305)
                                        {
                                            _16899 = (_10121.y > 0.0) ? 2 : 3;
                                        }
                                        else
                                        {
                                            _16899 = (_10121.z > 0.0) ? 4 : 5;
                                        }
                                        _16897 = _16899;
                                    }
                                    float3 _16902;
                                    float3 _16907;
                                    if (_16897 == 0)
                                    {
                                        _16907 = float3(0.0, -1.0, 0.0);
                                        _16902 = float3(0.0, 0.0, -1.0);
                                    }
                                    else
                                    {
                                        float3 _16903;
                                        float3 _16908;
                                        if (_16897 == 1)
                                        {
                                            _16908 = float3(0.0, -1.0, 0.0);
                                            _16903 = float3(0.0, 0.0, 1.0);
                                        }
                                        else
                                        {
                                            float3 _16904;
                                            float3 _16909;
                                            if (_16897 == 2)
                                            {
                                                _16909 = float3(0.0, 0.0, 1.0);
                                                _16904 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                bool _10369 = _16897 == 3;
                                                float3 _16905;
                                                if (_10369)
                                                {
                                                    _16905 = float3(1.0, 0.0, 0.0);
                                                }
                                                else
                                                {
                                                    _16905 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_16897 == 4));
                                                }
                                                _16909 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_10369));
                                                _16904 = _16905;
                                            }
                                            _16908 = _16909;
                                            _16903 = _16904;
                                        }
                                        _16907 = _16908;
                                        _16902 = _16903;
                                    }
                                    float2 _10139 = float2(0.5) / _10070;
                                    float2 _10142 = _10077 + _10139;
                                    float2 _10148 = (_10077 + float2(0.03125)) - _10139;
                                    float _10155 = _9893 * fast::clamp(1.0 - (_3558 * 0.00048828125), 0.0, 1.0);
                                    int _16912;
                                    if (_10155 > 0.300000011920928955078125)
                                    {
                                        _16912 = 1;
                                    }
                                    else
                                    {
                                        _16912 = (_10155 > 0.100000001490116119384765625) ? 2 : 4;
                                    }
                                    int _10168 = max(1, (_335._m18 / _16912));
                                    float _16914;
                                    _16914 = 0.0;
                                    float _10242;
                                    for (int _16913 = 0; _16913 < _10168; _16914 = _10242, _16913++)
                                    {
                                        float3 _10214 = _10121 + (((_16902 * ((_9278 * _2437[_16913].x) - (_9276 * _2437[_16913].y))) - (_16907 * ((_9276 * _2437[_16913].x) + (_9278 * _2437[_16913].y)))) * _10099);
                                        float3 _10386 = abs(_10214);
                                        float _10388 = _10386.x;
                                        float _10390 = _10386.y;
                                        bool _10391 = _10388 >= _10390;
                                        bool _10399;
                                        if (_10391)
                                        {
                                            _10399 = _10388 >= _10386.z;
                                        }
                                        else
                                        {
                                            _10399 = _10391;
                                        }
                                        float _16915;
                                        float _16920;
                                        float _16925;
                                        int _16930;
                                        if (_10399)
                                        {
                                            bool _10405 = _10214.x > 0.0;
                                            float _16916;
                                            if (_10405)
                                            {
                                                _16916 = -_10214.z;
                                            }
                                            else
                                            {
                                                _16916 = _10214.z;
                                            }
                                            _16930 = _10405 ? 0 : 1;
                                            _16925 = _10388;
                                            _16920 = -_10214.y;
                                            _16915 = _16916;
                                        }
                                        else
                                        {
                                            bool _10425 = _10390 >= _10388;
                                            bool _10433;
                                            if (_10425)
                                            {
                                                _10433 = _10390 >= _10386.z;
                                            }
                                            else
                                            {
                                                _10433 = _10425;
                                            }
                                            float _16917;
                                            float _16922;
                                            float _16927;
                                            int _16932;
                                            if (_10433)
                                            {
                                                bool _10439 = _10214.y > 0.0;
                                                float _16923;
                                                if (_10439)
                                                {
                                                    _16923 = _10214.z;
                                                }
                                                else
                                                {
                                                    _16923 = -_10214.z;
                                                }
                                                _16932 = _10439 ? 2 : 3;
                                                _16927 = _10390;
                                                _16922 = _16923;
                                                _16917 = _10214.x;
                                            }
                                            else
                                            {
                                                bool _10457 = _10214.z > 0.0;
                                                float _16919;
                                                if (_10457)
                                                {
                                                    _16919 = _10214.x;
                                                }
                                                else
                                                {
                                                    _16919 = -_10214.x;
                                                }
                                                _16932 = _10457 ? 4 : 5;
                                                _16927 = _10386.z;
                                                _16922 = -_10214.y;
                                                _16917 = _16919;
                                            }
                                            _16930 = _16932;
                                            _16925 = _16927;
                                            _16920 = _16922;
                                            _16915 = _16917;
                                        }
                                        float2 _10482 = (float2(_16915, _16920) / float2(2.0 * _16925)) + float2(0.5);
                                        _10482.y = 1.0 - _10482.y;
                                        float3 _10238 = float3(fast::clamp(_10077 + (_10482 * float2(0.03125)), _10142, _10148), _10127);
                                        float _16935;
                                        do
                                        {
                                            if (_16930 == 0)
                                            {
                                                _16935 = _2170.sample_compare(_2170Smplr, _10238.xy, _10127);
                                                break;
                                            }
                                            else
                                            {
                                                if (_16930 == 1)
                                                {
                                                    _16935 = _2181.sample_compare(_2181Smplr, _10238.xy, _10127);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_16930 == 2)
                                                    {
                                                        _16935 = _2192.sample_compare(_2192Smplr, _10238.xy, _10127);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_16930 == 3)
                                                        {
                                                            _16935 = _2203.sample_compare(_2203Smplr, _10238.xy, _10127);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            if (_16930 == 4)
                                                            {
                                                                _16935 = _2214.sample_compare(_2214Smplr, _10238.xy, _10127);
                                                                break;
                                                            }
                                                            else
                                                            {
                                                                _16935 = _2221.sample_compare(_2221Smplr, _10238.xy, _10127);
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
                                        _10242 = _16914 + _16935;
                                    }
                                    _16952 = _16914 / float(_10168);
                                    break;
                                } while(false);
                                if (_16952 <= 0.0)
                                {
                                    _17047 = _16428;
                                    _17046 = _16425;
                                    break;
                                }
                                float _10557 = fast::max(0.0, _9922);
                                float3 _10562 = fast::normalize(_9907 + _3553);
                                float _10575 = fast::max(0.0, dot(_3553, _16410));
                                float _10577 = _16409.w + 2.0;
                                float _10578 = 2.0 / _10577;
                                float _10584 = 1.0 - _10578;
                                float _10637 = 1.0 - fast::clamp(fast::max(0.0, dot(_10562, _3553)), 0.0, 1.0);
                                float _10640 = _10637 * _10637;
                                _17047 = _16428 + ((_10007 * _16894) * _16952);
                                _17046 = _16425 + (((_10007 * _16952) * (_15995.xyz + (fast::max(float3(0.0), float3(fast::clamp(50.0 * fast::max(_9390, fast::max(_9392, _9394)), 0.0, 1.0)) - _15995.xyz) * ((_10640 * _10640) * _10637)))) * ((((_10577 * 0.5) * powr(fast::max(0.0, dot(_10562, _16410)), _16409.w)) * (0.5 / fast::max((_10575 * sqrt(((_10557 * _10557) * _10584) + _10578)) + (_10557 * sqrt(((_10575 * _10575) * _10584) + _10578)), 9.9999997473787516355514526367188e-05))) * _10557));
                                break;
                            } while(false);
                        }
                        _16427 = _16428;
                        _16424 = _16425;
                    }
                    else
                    {
                        _16427 = float3(0.0);
                        _16424 = float3(0.0);
                    }
                    float3 _16423;
                    float3 _16426;
                    _16426 = _16427;
                    _16423 = _16424;
                    spvUnsafeArray<uint4, 4> _9558;
                    float3 _17794;
                    float3 _17795;
                    for (int _16414 = 0; _16414 < _2952._m0; _16426 = _17795, _16423 = _17794, _16414++)
                    {
                        _9558[0] = _2959._m0[0u];
                        _9558[1] = _2959._m0[1u];
                        _9558[2] = _2959._m0[2u];
                        _9558[3] = _2959._m0[3u];
                        if ((_9558[_16414 >> 7][(_16414 >> 5) & 3] & (1u << uint(_16414 & 31))) != 0u)
                        {
                            float3 _16866;
                            float3 _16867;
                            do
                            {
                                float3 _10706 = _2952._m1[_16414]._m0.xyz - _3548._m0;
                                float _10715 = fast::clamp(1.0 - (length(_10706) / _2952._m1[_16414]._m0.w), 0.0, 1.0);
                                if (_10715 <= 0.0)
                                {
                                    _16867 = _16426;
                                    _16866 = _16423;
                                    break;
                                }
                                float3 _10729 = fast::normalize(_335._m2 * float4(_10706, 0.0)).xyz;
                                float _10744 = dot(_10729, _16410);
                                float _16714;
                                if ((((_1038._m7 & 112) != int(0u)) || ((_1038._m7 & 8) != int(0u))) || (_1038._m13 != 0))
                                {
                                    _16714 = abs(_10744);
                                }
                                else
                                {
                                    _16714 = fast::max(0.0, _10744);
                                }
                                if ((_10715 * _16714) <= 0.0)
                                {
                                    _16867 = _16426;
                                    _16866 = _16423;
                                    break;
                                }
                                float3 _10816 = (_2952._m1[_16414]._m1.xyz * _2952._m1[_16414]._m1.w) * _335._m13;
                                float3 _10829 = powr(fast::max(mix(float3(dot(_10816, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _10816, float3(_335._m14)) * _10715, float3(0.0)), float3(2.2000000476837158203125));
                                float _16772;
                                do
                                {
                                    if (_2952._m1[_16414]._m2.x < 0.0)
                                    {
                                        _16772 = 1.0;
                                        break;
                                    }
                                    float2 _10892 = float2(int2(_2170.get_width(), _2170.get_height()));
                                    float2 _10899 = _2952._m1[_16414]._m2 / _10892;
                                    float3 _10909 = _3548._m0 - _2952._m1[_16414]._m0.xyz;
                                    float _10921 = ((_2952._m1[_16414]._m0.w * 3.0) * (length(_10909) / _2952._m1[_16414]._m0.w)) * 0.004999999888241291046142578125;
                                    float3 _10943 = (_3548._m0 + ((_3548._m1 * _10921) * (1.0 - fast::max(dot(_3548._m1, fast::normalize(-_10909)), 0.0)))) - _2952._m1[_16414]._m0.xyz;
                                    float _10949 = length(_10943) / _2952._m1[_16414]._m0.w;
                                    float3 _11080 = abs(_10943);
                                    float _11082 = _11080.x;
                                    float _11084 = _11080.y;
                                    bool _11085 = _11082 >= _11084;
                                    bool _11093;
                                    if (_11085)
                                    {
                                        _11093 = _11082 >= _11080.z;
                                    }
                                    else
                                    {
                                        _11093 = _11085;
                                    }
                                    int _16717;
                                    if (_11093)
                                    {
                                        _16717 = (_10943.x > 0.0) ? 0 : 1;
                                    }
                                    else
                                    {
                                        bool _11119 = _11084 >= _11082;
                                        bool _11127;
                                        if (_11119)
                                        {
                                            _11127 = _11084 >= _11080.z;
                                        }
                                        else
                                        {
                                            _11127 = _11119;
                                        }
                                        int _16719;
                                        if (_11127)
                                        {
                                            _16719 = (_10943.y > 0.0) ? 2 : 3;
                                        }
                                        else
                                        {
                                            _16719 = (_10943.z > 0.0) ? 4 : 5;
                                        }
                                        _16717 = _16719;
                                    }
                                    float3 _16722;
                                    float3 _16727;
                                    if (_16717 == 0)
                                    {
                                        _16727 = float3(0.0, -1.0, 0.0);
                                        _16722 = float3(0.0, 0.0, -1.0);
                                    }
                                    else
                                    {
                                        float3 _16723;
                                        float3 _16728;
                                        if (_16717 == 1)
                                        {
                                            _16728 = float3(0.0, -1.0, 0.0);
                                            _16723 = float3(0.0, 0.0, 1.0);
                                        }
                                        else
                                        {
                                            float3 _16724;
                                            float3 _16729;
                                            if (_16717 == 2)
                                            {
                                                _16729 = float3(0.0, 0.0, 1.0);
                                                _16724 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                bool _11191 = _16717 == 3;
                                                float3 _16725;
                                                if (_11191)
                                                {
                                                    _16725 = float3(1.0, 0.0, 0.0);
                                                }
                                                else
                                                {
                                                    _16725 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_16717 == 4));
                                                }
                                                _16729 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_11191));
                                                _16724 = _16725;
                                            }
                                            _16728 = _16729;
                                            _16723 = _16724;
                                        }
                                        _16727 = _16728;
                                        _16722 = _16723;
                                    }
                                    float2 _10961 = float2(0.5) / _10892;
                                    float2 _10964 = _10899 + _10961;
                                    float2 _10970 = (_10899 + float2(0.03125)) - _10961;
                                    float _10977 = _10715 * fast::clamp(1.0 - (_3558 * 0.00048828125), 0.0, 1.0);
                                    int _16732;
                                    if (_10977 > 0.300000011920928955078125)
                                    {
                                        _16732 = 1;
                                    }
                                    else
                                    {
                                        _16732 = (_10977 > 0.100000001490116119384765625) ? 2 : 4;
                                    }
                                    int _10990 = max(1, (_335._m18 / _16732));
                                    float _16734;
                                    _16734 = 0.0;
                                    float _11064;
                                    for (int _16733 = 0; _16733 < _10990; _16734 = _11064, _16733++)
                                    {
                                        float3 _11036 = _10943 + (((_16722 * ((_9278 * _2437[_16733].x) - (_9276 * _2437[_16733].y))) - (_16727 * ((_9276 * _2437[_16733].x) + (_9278 * _2437[_16733].y)))) * _10921);
                                        float3 _11208 = abs(_11036);
                                        float _11210 = _11208.x;
                                        float _11212 = _11208.y;
                                        bool _11213 = _11210 >= _11212;
                                        bool _11221;
                                        if (_11213)
                                        {
                                            _11221 = _11210 >= _11208.z;
                                        }
                                        else
                                        {
                                            _11221 = _11213;
                                        }
                                        float _16735;
                                        float _16740;
                                        float _16745;
                                        int _16750;
                                        if (_11221)
                                        {
                                            bool _11227 = _11036.x > 0.0;
                                            float _16736;
                                            if (_11227)
                                            {
                                                _16736 = -_11036.z;
                                            }
                                            else
                                            {
                                                _16736 = _11036.z;
                                            }
                                            _16750 = _11227 ? 0 : 1;
                                            _16745 = _11210;
                                            _16740 = -_11036.y;
                                            _16735 = _16736;
                                        }
                                        else
                                        {
                                            bool _11247 = _11212 >= _11210;
                                            bool _11255;
                                            if (_11247)
                                            {
                                                _11255 = _11212 >= _11208.z;
                                            }
                                            else
                                            {
                                                _11255 = _11247;
                                            }
                                            float _16737;
                                            float _16742;
                                            float _16747;
                                            int _16752;
                                            if (_11255)
                                            {
                                                bool _11261 = _11036.y > 0.0;
                                                float _16743;
                                                if (_11261)
                                                {
                                                    _16743 = _11036.z;
                                                }
                                                else
                                                {
                                                    _16743 = -_11036.z;
                                                }
                                                _16752 = _11261 ? 2 : 3;
                                                _16747 = _11212;
                                                _16742 = _16743;
                                                _16737 = _11036.x;
                                            }
                                            else
                                            {
                                                bool _11279 = _11036.z > 0.0;
                                                float _16739;
                                                if (_11279)
                                                {
                                                    _16739 = _11036.x;
                                                }
                                                else
                                                {
                                                    _16739 = -_11036.x;
                                                }
                                                _16752 = _11279 ? 4 : 5;
                                                _16747 = _11208.z;
                                                _16742 = -_11036.y;
                                                _16737 = _16739;
                                            }
                                            _16750 = _16752;
                                            _16745 = _16747;
                                            _16740 = _16742;
                                            _16735 = _16737;
                                        }
                                        float2 _11304 = (float2(_16735, _16740) / float2(2.0 * _16745)) + float2(0.5);
                                        _11304.y = 1.0 - _11304.y;
                                        float3 _11060 = float3(fast::clamp(_10899 + (_11304 * float2(0.03125)), _10964, _10970), _10949);
                                        float _16755;
                                        do
                                        {
                                            if (_16750 == 0)
                                            {
                                                _16755 = _2170.sample_compare(_2170Smplr, _11060.xy, _10949);
                                                break;
                                            }
                                            else
                                            {
                                                if (_16750 == 1)
                                                {
                                                    _16755 = _2181.sample_compare(_2181Smplr, _11060.xy, _10949);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_16750 == 2)
                                                    {
                                                        _16755 = _2192.sample_compare(_2192Smplr, _11060.xy, _10949);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_16750 == 3)
                                                        {
                                                            _16755 = _2203.sample_compare(_2203Smplr, _11060.xy, _10949);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            if (_16750 == 4)
                                                            {
                                                                _16755 = _2214.sample_compare(_2214Smplr, _11060.xy, _10949);
                                                                break;
                                                            }
                                                            else
                                                            {
                                                                _16755 = _2221.sample_compare(_2221Smplr, _11060.xy, _10949);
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
                                        _11064 = _16734 + _16755;
                                    }
                                    _16772 = _16734 / float(_10990);
                                    break;
                                } while(false);
                                if (_16772 <= 0.0)
                                {
                                    _16867 = _16426;
                                    _16866 = _16423;
                                    break;
                                }
                                float _11379 = fast::max(0.0, _10744);
                                float3 _11384 = fast::normalize(_10729 + _3553);
                                float _11397 = fast::max(0.0, dot(_3553, _16410));
                                float _11399 = _16409.w + 2.0;
                                float _11400 = 2.0 / _11399;
                                float _11406 = 1.0 - _11400;
                                float _11459 = 1.0 - fast::clamp(fast::max(0.0, dot(_11384, _3553)), 0.0, 1.0);
                                float _11462 = _11459 * _11459;
                                _16867 = _16426 + ((_10829 * _16714) * _16772);
                                _16866 = _16423 + (((_10829 * _16772) * (_15995.xyz + (fast::max(float3(0.0), float3(fast::clamp(50.0 * fast::max(_9390, fast::max(_9392, _9394)), 0.0, 1.0)) - _15995.xyz) * ((_11462 * _11462) * _11459)))) * ((((_11399 * 0.5) * powr(fast::max(0.0, dot(_11384, _16410)), _16409.w)) * (0.5 / fast::max((_11397 * sqrt(((_11379 * _11379) * _11406) + _11400)) + (_11379 * sqrt(((_11397 * _11397) * _11406) + _11400)), 9.9999997473787516355514526367188e-05))) * _11379));
                                break;
                            } while(false);
                            _17795 = _16867;
                            _17794 = _16866;
                        }
                        else
                        {
                            _17795 = _16426;
                            _17794 = _16423;
                        }
                    }
                    float3 _16477;
                    do
                    {
                        float4 _11578 = _1431.sample(_1431Smplr, _3548._m7);
                        float3 _11586 = ((_11578.xyz * 2.0) - float3(1.0)) * _335._m15;
                        float _11504 = length(_11586);
                        if (_11504 == 0.0)
                        {
                            _16477 = _16426;
                            break;
                        }
                        float _11530 = _11504 * ((dot(_3548._m3, fast::normalize(float3x3(_335._m2[0].xyz, _335._m2[1].xyz, _335._m2[2].xyz) * _11586)) < (-0.25)) ? 0.25 : 1.0);
                        if (_11530 == 0.0)
                        {
                            _16477 = _16426;
                            break;
                        }
                        float3 _11546 = (_3548._m0 * 0.0500000007450580596923828125) + float3(float(_335._m11) * 0.0005000000237487256526947021484375);
                        float3 _11601 = floor(_11546);
                        float3 _11604 = _11546 - _11601;
                        float3 _11612 = (_11604 * _11604) * (float3(3.0) - (_11604 * 2.0));
                        float3 _11686 = fract(_11601 * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11695 = _11686 + float3(dot(_11686, _11686.yxz + float3(19.1900005340576171875)));
                        float _11697 = _11695.x;
                        float _11699 = _11695.y;
                        float _11702 = _11695.z;
                        float3 _11729 = fract((_11601 + float3(1.0, 0.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11738 = _11729 + float3(dot(_11729, _11729.yxz + float3(19.1900005340576171875)));
                        float _11740 = _11738.x;
                        float _11742 = _11738.y;
                        float _11745 = _11738.z;
                        float _11626 = _11612.x;
                        float3 _11772 = fract((_11601 + float3(0.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11781 = _11772 + float3(dot(_11772, _11772.yxz + float3(19.1900005340576171875)));
                        float _11783 = _11781.x;
                        float _11785 = _11781.y;
                        float _11788 = _11781.z;
                        float3 _11815 = fract((_11601 + float3(1.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11824 = _11815 + float3(dot(_11815, _11815.yxz + float3(19.1900005340576171875)));
                        float _11826 = _11824.x;
                        float _11828 = _11824.y;
                        float _11831 = _11824.z;
                        float _11644 = _11612.z;
                        float3 _11858 = fract((_11601 + float3(0.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11867 = _11858 + float3(dot(_11858, _11858.yxz + float3(19.1900005340576171875)));
                        float _11869 = _11867.x;
                        float _11871 = _11867.y;
                        float _11874 = _11867.z;
                        float3 _11901 = fract((_11601 + float3(1.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11910 = _11901 + float3(dot(_11901, _11901.yxz + float3(19.1900005340576171875)));
                        float _11912 = _11910.x;
                        float _11914 = _11910.y;
                        float _11917 = _11910.z;
                        float3 _11944 = fract((_11601 + float3(0.0, 1.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11953 = _11944 + float3(dot(_11944, _11944.yxz + float3(19.1900005340576171875)));
                        float _11955 = _11953.x;
                        float _11957 = _11953.y;
                        float _11960 = _11953.z;
                        float3 _11987 = fract((_11601 + float3(1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11996 = _11987 + float3(dot(_11987, _11987.yxz + float3(19.1900005340576171875)));
                        float _11998 = _11996.x;
                        float _12000 = _11996.y;
                        float _12003 = _11996.z;
                        float _11681 = mix(mix(mix(dot(_11604, float3(-1.0) + (fract(float3((_11697 + _11699) * _11702, (_11697 + _11702) * _11699, (_11699 + _11702) * _11697)) * 2.0)), dot(_11604 - float3(1.0, 0.0, 0.0), float3(-1.0) + (fract(float3((_11740 + _11742) * _11745, (_11740 + _11745) * _11742, (_11742 + _11745) * _11740)) * 2.0)), _11626), mix(dot(_11604 - float3(0.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_11783 + _11785) * _11788, (_11783 + _11788) * _11785, (_11785 + _11788) * _11783)) * 2.0)), dot(_11604 - float3(1.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_11826 + _11828) * _11831, (_11826 + _11831) * _11828, (_11828 + _11831) * _11826)) * 2.0)), _11626), _11644), mix(mix(dot(_11604 - float3(0.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_11869 + _11871) * _11874, (_11869 + _11874) * _11871, (_11871 + _11874) * _11869)) * 2.0)), dot(_11604 - float3(1.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_11912 + _11914) * _11917, (_11912 + _11917) * _11914, (_11914 + _11917) * _11912)) * 2.0)), _11626), mix(dot(_11604 - float3(0.0, 1.0, 1.0), float3(-1.0) + (fract(float3((_11955 + _11957) * _11960, (_11955 + _11960) * _11957, (_11957 + _11960) * _11955)) * 2.0)), dot(_11604 - float3(1.0), float3(-1.0) + (fract(float3((_11998 + _12000) * _12003, (_11998 + _12003) * _12000, (_12000 + _12003) * _11998)) * 2.0)), _11626), _11644), _11612.y);
                        _16477 = _16426 + fast::max(float3(0.0), ((_9714 + _16426) * _11530) * fast::clamp(powr(1.019999980926513671875 - abs(_11681), 5.0), 0.0, 1.0));
                        break;
                    } while(false);
                    bool _12048 = (_1038._m7 & 112) != int(0u);
                    bool _12052 = (_1038._m7 & 8) != int(0u);
                    bool _12055 = _1038._m13 != 0;
                    float3 _16479;
                    float3 _16480;
                    _16480 = _16477;
                    _16479 = _16423;
                    float3 _17808;
                    float3 _17809;
                    float _17954;
                    float _16627;
                    for (int _16478 = 0; _16478 < _335._m27; _16627 = _17954, _16480 = _17809, _16479 = _17808, _16478++)
                    {
                        float3 _12075 = fast::normalize(_335._m2 * float4(_335._m29[_16478]._m0.xyz, 0.0)).xyz;
                        float _12079 = dot(_12075, _16410);
                        float _16595;
                        if ((_12048 || _12052) || _12055)
                        {
                            _16595 = abs(_12079);
                        }
                        else
                        {
                            _16595 = fast::max(0.0, _12079);
                        }
                        if (_16595 <= 0.0)
                        {
                            _17954 = _16627;
                            _17809 = _16480;
                            _17808 = _16479;
                            continue;
                        }
                        float _16643;
                        if (_335._m29[_16478]._m5 > 0.0)
                        {
                            float _12194 = mix(1.0, _1625.sample(_1625Smplr, (((_3548._m0.xy + (_335._m41.xy * (_335._m41.z - _3548._m0.z))) - _335._m40.xy) * _335._m40.zw), level(0.0)).x, _335._m29[_16478]._m5 * fast::clamp(1.0 - ((_3548._m0.z - _335._m41.z) * _335._m41.w), 0.0, 1.0));
                            if (_12194 <= 0.0)
                            {
                                _17954 = _16627;
                                _17809 = _16480;
                                _17808 = _16479;
                                continue;
                            }
                            _16643 = _12194;
                        }
                        else
                        {
                            _16643 = 1.0;
                        }
                        float _16622;
                        do
                        {
                            if (_335._m29[_16478]._m3 == 0)
                            {
                                _16622 = 1.0;
                                break;
                            }
                            float2 _12246 = float2(1.0) / float2(int3(_1740.get_width(), _1740.get_height(), _1740.get_array_size()).xy);
                            bool _16614;
                            float _16623;
                            int _16598 = 0;
                            for (;;)
                            {
                                if (_16598 < _335._m29[_16478]._m3)
                                {
                                    int _12329 = _16598 / 4;
                                    int _12331 = spvSMod(_16598, 4);
                                    float4 _12347 = _335._m29[_16478]._m7[_16598] * float4(_3548._m0 + (_9660 * _335._m29[_16478]._m2[_12329][_12331]), 1.0);
                                    float _12350 = _12347.x * 0.5;
                                    float _12351 = _12350 + 0.5;
                                    float _12354 = _12347.y * 0.5;
                                    float _12355 = 0.5 - _12354;
                                    float _12357 = _12347.z;
                                    float3 _12358 = float3(_12351, _12355, _12357);
                                    float _12374 = _12246.x * 2.0;
                                    float _12375 = fast::min(fast::min(_12351, _12355), fast::min(0.5 - _12350, _12354 + 0.5)) - _12374;
                                    if ((isunordered(_12375, 0.0) || _12375 < 0.0))
                                    {
                                        _16598++;
                                        continue;
                                    }
                                    float _12423 = float(_335._m29[_16478]._m4 + _16598);
                                    int _16599;
                                    float _16600;
                                    _16600 = 0.0;
                                    _16599 = -1;
                                    float _16621;
                                    for (; _16599 <= 1; _16600 = _16621, _16599++)
                                    {
                                        _16621 = _16600;
                                        for (int _16619 = -1; _16619 <= 1; )
                                        {
                                            float4 _12450 = float4(_12358.xy + (float2(float(_16599), float(_16619)) * _12246), _12423, _12357);
                                            _16621 += _1740.sample_compare(_1740Smplr, _12450.xy, uint(rint(_12450.z)), _12357);
                                            _16619++;
                                            continue;
                                        }
                                    }
                                    float _12464 = _16600 * 0.111111111938953399658203125;
                                    int _12395 = _16598 + 1;
                                    bool _12401 = _335._m29[_16478]._m6 > 0.0;
                                    float _16601;
                                    if ((_12395 == _335._m29[_16478]._m3) && _12401)
                                    {
                                        _16601 = mix(1.0, _12464, fast::clamp(_12375 / _335._m29[_16478]._m6, 0.0, 1.0));
                                    }
                                    else
                                    {
                                        _16601 = _12464;
                                    }
                                    float _12271 = _12375 * 10.0;
                                    bool _12273 = _12271 < 1.0;
                                    bool _12280;
                                    if (_12273)
                                    {
                                        _12280 = _12395 < _335._m29[_16478]._m3;
                                    }
                                    else
                                    {
                                        _12280 = _12273;
                                    }
                                    float _16611;
                                    if (_12280)
                                    {
                                        float4 _12489 = _335._m29[_16478]._m7[_12395] * float4(_3548._m0 + (_9660 * _335._m29[_16478]._m2[_12395 / 4][spvSMod(_12395, 4)]), 1.0);
                                        float _12492 = _12489.x * 0.5;
                                        float _12493 = _12492 + 0.5;
                                        float _12496 = _12489.y * 0.5;
                                        float _12497 = 0.5 - _12496;
                                        float _12499 = _12489.z;
                                        float3 _12500 = float3(_12493, _12497, _12499);
                                        float _12517 = fast::min(fast::min(_12493, _12497), fast::min(0.5 - _12492, _12496 + 0.5)) - _12374;
                                        float _16612;
                                        if (_12517 >= 0.0)
                                        {
                                            float _12565 = float(_335._m29[_16478]._m4 + _12395);
                                            int _16606;
                                            float _16607;
                                            _16607 = 0.0;
                                            _16606 = -1;
                                            float _16618;
                                            for (; _16606 <= 1; _16607 = _16618, _16606++)
                                            {
                                                _16618 = _16607;
                                                for (int _16616 = -1; _16616 <= 1; )
                                                {
                                                    float4 _12592 = float4(_12500.xy + (float2(float(_16606), float(_16616)) * _12246), _12565, _12499);
                                                    _16618 += _1740.sample_compare(_1740Smplr, _12592.xy, uint(rint(_12592.z)), _12499);
                                                    _16616++;
                                                    continue;
                                                }
                                            }
                                            float _12606 = _16607 * 0.111111111938953399658203125;
                                            float _16608;
                                            if (((_16598 + 2) == _335._m29[_16478]._m3) && _12401)
                                            {
                                                _16608 = mix(1.0, _12606, fast::clamp(_12517 / _335._m29[_16478]._m6, 0.0, 1.0));
                                            }
                                            else
                                            {
                                                _16608 = _12606;
                                            }
                                            _16612 = mix(_16608, _16601, _12271);
                                        }
                                        else
                                        {
                                            float _16613;
                                            if (_12401)
                                            {
                                                _16613 = mix(1.0, _16601, _12271);
                                            }
                                            else
                                            {
                                                _16613 = _16601;
                                            }
                                            _16612 = _16613;
                                        }
                                        _16611 = _16612;
                                    }
                                    else
                                    {
                                        _16611 = _16601;
                                    }
                                    _16623 = _16611;
                                    _16614 = true;
                                    break;
                                }
                                else
                                {
                                    _16623 = _16627;
                                    _16614 = false;
                                    break;
                                }
                            }
                            if (_16614)
                            {
                                _16622 = _16623;
                                break;
                            }
                            _16622 = 1.0;
                            break;
                        } while(false);
                        float _12121 = _16643 * _16622;
                        if (_12121 <= 0.0)
                        {
                            _17954 = _16622;
                            _17809 = _16480;
                            _17808 = _16479;
                            continue;
                        }
                        float3 _12626 = (_335._m29[_16478]._m1.xyz * _335._m29[_16478]._m1.w) * _335._m13;
                        float3 _12639 = powr(fast::max(mix(float3(dot(_12626, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _12626, float3(_335._m14)), float3(0.0)), float3(2.2000000476837158203125));
                        float _12658 = fast::max(0.0, _12079);
                        float3 _12663 = fast::normalize(_12075 + _3553);
                        float _12676 = fast::max(0.0, dot(_3553, _16410));
                        float _12678 = _16409.w + 2.0;
                        float _12679 = 2.0 / _12678;
                        float _12685 = 1.0 - _12679;
                        float _12738 = 1.0 - fast::clamp(fast::max(0.0, dot(_12663, _3553)), 0.0, 1.0);
                        float _12741 = _12738 * _12738;
                        _17954 = _16622;
                        _17809 = _16480 + ((_12639 * _16595) * _12121);
                        _17808 = _16479 + (((_12639 * _12121) * (_15995.xyz + (fast::max(float3(0.0), float3(fast::clamp(50.0 * fast::max(_9390, fast::max(_9392, _9394)), 0.0, 1.0)) - _15995.xyz) * ((_12741 * _12741) * _12738)))) * ((((_12678 * 0.5) * powr(fast::max(0.0, dot(_12663, _16410)), _16409.w)) * (0.5 / fast::max((_12676 * sqrt(((_12658 * _12658) * _12685) + _12679)) + (_12658 * sqrt(((_12676 * _12676) * _12685) + _12679)), 9.9999997473787516355514526367188e-05))) * _12658));
                    }
                    _16487 = _16479;
                    _16482 = _16480;
                    _16481 = _9714;
                }
                else
                {
                    _16487 = float3(0.0);
                    _16482 = float3(0.0);
                    _16481 = float3(0.0);
                }
                float3 _16496;
                float3 _16497;
                float3 _16498;
                if (_9264 > 0.0)
                {
                    float3 _9302 = float3(_9264);
                    bool _12789;
                    if (_3568)
                    {
                        _12789 = (_1038._m7 & 120) == 0;
                    }
                    else
                    {
                        _12789 = _3568;
                    }
                    float3 _12792 = fast::normalize(_3548._m1);
                    float3 _16484;
                    _16484 = float3(0.0);
                    float3 _17810;
                    for (int _16483 = 0; _16483 < _335._m27; _16484 = _17810, _16483++)
                    {
                        float _12805 = dot(_335._m29[_16483]._m0.xyz, _12792);
                        float _16573;
                        if (_12789)
                        {
                            _16573 = fast::max(0.0, _12805);
                        }
                        else
                        {
                            _16573 = abs(_12805);
                        }
                        if (_16573 <= 0.0)
                        {
                            _17810 = _16484;
                            continue;
                        }
                        float _16575;
                        if (_335._m29[_16483]._m5 > 0.0)
                        {
                            _16575 = mix(1.0, _1625.sample(_1625Smplr, (((_3548._m0.xy + (_335._m41.xy * (_335._m41.z - _3548._m0.z))) - _335._m40.xy) * _335._m40.zw), level(0.0)).x, _335._m29[_16483]._m5 * fast::clamp(1.0 - ((_3548._m0.z - _335._m41.z) * _335._m41.w), 0.0, 1.0));
                        }
                        else
                        {
                            _16575 = 1.0;
                        }
                        float _16588;
                        if (_16575 > 0.0)
                        {
                            float _16578;
                            do
                            {
                                int _12921 = _335._m29[_16483]._m3 - 1;
                                if (_12921 < 0)
                                {
                                    _16578 = 1.0;
                                    break;
                                }
                                float4 _13002 = _335._m29[_16483]._m7[_12921] * float4(_3548._m0 + (_12792 * _335._m29[_16483]._m2[_12921 / 4][spvSMod(_12921, 4)]), 1.0);
                                float _13005 = _13002.x * 0.5;
                                float _13006 = _13005 + 0.5;
                                float _13009 = _13002.y * 0.5;
                                float _13010 = 0.5 - _13009;
                                float _13012 = _13002.z;
                                float _13030 = fast::min(fast::min(_13006, _13010), fast::min(0.5 - _13005, _13009 + 0.5)) - ((float2(1.0) / float2(int3(_1740.get_width(), _1740.get_height(), _1740.get_array_size()).xy)).x * 2.0);
                                if ((isunordered(_13030, 0.0) || _13030 < 0.0))
                                {
                                    _16578 = 1.0;
                                    break;
                                }
                                float4 _12957 = float4(_13006, _13010, float(_335._m29[_16483]._m4 + _12921), _13012);
                                float _12959 = _1740.sample_compare(_1740Smplr, _12957.xy, uint(rint(_12957.z)), _13012);
                                float _16577;
                                if (_335._m29[_16483]._m6 > 0.0)
                                {
                                    _16577 = mix(1.0, _12959, fast::clamp(_13030 / _335._m29[_16483]._m6, 0.0, 1.0));
                                }
                                else
                                {
                                    _16577 = _12959;
                                }
                                _16578 = _16577;
                                break;
                            } while(false);
                            _16588 = _16575 * _16578;
                        }
                        else
                        {
                            _16588 = _16575;
                        }
                        float3 _13052 = (_335._m29[_16483]._m1.xyz * _335._m29[_16483]._m1.w) * _335._m13;
                        _17810 = _16484 + ((powr(fast::max(mix(float3(dot(_13052, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _13052, float3(_335._m14)), float3(0.0)), float3(2.2000000476837158203125)) * _16573) * _16588);
                    }
                    _16498 = mix(_16481, _3548._m9, _9302);
                    _16497 = mix(_16482, _3548._m10 + _16484, _9302);
                    _16496 = _16487 * (1.0 - _9264);
                }
                else
                {
                    _16498 = _16481;
                    _16497 = _16482;
                    _16496 = _16487;
                }
                float4 _3859 = out.m_3542;
                float3 _13086 = powr(fast::max((powr(fast::max(_3859.xyz, float3(0.0)), float3(2.2000000476837158203125)) * mix(float3(1.0), (_16498 * (1.0 - (in.m_3487 * _335._m16))) + _16497, float3(_1038._m18))) + (_16496 * _1038._m18), float3(0.0)), float3(0.4545454680919647216796875));
                out.m_3542.x = _13086.x;
                out.m_3542.y = _13086.y;
                out.m_3542.z = _13086.z;
            }
            if ((_1038._m13 & 262144) == 262144)
            {
                float4 _3885 = out.m_3542;
                float3 _3887 = _3885.xyz + (_16289.xyz * _1038._m19);
                out.m_3542.x = _3887.x;
                out.m_3542.y = _3887.y;
                out.m_3542.z = _3887.z;
            }
            float4 _3895 = out.m_3542;
            float4 _16571;
            do
            {
                float _13219 = _335._m6.w * _335._m34;
                float3 _13293 = transpose(float3x3(_335._m2[0].xyz, _335._m2[1].xyz, _335._m2[2].xyz)) * _335._m2[3].xyz;
                float3 _13294 = -_13293;
                float _13246 = _13294.z;
                float _13250 = fast::min(_13246, _3548._m0.z);
                float _13254 = fast::max(_13246, _3548._m0.z);
                float _13257 = _13254 - _13250;
                float _16548;
                if (_13257 > 1.0)
                {
                    _16548 = ((fast::min(_13254, _335._m35) - fast::min(_13250, _335._m35)) + (_335._m37 * (exp((-fast::max(fast::max(_13250, _335._m35) - _335._m35, 0.0)) / _335._m37) - exp((-fast::max(fast::max(_13254, _335._m35) - _335._m35, 0.0)) / _335._m37)))) / _13257;
                }
                else
                {
                    _16548 = exp((-fast::max((0.5 * (_13250 + _13254)) - _335._m35, 0.0)) / _335._m37);
                }
                float _13233 = _13219 * smoothstep(_335._m7.x, fast::max(_335._m7.y, _335._m7.x + 1.0), _3558 * mix(_16548, 1.0, _335._m36));
                float _16553;
                do
                {
                    if (_335._m6.w <= 0.0)
                    {
                        _16553 = 0.0;
                        break;
                    }
                    float _16549;
                    do
                    {
                        if (_335._m28.y <= 0.0)
                        {
                            _16549 = 0.0;
                            break;
                        }
                        _16549 = smoothstep(_335._m28.x, fast::max(_335._m28.y, _335._m28.x + 1.0), distance(_13294, _3548._m0));
                        break;
                    } while(false);
                    float _16552;
                    do
                    {
                        if (_335._m7.w <= 0.0)
                        {
                            _16552 = 0.0;
                            break;
                        }
                        float _16551;
                        _16551 = 0.0;
                        for (int _16550 = 0; _16550 < 16; )
                        {
                            float2 _13461 = mix(_13294.xy, _3548._m0.xy, float2((float(_16550) + 0.5) * 0.0625));
                            float2 _13472 = fast::min(_13461 - _335._m8.xy, _335._m8.zw - _13461);
                            _16551 += (1.0 - smoothstep(0.0, _335._m7.w, fast::min(_13472.x, _13472.y)));
                            _16550++;
                            continue;
                        }
                        _16552 = 1.0 - exp(-(((_16551 * 0.375) * distance(_13294.xy, _3548._m0.xy)) / _335._m7.w));
                        break;
                    } while(false);
                    _16553 = _335._m6.w * fast::max(_16549, _16552);
                    break;
                } while(false);
                float _16560;
                if ((_1038._m13 & 16777216) == 16777216)
                {
                    _16560 = 1.0 - smoothstep(_1038._m23, _1038._m24, _3558);
                }
                else
                {
                    _16560 = 1.0;
                }
                if ((_1038._m13 & 67108864) == 67108864)
                {
                    float3 _13128 = mix(_3895.xyz, _335._m6.xyz, float3(_13233));
                    float4 _16240;
                    _16240.x = _13128.x;
                    _16240.y = _13128.y;
                    _16240.z = _13128.z;
                    float3 _13512 = fast::normalize(_3548._m0 + _13293);
                    float4 _13546 = _908.sample(_908Smplr, float3(-_13512.x, _13512.yz));
                    float _13569 = fast::max(dot(_13512, _335._m31.xyz), 0.0);
                    float _13573 = 1.0 - abs(_13512.z);
                    float _16566;
                    do
                    {
                        if (_335._m7.z <= 0.0)
                        {
                            _16566 = 0.0;
                            break;
                        }
                        float3 _13628 = fast::normalize(_13512);
                        float _13630 = _13628.z;
                        float _16565;
                        if (_13630 > 0.0)
                        {
                            _16565 = fast::clamp((fast::max(_335._m35 - _13246, 0.0) + (_335._m37 * exp((-fast::max(fast::max(_13246, _335._m35) - _335._m35, 0.0)) / _335._m37))) / (_13630 * _335._m7.y), 0.0, 1.0);
                        }
                        else
                        {
                            _16565 = 1.0;
                        }
                        _16566 = (_13219 * (1.0 - smoothstep(0.0, _335._m7.z, _13630))) * mix(_16565, 1.0, _335._m36);
                        break;
                    } while(false);
                    _16571 = float4(mix(_16240.xyz, mix((_13546.xyz * _335._m30.xyz) + (_335._m33.xyz * ((((((_13569 * _13569) * _13569) * _13569) * _13573) * _13573) + (0.5 * powr(_13569, 64.0)))), _335._m6.xyz, float3(fast::max(_16566, _335._m6.w * _335._m30.w))), float3(_16553)), _3895.w * _16560);
                    break;
                }
                float4 _16572;
                if (_1038._m25 < 0.0)
                {
                    if (_16560 < 0.5)
                    {
                        discard_fragment();
                    }
                    float3 _13169 = mix(_3895.xyz, _335._m6.xyz, float3(_13233));
                    float4 _16262 = _3895;
                    _16262.x = _13169.x;
                    _16262.y = _13169.y;
                    _16262.z = _13169.z;
                    float3 _13713 = fast::normalize(_3548._m0 + _13293);
                    float4 _13747 = _908.sample(_908Smplr, float3(-_13713.x, _13713.yz));
                    float _13770 = fast::max(dot(_13713, _335._m31.xyz), 0.0);
                    float _13774 = 1.0 - abs(_13713.z);
                    float _16562;
                    do
                    {
                        if (_335._m7.z <= 0.0)
                        {
                            _16562 = 0.0;
                            break;
                        }
                        float3 _13829 = fast::normalize(_13713);
                        float _13831 = _13829.z;
                        float _16561;
                        if (_13831 > 0.0)
                        {
                            _16561 = fast::clamp((fast::max(_335._m35 - _13246, 0.0) + (_335._m37 * exp((-fast::max(fast::max(_13246, _335._m35) - _335._m35, 0.0)) / _335._m37))) / (_13831 * _335._m7.y), 0.0, 1.0);
                        }
                        else
                        {
                            _16561 = 1.0;
                        }
                        _16562 = (_13219 * (1.0 - smoothstep(0.0, _335._m7.z, _13831))) * mix(_16561, 1.0, _335._m36);
                        break;
                    } while(false);
                    float3 _13182 = mix(_16262.xyz, mix((_13747.xyz * _335._m30.xyz) + (_335._m33.xyz * ((((((_13770 * _13770) * _13770) * _13770) * _13774) * _13774) + (0.5 * powr(_13770, 64.0)))), _335._m6.xyz, float3(fast::max(_16562, _335._m6.w * _335._m30.w))), float3(_16553));
                    float4 _16275 = _16262;
                    _16275.x = _13182.x;
                    _16275.y = _13182.y;
                    _16275.z = _13182.z;
                    _16572 = _16275;
                }
                else
                {
                    _16572 = mix(float4(_1038._m25, _1038._m25, _1038._m25, _1038._m26), _3895, float4(((1.0 - _13233) * (1.0 - _16553)) * _16560));
                }
                _16571 = _16572;
                break;
            } while(false);
            out.m_3542 = _16571;
        }
        if (_335._m26 == 1)
        {
            float3 _17293;
            do
            {
                int3 _13958 = clamp(int3(floor(((_3548._m0 - _335._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_335._m5._m3.xyz) - int3(1));
                int _13985 = (((((_13958.z * int(_335._m5._m3.y)) + _13958.y) * int(_335._m5._m3.x)) + _13958.x) * 2) + 1;
                if (_1357._m0[_13985] < 3)
                {
                    _17293 = float3(0.0, 0.20000000298023223876953125, 1.0);
                    break;
                }
                else
                {
                    if (_1357._m0[_13985] < 6)
                    {
                        _17293 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                        break;
                    }
                    else
                    {
                        if (_1357._m0[_13985] < 9)
                        {
                            _17293 = float3(1.0, 0.60000002384185791015625, 0.0);
                            break;
                        }
                    }
                }
                _17293 = float3(1.0, 0.100000001490116119384765625, 0.0);
                break;
            } while(false);
            out.m_3542.x = _17293.x;
            out.m_3542.y = _17293.y;
            out.m_3542.z = _17293.z;
        }
        break;
    } while(false);
    return out;
}


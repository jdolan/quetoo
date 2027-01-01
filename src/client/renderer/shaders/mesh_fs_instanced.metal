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

struct _1350
{
    int _m0[1];
};

struct _1367
{
    int _m0[1];
};

struct _2875
{
    float4 _m0;
    float4 _m1;
    float2 _m2;
};

struct _2877
{
    int _m0;
    _2875 _m1[1];
};

struct _2907
{
    int _m0;
    _2875 _m1[1];
};

struct _2914
{
    uint4 _m0[4];
    float _m1;
};

constant float _16007 = {};
constant float3 _16016 = {};
constant float4 _16041 = {};
constant float4 _17911 = {};

constant spvUnsafeArray<float2, 16> _2432 = spvUnsafeArray<float2, 16>({ float2(0.2770744860172271728515625, 0.69514548778533935546875), float2(-0.59327852725982666015625, -0.1203283965587615966796875), float2(0.449474990367889404296875, 0.246909797191619873046875), float2(-0.1460638940334320068359375, -0.5679666996002197265625), float2(0.64004981517791748046875, -0.407194793224334716796875), float2(-0.3631913959980010986328125, 0.79357779026031494140625), float2(0.124885700643062591552734375, -0.897523820400238037109375), float2(-0.7720317840576171875, 0.443845808506011962890625), float2(0.88518059253692626953125, 0.1653372943401336669921875), float2(-0.52380120754241943359375, -0.726029574871063232421875), float2(0.3642682135105133056640625, 0.596805393695831298828125), float2(-0.833170115947723388671875, -0.33283460140228271484375), float2(0.552725970745086669921875, -0.698580920696258544921875), float2(-0.24071229994297027587890625, 0.3153156936168670654296875), float2(0.72694051265716552734375, -0.14306400716304779052734375), float2(-0.64446747303009033203125, 0.64446747303009033203125) });

struct main0_out
{
    float4 m_3495 [[color(0)]];
    float m_3454 [[color(1)]];
};

struct main0_in
{
    float3 m_3501_m0 [[user(locn0)]];
    float3 m_3501_m1 [[user(locn1)]];
    float3 m_3501_m2 [[user(locn2)]];
    float3 m_3501_m3 [[user(locn3)]];
    float3 m_3501_m4 [[user(locn4)]];
    float3 m_3501_m5 [[user(locn5)]];
    float2 m_3501_m6 [[user(locn6)]];
    float3 m_3501_m7 [[user(locn7)]];
    float4 m_3501_m8 [[user(locn8)]];
    float3 m_3501_m9 [[user(locn9)]];
    float3 m_3501_m10 [[user(locn10)]];
    float m_3501_m11 [[user(locn11)]];
    float m_3459 [[user(locn12), flat]];
    float m_3443 [[user(locn13)]];
};

fragment main0_out main0(main0_in in [[stage_in]], constant _333& _335 [[buffer(0)]], constant _2914& _2916 [[buffer(1)]], constant _1036& _1038 [[buffer(2)]], const device _2877& _2879 [[buffer(3)]], const device _2907& _2909 [[buffer(4)]], const device _1350& _1352 [[buffer(5)]], const device _1367& _1369 [[buffer(6)]], texture2d_array<float> _1013 [[texture(0)]], depth2d<float> _2165 [[texture(1)]], depth2d<float> _2176 [[texture(2)]], depth2d<float> _2187 [[texture(3)]], depth2d<float> _2198 [[texture(4)]], depth2d<float> _2209 [[texture(5)]], depth2d<float> _2216 [[texture(6)]], texture3d<float> _1426 [[texture(7)]], texture3d<float> _1441 [[texture(8)]], texturecube<float> _908 [[texture(9)]], texture2d<float> _1144 [[texture(10)]], texture2d<float> _1148 [[texture(11)]], depth2d_array<float> _1735 [[texture(12)]], texture2d<float> _1620 [[texture(13)]], sampler _1013Smplr [[sampler(0)]], sampler _2165Smplr [[sampler(1)]], sampler _2176Smplr [[sampler(2)]], sampler _2187Smplr [[sampler(3)]], sampler _2198Smplr [[sampler(4)]], sampler _2209Smplr [[sampler(5)]], sampler _2216Smplr [[sampler(6)]], sampler _1426Smplr [[sampler(7)]], sampler _1441Smplr [[sampler(8)]], sampler _908Smplr [[sampler(9)]], sampler _1144Smplr [[sampler(10)]], sampler _1148Smplr [[sampler(11)]], sampler _1735Smplr [[sampler(12)]], sampler _1620Smplr [[sampler(13)]], float4 gl_FragCoord [[position]])
{
    main0_out out = {};
    _259 _3501 = {};
    _3501._m0 = in.m_3501_m0;
    _3501._m1 = in.m_3501_m1;
    _3501._m2 = in.m_3501_m2;
    _3501._m3 = in.m_3501_m3;
    _3501._m4 = in.m_3501_m4;
    _3501._m5 = in.m_3501_m5;
    _3501._m6 = in.m_3501_m6;
    _3501._m7 = in.m_3501_m7;
    _3501._m8 = in.m_3501_m8;
    _3501._m9 = in.m_3501_m9;
    _3501._m10 = in.m_3501_m10;
    _3501._m11 = in.m_3501_m11;
    do
    {
        out.m_3454 = gl_FragCoord.z;
        bool _3461 = in.m_3459 > 0.0;
        bool _3470;
        if (_3461)
        {
            _3470 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy, float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) < in.m_3459;
        }
        else
        {
            _3470 = _3461;
        }
        if (_3470)
        {
            discard_fragment();
        }
        bool _3475 = in.m_3459 < 0.0;
        bool _3485;
        if (_3475)
        {
            _3485 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy, float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) >= (1.0 + in.m_3459);
        }
        else
        {
            _3485 = _3475;
        }
        if (_3485)
        {
            discard_fragment();
        }
        if (_335._m25 != 0)
        {
            out.m_3495 = float4(1.0);
            break;
        }
        float3 _3506 = fast::normalize(-_3501._m2);
        float _3511 = length(_3501._m2);
        bool _3521 = _1038._m13 == 0;
        if (_3521)
        {
            float3 _3962 = float3(_3501._m6, 0.0);
            float4 _3963 = _1013.sample(_1013Smplr, _3962.xy, uint(rint(_3962.z)));
            float4 _16776;
            do
            {
                if (int3(_1013.get_width(), _1013.get_height(), _1013.get_array_size()).z < 4)
                {
                    _16776 = float4(0.0);
                    break;
                }
                float3 _3980 = float3(_3501._m6, 3.0);
                _16776 = _1013.sample(_1013Smplr, _3980.xy, uint(rint(_3980.z)));
                break;
            } while(false);
            float3 _3541 = _3963.xyz * (1.0 - _16776.w);
            _3963.x = _3541.x;
            _3963.y = _3541.y;
            _3963.z = _3541.z;
            float3 _3561 = _3963.xyz + ((_1038._m32[0] * _16776.x).xyz * _16776.w);
            float4 _15384 = _3963;
            _15384.x = _3561.x;
            _15384.y = _3561.y;
            _15384.z = _3561.z;
            float3 _3580 = _15384.xyz + ((_1038._m32[1] * _16776.y).xyz * _16776.w);
            float4 _15392 = _15384;
            _15392.x = _3580.x;
            _15392.y = _3580.y;
            _15392.z = _3580.z;
            float3 _3599 = _15392.xyz + ((_1038._m32[2] * _16776.z).xyz * _16776.w);
            float4 _15400 = _15392;
            _15400.x = _3599.x;
            _15400.y = _3599.y;
            _15400.z = _3599.z;
            float4 _16780;
            if (_335._m26 == 2)
            {
                float3 _16778;
                do
                {
                    int3 _4043 = clamp(int3(floor(((_3501._m0 - _335._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_335._m5._m3.xyz) - int3(1));
                    int _4070 = (((((_4043.z * int(_335._m5._m3.y)) + _4043.y) * int(_335._m5._m3.x)) + _4043.x) * 2) + 1;
                    if (_1352._m0[_4070] < 3)
                    {
                        _16778 = float3(0.0, 0.20000000298023223876953125, 1.0);
                        break;
                    }
                    else
                    {
                        if (_1352._m0[_4070] < 6)
                        {
                            _16778 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                            break;
                        }
                        else
                        {
                            if (_1352._m0[_4070] < 9)
                            {
                                _16778 = float3(1.0, 0.60000002384185791015625, 0.0);
                                break;
                            }
                        }
                    }
                    _16778 = float3(1.0, 0.100000001490116119384765625, 0.0);
                    break;
                } while(false);
                float3 _3992 = _16778 * (0.5 + dot(_15400.xyz, float3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625)));
                float4 _15409 = _15400;
                _15409.x = _3992.x;
                _15409.y = _3992.y;
                _15409.z = _3992.z;
                _16780 = _15409;
            }
            else
            {
                _16780 = _15400;
            }
            out.m_3495 = _16780 * _3501._m8;
            float _4107 = fast::clamp((_3511 - _335._m17) * 0.0078125, 0.0, 1.0);
            float3 _16898;
            float3 _16899;
            float3 _16904;
            float4 _16919;
            float3 _16923;
            if (_4107 < 1.0)
            {
                float4 _16826;
                float3 _16827;
                if ((_1038._m13 & 131072) == 131072)
                {
                    float _4184 = powr(1.0 + _1038._m10, 4.0);
                    _16827 = fast::normalize(_3501._m3);
                    _16826 = float4(_16780.xyz * powr(8.0 / (_4184 + 2.0), 0.4545454680919647216796875), _4184);
                }
                else
                {
                    float3 _4246 = float3(_3501._m6, 1.0);
                    float3 _4257 = float3(_1038._m9, _1038._m9, 1.0);
                    float3 _4280 = float3(_3501._m6, 2.0);
                    float4 _4281 = _1013.sample(_1013Smplr, _4280.xy, uint(rint(_4280.z)));
                    float2 _4302;
                    _4302.x = _1013.calculate_clamped_lod(_1013Smplr, _3501._m6);
                    _4302.y = _1013.calculate_unclamped_lod(_1013Smplr, _3501._m6);
                    float _4324 = powr(1.0 + (_1038._m10 * _4281.w), 4.0);
                    _16827 = fast::normalize(float3x3(_3501._m4, _3501._m5, _3501._m3) * (((_1013.sample(_1013Smplr, _4246.xy, uint(rint(_4246.z))).xyz * 2.0) - float3(1.0)) * _4257));
                    _16826 = float4(_4281.xyz, _4324 * fast::min(1.0 / (1.0 + (_4324 * ((1.0 / fast::clamp(length(((_1013.sample(_1013Smplr, _4246.xy, uint(rint(_4246.z)), level(0.0)).xyz * 2.0) - float3(1.0)) * _4257), 0.0, 1.0)) - 1.0))), 1.0 / (1.0 + (_4324 * ((1.0 / fast::clamp(length(((_1013.sample(_1013Smplr, _4246.xy, uint(rint(_4246.z)), level(fast::max(1.0, _4302.x))).xyz * 2.0) - float3(1.0)) * _4257), 0.0, 1.0)) - 1.0)))));
                }
                float3 _4380 = powr(fast::max(_16826.xyz, float3(0.0)), float3(2.2000000476837158203125));
                float _4233 = _4380.x;
                float4 _15416 = _16826;
                _15416.x = _4233;
                float _4235 = _4380.y;
                _15416.y = _4235;
                float _4237 = _4380.z;
                _15416.z = _4237;
                float _4388 = fract(sin(dot(_3501._m0, float3(12.98980045318603515625, 78.233001708984375, 45.16400146484375))) * 43758.546875) * 6.28318500518798828125;
                float _4119 = sin(_4388);
                float _4121 = cos(_4388);
                float3 _4503 = fast::normalize(_3501._m1);
                float _4524 = 0.5 * _4503.z;
                float4 _4562 = _1441.sample(_1441Smplr, _3501._m7);
                float4 _4569 = _1441.sample(_1441Smplr, _3501._m7);
                float _4534 = fast::max(0.25, _4562.y) * (1.0 - (_4569.x * _335._m16));
                float3 _16829;
                _16829 = float3(0.0);
                for (int _16828 = 0; _16828 < _335._m27; )
                {
                    float3 _4622 = (_335._m29[_16828]._m1.xyz * _335._m29[_16828]._m1.w) * _335._m13;
                    _16829 += (powr(fast::max(mix(float3(dot(_4622, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _4622, float3(_335._m14)), float3(0.0)), float3(2.2000000476837158203125)) * fast::max(_335._m29[_16828]._m0.z, 0.0));
                    _16828++;
                    continue;
                }
                float3 _4557 = (powr(fast::max((powr(float3(2.0) + _908.sample(_908Smplr, _4503, level(6.0)).xyz, float3(2.0)) * float3(_335._m12)) * _4534, float3(0.0)), float3(2.2000000476837158203125)) * mix(0.5, 1.0, 0.5 + _4524)) + (((_16829 * float3(0.1500000059604644775390625, 0.1599999964237213134765625, 0.0900000035762786865234375)) * powr(fast::max(float3(_4534), float3(0.0)), float3(2.2000000476837158203125))) * (0.5 - _4524));
                float3 _16841;
                float3 _16844;
                if (_335._m23 == 0)
                {
                    int3 _4663 = clamp(int3(floor(((_3501._m0 - _335._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_335._m5._m3.xyz) - int3(1));
                    int _4684 = ((((_4663.z * int(_335._m5._m3.y)) + _4663.y) * int(_335._m5._m3.x)) + _4663.x) * 2;
                    int _4690 = _4684 + 1;
                    float3 _16842;
                    float3 _16845;
                    _16845 = float3(0.0);
                    _16842 = float3(0.0);
                    float3 _17451;
                    float3 _17452;
                    for (int _16830 = 0; _16830 < _1352._m0[_4690]; _16845 = _17452, _16842 = _17451, _16830++)
                    {
                        int _4433 = _1352._m0[_4684] + _16830;
                        do
                        {
                            float3 _4727 = _2879._m1[_1369._m0[_4433]]._m0.xyz - _3501._m0;
                            float _4736 = fast::clamp(1.0 - (length(_4727) / _2879._m1[_1369._m0[_4433]]._m0.w), 0.0, 1.0);
                            if (_4736 <= 0.0)
                            {
                                _17452 = _16845;
                                _17451 = _16842;
                                break;
                            }
                            float3 _4750 = fast::normalize(_335._m2 * float4(_4727, 0.0)).xyz;
                            float _4765 = dot(_4750, _16827);
                            float _17299;
                            if ((((_1038._m7 & 112) != int(0u)) || ((_1038._m7 & 8) != int(0u))) || (_1038._m13 != 0))
                            {
                                _17299 = abs(_4765);
                            }
                            else
                            {
                                _17299 = fast::max(0.0, _4765);
                            }
                            if ((_4736 * _17299) <= 0.0)
                            {
                                _17452 = _16845;
                                _17451 = _16842;
                                break;
                            }
                            float3 _4837 = (_2879._m1[_1369._m0[_4433]]._m1.xyz * _2879._m1[_1369._m0[_4433]]._m1.w) * _335._m13;
                            float3 _4850 = powr(fast::max(mix(float3(dot(_4837, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _4837, float3(_335._m14)) * _4736, float3(0.0)), float3(2.2000000476837158203125));
                            float _17357;
                            do
                            {
                                if (_2879._m1[_1369._m0[_4433]]._m2.x < 0.0)
                                {
                                    _17357 = 1.0;
                                    break;
                                }
                                float2 _4913 = float2(int2(_2165.get_width(), _2165.get_height()));
                                float2 _4920 = _2879._m1[_1369._m0[_4433]]._m2 / _4913;
                                float3 _4930 = _3501._m0 - _2879._m1[_1369._m0[_4433]]._m0.xyz;
                                float _4942 = ((_2879._m1[_1369._m0[_4433]]._m0.w * 3.0) * (length(_4930) / _2879._m1[_1369._m0[_4433]]._m0.w)) * 0.004999999888241291046142578125;
                                float3 _4964 = (_3501._m0 + ((_3501._m1 * _4942) * (1.0 - fast::max(dot(_3501._m1, fast::normalize(-_4930)), 0.0)))) - _2879._m1[_1369._m0[_4433]]._m0.xyz;
                                float _4970 = length(_4964) / _2879._m1[_1369._m0[_4433]]._m0.w;
                                float3 _5101 = abs(_4964);
                                float _5103 = _5101.x;
                                float _5105 = _5101.y;
                                bool _5106 = _5103 >= _5105;
                                bool _5114;
                                if (_5106)
                                {
                                    _5114 = _5103 >= _5101.z;
                                }
                                else
                                {
                                    _5114 = _5106;
                                }
                                int _17302;
                                if (_5114)
                                {
                                    _17302 = (_4964.x > 0.0) ? 0 : 1;
                                }
                                else
                                {
                                    bool _5140 = _5105 >= _5103;
                                    bool _5148;
                                    if (_5140)
                                    {
                                        _5148 = _5105 >= _5101.z;
                                    }
                                    else
                                    {
                                        _5148 = _5140;
                                    }
                                    int _17304;
                                    if (_5148)
                                    {
                                        _17304 = (_4964.y > 0.0) ? 2 : 3;
                                    }
                                    else
                                    {
                                        _17304 = (_4964.z > 0.0) ? 4 : 5;
                                    }
                                    _17302 = _17304;
                                }
                                float3 _17307;
                                float3 _17312;
                                if (_17302 == 0)
                                {
                                    _17312 = float3(0.0, -1.0, 0.0);
                                    _17307 = float3(0.0, 0.0, -1.0);
                                }
                                else
                                {
                                    float3 _17308;
                                    float3 _17313;
                                    if (_17302 == 1)
                                    {
                                        _17313 = float3(0.0, -1.0, 0.0);
                                        _17308 = float3(0.0, 0.0, 1.0);
                                    }
                                    else
                                    {
                                        float3 _17309;
                                        float3 _17314;
                                        if (_17302 == 2)
                                        {
                                            _17314 = float3(0.0, 0.0, 1.0);
                                            _17309 = float3(1.0, 0.0, 0.0);
                                        }
                                        else
                                        {
                                            bool _5212 = _17302 == 3;
                                            float3 _17310;
                                            if (_5212)
                                            {
                                                _17310 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                _17310 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_17302 == 4));
                                            }
                                            _17314 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_5212));
                                            _17309 = _17310;
                                        }
                                        _17313 = _17314;
                                        _17308 = _17309;
                                    }
                                    _17312 = _17313;
                                    _17307 = _17308;
                                }
                                float2 _4982 = float2(0.5) / _4913;
                                float2 _4985 = _4920 + _4982;
                                float2 _4991 = (_4920 + float2(0.03125)) - _4982;
                                float _4998 = _4736 * fast::clamp(1.0 - (_3511 * 0.00048828125), 0.0, 1.0);
                                int _17317;
                                if (_4998 > 0.300000011920928955078125)
                                {
                                    _17317 = 1;
                                }
                                else
                                {
                                    _17317 = (_4998 > 0.100000001490116119384765625) ? 2 : 4;
                                }
                                int _5011 = max(1, (_335._m18 / _17317));
                                float _17319;
                                _17319 = 0.0;
                                float _5085;
                                for (int _17318 = 0; _17318 < _5011; _17319 = _5085, _17318++)
                                {
                                    float3 _5057 = _4964 + (((_17307 * ((_4121 * _2432[_17318].x) - (_4119 * _2432[_17318].y))) - (_17312 * ((_4119 * _2432[_17318].x) + (_4121 * _2432[_17318].y)))) * _4942);
                                    float3 _5229 = abs(_5057);
                                    float _5231 = _5229.x;
                                    float _5233 = _5229.y;
                                    bool _5234 = _5231 >= _5233;
                                    bool _5242;
                                    if (_5234)
                                    {
                                        _5242 = _5231 >= _5229.z;
                                    }
                                    else
                                    {
                                        _5242 = _5234;
                                    }
                                    float _17320;
                                    float _17325;
                                    float _17330;
                                    int _17335;
                                    if (_5242)
                                    {
                                        bool _5248 = _5057.x > 0.0;
                                        float _17321;
                                        if (_5248)
                                        {
                                            _17321 = -_5057.z;
                                        }
                                        else
                                        {
                                            _17321 = _5057.z;
                                        }
                                        _17335 = _5248 ? 0 : 1;
                                        _17330 = _5231;
                                        _17325 = -_5057.y;
                                        _17320 = _17321;
                                    }
                                    else
                                    {
                                        bool _5268 = _5233 >= _5231;
                                        bool _5276;
                                        if (_5268)
                                        {
                                            _5276 = _5233 >= _5229.z;
                                        }
                                        else
                                        {
                                            _5276 = _5268;
                                        }
                                        float _17322;
                                        float _17327;
                                        float _17332;
                                        int _17337;
                                        if (_5276)
                                        {
                                            bool _5282 = _5057.y > 0.0;
                                            float _17328;
                                            if (_5282)
                                            {
                                                _17328 = _5057.z;
                                            }
                                            else
                                            {
                                                _17328 = -_5057.z;
                                            }
                                            _17337 = _5282 ? 2 : 3;
                                            _17332 = _5233;
                                            _17327 = _17328;
                                            _17322 = _5057.x;
                                        }
                                        else
                                        {
                                            bool _5300 = _5057.z > 0.0;
                                            float _17324;
                                            if (_5300)
                                            {
                                                _17324 = _5057.x;
                                            }
                                            else
                                            {
                                                _17324 = -_5057.x;
                                            }
                                            _17337 = _5300 ? 4 : 5;
                                            _17332 = _5229.z;
                                            _17327 = -_5057.y;
                                            _17322 = _17324;
                                        }
                                        _17335 = _17337;
                                        _17330 = _17332;
                                        _17325 = _17327;
                                        _17320 = _17322;
                                    }
                                    float2 _5325 = (float2(_17320, _17325) / float2(2.0 * _17330)) + float2(0.5);
                                    _5325.y = 1.0 - _5325.y;
                                    float3 _5081 = float3(fast::clamp(_4920 + (_5325 * float2(0.03125)), _4985, _4991), _4970);
                                    float _17340;
                                    do
                                    {
                                        if (_17335 == 0)
                                        {
                                            _17340 = _2165.sample_compare(_2165Smplr, _5081.xy, _4970);
                                            break;
                                        }
                                        else
                                        {
                                            if (_17335 == 1)
                                            {
                                                _17340 = _2176.sample_compare(_2176Smplr, _5081.xy, _4970);
                                                break;
                                            }
                                            else
                                            {
                                                if (_17335 == 2)
                                                {
                                                    _17340 = _2187.sample_compare(_2187Smplr, _5081.xy, _4970);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_17335 == 3)
                                                    {
                                                        _17340 = _2198.sample_compare(_2198Smplr, _5081.xy, _4970);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_17335 == 4)
                                                        {
                                                            _17340 = _2209.sample_compare(_2209Smplr, _5081.xy, _4970);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            _17340 = _2216.sample_compare(_2216Smplr, _5081.xy, _4970);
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
                                    _5085 = _17319 + _17340;
                                }
                                _17357 = _17319 / float(_5011);
                                break;
                            } while(false);
                            if (_17357 <= 0.0)
                            {
                                _17452 = _16845;
                                _17451 = _16842;
                                break;
                            }
                            float3 _5400 = fast::normalize(_4750 + _3506);
                            float _5405 = fast::max(0.0, dot(_5400, _3506));
                            float _5442 = 1.0 - fast::clamp(_5405, 0.0, 1.0);
                            float _5445 = _5442 * _5442;
                            _17452 = _16845 + ((_4850 * _17299) * _17357);
                            _17451 = _16842 + (((_4850 * _17357) * (_15416.xyz + (fast::max(float3(0.0), float3(fast::clamp(50.0 * fast::max(_4233, fast::max(_4235, _4237)), 0.0, 1.0)) - _15416.xyz) * ((_5445 * _5445) * _5442)))) * (((((_16826.w + 2.0) * 0.125) * powr(fast::max(0.0, dot(_5400, _16827)), _16826.w)) / fast::max(_5405 * _5405, 0.0199999995529651641845703125)) * fast::max(0.0, _4765)));
                            break;
                        } while(false);
                    }
                    _16844 = _16845;
                    _16841 = _16842;
                }
                else
                {
                    _16844 = float3(0.0);
                    _16841 = float3(0.0);
                }
                float3 _16840;
                float3 _16843;
                _16843 = _16844;
                _16840 = _16841;
                spvUnsafeArray<uint4, 4> _4401;
                float3 _17644;
                float3 _17645;
                for (int _16831 = 0; _16831 < _2909._m0; _16843 = _17645, _16840 = _17644, _16831++)
                {
                    _4401[0] = _2916._m0[0u];
                    _4401[1] = _2916._m0[1u];
                    _4401[2] = _2916._m0[2u];
                    _4401[3] = _2916._m0[3u];
                    if ((_4401[_16831 >> 7][(_16831 >> 5) & 3] & (1u << uint(_16831 & 31))) != 0u)
                    {
                        float3 _17271;
                        float3 _17272;
                        do
                        {
                            float3 _5511 = _2909._m1[_16831]._m0.xyz - _3501._m0;
                            float _5520 = fast::clamp(1.0 - (length(_5511) / _2909._m1[_16831]._m0.w), 0.0, 1.0);
                            if (_5520 <= 0.0)
                            {
                                _17272 = _16843;
                                _17271 = _16840;
                                break;
                            }
                            float3 _5534 = fast::normalize(_335._m2 * float4(_5511, 0.0)).xyz;
                            float _5549 = dot(_5534, _16827);
                            float _17119;
                            if ((((_1038._m7 & 112) != int(0u)) || ((_1038._m7 & 8) != int(0u))) || (_1038._m13 != 0))
                            {
                                _17119 = abs(_5549);
                            }
                            else
                            {
                                _17119 = fast::max(0.0, _5549);
                            }
                            if ((_5520 * _17119) <= 0.0)
                            {
                                _17272 = _16843;
                                _17271 = _16840;
                                break;
                            }
                            float3 _5621 = (_2909._m1[_16831]._m1.xyz * _2909._m1[_16831]._m1.w) * _335._m13;
                            float3 _5634 = powr(fast::max(mix(float3(dot(_5621, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _5621, float3(_335._m14)) * _5520, float3(0.0)), float3(2.2000000476837158203125));
                            float _17177;
                            do
                            {
                                if (_2909._m1[_16831]._m2.x < 0.0)
                                {
                                    _17177 = 1.0;
                                    break;
                                }
                                float2 _5697 = float2(int2(_2165.get_width(), _2165.get_height()));
                                float2 _5704 = _2909._m1[_16831]._m2 / _5697;
                                float3 _5714 = _3501._m0 - _2909._m1[_16831]._m0.xyz;
                                float _5726 = ((_2909._m1[_16831]._m0.w * 3.0) * (length(_5714) / _2909._m1[_16831]._m0.w)) * 0.004999999888241291046142578125;
                                float3 _5748 = (_3501._m0 + ((_3501._m1 * _5726) * (1.0 - fast::max(dot(_3501._m1, fast::normalize(-_5714)), 0.0)))) - _2909._m1[_16831]._m0.xyz;
                                float _5754 = length(_5748) / _2909._m1[_16831]._m0.w;
                                float3 _5885 = abs(_5748);
                                float _5887 = _5885.x;
                                float _5889 = _5885.y;
                                bool _5890 = _5887 >= _5889;
                                bool _5898;
                                if (_5890)
                                {
                                    _5898 = _5887 >= _5885.z;
                                }
                                else
                                {
                                    _5898 = _5890;
                                }
                                int _17122;
                                if (_5898)
                                {
                                    _17122 = (_5748.x > 0.0) ? 0 : 1;
                                }
                                else
                                {
                                    bool _5924 = _5889 >= _5887;
                                    bool _5932;
                                    if (_5924)
                                    {
                                        _5932 = _5889 >= _5885.z;
                                    }
                                    else
                                    {
                                        _5932 = _5924;
                                    }
                                    int _17124;
                                    if (_5932)
                                    {
                                        _17124 = (_5748.y > 0.0) ? 2 : 3;
                                    }
                                    else
                                    {
                                        _17124 = (_5748.z > 0.0) ? 4 : 5;
                                    }
                                    _17122 = _17124;
                                }
                                float3 _17127;
                                float3 _17132;
                                if (_17122 == 0)
                                {
                                    _17132 = float3(0.0, -1.0, 0.0);
                                    _17127 = float3(0.0, 0.0, -1.0);
                                }
                                else
                                {
                                    float3 _17128;
                                    float3 _17133;
                                    if (_17122 == 1)
                                    {
                                        _17133 = float3(0.0, -1.0, 0.0);
                                        _17128 = float3(0.0, 0.0, 1.0);
                                    }
                                    else
                                    {
                                        float3 _17129;
                                        float3 _17134;
                                        if (_17122 == 2)
                                        {
                                            _17134 = float3(0.0, 0.0, 1.0);
                                            _17129 = float3(1.0, 0.0, 0.0);
                                        }
                                        else
                                        {
                                            bool _5996 = _17122 == 3;
                                            float3 _17130;
                                            if (_5996)
                                            {
                                                _17130 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                _17130 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_17122 == 4));
                                            }
                                            _17134 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_5996));
                                            _17129 = _17130;
                                        }
                                        _17133 = _17134;
                                        _17128 = _17129;
                                    }
                                    _17132 = _17133;
                                    _17127 = _17128;
                                }
                                float2 _5766 = float2(0.5) / _5697;
                                float2 _5769 = _5704 + _5766;
                                float2 _5775 = (_5704 + float2(0.03125)) - _5766;
                                float _5782 = _5520 * fast::clamp(1.0 - (_3511 * 0.00048828125), 0.0, 1.0);
                                int _17137;
                                if (_5782 > 0.300000011920928955078125)
                                {
                                    _17137 = 1;
                                }
                                else
                                {
                                    _17137 = (_5782 > 0.100000001490116119384765625) ? 2 : 4;
                                }
                                int _5795 = max(1, (_335._m18 / _17137));
                                float _17139;
                                _17139 = 0.0;
                                float _5869;
                                for (int _17138 = 0; _17138 < _5795; _17139 = _5869, _17138++)
                                {
                                    float3 _5841 = _5748 + (((_17127 * ((_4121 * _2432[_17138].x) - (_4119 * _2432[_17138].y))) - (_17132 * ((_4119 * _2432[_17138].x) + (_4121 * _2432[_17138].y)))) * _5726);
                                    float3 _6013 = abs(_5841);
                                    float _6015 = _6013.x;
                                    float _6017 = _6013.y;
                                    bool _6018 = _6015 >= _6017;
                                    bool _6026;
                                    if (_6018)
                                    {
                                        _6026 = _6015 >= _6013.z;
                                    }
                                    else
                                    {
                                        _6026 = _6018;
                                    }
                                    float _17140;
                                    float _17145;
                                    float _17150;
                                    int _17155;
                                    if (_6026)
                                    {
                                        bool _6032 = _5841.x > 0.0;
                                        float _17141;
                                        if (_6032)
                                        {
                                            _17141 = -_5841.z;
                                        }
                                        else
                                        {
                                            _17141 = _5841.z;
                                        }
                                        _17155 = _6032 ? 0 : 1;
                                        _17150 = _6015;
                                        _17145 = -_5841.y;
                                        _17140 = _17141;
                                    }
                                    else
                                    {
                                        bool _6052 = _6017 >= _6015;
                                        bool _6060;
                                        if (_6052)
                                        {
                                            _6060 = _6017 >= _6013.z;
                                        }
                                        else
                                        {
                                            _6060 = _6052;
                                        }
                                        float _17142;
                                        float _17147;
                                        float _17152;
                                        int _17157;
                                        if (_6060)
                                        {
                                            bool _6066 = _5841.y > 0.0;
                                            float _17148;
                                            if (_6066)
                                            {
                                                _17148 = _5841.z;
                                            }
                                            else
                                            {
                                                _17148 = -_5841.z;
                                            }
                                            _17157 = _6066 ? 2 : 3;
                                            _17152 = _6017;
                                            _17147 = _17148;
                                            _17142 = _5841.x;
                                        }
                                        else
                                        {
                                            bool _6084 = _5841.z > 0.0;
                                            float _17144;
                                            if (_6084)
                                            {
                                                _17144 = _5841.x;
                                            }
                                            else
                                            {
                                                _17144 = -_5841.x;
                                            }
                                            _17157 = _6084 ? 4 : 5;
                                            _17152 = _6013.z;
                                            _17147 = -_5841.y;
                                            _17142 = _17144;
                                        }
                                        _17155 = _17157;
                                        _17150 = _17152;
                                        _17145 = _17147;
                                        _17140 = _17142;
                                    }
                                    float2 _6109 = (float2(_17140, _17145) / float2(2.0 * _17150)) + float2(0.5);
                                    _6109.y = 1.0 - _6109.y;
                                    float3 _5865 = float3(fast::clamp(_5704 + (_6109 * float2(0.03125)), _5769, _5775), _5754);
                                    float _17160;
                                    do
                                    {
                                        if (_17155 == 0)
                                        {
                                            _17160 = _2165.sample_compare(_2165Smplr, _5865.xy, _5754);
                                            break;
                                        }
                                        else
                                        {
                                            if (_17155 == 1)
                                            {
                                                _17160 = _2176.sample_compare(_2176Smplr, _5865.xy, _5754);
                                                break;
                                            }
                                            else
                                            {
                                                if (_17155 == 2)
                                                {
                                                    _17160 = _2187.sample_compare(_2187Smplr, _5865.xy, _5754);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_17155 == 3)
                                                    {
                                                        _17160 = _2198.sample_compare(_2198Smplr, _5865.xy, _5754);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_17155 == 4)
                                                        {
                                                            _17160 = _2209.sample_compare(_2209Smplr, _5865.xy, _5754);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            _17160 = _2216.sample_compare(_2216Smplr, _5865.xy, _5754);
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
                                    _5869 = _17139 + _17160;
                                }
                                _17177 = _17139 / float(_5795);
                                break;
                            } while(false);
                            if (_17177 <= 0.0)
                            {
                                _17272 = _16843;
                                _17271 = _16840;
                                break;
                            }
                            float3 _6184 = fast::normalize(_5534 + _3506);
                            float _6189 = fast::max(0.0, dot(_6184, _3506));
                            float _6226 = 1.0 - fast::clamp(_6189, 0.0, 1.0);
                            float _6229 = _6226 * _6226;
                            _17272 = _16843 + ((_5634 * _17119) * _17177);
                            _17271 = _16840 + (((_5634 * _17177) * (_15416.xyz + (fast::max(float3(0.0), float3(fast::clamp(50.0 * fast::max(_4233, fast::max(_4235, _4237)), 0.0, 1.0)) - _15416.xyz) * ((_6229 * _6229) * _6226)))) * (((((_16826.w + 2.0) * 0.125) * powr(fast::max(0.0, dot(_6184, _16827)), _16826.w)) / fast::max(_6189 * _6189, 0.0199999995529651641845703125)) * fast::max(0.0, _5549)));
                            break;
                        } while(false);
                        _17645 = _17272;
                        _17644 = _17271;
                    }
                    else
                    {
                        _17645 = _16843;
                        _17644 = _16840;
                    }
                }
                float3 _16894;
                do
                {
                    float4 _6345 = _1426.sample(_1426Smplr, _3501._m7);
                    float3 _6353 = ((_6345.xyz * 2.0) - float3(1.0)) * _335._m15;
                    float _6271 = length(_6353);
                    if (_6271 == 0.0)
                    {
                        _16894 = _16843;
                        break;
                    }
                    float _6297 = _6271 * ((dot(_3501._m3, fast::normalize(float3x3(_335._m2[0].xyz, _335._m2[1].xyz, _335._m2[2].xyz) * _6353)) < (-0.25)) ? 0.25 : 1.0);
                    if (_6297 == 0.0)
                    {
                        _16894 = _16843;
                        break;
                    }
                    float3 _6313 = (_3501._m0 * 0.0500000007450580596923828125) + float3(float(_335._m11) * 0.0005000000237487256526947021484375);
                    float3 _6368 = floor(_6313);
                    float3 _6371 = _6313 - _6368;
                    float3 _6379 = (_6371 * _6371) * (float3(3.0) - (_6371 * 2.0));
                    float3 _6453 = fract(_6368 * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6462 = _6453 + float3(dot(_6453, _6453.yxz + float3(19.1900005340576171875)));
                    float _6464 = _6462.x;
                    float _6466 = _6462.y;
                    float _6469 = _6462.z;
                    float3 _6496 = fract((_6368 + float3(1.0, 0.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6505 = _6496 + float3(dot(_6496, _6496.yxz + float3(19.1900005340576171875)));
                    float _6507 = _6505.x;
                    float _6509 = _6505.y;
                    float _6512 = _6505.z;
                    float _6393 = _6379.x;
                    float3 _6539 = fract((_6368 + float3(0.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6548 = _6539 + float3(dot(_6539, _6539.yxz + float3(19.1900005340576171875)));
                    float _6550 = _6548.x;
                    float _6552 = _6548.y;
                    float _6555 = _6548.z;
                    float3 _6582 = fract((_6368 + float3(1.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6591 = _6582 + float3(dot(_6582, _6582.yxz + float3(19.1900005340576171875)));
                    float _6593 = _6591.x;
                    float _6595 = _6591.y;
                    float _6598 = _6591.z;
                    float _6411 = _6379.z;
                    float3 _6625 = fract((_6368 + float3(0.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6634 = _6625 + float3(dot(_6625, _6625.yxz + float3(19.1900005340576171875)));
                    float _6636 = _6634.x;
                    float _6638 = _6634.y;
                    float _6641 = _6634.z;
                    float3 _6668 = fract((_6368 + float3(1.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6677 = _6668 + float3(dot(_6668, _6668.yxz + float3(19.1900005340576171875)));
                    float _6679 = _6677.x;
                    float _6681 = _6677.y;
                    float _6684 = _6677.z;
                    float3 _6711 = fract((_6368 + float3(0.0, 1.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6720 = _6711 + float3(dot(_6711, _6711.yxz + float3(19.1900005340576171875)));
                    float _6722 = _6720.x;
                    float _6724 = _6720.y;
                    float _6727 = _6720.z;
                    float3 _6754 = fract((_6368 + float3(1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6763 = _6754 + float3(dot(_6754, _6754.yxz + float3(19.1900005340576171875)));
                    float _6765 = _6763.x;
                    float _6767 = _6763.y;
                    float _6770 = _6763.z;
                    float _6448 = mix(mix(mix(dot(_6371, float3(-1.0) + (fract(float3((_6464 + _6466) * _6469, (_6464 + _6469) * _6466, (_6466 + _6469) * _6464)) * 2.0)), dot(_6371 - float3(1.0, 0.0, 0.0), float3(-1.0) + (fract(float3((_6507 + _6509) * _6512, (_6507 + _6512) * _6509, (_6509 + _6512) * _6507)) * 2.0)), _6393), mix(dot(_6371 - float3(0.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_6550 + _6552) * _6555, (_6550 + _6555) * _6552, (_6552 + _6555) * _6550)) * 2.0)), dot(_6371 - float3(1.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_6593 + _6595) * _6598, (_6593 + _6598) * _6595, (_6595 + _6598) * _6593)) * 2.0)), _6393), _6411), mix(mix(dot(_6371 - float3(0.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_6636 + _6638) * _6641, (_6636 + _6641) * _6638, (_6638 + _6641) * _6636)) * 2.0)), dot(_6371 - float3(1.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_6679 + _6681) * _6684, (_6679 + _6684) * _6681, (_6681 + _6684) * _6679)) * 2.0)), _6393), mix(dot(_6371 - float3(0.0, 1.0, 1.0), float3(-1.0) + (fract(float3((_6722 + _6724) * _6727, (_6722 + _6727) * _6724, (_6724 + _6727) * _6722)) * 2.0)), dot(_6371 - float3(1.0), float3(-1.0) + (fract(float3((_6765 + _6767) * _6770, (_6765 + _6770) * _6767, (_6767 + _6770) * _6765)) * 2.0)), _6393), _6411), _6379.y);
                    _16894 = _16843 + fast::max(float3(0.0), ((_4557 + _16843) * _6297) * fast::clamp(powr(1.019999980926513671875 - abs(_6448), 5.0), 0.0, 1.0));
                    break;
                } while(false);
                bool _6815 = (_1038._m7 & 112) != int(0u);
                bool _6819 = (_1038._m7 & 8) != int(0u);
                bool _6822 = _1038._m13 != 0;
                float3 _16896;
                float3 _16897;
                _16897 = _16894;
                _16896 = _16840;
                float3 _17658;
                float3 _17659;
                float _17804;
                float _17035;
                for (int _16895 = 0; _16895 < _335._m27; _17035 = _17804, _16897 = _17659, _16896 = _17658, _16895++)
                {
                    float3 _6842 = fast::normalize(_335._m2 * float4(_335._m29[_16895]._m0.xyz, 0.0)).xyz;
                    float _6846 = dot(_6842, _16827);
                    float _17003;
                    if ((_6815 || _6819) || _6822)
                    {
                        _17003 = abs(_6846);
                    }
                    else
                    {
                        _17003 = fast::max(0.0, _6846);
                    }
                    if (_17003 <= 0.0)
                    {
                        _17804 = _17035;
                        _17659 = _16897;
                        _17658 = _16896;
                        continue;
                    }
                    float _17048;
                    if (_335._m29[_16895]._m5 > 0.0)
                    {
                        float _6961 = mix(1.0, _1620.sample(_1620Smplr, (((_3501._m0.xy + (_335._m41.xy * (_335._m41.z - _3501._m0.z))) - _335._m40.xy) * _335._m40.zw), level(0.0)).x, _335._m29[_16895]._m5 * fast::clamp(1.0 - ((_3501._m0.z - _335._m41.z) * _335._m41.w), 0.0, 1.0));
                        if (_6961 <= 0.0)
                        {
                            _17804 = _17035;
                            _17659 = _16897;
                            _17658 = _16896;
                            continue;
                        }
                        _17048 = _6961;
                    }
                    else
                    {
                        _17048 = 1.0;
                    }
                    float _17030;
                    do
                    {
                        if (_335._m29[_16895]._m3 == 0)
                        {
                            _17030 = 1.0;
                            break;
                        }
                        float2 _7013 = float2(1.0) / float2(int3(_1735.get_width(), _1735.get_height(), _1735.get_array_size()).xy);
                        bool _17022;
                        float _17031;
                        int _17006 = 0;
                        for (;;)
                        {
                            if (_17006 < _335._m29[_16895]._m3)
                            {
                                int _7096 = _17006 / 4;
                                int _7098 = spvSMod(_17006, 4);
                                float4 _7114 = _335._m29[_16895]._m7[_17006] * float4(_3501._m0 + (_4503 * _335._m29[_16895]._m2[_7096][_7098]), 1.0);
                                float _7117 = _7114.x * 0.5;
                                float _7118 = _7117 + 0.5;
                                float _7121 = _7114.y * 0.5;
                                float _7122 = 0.5 - _7121;
                                float _7124 = _7114.z;
                                float3 _7125 = float3(_7118, _7122, _7124);
                                float _7141 = _7013.x * 2.0;
                                float _7142 = fast::min(fast::min(_7118, _7122), fast::min(0.5 - _7117, _7121 + 0.5)) - _7141;
                                if ((isunordered(_7142, 0.0) || _7142 < 0.0))
                                {
                                    _17006++;
                                    continue;
                                }
                                float _7190 = float(_335._m29[_16895]._m4 + _17006);
                                int _17007;
                                float _17008;
                                _17008 = 0.0;
                                _17007 = -1;
                                float _17029;
                                for (; _17007 <= 1; _17008 = _17029, _17007++)
                                {
                                    _17029 = _17008;
                                    for (int _17027 = -1; _17027 <= 1; )
                                    {
                                        float4 _7217 = float4(_7125.xy + (float2(float(_17007), float(_17027)) * _7013), _7190, _7124);
                                        _17029 += _1735.sample_compare(_1735Smplr, _7217.xy, uint(rint(_7217.z)), _7124);
                                        _17027++;
                                        continue;
                                    }
                                }
                                float _7231 = _17008 * 0.111111111938953399658203125;
                                int _7162 = _17006 + 1;
                                bool _7168 = _335._m29[_16895]._m6 > 0.0;
                                float _17009;
                                if ((_7162 == _335._m29[_16895]._m3) && _7168)
                                {
                                    _17009 = mix(1.0, _7231, fast::clamp(_7142 / _335._m29[_16895]._m6, 0.0, 1.0));
                                }
                                else
                                {
                                    _17009 = _7231;
                                }
                                float _7038 = _7142 * 10.0;
                                bool _7040 = _7038 < 1.0;
                                bool _7047;
                                if (_7040)
                                {
                                    _7047 = _7162 < _335._m29[_16895]._m3;
                                }
                                else
                                {
                                    _7047 = _7040;
                                }
                                float _17019;
                                if (_7047)
                                {
                                    float4 _7256 = _335._m29[_16895]._m7[_7162] * float4(_3501._m0 + (_4503 * _335._m29[_16895]._m2[_7162 / 4][spvSMod(_7162, 4)]), 1.0);
                                    float _7259 = _7256.x * 0.5;
                                    float _7260 = _7259 + 0.5;
                                    float _7263 = _7256.y * 0.5;
                                    float _7264 = 0.5 - _7263;
                                    float _7266 = _7256.z;
                                    float3 _7267 = float3(_7260, _7264, _7266);
                                    float _7284 = fast::min(fast::min(_7260, _7264), fast::min(0.5 - _7259, _7263 + 0.5)) - _7141;
                                    float _17020;
                                    if (_7284 >= 0.0)
                                    {
                                        float _7332 = float(_335._m29[_16895]._m4 + _7162);
                                        int _17014;
                                        float _17015;
                                        _17015 = 0.0;
                                        _17014 = -1;
                                        float _17026;
                                        for (; _17014 <= 1; _17015 = _17026, _17014++)
                                        {
                                            _17026 = _17015;
                                            for (int _17024 = -1; _17024 <= 1; )
                                            {
                                                float4 _7359 = float4(_7267.xy + (float2(float(_17014), float(_17024)) * _7013), _7332, _7266);
                                                _17026 += _1735.sample_compare(_1735Smplr, _7359.xy, uint(rint(_7359.z)), _7266);
                                                _17024++;
                                                continue;
                                            }
                                        }
                                        float _7373 = _17015 * 0.111111111938953399658203125;
                                        float _17016;
                                        if (((_17006 + 2) == _335._m29[_16895]._m3) && _7168)
                                        {
                                            _17016 = mix(1.0, _7373, fast::clamp(_7284 / _335._m29[_16895]._m6, 0.0, 1.0));
                                        }
                                        else
                                        {
                                            _17016 = _7373;
                                        }
                                        _17020 = mix(_17016, _17009, _7038);
                                    }
                                    else
                                    {
                                        float _17021;
                                        if (_7168)
                                        {
                                            _17021 = mix(1.0, _17009, _7038);
                                        }
                                        else
                                        {
                                            _17021 = _17009;
                                        }
                                        _17020 = _17021;
                                    }
                                    _17019 = _17020;
                                }
                                else
                                {
                                    _17019 = _17009;
                                }
                                _17031 = _17019;
                                _17022 = true;
                                break;
                            }
                            else
                            {
                                _17031 = _17035;
                                _17022 = false;
                                break;
                            }
                        }
                        if (_17022)
                        {
                            _17030 = _17031;
                            break;
                        }
                        _17030 = 1.0;
                        break;
                    } while(false);
                    float _6888 = _17048 * _17030;
                    if (_6888 <= 0.0)
                    {
                        _17804 = _17030;
                        _17659 = _16897;
                        _17658 = _16896;
                        continue;
                    }
                    float3 _7393 = (_335._m29[_16895]._m1.xyz * _335._m29[_16895]._m1.w) * _335._m13;
                    float3 _7406 = powr(fast::max(mix(float3(dot(_7393, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _7393, float3(_335._m14)), float3(0.0)), float3(2.2000000476837158203125));
                    float3 _7425 = fast::normalize(_6842 + _3506);
                    float _7430 = fast::max(0.0, dot(_7425, _3506));
                    float _7467 = 1.0 - fast::clamp(_7430, 0.0, 1.0);
                    float _7470 = _7467 * _7467;
                    _17804 = _17030;
                    _17659 = _16897 + ((_7406 * _17003) * _6888);
                    _17658 = _16896 + (((_7406 * _6888) * (_15416.xyz + (fast::max(float3(0.0), float3(fast::clamp(50.0 * fast::max(_4233, fast::max(_4235, _4237)), 0.0, 1.0)) - _15416.xyz) * ((_7470 * _7470) * _7467)))) * (((((_16826.w + 2.0) * 0.125) * powr(fast::max(0.0, dot(_7425, _16827)), _16826.w)) / fast::max(_7430 * _7430, 0.0199999995529651641845703125)) * fast::max(0.0, _6846)));
                }
                _16923 = _16827;
                _16919 = _15416;
                _16904 = _16896;
                _16899 = _16897;
                _16898 = _4557;
            }
            else
            {
                _16923 = _16016;
                _16919 = _16041;
                _16904 = float3(0.0);
                _16899 = float3(0.0);
                _16898 = float3(0.0);
            }
            float3 _16913;
            float3 _16914;
            float3 _16915;
            if (_4107 > 0.0)
            {
                float3 _4145 = float3(_4107);
                bool _7518;
                if (_3521)
                {
                    _7518 = (_1038._m7 & 120) == 0;
                }
                else
                {
                    _7518 = _3521;
                }
                float3 _7521 = fast::normalize(_3501._m1);
                float3 _16901;
                _16901 = float3(0.0);
                float3 _17660;
                for (int _16900 = 0; _16900 < _335._m27; _16901 = _17660, _16900++)
                {
                    float _7534 = dot(_335._m29[_16900]._m0.xyz, _7521);
                    float _16981;
                    if (_7518)
                    {
                        _16981 = fast::max(0.0, _7534);
                    }
                    else
                    {
                        _16981 = abs(_7534);
                    }
                    if (_16981 <= 0.0)
                    {
                        _17660 = _16901;
                        continue;
                    }
                    float _16983;
                    if (_335._m29[_16900]._m5 > 0.0)
                    {
                        _16983 = mix(1.0, _1620.sample(_1620Smplr, (((_3501._m0.xy + (_335._m41.xy * (_335._m41.z - _3501._m0.z))) - _335._m40.xy) * _335._m40.zw), level(0.0)).x, _335._m29[_16900]._m5 * fast::clamp(1.0 - ((_3501._m0.z - _335._m41.z) * _335._m41.w), 0.0, 1.0));
                    }
                    else
                    {
                        _16983 = 1.0;
                    }
                    float _16996;
                    if (_16983 > 0.0)
                    {
                        float _16986;
                        do
                        {
                            int _7650 = _335._m29[_16900]._m3 - 1;
                            if (_7650 < 0)
                            {
                                _16986 = 1.0;
                                break;
                            }
                            float4 _7731 = _335._m29[_16900]._m7[_7650] * float4(_3501._m0 + (_7521 * _335._m29[_16900]._m2[_7650 / 4][spvSMod(_7650, 4)]), 1.0);
                            float _7734 = _7731.x * 0.5;
                            float _7735 = _7734 + 0.5;
                            float _7738 = _7731.y * 0.5;
                            float _7739 = 0.5 - _7738;
                            float _7741 = _7731.z;
                            float _7759 = fast::min(fast::min(_7735, _7739), fast::min(0.5 - _7734, _7738 + 0.5)) - ((float2(1.0) / float2(int3(_1735.get_width(), _1735.get_height(), _1735.get_array_size()).xy)).x * 2.0);
                            if ((isunordered(_7759, 0.0) || _7759 < 0.0))
                            {
                                _16986 = 1.0;
                                break;
                            }
                            float4 _7686 = float4(_7735, _7739, float(_335._m29[_16900]._m4 + _7650), _7741);
                            float _7688 = _1735.sample_compare(_1735Smplr, _7686.xy, uint(rint(_7686.z)), _7741);
                            float _16985;
                            if (_335._m29[_16900]._m6 > 0.0)
                            {
                                _16985 = mix(1.0, _7688, fast::clamp(_7759 / _335._m29[_16900]._m6, 0.0, 1.0));
                            }
                            else
                            {
                                _16985 = _7688;
                            }
                            _16986 = _16985;
                            break;
                        } while(false);
                        _16996 = _16983 * _16986;
                    }
                    else
                    {
                        _16996 = _16983;
                    }
                    float3 _7781 = (_335._m29[_16900]._m1.xyz * _335._m29[_16900]._m1.w) * _335._m13;
                    _17660 = _16901 + ((powr(fast::max(mix(float3(dot(_7781, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _7781, float3(_335._m14)), float3(0.0)), float3(2.2000000476837158203125)) * _16981) * _16996);
                }
                _16915 = mix(_16898, _3501._m9, _4145);
                _16914 = mix(_16899, _3501._m10 + _16901, _4145);
                _16913 = _16904 * (1.0 - _4107);
            }
            else
            {
                _16915 = _16898;
                _16914 = _16899;
                _16913 = _16904;
            }
            float _4085 = 1.0 - (in.m_3443 * _335._m16);
            float4 _3642 = out.m_3495;
            float3 _7815 = powr(fast::max((powr(fast::max(_3642.xyz, float3(0.0)), float3(2.2000000476837158203125)) * ((_16915 * _4085) + _16914)) + _16913, float3(0.0)), float3(0.4545454680919647216796875));
            out.m_3495.x = _7815.x;
            out.m_3495.y = _7815.y;
            out.m_3495.z = _7815.z;
            if ((_1038._m7 & 65536) != int(0u))
            {
                float3 _16966;
                do
                {
                    float _7843 = 1.0 - _4107;
                    if (_7843 <= 0.0)
                    {
                        _16966 = out.m_3495.xyz;
                        break;
                    }
                    float3 _7854 = float3(_3501._m6, 2.0);
                    float4 _7855 = _1013.sample(_1013Smplr, _7854.xy, uint(rint(_7854.z)));
                    float3x3 _7867 = transpose(float3x3(_335._m2[0].xyz, _335._m2[1].xyz, _335._m2[2].xyz));
                    float3 _7874 = _7867 * reflect(-_3506, _16923);
                    float _7940 = _7874.z;
                    float _7966 = fast::max(dot(_7874, _335._m31.xyz), 0.0);
                    float _7970 = 1.0 - abs(_7940);
                    float _16963;
                    do
                    {
                        if (_335._m7.z <= 0.0)
                        {
                            _16963 = 0.0;
                            break;
                        }
                        float3 _8025 = fast::normalize(_7874);
                        float _8027 = _8025.z;
                        float _16962;
                        if (_8027 > 0.0)
                        {
                            float3 _8091 = -(_7867 * _335._m2[3].xyz);
                            float _8031 = _8091.z;
                            _16962 = fast::clamp((fast::max(_335._m35 - _8031, 0.0) + (_335._m37 * exp((-fast::max(fast::max(_8031, _335._m35) - _335._m35, 0.0)) / _335._m37))) / (_8027 * _335._m7.y), 0.0, 1.0);
                        }
                        else
                        {
                            _16962 = 1.0;
                        }
                        _16963 = ((_335._m6.w * _335._m34) * (1.0 - smoothstep(0.0, _335._m7.z, _8027))) * mix(_16962, 1.0, _335._m36);
                        break;
                    } while(false);
                    float3 _16965;
                    _16965 = float3(0.0);
                    for (int _16964 = 0; _16964 < _335._m27; )
                    {
                        float3 _8155 = (_335._m29[_16964]._m1.xyz * _335._m29[_16964]._m1.w) * _335._m13;
                        _16965 += (powr(fast::max(mix(float3(dot(_8155, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _8155, float3(_335._m14)), float3(0.0)), float3(2.2000000476837158203125)) * fast::max(_335._m29[_16964]._m0.z, 0.0));
                        _16964++;
                        continue;
                    }
                    float3 _7891 = mix(_16965 * float3(0.1500000059604644775390625, 0.1599999964237213134765625, 0.0900000035762786865234375), powr(fast::max(mix((_908.sample(_908Smplr, float3(-_7874.x, _7874.y, _7940), level(fast::clamp(7.0 - log2(_16919.w + 1.0), 0.0, 6.0))).xyz * _335._m30.xyz) + (_335._m33.xyz * ((((((_7966 * _7966) * _7966) * _7966) * _7970) * _7970) + (0.5 * powr(_7966, 64.0)))), _335._m6.xyz, float3(fast::max(_16963, _335._m6.w * _335._m30.w))), float3(0.0)), float3(2.2000000476837158203125)), float3(smoothstep(-0.100000001490116119384765625, 0.100000001490116119384765625, _7940)));
                    float _8176 = 1.0 - fast::clamp(dot(_16923, _3506), 0.0, 1.0);
                    float _8179 = _8176 * _8176;
                    _16966 = powr(fast::max(powr(fast::max(out.m_3495.xyz, float3(0.0)), float3(2.2000000476837158203125)) + (((((_16919.xyz + (fast::max(float3(0.0), float3(fast::clamp(50.0 * fast::max(_16919.x, fast::max(_16919.y, _16919.z)), 0.0, 1.0)) - _16919.xyz) * ((_8179 * _8179) * _8176))) * mix(float3(dot(_7891, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _7891, float3(0.1500000059604644775390625))) * powr(_7855.w, 4.0)) * _4085) * _7843), float3(0.0)), float3(0.4545454680919647216796875));
                    break;
                } while(false);
                out.m_3495.x = _16966.x;
                out.m_3495.y = _16966.y;
                out.m_3495.z = _16966.z;
            }
            float4 _3676 = out.m_3495;
            float _8220 = _335._m6.w * _335._m34;
            float3 _8294 = transpose(float3x3(_335._m2[0].xyz, _335._m2[1].xyz, _335._m2[2].xyz)) * _335._m2[3].xyz;
            float3 _8295 = -_8294;
            float _8247 = _8295.z;
            float _8251 = fast::min(_8247, _3501._m0.z);
            float _8255 = fast::max(_8247, _3501._m0.z);
            float _8258 = _8255 - _8251;
            float _16972;
            if (_8258 > 1.0)
            {
                _16972 = ((fast::min(_8255, _335._m35) - fast::min(_8251, _335._m35)) + (_335._m37 * (exp((-fast::max(fast::max(_8251, _335._m35) - _335._m35, 0.0)) / _335._m37) - exp((-fast::max(fast::max(_8255, _335._m35) - _335._m35, 0.0)) / _335._m37)))) / _8258;
            }
            else
            {
                _16972 = exp((-fast::max((0.5 * (_8251 + _8255)) - _335._m35, 0.0)) / _335._m37);
            }
            float3 _3689 = mix(_3676.xyz, _335._m6.xyz, float3(_8220 * smoothstep(_335._m7.x, fast::max(_335._m7.y, _335._m7.x + 1.0), _3511 * mix(_16972, 1.0, _335._m36))));
            out.m_3495.x = _3689.x;
            out.m_3495.y = _3689.y;
            out.m_3495.z = _3689.z;
            float _16977;
            do
            {
                if (_335._m6.w <= 0.0)
                {
                    _16977 = 0.0;
                    break;
                }
                float _16973;
                do
                {
                    if (_335._m28.y <= 0.0)
                    {
                        _16973 = 0.0;
                        break;
                    }
                    _16973 = smoothstep(_335._m28.x, fast::max(_335._m28.y, _335._m28.x + 1.0), distance(_8295, _3501._m0));
                    break;
                } while(false);
                float _16976;
                do
                {
                    if (_335._m7.w <= 0.0)
                    {
                        _16976 = 0.0;
                        break;
                    }
                    float _16975;
                    _16975 = 0.0;
                    for (int _16974 = 0; _16974 < 16; )
                    {
                        float2 _8462 = mix(_8295.xy, _3501._m0.xy, float2((float(_16974) + 0.5) * 0.0625));
                        float2 _8473 = fast::min(_8462 - _335._m8.xy, _335._m8.zw - _8462);
                        _16975 += (1.0 - smoothstep(0.0, _335._m7.w, fast::min(_8473.x, _8473.y)));
                        _16974++;
                        continue;
                    }
                    _16976 = 1.0 - exp(-(((_16975 * 0.375) * distance(_8295.xy, _3501._m0.xy)) / _335._m7.w));
                    break;
                } while(false);
                _16977 = _335._m6.w * fast::max(_16973, _16976);
                break;
            } while(false);
            if (_16977 > 0.0)
            {
                float4 _3705 = out.m_3495;
                float3 _8513 = fast::normalize(_3501._m0 + _8294);
                float4 _8547 = _908.sample(_908Smplr, float3(-_8513.x, _8513.yz));
                float _8570 = fast::max(dot(_8513, _335._m31.xyz), 0.0);
                float _8574 = 1.0 - abs(_8513.z);
                float _16979;
                do
                {
                    if (_335._m7.z <= 0.0)
                    {
                        _16979 = 0.0;
                        break;
                    }
                    float3 _8629 = fast::normalize(_8513);
                    float _8631 = _8629.z;
                    float _16978;
                    if (_8631 > 0.0)
                    {
                        _16978 = fast::clamp((fast::max(_335._m35 - _8247, 0.0) + (_335._m37 * exp((-fast::max(fast::max(_8247, _335._m35) - _335._m35, 0.0)) / _335._m37))) / (_8631 * _335._m7.y), 0.0, 1.0);
                    }
                    else
                    {
                        _16978 = 1.0;
                    }
                    _16979 = (_8220 * (1.0 - smoothstep(0.0, _335._m7.z, _8631))) * mix(_16978, 1.0, _335._m36);
                    break;
                } while(false);
                float3 _3713 = mix(_3705.xyz, mix((_8547.xyz * _335._m30.xyz) + (_335._m33.xyz * ((((((_8570 * _8570) * _8570) * _8570) * _8574) * _8574) + (0.5 * powr(_8570, 64.0)))), _335._m6.xyz, float3(fast::max(_16979, _335._m6.w * _335._m30.w))), float3(_16977));
                out.m_3495.x = _3713.x;
                out.m_3495.y = _3713.y;
                out.m_3495.z = _3713.z;
            }
        }
        else
        {
            float4 _15989;
            if ((_1038._m13 & 33554432) == 33554432)
            {
                float3 _8761 = transpose(float3x3(_335._m2[0].xyz, _335._m2[1].xyz, _335._m2[2].xyz)) * _335._m2[3].xyz;
                float3 _8762 = -_8761;
                float3 _8717 = fast::normalize(_3501._m0 + _8761);
                float3 _8722 = faceforward(fast::normalize(_3501._m1), _8717, _3501._m1);
                float _8727 = fast::clamp(1.0 + dot(_8722, _8717), 0.0, 1.0);
                float3 _8730 = reflect(_8717, _8722);
                float4 _8778 = _908.sample(_908Smplr, float3(-_8730.x, _8730.yz));
                float _8801 = fast::max(dot(_8730, _335._m31.xyz), 0.0);
                float _8805 = 1.0 - abs(_8730.z);
                float _15988;
                do
                {
                    if (_335._m7.z <= 0.0)
                    {
                        _15988 = 0.0;
                        break;
                    }
                    float3 _8860 = fast::normalize(_8730);
                    float _8862 = _8860.z;
                    float _15987;
                    if (_8862 > 0.0)
                    {
                        float _8866 = _8762.z;
                        _15987 = fast::clamp((fast::max(_335._m35 - _8866, 0.0) + (_335._m37 * exp((-fast::max(fast::max(_8866, _335._m35) - _335._m35, 0.0)) / _335._m37))) / (_8862 * _335._m7.y), 0.0, 1.0);
                    }
                    else
                    {
                        _15987 = 1.0;
                    }
                    _15988 = ((_335._m6.w * _335._m34) * (1.0 - smoothstep(0.0, _335._m7.z, _8862))) * mix(_15987, 1.0, _335._m36);
                    break;
                } while(false);
                float3 _8789 = mix((_8778.xyz * _335._m30.xyz) + (_335._m33.xyz * ((((((_8801 * _8801) * _8801) * _8801) * _8805) * _8805) + (0.5 * powr(_8801, 64.0)))), _335._m6.xyz, float3(fast::max(_15988, _335._m6.w * _335._m30.w)));
                _15989 = float4(_8789, mix(0.07999999821186065673828125, 1.0, (((_8727 * _8727) * _8727) * _8727) * _8727)) * _3501._m8;
            }
            else
            {
                float4 _15986;
                do
                {
                    if ((_1038._m13 & 2048) == 2048)
                    {
                        _15986 = mix(_1144.sample(_1144Smplr, _3501._m6), _1148.sample(_1148Smplr, _3501._m6), float4(_1038._m20));
                        break;
                    }
                    _15986 = _1144.sample(_1144Smplr, _3501._m6);
                    break;
                } while(false);
                _15989 = _15986 * _3501._m8;
            }
            float4 _15992;
            if (_335._m26 == 2)
            {
                float3 _15990;
                do
                {
                    int3 _9024 = clamp(int3(floor(((_3501._m0 - _335._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_335._m5._m3.xyz) - int3(1));
                    int _9051 = (((((_9024.z * int(_335._m5._m3.y)) + _9024.y) * int(_335._m5._m3.x)) + _9024.x) * 2) + 1;
                    if (_1352._m0[_9051] < 3)
                    {
                        _15990 = float3(0.0, 0.20000000298023223876953125, 1.0);
                        break;
                    }
                    else
                    {
                        if (_1352._m0[_9051] < 6)
                        {
                            _15990 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                            break;
                        }
                        else
                        {
                            if (_1352._m0[_9051] < 9)
                            {
                                _15990 = float3(1.0, 0.60000002384185791015625, 0.0);
                                break;
                            }
                        }
                    }
                    _15990 = float3(1.0, 0.100000001490116119384765625, 0.0);
                    break;
                } while(false);
                float3 _8973 = _15990 * (0.5 + dot(_15989.xyz, float3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625)));
                float4 _15691 = _15989;
                _15691.x = _8973.x;
                _15691.y = _8973.y;
                _15691.z = _8973.z;
                _15992 = _15691;
            }
            else
            {
                _15992 = _15989;
            }
            out.m_3495 = _15992;
            if ((_1038._m13 & 65536) == 65536)
            {
                float _9088 = fast::clamp((_3511 - _335._m17) * 0.0078125, 0.0, 1.0);
                float3 _16184;
                float3 _16185;
                float3 _16190;
                if (_9088 < 1.0)
                {
                    float4 _16112;
                    float3 _16113;
                    if ((_1038._m13 & 131072) == 131072)
                    {
                        float _9165 = powr(1.0 + _1038._m10, 4.0);
                        _16113 = fast::normalize(_3501._m3);
                        _16112 = float4(_15992.xyz * powr(8.0 / (_9165 + 2.0), 0.4545454680919647216796875), _9165);
                    }
                    else
                    {
                        float3 _9227 = float3(_3501._m6, 1.0);
                        float3 _9238 = float3(_1038._m9, _1038._m9, 1.0);
                        float3 _9261 = float3(_3501._m6, 2.0);
                        float4 _9262 = _1013.sample(_1013Smplr, _9261.xy, uint(rint(_9261.z)));
                        float2 _9283;
                        _9283.x = _1013.calculate_clamped_lod(_1013Smplr, _3501._m6);
                        _9283.y = _1013.calculate_unclamped_lod(_1013Smplr, _3501._m6);
                        float _9305 = powr(1.0 + (_1038._m10 * _9262.w), 4.0);
                        _16113 = fast::normalize(float3x3(_3501._m4, _3501._m5, _3501._m3) * (((_1013.sample(_1013Smplr, _9227.xy, uint(rint(_9227.z))).xyz * 2.0) - float3(1.0)) * _9238));
                        _16112 = float4(_9262.xyz, _9305 * fast::min(1.0 / (1.0 + (_9305 * ((1.0 / fast::clamp(length(((_1013.sample(_1013Smplr, _9227.xy, uint(rint(_9227.z)), level(0.0)).xyz * 2.0) - float3(1.0)) * _9238), 0.0, 1.0)) - 1.0))), 1.0 / (1.0 + (_9305 * ((1.0 / fast::clamp(length(((_1013.sample(_1013Smplr, _9227.xy, uint(rint(_9227.z)), level(fast::max(1.0, _9283.x))).xyz * 2.0) - float3(1.0)) * _9238), 0.0, 1.0)) - 1.0)))));
                    }
                    float3 _9361 = powr(fast::max(_16112.xyz, float3(0.0)), float3(2.2000000476837158203125));
                    float _9214 = _9361.x;
                    float4 _15698;
                    _15698.x = _9214;
                    float _9216 = _9361.y;
                    _15698.y = _9216;
                    float _9218 = _9361.z;
                    _15698.z = _9218;
                    float _9369 = fract(sin(dot(_3501._m0, float3(12.98980045318603515625, 78.233001708984375, 45.16400146484375))) * 43758.546875) * 6.28318500518798828125;
                    float _9100 = sin(_9369);
                    float _9102 = cos(_9369);
                    float3 _9484 = fast::normalize(_3501._m1);
                    float _9505 = 0.5 * _9484.z;
                    float4 _9543 = _1441.sample(_1441Smplr, _3501._m7);
                    float4 _9550 = _1441.sample(_1441Smplr, _3501._m7);
                    float _9515 = fast::max(0.25, _9543.y) * (1.0 - (_9550.x * _335._m16));
                    float3 _16115;
                    _16115 = float3(0.0);
                    for (int _16114 = 0; _16114 < _335._m27; )
                    {
                        float3 _9603 = (_335._m29[_16114]._m1.xyz * _335._m29[_16114]._m1.w) * _335._m13;
                        _16115 += (powr(fast::max(mix(float3(dot(_9603, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _9603, float3(_335._m14)), float3(0.0)), float3(2.2000000476837158203125)) * fast::max(_335._m29[_16114]._m0.z, 0.0));
                        _16114++;
                        continue;
                    }
                    float3 _9538 = (powr(fast::max((powr(float3(2.0) + _908.sample(_908Smplr, _9484, level(6.0)).xyz, float3(2.0)) * float3(_335._m12)) * _9515, float3(0.0)), float3(2.2000000476837158203125)) * mix(0.5, 1.0, 0.5 + _9505)) + (((_16115 * float3(0.1500000059604644775390625, 0.1599999964237213134765625, 0.0900000035762786865234375)) * powr(fast::max(float3(_9515), float3(0.0)), float3(2.2000000476837158203125))) * (0.5 - _9505));
                    float3 _16127;
                    float3 _16130;
                    if (_335._m23 == 0)
                    {
                        int3 _9644 = clamp(int3(floor(((_3501._m0 - _335._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_335._m5._m3.xyz) - int3(1));
                        int _9665 = ((((_9644.z * int(_335._m5._m3.y)) + _9644.y) * int(_335._m5._m3.x)) + _9644.x) * 2;
                        int _9671 = _9665 + 1;
                        float3 _16128;
                        float3 _16131;
                        _16131 = float3(0.0);
                        _16128 = float3(0.0);
                        float3 _16749;
                        float3 _16750;
                        for (int _16116 = 0; _16116 < _1352._m0[_9671]; _16131 = _16750, _16128 = _16749, _16116++)
                        {
                            int _9414 = _1352._m0[_9665] + _16116;
                            do
                            {
                                float3 _9708 = _2879._m1[_1369._m0[_9414]]._m0.xyz - _3501._m0;
                                float _9717 = fast::clamp(1.0 - (length(_9708) / _2879._m1[_1369._m0[_9414]]._m0.w), 0.0, 1.0);
                                if (_9717 <= 0.0)
                                {
                                    _16750 = _16131;
                                    _16749 = _16128;
                                    break;
                                }
                                float3 _9731 = fast::normalize(_335._m2 * float4(_9708, 0.0)).xyz;
                                float _9746 = dot(_9731, _16113);
                                float _16597;
                                if ((((_1038._m7 & 112) != int(0u)) || ((_1038._m7 & 8) != int(0u))) || (_1038._m13 != 0))
                                {
                                    _16597 = abs(_9746);
                                }
                                else
                                {
                                    _16597 = fast::max(0.0, _9746);
                                }
                                if ((_9717 * _16597) <= 0.0)
                                {
                                    _16750 = _16131;
                                    _16749 = _16128;
                                    break;
                                }
                                float3 _9818 = (_2879._m1[_1369._m0[_9414]]._m1.xyz * _2879._m1[_1369._m0[_9414]]._m1.w) * _335._m13;
                                float3 _9831 = powr(fast::max(mix(float3(dot(_9818, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _9818, float3(_335._m14)) * _9717, float3(0.0)), float3(2.2000000476837158203125));
                                float _16655;
                                do
                                {
                                    if (_2879._m1[_1369._m0[_9414]]._m2.x < 0.0)
                                    {
                                        _16655 = 1.0;
                                        break;
                                    }
                                    float2 _9894 = float2(int2(_2165.get_width(), _2165.get_height()));
                                    float2 _9901 = _2879._m1[_1369._m0[_9414]]._m2 / _9894;
                                    float3 _9911 = _3501._m0 - _2879._m1[_1369._m0[_9414]]._m0.xyz;
                                    float _9923 = ((_2879._m1[_1369._m0[_9414]]._m0.w * 3.0) * (length(_9911) / _2879._m1[_1369._m0[_9414]]._m0.w)) * 0.004999999888241291046142578125;
                                    float3 _9945 = (_3501._m0 + ((_3501._m1 * _9923) * (1.0 - fast::max(dot(_3501._m1, fast::normalize(-_9911)), 0.0)))) - _2879._m1[_1369._m0[_9414]]._m0.xyz;
                                    float _9951 = length(_9945) / _2879._m1[_1369._m0[_9414]]._m0.w;
                                    float3 _10082 = abs(_9945);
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
                                    int _16600;
                                    if (_10095)
                                    {
                                        _16600 = (_9945.x > 0.0) ? 0 : 1;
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
                                        int _16602;
                                        if (_10129)
                                        {
                                            _16602 = (_9945.y > 0.0) ? 2 : 3;
                                        }
                                        else
                                        {
                                            _16602 = (_9945.z > 0.0) ? 4 : 5;
                                        }
                                        _16600 = _16602;
                                    }
                                    float3 _16605;
                                    float3 _16610;
                                    if (_16600 == 0)
                                    {
                                        _16610 = float3(0.0, -1.0, 0.0);
                                        _16605 = float3(0.0, 0.0, -1.0);
                                    }
                                    else
                                    {
                                        float3 _16606;
                                        float3 _16611;
                                        if (_16600 == 1)
                                        {
                                            _16611 = float3(0.0, -1.0, 0.0);
                                            _16606 = float3(0.0, 0.0, 1.0);
                                        }
                                        else
                                        {
                                            float3 _16607;
                                            float3 _16612;
                                            if (_16600 == 2)
                                            {
                                                _16612 = float3(0.0, 0.0, 1.0);
                                                _16607 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                bool _10193 = _16600 == 3;
                                                float3 _16608;
                                                if (_10193)
                                                {
                                                    _16608 = float3(1.0, 0.0, 0.0);
                                                }
                                                else
                                                {
                                                    _16608 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_16600 == 4));
                                                }
                                                _16612 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_10193));
                                                _16607 = _16608;
                                            }
                                            _16611 = _16612;
                                            _16606 = _16607;
                                        }
                                        _16610 = _16611;
                                        _16605 = _16606;
                                    }
                                    float2 _9963 = float2(0.5) / _9894;
                                    float2 _9966 = _9901 + _9963;
                                    float2 _9972 = (_9901 + float2(0.03125)) - _9963;
                                    float _9979 = _9717 * fast::clamp(1.0 - (_3511 * 0.00048828125), 0.0, 1.0);
                                    int _16615;
                                    if (_9979 > 0.300000011920928955078125)
                                    {
                                        _16615 = 1;
                                    }
                                    else
                                    {
                                        _16615 = (_9979 > 0.100000001490116119384765625) ? 2 : 4;
                                    }
                                    int _9992 = max(1, (_335._m18 / _16615));
                                    float _16617;
                                    _16617 = 0.0;
                                    float _10066;
                                    for (int _16616 = 0; _16616 < _9992; _16617 = _10066, _16616++)
                                    {
                                        float3 _10038 = _9945 + (((_16605 * ((_9102 * _2432[_16616].x) - (_9100 * _2432[_16616].y))) - (_16610 * ((_9100 * _2432[_16616].x) + (_9102 * _2432[_16616].y)))) * _9923);
                                        float3 _10210 = abs(_10038);
                                        float _10212 = _10210.x;
                                        float _10214 = _10210.y;
                                        bool _10215 = _10212 >= _10214;
                                        bool _10223;
                                        if (_10215)
                                        {
                                            _10223 = _10212 >= _10210.z;
                                        }
                                        else
                                        {
                                            _10223 = _10215;
                                        }
                                        float _16618;
                                        float _16623;
                                        float _16628;
                                        int _16633;
                                        if (_10223)
                                        {
                                            bool _10229 = _10038.x > 0.0;
                                            float _16619;
                                            if (_10229)
                                            {
                                                _16619 = -_10038.z;
                                            }
                                            else
                                            {
                                                _16619 = _10038.z;
                                            }
                                            _16633 = _10229 ? 0 : 1;
                                            _16628 = _10212;
                                            _16623 = -_10038.y;
                                            _16618 = _16619;
                                        }
                                        else
                                        {
                                            bool _10249 = _10214 >= _10212;
                                            bool _10257;
                                            if (_10249)
                                            {
                                                _10257 = _10214 >= _10210.z;
                                            }
                                            else
                                            {
                                                _10257 = _10249;
                                            }
                                            float _16620;
                                            float _16625;
                                            float _16630;
                                            int _16635;
                                            if (_10257)
                                            {
                                                bool _10263 = _10038.y > 0.0;
                                                float _16626;
                                                if (_10263)
                                                {
                                                    _16626 = _10038.z;
                                                }
                                                else
                                                {
                                                    _16626 = -_10038.z;
                                                }
                                                _16635 = _10263 ? 2 : 3;
                                                _16630 = _10214;
                                                _16625 = _16626;
                                                _16620 = _10038.x;
                                            }
                                            else
                                            {
                                                bool _10281 = _10038.z > 0.0;
                                                float _16622;
                                                if (_10281)
                                                {
                                                    _16622 = _10038.x;
                                                }
                                                else
                                                {
                                                    _16622 = -_10038.x;
                                                }
                                                _16635 = _10281 ? 4 : 5;
                                                _16630 = _10210.z;
                                                _16625 = -_10038.y;
                                                _16620 = _16622;
                                            }
                                            _16633 = _16635;
                                            _16628 = _16630;
                                            _16623 = _16625;
                                            _16618 = _16620;
                                        }
                                        float2 _10306 = (float2(_16618, _16623) / float2(2.0 * _16628)) + float2(0.5);
                                        _10306.y = 1.0 - _10306.y;
                                        float3 _10062 = float3(fast::clamp(_9901 + (_10306 * float2(0.03125)), _9966, _9972), _9951);
                                        float _16638;
                                        do
                                        {
                                            if (_16633 == 0)
                                            {
                                                _16638 = _2165.sample_compare(_2165Smplr, _10062.xy, _9951);
                                                break;
                                            }
                                            else
                                            {
                                                if (_16633 == 1)
                                                {
                                                    _16638 = _2176.sample_compare(_2176Smplr, _10062.xy, _9951);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_16633 == 2)
                                                    {
                                                        _16638 = _2187.sample_compare(_2187Smplr, _10062.xy, _9951);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_16633 == 3)
                                                        {
                                                            _16638 = _2198.sample_compare(_2198Smplr, _10062.xy, _9951);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            if (_16633 == 4)
                                                            {
                                                                _16638 = _2209.sample_compare(_2209Smplr, _10062.xy, _9951);
                                                                break;
                                                            }
                                                            else
                                                            {
                                                                _16638 = _2216.sample_compare(_2216Smplr, _10062.xy, _9951);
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
                                        _10066 = _16617 + _16638;
                                    }
                                    _16655 = _16617 / float(_9992);
                                    break;
                                } while(false);
                                if (_16655 <= 0.0)
                                {
                                    _16750 = _16131;
                                    _16749 = _16128;
                                    break;
                                }
                                float3 _10381 = fast::normalize(_9731 + _3506);
                                float _10386 = fast::max(0.0, dot(_10381, _3506));
                                float _10423 = 1.0 - fast::clamp(_10386, 0.0, 1.0);
                                float _10426 = _10423 * _10423;
                                _16750 = _16131 + ((_9831 * _16597) * _16655);
                                _16749 = _16128 + (((_9831 * _16655) * (_15698.xyz + (fast::max(float3(0.0), float3(fast::clamp(50.0 * fast::max(_9214, fast::max(_9216, _9218)), 0.0, 1.0)) - _15698.xyz) * ((_10426 * _10426) * _10423)))) * (((((_16112.w + 2.0) * 0.125) * powr(fast::max(0.0, dot(_10381, _16113)), _16112.w)) / fast::max(_10386 * _10386, 0.0199999995529651641845703125)) * fast::max(0.0, _9746)));
                                break;
                            } while(false);
                        }
                        _16130 = _16131;
                        _16127 = _16128;
                    }
                    else
                    {
                        _16130 = float3(0.0);
                        _16127 = float3(0.0);
                    }
                    float3 _16126;
                    float3 _16129;
                    _16129 = _16130;
                    _16126 = _16127;
                    spvUnsafeArray<uint4, 4> _9382;
                    float3 _17480;
                    float3 _17481;
                    for (int _16117 = 0; _16117 < _2909._m0; _16129 = _17481, _16126 = _17480, _16117++)
                    {
                        _9382[0] = _2916._m0[0u];
                        _9382[1] = _2916._m0[1u];
                        _9382[2] = _2916._m0[2u];
                        _9382[3] = _2916._m0[3u];
                        if ((_9382[_16117 >> 7][(_16117 >> 5) & 3] & (1u << uint(_16117 & 31))) != 0u)
                        {
                            float3 _16569;
                            float3 _16570;
                            do
                            {
                                float3 _10492 = _2909._m1[_16117]._m0.xyz - _3501._m0;
                                float _10501 = fast::clamp(1.0 - (length(_10492) / _2909._m1[_16117]._m0.w), 0.0, 1.0);
                                if (_10501 <= 0.0)
                                {
                                    _16570 = _16129;
                                    _16569 = _16126;
                                    break;
                                }
                                float3 _10515 = fast::normalize(_335._m2 * float4(_10492, 0.0)).xyz;
                                float _10530 = dot(_10515, _16113);
                                float _16417;
                                if ((((_1038._m7 & 112) != int(0u)) || ((_1038._m7 & 8) != int(0u))) || (_1038._m13 != 0))
                                {
                                    _16417 = abs(_10530);
                                }
                                else
                                {
                                    _16417 = fast::max(0.0, _10530);
                                }
                                if ((_10501 * _16417) <= 0.0)
                                {
                                    _16570 = _16129;
                                    _16569 = _16126;
                                    break;
                                }
                                float3 _10602 = (_2909._m1[_16117]._m1.xyz * _2909._m1[_16117]._m1.w) * _335._m13;
                                float3 _10615 = powr(fast::max(mix(float3(dot(_10602, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _10602, float3(_335._m14)) * _10501, float3(0.0)), float3(2.2000000476837158203125));
                                float _16475;
                                do
                                {
                                    if (_2909._m1[_16117]._m2.x < 0.0)
                                    {
                                        _16475 = 1.0;
                                        break;
                                    }
                                    float2 _10678 = float2(int2(_2165.get_width(), _2165.get_height()));
                                    float2 _10685 = _2909._m1[_16117]._m2 / _10678;
                                    float3 _10695 = _3501._m0 - _2909._m1[_16117]._m0.xyz;
                                    float _10707 = ((_2909._m1[_16117]._m0.w * 3.0) * (length(_10695) / _2909._m1[_16117]._m0.w)) * 0.004999999888241291046142578125;
                                    float3 _10729 = (_3501._m0 + ((_3501._m1 * _10707) * (1.0 - fast::max(dot(_3501._m1, fast::normalize(-_10695)), 0.0)))) - _2909._m1[_16117]._m0.xyz;
                                    float _10735 = length(_10729) / _2909._m1[_16117]._m0.w;
                                    float3 _10866 = abs(_10729);
                                    float _10868 = _10866.x;
                                    float _10870 = _10866.y;
                                    bool _10871 = _10868 >= _10870;
                                    bool _10879;
                                    if (_10871)
                                    {
                                        _10879 = _10868 >= _10866.z;
                                    }
                                    else
                                    {
                                        _10879 = _10871;
                                    }
                                    int _16420;
                                    if (_10879)
                                    {
                                        _16420 = (_10729.x > 0.0) ? 0 : 1;
                                    }
                                    else
                                    {
                                        bool _10905 = _10870 >= _10868;
                                        bool _10913;
                                        if (_10905)
                                        {
                                            _10913 = _10870 >= _10866.z;
                                        }
                                        else
                                        {
                                            _10913 = _10905;
                                        }
                                        int _16422;
                                        if (_10913)
                                        {
                                            _16422 = (_10729.y > 0.0) ? 2 : 3;
                                        }
                                        else
                                        {
                                            _16422 = (_10729.z > 0.0) ? 4 : 5;
                                        }
                                        _16420 = _16422;
                                    }
                                    float3 _16425;
                                    float3 _16430;
                                    if (_16420 == 0)
                                    {
                                        _16430 = float3(0.0, -1.0, 0.0);
                                        _16425 = float3(0.0, 0.0, -1.0);
                                    }
                                    else
                                    {
                                        float3 _16426;
                                        float3 _16431;
                                        if (_16420 == 1)
                                        {
                                            _16431 = float3(0.0, -1.0, 0.0);
                                            _16426 = float3(0.0, 0.0, 1.0);
                                        }
                                        else
                                        {
                                            float3 _16427;
                                            float3 _16432;
                                            if (_16420 == 2)
                                            {
                                                _16432 = float3(0.0, 0.0, 1.0);
                                                _16427 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                bool _10977 = _16420 == 3;
                                                float3 _16428;
                                                if (_10977)
                                                {
                                                    _16428 = float3(1.0, 0.0, 0.0);
                                                }
                                                else
                                                {
                                                    _16428 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_16420 == 4));
                                                }
                                                _16432 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_10977));
                                                _16427 = _16428;
                                            }
                                            _16431 = _16432;
                                            _16426 = _16427;
                                        }
                                        _16430 = _16431;
                                        _16425 = _16426;
                                    }
                                    float2 _10747 = float2(0.5) / _10678;
                                    float2 _10750 = _10685 + _10747;
                                    float2 _10756 = (_10685 + float2(0.03125)) - _10747;
                                    float _10763 = _10501 * fast::clamp(1.0 - (_3511 * 0.00048828125), 0.0, 1.0);
                                    int _16435;
                                    if (_10763 > 0.300000011920928955078125)
                                    {
                                        _16435 = 1;
                                    }
                                    else
                                    {
                                        _16435 = (_10763 > 0.100000001490116119384765625) ? 2 : 4;
                                    }
                                    int _10776 = max(1, (_335._m18 / _16435));
                                    float _16437;
                                    _16437 = 0.0;
                                    float _10850;
                                    for (int _16436 = 0; _16436 < _10776; _16437 = _10850, _16436++)
                                    {
                                        float3 _10822 = _10729 + (((_16425 * ((_9102 * _2432[_16436].x) - (_9100 * _2432[_16436].y))) - (_16430 * ((_9100 * _2432[_16436].x) + (_9102 * _2432[_16436].y)))) * _10707);
                                        float3 _10994 = abs(_10822);
                                        float _10996 = _10994.x;
                                        float _10998 = _10994.y;
                                        bool _10999 = _10996 >= _10998;
                                        bool _11007;
                                        if (_10999)
                                        {
                                            _11007 = _10996 >= _10994.z;
                                        }
                                        else
                                        {
                                            _11007 = _10999;
                                        }
                                        float _16438;
                                        float _16443;
                                        float _16448;
                                        int _16453;
                                        if (_11007)
                                        {
                                            bool _11013 = _10822.x > 0.0;
                                            float _16439;
                                            if (_11013)
                                            {
                                                _16439 = -_10822.z;
                                            }
                                            else
                                            {
                                                _16439 = _10822.z;
                                            }
                                            _16453 = _11013 ? 0 : 1;
                                            _16448 = _10996;
                                            _16443 = -_10822.y;
                                            _16438 = _16439;
                                        }
                                        else
                                        {
                                            bool _11033 = _10998 >= _10996;
                                            bool _11041;
                                            if (_11033)
                                            {
                                                _11041 = _10998 >= _10994.z;
                                            }
                                            else
                                            {
                                                _11041 = _11033;
                                            }
                                            float _16440;
                                            float _16445;
                                            float _16450;
                                            int _16455;
                                            if (_11041)
                                            {
                                                bool _11047 = _10822.y > 0.0;
                                                float _16446;
                                                if (_11047)
                                                {
                                                    _16446 = _10822.z;
                                                }
                                                else
                                                {
                                                    _16446 = -_10822.z;
                                                }
                                                _16455 = _11047 ? 2 : 3;
                                                _16450 = _10998;
                                                _16445 = _16446;
                                                _16440 = _10822.x;
                                            }
                                            else
                                            {
                                                bool _11065 = _10822.z > 0.0;
                                                float _16442;
                                                if (_11065)
                                                {
                                                    _16442 = _10822.x;
                                                }
                                                else
                                                {
                                                    _16442 = -_10822.x;
                                                }
                                                _16455 = _11065 ? 4 : 5;
                                                _16450 = _10994.z;
                                                _16445 = -_10822.y;
                                                _16440 = _16442;
                                            }
                                            _16453 = _16455;
                                            _16448 = _16450;
                                            _16443 = _16445;
                                            _16438 = _16440;
                                        }
                                        float2 _11090 = (float2(_16438, _16443) / float2(2.0 * _16448)) + float2(0.5);
                                        _11090.y = 1.0 - _11090.y;
                                        float3 _10846 = float3(fast::clamp(_10685 + (_11090 * float2(0.03125)), _10750, _10756), _10735);
                                        float _16458;
                                        do
                                        {
                                            if (_16453 == 0)
                                            {
                                                _16458 = _2165.sample_compare(_2165Smplr, _10846.xy, _10735);
                                                break;
                                            }
                                            else
                                            {
                                                if (_16453 == 1)
                                                {
                                                    _16458 = _2176.sample_compare(_2176Smplr, _10846.xy, _10735);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_16453 == 2)
                                                    {
                                                        _16458 = _2187.sample_compare(_2187Smplr, _10846.xy, _10735);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_16453 == 3)
                                                        {
                                                            _16458 = _2198.sample_compare(_2198Smplr, _10846.xy, _10735);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            if (_16453 == 4)
                                                            {
                                                                _16458 = _2209.sample_compare(_2209Smplr, _10846.xy, _10735);
                                                                break;
                                                            }
                                                            else
                                                            {
                                                                _16458 = _2216.sample_compare(_2216Smplr, _10846.xy, _10735);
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
                                        _10850 = _16437 + _16458;
                                    }
                                    _16475 = _16437 / float(_10776);
                                    break;
                                } while(false);
                                if (_16475 <= 0.0)
                                {
                                    _16570 = _16129;
                                    _16569 = _16126;
                                    break;
                                }
                                float3 _11165 = fast::normalize(_10515 + _3506);
                                float _11170 = fast::max(0.0, dot(_11165, _3506));
                                float _11207 = 1.0 - fast::clamp(_11170, 0.0, 1.0);
                                float _11210 = _11207 * _11207;
                                _16570 = _16129 + ((_10615 * _16417) * _16475);
                                _16569 = _16126 + (((_10615 * _16475) * (_15698.xyz + (fast::max(float3(0.0), float3(fast::clamp(50.0 * fast::max(_9214, fast::max(_9216, _9218)), 0.0, 1.0)) - _15698.xyz) * ((_11210 * _11210) * _11207)))) * (((((_16112.w + 2.0) * 0.125) * powr(fast::max(0.0, dot(_11165, _16113)), _16112.w)) / fast::max(_11170 * _11170, 0.0199999995529651641845703125)) * fast::max(0.0, _10530)));
                                break;
                            } while(false);
                            _17481 = _16570;
                            _17480 = _16569;
                        }
                        else
                        {
                            _17481 = _16129;
                            _17480 = _16126;
                        }
                    }
                    float3 _16180;
                    do
                    {
                        float4 _11326 = _1426.sample(_1426Smplr, _3501._m7);
                        float3 _11334 = ((_11326.xyz * 2.0) - float3(1.0)) * _335._m15;
                        float _11252 = length(_11334);
                        if (_11252 == 0.0)
                        {
                            _16180 = _16129;
                            break;
                        }
                        float _11278 = _11252 * ((dot(_3501._m3, fast::normalize(float3x3(_335._m2[0].xyz, _335._m2[1].xyz, _335._m2[2].xyz) * _11334)) < (-0.25)) ? 0.25 : 1.0);
                        if (_11278 == 0.0)
                        {
                            _16180 = _16129;
                            break;
                        }
                        float3 _11294 = (_3501._m0 * 0.0500000007450580596923828125) + float3(float(_335._m11) * 0.0005000000237487256526947021484375);
                        float3 _11349 = floor(_11294);
                        float3 _11352 = _11294 - _11349;
                        float3 _11360 = (_11352 * _11352) * (float3(3.0) - (_11352 * 2.0));
                        float3 _11434 = fract(_11349 * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11443 = _11434 + float3(dot(_11434, _11434.yxz + float3(19.1900005340576171875)));
                        float _11445 = _11443.x;
                        float _11447 = _11443.y;
                        float _11450 = _11443.z;
                        float3 _11477 = fract((_11349 + float3(1.0, 0.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11486 = _11477 + float3(dot(_11477, _11477.yxz + float3(19.1900005340576171875)));
                        float _11488 = _11486.x;
                        float _11490 = _11486.y;
                        float _11493 = _11486.z;
                        float _11374 = _11360.x;
                        float3 _11520 = fract((_11349 + float3(0.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11529 = _11520 + float3(dot(_11520, _11520.yxz + float3(19.1900005340576171875)));
                        float _11531 = _11529.x;
                        float _11533 = _11529.y;
                        float _11536 = _11529.z;
                        float3 _11563 = fract((_11349 + float3(1.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11572 = _11563 + float3(dot(_11563, _11563.yxz + float3(19.1900005340576171875)));
                        float _11574 = _11572.x;
                        float _11576 = _11572.y;
                        float _11579 = _11572.z;
                        float _11392 = _11360.z;
                        float3 _11606 = fract((_11349 + float3(0.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11615 = _11606 + float3(dot(_11606, _11606.yxz + float3(19.1900005340576171875)));
                        float _11617 = _11615.x;
                        float _11619 = _11615.y;
                        float _11622 = _11615.z;
                        float3 _11649 = fract((_11349 + float3(1.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11658 = _11649 + float3(dot(_11649, _11649.yxz + float3(19.1900005340576171875)));
                        float _11660 = _11658.x;
                        float _11662 = _11658.y;
                        float _11665 = _11658.z;
                        float3 _11692 = fract((_11349 + float3(0.0, 1.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11701 = _11692 + float3(dot(_11692, _11692.yxz + float3(19.1900005340576171875)));
                        float _11703 = _11701.x;
                        float _11705 = _11701.y;
                        float _11708 = _11701.z;
                        float3 _11735 = fract((_11349 + float3(1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11744 = _11735 + float3(dot(_11735, _11735.yxz + float3(19.1900005340576171875)));
                        float _11746 = _11744.x;
                        float _11748 = _11744.y;
                        float _11751 = _11744.z;
                        float _11429 = mix(mix(mix(dot(_11352, float3(-1.0) + (fract(float3((_11445 + _11447) * _11450, (_11445 + _11450) * _11447, (_11447 + _11450) * _11445)) * 2.0)), dot(_11352 - float3(1.0, 0.0, 0.0), float3(-1.0) + (fract(float3((_11488 + _11490) * _11493, (_11488 + _11493) * _11490, (_11490 + _11493) * _11488)) * 2.0)), _11374), mix(dot(_11352 - float3(0.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_11531 + _11533) * _11536, (_11531 + _11536) * _11533, (_11533 + _11536) * _11531)) * 2.0)), dot(_11352 - float3(1.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_11574 + _11576) * _11579, (_11574 + _11579) * _11576, (_11576 + _11579) * _11574)) * 2.0)), _11374), _11392), mix(mix(dot(_11352 - float3(0.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_11617 + _11619) * _11622, (_11617 + _11622) * _11619, (_11619 + _11622) * _11617)) * 2.0)), dot(_11352 - float3(1.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_11660 + _11662) * _11665, (_11660 + _11665) * _11662, (_11662 + _11665) * _11660)) * 2.0)), _11374), mix(dot(_11352 - float3(0.0, 1.0, 1.0), float3(-1.0) + (fract(float3((_11703 + _11705) * _11708, (_11703 + _11708) * _11705, (_11705 + _11708) * _11703)) * 2.0)), dot(_11352 - float3(1.0), float3(-1.0) + (fract(float3((_11746 + _11748) * _11751, (_11746 + _11751) * _11748, (_11748 + _11751) * _11746)) * 2.0)), _11374), _11392), _11360.y);
                        _16180 = _16129 + fast::max(float3(0.0), ((_9538 + _16129) * _11278) * fast::clamp(powr(1.019999980926513671875 - abs(_11429), 5.0), 0.0, 1.0));
                        break;
                    } while(false);
                    bool _11796 = (_1038._m7 & 112) != int(0u);
                    bool _11800 = (_1038._m7 & 8) != int(0u);
                    bool _11803 = _1038._m13 != 0;
                    float3 _16182;
                    float3 _16183;
                    _16183 = _16180;
                    _16182 = _16126;
                    float3 _17494;
                    float3 _17495;
                    float _17640;
                    float _16330;
                    for (int _16181 = 0; _16181 < _335._m27; _16330 = _17640, _16183 = _17495, _16182 = _17494, _16181++)
                    {
                        float3 _11823 = fast::normalize(_335._m2 * float4(_335._m29[_16181]._m0.xyz, 0.0)).xyz;
                        float _11827 = dot(_11823, _16113);
                        float _16298;
                        if ((_11796 || _11800) || _11803)
                        {
                            _16298 = abs(_11827);
                        }
                        else
                        {
                            _16298 = fast::max(0.0, _11827);
                        }
                        if (_16298 <= 0.0)
                        {
                            _17640 = _16330;
                            _17495 = _16183;
                            _17494 = _16182;
                            continue;
                        }
                        float _16346;
                        if (_335._m29[_16181]._m5 > 0.0)
                        {
                            float _11942 = mix(1.0, _1620.sample(_1620Smplr, (((_3501._m0.xy + (_335._m41.xy * (_335._m41.z - _3501._m0.z))) - _335._m40.xy) * _335._m40.zw), level(0.0)).x, _335._m29[_16181]._m5 * fast::clamp(1.0 - ((_3501._m0.z - _335._m41.z) * _335._m41.w), 0.0, 1.0));
                            if (_11942 <= 0.0)
                            {
                                _17640 = _16330;
                                _17495 = _16183;
                                _17494 = _16182;
                                continue;
                            }
                            _16346 = _11942;
                        }
                        else
                        {
                            _16346 = 1.0;
                        }
                        float _16325;
                        do
                        {
                            if (_335._m29[_16181]._m3 == 0)
                            {
                                _16325 = 1.0;
                                break;
                            }
                            float2 _11994 = float2(1.0) / float2(int3(_1735.get_width(), _1735.get_height(), _1735.get_array_size()).xy);
                            bool _16317;
                            float _16326;
                            int _16301 = 0;
                            for (;;)
                            {
                                if (_16301 < _335._m29[_16181]._m3)
                                {
                                    int _12077 = _16301 / 4;
                                    int _12079 = spvSMod(_16301, 4);
                                    float4 _12095 = _335._m29[_16181]._m7[_16301] * float4(_3501._m0 + (_9484 * _335._m29[_16181]._m2[_12077][_12079]), 1.0);
                                    float _12098 = _12095.x * 0.5;
                                    float _12099 = _12098 + 0.5;
                                    float _12102 = _12095.y * 0.5;
                                    float _12103 = 0.5 - _12102;
                                    float _12105 = _12095.z;
                                    float3 _12106 = float3(_12099, _12103, _12105);
                                    float _12122 = _11994.x * 2.0;
                                    float _12123 = fast::min(fast::min(_12099, _12103), fast::min(0.5 - _12098, _12102 + 0.5)) - _12122;
                                    if ((isunordered(_12123, 0.0) || _12123 < 0.0))
                                    {
                                        _16301++;
                                        continue;
                                    }
                                    float _12171 = float(_335._m29[_16181]._m4 + _16301);
                                    int _16302;
                                    float _16303;
                                    _16303 = 0.0;
                                    _16302 = -1;
                                    float _16324;
                                    for (; _16302 <= 1; _16303 = _16324, _16302++)
                                    {
                                        _16324 = _16303;
                                        for (int _16322 = -1; _16322 <= 1; )
                                        {
                                            float4 _12198 = float4(_12106.xy + (float2(float(_16302), float(_16322)) * _11994), _12171, _12105);
                                            _16324 += _1735.sample_compare(_1735Smplr, _12198.xy, uint(rint(_12198.z)), _12105);
                                            _16322++;
                                            continue;
                                        }
                                    }
                                    float _12212 = _16303 * 0.111111111938953399658203125;
                                    int _12143 = _16301 + 1;
                                    bool _12149 = _335._m29[_16181]._m6 > 0.0;
                                    float _16304;
                                    if ((_12143 == _335._m29[_16181]._m3) && _12149)
                                    {
                                        _16304 = mix(1.0, _12212, fast::clamp(_12123 / _335._m29[_16181]._m6, 0.0, 1.0));
                                    }
                                    else
                                    {
                                        _16304 = _12212;
                                    }
                                    float _12019 = _12123 * 10.0;
                                    bool _12021 = _12019 < 1.0;
                                    bool _12028;
                                    if (_12021)
                                    {
                                        _12028 = _12143 < _335._m29[_16181]._m3;
                                    }
                                    else
                                    {
                                        _12028 = _12021;
                                    }
                                    float _16314;
                                    if (_12028)
                                    {
                                        float4 _12237 = _335._m29[_16181]._m7[_12143] * float4(_3501._m0 + (_9484 * _335._m29[_16181]._m2[_12143 / 4][spvSMod(_12143, 4)]), 1.0);
                                        float _12240 = _12237.x * 0.5;
                                        float _12241 = _12240 + 0.5;
                                        float _12244 = _12237.y * 0.5;
                                        float _12245 = 0.5 - _12244;
                                        float _12247 = _12237.z;
                                        float3 _12248 = float3(_12241, _12245, _12247);
                                        float _12265 = fast::min(fast::min(_12241, _12245), fast::min(0.5 - _12240, _12244 + 0.5)) - _12122;
                                        float _16315;
                                        if (_12265 >= 0.0)
                                        {
                                            float _12313 = float(_335._m29[_16181]._m4 + _12143);
                                            int _16309;
                                            float _16310;
                                            _16310 = 0.0;
                                            _16309 = -1;
                                            float _16321;
                                            for (; _16309 <= 1; _16310 = _16321, _16309++)
                                            {
                                                _16321 = _16310;
                                                for (int _16319 = -1; _16319 <= 1; )
                                                {
                                                    float4 _12340 = float4(_12248.xy + (float2(float(_16309), float(_16319)) * _11994), _12313, _12247);
                                                    _16321 += _1735.sample_compare(_1735Smplr, _12340.xy, uint(rint(_12340.z)), _12247);
                                                    _16319++;
                                                    continue;
                                                }
                                            }
                                            float _12354 = _16310 * 0.111111111938953399658203125;
                                            float _16311;
                                            if (((_16301 + 2) == _335._m29[_16181]._m3) && _12149)
                                            {
                                                _16311 = mix(1.0, _12354, fast::clamp(_12265 / _335._m29[_16181]._m6, 0.0, 1.0));
                                            }
                                            else
                                            {
                                                _16311 = _12354;
                                            }
                                            _16315 = mix(_16311, _16304, _12019);
                                        }
                                        else
                                        {
                                            float _16316;
                                            if (_12149)
                                            {
                                                _16316 = mix(1.0, _16304, _12019);
                                            }
                                            else
                                            {
                                                _16316 = _16304;
                                            }
                                            _16315 = _16316;
                                        }
                                        _16314 = _16315;
                                    }
                                    else
                                    {
                                        _16314 = _16304;
                                    }
                                    _16326 = _16314;
                                    _16317 = true;
                                    break;
                                }
                                else
                                {
                                    _16326 = _16330;
                                    _16317 = false;
                                    break;
                                }
                            }
                            if (_16317)
                            {
                                _16325 = _16326;
                                break;
                            }
                            _16325 = 1.0;
                            break;
                        } while(false);
                        float _11869 = _16346 * _16325;
                        if (_11869 <= 0.0)
                        {
                            _17640 = _16325;
                            _17495 = _16183;
                            _17494 = _16182;
                            continue;
                        }
                        float3 _12374 = (_335._m29[_16181]._m1.xyz * _335._m29[_16181]._m1.w) * _335._m13;
                        float3 _12387 = powr(fast::max(mix(float3(dot(_12374, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _12374, float3(_335._m14)), float3(0.0)), float3(2.2000000476837158203125));
                        float3 _12406 = fast::normalize(_11823 + _3506);
                        float _12411 = fast::max(0.0, dot(_12406, _3506));
                        float _12448 = 1.0 - fast::clamp(_12411, 0.0, 1.0);
                        float _12451 = _12448 * _12448;
                        _17640 = _16325;
                        _17495 = _16183 + ((_12387 * _16298) * _11869);
                        _17494 = _16182 + (((_12387 * _11869) * (_15698.xyz + (fast::max(float3(0.0), float3(fast::clamp(50.0 * fast::max(_9214, fast::max(_9216, _9218)), 0.0, 1.0)) - _15698.xyz) * ((_12451 * _12451) * _12448)))) * (((((_16112.w + 2.0) * 0.125) * powr(fast::max(0.0, dot(_12406, _16113)), _16112.w)) / fast::max(_12411 * _12411, 0.0199999995529651641845703125)) * fast::max(0.0, _11827)));
                    }
                    _16190 = _16182;
                    _16185 = _16183;
                    _16184 = _9538;
                }
                else
                {
                    _16190 = float3(0.0);
                    _16185 = float3(0.0);
                    _16184 = float3(0.0);
                }
                float3 _16199;
                float3 _16200;
                float3 _16201;
                if (_9088 > 0.0)
                {
                    float3 _9126 = float3(_9088);
                    bool _12499;
                    if (_3521)
                    {
                        _12499 = (_1038._m7 & 120) == 0;
                    }
                    else
                    {
                        _12499 = _3521;
                    }
                    float3 _12502 = fast::normalize(_3501._m1);
                    float3 _16187;
                    _16187 = float3(0.0);
                    float3 _17496;
                    for (int _16186 = 0; _16186 < _335._m27; _16187 = _17496, _16186++)
                    {
                        float _12515 = dot(_335._m29[_16186]._m0.xyz, _12502);
                        float _16276;
                        if (_12499)
                        {
                            _16276 = fast::max(0.0, _12515);
                        }
                        else
                        {
                            _16276 = abs(_12515);
                        }
                        if (_16276 <= 0.0)
                        {
                            _17496 = _16187;
                            continue;
                        }
                        float _16278;
                        if (_335._m29[_16186]._m5 > 0.0)
                        {
                            _16278 = mix(1.0, _1620.sample(_1620Smplr, (((_3501._m0.xy + (_335._m41.xy * (_335._m41.z - _3501._m0.z))) - _335._m40.xy) * _335._m40.zw), level(0.0)).x, _335._m29[_16186]._m5 * fast::clamp(1.0 - ((_3501._m0.z - _335._m41.z) * _335._m41.w), 0.0, 1.0));
                        }
                        else
                        {
                            _16278 = 1.0;
                        }
                        float _16291;
                        if (_16278 > 0.0)
                        {
                            float _16281;
                            do
                            {
                                int _12631 = _335._m29[_16186]._m3 - 1;
                                if (_12631 < 0)
                                {
                                    _16281 = 1.0;
                                    break;
                                }
                                float4 _12712 = _335._m29[_16186]._m7[_12631] * float4(_3501._m0 + (_12502 * _335._m29[_16186]._m2[_12631 / 4][spvSMod(_12631, 4)]), 1.0);
                                float _12715 = _12712.x * 0.5;
                                float _12716 = _12715 + 0.5;
                                float _12719 = _12712.y * 0.5;
                                float _12720 = 0.5 - _12719;
                                float _12722 = _12712.z;
                                float _12740 = fast::min(fast::min(_12716, _12720), fast::min(0.5 - _12715, _12719 + 0.5)) - ((float2(1.0) / float2(int3(_1735.get_width(), _1735.get_height(), _1735.get_array_size()).xy)).x * 2.0);
                                if ((isunordered(_12740, 0.0) || _12740 < 0.0))
                                {
                                    _16281 = 1.0;
                                    break;
                                }
                                float4 _12667 = float4(_12716, _12720, float(_335._m29[_16186]._m4 + _12631), _12722);
                                float _12669 = _1735.sample_compare(_1735Smplr, _12667.xy, uint(rint(_12667.z)), _12722);
                                float _16280;
                                if (_335._m29[_16186]._m6 > 0.0)
                                {
                                    _16280 = mix(1.0, _12669, fast::clamp(_12740 / _335._m29[_16186]._m6, 0.0, 1.0));
                                }
                                else
                                {
                                    _16280 = _12669;
                                }
                                _16281 = _16280;
                                break;
                            } while(false);
                            _16291 = _16278 * _16281;
                        }
                        else
                        {
                            _16291 = _16278;
                        }
                        float3 _12762 = (_335._m29[_16186]._m1.xyz * _335._m29[_16186]._m1.w) * _335._m13;
                        _17496 = _16187 + ((powr(fast::max(mix(float3(dot(_12762, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _12762, float3(_335._m14)), float3(0.0)), float3(2.2000000476837158203125)) * _16276) * _16291);
                    }
                    _16201 = mix(_16184, _3501._m9, _9126);
                    _16200 = mix(_16185, _3501._m10 + _16187, _9126);
                    _16199 = _16190 * (1.0 - _9088);
                }
                else
                {
                    _16201 = _16184;
                    _16200 = _16185;
                    _16199 = _16190;
                }
                float4 _3797 = out.m_3495;
                float3 _12796 = powr(fast::max((powr(fast::max(_3797.xyz, float3(0.0)), float3(2.2000000476837158203125)) * mix(float3(1.0), (_16201 * (1.0 - (in.m_3443 * _335._m16))) + _16200, float3(_1038._m18))) + (_16199 * _1038._m18), float3(0.0)), float3(0.4545454680919647216796875));
                out.m_3495.x = _12796.x;
                out.m_3495.y = _12796.y;
                out.m_3495.z = _12796.z;
            }
            if ((_1038._m13 & 262144) == 262144)
            {
                float4 _3823 = out.m_3495;
                float3 _3825 = _3823.xyz + (_15992.xyz * _1038._m19);
                out.m_3495.x = _3825.x;
                out.m_3495.y = _3825.y;
                out.m_3495.z = _3825.z;
            }
            float4 _3833 = out.m_3495;
            float4 _16274;
            do
            {
                float _12924 = _335._m6.w * _335._m34;
                float3 _12998 = transpose(float3x3(_335._m2[0].xyz, _335._m2[1].xyz, _335._m2[2].xyz)) * _335._m2[3].xyz;
                float3 _12999 = -_12998;
                float _12951 = _12999.z;
                float _12955 = fast::min(_12951, _3501._m0.z);
                float _12959 = fast::max(_12951, _3501._m0.z);
                float _12962 = _12959 - _12955;
                float _16251;
                if (_12962 > 1.0)
                {
                    _16251 = ((fast::min(_12959, _335._m35) - fast::min(_12955, _335._m35)) + (_335._m37 * (exp((-fast::max(fast::max(_12955, _335._m35) - _335._m35, 0.0)) / _335._m37) - exp((-fast::max(fast::max(_12959, _335._m35) - _335._m35, 0.0)) / _335._m37)))) / _12962;
                }
                else
                {
                    _16251 = exp((-fast::max((0.5 * (_12955 + _12959)) - _335._m35, 0.0)) / _335._m37);
                }
                float _12938 = _12924 * smoothstep(_335._m7.x, fast::max(_335._m7.y, _335._m7.x + 1.0), _3511 * mix(_16251, 1.0, _335._m36));
                float _16256;
                do
                {
                    if (_335._m6.w <= 0.0)
                    {
                        _16256 = 0.0;
                        break;
                    }
                    float _16252;
                    do
                    {
                        if (_335._m28.y <= 0.0)
                        {
                            _16252 = 0.0;
                            break;
                        }
                        _16252 = smoothstep(_335._m28.x, fast::max(_335._m28.y, _335._m28.x + 1.0), distance(_12999, _3501._m0));
                        break;
                    } while(false);
                    float _16255;
                    do
                    {
                        if (_335._m7.w <= 0.0)
                        {
                            _16255 = 0.0;
                            break;
                        }
                        float _16254;
                        _16254 = 0.0;
                        for (int _16253 = 0; _16253 < 16; )
                        {
                            float2 _13166 = mix(_12999.xy, _3501._m0.xy, float2((float(_16253) + 0.5) * 0.0625));
                            float2 _13177 = fast::min(_13166 - _335._m8.xy, _335._m8.zw - _13166);
                            _16254 += (1.0 - smoothstep(0.0, _335._m7.w, fast::min(_13177.x, _13177.y)));
                            _16253++;
                            continue;
                        }
                        _16255 = 1.0 - exp(-(((_16254 * 0.375) * distance(_12999.xy, _3501._m0.xy)) / _335._m7.w));
                        break;
                    } while(false);
                    _16256 = _335._m6.w * fast::max(_16252, _16255);
                    break;
                } while(false);
                float _16263;
                if ((_1038._m13 & 16777216) == 16777216)
                {
                    _16263 = 1.0 - smoothstep(_1038._m23, _1038._m24, _3511);
                }
                else
                {
                    _16263 = 1.0;
                }
                if ((_1038._m13 & 67108864) == 67108864)
                {
                    float3 _12838 = mix(_3833.xyz, _335._m6.xyz, float3(_12938));
                    float4 _15943;
                    _15943.x = _12838.x;
                    _15943.y = _12838.y;
                    _15943.z = _12838.z;
                    float3 _13217 = fast::normalize(_3501._m0 + _12998);
                    float4 _13251 = _908.sample(_908Smplr, float3(-_13217.x, _13217.yz));
                    float _13274 = fast::max(dot(_13217, _335._m31.xyz), 0.0);
                    float _13278 = 1.0 - abs(_13217.z);
                    float _16269;
                    do
                    {
                        if (_335._m7.z <= 0.0)
                        {
                            _16269 = 0.0;
                            break;
                        }
                        float3 _13333 = fast::normalize(_13217);
                        float _13335 = _13333.z;
                        float _16268;
                        if (_13335 > 0.0)
                        {
                            _16268 = fast::clamp((fast::max(_335._m35 - _12951, 0.0) + (_335._m37 * exp((-fast::max(fast::max(_12951, _335._m35) - _335._m35, 0.0)) / _335._m37))) / (_13335 * _335._m7.y), 0.0, 1.0);
                        }
                        else
                        {
                            _16268 = 1.0;
                        }
                        _16269 = (_12924 * (1.0 - smoothstep(0.0, _335._m7.z, _13335))) * mix(_16268, 1.0, _335._m36);
                        break;
                    } while(false);
                    _16274 = float4(mix(_15943.xyz, mix((_13251.xyz * _335._m30.xyz) + (_335._m33.xyz * ((((((_13274 * _13274) * _13274) * _13274) * _13278) * _13278) + (0.5 * powr(_13274, 64.0)))), _335._m6.xyz, float3(fast::max(_16269, _335._m6.w * _335._m30.w))), float3(_16256)), _3833.w * _16263);
                    break;
                }
                float4 _16275;
                if (_1038._m25 < 0.0)
                {
                    float3 _12875 = mix(_3833.xyz, _335._m6.xyz, float3(_12938));
                    float4 _15965 = _3833;
                    _15965.x = _12875.x;
                    _15965.y = _12875.y;
                    _15965.z = _12875.z;
                    float3 _13418 = fast::normalize(_3501._m0 + _12998);
                    float4 _13452 = _908.sample(_908Smplr, float3(-_13418.x, _13418.yz));
                    float _13475 = fast::max(dot(_13418, _335._m31.xyz), 0.0);
                    float _13479 = 1.0 - abs(_13418.z);
                    float _16265;
                    do
                    {
                        if (_335._m7.z <= 0.0)
                        {
                            _16265 = 0.0;
                            break;
                        }
                        float3 _13534 = fast::normalize(_13418);
                        float _13536 = _13534.z;
                        float _16264;
                        if (_13536 > 0.0)
                        {
                            _16264 = fast::clamp((fast::max(_335._m35 - _12951, 0.0) + (_335._m37 * exp((-fast::max(fast::max(_12951, _335._m35) - _335._m35, 0.0)) / _335._m37))) / (_13536 * _335._m7.y), 0.0, 1.0);
                        }
                        else
                        {
                            _16264 = 1.0;
                        }
                        _16265 = (_12924 * (1.0 - smoothstep(0.0, _335._m7.z, _13536))) * mix(_16264, 1.0, _335._m36);
                        break;
                    } while(false);
                    float3 _12888 = mix(_15965.xyz, mix((_13452.xyz * _335._m30.xyz) + (_335._m33.xyz * ((((((_13475 * _13475) * _13475) * _13475) * _13479) * _13479) + (0.5 * powr(_13475, 64.0)))), _335._m6.xyz, float3(fast::max(_16265, _335._m6.w * _335._m30.w))), float3(_16256));
                    float4 _15978 = _15965;
                    _15978.x = _12888.x;
                    _15978.y = _12888.y;
                    _15978.z = _12888.z;
                    _16275 = _15978;
                }
                else
                {
                    _16275 = mix(float4(_1038._m25, _1038._m25, _1038._m25, _1038._m26), _3833, float4(((1.0 - _12938) * (1.0 - _16256)) * _16263));
                }
                _16274 = _16275;
                break;
            } while(false);
            out.m_3495 = _16274;
        }
        if (_335._m26 == 1)
        {
            float3 _16980;
            do
            {
                int3 _13663 = clamp(int3(floor(((_3501._m0 - _335._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_335._m5._m3.xyz) - int3(1));
                int _13690 = (((((_13663.z * int(_335._m5._m3.y)) + _13663.y) * int(_335._m5._m3.x)) + _13663.x) * 2) + 1;
                if (_1352._m0[_13690] < 3)
                {
                    _16980 = float3(0.0, 0.20000000298023223876953125, 1.0);
                    break;
                }
                else
                {
                    if (_1352._m0[_13690] < 6)
                    {
                        _16980 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                        break;
                    }
                    else
                    {
                        if (_1352._m0[_13690] < 9)
                        {
                            _16980 = float3(1.0, 0.60000002384185791015625, 0.0);
                            break;
                        }
                    }
                }
                _16980 = float3(1.0, 0.100000001490116119384765625, 0.0);
                break;
            } while(false);
            out.m_3495.x = _16980.x;
            out.m_3495.y = _16980.y;
            out.m_3495.z = _16980.z;
        }
        break;
    } while(false);
    return out;
}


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

struct _2913
{
    float4 _m0;
    float4 _m1;
    float2 _m2;
};

struct _2915
{
    int _m0;
    _2913 _m1[1];
};

struct _2945
{
    int _m0;
    _2913 _m1[1];
};

struct _2952
{
    uint4 _m0[4];
    float _m1;
};

constant float _16274 = {};
constant float3 _16283 = {};
constant float4 _16308 = {};
constant float4 _18177 = {};

constant spvUnsafeArray<float2, 16> _2432 = spvUnsafeArray<float2, 16>({ float2(0.2770744860172271728515625, 0.69514548778533935546875), float2(-0.59327852725982666015625, -0.1203283965587615966796875), float2(0.449474990367889404296875, 0.246909797191619873046875), float2(-0.1460638940334320068359375, -0.5679666996002197265625), float2(0.64004981517791748046875, -0.407194793224334716796875), float2(-0.3631913959980010986328125, 0.79357779026031494140625), float2(0.124885700643062591552734375, -0.897523820400238037109375), float2(-0.7720317840576171875, 0.443845808506011962890625), float2(0.88518059253692626953125, 0.1653372943401336669921875), float2(-0.52380120754241943359375, -0.726029574871063232421875), float2(0.3642682135105133056640625, 0.596805393695831298828125), float2(-0.833170115947723388671875, -0.33283460140228271484375), float2(0.552725970745086669921875, -0.698580920696258544921875), float2(-0.24071229994297027587890625, 0.3153156936168670654296875), float2(0.72694051265716552734375, -0.14306400716304779052734375), float2(-0.64446747303009033203125, 0.64446747303009033203125) });

struct main0_out
{
    float4 m_3534 [[color(0)]];
    float m_3493 [[color(1)]];
};

struct main0_in
{
    float3 m_3540_m0 [[user(locn0)]];
    float3 m_3540_m1 [[user(locn1)]];
    float3 m_3540_m2 [[user(locn2)]];
    float3 m_3540_m3 [[user(locn3)]];
    float3 m_3540_m4 [[user(locn4)]];
    float3 m_3540_m5 [[user(locn5)]];
    float2 m_3540_m6 [[user(locn6)]];
    float3 m_3540_m7 [[user(locn7)]];
    float4 m_3540_m8 [[user(locn8)]];
    float3 m_3540_m9 [[user(locn9)]];
    float3 m_3540_m10 [[user(locn10)]];
    float m_3540_m11 [[user(locn11)]];
    float m_3498 [[user(locn12), flat]];
    float m_3482 [[user(locn13)]];
};

fragment main0_out main0(main0_in in [[stage_in]], constant _333& _335 [[buffer(0)]], constant _2952& _2954 [[buffer(1)]], constant _1036& _1038 [[buffer(2)]], const device _2915& _2917 [[buffer(3)]], const device _2945& _2947 [[buffer(4)]], const device _1350& _1352 [[buffer(5)]], const device _1367& _1369 [[buffer(6)]], texture2d_array<float> _1013 [[texture(0)]], depth2d<float> _2165 [[texture(1)]], depth2d<float> _2176 [[texture(2)]], depth2d<float> _2187 [[texture(3)]], depth2d<float> _2198 [[texture(4)]], depth2d<float> _2209 [[texture(5)]], depth2d<float> _2216 [[texture(6)]], texture3d<float> _1426 [[texture(7)]], texture3d<float> _1441 [[texture(8)]], texturecube<float> _908 [[texture(9)]], texture2d<float> _1144 [[texture(10)]], texture2d<float> _1148 [[texture(11)]], depth2d_array<float> _1735 [[texture(12)]], texture2d<float> _1620 [[texture(13)]], sampler _1013Smplr [[sampler(0)]], sampler _2165Smplr [[sampler(1)]], sampler _2176Smplr [[sampler(2)]], sampler _2187Smplr [[sampler(3)]], sampler _2198Smplr [[sampler(4)]], sampler _2209Smplr [[sampler(5)]], sampler _2216Smplr [[sampler(6)]], sampler _1426Smplr [[sampler(7)]], sampler _1441Smplr [[sampler(8)]], sampler _908Smplr [[sampler(9)]], sampler _1144Smplr [[sampler(10)]], sampler _1148Smplr [[sampler(11)]], sampler _1735Smplr [[sampler(12)]], sampler _1620Smplr [[sampler(13)]], float4 gl_FragCoord [[position]])
{
    main0_out out = {};
    _259 _3540 = {};
    _3540._m0 = in.m_3540_m0;
    _3540._m1 = in.m_3540_m1;
    _3540._m2 = in.m_3540_m2;
    _3540._m3 = in.m_3540_m3;
    _3540._m4 = in.m_3540_m4;
    _3540._m5 = in.m_3540_m5;
    _3540._m6 = in.m_3540_m6;
    _3540._m7 = in.m_3540_m7;
    _3540._m8 = in.m_3540_m8;
    _3540._m9 = in.m_3540_m9;
    _3540._m10 = in.m_3540_m10;
    _3540._m11 = in.m_3540_m11;
    do
    {
        out.m_3493 = gl_FragCoord.z;
        bool _3500 = in.m_3498 > 0.0;
        bool _3509;
        if (_3500)
        {
            _3509 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy, float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) < in.m_3498;
        }
        else
        {
            _3509 = _3500;
        }
        if (_3509)
        {
            discard_fragment();
        }
        bool _3514 = in.m_3498 < 0.0;
        bool _3524;
        if (_3514)
        {
            _3524 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy, float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) >= (1.0 + in.m_3498);
        }
        else
        {
            _3524 = _3514;
        }
        if (_3524)
        {
            discard_fragment();
        }
        if (_335._m25 != 0)
        {
            out.m_3534 = float4(1.0);
            break;
        }
        float3 _3545 = fast::normalize(-_3540._m2);
        float _3550 = length(_3540._m2);
        bool _3560 = _1038._m13 == 0;
        if (_3560)
        {
            float3 _4001 = float3(_3540._m6, 0.0);
            float4 _4002 = _1013.sample(_1013Smplr, _4001.xy, uint(rint(_4001.z)));
            float4 _17043;
            do
            {
                if (int3(_1013.get_width(), _1013.get_height(), _1013.get_array_size()).z < 4)
                {
                    _17043 = float4(0.0);
                    break;
                }
                float3 _4019 = float3(_3540._m6, 3.0);
                _17043 = _1013.sample(_1013Smplr, _4019.xy, uint(rint(_4019.z)));
                break;
            } while(false);
            float3 _3580 = _4002.xyz * (1.0 - _17043.w);
            _4002.x = _3580.x;
            _4002.y = _3580.y;
            _4002.z = _3580.z;
            float3 _3600 = _4002.xyz + ((_1038._m32[0] * _17043.x).xyz * _17043.w);
            float4 _15651 = _4002;
            _15651.x = _3600.x;
            _15651.y = _3600.y;
            _15651.z = _3600.z;
            float3 _3619 = _15651.xyz + ((_1038._m32[1] * _17043.y).xyz * _17043.w);
            float4 _15659 = _15651;
            _15659.x = _3619.x;
            _15659.y = _3619.y;
            _15659.z = _3619.z;
            float3 _3638 = _15659.xyz + ((_1038._m32[2] * _17043.z).xyz * _17043.w);
            float4 _15667 = _15659;
            _15667.x = _3638.x;
            _15667.y = _3638.y;
            _15667.z = _3638.z;
            float4 _17047;
            if (_335._m26 == 2)
            {
                float3 _17045;
                do
                {
                    int3 _4082 = clamp(int3(floor(((_3540._m0 - _335._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_335._m5._m3.xyz) - int3(1));
                    int _4109 = (((((_4082.z * int(_335._m5._m3.y)) + _4082.y) * int(_335._m5._m3.x)) + _4082.x) * 2) + 1;
                    if (_1352._m0[_4109] < 3)
                    {
                        _17045 = float3(0.0, 0.20000000298023223876953125, 1.0);
                        break;
                    }
                    else
                    {
                        if (_1352._m0[_4109] < 6)
                        {
                            _17045 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                            break;
                        }
                        else
                        {
                            if (_1352._m0[_4109] < 9)
                            {
                                _17045 = float3(1.0, 0.60000002384185791015625, 0.0);
                                break;
                            }
                        }
                    }
                    _17045 = float3(1.0, 0.100000001490116119384765625, 0.0);
                    break;
                } while(false);
                float3 _4031 = _17045 * (0.5 + dot(_15667.xyz, float3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625)));
                float4 _15676 = _15667;
                _15676.x = _4031.x;
                _15676.y = _4031.y;
                _15676.z = _4031.z;
                _17047 = _15676;
            }
            else
            {
                _17047 = _15667;
            }
            out.m_3534 = _17047 * _3540._m8;
            float _4146 = fast::clamp((_3550 - _335._m17) * 0.0078125, 0.0, 1.0);
            float3 _17165;
            float3 _17166;
            float3 _17171;
            float4 _17186;
            float3 _17190;
            if (_4146 < 1.0)
            {
                float4 _17093;
                float3 _17094;
                if ((_1038._m13 & 131072) == 131072)
                {
                    float _4223 = powr(1.0 + _1038._m10, 4.0);
                    _17094 = fast::normalize(_3540._m3);
                    _17093 = float4(_17047.xyz * powr(8.0 / (_4223 + 2.0), 0.4545454680919647216796875), _4223);
                }
                else
                {
                    float3 _4285 = float3(_3540._m6, 1.0);
                    float3 _4296 = float3(_1038._m9, _1038._m9, 1.0);
                    float3 _4319 = float3(_3540._m6, 2.0);
                    float4 _4320 = _1013.sample(_1013Smplr, _4319.xy, uint(rint(_4319.z)));
                    float2 _4341;
                    _4341.x = _1013.calculate_clamped_lod(_1013Smplr, _3540._m6);
                    _4341.y = _1013.calculate_unclamped_lod(_1013Smplr, _3540._m6);
                    float _4363 = powr(1.0 + (_1038._m10 * _4320.w), 4.0);
                    _17094 = fast::normalize(float3x3(_3540._m4, _3540._m5, _3540._m3) * (((_1013.sample(_1013Smplr, _4285.xy, uint(rint(_4285.z))).xyz * 2.0) - float3(1.0)) * _4296));
                    _17093 = float4(_4320.xyz, _4363 * fast::min(1.0 / (1.0 + (_4363 * ((1.0 / fast::clamp(length(((_1013.sample(_1013Smplr, _4285.xy, uint(rint(_4285.z)), level(0.0)).xyz * 2.0) - float3(1.0)) * _4296), 0.0, 1.0)) - 1.0))), 1.0 / (1.0 + (_4363 * ((1.0 / fast::clamp(length(((_1013.sample(_1013Smplr, _4285.xy, uint(rint(_4285.z)), level(fast::max(1.0, _4341.x))).xyz * 2.0) - float3(1.0)) * _4296), 0.0, 1.0)) - 1.0)))));
                }
                float3 _4419 = powr(fast::max(_17093.xyz, float3(0.0)), float3(2.2000000476837158203125));
                float _4272 = _4419.x;
                float4 _15683 = _17093;
                _15683.x = _4272;
                float _4274 = _4419.y;
                _15683.y = _4274;
                float _4276 = _4419.z;
                _15683.z = _4276;
                float _4427 = fract(sin(dot(_3540._m0, float3(12.98980045318603515625, 78.233001708984375, 45.16400146484375))) * 43758.546875) * 6.28318500518798828125;
                float _4158 = sin(_4427);
                float _4160 = cos(_4427);
                float3 _4542 = fast::normalize(_3540._m1);
                float _4563 = 0.5 * _4542.z;
                float4 _4601 = _1441.sample(_1441Smplr, _3540._m7);
                float4 _4608 = _1441.sample(_1441Smplr, _3540._m7);
                float _4573 = fast::max(0.25, _4601.y) * (1.0 - (_4608.x * _335._m16));
                float3 _17096;
                _17096 = float3(0.0);
                for (int _17095 = 0; _17095 < _335._m27; )
                {
                    float3 _4661 = (_335._m29[_17095]._m1.xyz * _335._m29[_17095]._m1.w) * _335._m13;
                    _17096 += (powr(fast::max(mix(float3(dot(_4661, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _4661, float3(_335._m14)), float3(0.0)), float3(2.2000000476837158203125)) * fast::max(_335._m29[_17095]._m0.z, 0.0));
                    _17095++;
                    continue;
                }
                float3 _4596 = (powr(fast::max((powr(float3(2.0) + _908.sample(_908Smplr, _4542, level(6.0)).xyz, float3(2.0)) * float3(_335._m12)) * _4573, float3(0.0)), float3(2.2000000476837158203125)) * mix(0.5, 1.0, 0.5 + _4563)) + (((_17096 * float3(0.1500000059604644775390625, 0.1599999964237213134765625, 0.0900000035762786865234375)) * powr(fast::max(float3(_4573), float3(0.0)), float3(2.2000000476837158203125))) * (0.5 - _4563));
                float3 _17108;
                float3 _17111;
                if (_335._m23 == 0)
                {
                    int3 _4702 = clamp(int3(floor(((_3540._m0 - _335._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_335._m5._m3.xyz) - int3(1));
                    int _4723 = ((((_4702.z * int(_335._m5._m3.y)) + _4702.y) * int(_335._m5._m3.x)) + _4702.x) * 2;
                    int _4729 = _4723 + 1;
                    float3 _17109;
                    float3 _17112;
                    _17112 = float3(0.0);
                    _17109 = float3(0.0);
                    float3 _17718;
                    float3 _17719;
                    for (int _17097 = 0; _17097 < _1352._m0[_4729]; _17112 = _17719, _17109 = _17718, _17097++)
                    {
                        int _4472 = _1352._m0[_4723] + _17097;
                        do
                        {
                            float3 _4766 = _2917._m1[_1369._m0[_4472]]._m0.xyz - _3540._m0;
                            float _4775 = fast::clamp(1.0 - (length(_4766) / _2917._m1[_1369._m0[_4472]]._m0.w), 0.0, 1.0);
                            if (_4775 <= 0.0)
                            {
                                _17719 = _17112;
                                _17718 = _17109;
                                break;
                            }
                            float3 _4789 = fast::normalize(_335._m2 * float4(_4766, 0.0)).xyz;
                            float _4804 = dot(_4789, _17094);
                            float _17566;
                            if ((((_1038._m7 & 112) != int(0u)) || ((_1038._m7 & 8) != int(0u))) || (_1038._m13 != 0))
                            {
                                _17566 = abs(_4804);
                            }
                            else
                            {
                                _17566 = fast::max(0.0, _4804);
                            }
                            if ((_4775 * _17566) <= 0.0)
                            {
                                _17719 = _17112;
                                _17718 = _17109;
                                break;
                            }
                            float3 _4876 = (_2917._m1[_1369._m0[_4472]]._m1.xyz * _2917._m1[_1369._m0[_4472]]._m1.w) * _335._m13;
                            float3 _4889 = powr(fast::max(mix(float3(dot(_4876, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _4876, float3(_335._m14)) * _4775, float3(0.0)), float3(2.2000000476837158203125));
                            float _17624;
                            do
                            {
                                if (_2917._m1[_1369._m0[_4472]]._m2.x < 0.0)
                                {
                                    _17624 = 1.0;
                                    break;
                                }
                                float2 _4952 = float2(int2(_2165.get_width(), _2165.get_height()));
                                float2 _4959 = _2917._m1[_1369._m0[_4472]]._m2 / _4952;
                                float3 _4969 = _3540._m0 - _2917._m1[_1369._m0[_4472]]._m0.xyz;
                                float _4981 = ((_2917._m1[_1369._m0[_4472]]._m0.w * 3.0) * (length(_4969) / _2917._m1[_1369._m0[_4472]]._m0.w)) * 0.004999999888241291046142578125;
                                float3 _5003 = (_3540._m0 + ((_3540._m1 * _4981) * (1.0 - fast::max(dot(_3540._m1, fast::normalize(-_4969)), 0.0)))) - _2917._m1[_1369._m0[_4472]]._m0.xyz;
                                float _5009 = length(_5003) / _2917._m1[_1369._m0[_4472]]._m0.w;
                                float3 _5140 = abs(_5003);
                                float _5142 = _5140.x;
                                float _5144 = _5140.y;
                                bool _5145 = _5142 >= _5144;
                                bool _5153;
                                if (_5145)
                                {
                                    _5153 = _5142 >= _5140.z;
                                }
                                else
                                {
                                    _5153 = _5145;
                                }
                                int _17569;
                                if (_5153)
                                {
                                    _17569 = (_5003.x > 0.0) ? 0 : 1;
                                }
                                else
                                {
                                    bool _5179 = _5144 >= _5142;
                                    bool _5187;
                                    if (_5179)
                                    {
                                        _5187 = _5144 >= _5140.z;
                                    }
                                    else
                                    {
                                        _5187 = _5179;
                                    }
                                    int _17571;
                                    if (_5187)
                                    {
                                        _17571 = (_5003.y > 0.0) ? 2 : 3;
                                    }
                                    else
                                    {
                                        _17571 = (_5003.z > 0.0) ? 4 : 5;
                                    }
                                    _17569 = _17571;
                                }
                                float3 _17574;
                                float3 _17579;
                                if (_17569 == 0)
                                {
                                    _17579 = float3(0.0, -1.0, 0.0);
                                    _17574 = float3(0.0, 0.0, -1.0);
                                }
                                else
                                {
                                    float3 _17575;
                                    float3 _17580;
                                    if (_17569 == 1)
                                    {
                                        _17580 = float3(0.0, -1.0, 0.0);
                                        _17575 = float3(0.0, 0.0, 1.0);
                                    }
                                    else
                                    {
                                        float3 _17576;
                                        float3 _17581;
                                        if (_17569 == 2)
                                        {
                                            _17581 = float3(0.0, 0.0, 1.0);
                                            _17576 = float3(1.0, 0.0, 0.0);
                                        }
                                        else
                                        {
                                            bool _5251 = _17569 == 3;
                                            float3 _17577;
                                            if (_5251)
                                            {
                                                _17577 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                _17577 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_17569 == 4));
                                            }
                                            _17581 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_5251));
                                            _17576 = _17577;
                                        }
                                        _17580 = _17581;
                                        _17575 = _17576;
                                    }
                                    _17579 = _17580;
                                    _17574 = _17575;
                                }
                                float2 _5021 = float2(0.5) / _4952;
                                float2 _5024 = _4959 + _5021;
                                float2 _5030 = (_4959 + float2(0.03125)) - _5021;
                                float _5037 = _4775 * fast::clamp(1.0 - (_3550 * 0.00048828125), 0.0, 1.0);
                                int _17584;
                                if (_5037 > 0.300000011920928955078125)
                                {
                                    _17584 = 1;
                                }
                                else
                                {
                                    _17584 = (_5037 > 0.100000001490116119384765625) ? 2 : 4;
                                }
                                int _5050 = max(1, (_335._m18 / _17584));
                                float _17586;
                                _17586 = 0.0;
                                float _5124;
                                for (int _17585 = 0; _17585 < _5050; _17586 = _5124, _17585++)
                                {
                                    float3 _5096 = _5003 + (((_17574 * ((_4160 * _2432[_17585].x) - (_4158 * _2432[_17585].y))) - (_17579 * ((_4158 * _2432[_17585].x) + (_4160 * _2432[_17585].y)))) * _4981);
                                    float3 _5268 = abs(_5096);
                                    float _5270 = _5268.x;
                                    float _5272 = _5268.y;
                                    bool _5273 = _5270 >= _5272;
                                    bool _5281;
                                    if (_5273)
                                    {
                                        _5281 = _5270 >= _5268.z;
                                    }
                                    else
                                    {
                                        _5281 = _5273;
                                    }
                                    float _17587;
                                    float _17592;
                                    float _17597;
                                    int _17602;
                                    if (_5281)
                                    {
                                        bool _5287 = _5096.x > 0.0;
                                        float _17588;
                                        if (_5287)
                                        {
                                            _17588 = -_5096.z;
                                        }
                                        else
                                        {
                                            _17588 = _5096.z;
                                        }
                                        _17602 = _5287 ? 0 : 1;
                                        _17597 = _5270;
                                        _17592 = -_5096.y;
                                        _17587 = _17588;
                                    }
                                    else
                                    {
                                        bool _5307 = _5272 >= _5270;
                                        bool _5315;
                                        if (_5307)
                                        {
                                            _5315 = _5272 >= _5268.z;
                                        }
                                        else
                                        {
                                            _5315 = _5307;
                                        }
                                        float _17589;
                                        float _17594;
                                        float _17599;
                                        int _17604;
                                        if (_5315)
                                        {
                                            bool _5321 = _5096.y > 0.0;
                                            float _17595;
                                            if (_5321)
                                            {
                                                _17595 = _5096.z;
                                            }
                                            else
                                            {
                                                _17595 = -_5096.z;
                                            }
                                            _17604 = _5321 ? 2 : 3;
                                            _17599 = _5272;
                                            _17594 = _17595;
                                            _17589 = _5096.x;
                                        }
                                        else
                                        {
                                            bool _5339 = _5096.z > 0.0;
                                            float _17591;
                                            if (_5339)
                                            {
                                                _17591 = _5096.x;
                                            }
                                            else
                                            {
                                                _17591 = -_5096.x;
                                            }
                                            _17604 = _5339 ? 4 : 5;
                                            _17599 = _5268.z;
                                            _17594 = -_5096.y;
                                            _17589 = _17591;
                                        }
                                        _17602 = _17604;
                                        _17597 = _17599;
                                        _17592 = _17594;
                                        _17587 = _17589;
                                    }
                                    float2 _5364 = (float2(_17587, _17592) / float2(2.0 * _17597)) + float2(0.5);
                                    _5364.y = 1.0 - _5364.y;
                                    float3 _5120 = float3(fast::clamp(_4959 + (_5364 * float2(0.03125)), _5024, _5030), _5009);
                                    float _17607;
                                    do
                                    {
                                        if (_17602 == 0)
                                        {
                                            _17607 = _2165.sample_compare(_2165Smplr, _5120.xy, _5009);
                                            break;
                                        }
                                        else
                                        {
                                            if (_17602 == 1)
                                            {
                                                _17607 = _2176.sample_compare(_2176Smplr, _5120.xy, _5009);
                                                break;
                                            }
                                            else
                                            {
                                                if (_17602 == 2)
                                                {
                                                    _17607 = _2187.sample_compare(_2187Smplr, _5120.xy, _5009);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_17602 == 3)
                                                    {
                                                        _17607 = _2198.sample_compare(_2198Smplr, _5120.xy, _5009);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_17602 == 4)
                                                        {
                                                            _17607 = _2209.sample_compare(_2209Smplr, _5120.xy, _5009);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            _17607 = _2216.sample_compare(_2216Smplr, _5120.xy, _5009);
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
                                    _5124 = _17586 + _17607;
                                }
                                _17624 = _17586 / float(_5050);
                                break;
                            } while(false);
                            if (_17624 <= 0.0)
                            {
                                _17719 = _17112;
                                _17718 = _17109;
                                break;
                            }
                            float _5439 = fast::max(0.0, _4804);
                            float3 _5444 = fast::normalize(_4789 + _3545);
                            float _5457 = fast::max(0.0, dot(_3545, _17094));
                            float _5459 = _17093.w + 2.0;
                            float _5460 = 2.0 / _5459;
                            float _5466 = 1.0 - _5460;
                            float _5519 = 1.0 - fast::clamp(fast::max(0.0, dot(_5444, _3545)), 0.0, 1.0);
                            float _5522 = _5519 * _5519;
                            _17719 = _17112 + ((_4889 * _17566) * _17624);
                            _17718 = _17109 + (((_4889 * _17624) * (_15683.xyz + (fast::max(float3(0.0), float3(fast::clamp(50.0 * fast::max(_4272, fast::max(_4274, _4276)), 0.0, 1.0)) - _15683.xyz) * ((_5522 * _5522) * _5519)))) * ((((_5459 * 0.5) * powr(fast::max(0.0, dot(_5444, _17094)), _17093.w)) * (0.5 / fast::max((_5457 * sqrt(((_5439 * _5439) * _5466) + _5460)) + (_5439 * sqrt(((_5457 * _5457) * _5466) + _5460)), 9.9999997473787516355514526367188e-05))) * _5439));
                            break;
                        } while(false);
                    }
                    _17111 = _17112;
                    _17108 = _17109;
                }
                else
                {
                    _17111 = float3(0.0);
                    _17108 = float3(0.0);
                }
                float3 _17107;
                float3 _17110;
                _17110 = _17111;
                _17107 = _17108;
                spvUnsafeArray<uint4, 4> _4440;
                float3 _17911;
                float3 _17912;
                for (int _17098 = 0; _17098 < _2947._m0; _17110 = _17912, _17107 = _17911, _17098++)
                {
                    _4440[0] = _2954._m0[0u];
                    _4440[1] = _2954._m0[1u];
                    _4440[2] = _2954._m0[2u];
                    _4440[3] = _2954._m0[3u];
                    if ((_4440[_17098 >> 7][(_17098 >> 5) & 3] & (1u << uint(_17098 & 31))) != 0u)
                    {
                        float3 _17538;
                        float3 _17539;
                        do
                        {
                            float3 _5588 = _2947._m1[_17098]._m0.xyz - _3540._m0;
                            float _5597 = fast::clamp(1.0 - (length(_5588) / _2947._m1[_17098]._m0.w), 0.0, 1.0);
                            if (_5597 <= 0.0)
                            {
                                _17539 = _17110;
                                _17538 = _17107;
                                break;
                            }
                            float3 _5611 = fast::normalize(_335._m2 * float4(_5588, 0.0)).xyz;
                            float _5626 = dot(_5611, _17094);
                            float _17386;
                            if ((((_1038._m7 & 112) != int(0u)) || ((_1038._m7 & 8) != int(0u))) || (_1038._m13 != 0))
                            {
                                _17386 = abs(_5626);
                            }
                            else
                            {
                                _17386 = fast::max(0.0, _5626);
                            }
                            if ((_5597 * _17386) <= 0.0)
                            {
                                _17539 = _17110;
                                _17538 = _17107;
                                break;
                            }
                            float3 _5698 = (_2947._m1[_17098]._m1.xyz * _2947._m1[_17098]._m1.w) * _335._m13;
                            float3 _5711 = powr(fast::max(mix(float3(dot(_5698, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _5698, float3(_335._m14)) * _5597, float3(0.0)), float3(2.2000000476837158203125));
                            float _17444;
                            do
                            {
                                if (_2947._m1[_17098]._m2.x < 0.0)
                                {
                                    _17444 = 1.0;
                                    break;
                                }
                                float2 _5774 = float2(int2(_2165.get_width(), _2165.get_height()));
                                float2 _5781 = _2947._m1[_17098]._m2 / _5774;
                                float3 _5791 = _3540._m0 - _2947._m1[_17098]._m0.xyz;
                                float _5803 = ((_2947._m1[_17098]._m0.w * 3.0) * (length(_5791) / _2947._m1[_17098]._m0.w)) * 0.004999999888241291046142578125;
                                float3 _5825 = (_3540._m0 + ((_3540._m1 * _5803) * (1.0 - fast::max(dot(_3540._m1, fast::normalize(-_5791)), 0.0)))) - _2947._m1[_17098]._m0.xyz;
                                float _5831 = length(_5825) / _2947._m1[_17098]._m0.w;
                                float3 _5962 = abs(_5825);
                                float _5964 = _5962.x;
                                float _5966 = _5962.y;
                                bool _5967 = _5964 >= _5966;
                                bool _5975;
                                if (_5967)
                                {
                                    _5975 = _5964 >= _5962.z;
                                }
                                else
                                {
                                    _5975 = _5967;
                                }
                                int _17389;
                                if (_5975)
                                {
                                    _17389 = (_5825.x > 0.0) ? 0 : 1;
                                }
                                else
                                {
                                    bool _6001 = _5966 >= _5964;
                                    bool _6009;
                                    if (_6001)
                                    {
                                        _6009 = _5966 >= _5962.z;
                                    }
                                    else
                                    {
                                        _6009 = _6001;
                                    }
                                    int _17391;
                                    if (_6009)
                                    {
                                        _17391 = (_5825.y > 0.0) ? 2 : 3;
                                    }
                                    else
                                    {
                                        _17391 = (_5825.z > 0.0) ? 4 : 5;
                                    }
                                    _17389 = _17391;
                                }
                                float3 _17394;
                                float3 _17399;
                                if (_17389 == 0)
                                {
                                    _17399 = float3(0.0, -1.0, 0.0);
                                    _17394 = float3(0.0, 0.0, -1.0);
                                }
                                else
                                {
                                    float3 _17395;
                                    float3 _17400;
                                    if (_17389 == 1)
                                    {
                                        _17400 = float3(0.0, -1.0, 0.0);
                                        _17395 = float3(0.0, 0.0, 1.0);
                                    }
                                    else
                                    {
                                        float3 _17396;
                                        float3 _17401;
                                        if (_17389 == 2)
                                        {
                                            _17401 = float3(0.0, 0.0, 1.0);
                                            _17396 = float3(1.0, 0.0, 0.0);
                                        }
                                        else
                                        {
                                            bool _6073 = _17389 == 3;
                                            float3 _17397;
                                            if (_6073)
                                            {
                                                _17397 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                _17397 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_17389 == 4));
                                            }
                                            _17401 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_6073));
                                            _17396 = _17397;
                                        }
                                        _17400 = _17401;
                                        _17395 = _17396;
                                    }
                                    _17399 = _17400;
                                    _17394 = _17395;
                                }
                                float2 _5843 = float2(0.5) / _5774;
                                float2 _5846 = _5781 + _5843;
                                float2 _5852 = (_5781 + float2(0.03125)) - _5843;
                                float _5859 = _5597 * fast::clamp(1.0 - (_3550 * 0.00048828125), 0.0, 1.0);
                                int _17404;
                                if (_5859 > 0.300000011920928955078125)
                                {
                                    _17404 = 1;
                                }
                                else
                                {
                                    _17404 = (_5859 > 0.100000001490116119384765625) ? 2 : 4;
                                }
                                int _5872 = max(1, (_335._m18 / _17404));
                                float _17406;
                                _17406 = 0.0;
                                float _5946;
                                for (int _17405 = 0; _17405 < _5872; _17406 = _5946, _17405++)
                                {
                                    float3 _5918 = _5825 + (((_17394 * ((_4160 * _2432[_17405].x) - (_4158 * _2432[_17405].y))) - (_17399 * ((_4158 * _2432[_17405].x) + (_4160 * _2432[_17405].y)))) * _5803);
                                    float3 _6090 = abs(_5918);
                                    float _6092 = _6090.x;
                                    float _6094 = _6090.y;
                                    bool _6095 = _6092 >= _6094;
                                    bool _6103;
                                    if (_6095)
                                    {
                                        _6103 = _6092 >= _6090.z;
                                    }
                                    else
                                    {
                                        _6103 = _6095;
                                    }
                                    float _17407;
                                    float _17412;
                                    float _17417;
                                    int _17422;
                                    if (_6103)
                                    {
                                        bool _6109 = _5918.x > 0.0;
                                        float _17408;
                                        if (_6109)
                                        {
                                            _17408 = -_5918.z;
                                        }
                                        else
                                        {
                                            _17408 = _5918.z;
                                        }
                                        _17422 = _6109 ? 0 : 1;
                                        _17417 = _6092;
                                        _17412 = -_5918.y;
                                        _17407 = _17408;
                                    }
                                    else
                                    {
                                        bool _6129 = _6094 >= _6092;
                                        bool _6137;
                                        if (_6129)
                                        {
                                            _6137 = _6094 >= _6090.z;
                                        }
                                        else
                                        {
                                            _6137 = _6129;
                                        }
                                        float _17409;
                                        float _17414;
                                        float _17419;
                                        int _17424;
                                        if (_6137)
                                        {
                                            bool _6143 = _5918.y > 0.0;
                                            float _17415;
                                            if (_6143)
                                            {
                                                _17415 = _5918.z;
                                            }
                                            else
                                            {
                                                _17415 = -_5918.z;
                                            }
                                            _17424 = _6143 ? 2 : 3;
                                            _17419 = _6094;
                                            _17414 = _17415;
                                            _17409 = _5918.x;
                                        }
                                        else
                                        {
                                            bool _6161 = _5918.z > 0.0;
                                            float _17411;
                                            if (_6161)
                                            {
                                                _17411 = _5918.x;
                                            }
                                            else
                                            {
                                                _17411 = -_5918.x;
                                            }
                                            _17424 = _6161 ? 4 : 5;
                                            _17419 = _6090.z;
                                            _17414 = -_5918.y;
                                            _17409 = _17411;
                                        }
                                        _17422 = _17424;
                                        _17417 = _17419;
                                        _17412 = _17414;
                                        _17407 = _17409;
                                    }
                                    float2 _6186 = (float2(_17407, _17412) / float2(2.0 * _17417)) + float2(0.5);
                                    _6186.y = 1.0 - _6186.y;
                                    float3 _5942 = float3(fast::clamp(_5781 + (_6186 * float2(0.03125)), _5846, _5852), _5831);
                                    float _17427;
                                    do
                                    {
                                        if (_17422 == 0)
                                        {
                                            _17427 = _2165.sample_compare(_2165Smplr, _5942.xy, _5831);
                                            break;
                                        }
                                        else
                                        {
                                            if (_17422 == 1)
                                            {
                                                _17427 = _2176.sample_compare(_2176Smplr, _5942.xy, _5831);
                                                break;
                                            }
                                            else
                                            {
                                                if (_17422 == 2)
                                                {
                                                    _17427 = _2187.sample_compare(_2187Smplr, _5942.xy, _5831);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_17422 == 3)
                                                    {
                                                        _17427 = _2198.sample_compare(_2198Smplr, _5942.xy, _5831);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_17422 == 4)
                                                        {
                                                            _17427 = _2209.sample_compare(_2209Smplr, _5942.xy, _5831);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            _17427 = _2216.sample_compare(_2216Smplr, _5942.xy, _5831);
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
                                    _5946 = _17406 + _17427;
                                }
                                _17444 = _17406 / float(_5872);
                                break;
                            } while(false);
                            if (_17444 <= 0.0)
                            {
                                _17539 = _17110;
                                _17538 = _17107;
                                break;
                            }
                            float _6261 = fast::max(0.0, _5626);
                            float3 _6266 = fast::normalize(_5611 + _3545);
                            float _6279 = fast::max(0.0, dot(_3545, _17094));
                            float _6281 = _17093.w + 2.0;
                            float _6282 = 2.0 / _6281;
                            float _6288 = 1.0 - _6282;
                            float _6341 = 1.0 - fast::clamp(fast::max(0.0, dot(_6266, _3545)), 0.0, 1.0);
                            float _6344 = _6341 * _6341;
                            _17539 = _17110 + ((_5711 * _17386) * _17444);
                            _17538 = _17107 + (((_5711 * _17444) * (_15683.xyz + (fast::max(float3(0.0), float3(fast::clamp(50.0 * fast::max(_4272, fast::max(_4274, _4276)), 0.0, 1.0)) - _15683.xyz) * ((_6344 * _6344) * _6341)))) * ((((_6281 * 0.5) * powr(fast::max(0.0, dot(_6266, _17094)), _17093.w)) * (0.5 / fast::max((_6279 * sqrt(((_6261 * _6261) * _6288) + _6282)) + (_6261 * sqrt(((_6279 * _6279) * _6288) + _6282)), 9.9999997473787516355514526367188e-05))) * _6261));
                            break;
                        } while(false);
                        _17912 = _17539;
                        _17911 = _17538;
                    }
                    else
                    {
                        _17912 = _17110;
                        _17911 = _17107;
                    }
                }
                float3 _17161;
                do
                {
                    float4 _6460 = _1426.sample(_1426Smplr, _3540._m7);
                    float3 _6468 = ((_6460.xyz * 2.0) - float3(1.0)) * _335._m15;
                    float _6386 = length(_6468);
                    if (_6386 == 0.0)
                    {
                        _17161 = _17110;
                        break;
                    }
                    float _6412 = _6386 * ((dot(_3540._m3, fast::normalize(float3x3(_335._m2[0].xyz, _335._m2[1].xyz, _335._m2[2].xyz) * _6468)) < (-0.25)) ? 0.25 : 1.0);
                    if (_6412 == 0.0)
                    {
                        _17161 = _17110;
                        break;
                    }
                    float3 _6428 = (_3540._m0 * 0.0500000007450580596923828125) + float3(float(_335._m11) * 0.0005000000237487256526947021484375);
                    float3 _6483 = floor(_6428);
                    float3 _6486 = _6428 - _6483;
                    float3 _6494 = (_6486 * _6486) * (float3(3.0) - (_6486 * 2.0));
                    float3 _6568 = fract(_6483 * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6577 = _6568 + float3(dot(_6568, _6568.yxz + float3(19.1900005340576171875)));
                    float _6579 = _6577.x;
                    float _6581 = _6577.y;
                    float _6584 = _6577.z;
                    float3 _6611 = fract((_6483 + float3(1.0, 0.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6620 = _6611 + float3(dot(_6611, _6611.yxz + float3(19.1900005340576171875)));
                    float _6622 = _6620.x;
                    float _6624 = _6620.y;
                    float _6627 = _6620.z;
                    float _6508 = _6494.x;
                    float3 _6654 = fract((_6483 + float3(0.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6663 = _6654 + float3(dot(_6654, _6654.yxz + float3(19.1900005340576171875)));
                    float _6665 = _6663.x;
                    float _6667 = _6663.y;
                    float _6670 = _6663.z;
                    float3 _6697 = fract((_6483 + float3(1.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6706 = _6697 + float3(dot(_6697, _6697.yxz + float3(19.1900005340576171875)));
                    float _6708 = _6706.x;
                    float _6710 = _6706.y;
                    float _6713 = _6706.z;
                    float _6526 = _6494.z;
                    float3 _6740 = fract((_6483 + float3(0.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6749 = _6740 + float3(dot(_6740, _6740.yxz + float3(19.1900005340576171875)));
                    float _6751 = _6749.x;
                    float _6753 = _6749.y;
                    float _6756 = _6749.z;
                    float3 _6783 = fract((_6483 + float3(1.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6792 = _6783 + float3(dot(_6783, _6783.yxz + float3(19.1900005340576171875)));
                    float _6794 = _6792.x;
                    float _6796 = _6792.y;
                    float _6799 = _6792.z;
                    float3 _6826 = fract((_6483 + float3(0.0, 1.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6835 = _6826 + float3(dot(_6826, _6826.yxz + float3(19.1900005340576171875)));
                    float _6837 = _6835.x;
                    float _6839 = _6835.y;
                    float _6842 = _6835.z;
                    float3 _6869 = fract((_6483 + float3(1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6878 = _6869 + float3(dot(_6869, _6869.yxz + float3(19.1900005340576171875)));
                    float _6880 = _6878.x;
                    float _6882 = _6878.y;
                    float _6885 = _6878.z;
                    float _6563 = mix(mix(mix(dot(_6486, float3(-1.0) + (fract(float3((_6579 + _6581) * _6584, (_6579 + _6584) * _6581, (_6581 + _6584) * _6579)) * 2.0)), dot(_6486 - float3(1.0, 0.0, 0.0), float3(-1.0) + (fract(float3((_6622 + _6624) * _6627, (_6622 + _6627) * _6624, (_6624 + _6627) * _6622)) * 2.0)), _6508), mix(dot(_6486 - float3(0.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_6665 + _6667) * _6670, (_6665 + _6670) * _6667, (_6667 + _6670) * _6665)) * 2.0)), dot(_6486 - float3(1.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_6708 + _6710) * _6713, (_6708 + _6713) * _6710, (_6710 + _6713) * _6708)) * 2.0)), _6508), _6526), mix(mix(dot(_6486 - float3(0.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_6751 + _6753) * _6756, (_6751 + _6756) * _6753, (_6753 + _6756) * _6751)) * 2.0)), dot(_6486 - float3(1.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_6794 + _6796) * _6799, (_6794 + _6799) * _6796, (_6796 + _6799) * _6794)) * 2.0)), _6508), mix(dot(_6486 - float3(0.0, 1.0, 1.0), float3(-1.0) + (fract(float3((_6837 + _6839) * _6842, (_6837 + _6842) * _6839, (_6839 + _6842) * _6837)) * 2.0)), dot(_6486 - float3(1.0), float3(-1.0) + (fract(float3((_6880 + _6882) * _6885, (_6880 + _6885) * _6882, (_6882 + _6885) * _6880)) * 2.0)), _6508), _6526), _6494.y);
                    _17161 = _17110 + fast::max(float3(0.0), ((_4596 + _17110) * _6412) * fast::clamp(powr(1.019999980926513671875 - abs(_6563), 5.0), 0.0, 1.0));
                    break;
                } while(false);
                bool _6930 = (_1038._m7 & 112) != int(0u);
                bool _6934 = (_1038._m7 & 8) != int(0u);
                bool _6937 = _1038._m13 != 0;
                float3 _17163;
                float3 _17164;
                _17164 = _17161;
                _17163 = _17107;
                float3 _17925;
                float3 _17926;
                float _18071;
                float _17302;
                for (int _17162 = 0; _17162 < _335._m27; _17302 = _18071, _17164 = _17926, _17163 = _17925, _17162++)
                {
                    float3 _6957 = fast::normalize(_335._m2 * float4(_335._m29[_17162]._m0.xyz, 0.0)).xyz;
                    float _6961 = dot(_6957, _17094);
                    float _17270;
                    if ((_6930 || _6934) || _6937)
                    {
                        _17270 = abs(_6961);
                    }
                    else
                    {
                        _17270 = fast::max(0.0, _6961);
                    }
                    if (_17270 <= 0.0)
                    {
                        _18071 = _17302;
                        _17926 = _17164;
                        _17925 = _17163;
                        continue;
                    }
                    float _17315;
                    if (_335._m29[_17162]._m5 > 0.0)
                    {
                        float _7076 = mix(1.0, _1620.sample(_1620Smplr, (((_3540._m0.xy + (_335._m41.xy * (_335._m41.z - _3540._m0.z))) - _335._m40.xy) * _335._m40.zw), level(0.0)).x, _335._m29[_17162]._m5 * fast::clamp(1.0 - ((_3540._m0.z - _335._m41.z) * _335._m41.w), 0.0, 1.0));
                        if (_7076 <= 0.0)
                        {
                            _18071 = _17302;
                            _17926 = _17164;
                            _17925 = _17163;
                            continue;
                        }
                        _17315 = _7076;
                    }
                    else
                    {
                        _17315 = 1.0;
                    }
                    float _17297;
                    do
                    {
                        if (_335._m29[_17162]._m3 == 0)
                        {
                            _17297 = 1.0;
                            break;
                        }
                        float2 _7128 = float2(1.0) / float2(int3(_1735.get_width(), _1735.get_height(), _1735.get_array_size()).xy);
                        bool _17289;
                        float _17298;
                        int _17273 = 0;
                        for (;;)
                        {
                            if (_17273 < _335._m29[_17162]._m3)
                            {
                                int _7211 = _17273 / 4;
                                int _7213 = spvSMod(_17273, 4);
                                float4 _7229 = _335._m29[_17162]._m7[_17273] * float4(_3540._m0 + (_4542 * _335._m29[_17162]._m2[_7211][_7213]), 1.0);
                                float _7232 = _7229.x * 0.5;
                                float _7233 = _7232 + 0.5;
                                float _7236 = _7229.y * 0.5;
                                float _7237 = 0.5 - _7236;
                                float _7239 = _7229.z;
                                float3 _7240 = float3(_7233, _7237, _7239);
                                float _7256 = _7128.x * 2.0;
                                float _7257 = fast::min(fast::min(_7233, _7237), fast::min(0.5 - _7232, _7236 + 0.5)) - _7256;
                                if ((isunordered(_7257, 0.0) || _7257 < 0.0))
                                {
                                    _17273++;
                                    continue;
                                }
                                float _7305 = float(_335._m29[_17162]._m4 + _17273);
                                int _17274;
                                float _17275;
                                _17275 = 0.0;
                                _17274 = -1;
                                float _17296;
                                for (; _17274 <= 1; _17275 = _17296, _17274++)
                                {
                                    _17296 = _17275;
                                    for (int _17294 = -1; _17294 <= 1; )
                                    {
                                        float4 _7332 = float4(_7240.xy + (float2(float(_17274), float(_17294)) * _7128), _7305, _7239);
                                        _17296 += _1735.sample_compare(_1735Smplr, _7332.xy, uint(rint(_7332.z)), _7239);
                                        _17294++;
                                        continue;
                                    }
                                }
                                float _7346 = _17275 * 0.111111111938953399658203125;
                                int _7277 = _17273 + 1;
                                bool _7283 = _335._m29[_17162]._m6 > 0.0;
                                float _17276;
                                if ((_7277 == _335._m29[_17162]._m3) && _7283)
                                {
                                    _17276 = mix(1.0, _7346, fast::clamp(_7257 / _335._m29[_17162]._m6, 0.0, 1.0));
                                }
                                else
                                {
                                    _17276 = _7346;
                                }
                                float _7153 = _7257 * 10.0;
                                bool _7155 = _7153 < 1.0;
                                bool _7162;
                                if (_7155)
                                {
                                    _7162 = _7277 < _335._m29[_17162]._m3;
                                }
                                else
                                {
                                    _7162 = _7155;
                                }
                                float _17286;
                                if (_7162)
                                {
                                    float4 _7371 = _335._m29[_17162]._m7[_7277] * float4(_3540._m0 + (_4542 * _335._m29[_17162]._m2[_7277 / 4][spvSMod(_7277, 4)]), 1.0);
                                    float _7374 = _7371.x * 0.5;
                                    float _7375 = _7374 + 0.5;
                                    float _7378 = _7371.y * 0.5;
                                    float _7379 = 0.5 - _7378;
                                    float _7381 = _7371.z;
                                    float3 _7382 = float3(_7375, _7379, _7381);
                                    float _7399 = fast::min(fast::min(_7375, _7379), fast::min(0.5 - _7374, _7378 + 0.5)) - _7256;
                                    float _17287;
                                    if (_7399 >= 0.0)
                                    {
                                        float _7447 = float(_335._m29[_17162]._m4 + _7277);
                                        int _17281;
                                        float _17282;
                                        _17282 = 0.0;
                                        _17281 = -1;
                                        float _17293;
                                        for (; _17281 <= 1; _17282 = _17293, _17281++)
                                        {
                                            _17293 = _17282;
                                            for (int _17291 = -1; _17291 <= 1; )
                                            {
                                                float4 _7474 = float4(_7382.xy + (float2(float(_17281), float(_17291)) * _7128), _7447, _7381);
                                                _17293 += _1735.sample_compare(_1735Smplr, _7474.xy, uint(rint(_7474.z)), _7381);
                                                _17291++;
                                                continue;
                                            }
                                        }
                                        float _7488 = _17282 * 0.111111111938953399658203125;
                                        float _17283;
                                        if (((_17273 + 2) == _335._m29[_17162]._m3) && _7283)
                                        {
                                            _17283 = mix(1.0, _7488, fast::clamp(_7399 / _335._m29[_17162]._m6, 0.0, 1.0));
                                        }
                                        else
                                        {
                                            _17283 = _7488;
                                        }
                                        _17287 = mix(_17283, _17276, _7153);
                                    }
                                    else
                                    {
                                        float _17288;
                                        if (_7283)
                                        {
                                            _17288 = mix(1.0, _17276, _7153);
                                        }
                                        else
                                        {
                                            _17288 = _17276;
                                        }
                                        _17287 = _17288;
                                    }
                                    _17286 = _17287;
                                }
                                else
                                {
                                    _17286 = _17276;
                                }
                                _17298 = _17286;
                                _17289 = true;
                                break;
                            }
                            else
                            {
                                _17298 = _17302;
                                _17289 = false;
                                break;
                            }
                        }
                        if (_17289)
                        {
                            _17297 = _17298;
                            break;
                        }
                        _17297 = 1.0;
                        break;
                    } while(false);
                    float _7003 = _17315 * _17297;
                    if (_7003 <= 0.0)
                    {
                        _18071 = _17297;
                        _17926 = _17164;
                        _17925 = _17163;
                        continue;
                    }
                    float3 _7508 = (_335._m29[_17162]._m1.xyz * _335._m29[_17162]._m1.w) * _335._m13;
                    float3 _7521 = powr(fast::max(mix(float3(dot(_7508, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _7508, float3(_335._m14)), float3(0.0)), float3(2.2000000476837158203125));
                    float _7540 = fast::max(0.0, _6961);
                    float3 _7545 = fast::normalize(_6957 + _3545);
                    float _7558 = fast::max(0.0, dot(_3545, _17094));
                    float _7560 = _17093.w + 2.0;
                    float _7561 = 2.0 / _7560;
                    float _7567 = 1.0 - _7561;
                    float _7620 = 1.0 - fast::clamp(fast::max(0.0, dot(_7545, _3545)), 0.0, 1.0);
                    float _7623 = _7620 * _7620;
                    _18071 = _17297;
                    _17926 = _17164 + ((_7521 * _17270) * _7003);
                    _17925 = _17163 + (((_7521 * _7003) * (_15683.xyz + (fast::max(float3(0.0), float3(fast::clamp(50.0 * fast::max(_4272, fast::max(_4274, _4276)), 0.0, 1.0)) - _15683.xyz) * ((_7623 * _7623) * _7620)))) * ((((_7560 * 0.5) * powr(fast::max(0.0, dot(_7545, _17094)), _17093.w)) * (0.5 / fast::max((_7558 * sqrt(((_7540 * _7540) * _7567) + _7561)) + (_7540 * sqrt(((_7558 * _7558) * _7567) + _7561)), 9.9999997473787516355514526367188e-05))) * _7540));
                }
                _17190 = _17094;
                _17186 = _15683;
                _17171 = _17163;
                _17166 = _17164;
                _17165 = _4596;
            }
            else
            {
                _17190 = _16283;
                _17186 = _16308;
                _17171 = float3(0.0);
                _17166 = float3(0.0);
                _17165 = float3(0.0);
            }
            float3 _17180;
            float3 _17181;
            float3 _17182;
            if (_4146 > 0.0)
            {
                float3 _4184 = float3(_4146);
                bool _7671;
                if (_3560)
                {
                    _7671 = (_1038._m7 & 120) == 0;
                }
                else
                {
                    _7671 = _3560;
                }
                float3 _7674 = fast::normalize(_3540._m1);
                float3 _17168;
                _17168 = float3(0.0);
                float3 _17927;
                for (int _17167 = 0; _17167 < _335._m27; _17168 = _17927, _17167++)
                {
                    float _7687 = dot(_335._m29[_17167]._m0.xyz, _7674);
                    float _17248;
                    if (_7671)
                    {
                        _17248 = fast::max(0.0, _7687);
                    }
                    else
                    {
                        _17248 = abs(_7687);
                    }
                    if (_17248 <= 0.0)
                    {
                        _17927 = _17168;
                        continue;
                    }
                    float _17250;
                    if (_335._m29[_17167]._m5 > 0.0)
                    {
                        _17250 = mix(1.0, _1620.sample(_1620Smplr, (((_3540._m0.xy + (_335._m41.xy * (_335._m41.z - _3540._m0.z))) - _335._m40.xy) * _335._m40.zw), level(0.0)).x, _335._m29[_17167]._m5 * fast::clamp(1.0 - ((_3540._m0.z - _335._m41.z) * _335._m41.w), 0.0, 1.0));
                    }
                    else
                    {
                        _17250 = 1.0;
                    }
                    float _17263;
                    if (_17250 > 0.0)
                    {
                        float _17253;
                        do
                        {
                            int _7803 = _335._m29[_17167]._m3 - 1;
                            if (_7803 < 0)
                            {
                                _17253 = 1.0;
                                break;
                            }
                            float4 _7884 = _335._m29[_17167]._m7[_7803] * float4(_3540._m0 + (_7674 * _335._m29[_17167]._m2[_7803 / 4][spvSMod(_7803, 4)]), 1.0);
                            float _7887 = _7884.x * 0.5;
                            float _7888 = _7887 + 0.5;
                            float _7891 = _7884.y * 0.5;
                            float _7892 = 0.5 - _7891;
                            float _7894 = _7884.z;
                            float _7912 = fast::min(fast::min(_7888, _7892), fast::min(0.5 - _7887, _7891 + 0.5)) - ((float2(1.0) / float2(int3(_1735.get_width(), _1735.get_height(), _1735.get_array_size()).xy)).x * 2.0);
                            if ((isunordered(_7912, 0.0) || _7912 < 0.0))
                            {
                                _17253 = 1.0;
                                break;
                            }
                            float4 _7839 = float4(_7888, _7892, float(_335._m29[_17167]._m4 + _7803), _7894);
                            float _7841 = _1735.sample_compare(_1735Smplr, _7839.xy, uint(rint(_7839.z)), _7894);
                            float _17252;
                            if (_335._m29[_17167]._m6 > 0.0)
                            {
                                _17252 = mix(1.0, _7841, fast::clamp(_7912 / _335._m29[_17167]._m6, 0.0, 1.0));
                            }
                            else
                            {
                                _17252 = _7841;
                            }
                            _17253 = _17252;
                            break;
                        } while(false);
                        _17263 = _17250 * _17253;
                    }
                    else
                    {
                        _17263 = _17250;
                    }
                    float3 _7934 = (_335._m29[_17167]._m1.xyz * _335._m29[_17167]._m1.w) * _335._m13;
                    _17927 = _17168 + ((powr(fast::max(mix(float3(dot(_7934, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _7934, float3(_335._m14)), float3(0.0)), float3(2.2000000476837158203125)) * _17248) * _17263);
                }
                _17182 = mix(_17165, _3540._m9, _4184);
                _17181 = mix(_17166, _3540._m10 + _17168, _4184);
                _17180 = _17171 * (1.0 - _4146);
            }
            else
            {
                _17182 = _17165;
                _17181 = _17166;
                _17180 = _17171;
            }
            float _4124 = 1.0 - (in.m_3482 * _335._m16);
            float4 _3681 = out.m_3534;
            float3 _7968 = powr(fast::max((powr(fast::max(_3681.xyz, float3(0.0)), float3(2.2000000476837158203125)) * ((_17182 * _4124) + _17181)) + _17180, float3(0.0)), float3(0.4545454680919647216796875));
            out.m_3534.x = _7968.x;
            out.m_3534.y = _7968.y;
            out.m_3534.z = _7968.z;
            if ((_1038._m7 & 65536) != int(0u))
            {
                float3 _17233;
                do
                {
                    float _7996 = 1.0 - _4146;
                    if (_7996 <= 0.0)
                    {
                        _17233 = out.m_3534.xyz;
                        break;
                    }
                    float3 _8007 = float3(_3540._m6, 2.0);
                    float4 _8008 = _1013.sample(_1013Smplr, _8007.xy, uint(rint(_8007.z)));
                    float3x3 _8020 = transpose(float3x3(_335._m2[0].xyz, _335._m2[1].xyz, _335._m2[2].xyz));
                    float3 _8027 = _8020 * reflect(-_3545, _17190);
                    float _8093 = _8027.z;
                    float _8119 = fast::max(dot(_8027, _335._m31.xyz), 0.0);
                    float _8123 = 1.0 - abs(_8093);
                    float _17230;
                    do
                    {
                        if (_335._m7.z <= 0.0)
                        {
                            _17230 = 0.0;
                            break;
                        }
                        float3 _8178 = fast::normalize(_8027);
                        float _8180 = _8178.z;
                        float _17229;
                        if (_8180 > 0.0)
                        {
                            float3 _8244 = -(_8020 * _335._m2[3].xyz);
                            float _8184 = _8244.z;
                            _17229 = fast::clamp((fast::max(_335._m35 - _8184, 0.0) + (_335._m37 * exp((-fast::max(fast::max(_8184, _335._m35) - _335._m35, 0.0)) / _335._m37))) / (_8180 * _335._m7.y), 0.0, 1.0);
                        }
                        else
                        {
                            _17229 = 1.0;
                        }
                        _17230 = ((_335._m6.w * _335._m34) * (1.0 - smoothstep(0.0, _335._m7.z, _8180))) * mix(_17229, 1.0, _335._m36);
                        break;
                    } while(false);
                    float3 _17232;
                    _17232 = float3(0.0);
                    for (int _17231 = 0; _17231 < _335._m27; )
                    {
                        float3 _8308 = (_335._m29[_17231]._m1.xyz * _335._m29[_17231]._m1.w) * _335._m13;
                        _17232 += (powr(fast::max(mix(float3(dot(_8308, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _8308, float3(_335._m14)), float3(0.0)), float3(2.2000000476837158203125)) * fast::max(_335._m29[_17231]._m0.z, 0.0));
                        _17231++;
                        continue;
                    }
                    float3 _8044 = mix(_17232 * float3(0.1500000059604644775390625, 0.1599999964237213134765625, 0.0900000035762786865234375), powr(fast::max(mix((_908.sample(_908Smplr, float3(-_8027.x, _8027.y, _8093), level(fast::clamp(7.0 - log2(_17186.w + 1.0), 0.0, 6.0))).xyz * _335._m30.xyz) + (_335._m33.xyz * ((((((_8119 * _8119) * _8119) * _8119) * _8123) * _8123) + (0.5 * powr(_8119, 64.0)))), _335._m6.xyz, float3(fast::max(_17230, _335._m6.w * _335._m30.w))), float3(0.0)), float3(2.2000000476837158203125)), float3(smoothstep(-0.100000001490116119384765625, 0.100000001490116119384765625, _8093)));
                    float _8329 = 1.0 - fast::clamp(dot(_17190, _3545), 0.0, 1.0);
                    float _8332 = _8329 * _8329;
                    _17233 = powr(fast::max(powr(fast::max(out.m_3534.xyz, float3(0.0)), float3(2.2000000476837158203125)) + (((((_17186.xyz + (fast::max(float3(0.0), float3(fast::clamp(50.0 * fast::max(_17186.x, fast::max(_17186.y, _17186.z)), 0.0, 1.0)) - _17186.xyz) * ((_8332 * _8332) * _8329))) * mix(float3(dot(_8044, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _8044, float3(0.1500000059604644775390625))) * powr(_8008.w, 4.0)) * _4124) * _7996), float3(0.0)), float3(0.4545454680919647216796875));
                    break;
                } while(false);
                out.m_3534.x = _17233.x;
                out.m_3534.y = _17233.y;
                out.m_3534.z = _17233.z;
            }
            float4 _3715 = out.m_3534;
            float _8373 = _335._m6.w * _335._m34;
            float3 _8447 = transpose(float3x3(_335._m2[0].xyz, _335._m2[1].xyz, _335._m2[2].xyz)) * _335._m2[3].xyz;
            float3 _8448 = -_8447;
            float _8400 = _8448.z;
            float _8404 = fast::min(_8400, _3540._m0.z);
            float _8408 = fast::max(_8400, _3540._m0.z);
            float _8411 = _8408 - _8404;
            float _17239;
            if (_8411 > 1.0)
            {
                _17239 = ((fast::min(_8408, _335._m35) - fast::min(_8404, _335._m35)) + (_335._m37 * (exp((-fast::max(fast::max(_8404, _335._m35) - _335._m35, 0.0)) / _335._m37) - exp((-fast::max(fast::max(_8408, _335._m35) - _335._m35, 0.0)) / _335._m37)))) / _8411;
            }
            else
            {
                _17239 = exp((-fast::max((0.5 * (_8404 + _8408)) - _335._m35, 0.0)) / _335._m37);
            }
            float3 _3728 = mix(_3715.xyz, _335._m6.xyz, float3(_8373 * smoothstep(_335._m7.x, fast::max(_335._m7.y, _335._m7.x + 1.0), _3550 * mix(_17239, 1.0, _335._m36))));
            out.m_3534.x = _3728.x;
            out.m_3534.y = _3728.y;
            out.m_3534.z = _3728.z;
            float _17244;
            do
            {
                if (_335._m6.w <= 0.0)
                {
                    _17244 = 0.0;
                    break;
                }
                float _17240;
                do
                {
                    if (_335._m28.y <= 0.0)
                    {
                        _17240 = 0.0;
                        break;
                    }
                    _17240 = smoothstep(_335._m28.x, fast::max(_335._m28.y, _335._m28.x + 1.0), distance(_8448, _3540._m0));
                    break;
                } while(false);
                float _17243;
                do
                {
                    if (_335._m7.w <= 0.0)
                    {
                        _17243 = 0.0;
                        break;
                    }
                    float _17242;
                    _17242 = 0.0;
                    for (int _17241 = 0; _17241 < 16; )
                    {
                        float2 _8615 = mix(_8448.xy, _3540._m0.xy, float2((float(_17241) + 0.5) * 0.0625));
                        float2 _8626 = fast::min(_8615 - _335._m8.xy, _335._m8.zw - _8615);
                        _17242 += (1.0 - smoothstep(0.0, _335._m7.w, fast::min(_8626.x, _8626.y)));
                        _17241++;
                        continue;
                    }
                    _17243 = 1.0 - exp(-(((_17242 * 0.375) * distance(_8448.xy, _3540._m0.xy)) / _335._m7.w));
                    break;
                } while(false);
                _17244 = _335._m6.w * fast::max(_17240, _17243);
                break;
            } while(false);
            if (_17244 > 0.0)
            {
                float4 _3744 = out.m_3534;
                float3 _8666 = fast::normalize(_3540._m0 + _8447);
                float4 _8700 = _908.sample(_908Smplr, float3(-_8666.x, _8666.yz));
                float _8723 = fast::max(dot(_8666, _335._m31.xyz), 0.0);
                float _8727 = 1.0 - abs(_8666.z);
                float _17246;
                do
                {
                    if (_335._m7.z <= 0.0)
                    {
                        _17246 = 0.0;
                        break;
                    }
                    float3 _8782 = fast::normalize(_8666);
                    float _8784 = _8782.z;
                    float _17245;
                    if (_8784 > 0.0)
                    {
                        _17245 = fast::clamp((fast::max(_335._m35 - _8400, 0.0) + (_335._m37 * exp((-fast::max(fast::max(_8400, _335._m35) - _335._m35, 0.0)) / _335._m37))) / (_8784 * _335._m7.y), 0.0, 1.0);
                    }
                    else
                    {
                        _17245 = 1.0;
                    }
                    _17246 = (_8373 * (1.0 - smoothstep(0.0, _335._m7.z, _8784))) * mix(_17245, 1.0, _335._m36);
                    break;
                } while(false);
                float3 _3752 = mix(_3744.xyz, mix((_8700.xyz * _335._m30.xyz) + (_335._m33.xyz * ((((((_8723 * _8723) * _8723) * _8723) * _8727) * _8727) + (0.5 * powr(_8723, 64.0)))), _335._m6.xyz, float3(fast::max(_17246, _335._m6.w * _335._m30.w))), float3(_17244));
                out.m_3534.x = _3752.x;
                out.m_3534.y = _3752.y;
                out.m_3534.z = _3752.z;
            }
        }
        else
        {
            float4 _16256;
            if ((_1038._m13 & 33554432) == 33554432)
            {
                float3 _8914 = transpose(float3x3(_335._m2[0].xyz, _335._m2[1].xyz, _335._m2[2].xyz)) * _335._m2[3].xyz;
                float3 _8915 = -_8914;
                float3 _8870 = fast::normalize(_3540._m0 + _8914);
                float3 _8875 = faceforward(fast::normalize(_3540._m1), _8870, _3540._m1);
                float _8880 = fast::clamp(1.0 + dot(_8875, _8870), 0.0, 1.0);
                float3 _8883 = reflect(_8870, _8875);
                float4 _8931 = _908.sample(_908Smplr, float3(-_8883.x, _8883.yz));
                float _8954 = fast::max(dot(_8883, _335._m31.xyz), 0.0);
                float _8958 = 1.0 - abs(_8883.z);
                float _16255;
                do
                {
                    if (_335._m7.z <= 0.0)
                    {
                        _16255 = 0.0;
                        break;
                    }
                    float3 _9013 = fast::normalize(_8883);
                    float _9015 = _9013.z;
                    float _16254;
                    if (_9015 > 0.0)
                    {
                        float _9019 = _8915.z;
                        _16254 = fast::clamp((fast::max(_335._m35 - _9019, 0.0) + (_335._m37 * exp((-fast::max(fast::max(_9019, _335._m35) - _335._m35, 0.0)) / _335._m37))) / (_9015 * _335._m7.y), 0.0, 1.0);
                    }
                    else
                    {
                        _16254 = 1.0;
                    }
                    _16255 = ((_335._m6.w * _335._m34) * (1.0 - smoothstep(0.0, _335._m7.z, _9015))) * mix(_16254, 1.0, _335._m36);
                    break;
                } while(false);
                float3 _8942 = mix((_8931.xyz * _335._m30.xyz) + (_335._m33.xyz * ((((((_8954 * _8954) * _8954) * _8954) * _8958) * _8958) + (0.5 * powr(_8954, 64.0)))), _335._m6.xyz, float3(fast::max(_16255, _335._m6.w * _335._m30.w)));
                _16256 = float4(_8942, mix(0.07999999821186065673828125, 1.0, (((_8880 * _8880) * _8880) * _8880) * _8880)) * _3540._m8;
            }
            else
            {
                float4 _16253;
                do
                {
                    if ((_1038._m13 & 2048) == 2048)
                    {
                        _16253 = mix(_1144.sample(_1144Smplr, _3540._m6), _1148.sample(_1148Smplr, _3540._m6), float4(_1038._m20));
                        break;
                    }
                    _16253 = _1144.sample(_1144Smplr, _3540._m6);
                    break;
                } while(false);
                _16256 = _16253 * _3540._m8;
            }
            float4 _16259;
            if (_335._m26 == 2)
            {
                float3 _16257;
                do
                {
                    int3 _9177 = clamp(int3(floor(((_3540._m0 - _335._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_335._m5._m3.xyz) - int3(1));
                    int _9204 = (((((_9177.z * int(_335._m5._m3.y)) + _9177.y) * int(_335._m5._m3.x)) + _9177.x) * 2) + 1;
                    if (_1352._m0[_9204] < 3)
                    {
                        _16257 = float3(0.0, 0.20000000298023223876953125, 1.0);
                        break;
                    }
                    else
                    {
                        if (_1352._m0[_9204] < 6)
                        {
                            _16257 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                            break;
                        }
                        else
                        {
                            if (_1352._m0[_9204] < 9)
                            {
                                _16257 = float3(1.0, 0.60000002384185791015625, 0.0);
                                break;
                            }
                        }
                    }
                    _16257 = float3(1.0, 0.100000001490116119384765625, 0.0);
                    break;
                } while(false);
                float3 _9126 = _16257 * (0.5 + dot(_16256.xyz, float3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625)));
                float4 _15958 = _16256;
                _15958.x = _9126.x;
                _15958.y = _9126.y;
                _15958.z = _9126.z;
                _16259 = _15958;
            }
            else
            {
                _16259 = _16256;
            }
            out.m_3534 = _16259;
            if ((_1038._m13 & 65536) == 65536)
            {
                float _9241 = fast::clamp((_3550 - _335._m17) * 0.0078125, 0.0, 1.0);
                float3 _16451;
                float3 _16452;
                float3 _16457;
                if (_9241 < 1.0)
                {
                    float4 _16379;
                    float3 _16380;
                    if ((_1038._m13 & 131072) == 131072)
                    {
                        float _9318 = powr(1.0 + _1038._m10, 4.0);
                        _16380 = fast::normalize(_3540._m3);
                        _16379 = float4(_16259.xyz * powr(8.0 / (_9318 + 2.0), 0.4545454680919647216796875), _9318);
                    }
                    else
                    {
                        float3 _9380 = float3(_3540._m6, 1.0);
                        float3 _9391 = float3(_1038._m9, _1038._m9, 1.0);
                        float3 _9414 = float3(_3540._m6, 2.0);
                        float4 _9415 = _1013.sample(_1013Smplr, _9414.xy, uint(rint(_9414.z)));
                        float2 _9436;
                        _9436.x = _1013.calculate_clamped_lod(_1013Smplr, _3540._m6);
                        _9436.y = _1013.calculate_unclamped_lod(_1013Smplr, _3540._m6);
                        float _9458 = powr(1.0 + (_1038._m10 * _9415.w), 4.0);
                        _16380 = fast::normalize(float3x3(_3540._m4, _3540._m5, _3540._m3) * (((_1013.sample(_1013Smplr, _9380.xy, uint(rint(_9380.z))).xyz * 2.0) - float3(1.0)) * _9391));
                        _16379 = float4(_9415.xyz, _9458 * fast::min(1.0 / (1.0 + (_9458 * ((1.0 / fast::clamp(length(((_1013.sample(_1013Smplr, _9380.xy, uint(rint(_9380.z)), level(0.0)).xyz * 2.0) - float3(1.0)) * _9391), 0.0, 1.0)) - 1.0))), 1.0 / (1.0 + (_9458 * ((1.0 / fast::clamp(length(((_1013.sample(_1013Smplr, _9380.xy, uint(rint(_9380.z)), level(fast::max(1.0, _9436.x))).xyz * 2.0) - float3(1.0)) * _9391), 0.0, 1.0)) - 1.0)))));
                    }
                    float3 _9514 = powr(fast::max(_16379.xyz, float3(0.0)), float3(2.2000000476837158203125));
                    float _9367 = _9514.x;
                    float4 _15965;
                    _15965.x = _9367;
                    float _9369 = _9514.y;
                    _15965.y = _9369;
                    float _9371 = _9514.z;
                    _15965.z = _9371;
                    float _9522 = fract(sin(dot(_3540._m0, float3(12.98980045318603515625, 78.233001708984375, 45.16400146484375))) * 43758.546875) * 6.28318500518798828125;
                    float _9253 = sin(_9522);
                    float _9255 = cos(_9522);
                    float3 _9637 = fast::normalize(_3540._m1);
                    float _9658 = 0.5 * _9637.z;
                    float4 _9696 = _1441.sample(_1441Smplr, _3540._m7);
                    float4 _9703 = _1441.sample(_1441Smplr, _3540._m7);
                    float _9668 = fast::max(0.25, _9696.y) * (1.0 - (_9703.x * _335._m16));
                    float3 _16382;
                    _16382 = float3(0.0);
                    for (int _16381 = 0; _16381 < _335._m27; )
                    {
                        float3 _9756 = (_335._m29[_16381]._m1.xyz * _335._m29[_16381]._m1.w) * _335._m13;
                        _16382 += (powr(fast::max(mix(float3(dot(_9756, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _9756, float3(_335._m14)), float3(0.0)), float3(2.2000000476837158203125)) * fast::max(_335._m29[_16381]._m0.z, 0.0));
                        _16381++;
                        continue;
                    }
                    float3 _9691 = (powr(fast::max((powr(float3(2.0) + _908.sample(_908Smplr, _9637, level(6.0)).xyz, float3(2.0)) * float3(_335._m12)) * _9668, float3(0.0)), float3(2.2000000476837158203125)) * mix(0.5, 1.0, 0.5 + _9658)) + (((_16382 * float3(0.1500000059604644775390625, 0.1599999964237213134765625, 0.0900000035762786865234375)) * powr(fast::max(float3(_9668), float3(0.0)), float3(2.2000000476837158203125))) * (0.5 - _9658));
                    float3 _16394;
                    float3 _16397;
                    if (_335._m23 == 0)
                    {
                        int3 _9797 = clamp(int3(floor(((_3540._m0 - _335._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_335._m5._m3.xyz) - int3(1));
                        int _9818 = ((((_9797.z * int(_335._m5._m3.y)) + _9797.y) * int(_335._m5._m3.x)) + _9797.x) * 2;
                        int _9824 = _9818 + 1;
                        float3 _16395;
                        float3 _16398;
                        _16398 = float3(0.0);
                        _16395 = float3(0.0);
                        float3 _17016;
                        float3 _17017;
                        for (int _16383 = 0; _16383 < _1352._m0[_9824]; _16398 = _17017, _16395 = _17016, _16383++)
                        {
                            int _9567 = _1352._m0[_9818] + _16383;
                            do
                            {
                                float3 _9861 = _2917._m1[_1369._m0[_9567]]._m0.xyz - _3540._m0;
                                float _9870 = fast::clamp(1.0 - (length(_9861) / _2917._m1[_1369._m0[_9567]]._m0.w), 0.0, 1.0);
                                if (_9870 <= 0.0)
                                {
                                    _17017 = _16398;
                                    _17016 = _16395;
                                    break;
                                }
                                float3 _9884 = fast::normalize(_335._m2 * float4(_9861, 0.0)).xyz;
                                float _9899 = dot(_9884, _16380);
                                float _16864;
                                if ((((_1038._m7 & 112) != int(0u)) || ((_1038._m7 & 8) != int(0u))) || (_1038._m13 != 0))
                                {
                                    _16864 = abs(_9899);
                                }
                                else
                                {
                                    _16864 = fast::max(0.0, _9899);
                                }
                                if ((_9870 * _16864) <= 0.0)
                                {
                                    _17017 = _16398;
                                    _17016 = _16395;
                                    break;
                                }
                                float3 _9971 = (_2917._m1[_1369._m0[_9567]]._m1.xyz * _2917._m1[_1369._m0[_9567]]._m1.w) * _335._m13;
                                float3 _9984 = powr(fast::max(mix(float3(dot(_9971, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _9971, float3(_335._m14)) * _9870, float3(0.0)), float3(2.2000000476837158203125));
                                float _16922;
                                do
                                {
                                    if (_2917._m1[_1369._m0[_9567]]._m2.x < 0.0)
                                    {
                                        _16922 = 1.0;
                                        break;
                                    }
                                    float2 _10047 = float2(int2(_2165.get_width(), _2165.get_height()));
                                    float2 _10054 = _2917._m1[_1369._m0[_9567]]._m2 / _10047;
                                    float3 _10064 = _3540._m0 - _2917._m1[_1369._m0[_9567]]._m0.xyz;
                                    float _10076 = ((_2917._m1[_1369._m0[_9567]]._m0.w * 3.0) * (length(_10064) / _2917._m1[_1369._m0[_9567]]._m0.w)) * 0.004999999888241291046142578125;
                                    float3 _10098 = (_3540._m0 + ((_3540._m1 * _10076) * (1.0 - fast::max(dot(_3540._m1, fast::normalize(-_10064)), 0.0)))) - _2917._m1[_1369._m0[_9567]]._m0.xyz;
                                    float _10104 = length(_10098) / _2917._m1[_1369._m0[_9567]]._m0.w;
                                    float3 _10235 = abs(_10098);
                                    float _10237 = _10235.x;
                                    float _10239 = _10235.y;
                                    bool _10240 = _10237 >= _10239;
                                    bool _10248;
                                    if (_10240)
                                    {
                                        _10248 = _10237 >= _10235.z;
                                    }
                                    else
                                    {
                                        _10248 = _10240;
                                    }
                                    int _16867;
                                    if (_10248)
                                    {
                                        _16867 = (_10098.x > 0.0) ? 0 : 1;
                                    }
                                    else
                                    {
                                        bool _10274 = _10239 >= _10237;
                                        bool _10282;
                                        if (_10274)
                                        {
                                            _10282 = _10239 >= _10235.z;
                                        }
                                        else
                                        {
                                            _10282 = _10274;
                                        }
                                        int _16869;
                                        if (_10282)
                                        {
                                            _16869 = (_10098.y > 0.0) ? 2 : 3;
                                        }
                                        else
                                        {
                                            _16869 = (_10098.z > 0.0) ? 4 : 5;
                                        }
                                        _16867 = _16869;
                                    }
                                    float3 _16872;
                                    float3 _16877;
                                    if (_16867 == 0)
                                    {
                                        _16877 = float3(0.0, -1.0, 0.0);
                                        _16872 = float3(0.0, 0.0, -1.0);
                                    }
                                    else
                                    {
                                        float3 _16873;
                                        float3 _16878;
                                        if (_16867 == 1)
                                        {
                                            _16878 = float3(0.0, -1.0, 0.0);
                                            _16873 = float3(0.0, 0.0, 1.0);
                                        }
                                        else
                                        {
                                            float3 _16874;
                                            float3 _16879;
                                            if (_16867 == 2)
                                            {
                                                _16879 = float3(0.0, 0.0, 1.0);
                                                _16874 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                bool _10346 = _16867 == 3;
                                                float3 _16875;
                                                if (_10346)
                                                {
                                                    _16875 = float3(1.0, 0.0, 0.0);
                                                }
                                                else
                                                {
                                                    _16875 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_16867 == 4));
                                                }
                                                _16879 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_10346));
                                                _16874 = _16875;
                                            }
                                            _16878 = _16879;
                                            _16873 = _16874;
                                        }
                                        _16877 = _16878;
                                        _16872 = _16873;
                                    }
                                    float2 _10116 = float2(0.5) / _10047;
                                    float2 _10119 = _10054 + _10116;
                                    float2 _10125 = (_10054 + float2(0.03125)) - _10116;
                                    float _10132 = _9870 * fast::clamp(1.0 - (_3550 * 0.00048828125), 0.0, 1.0);
                                    int _16882;
                                    if (_10132 > 0.300000011920928955078125)
                                    {
                                        _16882 = 1;
                                    }
                                    else
                                    {
                                        _16882 = (_10132 > 0.100000001490116119384765625) ? 2 : 4;
                                    }
                                    int _10145 = max(1, (_335._m18 / _16882));
                                    float _16884;
                                    _16884 = 0.0;
                                    float _10219;
                                    for (int _16883 = 0; _16883 < _10145; _16884 = _10219, _16883++)
                                    {
                                        float3 _10191 = _10098 + (((_16872 * ((_9255 * _2432[_16883].x) - (_9253 * _2432[_16883].y))) - (_16877 * ((_9253 * _2432[_16883].x) + (_9255 * _2432[_16883].y)))) * _10076);
                                        float3 _10363 = abs(_10191);
                                        float _10365 = _10363.x;
                                        float _10367 = _10363.y;
                                        bool _10368 = _10365 >= _10367;
                                        bool _10376;
                                        if (_10368)
                                        {
                                            _10376 = _10365 >= _10363.z;
                                        }
                                        else
                                        {
                                            _10376 = _10368;
                                        }
                                        float _16885;
                                        float _16890;
                                        float _16895;
                                        int _16900;
                                        if (_10376)
                                        {
                                            bool _10382 = _10191.x > 0.0;
                                            float _16886;
                                            if (_10382)
                                            {
                                                _16886 = -_10191.z;
                                            }
                                            else
                                            {
                                                _16886 = _10191.z;
                                            }
                                            _16900 = _10382 ? 0 : 1;
                                            _16895 = _10365;
                                            _16890 = -_10191.y;
                                            _16885 = _16886;
                                        }
                                        else
                                        {
                                            bool _10402 = _10367 >= _10365;
                                            bool _10410;
                                            if (_10402)
                                            {
                                                _10410 = _10367 >= _10363.z;
                                            }
                                            else
                                            {
                                                _10410 = _10402;
                                            }
                                            float _16887;
                                            float _16892;
                                            float _16897;
                                            int _16902;
                                            if (_10410)
                                            {
                                                bool _10416 = _10191.y > 0.0;
                                                float _16893;
                                                if (_10416)
                                                {
                                                    _16893 = _10191.z;
                                                }
                                                else
                                                {
                                                    _16893 = -_10191.z;
                                                }
                                                _16902 = _10416 ? 2 : 3;
                                                _16897 = _10367;
                                                _16892 = _16893;
                                                _16887 = _10191.x;
                                            }
                                            else
                                            {
                                                bool _10434 = _10191.z > 0.0;
                                                float _16889;
                                                if (_10434)
                                                {
                                                    _16889 = _10191.x;
                                                }
                                                else
                                                {
                                                    _16889 = -_10191.x;
                                                }
                                                _16902 = _10434 ? 4 : 5;
                                                _16897 = _10363.z;
                                                _16892 = -_10191.y;
                                                _16887 = _16889;
                                            }
                                            _16900 = _16902;
                                            _16895 = _16897;
                                            _16890 = _16892;
                                            _16885 = _16887;
                                        }
                                        float2 _10459 = (float2(_16885, _16890) / float2(2.0 * _16895)) + float2(0.5);
                                        _10459.y = 1.0 - _10459.y;
                                        float3 _10215 = float3(fast::clamp(_10054 + (_10459 * float2(0.03125)), _10119, _10125), _10104);
                                        float _16905;
                                        do
                                        {
                                            if (_16900 == 0)
                                            {
                                                _16905 = _2165.sample_compare(_2165Smplr, _10215.xy, _10104);
                                                break;
                                            }
                                            else
                                            {
                                                if (_16900 == 1)
                                                {
                                                    _16905 = _2176.sample_compare(_2176Smplr, _10215.xy, _10104);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_16900 == 2)
                                                    {
                                                        _16905 = _2187.sample_compare(_2187Smplr, _10215.xy, _10104);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_16900 == 3)
                                                        {
                                                            _16905 = _2198.sample_compare(_2198Smplr, _10215.xy, _10104);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            if (_16900 == 4)
                                                            {
                                                                _16905 = _2209.sample_compare(_2209Smplr, _10215.xy, _10104);
                                                                break;
                                                            }
                                                            else
                                                            {
                                                                _16905 = _2216.sample_compare(_2216Smplr, _10215.xy, _10104);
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
                                        _10219 = _16884 + _16905;
                                    }
                                    _16922 = _16884 / float(_10145);
                                    break;
                                } while(false);
                                if (_16922 <= 0.0)
                                {
                                    _17017 = _16398;
                                    _17016 = _16395;
                                    break;
                                }
                                float _10534 = fast::max(0.0, _9899);
                                float3 _10539 = fast::normalize(_9884 + _3545);
                                float _10552 = fast::max(0.0, dot(_3545, _16380));
                                float _10554 = _16379.w + 2.0;
                                float _10555 = 2.0 / _10554;
                                float _10561 = 1.0 - _10555;
                                float _10614 = 1.0 - fast::clamp(fast::max(0.0, dot(_10539, _3545)), 0.0, 1.0);
                                float _10617 = _10614 * _10614;
                                _17017 = _16398 + ((_9984 * _16864) * _16922);
                                _17016 = _16395 + (((_9984 * _16922) * (_15965.xyz + (fast::max(float3(0.0), float3(fast::clamp(50.0 * fast::max(_9367, fast::max(_9369, _9371)), 0.0, 1.0)) - _15965.xyz) * ((_10617 * _10617) * _10614)))) * ((((_10554 * 0.5) * powr(fast::max(0.0, dot(_10539, _16380)), _16379.w)) * (0.5 / fast::max((_10552 * sqrt(((_10534 * _10534) * _10561) + _10555)) + (_10534 * sqrt(((_10552 * _10552) * _10561) + _10555)), 9.9999997473787516355514526367188e-05))) * _10534));
                                break;
                            } while(false);
                        }
                        _16397 = _16398;
                        _16394 = _16395;
                    }
                    else
                    {
                        _16397 = float3(0.0);
                        _16394 = float3(0.0);
                    }
                    float3 _16393;
                    float3 _16396;
                    _16396 = _16397;
                    _16393 = _16394;
                    spvUnsafeArray<uint4, 4> _9535;
                    float3 _17747;
                    float3 _17748;
                    for (int _16384 = 0; _16384 < _2947._m0; _16396 = _17748, _16393 = _17747, _16384++)
                    {
                        _9535[0] = _2954._m0[0u];
                        _9535[1] = _2954._m0[1u];
                        _9535[2] = _2954._m0[2u];
                        _9535[3] = _2954._m0[3u];
                        if ((_9535[_16384 >> 7][(_16384 >> 5) & 3] & (1u << uint(_16384 & 31))) != 0u)
                        {
                            float3 _16836;
                            float3 _16837;
                            do
                            {
                                float3 _10683 = _2947._m1[_16384]._m0.xyz - _3540._m0;
                                float _10692 = fast::clamp(1.0 - (length(_10683) / _2947._m1[_16384]._m0.w), 0.0, 1.0);
                                if (_10692 <= 0.0)
                                {
                                    _16837 = _16396;
                                    _16836 = _16393;
                                    break;
                                }
                                float3 _10706 = fast::normalize(_335._m2 * float4(_10683, 0.0)).xyz;
                                float _10721 = dot(_10706, _16380);
                                float _16684;
                                if ((((_1038._m7 & 112) != int(0u)) || ((_1038._m7 & 8) != int(0u))) || (_1038._m13 != 0))
                                {
                                    _16684 = abs(_10721);
                                }
                                else
                                {
                                    _16684 = fast::max(0.0, _10721);
                                }
                                if ((_10692 * _16684) <= 0.0)
                                {
                                    _16837 = _16396;
                                    _16836 = _16393;
                                    break;
                                }
                                float3 _10793 = (_2947._m1[_16384]._m1.xyz * _2947._m1[_16384]._m1.w) * _335._m13;
                                float3 _10806 = powr(fast::max(mix(float3(dot(_10793, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _10793, float3(_335._m14)) * _10692, float3(0.0)), float3(2.2000000476837158203125));
                                float _16742;
                                do
                                {
                                    if (_2947._m1[_16384]._m2.x < 0.0)
                                    {
                                        _16742 = 1.0;
                                        break;
                                    }
                                    float2 _10869 = float2(int2(_2165.get_width(), _2165.get_height()));
                                    float2 _10876 = _2947._m1[_16384]._m2 / _10869;
                                    float3 _10886 = _3540._m0 - _2947._m1[_16384]._m0.xyz;
                                    float _10898 = ((_2947._m1[_16384]._m0.w * 3.0) * (length(_10886) / _2947._m1[_16384]._m0.w)) * 0.004999999888241291046142578125;
                                    float3 _10920 = (_3540._m0 + ((_3540._m1 * _10898) * (1.0 - fast::max(dot(_3540._m1, fast::normalize(-_10886)), 0.0)))) - _2947._m1[_16384]._m0.xyz;
                                    float _10926 = length(_10920) / _2947._m1[_16384]._m0.w;
                                    float3 _11057 = abs(_10920);
                                    float _11059 = _11057.x;
                                    float _11061 = _11057.y;
                                    bool _11062 = _11059 >= _11061;
                                    bool _11070;
                                    if (_11062)
                                    {
                                        _11070 = _11059 >= _11057.z;
                                    }
                                    else
                                    {
                                        _11070 = _11062;
                                    }
                                    int _16687;
                                    if (_11070)
                                    {
                                        _16687 = (_10920.x > 0.0) ? 0 : 1;
                                    }
                                    else
                                    {
                                        bool _11096 = _11061 >= _11059;
                                        bool _11104;
                                        if (_11096)
                                        {
                                            _11104 = _11061 >= _11057.z;
                                        }
                                        else
                                        {
                                            _11104 = _11096;
                                        }
                                        int _16689;
                                        if (_11104)
                                        {
                                            _16689 = (_10920.y > 0.0) ? 2 : 3;
                                        }
                                        else
                                        {
                                            _16689 = (_10920.z > 0.0) ? 4 : 5;
                                        }
                                        _16687 = _16689;
                                    }
                                    float3 _16692;
                                    float3 _16697;
                                    if (_16687 == 0)
                                    {
                                        _16697 = float3(0.0, -1.0, 0.0);
                                        _16692 = float3(0.0, 0.0, -1.0);
                                    }
                                    else
                                    {
                                        float3 _16693;
                                        float3 _16698;
                                        if (_16687 == 1)
                                        {
                                            _16698 = float3(0.0, -1.0, 0.0);
                                            _16693 = float3(0.0, 0.0, 1.0);
                                        }
                                        else
                                        {
                                            float3 _16694;
                                            float3 _16699;
                                            if (_16687 == 2)
                                            {
                                                _16699 = float3(0.0, 0.0, 1.0);
                                                _16694 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                bool _11168 = _16687 == 3;
                                                float3 _16695;
                                                if (_11168)
                                                {
                                                    _16695 = float3(1.0, 0.0, 0.0);
                                                }
                                                else
                                                {
                                                    _16695 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_16687 == 4));
                                                }
                                                _16699 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_11168));
                                                _16694 = _16695;
                                            }
                                            _16698 = _16699;
                                            _16693 = _16694;
                                        }
                                        _16697 = _16698;
                                        _16692 = _16693;
                                    }
                                    float2 _10938 = float2(0.5) / _10869;
                                    float2 _10941 = _10876 + _10938;
                                    float2 _10947 = (_10876 + float2(0.03125)) - _10938;
                                    float _10954 = _10692 * fast::clamp(1.0 - (_3550 * 0.00048828125), 0.0, 1.0);
                                    int _16702;
                                    if (_10954 > 0.300000011920928955078125)
                                    {
                                        _16702 = 1;
                                    }
                                    else
                                    {
                                        _16702 = (_10954 > 0.100000001490116119384765625) ? 2 : 4;
                                    }
                                    int _10967 = max(1, (_335._m18 / _16702));
                                    float _16704;
                                    _16704 = 0.0;
                                    float _11041;
                                    for (int _16703 = 0; _16703 < _10967; _16704 = _11041, _16703++)
                                    {
                                        float3 _11013 = _10920 + (((_16692 * ((_9255 * _2432[_16703].x) - (_9253 * _2432[_16703].y))) - (_16697 * ((_9253 * _2432[_16703].x) + (_9255 * _2432[_16703].y)))) * _10898);
                                        float3 _11185 = abs(_11013);
                                        float _11187 = _11185.x;
                                        float _11189 = _11185.y;
                                        bool _11190 = _11187 >= _11189;
                                        bool _11198;
                                        if (_11190)
                                        {
                                            _11198 = _11187 >= _11185.z;
                                        }
                                        else
                                        {
                                            _11198 = _11190;
                                        }
                                        float _16705;
                                        float _16710;
                                        float _16715;
                                        int _16720;
                                        if (_11198)
                                        {
                                            bool _11204 = _11013.x > 0.0;
                                            float _16706;
                                            if (_11204)
                                            {
                                                _16706 = -_11013.z;
                                            }
                                            else
                                            {
                                                _16706 = _11013.z;
                                            }
                                            _16720 = _11204 ? 0 : 1;
                                            _16715 = _11187;
                                            _16710 = -_11013.y;
                                            _16705 = _16706;
                                        }
                                        else
                                        {
                                            bool _11224 = _11189 >= _11187;
                                            bool _11232;
                                            if (_11224)
                                            {
                                                _11232 = _11189 >= _11185.z;
                                            }
                                            else
                                            {
                                                _11232 = _11224;
                                            }
                                            float _16707;
                                            float _16712;
                                            float _16717;
                                            int _16722;
                                            if (_11232)
                                            {
                                                bool _11238 = _11013.y > 0.0;
                                                float _16713;
                                                if (_11238)
                                                {
                                                    _16713 = _11013.z;
                                                }
                                                else
                                                {
                                                    _16713 = -_11013.z;
                                                }
                                                _16722 = _11238 ? 2 : 3;
                                                _16717 = _11189;
                                                _16712 = _16713;
                                                _16707 = _11013.x;
                                            }
                                            else
                                            {
                                                bool _11256 = _11013.z > 0.0;
                                                float _16709;
                                                if (_11256)
                                                {
                                                    _16709 = _11013.x;
                                                }
                                                else
                                                {
                                                    _16709 = -_11013.x;
                                                }
                                                _16722 = _11256 ? 4 : 5;
                                                _16717 = _11185.z;
                                                _16712 = -_11013.y;
                                                _16707 = _16709;
                                            }
                                            _16720 = _16722;
                                            _16715 = _16717;
                                            _16710 = _16712;
                                            _16705 = _16707;
                                        }
                                        float2 _11281 = (float2(_16705, _16710) / float2(2.0 * _16715)) + float2(0.5);
                                        _11281.y = 1.0 - _11281.y;
                                        float3 _11037 = float3(fast::clamp(_10876 + (_11281 * float2(0.03125)), _10941, _10947), _10926);
                                        float _16725;
                                        do
                                        {
                                            if (_16720 == 0)
                                            {
                                                _16725 = _2165.sample_compare(_2165Smplr, _11037.xy, _10926);
                                                break;
                                            }
                                            else
                                            {
                                                if (_16720 == 1)
                                                {
                                                    _16725 = _2176.sample_compare(_2176Smplr, _11037.xy, _10926);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_16720 == 2)
                                                    {
                                                        _16725 = _2187.sample_compare(_2187Smplr, _11037.xy, _10926);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_16720 == 3)
                                                        {
                                                            _16725 = _2198.sample_compare(_2198Smplr, _11037.xy, _10926);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            if (_16720 == 4)
                                                            {
                                                                _16725 = _2209.sample_compare(_2209Smplr, _11037.xy, _10926);
                                                                break;
                                                            }
                                                            else
                                                            {
                                                                _16725 = _2216.sample_compare(_2216Smplr, _11037.xy, _10926);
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
                                        _11041 = _16704 + _16725;
                                    }
                                    _16742 = _16704 / float(_10967);
                                    break;
                                } while(false);
                                if (_16742 <= 0.0)
                                {
                                    _16837 = _16396;
                                    _16836 = _16393;
                                    break;
                                }
                                float _11356 = fast::max(0.0, _10721);
                                float3 _11361 = fast::normalize(_10706 + _3545);
                                float _11374 = fast::max(0.0, dot(_3545, _16380));
                                float _11376 = _16379.w + 2.0;
                                float _11377 = 2.0 / _11376;
                                float _11383 = 1.0 - _11377;
                                float _11436 = 1.0 - fast::clamp(fast::max(0.0, dot(_11361, _3545)), 0.0, 1.0);
                                float _11439 = _11436 * _11436;
                                _16837 = _16396 + ((_10806 * _16684) * _16742);
                                _16836 = _16393 + (((_10806 * _16742) * (_15965.xyz + (fast::max(float3(0.0), float3(fast::clamp(50.0 * fast::max(_9367, fast::max(_9369, _9371)), 0.0, 1.0)) - _15965.xyz) * ((_11439 * _11439) * _11436)))) * ((((_11376 * 0.5) * powr(fast::max(0.0, dot(_11361, _16380)), _16379.w)) * (0.5 / fast::max((_11374 * sqrt(((_11356 * _11356) * _11383) + _11377)) + (_11356 * sqrt(((_11374 * _11374) * _11383) + _11377)), 9.9999997473787516355514526367188e-05))) * _11356));
                                break;
                            } while(false);
                            _17748 = _16837;
                            _17747 = _16836;
                        }
                        else
                        {
                            _17748 = _16396;
                            _17747 = _16393;
                        }
                    }
                    float3 _16447;
                    do
                    {
                        float4 _11555 = _1426.sample(_1426Smplr, _3540._m7);
                        float3 _11563 = ((_11555.xyz * 2.0) - float3(1.0)) * _335._m15;
                        float _11481 = length(_11563);
                        if (_11481 == 0.0)
                        {
                            _16447 = _16396;
                            break;
                        }
                        float _11507 = _11481 * ((dot(_3540._m3, fast::normalize(float3x3(_335._m2[0].xyz, _335._m2[1].xyz, _335._m2[2].xyz) * _11563)) < (-0.25)) ? 0.25 : 1.0);
                        if (_11507 == 0.0)
                        {
                            _16447 = _16396;
                            break;
                        }
                        float3 _11523 = (_3540._m0 * 0.0500000007450580596923828125) + float3(float(_335._m11) * 0.0005000000237487256526947021484375);
                        float3 _11578 = floor(_11523);
                        float3 _11581 = _11523 - _11578;
                        float3 _11589 = (_11581 * _11581) * (float3(3.0) - (_11581 * 2.0));
                        float3 _11663 = fract(_11578 * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11672 = _11663 + float3(dot(_11663, _11663.yxz + float3(19.1900005340576171875)));
                        float _11674 = _11672.x;
                        float _11676 = _11672.y;
                        float _11679 = _11672.z;
                        float3 _11706 = fract((_11578 + float3(1.0, 0.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11715 = _11706 + float3(dot(_11706, _11706.yxz + float3(19.1900005340576171875)));
                        float _11717 = _11715.x;
                        float _11719 = _11715.y;
                        float _11722 = _11715.z;
                        float _11603 = _11589.x;
                        float3 _11749 = fract((_11578 + float3(0.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11758 = _11749 + float3(dot(_11749, _11749.yxz + float3(19.1900005340576171875)));
                        float _11760 = _11758.x;
                        float _11762 = _11758.y;
                        float _11765 = _11758.z;
                        float3 _11792 = fract((_11578 + float3(1.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11801 = _11792 + float3(dot(_11792, _11792.yxz + float3(19.1900005340576171875)));
                        float _11803 = _11801.x;
                        float _11805 = _11801.y;
                        float _11808 = _11801.z;
                        float _11621 = _11589.z;
                        float3 _11835 = fract((_11578 + float3(0.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11844 = _11835 + float3(dot(_11835, _11835.yxz + float3(19.1900005340576171875)));
                        float _11846 = _11844.x;
                        float _11848 = _11844.y;
                        float _11851 = _11844.z;
                        float3 _11878 = fract((_11578 + float3(1.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11887 = _11878 + float3(dot(_11878, _11878.yxz + float3(19.1900005340576171875)));
                        float _11889 = _11887.x;
                        float _11891 = _11887.y;
                        float _11894 = _11887.z;
                        float3 _11921 = fract((_11578 + float3(0.0, 1.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11930 = _11921 + float3(dot(_11921, _11921.yxz + float3(19.1900005340576171875)));
                        float _11932 = _11930.x;
                        float _11934 = _11930.y;
                        float _11937 = _11930.z;
                        float3 _11964 = fract((_11578 + float3(1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11973 = _11964 + float3(dot(_11964, _11964.yxz + float3(19.1900005340576171875)));
                        float _11975 = _11973.x;
                        float _11977 = _11973.y;
                        float _11980 = _11973.z;
                        float _11658 = mix(mix(mix(dot(_11581, float3(-1.0) + (fract(float3((_11674 + _11676) * _11679, (_11674 + _11679) * _11676, (_11676 + _11679) * _11674)) * 2.0)), dot(_11581 - float3(1.0, 0.0, 0.0), float3(-1.0) + (fract(float3((_11717 + _11719) * _11722, (_11717 + _11722) * _11719, (_11719 + _11722) * _11717)) * 2.0)), _11603), mix(dot(_11581 - float3(0.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_11760 + _11762) * _11765, (_11760 + _11765) * _11762, (_11762 + _11765) * _11760)) * 2.0)), dot(_11581 - float3(1.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_11803 + _11805) * _11808, (_11803 + _11808) * _11805, (_11805 + _11808) * _11803)) * 2.0)), _11603), _11621), mix(mix(dot(_11581 - float3(0.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_11846 + _11848) * _11851, (_11846 + _11851) * _11848, (_11848 + _11851) * _11846)) * 2.0)), dot(_11581 - float3(1.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_11889 + _11891) * _11894, (_11889 + _11894) * _11891, (_11891 + _11894) * _11889)) * 2.0)), _11603), mix(dot(_11581 - float3(0.0, 1.0, 1.0), float3(-1.0) + (fract(float3((_11932 + _11934) * _11937, (_11932 + _11937) * _11934, (_11934 + _11937) * _11932)) * 2.0)), dot(_11581 - float3(1.0), float3(-1.0) + (fract(float3((_11975 + _11977) * _11980, (_11975 + _11980) * _11977, (_11977 + _11980) * _11975)) * 2.0)), _11603), _11621), _11589.y);
                        _16447 = _16396 + fast::max(float3(0.0), ((_9691 + _16396) * _11507) * fast::clamp(powr(1.019999980926513671875 - abs(_11658), 5.0), 0.0, 1.0));
                        break;
                    } while(false);
                    bool _12025 = (_1038._m7 & 112) != int(0u);
                    bool _12029 = (_1038._m7 & 8) != int(0u);
                    bool _12032 = _1038._m13 != 0;
                    float3 _16449;
                    float3 _16450;
                    _16450 = _16447;
                    _16449 = _16393;
                    float3 _17761;
                    float3 _17762;
                    float _17907;
                    float _16597;
                    for (int _16448 = 0; _16448 < _335._m27; _16597 = _17907, _16450 = _17762, _16449 = _17761, _16448++)
                    {
                        float3 _12052 = fast::normalize(_335._m2 * float4(_335._m29[_16448]._m0.xyz, 0.0)).xyz;
                        float _12056 = dot(_12052, _16380);
                        float _16565;
                        if ((_12025 || _12029) || _12032)
                        {
                            _16565 = abs(_12056);
                        }
                        else
                        {
                            _16565 = fast::max(0.0, _12056);
                        }
                        if (_16565 <= 0.0)
                        {
                            _17907 = _16597;
                            _17762 = _16450;
                            _17761 = _16449;
                            continue;
                        }
                        float _16613;
                        if (_335._m29[_16448]._m5 > 0.0)
                        {
                            float _12171 = mix(1.0, _1620.sample(_1620Smplr, (((_3540._m0.xy + (_335._m41.xy * (_335._m41.z - _3540._m0.z))) - _335._m40.xy) * _335._m40.zw), level(0.0)).x, _335._m29[_16448]._m5 * fast::clamp(1.0 - ((_3540._m0.z - _335._m41.z) * _335._m41.w), 0.0, 1.0));
                            if (_12171 <= 0.0)
                            {
                                _17907 = _16597;
                                _17762 = _16450;
                                _17761 = _16449;
                                continue;
                            }
                            _16613 = _12171;
                        }
                        else
                        {
                            _16613 = 1.0;
                        }
                        float _16592;
                        do
                        {
                            if (_335._m29[_16448]._m3 == 0)
                            {
                                _16592 = 1.0;
                                break;
                            }
                            float2 _12223 = float2(1.0) / float2(int3(_1735.get_width(), _1735.get_height(), _1735.get_array_size()).xy);
                            bool _16584;
                            float _16593;
                            int _16568 = 0;
                            for (;;)
                            {
                                if (_16568 < _335._m29[_16448]._m3)
                                {
                                    int _12306 = _16568 / 4;
                                    int _12308 = spvSMod(_16568, 4);
                                    float4 _12324 = _335._m29[_16448]._m7[_16568] * float4(_3540._m0 + (_9637 * _335._m29[_16448]._m2[_12306][_12308]), 1.0);
                                    float _12327 = _12324.x * 0.5;
                                    float _12328 = _12327 + 0.5;
                                    float _12331 = _12324.y * 0.5;
                                    float _12332 = 0.5 - _12331;
                                    float _12334 = _12324.z;
                                    float3 _12335 = float3(_12328, _12332, _12334);
                                    float _12351 = _12223.x * 2.0;
                                    float _12352 = fast::min(fast::min(_12328, _12332), fast::min(0.5 - _12327, _12331 + 0.5)) - _12351;
                                    if ((isunordered(_12352, 0.0) || _12352 < 0.0))
                                    {
                                        _16568++;
                                        continue;
                                    }
                                    float _12400 = float(_335._m29[_16448]._m4 + _16568);
                                    int _16569;
                                    float _16570;
                                    _16570 = 0.0;
                                    _16569 = -1;
                                    float _16591;
                                    for (; _16569 <= 1; _16570 = _16591, _16569++)
                                    {
                                        _16591 = _16570;
                                        for (int _16589 = -1; _16589 <= 1; )
                                        {
                                            float4 _12427 = float4(_12335.xy + (float2(float(_16569), float(_16589)) * _12223), _12400, _12334);
                                            _16591 += _1735.sample_compare(_1735Smplr, _12427.xy, uint(rint(_12427.z)), _12334);
                                            _16589++;
                                            continue;
                                        }
                                    }
                                    float _12441 = _16570 * 0.111111111938953399658203125;
                                    int _12372 = _16568 + 1;
                                    bool _12378 = _335._m29[_16448]._m6 > 0.0;
                                    float _16571;
                                    if ((_12372 == _335._m29[_16448]._m3) && _12378)
                                    {
                                        _16571 = mix(1.0, _12441, fast::clamp(_12352 / _335._m29[_16448]._m6, 0.0, 1.0));
                                    }
                                    else
                                    {
                                        _16571 = _12441;
                                    }
                                    float _12248 = _12352 * 10.0;
                                    bool _12250 = _12248 < 1.0;
                                    bool _12257;
                                    if (_12250)
                                    {
                                        _12257 = _12372 < _335._m29[_16448]._m3;
                                    }
                                    else
                                    {
                                        _12257 = _12250;
                                    }
                                    float _16581;
                                    if (_12257)
                                    {
                                        float4 _12466 = _335._m29[_16448]._m7[_12372] * float4(_3540._m0 + (_9637 * _335._m29[_16448]._m2[_12372 / 4][spvSMod(_12372, 4)]), 1.0);
                                        float _12469 = _12466.x * 0.5;
                                        float _12470 = _12469 + 0.5;
                                        float _12473 = _12466.y * 0.5;
                                        float _12474 = 0.5 - _12473;
                                        float _12476 = _12466.z;
                                        float3 _12477 = float3(_12470, _12474, _12476);
                                        float _12494 = fast::min(fast::min(_12470, _12474), fast::min(0.5 - _12469, _12473 + 0.5)) - _12351;
                                        float _16582;
                                        if (_12494 >= 0.0)
                                        {
                                            float _12542 = float(_335._m29[_16448]._m4 + _12372);
                                            int _16576;
                                            float _16577;
                                            _16577 = 0.0;
                                            _16576 = -1;
                                            float _16588;
                                            for (; _16576 <= 1; _16577 = _16588, _16576++)
                                            {
                                                _16588 = _16577;
                                                for (int _16586 = -1; _16586 <= 1; )
                                                {
                                                    float4 _12569 = float4(_12477.xy + (float2(float(_16576), float(_16586)) * _12223), _12542, _12476);
                                                    _16588 += _1735.sample_compare(_1735Smplr, _12569.xy, uint(rint(_12569.z)), _12476);
                                                    _16586++;
                                                    continue;
                                                }
                                            }
                                            float _12583 = _16577 * 0.111111111938953399658203125;
                                            float _16578;
                                            if (((_16568 + 2) == _335._m29[_16448]._m3) && _12378)
                                            {
                                                _16578 = mix(1.0, _12583, fast::clamp(_12494 / _335._m29[_16448]._m6, 0.0, 1.0));
                                            }
                                            else
                                            {
                                                _16578 = _12583;
                                            }
                                            _16582 = mix(_16578, _16571, _12248);
                                        }
                                        else
                                        {
                                            float _16583;
                                            if (_12378)
                                            {
                                                _16583 = mix(1.0, _16571, _12248);
                                            }
                                            else
                                            {
                                                _16583 = _16571;
                                            }
                                            _16582 = _16583;
                                        }
                                        _16581 = _16582;
                                    }
                                    else
                                    {
                                        _16581 = _16571;
                                    }
                                    _16593 = _16581;
                                    _16584 = true;
                                    break;
                                }
                                else
                                {
                                    _16593 = _16597;
                                    _16584 = false;
                                    break;
                                }
                            }
                            if (_16584)
                            {
                                _16592 = _16593;
                                break;
                            }
                            _16592 = 1.0;
                            break;
                        } while(false);
                        float _12098 = _16613 * _16592;
                        if (_12098 <= 0.0)
                        {
                            _17907 = _16592;
                            _17762 = _16450;
                            _17761 = _16449;
                            continue;
                        }
                        float3 _12603 = (_335._m29[_16448]._m1.xyz * _335._m29[_16448]._m1.w) * _335._m13;
                        float3 _12616 = powr(fast::max(mix(float3(dot(_12603, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _12603, float3(_335._m14)), float3(0.0)), float3(2.2000000476837158203125));
                        float _12635 = fast::max(0.0, _12056);
                        float3 _12640 = fast::normalize(_12052 + _3545);
                        float _12653 = fast::max(0.0, dot(_3545, _16380));
                        float _12655 = _16379.w + 2.0;
                        float _12656 = 2.0 / _12655;
                        float _12662 = 1.0 - _12656;
                        float _12715 = 1.0 - fast::clamp(fast::max(0.0, dot(_12640, _3545)), 0.0, 1.0);
                        float _12718 = _12715 * _12715;
                        _17907 = _16592;
                        _17762 = _16450 + ((_12616 * _16565) * _12098);
                        _17761 = _16449 + (((_12616 * _12098) * (_15965.xyz + (fast::max(float3(0.0), float3(fast::clamp(50.0 * fast::max(_9367, fast::max(_9369, _9371)), 0.0, 1.0)) - _15965.xyz) * ((_12718 * _12718) * _12715)))) * ((((_12655 * 0.5) * powr(fast::max(0.0, dot(_12640, _16380)), _16379.w)) * (0.5 / fast::max((_12653 * sqrt(((_12635 * _12635) * _12662) + _12656)) + (_12635 * sqrt(((_12653 * _12653) * _12662) + _12656)), 9.9999997473787516355514526367188e-05))) * _12635));
                    }
                    _16457 = _16449;
                    _16452 = _16450;
                    _16451 = _9691;
                }
                else
                {
                    _16457 = float3(0.0);
                    _16452 = float3(0.0);
                    _16451 = float3(0.0);
                }
                float3 _16466;
                float3 _16467;
                float3 _16468;
                if (_9241 > 0.0)
                {
                    float3 _9279 = float3(_9241);
                    bool _12766;
                    if (_3560)
                    {
                        _12766 = (_1038._m7 & 120) == 0;
                    }
                    else
                    {
                        _12766 = _3560;
                    }
                    float3 _12769 = fast::normalize(_3540._m1);
                    float3 _16454;
                    _16454 = float3(0.0);
                    float3 _17763;
                    for (int _16453 = 0; _16453 < _335._m27; _16454 = _17763, _16453++)
                    {
                        float _12782 = dot(_335._m29[_16453]._m0.xyz, _12769);
                        float _16543;
                        if (_12766)
                        {
                            _16543 = fast::max(0.0, _12782);
                        }
                        else
                        {
                            _16543 = abs(_12782);
                        }
                        if (_16543 <= 0.0)
                        {
                            _17763 = _16454;
                            continue;
                        }
                        float _16545;
                        if (_335._m29[_16453]._m5 > 0.0)
                        {
                            _16545 = mix(1.0, _1620.sample(_1620Smplr, (((_3540._m0.xy + (_335._m41.xy * (_335._m41.z - _3540._m0.z))) - _335._m40.xy) * _335._m40.zw), level(0.0)).x, _335._m29[_16453]._m5 * fast::clamp(1.0 - ((_3540._m0.z - _335._m41.z) * _335._m41.w), 0.0, 1.0));
                        }
                        else
                        {
                            _16545 = 1.0;
                        }
                        float _16558;
                        if (_16545 > 0.0)
                        {
                            float _16548;
                            do
                            {
                                int _12898 = _335._m29[_16453]._m3 - 1;
                                if (_12898 < 0)
                                {
                                    _16548 = 1.0;
                                    break;
                                }
                                float4 _12979 = _335._m29[_16453]._m7[_12898] * float4(_3540._m0 + (_12769 * _335._m29[_16453]._m2[_12898 / 4][spvSMod(_12898, 4)]), 1.0);
                                float _12982 = _12979.x * 0.5;
                                float _12983 = _12982 + 0.5;
                                float _12986 = _12979.y * 0.5;
                                float _12987 = 0.5 - _12986;
                                float _12989 = _12979.z;
                                float _13007 = fast::min(fast::min(_12983, _12987), fast::min(0.5 - _12982, _12986 + 0.5)) - ((float2(1.0) / float2(int3(_1735.get_width(), _1735.get_height(), _1735.get_array_size()).xy)).x * 2.0);
                                if ((isunordered(_13007, 0.0) || _13007 < 0.0))
                                {
                                    _16548 = 1.0;
                                    break;
                                }
                                float4 _12934 = float4(_12983, _12987, float(_335._m29[_16453]._m4 + _12898), _12989);
                                float _12936 = _1735.sample_compare(_1735Smplr, _12934.xy, uint(rint(_12934.z)), _12989);
                                float _16547;
                                if (_335._m29[_16453]._m6 > 0.0)
                                {
                                    _16547 = mix(1.0, _12936, fast::clamp(_13007 / _335._m29[_16453]._m6, 0.0, 1.0));
                                }
                                else
                                {
                                    _16547 = _12936;
                                }
                                _16548 = _16547;
                                break;
                            } while(false);
                            _16558 = _16545 * _16548;
                        }
                        else
                        {
                            _16558 = _16545;
                        }
                        float3 _13029 = (_335._m29[_16453]._m1.xyz * _335._m29[_16453]._m1.w) * _335._m13;
                        _17763 = _16454 + ((powr(fast::max(mix(float3(dot(_13029, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _13029, float3(_335._m14)), float3(0.0)), float3(2.2000000476837158203125)) * _16543) * _16558);
                    }
                    _16468 = mix(_16451, _3540._m9, _9279);
                    _16467 = mix(_16452, _3540._m10 + _16454, _9279);
                    _16466 = _16457 * (1.0 - _9241);
                }
                else
                {
                    _16468 = _16451;
                    _16467 = _16452;
                    _16466 = _16457;
                }
                float4 _3836 = out.m_3534;
                float3 _13063 = powr(fast::max((powr(fast::max(_3836.xyz, float3(0.0)), float3(2.2000000476837158203125)) * mix(float3(1.0), (_16468 * (1.0 - (in.m_3482 * _335._m16))) + _16467, float3(_1038._m18))) + (_16466 * _1038._m18), float3(0.0)), float3(0.4545454680919647216796875));
                out.m_3534.x = _13063.x;
                out.m_3534.y = _13063.y;
                out.m_3534.z = _13063.z;
            }
            if ((_1038._m13 & 262144) == 262144)
            {
                float4 _3862 = out.m_3534;
                float3 _3864 = _3862.xyz + (_16259.xyz * _1038._m19);
                out.m_3534.x = _3864.x;
                out.m_3534.y = _3864.y;
                out.m_3534.z = _3864.z;
            }
            float4 _3872 = out.m_3534;
            float4 _16541;
            do
            {
                float _13191 = _335._m6.w * _335._m34;
                float3 _13265 = transpose(float3x3(_335._m2[0].xyz, _335._m2[1].xyz, _335._m2[2].xyz)) * _335._m2[3].xyz;
                float3 _13266 = -_13265;
                float _13218 = _13266.z;
                float _13222 = fast::min(_13218, _3540._m0.z);
                float _13226 = fast::max(_13218, _3540._m0.z);
                float _13229 = _13226 - _13222;
                float _16518;
                if (_13229 > 1.0)
                {
                    _16518 = ((fast::min(_13226, _335._m35) - fast::min(_13222, _335._m35)) + (_335._m37 * (exp((-fast::max(fast::max(_13222, _335._m35) - _335._m35, 0.0)) / _335._m37) - exp((-fast::max(fast::max(_13226, _335._m35) - _335._m35, 0.0)) / _335._m37)))) / _13229;
                }
                else
                {
                    _16518 = exp((-fast::max((0.5 * (_13222 + _13226)) - _335._m35, 0.0)) / _335._m37);
                }
                float _13205 = _13191 * smoothstep(_335._m7.x, fast::max(_335._m7.y, _335._m7.x + 1.0), _3550 * mix(_16518, 1.0, _335._m36));
                float _16523;
                do
                {
                    if (_335._m6.w <= 0.0)
                    {
                        _16523 = 0.0;
                        break;
                    }
                    float _16519;
                    do
                    {
                        if (_335._m28.y <= 0.0)
                        {
                            _16519 = 0.0;
                            break;
                        }
                        _16519 = smoothstep(_335._m28.x, fast::max(_335._m28.y, _335._m28.x + 1.0), distance(_13266, _3540._m0));
                        break;
                    } while(false);
                    float _16522;
                    do
                    {
                        if (_335._m7.w <= 0.0)
                        {
                            _16522 = 0.0;
                            break;
                        }
                        float _16521;
                        _16521 = 0.0;
                        for (int _16520 = 0; _16520 < 16; )
                        {
                            float2 _13433 = mix(_13266.xy, _3540._m0.xy, float2((float(_16520) + 0.5) * 0.0625));
                            float2 _13444 = fast::min(_13433 - _335._m8.xy, _335._m8.zw - _13433);
                            _16521 += (1.0 - smoothstep(0.0, _335._m7.w, fast::min(_13444.x, _13444.y)));
                            _16520++;
                            continue;
                        }
                        _16522 = 1.0 - exp(-(((_16521 * 0.375) * distance(_13266.xy, _3540._m0.xy)) / _335._m7.w));
                        break;
                    } while(false);
                    _16523 = _335._m6.w * fast::max(_16519, _16522);
                    break;
                } while(false);
                float _16530;
                if ((_1038._m13 & 16777216) == 16777216)
                {
                    _16530 = 1.0 - smoothstep(_1038._m23, _1038._m24, _3550);
                }
                else
                {
                    _16530 = 1.0;
                }
                if ((_1038._m13 & 67108864) == 67108864)
                {
                    float3 _13105 = mix(_3872.xyz, _335._m6.xyz, float3(_13205));
                    float4 _16210;
                    _16210.x = _13105.x;
                    _16210.y = _13105.y;
                    _16210.z = _13105.z;
                    float3 _13484 = fast::normalize(_3540._m0 + _13265);
                    float4 _13518 = _908.sample(_908Smplr, float3(-_13484.x, _13484.yz));
                    float _13541 = fast::max(dot(_13484, _335._m31.xyz), 0.0);
                    float _13545 = 1.0 - abs(_13484.z);
                    float _16536;
                    do
                    {
                        if (_335._m7.z <= 0.0)
                        {
                            _16536 = 0.0;
                            break;
                        }
                        float3 _13600 = fast::normalize(_13484);
                        float _13602 = _13600.z;
                        float _16535;
                        if (_13602 > 0.0)
                        {
                            _16535 = fast::clamp((fast::max(_335._m35 - _13218, 0.0) + (_335._m37 * exp((-fast::max(fast::max(_13218, _335._m35) - _335._m35, 0.0)) / _335._m37))) / (_13602 * _335._m7.y), 0.0, 1.0);
                        }
                        else
                        {
                            _16535 = 1.0;
                        }
                        _16536 = (_13191 * (1.0 - smoothstep(0.0, _335._m7.z, _13602))) * mix(_16535, 1.0, _335._m36);
                        break;
                    } while(false);
                    _16541 = float4(mix(_16210.xyz, mix((_13518.xyz * _335._m30.xyz) + (_335._m33.xyz * ((((((_13541 * _13541) * _13541) * _13541) * _13545) * _13545) + (0.5 * powr(_13541, 64.0)))), _335._m6.xyz, float3(fast::max(_16536, _335._m6.w * _335._m30.w))), float3(_16523)), _3872.w * _16530);
                    break;
                }
                float4 _16542;
                if (_1038._m25 < 0.0)
                {
                    float3 _13142 = mix(_3872.xyz, _335._m6.xyz, float3(_13205));
                    float4 _16232 = _3872;
                    _16232.x = _13142.x;
                    _16232.y = _13142.y;
                    _16232.z = _13142.z;
                    float3 _13685 = fast::normalize(_3540._m0 + _13265);
                    float4 _13719 = _908.sample(_908Smplr, float3(-_13685.x, _13685.yz));
                    float _13742 = fast::max(dot(_13685, _335._m31.xyz), 0.0);
                    float _13746 = 1.0 - abs(_13685.z);
                    float _16532;
                    do
                    {
                        if (_335._m7.z <= 0.0)
                        {
                            _16532 = 0.0;
                            break;
                        }
                        float3 _13801 = fast::normalize(_13685);
                        float _13803 = _13801.z;
                        float _16531;
                        if (_13803 > 0.0)
                        {
                            _16531 = fast::clamp((fast::max(_335._m35 - _13218, 0.0) + (_335._m37 * exp((-fast::max(fast::max(_13218, _335._m35) - _335._m35, 0.0)) / _335._m37))) / (_13803 * _335._m7.y), 0.0, 1.0);
                        }
                        else
                        {
                            _16531 = 1.0;
                        }
                        _16532 = (_13191 * (1.0 - smoothstep(0.0, _335._m7.z, _13803))) * mix(_16531, 1.0, _335._m36);
                        break;
                    } while(false);
                    float3 _13155 = mix(_16232.xyz, mix((_13719.xyz * _335._m30.xyz) + (_335._m33.xyz * ((((((_13742 * _13742) * _13742) * _13742) * _13746) * _13746) + (0.5 * powr(_13742, 64.0)))), _335._m6.xyz, float3(fast::max(_16532, _335._m6.w * _335._m30.w))), float3(_16523));
                    float4 _16245 = _16232;
                    _16245.x = _13155.x;
                    _16245.y = _13155.y;
                    _16245.z = _13155.z;
                    _16542 = _16245;
                }
                else
                {
                    _16542 = mix(float4(_1038._m25, _1038._m25, _1038._m25, _1038._m26), _3872, float4(((1.0 - _13205) * (1.0 - _16523)) * _16530));
                }
                _16541 = _16542;
                break;
            } while(false);
            out.m_3534 = _16541;
        }
        if (_335._m26 == 1)
        {
            float3 _17247;
            do
            {
                int3 _13930 = clamp(int3(floor(((_3540._m0 - _335._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_335._m5._m3.xyz) - int3(1));
                int _13957 = (((((_13930.z * int(_335._m5._m3.y)) + _13930.y) * int(_335._m5._m3.x)) + _13930.x) * 2) + 1;
                if (_1352._m0[_13957] < 3)
                {
                    _17247 = float3(0.0, 0.20000000298023223876953125, 1.0);
                    break;
                }
                else
                {
                    if (_1352._m0[_13957] < 6)
                    {
                        _17247 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                        break;
                    }
                    else
                    {
                        if (_1352._m0[_13957] < 9)
                        {
                            _17247 = float3(1.0, 0.60000002384185791015625, 0.0);
                            break;
                        }
                    }
                }
                _17247 = float3(1.0, 0.100000001490116119384765625, 0.0);
                break;
            } while(false);
            out.m_3534.x = _17247.x;
            out.m_3534.y = _17247.y;
            out.m_3534.z = _17247.z;
        }
        break;
    } while(false);
    return out;
}


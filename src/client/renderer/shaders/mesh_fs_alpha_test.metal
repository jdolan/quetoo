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

struct _323
{
    float4 _m0;
    float4 _m1;
    float4 _m2;
    float4 _m3;
};

struct _328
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

struct _330
{
    int4 _m0;
    float4x4 _m1;
    float4x4 _m2;
    float4x4 _m3;
    float4x4 _m4;
    _323 _m5;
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
    _328 _m29[2];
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

struct _1033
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

struct _1352
{
    int _m0[1];
};

struct _1369
{
    int _m0[1];
};

struct _2862
{
    float4 _m0;
    float4 _m1;
    float2 _m2;
};

struct _2864
{
    int _m0;
    _2862 _m1[1];
};

struct _2894
{
    int _m0;
    _2862 _m1[1];
};

struct _2901
{
    uint4 _m0[4];
    float _m1;
};

constant float _15903 = {};
constant float3 _15912 = {};
constant float4 _15937 = {};
constant float4 _17824 = {};

constant spvUnsafeArray<float2, 16> _2434 = spvUnsafeArray<float2, 16>({ float2(0.2770744860172271728515625, 0.69514548778533935546875), float2(-0.59327852725982666015625, -0.1203283965587615966796875), float2(0.449474990367889404296875, 0.246909797191619873046875), float2(-0.1460638940334320068359375, -0.5679666996002197265625), float2(0.64004981517791748046875, -0.407194793224334716796875), float2(-0.3631913959980010986328125, 0.79357779026031494140625), float2(0.124885700643062591552734375, -0.897523820400238037109375), float2(-0.7720317840576171875, 0.443845808506011962890625), float2(0.88518059253692626953125, 0.1653372943401336669921875), float2(-0.52380120754241943359375, -0.726029574871063232421875), float2(0.3642682135105133056640625, 0.596805393695831298828125), float2(-0.833170115947723388671875, -0.33283460140228271484375), float2(0.552725970745086669921875, -0.698580920696258544921875), float2(-0.24071229994297027587890625, 0.3153156936168670654296875), float2(0.72694051265716552734375, -0.14306400716304779052734375), float2(-0.64446747303009033203125, 0.64446747303009033203125) });

struct main0_out
{
    float4 m_3495 [[color(0)]];
    float m_3451 [[color(1)]];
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
    float m_3440 [[user(locn13)]];
};

fragment main0_out main0(main0_in in [[stage_in]], constant _330& _332 [[buffer(0)]], constant _2901& _2903 [[buffer(1)]], constant _1033& _1035 [[buffer(2)]], const device _2864& _2866 [[buffer(3)]], const device _2894& _2896 [[buffer(4)]], const device _1352& _1354 [[buffer(5)]], const device _1369& _1371 [[buffer(6)]], texture2d_array<float> _1010 [[texture(0)]], depth2d<float> _2167 [[texture(1)]], depth2d<float> _2178 [[texture(2)]], depth2d<float> _2189 [[texture(3)]], depth2d<float> _2200 [[texture(4)]], depth2d<float> _2211 [[texture(5)]], depth2d<float> _2218 [[texture(6)]], texture3d<float> _1428 [[texture(7)]], texture3d<float> _1443 [[texture(8)]], texturecube<float> _905 [[texture(9)]], texture2d<float> _1141 [[texture(10)]], texture2d<float> _1145 [[texture(11)]], depth2d_array<float> _1737 [[texture(12)]], texture2d<float> _1622 [[texture(13)]], sampler _1010Smplr [[sampler(0)]], sampler _2167Smplr [[sampler(1)]], sampler _2178Smplr [[sampler(2)]], sampler _2189Smplr [[sampler(3)]], sampler _2200Smplr [[sampler(4)]], sampler _2211Smplr [[sampler(5)]], sampler _2218Smplr [[sampler(6)]], sampler _1428Smplr [[sampler(7)]], sampler _1443Smplr [[sampler(8)]], sampler _905Smplr [[sampler(9)]], sampler _1141Smplr [[sampler(10)]], sampler _1145Smplr [[sampler(11)]], sampler _1737Smplr [[sampler(12)]], sampler _1622Smplr [[sampler(13)]], float4 gl_FragCoord [[position]])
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
        out.m_3451 = gl_FragCoord.z;
        bool _3458 = _2903._m1 > 0.0;
        bool _3468;
        if (_3458)
        {
            _3468 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy, float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) < _2903._m1;
        }
        else
        {
            _3468 = _3458;
        }
        if (_3468)
        {
            discard_fragment();
        }
        bool _3474 = _2903._m1 < 0.0;
        bool _3485;
        if (_3474)
        {
            _3485 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy, float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) >= (1.0 + _2903._m1);
        }
        else
        {
            _3485 = _3474;
        }
        if (_3485)
        {
            discard_fragment();
        }
        if (_332._m25 != 0)
        {
            out.m_3495 = float4(1.0);
            break;
        }
        float3 _3506 = fast::normalize(-_3501._m2);
        float _3511 = length(_3501._m2);
        bool _3521 = _1035._m13 == 0;
        if (_3521)
        {
            float3 _3977 = float3(_3501._m6, 0.0);
            float4 _3978 = _1010.sample(_1010Smplr, _3977.xy, uint(rint(_3977.z)));
            if ((_1035._m7 & 1024) == 1024)
            {
                if (_3978.w < _1035._m8)
                {
                    discard_fragment();
                }
            }
            float4 _16673;
            do
            {
                if (int3(_1010.get_width(), _1010.get_height(), _1010.get_array_size()).z < 4)
                {
                    _16673 = float4(0.0);
                    break;
                }
                float3 _3995 = float3(_3501._m6, 3.0);
                _16673 = _1010.sample(_1010Smplr, _3995.xy, uint(rint(_3995.z)));
                break;
            } while(false);
            float3 _3556 = _3978.xyz * (1.0 - _16673.w);
            _3978.x = _3556.x;
            _3978.y = _3556.y;
            _3978.z = _3556.z;
            float3 _3576 = _3978.xyz + ((_1035._m32[0] * _16673.x).xyz * _16673.w);
            float4 _15283 = _3978;
            _15283.x = _3576.x;
            _15283.y = _3576.y;
            _15283.z = _3576.z;
            float3 _3595 = _15283.xyz + ((_1035._m32[1] * _16673.y).xyz * _16673.w);
            float4 _15291 = _15283;
            _15291.x = _3595.x;
            _15291.y = _3595.y;
            _15291.z = _3595.z;
            float3 _3614 = _15291.xyz + ((_1035._m32[2] * _16673.z).xyz * _16673.w);
            float4 _15299 = _15291;
            _15299.x = _3614.x;
            _15299.y = _3614.y;
            _15299.z = _3614.z;
            float4 _16678;
            if (_332._m26 == 2)
            {
                float3 _16676;
                do
                {
                    int3 _4058 = clamp(int3(floor(((_3501._m0 - _332._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_332._m5._m3.xyz) - int3(1));
                    int _4085 = (((((_4058.z * int(_332._m5._m3.y)) + _4058.y) * int(_332._m5._m3.x)) + _4058.x) * 2) + 1;
                    if (_1354._m0[_4085] < 3)
                    {
                        _16676 = float3(0.0, 0.20000000298023223876953125, 1.0);
                        break;
                    }
                    else
                    {
                        if (_1354._m0[_4085] < 6)
                        {
                            _16676 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                            break;
                        }
                        else
                        {
                            if (_1354._m0[_4085] < 9)
                            {
                                _16676 = float3(1.0, 0.60000002384185791015625, 0.0);
                                break;
                            }
                        }
                    }
                    _16676 = float3(1.0, 0.100000001490116119384765625, 0.0);
                    break;
                } while(false);
                float3 _4007 = _16676 * (0.5 + dot(_15299.xyz, float3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625)));
                float4 _15308 = _15299;
                _15308.x = _4007.x;
                _15308.y = _4007.y;
                _15308.z = _4007.z;
                _16678 = _15308;
            }
            else
            {
                _16678 = _15299;
            }
            out.m_3495 = _16678 * _3501._m8;
            float _4122 = fast::clamp((_3511 - _332._m17) * 0.0078125, 0.0, 1.0);
            float3 _16810;
            float3 _16811;
            float3 _16816;
            float4 _16831;
            float3 _16835;
            if (_4122 < 1.0)
            {
                float4 _16738;
                float3 _16739;
                if ((_1035._m13 & 131072) == 131072)
                {
                    _16739 = fast::normalize(_3501._m3);
                    _16738 = float4(_16678.xyz, powr(1.0 + _1035._m10, 4.0));
                }
                else
                {
                    float3 _4254 = float3(_3501._m6, 1.0);
                    float3 _4265 = float3(_1035._m9, _1035._m9, 1.0);
                    float3 _4288 = float3(_3501._m6, 2.0);
                    float4 _4289 = _1010.sample(_1010Smplr, _4288.xy, uint(rint(_4288.z)));
                    float2 _4310;
                    _4310.x = _1010.calculate_clamped_lod(_1010Smplr, _3501._m6);
                    _4310.y = _1010.calculate_unclamped_lod(_1010Smplr, _3501._m6);
                    float _4332 = powr(1.0 + (_1035._m10 * _4289.w), 4.0);
                    _16739 = fast::normalize(float3x3(_3501._m4, _3501._m5, _3501._m3) * (((_1010.sample(_1010Smplr, _4254.xy, uint(rint(_4254.z))).xyz * 2.0) - float3(1.0)) * _4265));
                    _16738 = float4(_4289.xyz, _4332 * fast::min(1.0 / (1.0 + (_4332 * ((1.0 / fast::clamp(length(((_1010.sample(_1010Smplr, _4254.xy, uint(rint(_4254.z)), level(0.0)).xyz * 2.0) - float3(1.0)) * _4265), 0.0, 1.0)) - 1.0))), 1.0 / (1.0 + (_4332 * ((1.0 / fast::clamp(length(((_1010.sample(_1010Smplr, _4254.xy, uint(rint(_4254.z)), level(fast::max(1.0, _4310.x))).xyz * 2.0) - float3(1.0)) * _4265), 0.0, 1.0)) - 1.0)))));
                }
                float3 _4388 = powr(fast::max(_16738.xyz, float3(0.0)), float3(2.2000000476837158203125));
                float _4241 = _4388.x;
                float4 _15315 = _16738;
                _15315.x = _4241;
                float _4243 = _4388.y;
                _15315.y = _4243;
                float _4245 = _4388.z;
                _15315.z = _4245;
                float _4396 = fract(sin(dot(_3501._m0, float3(12.98980045318603515625, 78.233001708984375, 45.16400146484375))) * 43758.546875) * 6.28318500518798828125;
                float _4134 = sin(_4396);
                float _4136 = cos(_4396);
                float3 _4511 = fast::normalize(_3501._m1);
                float _4532 = 0.5 * _4511.z;
                float4 _4570 = _1443.sample(_1443Smplr, _3501._m7);
                float4 _4577 = _1443.sample(_1443Smplr, _3501._m7);
                float _4542 = fast::max(0.25, _4570.y) * (1.0 - (_4577.x * _332._m16));
                float3 _16741;
                _16741 = float3(0.0);
                for (int _16740 = 0; _16740 < _332._m27; )
                {
                    float3 _4630 = (_332._m29[_16740]._m1.xyz * _332._m29[_16740]._m1.w) * _332._m13;
                    _16741 += (powr(fast::max(mix(float3(dot(_4630, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _4630, float3(_332._m14)), float3(0.0)), float3(2.2000000476837158203125)) * fast::max(_332._m29[_16740]._m0.z, 0.0));
                    _16740++;
                    continue;
                }
                float3 _4565 = (powr(fast::max((powr(float3(2.0) + _905.sample(_905Smplr, _4511, level(6.0)).xyz, float3(2.0)) * float3(_332._m12)) * _4542, float3(0.0)), float3(2.2000000476837158203125)) * mix(0.5, 1.0, 0.5 + _4532)) + (((_16741 * float3(0.1500000059604644775390625, 0.1599999964237213134765625, 0.0900000035762786865234375)) * powr(fast::max(float3(_4542), float3(0.0)), float3(2.2000000476837158203125))) * (0.5 - _4532));
                float3 _16753;
                float3 _16756;
                if (_332._m23 == 0)
                {
                    int3 _4671 = clamp(int3(floor(((_3501._m0 - _332._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_332._m5._m3.xyz) - int3(1));
                    int _4692 = ((((_4671.z * int(_332._m5._m3.y)) + _4671.y) * int(_332._m5._m3.x)) + _4671.x) * 2;
                    int _4698 = _4692 + 1;
                    float3 _16754;
                    float3 _16757;
                    _16757 = float3(0.0);
                    _16754 = float3(0.0);
                    float3 _17364;
                    float3 _17365;
                    for (int _16742 = 0; _16742 < _1354._m0[_4698]; _16757 = _17365, _16754 = _17364, _16742++)
                    {
                        int _4441 = _1354._m0[_4692] + _16742;
                        do
                        {
                            float3 _4736 = _2866._m1[_1371._m0[_4441]]._m0.xyz - _3501._m0;
                            float _4745 = fast::clamp(1.0 - (length(_4736) / _2866._m1[_1371._m0[_4441]]._m0.w), 0.0, 1.0);
                            if (_4745 <= 0.0)
                            {
                                _17365 = _16757;
                                _17364 = _16754;
                                break;
                            }
                            float3 _4759 = fast::normalize(_332._m2 * float4(_4736, 0.0)).xyz;
                            float _4774 = dot(_4759, _16739);
                            float _17212;
                            if ((((_1035._m7 & 112) != int(0u)) || ((_1035._m7 & 8) != int(0u))) || (_1035._m13 != 0))
                            {
                                _17212 = abs(_4774);
                            }
                            else
                            {
                                _17212 = fast::max(0.0, _4774);
                            }
                            if ((_4745 * _17212) <= 0.0)
                            {
                                _17365 = _16757;
                                _17364 = _16754;
                                break;
                            }
                            float3 _4847 = (_2866._m1[_1371._m0[_4441]]._m1.xyz * _2866._m1[_1371._m0[_4441]]._m1.w) * _332._m13;
                            float3 _4860 = powr(fast::max(mix(float3(dot(_4847, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _4847, float3(_332._m14)) * _4745, float3(0.0)), float3(2.2000000476837158203125));
                            float _17270;
                            do
                            {
                                if (_2866._m1[_1371._m0[_4441]]._m2.x < 0.0)
                                {
                                    _17270 = 1.0;
                                    break;
                                }
                                float2 _4923 = float2(int2(_2167.get_width(), _2167.get_height()));
                                float2 _4930 = _2866._m1[_1371._m0[_4441]]._m2 / _4923;
                                float3 _4940 = _3501._m0 - _2866._m1[_1371._m0[_4441]]._m0.xyz;
                                float _4952 = ((_2866._m1[_1371._m0[_4441]]._m0.w * 3.0) * (length(_4940) / _2866._m1[_1371._m0[_4441]]._m0.w)) * 0.004999999888241291046142578125;
                                float3 _4974 = (_3501._m0 + ((_3501._m1 * _4952) * (1.0 - fast::max(dot(_3501._m1, fast::normalize(-_4940)), 0.0)))) - _2866._m1[_1371._m0[_4441]]._m0.xyz;
                                float _4980 = length(_4974) / _2866._m1[_1371._m0[_4441]]._m0.w;
                                float3 _5111 = abs(_4974);
                                float _5113 = _5111.x;
                                float _5115 = _5111.y;
                                bool _5116 = _5113 >= _5115;
                                bool _5124;
                                if (_5116)
                                {
                                    _5124 = _5113 >= _5111.z;
                                }
                                else
                                {
                                    _5124 = _5116;
                                }
                                int _17215;
                                if (_5124)
                                {
                                    _17215 = (_4974.x > 0.0) ? 0 : 1;
                                }
                                else
                                {
                                    bool _5150 = _5115 >= _5113;
                                    bool _5158;
                                    if (_5150)
                                    {
                                        _5158 = _5115 >= _5111.z;
                                    }
                                    else
                                    {
                                        _5158 = _5150;
                                    }
                                    int _17217;
                                    if (_5158)
                                    {
                                        _17217 = (_4974.y > 0.0) ? 2 : 3;
                                    }
                                    else
                                    {
                                        _17217 = (_4974.z > 0.0) ? 4 : 5;
                                    }
                                    _17215 = _17217;
                                }
                                float3 _17220;
                                float3 _17225;
                                if (_17215 == 0)
                                {
                                    _17225 = float3(0.0, -1.0, 0.0);
                                    _17220 = float3(0.0, 0.0, -1.0);
                                }
                                else
                                {
                                    float3 _17221;
                                    float3 _17226;
                                    if (_17215 == 1)
                                    {
                                        _17226 = float3(0.0, -1.0, 0.0);
                                        _17221 = float3(0.0, 0.0, 1.0);
                                    }
                                    else
                                    {
                                        float3 _17222;
                                        float3 _17227;
                                        if (_17215 == 2)
                                        {
                                            _17227 = float3(0.0, 0.0, 1.0);
                                            _17222 = float3(1.0, 0.0, 0.0);
                                        }
                                        else
                                        {
                                            bool _5222 = _17215 == 3;
                                            float3 _17223;
                                            if (_5222)
                                            {
                                                _17223 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                _17223 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_17215 == 4));
                                            }
                                            _17227 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_5222));
                                            _17222 = _17223;
                                        }
                                        _17226 = _17227;
                                        _17221 = _17222;
                                    }
                                    _17225 = _17226;
                                    _17220 = _17221;
                                }
                                float2 _4992 = float2(0.5) / _4923;
                                float2 _4995 = _4930 + _4992;
                                float2 _5001 = (_4930 + float2(0.03125)) - _4992;
                                float _5008 = _4745 * fast::clamp(1.0 - (_3511 * 0.00048828125), 0.0, 1.0);
                                int _17230;
                                if (_5008 > 0.300000011920928955078125)
                                {
                                    _17230 = 1;
                                }
                                else
                                {
                                    _17230 = (_5008 > 0.100000001490116119384765625) ? 2 : 4;
                                }
                                int _5021 = max(1, (_332._m18 / _17230));
                                float _17232;
                                _17232 = 0.0;
                                float _5095;
                                for (int _17231 = 0; _17231 < _5021; _17232 = _5095, _17231++)
                                {
                                    float3 _5067 = _4974 + (((_17220 * ((_4136 * _2434[_17231].x) - (_4134 * _2434[_17231].y))) - (_17225 * ((_4134 * _2434[_17231].x) + (_4136 * _2434[_17231].y)))) * _4952);
                                    float3 _5239 = abs(_5067);
                                    float _5241 = _5239.x;
                                    float _5243 = _5239.y;
                                    bool _5244 = _5241 >= _5243;
                                    bool _5252;
                                    if (_5244)
                                    {
                                        _5252 = _5241 >= _5239.z;
                                    }
                                    else
                                    {
                                        _5252 = _5244;
                                    }
                                    float _17233;
                                    float _17238;
                                    float _17243;
                                    int _17248;
                                    if (_5252)
                                    {
                                        bool _5258 = _5067.x > 0.0;
                                        float _17234;
                                        if (_5258)
                                        {
                                            _17234 = -_5067.z;
                                        }
                                        else
                                        {
                                            _17234 = _5067.z;
                                        }
                                        _17248 = _5258 ? 0 : 1;
                                        _17243 = _5241;
                                        _17238 = -_5067.y;
                                        _17233 = _17234;
                                    }
                                    else
                                    {
                                        bool _5278 = _5243 >= _5241;
                                        bool _5286;
                                        if (_5278)
                                        {
                                            _5286 = _5243 >= _5239.z;
                                        }
                                        else
                                        {
                                            _5286 = _5278;
                                        }
                                        float _17235;
                                        float _17240;
                                        float _17245;
                                        int _17250;
                                        if (_5286)
                                        {
                                            bool _5292 = _5067.y > 0.0;
                                            float _17241;
                                            if (_5292)
                                            {
                                                _17241 = _5067.z;
                                            }
                                            else
                                            {
                                                _17241 = -_5067.z;
                                            }
                                            _17250 = _5292 ? 2 : 3;
                                            _17245 = _5243;
                                            _17240 = _17241;
                                            _17235 = _5067.x;
                                        }
                                        else
                                        {
                                            bool _5310 = _5067.z > 0.0;
                                            float _17237;
                                            if (_5310)
                                            {
                                                _17237 = _5067.x;
                                            }
                                            else
                                            {
                                                _17237 = -_5067.x;
                                            }
                                            _17250 = _5310 ? 4 : 5;
                                            _17245 = _5239.z;
                                            _17240 = -_5067.y;
                                            _17235 = _17237;
                                        }
                                        _17248 = _17250;
                                        _17243 = _17245;
                                        _17238 = _17240;
                                        _17233 = _17235;
                                    }
                                    float2 _5335 = (float2(_17233, _17238) / float2(2.0 * _17243)) + float2(0.5);
                                    _5335.y = 1.0 - _5335.y;
                                    float3 _5091 = float3(fast::clamp(_4930 + (_5335 * float2(0.03125)), _4995, _5001), _4980);
                                    float _17253;
                                    do
                                    {
                                        if (_17248 == 0)
                                        {
                                            _17253 = _2167.sample_compare(_2167Smplr, _5091.xy, _4980);
                                            break;
                                        }
                                        else
                                        {
                                            if (_17248 == 1)
                                            {
                                                _17253 = _2178.sample_compare(_2178Smplr, _5091.xy, _4980);
                                                break;
                                            }
                                            else
                                            {
                                                if (_17248 == 2)
                                                {
                                                    _17253 = _2189.sample_compare(_2189Smplr, _5091.xy, _4980);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_17248 == 3)
                                                    {
                                                        _17253 = _2200.sample_compare(_2200Smplr, _5091.xy, _4980);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_17248 == 4)
                                                        {
                                                            _17253 = _2211.sample_compare(_2211Smplr, _5091.xy, _4980);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            _17253 = _2218.sample_compare(_2218Smplr, _5091.xy, _4980);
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
                                    _5095 = _17232 + _17253;
                                }
                                _17270 = _17232 / float(_5021);
                                break;
                            } while(false);
                            if (_17270 <= 0.0)
                            {
                                _17365 = _16757;
                                _17364 = _16754;
                                break;
                            }
                            float3 _5406 = fast::normalize(_4759 + _3506);
                            float _5417 = 1.0 - fast::clamp(dot(_5406, _3506), 0.0, 1.0);
                            float _5420 = _5417 * _5417;
                            _17365 = _16757 + ((_4860 * _17212) * _17270);
                            _17364 = _16754 + (((_4860 * _17270) * (_15315.xyz + (fast::max(float3(0.0), float3(fast::clamp(50.0 * fast::max(_4241, fast::max(_4243, _4245)), 0.0, 1.0)) - _15315.xyz) * ((_5420 * _5420) * _5417)))) * ((((_16738.w + 8.0) * 0.125) * powr(fast::max(0.0, dot(_5406, _16739)), _16738.w)) * _17212));
                            break;
                        } while(false);
                    }
                    _16756 = _16757;
                    _16753 = _16754;
                }
                else
                {
                    _16756 = float3(0.0);
                    _16753 = float3(0.0);
                }
                float3 _16752;
                float3 _16755;
                _16755 = _16756;
                _16752 = _16753;
                spvUnsafeArray<uint4, 4> _4409;
                float3 _17557;
                float3 _17558;
                for (int _16743 = 0; _16743 < _2896._m0; _16755 = _17558, _16752 = _17557, _16743++)
                {
                    _4409[0] = _2903._m0[0u];
                    _4409[1] = _2903._m0[1u];
                    _4409[2] = _2903._m0[2u];
                    _4409[3] = _2903._m0[3u];
                    if ((_4409[_16743 >> 7][(_16743 >> 5) & 3] & (1u << uint(_16743 & 31))) != 0u)
                    {
                        float3 _17184;
                        float3 _17185;
                        do
                        {
                            float3 _5505 = _2896._m1[_16743]._m0.xyz - _3501._m0;
                            float _5514 = fast::clamp(1.0 - (length(_5505) / _2896._m1[_16743]._m0.w), 0.0, 1.0);
                            if (_5514 <= 0.0)
                            {
                                _17185 = _16755;
                                _17184 = _16752;
                                break;
                            }
                            float3 _5528 = fast::normalize(_332._m2 * float4(_5505, 0.0)).xyz;
                            float _5543 = dot(_5528, _16739);
                            float _17032;
                            if ((((_1035._m7 & 112) != int(0u)) || ((_1035._m7 & 8) != int(0u))) || (_1035._m13 != 0))
                            {
                                _17032 = abs(_5543);
                            }
                            else
                            {
                                _17032 = fast::max(0.0, _5543);
                            }
                            if ((_5514 * _17032) <= 0.0)
                            {
                                _17185 = _16755;
                                _17184 = _16752;
                                break;
                            }
                            float3 _5616 = (_2896._m1[_16743]._m1.xyz * _2896._m1[_16743]._m1.w) * _332._m13;
                            float3 _5629 = powr(fast::max(mix(float3(dot(_5616, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _5616, float3(_332._m14)) * _5514, float3(0.0)), float3(2.2000000476837158203125));
                            float _17090;
                            do
                            {
                                if (_2896._m1[_16743]._m2.x < 0.0)
                                {
                                    _17090 = 1.0;
                                    break;
                                }
                                float2 _5692 = float2(int2(_2167.get_width(), _2167.get_height()));
                                float2 _5699 = _2896._m1[_16743]._m2 / _5692;
                                float3 _5709 = _3501._m0 - _2896._m1[_16743]._m0.xyz;
                                float _5721 = ((_2896._m1[_16743]._m0.w * 3.0) * (length(_5709) / _2896._m1[_16743]._m0.w)) * 0.004999999888241291046142578125;
                                float3 _5743 = (_3501._m0 + ((_3501._m1 * _5721) * (1.0 - fast::max(dot(_3501._m1, fast::normalize(-_5709)), 0.0)))) - _2896._m1[_16743]._m0.xyz;
                                float _5749 = length(_5743) / _2896._m1[_16743]._m0.w;
                                float3 _5880 = abs(_5743);
                                float _5882 = _5880.x;
                                float _5884 = _5880.y;
                                bool _5885 = _5882 >= _5884;
                                bool _5893;
                                if (_5885)
                                {
                                    _5893 = _5882 >= _5880.z;
                                }
                                else
                                {
                                    _5893 = _5885;
                                }
                                int _17035;
                                if (_5893)
                                {
                                    _17035 = (_5743.x > 0.0) ? 0 : 1;
                                }
                                else
                                {
                                    bool _5919 = _5884 >= _5882;
                                    bool _5927;
                                    if (_5919)
                                    {
                                        _5927 = _5884 >= _5880.z;
                                    }
                                    else
                                    {
                                        _5927 = _5919;
                                    }
                                    int _17037;
                                    if (_5927)
                                    {
                                        _17037 = (_5743.y > 0.0) ? 2 : 3;
                                    }
                                    else
                                    {
                                        _17037 = (_5743.z > 0.0) ? 4 : 5;
                                    }
                                    _17035 = _17037;
                                }
                                float3 _17040;
                                float3 _17045;
                                if (_17035 == 0)
                                {
                                    _17045 = float3(0.0, -1.0, 0.0);
                                    _17040 = float3(0.0, 0.0, -1.0);
                                }
                                else
                                {
                                    float3 _17041;
                                    float3 _17046;
                                    if (_17035 == 1)
                                    {
                                        _17046 = float3(0.0, -1.0, 0.0);
                                        _17041 = float3(0.0, 0.0, 1.0);
                                    }
                                    else
                                    {
                                        float3 _17042;
                                        float3 _17047;
                                        if (_17035 == 2)
                                        {
                                            _17047 = float3(0.0, 0.0, 1.0);
                                            _17042 = float3(1.0, 0.0, 0.0);
                                        }
                                        else
                                        {
                                            bool _5991 = _17035 == 3;
                                            float3 _17043;
                                            if (_5991)
                                            {
                                                _17043 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                _17043 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_17035 == 4));
                                            }
                                            _17047 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_5991));
                                            _17042 = _17043;
                                        }
                                        _17046 = _17047;
                                        _17041 = _17042;
                                    }
                                    _17045 = _17046;
                                    _17040 = _17041;
                                }
                                float2 _5761 = float2(0.5) / _5692;
                                float2 _5764 = _5699 + _5761;
                                float2 _5770 = (_5699 + float2(0.03125)) - _5761;
                                float _5777 = _5514 * fast::clamp(1.0 - (_3511 * 0.00048828125), 0.0, 1.0);
                                int _17050;
                                if (_5777 > 0.300000011920928955078125)
                                {
                                    _17050 = 1;
                                }
                                else
                                {
                                    _17050 = (_5777 > 0.100000001490116119384765625) ? 2 : 4;
                                }
                                int _5790 = max(1, (_332._m18 / _17050));
                                float _17052;
                                _17052 = 0.0;
                                float _5864;
                                for (int _17051 = 0; _17051 < _5790; _17052 = _5864, _17051++)
                                {
                                    float3 _5836 = _5743 + (((_17040 * ((_4136 * _2434[_17051].x) - (_4134 * _2434[_17051].y))) - (_17045 * ((_4134 * _2434[_17051].x) + (_4136 * _2434[_17051].y)))) * _5721);
                                    float3 _6008 = abs(_5836);
                                    float _6010 = _6008.x;
                                    float _6012 = _6008.y;
                                    bool _6013 = _6010 >= _6012;
                                    bool _6021;
                                    if (_6013)
                                    {
                                        _6021 = _6010 >= _6008.z;
                                    }
                                    else
                                    {
                                        _6021 = _6013;
                                    }
                                    float _17053;
                                    float _17058;
                                    float _17063;
                                    int _17068;
                                    if (_6021)
                                    {
                                        bool _6027 = _5836.x > 0.0;
                                        float _17054;
                                        if (_6027)
                                        {
                                            _17054 = -_5836.z;
                                        }
                                        else
                                        {
                                            _17054 = _5836.z;
                                        }
                                        _17068 = _6027 ? 0 : 1;
                                        _17063 = _6010;
                                        _17058 = -_5836.y;
                                        _17053 = _17054;
                                    }
                                    else
                                    {
                                        bool _6047 = _6012 >= _6010;
                                        bool _6055;
                                        if (_6047)
                                        {
                                            _6055 = _6012 >= _6008.z;
                                        }
                                        else
                                        {
                                            _6055 = _6047;
                                        }
                                        float _17055;
                                        float _17060;
                                        float _17065;
                                        int _17070;
                                        if (_6055)
                                        {
                                            bool _6061 = _5836.y > 0.0;
                                            float _17061;
                                            if (_6061)
                                            {
                                                _17061 = _5836.z;
                                            }
                                            else
                                            {
                                                _17061 = -_5836.z;
                                            }
                                            _17070 = _6061 ? 2 : 3;
                                            _17065 = _6012;
                                            _17060 = _17061;
                                            _17055 = _5836.x;
                                        }
                                        else
                                        {
                                            bool _6079 = _5836.z > 0.0;
                                            float _17057;
                                            if (_6079)
                                            {
                                                _17057 = _5836.x;
                                            }
                                            else
                                            {
                                                _17057 = -_5836.x;
                                            }
                                            _17070 = _6079 ? 4 : 5;
                                            _17065 = _6008.z;
                                            _17060 = -_5836.y;
                                            _17055 = _17057;
                                        }
                                        _17068 = _17070;
                                        _17063 = _17065;
                                        _17058 = _17060;
                                        _17053 = _17055;
                                    }
                                    float2 _6104 = (float2(_17053, _17058) / float2(2.0 * _17063)) + float2(0.5);
                                    _6104.y = 1.0 - _6104.y;
                                    float3 _5860 = float3(fast::clamp(_5699 + (_6104 * float2(0.03125)), _5764, _5770), _5749);
                                    float _17073;
                                    do
                                    {
                                        if (_17068 == 0)
                                        {
                                            _17073 = _2167.sample_compare(_2167Smplr, _5860.xy, _5749);
                                            break;
                                        }
                                        else
                                        {
                                            if (_17068 == 1)
                                            {
                                                _17073 = _2178.sample_compare(_2178Smplr, _5860.xy, _5749);
                                                break;
                                            }
                                            else
                                            {
                                                if (_17068 == 2)
                                                {
                                                    _17073 = _2189.sample_compare(_2189Smplr, _5860.xy, _5749);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_17068 == 3)
                                                    {
                                                        _17073 = _2200.sample_compare(_2200Smplr, _5860.xy, _5749);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_17068 == 4)
                                                        {
                                                            _17073 = _2211.sample_compare(_2211Smplr, _5860.xy, _5749);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            _17073 = _2218.sample_compare(_2218Smplr, _5860.xy, _5749);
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
                                    _5864 = _17052 + _17073;
                                }
                                _17090 = _17052 / float(_5790);
                                break;
                            } while(false);
                            if (_17090 <= 0.0)
                            {
                                _17185 = _16755;
                                _17184 = _16752;
                                break;
                            }
                            float3 _6175 = fast::normalize(_5528 + _3506);
                            float _6186 = 1.0 - fast::clamp(dot(_6175, _3506), 0.0, 1.0);
                            float _6189 = _6186 * _6186;
                            _17185 = _16755 + ((_5629 * _17032) * _17090);
                            _17184 = _16752 + (((_5629 * _17090) * (_15315.xyz + (fast::max(float3(0.0), float3(fast::clamp(50.0 * fast::max(_4241, fast::max(_4243, _4245)), 0.0, 1.0)) - _15315.xyz) * ((_6189 * _6189) * _6186)))) * ((((_16738.w + 8.0) * 0.125) * powr(fast::max(0.0, dot(_6175, _16739)), _16738.w)) * _17032));
                            break;
                        } while(false);
                        _17558 = _17185;
                        _17557 = _17184;
                    }
                    else
                    {
                        _17558 = _16755;
                        _17557 = _16752;
                    }
                }
                float3 _16806;
                do
                {
                    float4 _6323 = _1428.sample(_1428Smplr, _3501._m7);
                    float3 _6331 = ((_6323.xyz * 2.0) - float3(1.0)) * _332._m15;
                    float _6249 = length(_6331);
                    if (_6249 == 0.0)
                    {
                        _16806 = _16755;
                        break;
                    }
                    float _6275 = _6249 * ((dot(_3501._m3, fast::normalize(float3x3(_332._m2[0].xyz, _332._m2[1].xyz, _332._m2[2].xyz) * _6331)) < (-0.25)) ? 0.25 : 1.0);
                    if (_6275 == 0.0)
                    {
                        _16806 = _16755;
                        break;
                    }
                    float3 _6291 = (_3501._m0 * 0.0500000007450580596923828125) + float3(float(_332._m11) * 0.0005000000237487256526947021484375);
                    float3 _6346 = floor(_6291);
                    float3 _6349 = _6291 - _6346;
                    float3 _6357 = (_6349 * _6349) * (float3(3.0) - (_6349 * 2.0));
                    float3 _6431 = fract(_6346 * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6440 = _6431 + float3(dot(_6431, _6431.yxz + float3(19.1900005340576171875)));
                    float _6442 = _6440.x;
                    float _6444 = _6440.y;
                    float _6447 = _6440.z;
                    float3 _6474 = fract((_6346 + float3(1.0, 0.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6483 = _6474 + float3(dot(_6474, _6474.yxz + float3(19.1900005340576171875)));
                    float _6485 = _6483.x;
                    float _6487 = _6483.y;
                    float _6490 = _6483.z;
                    float _6371 = _6357.x;
                    float3 _6517 = fract((_6346 + float3(0.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6526 = _6517 + float3(dot(_6517, _6517.yxz + float3(19.1900005340576171875)));
                    float _6528 = _6526.x;
                    float _6530 = _6526.y;
                    float _6533 = _6526.z;
                    float3 _6560 = fract((_6346 + float3(1.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6569 = _6560 + float3(dot(_6560, _6560.yxz + float3(19.1900005340576171875)));
                    float _6571 = _6569.x;
                    float _6573 = _6569.y;
                    float _6576 = _6569.z;
                    float _6389 = _6357.z;
                    float3 _6603 = fract((_6346 + float3(0.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6612 = _6603 + float3(dot(_6603, _6603.yxz + float3(19.1900005340576171875)));
                    float _6614 = _6612.x;
                    float _6616 = _6612.y;
                    float _6619 = _6612.z;
                    float3 _6646 = fract((_6346 + float3(1.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6655 = _6646 + float3(dot(_6646, _6646.yxz + float3(19.1900005340576171875)));
                    float _6657 = _6655.x;
                    float _6659 = _6655.y;
                    float _6662 = _6655.z;
                    float3 _6689 = fract((_6346 + float3(0.0, 1.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6698 = _6689 + float3(dot(_6689, _6689.yxz + float3(19.1900005340576171875)));
                    float _6700 = _6698.x;
                    float _6702 = _6698.y;
                    float _6705 = _6698.z;
                    float3 _6732 = fract((_6346 + float3(1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6741 = _6732 + float3(dot(_6732, _6732.yxz + float3(19.1900005340576171875)));
                    float _6743 = _6741.x;
                    float _6745 = _6741.y;
                    float _6748 = _6741.z;
                    float _6426 = mix(mix(mix(dot(_6349, float3(-1.0) + (fract(float3((_6442 + _6444) * _6447, (_6442 + _6447) * _6444, (_6444 + _6447) * _6442)) * 2.0)), dot(_6349 - float3(1.0, 0.0, 0.0), float3(-1.0) + (fract(float3((_6485 + _6487) * _6490, (_6485 + _6490) * _6487, (_6487 + _6490) * _6485)) * 2.0)), _6371), mix(dot(_6349 - float3(0.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_6528 + _6530) * _6533, (_6528 + _6533) * _6530, (_6530 + _6533) * _6528)) * 2.0)), dot(_6349 - float3(1.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_6571 + _6573) * _6576, (_6571 + _6576) * _6573, (_6573 + _6576) * _6571)) * 2.0)), _6371), _6389), mix(mix(dot(_6349 - float3(0.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_6614 + _6616) * _6619, (_6614 + _6619) * _6616, (_6616 + _6619) * _6614)) * 2.0)), dot(_6349 - float3(1.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_6657 + _6659) * _6662, (_6657 + _6662) * _6659, (_6659 + _6662) * _6657)) * 2.0)), _6371), mix(dot(_6349 - float3(0.0, 1.0, 1.0), float3(-1.0) + (fract(float3((_6700 + _6702) * _6705, (_6700 + _6705) * _6702, (_6702 + _6705) * _6700)) * 2.0)), dot(_6349 - float3(1.0), float3(-1.0) + (fract(float3((_6743 + _6745) * _6748, (_6743 + _6748) * _6745, (_6745 + _6748) * _6743)) * 2.0)), _6371), _6389), _6357.y);
                    _16806 = _16755 + fast::max(float3(0.0), ((_4565 + _16755) * _6275) * fast::clamp(powr(1.019999980926513671875 - abs(_6426), 5.0), 0.0, 1.0));
                    break;
                } while(false);
                bool _6794 = (_1035._m7 & 112) != int(0u);
                bool _6798 = (_1035._m7 & 8) != int(0u);
                bool _6801 = _1035._m13 != 0;
                float3 _16808;
                float3 _16809;
                _16809 = _16806;
                _16808 = _16752;
                float3 _17571;
                float3 _17572;
                float _17717;
                float _16947;
                for (int _16807 = 0; _16807 < _332._m27; _16947 = _17717, _16809 = _17572, _16808 = _17571, _16807++)
                {
                    float3 _6821 = fast::normalize(_332._m2 * float4(_332._m29[_16807]._m0.xyz, 0.0)).xyz;
                    float _6825 = dot(_6821, _16739);
                    float _16915;
                    if ((_6794 || _6798) || _6801)
                    {
                        _16915 = abs(_6825);
                    }
                    else
                    {
                        _16915 = fast::max(0.0, _6825);
                    }
                    if (_16915 <= 0.0)
                    {
                        _17717 = _16947;
                        _17572 = _16809;
                        _17571 = _16808;
                        continue;
                    }
                    float _16961;
                    if (_332._m29[_16807]._m5 > 0.0)
                    {
                        float _6941 = mix(1.0, _1622.sample(_1622Smplr, (((_3501._m0.xy + (_332._m41.xy * (_332._m41.z - _3501._m0.z))) - _332._m40.xy) * _332._m40.zw), level(0.0)).x, _332._m29[_16807]._m5 * fast::clamp(1.0 - ((_3501._m0.z - _332._m41.z) * _332._m41.w), 0.0, 1.0));
                        if (_6941 <= 0.0)
                        {
                            _17717 = _16947;
                            _17572 = _16809;
                            _17571 = _16808;
                            continue;
                        }
                        _16961 = _6941;
                    }
                    else
                    {
                        _16961 = 1.0;
                    }
                    float _16942;
                    do
                    {
                        if (_332._m29[_16807]._m3 == 0)
                        {
                            _16942 = 1.0;
                            break;
                        }
                        float2 _6993 = float2(1.0) / float2(int3(_1737.get_width(), _1737.get_height(), _1737.get_array_size()).xy);
                        bool _16934;
                        float _16943;
                        int _16918 = 0;
                        for (;;)
                        {
                            if (_16918 < _332._m29[_16807]._m3)
                            {
                                int _7076 = _16918 / 4;
                                int _7078 = spvSMod(_16918, 4);
                                float4 _7094 = _332._m29[_16807]._m7[_16918] * float4(_3501._m0 + (_4511 * _332._m29[_16807]._m2[_7076][_7078]), 1.0);
                                float _7097 = _7094.x * 0.5;
                                float _7098 = _7097 + 0.5;
                                float _7101 = _7094.y * 0.5;
                                float _7102 = 0.5 - _7101;
                                float _7104 = _7094.z;
                                float3 _7105 = float3(_7098, _7102, _7104);
                                float _7121 = _6993.x * 2.0;
                                float _7122 = fast::min(fast::min(_7098, _7102), fast::min(0.5 - _7097, _7101 + 0.5)) - _7121;
                                if ((isunordered(_7122, 0.0) || _7122 < 0.0))
                                {
                                    _16918++;
                                    continue;
                                }
                                float _7170 = float(_332._m29[_16807]._m4 + _16918);
                                int _16919;
                                float _16920;
                                _16920 = 0.0;
                                _16919 = -1;
                                float _16941;
                                for (; _16919 <= 1; _16920 = _16941, _16919++)
                                {
                                    _16941 = _16920;
                                    for (int _16939 = -1; _16939 <= 1; )
                                    {
                                        float4 _7197 = float4(_7105.xy + (float2(float(_16919), float(_16939)) * _6993), _7170, _7104);
                                        _16941 += _1737.sample_compare(_1737Smplr, _7197.xy, uint(rint(_7197.z)), _7104);
                                        _16939++;
                                        continue;
                                    }
                                }
                                float _7211 = _16920 * 0.111111111938953399658203125;
                                int _7142 = _16918 + 1;
                                bool _7148 = _332._m29[_16807]._m6 > 0.0;
                                float _16921;
                                if ((_7142 == _332._m29[_16807]._m3) && _7148)
                                {
                                    _16921 = mix(1.0, _7211, fast::clamp(_7122 / _332._m29[_16807]._m6, 0.0, 1.0));
                                }
                                else
                                {
                                    _16921 = _7211;
                                }
                                float _7018 = _7122 * 10.0;
                                bool _7020 = _7018 < 1.0;
                                bool _7027;
                                if (_7020)
                                {
                                    _7027 = _7142 < _332._m29[_16807]._m3;
                                }
                                else
                                {
                                    _7027 = _7020;
                                }
                                float _16931;
                                if (_7027)
                                {
                                    float4 _7236 = _332._m29[_16807]._m7[_7142] * float4(_3501._m0 + (_4511 * _332._m29[_16807]._m2[_7142 / 4][spvSMod(_7142, 4)]), 1.0);
                                    float _7239 = _7236.x * 0.5;
                                    float _7240 = _7239 + 0.5;
                                    float _7243 = _7236.y * 0.5;
                                    float _7244 = 0.5 - _7243;
                                    float _7246 = _7236.z;
                                    float3 _7247 = float3(_7240, _7244, _7246);
                                    float _7264 = fast::min(fast::min(_7240, _7244), fast::min(0.5 - _7239, _7243 + 0.5)) - _7121;
                                    float _16932;
                                    if (_7264 >= 0.0)
                                    {
                                        float _7312 = float(_332._m29[_16807]._m4 + _7142);
                                        int _16926;
                                        float _16927;
                                        _16927 = 0.0;
                                        _16926 = -1;
                                        float _16938;
                                        for (; _16926 <= 1; _16927 = _16938, _16926++)
                                        {
                                            _16938 = _16927;
                                            for (int _16936 = -1; _16936 <= 1; )
                                            {
                                                float4 _7339 = float4(_7247.xy + (float2(float(_16926), float(_16936)) * _6993), _7312, _7246);
                                                _16938 += _1737.sample_compare(_1737Smplr, _7339.xy, uint(rint(_7339.z)), _7246);
                                                _16936++;
                                                continue;
                                            }
                                        }
                                        float _7353 = _16927 * 0.111111111938953399658203125;
                                        float _16928;
                                        if (((_16918 + 2) == _332._m29[_16807]._m3) && _7148)
                                        {
                                            _16928 = mix(1.0, _7353, fast::clamp(_7264 / _332._m29[_16807]._m6, 0.0, 1.0));
                                        }
                                        else
                                        {
                                            _16928 = _7353;
                                        }
                                        _16932 = mix(_16928, _16921, _7018);
                                    }
                                    else
                                    {
                                        float _16933;
                                        if (_7148)
                                        {
                                            _16933 = mix(1.0, _16921, _7018);
                                        }
                                        else
                                        {
                                            _16933 = _16921;
                                        }
                                        _16932 = _16933;
                                    }
                                    _16931 = _16932;
                                }
                                else
                                {
                                    _16931 = _16921;
                                }
                                _16943 = _16931;
                                _16934 = true;
                                break;
                            }
                            else
                            {
                                _16943 = _16947;
                                _16934 = false;
                                break;
                            }
                        }
                        if (_16934)
                        {
                            _16942 = _16943;
                            break;
                        }
                        _16942 = 1.0;
                        break;
                    } while(false);
                    float _6867 = _16961 * _16942;
                    if (_6867 <= 0.0)
                    {
                        _17717 = _16942;
                        _17572 = _16809;
                        _17571 = _16808;
                        continue;
                    }
                    float3 _7373 = (_332._m29[_16807]._m1.xyz * _332._m29[_16807]._m1.w) * _332._m13;
                    float3 _7386 = powr(fast::max(mix(float3(dot(_7373, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _7373, float3(_332._m14)), float3(0.0)), float3(2.2000000476837158203125));
                    float3 _7401 = fast::normalize(_6821 + _3506);
                    float _7412 = 1.0 - fast::clamp(dot(_7401, _3506), 0.0, 1.0);
                    float _7415 = _7412 * _7412;
                    _17717 = _16942;
                    _17572 = _16809 + ((_7386 * _16915) * _6867);
                    _17571 = _16808 + (((_7386 * _6867) * (_15315.xyz + (fast::max(float3(0.0), float3(fast::clamp(50.0 * fast::max(_4241, fast::max(_4243, _4245)), 0.0, 1.0)) - _15315.xyz) * ((_7415 * _7415) * _7412)))) * ((((_16738.w + 8.0) * 0.125) * powr(fast::max(0.0, dot(_7401, _16739)), _16738.w)) * _16915));
                }
                _16835 = _16739;
                _16831 = _15315;
                _16816 = _16808;
                _16811 = _16809;
                _16810 = _4565;
            }
            else
            {
                _16835 = _15912;
                _16831 = _15937;
                _16816 = float3(0.0);
                _16811 = float3(0.0);
                _16810 = float3(0.0);
            }
            float3 _16825;
            float3 _16826;
            float3 _16827;
            if (_4122 > 0.0)
            {
                float3 _4160 = float3(_4122);
                bool _7481;
                if (_3521)
                {
                    _7481 = (_1035._m7 & 120) == 0;
                }
                else
                {
                    _7481 = _3521;
                }
                float3 _7484 = fast::normalize(_3501._m1);
                float3 _16813;
                _16813 = float3(0.0);
                float3 _17573;
                for (int _16812 = 0; _16812 < _332._m27; _16813 = _17573, _16812++)
                {
                    float _7497 = dot(_332._m29[_16812]._m0.xyz, _7484);
                    float _16893;
                    if (_7481)
                    {
                        _16893 = fast::max(0.0, _7497);
                    }
                    else
                    {
                        _16893 = abs(_7497);
                    }
                    if (_16893 <= 0.0)
                    {
                        _17573 = _16813;
                        continue;
                    }
                    float _16895;
                    if (_332._m29[_16812]._m5 > 0.0)
                    {
                        _16895 = mix(1.0, _1622.sample(_1622Smplr, (((_3501._m0.xy + (_332._m41.xy * (_332._m41.z - _3501._m0.z))) - _332._m40.xy) * _332._m40.zw), level(0.0)).x, _332._m29[_16812]._m5 * fast::clamp(1.0 - ((_3501._m0.z - _332._m41.z) * _332._m41.w), 0.0, 1.0));
                    }
                    else
                    {
                        _16895 = 1.0;
                    }
                    float _16908;
                    if (_16895 > 0.0)
                    {
                        float _16898;
                        do
                        {
                            int _7613 = _332._m29[_16812]._m3 - 1;
                            if (_7613 < 0)
                            {
                                _16898 = 1.0;
                                break;
                            }
                            float4 _7694 = _332._m29[_16812]._m7[_7613] * float4(_3501._m0 + (_7484 * _332._m29[_16812]._m2[_7613 / 4][spvSMod(_7613, 4)]), 1.0);
                            float _7697 = _7694.x * 0.5;
                            float _7698 = _7697 + 0.5;
                            float _7701 = _7694.y * 0.5;
                            float _7702 = 0.5 - _7701;
                            float _7704 = _7694.z;
                            float _7722 = fast::min(fast::min(_7698, _7702), fast::min(0.5 - _7697, _7701 + 0.5)) - ((float2(1.0) / float2(int3(_1737.get_width(), _1737.get_height(), _1737.get_array_size()).xy)).x * 2.0);
                            if ((isunordered(_7722, 0.0) || _7722 < 0.0))
                            {
                                _16898 = 1.0;
                                break;
                            }
                            float4 _7649 = float4(_7698, _7702, float(_332._m29[_16812]._m4 + _7613), _7704);
                            float _7651 = _1737.sample_compare(_1737Smplr, _7649.xy, uint(rint(_7649.z)), _7704);
                            float _16897;
                            if (_332._m29[_16812]._m6 > 0.0)
                            {
                                _16897 = mix(1.0, _7651, fast::clamp(_7722 / _332._m29[_16812]._m6, 0.0, 1.0));
                            }
                            else
                            {
                                _16897 = _7651;
                            }
                            _16898 = _16897;
                            break;
                        } while(false);
                        _16908 = _16895 * _16898;
                    }
                    else
                    {
                        _16908 = _16895;
                    }
                    float3 _7744 = (_332._m29[_16812]._m1.xyz * _332._m29[_16812]._m1.w) * _332._m13;
                    _17573 = _16813 + ((powr(fast::max(mix(float3(dot(_7744, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _7744, float3(_332._m14)), float3(0.0)), float3(2.2000000476837158203125)) * _16893) * _16908);
                }
                _16827 = mix(_16810, _3501._m9, _4160);
                _16826 = mix(_16811, _3501._m10 + _16813, _4160);
                _16825 = _16816 * (1.0 - _4122);
            }
            else
            {
                _16827 = _16810;
                _16826 = _16811;
                _16825 = _16816;
            }
            float _4100 = 1.0 - (in.m_3440 * _332._m16);
            float4 _3657 = out.m_3495;
            float3 _7778 = powr(fast::max((powr(fast::max(_3657.xyz, float3(0.0)), float3(2.2000000476837158203125)) * ((_16827 * _4100) + _16826)) + _16825, float3(0.0)), float3(0.4545454680919647216796875));
            out.m_3495.x = _7778.x;
            out.m_3495.y = _7778.y;
            out.m_3495.z = _7778.z;
            if ((_1035._m7 & 65536) != int(0u))
            {
                float3 _16878;
                do
                {
                    float _7807 = 1.0 - _4122;
                    if (_7807 <= 0.0)
                    {
                        _16878 = out.m_3495.xyz;
                        break;
                    }
                    float3 _7818 = float3(_3501._m6, 2.0);
                    float4 _7819 = _1010.sample(_1010Smplr, _7818.xy, uint(rint(_7818.z)));
                    float3x3 _7831 = transpose(float3x3(_332._m2[0].xyz, _332._m2[1].xyz, _332._m2[2].xyz));
                    float3 _7838 = _7831 * reflect(-_3506, _16835);
                    float _7918 = _7838.z;
                    float _7944 = fast::max(dot(_7838, _332._m31.xyz), 0.0);
                    float _7948 = 1.0 - abs(_7918);
                    float _16875;
                    do
                    {
                        if (_332._m7.z <= 0.0)
                        {
                            _16875 = 0.0;
                            break;
                        }
                        float3 _8003 = fast::normalize(_7838);
                        float _8005 = _8003.z;
                        float _16874;
                        if (_8005 > 0.0)
                        {
                            float3 _8069 = -(_7831 * _332._m2[3].xyz);
                            float _8009 = _8069.z;
                            _16874 = fast::clamp((fast::max(_332._m35 - _8009, 0.0) + (_332._m37 * exp((-fast::max(fast::max(_8009, _332._m35) - _332._m35, 0.0)) / _332._m37))) / (_8005 * _332._m7.y), 0.0, 1.0);
                        }
                        else
                        {
                            _16874 = 1.0;
                        }
                        _16875 = ((_332._m6.w * _332._m34) * (1.0 - smoothstep(0.0, _332._m7.z, _8005))) * mix(_16874, 1.0, _332._m36);
                        break;
                    } while(false);
                    float3 _16877;
                    _16877 = float3(0.0);
                    for (int _16876 = 0; _16876 < _332._m27; )
                    {
                        float3 _8133 = (_332._m29[_16876]._m1.xyz * _332._m29[_16876]._m1.w) * _332._m13;
                        _16877 += (powr(fast::max(mix(float3(dot(_8133, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _8133, float3(_332._m14)), float3(0.0)), float3(2.2000000476837158203125)) * fast::max(_332._m29[_16876]._m0.z, 0.0));
                        _16876++;
                        continue;
                    }
                    float3 _7855 = mix(_16877 * float3(0.1500000059604644775390625, 0.1599999964237213134765625, 0.0900000035762786865234375), powr(fast::max(mix((_905.sample(_905Smplr, float3(-_7838.x, _7838.y, _7918), level(fast::clamp(7.0 - log2(_16831.w + 1.0), 0.0, 6.0))).xyz * _332._m30.xyz) + (_332._m33.xyz * ((((((_7944 * _7944) * _7944) * _7944) * _7948) * _7948) + (0.5 * powr(_7944, 64.0)))), _332._m6.xyz, float3(fast::max(_16875, _332._m6.w * _332._m30.w))), float3(0.0)), float3(2.2000000476837158203125)), float3(smoothstep(-0.100000001490116119384765625, 0.100000001490116119384765625, _7918)));
                    float _7868 = 1.0 - fast::clamp(dot(_16835, _3506), 0.0, 1.0);
                    float _7871 = _7868 * _7868;
                    _16878 = powr(fast::max(powr(fast::max(out.m_3495.xyz, float3(0.0)), float3(2.2000000476837158203125)) + (((((_16831.xyz + ((float3(1.0) - _16831.xyz) * ((_7871 * _7871) * _7868))) * mix(float3(dot(_7855, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _7855, float3(0.1500000059604644775390625))) * powr(_7819.w, 4.0)) * _4100) * _7807), float3(0.0)), float3(0.4545454680919647216796875));
                    break;
                } while(false);
                out.m_3495.x = _16878.x;
                out.m_3495.y = _16878.y;
                out.m_3495.z = _16878.z;
            }
            float4 _3691 = out.m_3495;
            float _8164 = _332._m6.w * _332._m34;
            float3 _8238 = transpose(float3x3(_332._m2[0].xyz, _332._m2[1].xyz, _332._m2[2].xyz)) * _332._m2[3].xyz;
            float3 _8239 = -_8238;
            float _8191 = _8239.z;
            float _8195 = fast::min(_8191, _3501._m0.z);
            float _8199 = fast::max(_8191, _3501._m0.z);
            float _8202 = _8199 - _8195;
            float _16884;
            if (_8202 > 1.0)
            {
                _16884 = ((fast::min(_8199, _332._m35) - fast::min(_8195, _332._m35)) + (_332._m37 * (exp((-fast::max(fast::max(_8195, _332._m35) - _332._m35, 0.0)) / _332._m37) - exp((-fast::max(fast::max(_8199, _332._m35) - _332._m35, 0.0)) / _332._m37)))) / _8202;
            }
            else
            {
                _16884 = exp((-fast::max((0.5 * (_8195 + _8199)) - _332._m35, 0.0)) / _332._m37);
            }
            float3 _3704 = mix(_3691.xyz, _332._m6.xyz, float3(_8164 * smoothstep(_332._m7.x, fast::max(_332._m7.y, _332._m7.x + 1.0), _3511 * mix(_16884, 1.0, _332._m36))));
            out.m_3495.x = _3704.x;
            out.m_3495.y = _3704.y;
            out.m_3495.z = _3704.z;
            float _16889;
            do
            {
                if (_332._m6.w <= 0.0)
                {
                    _16889 = 0.0;
                    break;
                }
                float _16885;
                do
                {
                    if (_332._m28.y <= 0.0)
                    {
                        _16885 = 0.0;
                        break;
                    }
                    _16885 = smoothstep(_332._m28.x, fast::max(_332._m28.y, _332._m28.x + 1.0), distance(_8239, _3501._m0));
                    break;
                } while(false);
                float _16888;
                do
                {
                    if (_332._m7.w <= 0.0)
                    {
                        _16888 = 0.0;
                        break;
                    }
                    float _16887;
                    _16887 = 0.0;
                    for (int _16886 = 0; _16886 < 16; )
                    {
                        float2 _8406 = mix(_8239.xy, _3501._m0.xy, float2((float(_16886) + 0.5) * 0.0625));
                        float2 _8417 = fast::min(_8406 - _332._m8.xy, _332._m8.zw - _8406);
                        _16887 += (1.0 - smoothstep(0.0, _332._m7.w, fast::min(_8417.x, _8417.y)));
                        _16886++;
                        continue;
                    }
                    _16888 = 1.0 - exp(-(((_16887 * 0.375) * distance(_8239.xy, _3501._m0.xy)) / _332._m7.w));
                    break;
                } while(false);
                _16889 = _332._m6.w * fast::max(_16885, _16888);
                break;
            } while(false);
            if (_16889 > 0.0)
            {
                float4 _3720 = out.m_3495;
                float3 _8457 = fast::normalize(_3501._m0 + _8238);
                float4 _8491 = _905.sample(_905Smplr, float3(-_8457.x, _8457.yz));
                float _8514 = fast::max(dot(_8457, _332._m31.xyz), 0.0);
                float _8518 = 1.0 - abs(_8457.z);
                float _16891;
                do
                {
                    if (_332._m7.z <= 0.0)
                    {
                        _16891 = 0.0;
                        break;
                    }
                    float3 _8573 = fast::normalize(_8457);
                    float _8575 = _8573.z;
                    float _16890;
                    if (_8575 > 0.0)
                    {
                        _16890 = fast::clamp((fast::max(_332._m35 - _8191, 0.0) + (_332._m37 * exp((-fast::max(fast::max(_8191, _332._m35) - _332._m35, 0.0)) / _332._m37))) / (_8575 * _332._m7.y), 0.0, 1.0);
                    }
                    else
                    {
                        _16890 = 1.0;
                    }
                    _16891 = (_8164 * (1.0 - smoothstep(0.0, _332._m7.z, _8575))) * mix(_16890, 1.0, _332._m36);
                    break;
                } while(false);
                float3 _3728 = mix(_3720.xyz, mix((_8491.xyz * _332._m30.xyz) + (_332._m33.xyz * ((((((_8514 * _8514) * _8514) * _8514) * _8518) * _8518) + (0.5 * powr(_8514, 64.0)))), _332._m6.xyz, float3(fast::max(_16891, _332._m6.w * _332._m30.w))), float3(_16889));
                out.m_3495.x = _3728.x;
                out.m_3495.y = _3728.y;
                out.m_3495.z = _3728.z;
            }
        }
        else
        {
            float4 _15885;
            if ((_1035._m13 & 33554432) == 33554432)
            {
                float3 _8705 = transpose(float3x3(_332._m2[0].xyz, _332._m2[1].xyz, _332._m2[2].xyz)) * _332._m2[3].xyz;
                float3 _8706 = -_8705;
                float3 _8661 = fast::normalize(_3501._m0 + _8705);
                float3 _8666 = faceforward(fast::normalize(_3501._m1), _8661, _3501._m1);
                float _8671 = fast::clamp(1.0 + dot(_8666, _8661), 0.0, 1.0);
                float3 _8674 = reflect(_8661, _8666);
                float4 _8722 = _905.sample(_905Smplr, float3(-_8674.x, _8674.yz));
                float _8745 = fast::max(dot(_8674, _332._m31.xyz), 0.0);
                float _8749 = 1.0 - abs(_8674.z);
                float _15884;
                do
                {
                    if (_332._m7.z <= 0.0)
                    {
                        _15884 = 0.0;
                        break;
                    }
                    float3 _8804 = fast::normalize(_8674);
                    float _8806 = _8804.z;
                    float _15883;
                    if (_8806 > 0.0)
                    {
                        float _8810 = _8706.z;
                        _15883 = fast::clamp((fast::max(_332._m35 - _8810, 0.0) + (_332._m37 * exp((-fast::max(fast::max(_8810, _332._m35) - _332._m35, 0.0)) / _332._m37))) / (_8806 * _332._m7.y), 0.0, 1.0);
                    }
                    else
                    {
                        _15883 = 1.0;
                    }
                    _15884 = ((_332._m6.w * _332._m34) * (1.0 - smoothstep(0.0, _332._m7.z, _8806))) * mix(_15883, 1.0, _332._m36);
                    break;
                } while(false);
                float3 _8733 = mix((_8722.xyz * _332._m30.xyz) + (_332._m33.xyz * ((((((_8745 * _8745) * _8745) * _8745) * _8749) * _8749) + (0.5 * powr(_8745, 64.0)))), _332._m6.xyz, float3(fast::max(_15884, _332._m6.w * _332._m30.w)));
                _15885 = float4(_8733, mix(0.07999999821186065673828125, 1.0, (((_8671 * _8671) * _8671) * _8671) * _8671)) * _3501._m8;
            }
            else
            {
                float4 _15882;
                do
                {
                    if ((_1035._m13 & 2048) == 2048)
                    {
                        _15882 = mix(_1141.sample(_1141Smplr, _3501._m6), _1145.sample(_1145Smplr, _3501._m6), float4(_1035._m20));
                        break;
                    }
                    _15882 = _1141.sample(_1141Smplr, _3501._m6);
                    break;
                } while(false);
                _15885 = _15882 * _3501._m8;
            }
            float4 _15888;
            if (_332._m26 == 2)
            {
                float3 _15886;
                do
                {
                    int3 _8968 = clamp(int3(floor(((_3501._m0 - _332._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_332._m5._m3.xyz) - int3(1));
                    int _8995 = (((((_8968.z * int(_332._m5._m3.y)) + _8968.y) * int(_332._m5._m3.x)) + _8968.x) * 2) + 1;
                    if (_1354._m0[_8995] < 3)
                    {
                        _15886 = float3(0.0, 0.20000000298023223876953125, 1.0);
                        break;
                    }
                    else
                    {
                        if (_1354._m0[_8995] < 6)
                        {
                            _15886 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                            break;
                        }
                        else
                        {
                            if (_1354._m0[_8995] < 9)
                            {
                                _15886 = float3(1.0, 0.60000002384185791015625, 0.0);
                                break;
                            }
                        }
                    }
                    _15886 = float3(1.0, 0.100000001490116119384765625, 0.0);
                    break;
                } while(false);
                float3 _8917 = _15886 * (0.5 + dot(_15885.xyz, float3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625)));
                float4 _15587 = _15885;
                _15587.x = _8917.x;
                _15587.y = _8917.y;
                _15587.z = _8917.z;
                _15888 = _15587;
            }
            else
            {
                _15888 = _15885;
            }
            out.m_3495 = _15888;
            if ((_1035._m13 & 65536) == 65536)
            {
                float _9032 = fast::clamp((_3511 - _332._m17) * 0.0078125, 0.0, 1.0);
                float3 _16080;
                float3 _16081;
                float3 _16086;
                if (_9032 < 1.0)
                {
                    float4 _16008;
                    float3 _16009;
                    if ((_1035._m13 & 131072) == 131072)
                    {
                        _16009 = fast::normalize(_3501._m3);
                        _16008 = float4(_15888.xyz, powr(1.0 + _1035._m10, 4.0));
                    }
                    else
                    {
                        float3 _9164 = float3(_3501._m6, 1.0);
                        float3 _9175 = float3(_1035._m9, _1035._m9, 1.0);
                        float3 _9198 = float3(_3501._m6, 2.0);
                        float4 _9199 = _1010.sample(_1010Smplr, _9198.xy, uint(rint(_9198.z)));
                        float2 _9220;
                        _9220.x = _1010.calculate_clamped_lod(_1010Smplr, _3501._m6);
                        _9220.y = _1010.calculate_unclamped_lod(_1010Smplr, _3501._m6);
                        float _9242 = powr(1.0 + (_1035._m10 * _9199.w), 4.0);
                        _16009 = fast::normalize(float3x3(_3501._m4, _3501._m5, _3501._m3) * (((_1010.sample(_1010Smplr, _9164.xy, uint(rint(_9164.z))).xyz * 2.0) - float3(1.0)) * _9175));
                        _16008 = float4(_9199.xyz, _9242 * fast::min(1.0 / (1.0 + (_9242 * ((1.0 / fast::clamp(length(((_1010.sample(_1010Smplr, _9164.xy, uint(rint(_9164.z)), level(0.0)).xyz * 2.0) - float3(1.0)) * _9175), 0.0, 1.0)) - 1.0))), 1.0 / (1.0 + (_9242 * ((1.0 / fast::clamp(length(((_1010.sample(_1010Smplr, _9164.xy, uint(rint(_9164.z)), level(fast::max(1.0, _9220.x))).xyz * 2.0) - float3(1.0)) * _9175), 0.0, 1.0)) - 1.0)))));
                    }
                    float3 _9298 = powr(fast::max(_16008.xyz, float3(0.0)), float3(2.2000000476837158203125));
                    float _9151 = _9298.x;
                    float4 _15594;
                    _15594.x = _9151;
                    float _9153 = _9298.y;
                    _15594.y = _9153;
                    float _9155 = _9298.z;
                    _15594.z = _9155;
                    float _9306 = fract(sin(dot(_3501._m0, float3(12.98980045318603515625, 78.233001708984375, 45.16400146484375))) * 43758.546875) * 6.28318500518798828125;
                    float _9044 = sin(_9306);
                    float _9046 = cos(_9306);
                    float3 _9421 = fast::normalize(_3501._m1);
                    float _9442 = 0.5 * _9421.z;
                    float4 _9480 = _1443.sample(_1443Smplr, _3501._m7);
                    float4 _9487 = _1443.sample(_1443Smplr, _3501._m7);
                    float _9452 = fast::max(0.25, _9480.y) * (1.0 - (_9487.x * _332._m16));
                    float3 _16011;
                    _16011 = float3(0.0);
                    for (int _16010 = 0; _16010 < _332._m27; )
                    {
                        float3 _9540 = (_332._m29[_16010]._m1.xyz * _332._m29[_16010]._m1.w) * _332._m13;
                        _16011 += (powr(fast::max(mix(float3(dot(_9540, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _9540, float3(_332._m14)), float3(0.0)), float3(2.2000000476837158203125)) * fast::max(_332._m29[_16010]._m0.z, 0.0));
                        _16010++;
                        continue;
                    }
                    float3 _9475 = (powr(fast::max((powr(float3(2.0) + _905.sample(_905Smplr, _9421, level(6.0)).xyz, float3(2.0)) * float3(_332._m12)) * _9452, float3(0.0)), float3(2.2000000476837158203125)) * mix(0.5, 1.0, 0.5 + _9442)) + (((_16011 * float3(0.1500000059604644775390625, 0.1599999964237213134765625, 0.0900000035762786865234375)) * powr(fast::max(float3(_9452), float3(0.0)), float3(2.2000000476837158203125))) * (0.5 - _9442));
                    float3 _16023;
                    float3 _16026;
                    if (_332._m23 == 0)
                    {
                        int3 _9581 = clamp(int3(floor(((_3501._m0 - _332._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_332._m5._m3.xyz) - int3(1));
                        int _9602 = ((((_9581.z * int(_332._m5._m3.y)) + _9581.y) * int(_332._m5._m3.x)) + _9581.x) * 2;
                        int _9608 = _9602 + 1;
                        float3 _16024;
                        float3 _16027;
                        _16027 = float3(0.0);
                        _16024 = float3(0.0);
                        float3 _16645;
                        float3 _16646;
                        for (int _16012 = 0; _16012 < _1354._m0[_9608]; _16027 = _16646, _16024 = _16645, _16012++)
                        {
                            int _9351 = _1354._m0[_9602] + _16012;
                            do
                            {
                                float3 _9646 = _2866._m1[_1371._m0[_9351]]._m0.xyz - _3501._m0;
                                float _9655 = fast::clamp(1.0 - (length(_9646) / _2866._m1[_1371._m0[_9351]]._m0.w), 0.0, 1.0);
                                if (_9655 <= 0.0)
                                {
                                    _16646 = _16027;
                                    _16645 = _16024;
                                    break;
                                }
                                float3 _9669 = fast::normalize(_332._m2 * float4(_9646, 0.0)).xyz;
                                float _9684 = dot(_9669, _16009);
                                float _16493;
                                if ((((_1035._m7 & 112) != int(0u)) || ((_1035._m7 & 8) != int(0u))) || (_1035._m13 != 0))
                                {
                                    _16493 = abs(_9684);
                                }
                                else
                                {
                                    _16493 = fast::max(0.0, _9684);
                                }
                                if ((_9655 * _16493) <= 0.0)
                                {
                                    _16646 = _16027;
                                    _16645 = _16024;
                                    break;
                                }
                                float3 _9757 = (_2866._m1[_1371._m0[_9351]]._m1.xyz * _2866._m1[_1371._m0[_9351]]._m1.w) * _332._m13;
                                float3 _9770 = powr(fast::max(mix(float3(dot(_9757, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _9757, float3(_332._m14)) * _9655, float3(0.0)), float3(2.2000000476837158203125));
                                float _16551;
                                do
                                {
                                    if (_2866._m1[_1371._m0[_9351]]._m2.x < 0.0)
                                    {
                                        _16551 = 1.0;
                                        break;
                                    }
                                    float2 _9833 = float2(int2(_2167.get_width(), _2167.get_height()));
                                    float2 _9840 = _2866._m1[_1371._m0[_9351]]._m2 / _9833;
                                    float3 _9850 = _3501._m0 - _2866._m1[_1371._m0[_9351]]._m0.xyz;
                                    float _9862 = ((_2866._m1[_1371._m0[_9351]]._m0.w * 3.0) * (length(_9850) / _2866._m1[_1371._m0[_9351]]._m0.w)) * 0.004999999888241291046142578125;
                                    float3 _9884 = (_3501._m0 + ((_3501._m1 * _9862) * (1.0 - fast::max(dot(_3501._m1, fast::normalize(-_9850)), 0.0)))) - _2866._m1[_1371._m0[_9351]]._m0.xyz;
                                    float _9890 = length(_9884) / _2866._m1[_1371._m0[_9351]]._m0.w;
                                    float3 _10021 = abs(_9884);
                                    float _10023 = _10021.x;
                                    float _10025 = _10021.y;
                                    bool _10026 = _10023 >= _10025;
                                    bool _10034;
                                    if (_10026)
                                    {
                                        _10034 = _10023 >= _10021.z;
                                    }
                                    else
                                    {
                                        _10034 = _10026;
                                    }
                                    int _16496;
                                    if (_10034)
                                    {
                                        _16496 = (_9884.x > 0.0) ? 0 : 1;
                                    }
                                    else
                                    {
                                        bool _10060 = _10025 >= _10023;
                                        bool _10068;
                                        if (_10060)
                                        {
                                            _10068 = _10025 >= _10021.z;
                                        }
                                        else
                                        {
                                            _10068 = _10060;
                                        }
                                        int _16498;
                                        if (_10068)
                                        {
                                            _16498 = (_9884.y > 0.0) ? 2 : 3;
                                        }
                                        else
                                        {
                                            _16498 = (_9884.z > 0.0) ? 4 : 5;
                                        }
                                        _16496 = _16498;
                                    }
                                    float3 _16501;
                                    float3 _16506;
                                    if (_16496 == 0)
                                    {
                                        _16506 = float3(0.0, -1.0, 0.0);
                                        _16501 = float3(0.0, 0.0, -1.0);
                                    }
                                    else
                                    {
                                        float3 _16502;
                                        float3 _16507;
                                        if (_16496 == 1)
                                        {
                                            _16507 = float3(0.0, -1.0, 0.0);
                                            _16502 = float3(0.0, 0.0, 1.0);
                                        }
                                        else
                                        {
                                            float3 _16503;
                                            float3 _16508;
                                            if (_16496 == 2)
                                            {
                                                _16508 = float3(0.0, 0.0, 1.0);
                                                _16503 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                bool _10132 = _16496 == 3;
                                                float3 _16504;
                                                if (_10132)
                                                {
                                                    _16504 = float3(1.0, 0.0, 0.0);
                                                }
                                                else
                                                {
                                                    _16504 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_16496 == 4));
                                                }
                                                _16508 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_10132));
                                                _16503 = _16504;
                                            }
                                            _16507 = _16508;
                                            _16502 = _16503;
                                        }
                                        _16506 = _16507;
                                        _16501 = _16502;
                                    }
                                    float2 _9902 = float2(0.5) / _9833;
                                    float2 _9905 = _9840 + _9902;
                                    float2 _9911 = (_9840 + float2(0.03125)) - _9902;
                                    float _9918 = _9655 * fast::clamp(1.0 - (_3511 * 0.00048828125), 0.0, 1.0);
                                    int _16511;
                                    if (_9918 > 0.300000011920928955078125)
                                    {
                                        _16511 = 1;
                                    }
                                    else
                                    {
                                        _16511 = (_9918 > 0.100000001490116119384765625) ? 2 : 4;
                                    }
                                    int _9931 = max(1, (_332._m18 / _16511));
                                    float _16513;
                                    _16513 = 0.0;
                                    float _10005;
                                    for (int _16512 = 0; _16512 < _9931; _16513 = _10005, _16512++)
                                    {
                                        float3 _9977 = _9884 + (((_16501 * ((_9046 * _2434[_16512].x) - (_9044 * _2434[_16512].y))) - (_16506 * ((_9044 * _2434[_16512].x) + (_9046 * _2434[_16512].y)))) * _9862);
                                        float3 _10149 = abs(_9977);
                                        float _10151 = _10149.x;
                                        float _10153 = _10149.y;
                                        bool _10154 = _10151 >= _10153;
                                        bool _10162;
                                        if (_10154)
                                        {
                                            _10162 = _10151 >= _10149.z;
                                        }
                                        else
                                        {
                                            _10162 = _10154;
                                        }
                                        float _16514;
                                        float _16519;
                                        float _16524;
                                        int _16529;
                                        if (_10162)
                                        {
                                            bool _10168 = _9977.x > 0.0;
                                            float _16515;
                                            if (_10168)
                                            {
                                                _16515 = -_9977.z;
                                            }
                                            else
                                            {
                                                _16515 = _9977.z;
                                            }
                                            _16529 = _10168 ? 0 : 1;
                                            _16524 = _10151;
                                            _16519 = -_9977.y;
                                            _16514 = _16515;
                                        }
                                        else
                                        {
                                            bool _10188 = _10153 >= _10151;
                                            bool _10196;
                                            if (_10188)
                                            {
                                                _10196 = _10153 >= _10149.z;
                                            }
                                            else
                                            {
                                                _10196 = _10188;
                                            }
                                            float _16516;
                                            float _16521;
                                            float _16526;
                                            int _16531;
                                            if (_10196)
                                            {
                                                bool _10202 = _9977.y > 0.0;
                                                float _16522;
                                                if (_10202)
                                                {
                                                    _16522 = _9977.z;
                                                }
                                                else
                                                {
                                                    _16522 = -_9977.z;
                                                }
                                                _16531 = _10202 ? 2 : 3;
                                                _16526 = _10153;
                                                _16521 = _16522;
                                                _16516 = _9977.x;
                                            }
                                            else
                                            {
                                                bool _10220 = _9977.z > 0.0;
                                                float _16518;
                                                if (_10220)
                                                {
                                                    _16518 = _9977.x;
                                                }
                                                else
                                                {
                                                    _16518 = -_9977.x;
                                                }
                                                _16531 = _10220 ? 4 : 5;
                                                _16526 = _10149.z;
                                                _16521 = -_9977.y;
                                                _16516 = _16518;
                                            }
                                            _16529 = _16531;
                                            _16524 = _16526;
                                            _16519 = _16521;
                                            _16514 = _16516;
                                        }
                                        float2 _10245 = (float2(_16514, _16519) / float2(2.0 * _16524)) + float2(0.5);
                                        _10245.y = 1.0 - _10245.y;
                                        float3 _10001 = float3(fast::clamp(_9840 + (_10245 * float2(0.03125)), _9905, _9911), _9890);
                                        float _16534;
                                        do
                                        {
                                            if (_16529 == 0)
                                            {
                                                _16534 = _2167.sample_compare(_2167Smplr, _10001.xy, _9890);
                                                break;
                                            }
                                            else
                                            {
                                                if (_16529 == 1)
                                                {
                                                    _16534 = _2178.sample_compare(_2178Smplr, _10001.xy, _9890);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_16529 == 2)
                                                    {
                                                        _16534 = _2189.sample_compare(_2189Smplr, _10001.xy, _9890);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_16529 == 3)
                                                        {
                                                            _16534 = _2200.sample_compare(_2200Smplr, _10001.xy, _9890);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            if (_16529 == 4)
                                                            {
                                                                _16534 = _2211.sample_compare(_2211Smplr, _10001.xy, _9890);
                                                                break;
                                                            }
                                                            else
                                                            {
                                                                _16534 = _2218.sample_compare(_2218Smplr, _10001.xy, _9890);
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
                                        _10005 = _16513 + _16534;
                                    }
                                    _16551 = _16513 / float(_9931);
                                    break;
                                } while(false);
                                if (_16551 <= 0.0)
                                {
                                    _16646 = _16027;
                                    _16645 = _16024;
                                    break;
                                }
                                float3 _10316 = fast::normalize(_9669 + _3506);
                                float _10327 = 1.0 - fast::clamp(dot(_10316, _3506), 0.0, 1.0);
                                float _10330 = _10327 * _10327;
                                _16646 = _16027 + ((_9770 * _16493) * _16551);
                                _16645 = _16024 + (((_9770 * _16551) * (_15594.xyz + (fast::max(float3(0.0), float3(fast::clamp(50.0 * fast::max(_9151, fast::max(_9153, _9155)), 0.0, 1.0)) - _15594.xyz) * ((_10330 * _10330) * _10327)))) * ((((_16008.w + 8.0) * 0.125) * powr(fast::max(0.0, dot(_10316, _16009)), _16008.w)) * _16493));
                                break;
                            } while(false);
                        }
                        _16026 = _16027;
                        _16023 = _16024;
                    }
                    else
                    {
                        _16026 = float3(0.0);
                        _16023 = float3(0.0);
                    }
                    float3 _16022;
                    float3 _16025;
                    _16025 = _16026;
                    _16022 = _16023;
                    spvUnsafeArray<uint4, 4> _9319;
                    float3 _17393;
                    float3 _17394;
                    for (int _16013 = 0; _16013 < _2896._m0; _16025 = _17394, _16022 = _17393, _16013++)
                    {
                        _9319[0] = _2903._m0[0u];
                        _9319[1] = _2903._m0[1u];
                        _9319[2] = _2903._m0[2u];
                        _9319[3] = _2903._m0[3u];
                        if ((_9319[_16013 >> 7][(_16013 >> 5) & 3] & (1u << uint(_16013 & 31))) != 0u)
                        {
                            float3 _16465;
                            float3 _16466;
                            do
                            {
                                float3 _10415 = _2896._m1[_16013]._m0.xyz - _3501._m0;
                                float _10424 = fast::clamp(1.0 - (length(_10415) / _2896._m1[_16013]._m0.w), 0.0, 1.0);
                                if (_10424 <= 0.0)
                                {
                                    _16466 = _16025;
                                    _16465 = _16022;
                                    break;
                                }
                                float3 _10438 = fast::normalize(_332._m2 * float4(_10415, 0.0)).xyz;
                                float _10453 = dot(_10438, _16009);
                                float _16313;
                                if ((((_1035._m7 & 112) != int(0u)) || ((_1035._m7 & 8) != int(0u))) || (_1035._m13 != 0))
                                {
                                    _16313 = abs(_10453);
                                }
                                else
                                {
                                    _16313 = fast::max(0.0, _10453);
                                }
                                if ((_10424 * _16313) <= 0.0)
                                {
                                    _16466 = _16025;
                                    _16465 = _16022;
                                    break;
                                }
                                float3 _10526 = (_2896._m1[_16013]._m1.xyz * _2896._m1[_16013]._m1.w) * _332._m13;
                                float3 _10539 = powr(fast::max(mix(float3(dot(_10526, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _10526, float3(_332._m14)) * _10424, float3(0.0)), float3(2.2000000476837158203125));
                                float _16371;
                                do
                                {
                                    if (_2896._m1[_16013]._m2.x < 0.0)
                                    {
                                        _16371 = 1.0;
                                        break;
                                    }
                                    float2 _10602 = float2(int2(_2167.get_width(), _2167.get_height()));
                                    float2 _10609 = _2896._m1[_16013]._m2 / _10602;
                                    float3 _10619 = _3501._m0 - _2896._m1[_16013]._m0.xyz;
                                    float _10631 = ((_2896._m1[_16013]._m0.w * 3.0) * (length(_10619) / _2896._m1[_16013]._m0.w)) * 0.004999999888241291046142578125;
                                    float3 _10653 = (_3501._m0 + ((_3501._m1 * _10631) * (1.0 - fast::max(dot(_3501._m1, fast::normalize(-_10619)), 0.0)))) - _2896._m1[_16013]._m0.xyz;
                                    float _10659 = length(_10653) / _2896._m1[_16013]._m0.w;
                                    float3 _10790 = abs(_10653);
                                    float _10792 = _10790.x;
                                    float _10794 = _10790.y;
                                    bool _10795 = _10792 >= _10794;
                                    bool _10803;
                                    if (_10795)
                                    {
                                        _10803 = _10792 >= _10790.z;
                                    }
                                    else
                                    {
                                        _10803 = _10795;
                                    }
                                    int _16316;
                                    if (_10803)
                                    {
                                        _16316 = (_10653.x > 0.0) ? 0 : 1;
                                    }
                                    else
                                    {
                                        bool _10829 = _10794 >= _10792;
                                        bool _10837;
                                        if (_10829)
                                        {
                                            _10837 = _10794 >= _10790.z;
                                        }
                                        else
                                        {
                                            _10837 = _10829;
                                        }
                                        int _16318;
                                        if (_10837)
                                        {
                                            _16318 = (_10653.y > 0.0) ? 2 : 3;
                                        }
                                        else
                                        {
                                            _16318 = (_10653.z > 0.0) ? 4 : 5;
                                        }
                                        _16316 = _16318;
                                    }
                                    float3 _16321;
                                    float3 _16326;
                                    if (_16316 == 0)
                                    {
                                        _16326 = float3(0.0, -1.0, 0.0);
                                        _16321 = float3(0.0, 0.0, -1.0);
                                    }
                                    else
                                    {
                                        float3 _16322;
                                        float3 _16327;
                                        if (_16316 == 1)
                                        {
                                            _16327 = float3(0.0, -1.0, 0.0);
                                            _16322 = float3(0.0, 0.0, 1.0);
                                        }
                                        else
                                        {
                                            float3 _16323;
                                            float3 _16328;
                                            if (_16316 == 2)
                                            {
                                                _16328 = float3(0.0, 0.0, 1.0);
                                                _16323 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                bool _10901 = _16316 == 3;
                                                float3 _16324;
                                                if (_10901)
                                                {
                                                    _16324 = float3(1.0, 0.0, 0.0);
                                                }
                                                else
                                                {
                                                    _16324 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_16316 == 4));
                                                }
                                                _16328 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_10901));
                                                _16323 = _16324;
                                            }
                                            _16327 = _16328;
                                            _16322 = _16323;
                                        }
                                        _16326 = _16327;
                                        _16321 = _16322;
                                    }
                                    float2 _10671 = float2(0.5) / _10602;
                                    float2 _10674 = _10609 + _10671;
                                    float2 _10680 = (_10609 + float2(0.03125)) - _10671;
                                    float _10687 = _10424 * fast::clamp(1.0 - (_3511 * 0.00048828125), 0.0, 1.0);
                                    int _16331;
                                    if (_10687 > 0.300000011920928955078125)
                                    {
                                        _16331 = 1;
                                    }
                                    else
                                    {
                                        _16331 = (_10687 > 0.100000001490116119384765625) ? 2 : 4;
                                    }
                                    int _10700 = max(1, (_332._m18 / _16331));
                                    float _16333;
                                    _16333 = 0.0;
                                    float _10774;
                                    for (int _16332 = 0; _16332 < _10700; _16333 = _10774, _16332++)
                                    {
                                        float3 _10746 = _10653 + (((_16321 * ((_9046 * _2434[_16332].x) - (_9044 * _2434[_16332].y))) - (_16326 * ((_9044 * _2434[_16332].x) + (_9046 * _2434[_16332].y)))) * _10631);
                                        float3 _10918 = abs(_10746);
                                        float _10920 = _10918.x;
                                        float _10922 = _10918.y;
                                        bool _10923 = _10920 >= _10922;
                                        bool _10931;
                                        if (_10923)
                                        {
                                            _10931 = _10920 >= _10918.z;
                                        }
                                        else
                                        {
                                            _10931 = _10923;
                                        }
                                        float _16334;
                                        float _16339;
                                        float _16344;
                                        int _16349;
                                        if (_10931)
                                        {
                                            bool _10937 = _10746.x > 0.0;
                                            float _16335;
                                            if (_10937)
                                            {
                                                _16335 = -_10746.z;
                                            }
                                            else
                                            {
                                                _16335 = _10746.z;
                                            }
                                            _16349 = _10937 ? 0 : 1;
                                            _16344 = _10920;
                                            _16339 = -_10746.y;
                                            _16334 = _16335;
                                        }
                                        else
                                        {
                                            bool _10957 = _10922 >= _10920;
                                            bool _10965;
                                            if (_10957)
                                            {
                                                _10965 = _10922 >= _10918.z;
                                            }
                                            else
                                            {
                                                _10965 = _10957;
                                            }
                                            float _16336;
                                            float _16341;
                                            float _16346;
                                            int _16351;
                                            if (_10965)
                                            {
                                                bool _10971 = _10746.y > 0.0;
                                                float _16342;
                                                if (_10971)
                                                {
                                                    _16342 = _10746.z;
                                                }
                                                else
                                                {
                                                    _16342 = -_10746.z;
                                                }
                                                _16351 = _10971 ? 2 : 3;
                                                _16346 = _10922;
                                                _16341 = _16342;
                                                _16336 = _10746.x;
                                            }
                                            else
                                            {
                                                bool _10989 = _10746.z > 0.0;
                                                float _16338;
                                                if (_10989)
                                                {
                                                    _16338 = _10746.x;
                                                }
                                                else
                                                {
                                                    _16338 = -_10746.x;
                                                }
                                                _16351 = _10989 ? 4 : 5;
                                                _16346 = _10918.z;
                                                _16341 = -_10746.y;
                                                _16336 = _16338;
                                            }
                                            _16349 = _16351;
                                            _16344 = _16346;
                                            _16339 = _16341;
                                            _16334 = _16336;
                                        }
                                        float2 _11014 = (float2(_16334, _16339) / float2(2.0 * _16344)) + float2(0.5);
                                        _11014.y = 1.0 - _11014.y;
                                        float3 _10770 = float3(fast::clamp(_10609 + (_11014 * float2(0.03125)), _10674, _10680), _10659);
                                        float _16354;
                                        do
                                        {
                                            if (_16349 == 0)
                                            {
                                                _16354 = _2167.sample_compare(_2167Smplr, _10770.xy, _10659);
                                                break;
                                            }
                                            else
                                            {
                                                if (_16349 == 1)
                                                {
                                                    _16354 = _2178.sample_compare(_2178Smplr, _10770.xy, _10659);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_16349 == 2)
                                                    {
                                                        _16354 = _2189.sample_compare(_2189Smplr, _10770.xy, _10659);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_16349 == 3)
                                                        {
                                                            _16354 = _2200.sample_compare(_2200Smplr, _10770.xy, _10659);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            if (_16349 == 4)
                                                            {
                                                                _16354 = _2211.sample_compare(_2211Smplr, _10770.xy, _10659);
                                                                break;
                                                            }
                                                            else
                                                            {
                                                                _16354 = _2218.sample_compare(_2218Smplr, _10770.xy, _10659);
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
                                        _10774 = _16333 + _16354;
                                    }
                                    _16371 = _16333 / float(_10700);
                                    break;
                                } while(false);
                                if (_16371 <= 0.0)
                                {
                                    _16466 = _16025;
                                    _16465 = _16022;
                                    break;
                                }
                                float3 _11085 = fast::normalize(_10438 + _3506);
                                float _11096 = 1.0 - fast::clamp(dot(_11085, _3506), 0.0, 1.0);
                                float _11099 = _11096 * _11096;
                                _16466 = _16025 + ((_10539 * _16313) * _16371);
                                _16465 = _16022 + (((_10539 * _16371) * (_15594.xyz + (fast::max(float3(0.0), float3(fast::clamp(50.0 * fast::max(_9151, fast::max(_9153, _9155)), 0.0, 1.0)) - _15594.xyz) * ((_11099 * _11099) * _11096)))) * ((((_16008.w + 8.0) * 0.125) * powr(fast::max(0.0, dot(_11085, _16009)), _16008.w)) * _16313));
                                break;
                            } while(false);
                            _17394 = _16466;
                            _17393 = _16465;
                        }
                        else
                        {
                            _17394 = _16025;
                            _17393 = _16022;
                        }
                    }
                    float3 _16076;
                    do
                    {
                        float4 _11233 = _1428.sample(_1428Smplr, _3501._m7);
                        float3 _11241 = ((_11233.xyz * 2.0) - float3(1.0)) * _332._m15;
                        float _11159 = length(_11241);
                        if (_11159 == 0.0)
                        {
                            _16076 = _16025;
                            break;
                        }
                        float _11185 = _11159 * ((dot(_3501._m3, fast::normalize(float3x3(_332._m2[0].xyz, _332._m2[1].xyz, _332._m2[2].xyz) * _11241)) < (-0.25)) ? 0.25 : 1.0);
                        if (_11185 == 0.0)
                        {
                            _16076 = _16025;
                            break;
                        }
                        float3 _11201 = (_3501._m0 * 0.0500000007450580596923828125) + float3(float(_332._m11) * 0.0005000000237487256526947021484375);
                        float3 _11256 = floor(_11201);
                        float3 _11259 = _11201 - _11256;
                        float3 _11267 = (_11259 * _11259) * (float3(3.0) - (_11259 * 2.0));
                        float3 _11341 = fract(_11256 * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11350 = _11341 + float3(dot(_11341, _11341.yxz + float3(19.1900005340576171875)));
                        float _11352 = _11350.x;
                        float _11354 = _11350.y;
                        float _11357 = _11350.z;
                        float3 _11384 = fract((_11256 + float3(1.0, 0.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11393 = _11384 + float3(dot(_11384, _11384.yxz + float3(19.1900005340576171875)));
                        float _11395 = _11393.x;
                        float _11397 = _11393.y;
                        float _11400 = _11393.z;
                        float _11281 = _11267.x;
                        float3 _11427 = fract((_11256 + float3(0.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11436 = _11427 + float3(dot(_11427, _11427.yxz + float3(19.1900005340576171875)));
                        float _11438 = _11436.x;
                        float _11440 = _11436.y;
                        float _11443 = _11436.z;
                        float3 _11470 = fract((_11256 + float3(1.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11479 = _11470 + float3(dot(_11470, _11470.yxz + float3(19.1900005340576171875)));
                        float _11481 = _11479.x;
                        float _11483 = _11479.y;
                        float _11486 = _11479.z;
                        float _11299 = _11267.z;
                        float3 _11513 = fract((_11256 + float3(0.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11522 = _11513 + float3(dot(_11513, _11513.yxz + float3(19.1900005340576171875)));
                        float _11524 = _11522.x;
                        float _11526 = _11522.y;
                        float _11529 = _11522.z;
                        float3 _11556 = fract((_11256 + float3(1.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11565 = _11556 + float3(dot(_11556, _11556.yxz + float3(19.1900005340576171875)));
                        float _11567 = _11565.x;
                        float _11569 = _11565.y;
                        float _11572 = _11565.z;
                        float3 _11599 = fract((_11256 + float3(0.0, 1.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11608 = _11599 + float3(dot(_11599, _11599.yxz + float3(19.1900005340576171875)));
                        float _11610 = _11608.x;
                        float _11612 = _11608.y;
                        float _11615 = _11608.z;
                        float3 _11642 = fract((_11256 + float3(1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11651 = _11642 + float3(dot(_11642, _11642.yxz + float3(19.1900005340576171875)));
                        float _11653 = _11651.x;
                        float _11655 = _11651.y;
                        float _11658 = _11651.z;
                        float _11336 = mix(mix(mix(dot(_11259, float3(-1.0) + (fract(float3((_11352 + _11354) * _11357, (_11352 + _11357) * _11354, (_11354 + _11357) * _11352)) * 2.0)), dot(_11259 - float3(1.0, 0.0, 0.0), float3(-1.0) + (fract(float3((_11395 + _11397) * _11400, (_11395 + _11400) * _11397, (_11397 + _11400) * _11395)) * 2.0)), _11281), mix(dot(_11259 - float3(0.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_11438 + _11440) * _11443, (_11438 + _11443) * _11440, (_11440 + _11443) * _11438)) * 2.0)), dot(_11259 - float3(1.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_11481 + _11483) * _11486, (_11481 + _11486) * _11483, (_11483 + _11486) * _11481)) * 2.0)), _11281), _11299), mix(mix(dot(_11259 - float3(0.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_11524 + _11526) * _11529, (_11524 + _11529) * _11526, (_11526 + _11529) * _11524)) * 2.0)), dot(_11259 - float3(1.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_11567 + _11569) * _11572, (_11567 + _11572) * _11569, (_11569 + _11572) * _11567)) * 2.0)), _11281), mix(dot(_11259 - float3(0.0, 1.0, 1.0), float3(-1.0) + (fract(float3((_11610 + _11612) * _11615, (_11610 + _11615) * _11612, (_11612 + _11615) * _11610)) * 2.0)), dot(_11259 - float3(1.0), float3(-1.0) + (fract(float3((_11653 + _11655) * _11658, (_11653 + _11658) * _11655, (_11655 + _11658) * _11653)) * 2.0)), _11281), _11299), _11267.y);
                        _16076 = _16025 + fast::max(float3(0.0), ((_9475 + _16025) * _11185) * fast::clamp(powr(1.019999980926513671875 - abs(_11336), 5.0), 0.0, 1.0));
                        break;
                    } while(false);
                    bool _11704 = (_1035._m7 & 112) != int(0u);
                    bool _11708 = (_1035._m7 & 8) != int(0u);
                    bool _11711 = _1035._m13 != 0;
                    float3 _16078;
                    float3 _16079;
                    _16079 = _16076;
                    _16078 = _16022;
                    float3 _17407;
                    float3 _17408;
                    float _17553;
                    float _16226;
                    for (int _16077 = 0; _16077 < _332._m27; _16226 = _17553, _16079 = _17408, _16078 = _17407, _16077++)
                    {
                        float3 _11731 = fast::normalize(_332._m2 * float4(_332._m29[_16077]._m0.xyz, 0.0)).xyz;
                        float _11735 = dot(_11731, _16009);
                        float _16194;
                        if ((_11704 || _11708) || _11711)
                        {
                            _16194 = abs(_11735);
                        }
                        else
                        {
                            _16194 = fast::max(0.0, _11735);
                        }
                        if (_16194 <= 0.0)
                        {
                            _17553 = _16226;
                            _17408 = _16079;
                            _17407 = _16078;
                            continue;
                        }
                        float _16242;
                        if (_332._m29[_16077]._m5 > 0.0)
                        {
                            float _11851 = mix(1.0, _1622.sample(_1622Smplr, (((_3501._m0.xy + (_332._m41.xy * (_332._m41.z - _3501._m0.z))) - _332._m40.xy) * _332._m40.zw), level(0.0)).x, _332._m29[_16077]._m5 * fast::clamp(1.0 - ((_3501._m0.z - _332._m41.z) * _332._m41.w), 0.0, 1.0));
                            if (_11851 <= 0.0)
                            {
                                _17553 = _16226;
                                _17408 = _16079;
                                _17407 = _16078;
                                continue;
                            }
                            _16242 = _11851;
                        }
                        else
                        {
                            _16242 = 1.0;
                        }
                        float _16221;
                        do
                        {
                            if (_332._m29[_16077]._m3 == 0)
                            {
                                _16221 = 1.0;
                                break;
                            }
                            float2 _11903 = float2(1.0) / float2(int3(_1737.get_width(), _1737.get_height(), _1737.get_array_size()).xy);
                            bool _16213;
                            float _16222;
                            int _16197 = 0;
                            for (;;)
                            {
                                if (_16197 < _332._m29[_16077]._m3)
                                {
                                    int _11986 = _16197 / 4;
                                    int _11988 = spvSMod(_16197, 4);
                                    float4 _12004 = _332._m29[_16077]._m7[_16197] * float4(_3501._m0 + (_9421 * _332._m29[_16077]._m2[_11986][_11988]), 1.0);
                                    float _12007 = _12004.x * 0.5;
                                    float _12008 = _12007 + 0.5;
                                    float _12011 = _12004.y * 0.5;
                                    float _12012 = 0.5 - _12011;
                                    float _12014 = _12004.z;
                                    float3 _12015 = float3(_12008, _12012, _12014);
                                    float _12031 = _11903.x * 2.0;
                                    float _12032 = fast::min(fast::min(_12008, _12012), fast::min(0.5 - _12007, _12011 + 0.5)) - _12031;
                                    if ((isunordered(_12032, 0.0) || _12032 < 0.0))
                                    {
                                        _16197++;
                                        continue;
                                    }
                                    float _12080 = float(_332._m29[_16077]._m4 + _16197);
                                    int _16198;
                                    float _16199;
                                    _16199 = 0.0;
                                    _16198 = -1;
                                    float _16220;
                                    for (; _16198 <= 1; _16199 = _16220, _16198++)
                                    {
                                        _16220 = _16199;
                                        for (int _16218 = -1; _16218 <= 1; )
                                        {
                                            float4 _12107 = float4(_12015.xy + (float2(float(_16198), float(_16218)) * _11903), _12080, _12014);
                                            _16220 += _1737.sample_compare(_1737Smplr, _12107.xy, uint(rint(_12107.z)), _12014);
                                            _16218++;
                                            continue;
                                        }
                                    }
                                    float _12121 = _16199 * 0.111111111938953399658203125;
                                    int _12052 = _16197 + 1;
                                    bool _12058 = _332._m29[_16077]._m6 > 0.0;
                                    float _16200;
                                    if ((_12052 == _332._m29[_16077]._m3) && _12058)
                                    {
                                        _16200 = mix(1.0, _12121, fast::clamp(_12032 / _332._m29[_16077]._m6, 0.0, 1.0));
                                    }
                                    else
                                    {
                                        _16200 = _12121;
                                    }
                                    float _11928 = _12032 * 10.0;
                                    bool _11930 = _11928 < 1.0;
                                    bool _11937;
                                    if (_11930)
                                    {
                                        _11937 = _12052 < _332._m29[_16077]._m3;
                                    }
                                    else
                                    {
                                        _11937 = _11930;
                                    }
                                    float _16210;
                                    if (_11937)
                                    {
                                        float4 _12146 = _332._m29[_16077]._m7[_12052] * float4(_3501._m0 + (_9421 * _332._m29[_16077]._m2[_12052 / 4][spvSMod(_12052, 4)]), 1.0);
                                        float _12149 = _12146.x * 0.5;
                                        float _12150 = _12149 + 0.5;
                                        float _12153 = _12146.y * 0.5;
                                        float _12154 = 0.5 - _12153;
                                        float _12156 = _12146.z;
                                        float3 _12157 = float3(_12150, _12154, _12156);
                                        float _12174 = fast::min(fast::min(_12150, _12154), fast::min(0.5 - _12149, _12153 + 0.5)) - _12031;
                                        float _16211;
                                        if (_12174 >= 0.0)
                                        {
                                            float _12222 = float(_332._m29[_16077]._m4 + _12052);
                                            int _16205;
                                            float _16206;
                                            _16206 = 0.0;
                                            _16205 = -1;
                                            float _16217;
                                            for (; _16205 <= 1; _16206 = _16217, _16205++)
                                            {
                                                _16217 = _16206;
                                                for (int _16215 = -1; _16215 <= 1; )
                                                {
                                                    float4 _12249 = float4(_12157.xy + (float2(float(_16205), float(_16215)) * _11903), _12222, _12156);
                                                    _16217 += _1737.sample_compare(_1737Smplr, _12249.xy, uint(rint(_12249.z)), _12156);
                                                    _16215++;
                                                    continue;
                                                }
                                            }
                                            float _12263 = _16206 * 0.111111111938953399658203125;
                                            float _16207;
                                            if (((_16197 + 2) == _332._m29[_16077]._m3) && _12058)
                                            {
                                                _16207 = mix(1.0, _12263, fast::clamp(_12174 / _332._m29[_16077]._m6, 0.0, 1.0));
                                            }
                                            else
                                            {
                                                _16207 = _12263;
                                            }
                                            _16211 = mix(_16207, _16200, _11928);
                                        }
                                        else
                                        {
                                            float _16212;
                                            if (_12058)
                                            {
                                                _16212 = mix(1.0, _16200, _11928);
                                            }
                                            else
                                            {
                                                _16212 = _16200;
                                            }
                                            _16211 = _16212;
                                        }
                                        _16210 = _16211;
                                    }
                                    else
                                    {
                                        _16210 = _16200;
                                    }
                                    _16222 = _16210;
                                    _16213 = true;
                                    break;
                                }
                                else
                                {
                                    _16222 = _16226;
                                    _16213 = false;
                                    break;
                                }
                            }
                            if (_16213)
                            {
                                _16221 = _16222;
                                break;
                            }
                            _16221 = 1.0;
                            break;
                        } while(false);
                        float _11777 = _16242 * _16221;
                        if (_11777 <= 0.0)
                        {
                            _17553 = _16221;
                            _17408 = _16079;
                            _17407 = _16078;
                            continue;
                        }
                        float3 _12283 = (_332._m29[_16077]._m1.xyz * _332._m29[_16077]._m1.w) * _332._m13;
                        float3 _12296 = powr(fast::max(mix(float3(dot(_12283, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _12283, float3(_332._m14)), float3(0.0)), float3(2.2000000476837158203125));
                        float3 _12311 = fast::normalize(_11731 + _3506);
                        float _12322 = 1.0 - fast::clamp(dot(_12311, _3506), 0.0, 1.0);
                        float _12325 = _12322 * _12322;
                        _17553 = _16221;
                        _17408 = _16079 + ((_12296 * _16194) * _11777);
                        _17407 = _16078 + (((_12296 * _11777) * (_15594.xyz + (fast::max(float3(0.0), float3(fast::clamp(50.0 * fast::max(_9151, fast::max(_9153, _9155)), 0.0, 1.0)) - _15594.xyz) * ((_12325 * _12325) * _12322)))) * ((((_16008.w + 8.0) * 0.125) * powr(fast::max(0.0, dot(_12311, _16009)), _16008.w)) * _16194));
                    }
                    _16086 = _16078;
                    _16081 = _16079;
                    _16080 = _9475;
                }
                else
                {
                    _16086 = float3(0.0);
                    _16081 = float3(0.0);
                    _16080 = float3(0.0);
                }
                float3 _16095;
                float3 _16096;
                float3 _16097;
                if (_9032 > 0.0)
                {
                    float3 _9070 = float3(_9032);
                    bool _12391;
                    if (_3521)
                    {
                        _12391 = (_1035._m7 & 120) == 0;
                    }
                    else
                    {
                        _12391 = _3521;
                    }
                    float3 _12394 = fast::normalize(_3501._m1);
                    float3 _16083;
                    _16083 = float3(0.0);
                    float3 _17409;
                    for (int _16082 = 0; _16082 < _332._m27; _16083 = _17409, _16082++)
                    {
                        float _12407 = dot(_332._m29[_16082]._m0.xyz, _12394);
                        float _16172;
                        if (_12391)
                        {
                            _16172 = fast::max(0.0, _12407);
                        }
                        else
                        {
                            _16172 = abs(_12407);
                        }
                        if (_16172 <= 0.0)
                        {
                            _17409 = _16083;
                            continue;
                        }
                        float _16174;
                        if (_332._m29[_16082]._m5 > 0.0)
                        {
                            _16174 = mix(1.0, _1622.sample(_1622Smplr, (((_3501._m0.xy + (_332._m41.xy * (_332._m41.z - _3501._m0.z))) - _332._m40.xy) * _332._m40.zw), level(0.0)).x, _332._m29[_16082]._m5 * fast::clamp(1.0 - ((_3501._m0.z - _332._m41.z) * _332._m41.w), 0.0, 1.0));
                        }
                        else
                        {
                            _16174 = 1.0;
                        }
                        float _16187;
                        if (_16174 > 0.0)
                        {
                            float _16177;
                            do
                            {
                                int _12523 = _332._m29[_16082]._m3 - 1;
                                if (_12523 < 0)
                                {
                                    _16177 = 1.0;
                                    break;
                                }
                                float4 _12604 = _332._m29[_16082]._m7[_12523] * float4(_3501._m0 + (_12394 * _332._m29[_16082]._m2[_12523 / 4][spvSMod(_12523, 4)]), 1.0);
                                float _12607 = _12604.x * 0.5;
                                float _12608 = _12607 + 0.5;
                                float _12611 = _12604.y * 0.5;
                                float _12612 = 0.5 - _12611;
                                float _12614 = _12604.z;
                                float _12632 = fast::min(fast::min(_12608, _12612), fast::min(0.5 - _12607, _12611 + 0.5)) - ((float2(1.0) / float2(int3(_1737.get_width(), _1737.get_height(), _1737.get_array_size()).xy)).x * 2.0);
                                if ((isunordered(_12632, 0.0) || _12632 < 0.0))
                                {
                                    _16177 = 1.0;
                                    break;
                                }
                                float4 _12559 = float4(_12608, _12612, float(_332._m29[_16082]._m4 + _12523), _12614);
                                float _12561 = _1737.sample_compare(_1737Smplr, _12559.xy, uint(rint(_12559.z)), _12614);
                                float _16176;
                                if (_332._m29[_16082]._m6 > 0.0)
                                {
                                    _16176 = mix(1.0, _12561, fast::clamp(_12632 / _332._m29[_16082]._m6, 0.0, 1.0));
                                }
                                else
                                {
                                    _16176 = _12561;
                                }
                                _16177 = _16176;
                                break;
                            } while(false);
                            _16187 = _16174 * _16177;
                        }
                        else
                        {
                            _16187 = _16174;
                        }
                        float3 _12654 = (_332._m29[_16082]._m1.xyz * _332._m29[_16082]._m1.w) * _332._m13;
                        _17409 = _16083 + ((powr(fast::max(mix(float3(dot(_12654, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _12654, float3(_332._m14)), float3(0.0)), float3(2.2000000476837158203125)) * _16172) * _16187);
                    }
                    _16097 = mix(_16080, _3501._m9, _9070);
                    _16096 = mix(_16081, _3501._m10 + _16083, _9070);
                    _16095 = _16086 * (1.0 - _9032);
                }
                else
                {
                    _16097 = _16080;
                    _16096 = _16081;
                    _16095 = _16086;
                }
                float4 _3812 = out.m_3495;
                float3 _12688 = powr(fast::max((powr(fast::max(_3812.xyz, float3(0.0)), float3(2.2000000476837158203125)) * mix(float3(1.0), (_16097 * (1.0 - (in.m_3440 * _332._m16))) + _16096, float3(_1035._m18))) + (_16095 * _1035._m18), float3(0.0)), float3(0.4545454680919647216796875));
                out.m_3495.x = _12688.x;
                out.m_3495.y = _12688.y;
                out.m_3495.z = _12688.z;
            }
            if ((_1035._m13 & 262144) == 262144)
            {
                float4 _3838 = out.m_3495;
                float3 _3840 = _3838.xyz + (_15888.xyz * _1035._m19);
                out.m_3495.x = _3840.x;
                out.m_3495.y = _3840.y;
                out.m_3495.z = _3840.z;
            }
            float4 _3848 = out.m_3495;
            float4 _16170;
            do
            {
                float _12821 = _332._m6.w * _332._m34;
                float3 _12895 = transpose(float3x3(_332._m2[0].xyz, _332._m2[1].xyz, _332._m2[2].xyz)) * _332._m2[3].xyz;
                float3 _12896 = -_12895;
                float _12848 = _12896.z;
                float _12852 = fast::min(_12848, _3501._m0.z);
                float _12856 = fast::max(_12848, _3501._m0.z);
                float _12859 = _12856 - _12852;
                float _16147;
                if (_12859 > 1.0)
                {
                    _16147 = ((fast::min(_12856, _332._m35) - fast::min(_12852, _332._m35)) + (_332._m37 * (exp((-fast::max(fast::max(_12852, _332._m35) - _332._m35, 0.0)) / _332._m37) - exp((-fast::max(fast::max(_12856, _332._m35) - _332._m35, 0.0)) / _332._m37)))) / _12859;
                }
                else
                {
                    _16147 = exp((-fast::max((0.5 * (_12852 + _12856)) - _332._m35, 0.0)) / _332._m37);
                }
                float _12835 = _12821 * smoothstep(_332._m7.x, fast::max(_332._m7.y, _332._m7.x + 1.0), _3511 * mix(_16147, 1.0, _332._m36));
                float _16152;
                do
                {
                    if (_332._m6.w <= 0.0)
                    {
                        _16152 = 0.0;
                        break;
                    }
                    float _16148;
                    do
                    {
                        if (_332._m28.y <= 0.0)
                        {
                            _16148 = 0.0;
                            break;
                        }
                        _16148 = smoothstep(_332._m28.x, fast::max(_332._m28.y, _332._m28.x + 1.0), distance(_12896, _3501._m0));
                        break;
                    } while(false);
                    float _16151;
                    do
                    {
                        if (_332._m7.w <= 0.0)
                        {
                            _16151 = 0.0;
                            break;
                        }
                        float _16150;
                        _16150 = 0.0;
                        for (int _16149 = 0; _16149 < 16; )
                        {
                            float2 _13063 = mix(_12896.xy, _3501._m0.xy, float2((float(_16149) + 0.5) * 0.0625));
                            float2 _13074 = fast::min(_13063 - _332._m8.xy, _332._m8.zw - _13063);
                            _16150 += (1.0 - smoothstep(0.0, _332._m7.w, fast::min(_13074.x, _13074.y)));
                            _16149++;
                            continue;
                        }
                        _16151 = 1.0 - exp(-(((_16150 * 0.375) * distance(_12896.xy, _3501._m0.xy)) / _332._m7.w));
                        break;
                    } while(false);
                    _16152 = _332._m6.w * fast::max(_16148, _16151);
                    break;
                } while(false);
                float _16159;
                if ((_1035._m13 & 16777216) == 16777216)
                {
                    _16159 = 1.0 - smoothstep(_1035._m23, _1035._m24, _3511);
                }
                else
                {
                    _16159 = 1.0;
                }
                if ((_1035._m13 & 67108864) == 67108864)
                {
                    float3 _12730 = mix(_3848.xyz, _332._m6.xyz, float3(_12835));
                    float4 _15839;
                    _15839.x = _12730.x;
                    _15839.y = _12730.y;
                    _15839.z = _12730.z;
                    float3 _13114 = fast::normalize(_3501._m0 + _12895);
                    float4 _13148 = _905.sample(_905Smplr, float3(-_13114.x, _13114.yz));
                    float _13171 = fast::max(dot(_13114, _332._m31.xyz), 0.0);
                    float _13175 = 1.0 - abs(_13114.z);
                    float _16165;
                    do
                    {
                        if (_332._m7.z <= 0.0)
                        {
                            _16165 = 0.0;
                            break;
                        }
                        float3 _13230 = fast::normalize(_13114);
                        float _13232 = _13230.z;
                        float _16164;
                        if (_13232 > 0.0)
                        {
                            _16164 = fast::clamp((fast::max(_332._m35 - _12848, 0.0) + (_332._m37 * exp((-fast::max(fast::max(_12848, _332._m35) - _332._m35, 0.0)) / _332._m37))) / (_13232 * _332._m7.y), 0.0, 1.0);
                        }
                        else
                        {
                            _16164 = 1.0;
                        }
                        _16165 = (_12821 * (1.0 - smoothstep(0.0, _332._m7.z, _13232))) * mix(_16164, 1.0, _332._m36);
                        break;
                    } while(false);
                    _16170 = float4(mix(_15839.xyz, mix((_13148.xyz * _332._m30.xyz) + (_332._m33.xyz * ((((((_13171 * _13171) * _13171) * _13171) * _13175) * _13175) + (0.5 * powr(_13171, 64.0)))), _332._m6.xyz, float3(fast::max(_16165, _332._m6.w * _332._m30.w))), float3(_16152)), _3848.w * _16159);
                    break;
                }
                float4 _16171;
                if (_1035._m25 < 0.0)
                {
                    if (_16159 < 0.5)
                    {
                        discard_fragment();
                    }
                    float3 _12771 = mix(_3848.xyz, _332._m6.xyz, float3(_12835));
                    float4 _15861 = _3848;
                    _15861.x = _12771.x;
                    _15861.y = _12771.y;
                    _15861.z = _12771.z;
                    float3 _13315 = fast::normalize(_3501._m0 + _12895);
                    float4 _13349 = _905.sample(_905Smplr, float3(-_13315.x, _13315.yz));
                    float _13372 = fast::max(dot(_13315, _332._m31.xyz), 0.0);
                    float _13376 = 1.0 - abs(_13315.z);
                    float _16161;
                    do
                    {
                        if (_332._m7.z <= 0.0)
                        {
                            _16161 = 0.0;
                            break;
                        }
                        float3 _13431 = fast::normalize(_13315);
                        float _13433 = _13431.z;
                        float _16160;
                        if (_13433 > 0.0)
                        {
                            _16160 = fast::clamp((fast::max(_332._m35 - _12848, 0.0) + (_332._m37 * exp((-fast::max(fast::max(_12848, _332._m35) - _332._m35, 0.0)) / _332._m37))) / (_13433 * _332._m7.y), 0.0, 1.0);
                        }
                        else
                        {
                            _16160 = 1.0;
                        }
                        _16161 = (_12821 * (1.0 - smoothstep(0.0, _332._m7.z, _13433))) * mix(_16160, 1.0, _332._m36);
                        break;
                    } while(false);
                    float3 _12784 = mix(_15861.xyz, mix((_13349.xyz * _332._m30.xyz) + (_332._m33.xyz * ((((((_13372 * _13372) * _13372) * _13372) * _13376) * _13376) + (0.5 * powr(_13372, 64.0)))), _332._m6.xyz, float3(fast::max(_16161, _332._m6.w * _332._m30.w))), float3(_16152));
                    float4 _15874 = _15861;
                    _15874.x = _12784.x;
                    _15874.y = _12784.y;
                    _15874.z = _12784.z;
                    _16171 = _15874;
                }
                else
                {
                    _16171 = mix(float4(_1035._m25, _1035._m25, _1035._m25, _1035._m26), _3848, float4(((1.0 - _12835) * (1.0 - _16152)) * _16159));
                }
                _16170 = _16171;
                break;
            } while(false);
            out.m_3495 = _16170;
        }
        if (_332._m26 == 1)
        {
            float3 _16892;
            do
            {
                int3 _13560 = clamp(int3(floor(((_3501._m0 - _332._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_332._m5._m3.xyz) - int3(1));
                int _13587 = (((((_13560.z * int(_332._m5._m3.y)) + _13560.y) * int(_332._m5._m3.x)) + _13560.x) * 2) + 1;
                if (_1354._m0[_13587] < 3)
                {
                    _16892 = float3(0.0, 0.20000000298023223876953125, 1.0);
                    break;
                }
                else
                {
                    if (_1354._m0[_13587] < 6)
                    {
                        _16892 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                        break;
                    }
                    else
                    {
                        if (_1354._m0[_13587] < 9)
                        {
                            _16892 = float3(1.0, 0.60000002384185791015625, 0.0);
                            break;
                        }
                    }
                }
                _16892 = float3(1.0, 0.100000001490116119384765625, 0.0);
                break;
            } while(false);
            out.m_3495.x = _16892.x;
            out.m_3495.y = _16892.y;
            out.m_3495.z = _16892.z;
        }
        break;
    } while(false);
    return out;
}


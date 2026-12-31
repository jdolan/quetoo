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

struct _262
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

struct _329
{
    float4 _m0;
    float4 _m1;
    float4 _m2;
    float4 _m3;
};

struct _334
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

struct _336
{
    int4 _m0;
    float4x4 _m1;
    float4x4 _m2;
    float4x4 _m3;
    float4x4 _m4;
    _329 _m5;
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
    _334 _m29[2];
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

struct _1039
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

struct _1384
{
    int _m0[1];
};

struct _1401
{
    int _m0[1];
};

struct _3000
{
    float4 _m0;
    float4 _m1;
    float2 _m2;
};

struct _3002
{
    int _m0;
    _3000 _m1[1];
};

struct _3032
{
    int _m0;
    _3000 _m1[1];
};

struct _3039
{
    uint4 _m0[4];
    float _m1;
};

constant float _16419 = {};
constant float3 _16428 = {};
constant float4 _16453 = {};
constant float4 _18455 = {};

constant spvUnsafeArray<float2, 16> _2621 = spvUnsafeArray<float2, 16>({ float2(0.2770744860172271728515625, 0.69514548778533935546875), float2(-0.59327852725982666015625, -0.1203283965587615966796875), float2(0.449474990367889404296875, 0.246909797191619873046875), float2(-0.1460638940334320068359375, -0.5679666996002197265625), float2(0.64004981517791748046875, -0.407194793224334716796875), float2(-0.3631913959980010986328125, 0.79357779026031494140625), float2(0.124885700643062591552734375, -0.897523820400238037109375), float2(-0.7720317840576171875, 0.443845808506011962890625), float2(0.88518059253692626953125, 0.1653372943401336669921875), float2(-0.52380120754241943359375, -0.726029574871063232421875), float2(0.3642682135105133056640625, 0.596805393695831298828125), float2(-0.833170115947723388671875, -0.33283460140228271484375), float2(0.552725970745086669921875, -0.698580920696258544921875), float2(-0.24071229994297027587890625, 0.3153156936168670654296875), float2(0.72694051265716552734375, -0.14306400716304779052734375), float2(-0.64446747303009033203125, 0.64446747303009033203125) });

struct main0_out
{
    float4 m_3612 [[color(0)]];
    float m_3573 [[color(1)]];
};

struct main0_in
{
    float3 m_3618_m0 [[user(locn0)]];
    float3 m_3618_m1 [[user(locn1)]];
    float3 m_3618_m2 [[user(locn2)]];
    float3 m_3618_m3 [[user(locn3)]];
    float3 m_3618_m4 [[user(locn4)]];
    float3 m_3618_m5 [[user(locn5)]];
    float2 m_3618_m6 [[user(locn6)]];
    float3 m_3618_m7 [[user(locn7)]];
    float4 m_3618_m8 [[user(locn8)]];
    float3 m_3618_m9 [[user(locn9)]];
    float3 m_3618_m10 [[user(locn10)]];
    float m_3618_m11 [[user(locn11)]];
    float m_3576 [[user(locn12), flat]];
    float m_3451 [[user(locn13)]];
};

fragment main0_out main0(main0_in in [[stage_in]], constant _336& _338 [[buffer(0)]], constant _3039& _3041 [[buffer(1)]], constant _1039& _1041 [[buffer(2)]], const device _3002& _3004 [[buffer(3)]], const device _3032& _3034 [[buffer(4)]], const device _1384& _1386 [[buffer(5)]], const device _1401& _1403 [[buffer(6)]], texture2d_array<float> _1016 [[texture(0)]], depth2d<float> _2354 [[texture(1)]], depth2d<float> _2365 [[texture(2)]], depth2d<float> _2376 [[texture(3)]], depth2d<float> _2387 [[texture(4)]], depth2d<float> _2398 [[texture(5)]], depth2d<float> _2405 [[texture(6)]], texture3d<float> _1460 [[texture(7)]], texture3d<float> _1475 [[texture(8)]], texturecube<float> _911 [[texture(9)]], texture2d<float> _1178 [[texture(10)]], texture2d<float> _1182 [[texture(11)]], depth2d_array<float> _1924 [[texture(12)]], texture2d<float> _1809 [[texture(13)]], texture2d<float> _1537 [[texture(14)]], sampler _1016Smplr [[sampler(0)]], sampler _2354Smplr [[sampler(1)]], sampler _2365Smplr [[sampler(2)]], sampler _2376Smplr [[sampler(3)]], sampler _2387Smplr [[sampler(4)]], sampler _2398Smplr [[sampler(5)]], sampler _2405Smplr [[sampler(6)]], sampler _1460Smplr [[sampler(7)]], sampler _1475Smplr [[sampler(8)]], sampler _911Smplr [[sampler(9)]], sampler _1178Smplr [[sampler(10)]], sampler _1182Smplr [[sampler(11)]], sampler _1924Smplr [[sampler(12)]], sampler _1809Smplr [[sampler(13)]], sampler _1537Smplr [[sampler(14)]], float4 gl_FragCoord [[position]])
{
    main0_out out = {};
    _262 _3618 = {};
    _3618._m0 = in.m_3618_m0;
    _3618._m1 = in.m_3618_m1;
    _3618._m2 = in.m_3618_m2;
    _3618._m3 = in.m_3618_m3;
    _3618._m4 = in.m_3618_m4;
    _3618._m5 = in.m_3618_m5;
    _3618._m6 = in.m_3618_m6;
    _3618._m7 = in.m_3618_m7;
    _3618._m8 = in.m_3618_m8;
    _3618._m9 = in.m_3618_m9;
    _3618._m10 = in.m_3618_m10;
    _3618._m11 = in.m_3618_m11;
    do
    {
        out.m_3573 = gl_FragCoord.z;
        bool _3578 = in.m_3576 > 0.0;
        bool _3587;
        if (_3578)
        {
            _3587 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy, float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) < in.m_3576;
        }
        else
        {
            _3587 = _3578;
        }
        if (_3587)
        {
            discard_fragment();
        }
        bool _3592 = in.m_3576 < 0.0;
        bool _3602;
        if (_3592)
        {
            _3602 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy, float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) >= (1.0 + in.m_3576);
        }
        else
        {
            _3602 = _3592;
        }
        if (_3602)
        {
            discard_fragment();
        }
        if (_338._m25 != 0)
        {
            out.m_3612 = float4(1.0);
            break;
        }
        float3 _3623 = fast::normalize(-_3618._m2);
        float _3628 = length(_3618._m2);
        bool _3638 = _1041._m14 == 0;
        if (_3638)
        {
            float3 _4094 = float3(_3618._m6, 0.0);
            float4 _4095 = _1016.sample(_1016Smplr, _4094.xy, uint(rint(_4094.z)));
            float4 _17249;
            do
            {
                if (int3(_1016.get_width(), _1016.get_height(), _1016.get_array_size()).z < 4)
                {
                    _17249 = float4(0.0);
                    break;
                }
                float3 _4112 = float3(_3618._m6, 3.0);
                _17249 = _1016.sample(_1016Smplr, _4112.xy, uint(rint(_4112.z)));
                break;
            } while(false);
            float3 _3658 = _4095.xyz * (1.0 - _17249.w);
            _4095.x = _3658.x;
            _4095.y = _3658.y;
            _4095.z = _3658.z;
            float3 _3677 = _4095.xyz + ((_1041._m34[0] * _17249.x).xyz * _17249.w);
            float4 _15773 = _4095;
            _15773.x = _3677.x;
            _15773.y = _3677.y;
            _15773.z = _3677.z;
            float3 _3696 = _15773.xyz + ((_1041._m34[1] * _17249.y).xyz * _17249.w);
            float4 _15781 = _15773;
            _15781.x = _3696.x;
            _15781.y = _3696.y;
            _15781.z = _3696.z;
            float3 _3715 = _15781.xyz + ((_1041._m34[2] * _17249.z).xyz * _17249.w);
            float4 _15789 = _15781;
            _15789.x = _3715.x;
            _15789.y = _3715.y;
            _15789.z = _3715.z;
            float4 _17253;
            if (_338._m26 == 2)
            {
                float3 _17251;
                do
                {
                    int3 _4175 = clamp(int3(floor(((_3618._m0 - _338._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_338._m5._m3.xyz) - int3(1));
                    int _4202 = (((((_4175.z * int(_338._m5._m3.y)) + _4175.y) * int(_338._m5._m3.x)) + _4175.x) * 2) + 1;
                    if (_1386._m0[_4202] < 3)
                    {
                        _17251 = float3(0.0, 0.20000000298023223876953125, 1.0);
                        break;
                    }
                    else
                    {
                        if (_1386._m0[_4202] < 6)
                        {
                            _17251 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                            break;
                        }
                        else
                        {
                            if (_1386._m0[_4202] < 9)
                            {
                                _17251 = float3(1.0, 0.60000002384185791015625, 0.0);
                                break;
                            }
                        }
                    }
                    _17251 = float3(1.0, 0.100000001490116119384765625, 0.0);
                    break;
                } while(false);
                float3 _4124 = _17251 * (0.5 + dot(_15789.xyz, float3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625)));
                float4 _15798 = _15789;
                _15798.x = _4124.x;
                _15798.y = _4124.y;
                _15798.z = _4124.z;
                _17253 = _15798;
            }
            else
            {
                _17253 = _15789;
            }
            out.m_3612 = _17253 * _3618._m8;
            float _4244 = fast::clamp((_3628 - _338._m17) * 0.0078125, 0.0, 1.0);
            float3 _17376;
            float3 _17377;
            float3 _17382;
            float4 _17397;
            float3 _17401;
            if (_4244 < 1.0)
            {
                float4 _17304;
                float3 _17305;
                if ((_1041._m14 & 131072) == 131072)
                {
                    _17305 = fast::normalize(_3618._m3);
                    _17304 = float4(_17253.xyz, powr(1.0 + _1041._m11, 4.0));
                }
                else
                {
                    float3 _4376 = float3(_3618._m6, 1.0);
                    float3 _4387 = float3(_1041._m9, _1041._m9, 1.0);
                    float3 _4412 = float3(_3618._m6, 2.0);
                    float4 _4413 = _1016.sample(_1016Smplr, _4412.xy, uint(rint(_4412.z)));
                    float3 _4418 = _4413.xyz * _1041._m10;
                    float4 _15804;
                    _15804.x = _4418.x;
                    _15804.y = _4418.y;
                    _15804.z = _4418.z;
                    float2 _4445;
                    _4445.x = _1016.calculate_clamped_lod(_1016Smplr, _3618._m6);
                    _4445.y = _1016.calculate_unclamped_lod(_1016Smplr, _3618._m6);
                    float _4467 = powr(1.0 + (_1041._m11 * _4413.w), 4.0);
                    _17305 = fast::normalize(float3x3(_3618._m4, _3618._m5, _3618._m3) * (((_1016.sample(_1016Smplr, _4376.xy, uint(rint(_4376.z))).xyz * 2.0) - float3(1.0)) * _4387));
                    _17304 = float4(_15804.xyz * powr((_4467 + 8.0) / (powr(1.0 + _1041._m11, 4.0) + 8.0), 0.4545454680919647216796875), _4467 * fast::min(1.0 / (1.0 + (_4467 * ((1.0 / fast::clamp(length(((_1016.sample(_1016Smplr, _4376.xy, uint(rint(_4376.z)), level(0.0)).xyz * 2.0) - float3(1.0)) * _4387), 0.0, 1.0)) - 1.0))), 1.0 / (1.0 + (_4467 * ((1.0 / fast::clamp(length(((_1016.sample(_1016Smplr, _4376.xy, uint(rint(_4376.z)), level(fast::max(1.0, _4445.x))).xyz * 2.0) - float3(1.0)) * _4387), 0.0, 1.0)) - 1.0)))));
                }
                float3 _4538 = powr(fast::max(_17304.xyz, float3(0.0)), float3(2.2000000476837158203125));
                float4 _15819 = _17304;
                _15819.x = _4538.x;
                _15819.y = _4538.y;
                _15819.z = _4538.z;
                float _4546 = fract(sin(dot(_3618._m0, float3(12.98980045318603515625, 78.233001708984375, 45.16400146484375))) * 43758.546875) * 6.28318500518798828125;
                float _4256 = sin(_4546);
                float _4258 = cos(_4546);
                float3 _4661 = fast::normalize(_3618._m1);
                float _4682 = 0.5 * _4661.z;
                float4 _4720 = _1475.sample(_1475Smplr, _3618._m7);
                float4 _4727 = _1475.sample(_1475Smplr, _3618._m7);
                float _4692 = fast::max(0.25, _4720.y) * (1.0 - (_4727.x * _338._m16));
                float3 _17307;
                _17307 = float3(0.0);
                for (int _17306 = 0; _17306 < _338._m27; )
                {
                    float3 _4780 = (_338._m29[_17306]._m1.xyz * _338._m29[_17306]._m1.w) * _338._m13;
                    _17307 += (powr(fast::max(mix(float3(dot(_4780, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _4780, float3(_338._m14)), float3(0.0)), float3(2.2000000476837158203125)) * fast::max(_338._m29[_17306]._m0.z, 0.0));
                    _17306++;
                    continue;
                }
                float3 _4715 = (powr(fast::max((powr(float3(2.0) + _911.sample(_911Smplr, _4661, level(6.0)).xyz, float3(2.0)) * float3(_338._m12)) * _4692, float3(0.0)), float3(2.2000000476837158203125)) * mix(0.5, 1.0, 0.5 + _4682)) + (((_17307 * float3(0.1500000059604644775390625, 0.1599999964237213134765625, 0.0900000035762786865234375)) * powr(fast::max(float3(_4692), float3(0.0)), float3(2.2000000476837158203125))) * (0.5 - _4682));
                float3 _17319;
                float3 _17322;
                if (_338._m23 == 0)
                {
                    int3 _4821 = clamp(int3(floor(((_3618._m0 - _338._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_338._m5._m3.xyz) - int3(1));
                    int _4842 = ((((_4821.z * int(_338._m5._m3.y)) + _4821.y) * int(_338._m5._m3.x)) + _4821.x) * 2;
                    int _4848 = _4842 + 1;
                    float3 _17320;
                    float3 _17323;
                    _17323 = float3(0.0);
                    _17320 = float3(0.0);
                    float3 _17995;
                    float3 _17996;
                    for (int _17308 = 0; _17308 < _1386._m0[_4848]; _17323 = _17996, _17320 = _17995, _17308++)
                    {
                        int _4591 = _1386._m0[_4842] + _17308;
                        do
                        {
                            float3 _4885 = _3004._m1[_1403._m0[_4591]]._m0.xyz - _3618._m0;
                            float _4894 = fast::clamp(1.0 - (length(_4885) / _3004._m1[_1403._m0[_4591]]._m0.w), 0.0, 1.0);
                            if (_4894 <= 0.0)
                            {
                                _17996 = _17323;
                                _17995 = _17320;
                                break;
                            }
                            float3 _4908 = fast::normalize(_338._m2 * float4(_4885, 0.0)).xyz;
                            float _4923 = dot(_4908, _17305);
                            float _17843;
                            if ((((_1041._m7 & 112) != int(0u)) || ((_1041._m7 & 8) != int(0u))) || (_1041._m14 != 0))
                            {
                                _17843 = abs(_4923);
                            }
                            else
                            {
                                _17843 = fast::max(0.0, _4923);
                            }
                            if ((_4894 * _17843) <= 0.0)
                            {
                                _17996 = _17323;
                                _17995 = _17320;
                                break;
                            }
                            float3 _4995 = (_3004._m1[_1403._m0[_4591]]._m1.xyz * _3004._m1[_1403._m0[_4591]]._m1.w) * _338._m13;
                            float3 _5008 = powr(fast::max(mix(float3(dot(_4995, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _4995, float3(_338._m14)) * _4894, float3(0.0)), float3(2.2000000476837158203125));
                            float _17901;
                            do
                            {
                                if (_3004._m1[_1403._m0[_4591]]._m2.x < 0.0)
                                {
                                    _17901 = 1.0;
                                    break;
                                }
                                float2 _5071 = float2(int2(_2354.get_width(), _2354.get_height()));
                                float2 _5078 = _3004._m1[_1403._m0[_4591]]._m2 / _5071;
                                float3 _5088 = _3618._m0 - _3004._m1[_1403._m0[_4591]]._m0.xyz;
                                float _5100 = ((_3004._m1[_1403._m0[_4591]]._m0.w * 3.0) * (length(_5088) / _3004._m1[_1403._m0[_4591]]._m0.w)) * 0.004999999888241291046142578125;
                                float3 _5122 = (_3618._m0 + ((_3618._m1 * _5100) * (1.0 - fast::max(dot(_3618._m1, fast::normalize(-_5088)), 0.0)))) - _3004._m1[_1403._m0[_4591]]._m0.xyz;
                                float _5128 = length(_5122) / _3004._m1[_1403._m0[_4591]]._m0.w;
                                float3 _5259 = abs(_5122);
                                float _5261 = _5259.x;
                                float _5263 = _5259.y;
                                bool _5264 = _5261 >= _5263;
                                bool _5272;
                                if (_5264)
                                {
                                    _5272 = _5261 >= _5259.z;
                                }
                                else
                                {
                                    _5272 = _5264;
                                }
                                int _17846;
                                if (_5272)
                                {
                                    _17846 = (_5122.x > 0.0) ? 0 : 1;
                                }
                                else
                                {
                                    bool _5298 = _5263 >= _5261;
                                    bool _5306;
                                    if (_5298)
                                    {
                                        _5306 = _5263 >= _5259.z;
                                    }
                                    else
                                    {
                                        _5306 = _5298;
                                    }
                                    int _17848;
                                    if (_5306)
                                    {
                                        _17848 = (_5122.y > 0.0) ? 2 : 3;
                                    }
                                    else
                                    {
                                        _17848 = (_5122.z > 0.0) ? 4 : 5;
                                    }
                                    _17846 = _17848;
                                }
                                float3 _17851;
                                float3 _17856;
                                if (_17846 == 0)
                                {
                                    _17856 = float3(0.0, -1.0, 0.0);
                                    _17851 = float3(0.0, 0.0, -1.0);
                                }
                                else
                                {
                                    float3 _17852;
                                    float3 _17857;
                                    if (_17846 == 1)
                                    {
                                        _17857 = float3(0.0, -1.0, 0.0);
                                        _17852 = float3(0.0, 0.0, 1.0);
                                    }
                                    else
                                    {
                                        float3 _17853;
                                        float3 _17858;
                                        if (_17846 == 2)
                                        {
                                            _17858 = float3(0.0, 0.0, 1.0);
                                            _17853 = float3(1.0, 0.0, 0.0);
                                        }
                                        else
                                        {
                                            bool _5370 = _17846 == 3;
                                            float3 _17854;
                                            if (_5370)
                                            {
                                                _17854 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                _17854 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_17846 == 4));
                                            }
                                            _17858 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_5370));
                                            _17853 = _17854;
                                        }
                                        _17857 = _17858;
                                        _17852 = _17853;
                                    }
                                    _17856 = _17857;
                                    _17851 = _17852;
                                }
                                float2 _5140 = float2(0.5) / _5071;
                                float2 _5143 = _5078 + _5140;
                                float2 _5149 = (_5078 + float2(0.03125)) - _5140;
                                float _5156 = _4894 * fast::clamp(1.0 - (_3628 * 0.00048828125), 0.0, 1.0);
                                int _17861;
                                if (_5156 > 0.300000011920928955078125)
                                {
                                    _17861 = 1;
                                }
                                else
                                {
                                    _17861 = (_5156 > 0.100000001490116119384765625) ? 2 : 4;
                                }
                                int _5169 = max(1, (_338._m18 / _17861));
                                float _17863;
                                _17863 = 0.0;
                                float _5243;
                                for (int _17862 = 0; _17862 < _5169; _17863 = _5243, _17862++)
                                {
                                    float3 _5215 = _5122 + (((_17851 * ((_4258 * _2621[_17862].x) - (_4256 * _2621[_17862].y))) - (_17856 * ((_4256 * _2621[_17862].x) + (_4258 * _2621[_17862].y)))) * _5100);
                                    float3 _5387 = abs(_5215);
                                    float _5389 = _5387.x;
                                    float _5391 = _5387.y;
                                    bool _5392 = _5389 >= _5391;
                                    bool _5400;
                                    if (_5392)
                                    {
                                        _5400 = _5389 >= _5387.z;
                                    }
                                    else
                                    {
                                        _5400 = _5392;
                                    }
                                    float _17864;
                                    float _17869;
                                    float _17874;
                                    int _17879;
                                    if (_5400)
                                    {
                                        bool _5406 = _5215.x > 0.0;
                                        float _17865;
                                        if (_5406)
                                        {
                                            _17865 = -_5215.z;
                                        }
                                        else
                                        {
                                            _17865 = _5215.z;
                                        }
                                        _17879 = _5406 ? 0 : 1;
                                        _17874 = _5389;
                                        _17869 = -_5215.y;
                                        _17864 = _17865;
                                    }
                                    else
                                    {
                                        bool _5426 = _5391 >= _5389;
                                        bool _5434;
                                        if (_5426)
                                        {
                                            _5434 = _5391 >= _5387.z;
                                        }
                                        else
                                        {
                                            _5434 = _5426;
                                        }
                                        float _17866;
                                        float _17871;
                                        float _17876;
                                        int _17881;
                                        if (_5434)
                                        {
                                            bool _5440 = _5215.y > 0.0;
                                            float _17872;
                                            if (_5440)
                                            {
                                                _17872 = _5215.z;
                                            }
                                            else
                                            {
                                                _17872 = -_5215.z;
                                            }
                                            _17881 = _5440 ? 2 : 3;
                                            _17876 = _5391;
                                            _17871 = _17872;
                                            _17866 = _5215.x;
                                        }
                                        else
                                        {
                                            bool _5458 = _5215.z > 0.0;
                                            float _17868;
                                            if (_5458)
                                            {
                                                _17868 = _5215.x;
                                            }
                                            else
                                            {
                                                _17868 = -_5215.x;
                                            }
                                            _17881 = _5458 ? 4 : 5;
                                            _17876 = _5387.z;
                                            _17871 = -_5215.y;
                                            _17866 = _17868;
                                        }
                                        _17879 = _17881;
                                        _17874 = _17876;
                                        _17869 = _17871;
                                        _17864 = _17866;
                                    }
                                    float2 _5483 = (float2(_17864, _17869) / float2(2.0 * _17874)) + float2(0.5);
                                    _5483.y = 1.0 - _5483.y;
                                    float3 _5239 = float3(fast::clamp(_5078 + (_5483 * float2(0.03125)), _5143, _5149), _5128);
                                    float _17884;
                                    do
                                    {
                                        if (_17879 == 0)
                                        {
                                            _17884 = _2354.sample_compare(_2354Smplr, _5239.xy, _5128);
                                            break;
                                        }
                                        else
                                        {
                                            if (_17879 == 1)
                                            {
                                                _17884 = _2365.sample_compare(_2365Smplr, _5239.xy, _5128);
                                                break;
                                            }
                                            else
                                            {
                                                if (_17879 == 2)
                                                {
                                                    _17884 = _2376.sample_compare(_2376Smplr, _5239.xy, _5128);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_17879 == 3)
                                                    {
                                                        _17884 = _2387.sample_compare(_2387Smplr, _5239.xy, _5128);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_17879 == 4)
                                                        {
                                                            _17884 = _2398.sample_compare(_2398Smplr, _5239.xy, _5128);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            _17884 = _2405.sample_compare(_2405Smplr, _5239.xy, _5128);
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
                                    _5243 = _17863 + _17884;
                                }
                                _17901 = _17863 / float(_5169);
                                break;
                            } while(false);
                            if (_17901 <= 0.0)
                            {
                                _17996 = _17323;
                                _17995 = _17320;
                                break;
                            }
                            _17996 = _17323 + ((_5008 * _17843) * _17901);
                            _17995 = _17320 + (((_5008 * _17901) * _15819.xyz) * powr(fast::max(0.0, dot(fast::normalize(_4908 + _3623), _17305)), _17304.w));
                            break;
                        } while(false);
                    }
                    _17322 = _17323;
                    _17319 = _17320;
                }
                else
                {
                    _17322 = float3(0.0);
                    _17319 = float3(0.0);
                }
                float3 _17318;
                float3 _17321;
                _17321 = _17322;
                _17318 = _17319;
                spvUnsafeArray<uint4, 4> _4559;
                float3 _18188;
                float3 _18189;
                for (int _17309 = 0; _17309 < _3034._m0; _17321 = _18189, _17318 = _18188, _17309++)
                {
                    _4559[0] = _3041._m0[0u];
                    _4559[1] = _3041._m0[1u];
                    _4559[2] = _3041._m0[2u];
                    _4559[3] = _3041._m0[3u];
                    if ((_4559[_17309 >> 7][(_17309 >> 5) & 3] & (1u << uint(_17309 & 31))) != 0u)
                    {
                        float3 _17815;
                        float3 _17816;
                        do
                        {
                            float3 _5609 = _3034._m1[_17309]._m0.xyz - _3618._m0;
                            float _5618 = fast::clamp(1.0 - (length(_5609) / _3034._m1[_17309]._m0.w), 0.0, 1.0);
                            if (_5618 <= 0.0)
                            {
                                _17816 = _17321;
                                _17815 = _17318;
                                break;
                            }
                            float3 _5632 = fast::normalize(_338._m2 * float4(_5609, 0.0)).xyz;
                            float _5647 = dot(_5632, _17305);
                            float _17663;
                            if ((((_1041._m7 & 112) != int(0u)) || ((_1041._m7 & 8) != int(0u))) || (_1041._m14 != 0))
                            {
                                _17663 = abs(_5647);
                            }
                            else
                            {
                                _17663 = fast::max(0.0, _5647);
                            }
                            if ((_5618 * _17663) <= 0.0)
                            {
                                _17816 = _17321;
                                _17815 = _17318;
                                break;
                            }
                            float3 _5719 = (_3034._m1[_17309]._m1.xyz * _3034._m1[_17309]._m1.w) * _338._m13;
                            float3 _5732 = powr(fast::max(mix(float3(dot(_5719, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _5719, float3(_338._m14)) * _5618, float3(0.0)), float3(2.2000000476837158203125));
                            float _17721;
                            do
                            {
                                if (_3034._m1[_17309]._m2.x < 0.0)
                                {
                                    _17721 = 1.0;
                                    break;
                                }
                                float2 _5795 = float2(int2(_2354.get_width(), _2354.get_height()));
                                float2 _5802 = _3034._m1[_17309]._m2 / _5795;
                                float3 _5812 = _3618._m0 - _3034._m1[_17309]._m0.xyz;
                                float _5824 = ((_3034._m1[_17309]._m0.w * 3.0) * (length(_5812) / _3034._m1[_17309]._m0.w)) * 0.004999999888241291046142578125;
                                float3 _5846 = (_3618._m0 + ((_3618._m1 * _5824) * (1.0 - fast::max(dot(_3618._m1, fast::normalize(-_5812)), 0.0)))) - _3034._m1[_17309]._m0.xyz;
                                float _5852 = length(_5846) / _3034._m1[_17309]._m0.w;
                                float3 _5983 = abs(_5846);
                                float _5985 = _5983.x;
                                float _5987 = _5983.y;
                                bool _5988 = _5985 >= _5987;
                                bool _5996;
                                if (_5988)
                                {
                                    _5996 = _5985 >= _5983.z;
                                }
                                else
                                {
                                    _5996 = _5988;
                                }
                                int _17666;
                                if (_5996)
                                {
                                    _17666 = (_5846.x > 0.0) ? 0 : 1;
                                }
                                else
                                {
                                    bool _6022 = _5987 >= _5985;
                                    bool _6030;
                                    if (_6022)
                                    {
                                        _6030 = _5987 >= _5983.z;
                                    }
                                    else
                                    {
                                        _6030 = _6022;
                                    }
                                    int _17668;
                                    if (_6030)
                                    {
                                        _17668 = (_5846.y > 0.0) ? 2 : 3;
                                    }
                                    else
                                    {
                                        _17668 = (_5846.z > 0.0) ? 4 : 5;
                                    }
                                    _17666 = _17668;
                                }
                                float3 _17671;
                                float3 _17676;
                                if (_17666 == 0)
                                {
                                    _17676 = float3(0.0, -1.0, 0.0);
                                    _17671 = float3(0.0, 0.0, -1.0);
                                }
                                else
                                {
                                    float3 _17672;
                                    float3 _17677;
                                    if (_17666 == 1)
                                    {
                                        _17677 = float3(0.0, -1.0, 0.0);
                                        _17672 = float3(0.0, 0.0, 1.0);
                                    }
                                    else
                                    {
                                        float3 _17673;
                                        float3 _17678;
                                        if (_17666 == 2)
                                        {
                                            _17678 = float3(0.0, 0.0, 1.0);
                                            _17673 = float3(1.0, 0.0, 0.0);
                                        }
                                        else
                                        {
                                            bool _6094 = _17666 == 3;
                                            float3 _17674;
                                            if (_6094)
                                            {
                                                _17674 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                _17674 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_17666 == 4));
                                            }
                                            _17678 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_6094));
                                            _17673 = _17674;
                                        }
                                        _17677 = _17678;
                                        _17672 = _17673;
                                    }
                                    _17676 = _17677;
                                    _17671 = _17672;
                                }
                                float2 _5864 = float2(0.5) / _5795;
                                float2 _5867 = _5802 + _5864;
                                float2 _5873 = (_5802 + float2(0.03125)) - _5864;
                                float _5880 = _5618 * fast::clamp(1.0 - (_3628 * 0.00048828125), 0.0, 1.0);
                                int _17681;
                                if (_5880 > 0.300000011920928955078125)
                                {
                                    _17681 = 1;
                                }
                                else
                                {
                                    _17681 = (_5880 > 0.100000001490116119384765625) ? 2 : 4;
                                }
                                int _5893 = max(1, (_338._m18 / _17681));
                                float _17683;
                                _17683 = 0.0;
                                float _5967;
                                for (int _17682 = 0; _17682 < _5893; _17683 = _5967, _17682++)
                                {
                                    float3 _5939 = _5846 + (((_17671 * ((_4258 * _2621[_17682].x) - (_4256 * _2621[_17682].y))) - (_17676 * ((_4256 * _2621[_17682].x) + (_4258 * _2621[_17682].y)))) * _5824);
                                    float3 _6111 = abs(_5939);
                                    float _6113 = _6111.x;
                                    float _6115 = _6111.y;
                                    bool _6116 = _6113 >= _6115;
                                    bool _6124;
                                    if (_6116)
                                    {
                                        _6124 = _6113 >= _6111.z;
                                    }
                                    else
                                    {
                                        _6124 = _6116;
                                    }
                                    float _17684;
                                    float _17689;
                                    float _17694;
                                    int _17699;
                                    if (_6124)
                                    {
                                        bool _6130 = _5939.x > 0.0;
                                        float _17685;
                                        if (_6130)
                                        {
                                            _17685 = -_5939.z;
                                        }
                                        else
                                        {
                                            _17685 = _5939.z;
                                        }
                                        _17699 = _6130 ? 0 : 1;
                                        _17694 = _6113;
                                        _17689 = -_5939.y;
                                        _17684 = _17685;
                                    }
                                    else
                                    {
                                        bool _6150 = _6115 >= _6113;
                                        bool _6158;
                                        if (_6150)
                                        {
                                            _6158 = _6115 >= _6111.z;
                                        }
                                        else
                                        {
                                            _6158 = _6150;
                                        }
                                        float _17686;
                                        float _17691;
                                        float _17696;
                                        int _17701;
                                        if (_6158)
                                        {
                                            bool _6164 = _5939.y > 0.0;
                                            float _17692;
                                            if (_6164)
                                            {
                                                _17692 = _5939.z;
                                            }
                                            else
                                            {
                                                _17692 = -_5939.z;
                                            }
                                            _17701 = _6164 ? 2 : 3;
                                            _17696 = _6115;
                                            _17691 = _17692;
                                            _17686 = _5939.x;
                                        }
                                        else
                                        {
                                            bool _6182 = _5939.z > 0.0;
                                            float _17688;
                                            if (_6182)
                                            {
                                                _17688 = _5939.x;
                                            }
                                            else
                                            {
                                                _17688 = -_5939.x;
                                            }
                                            _17701 = _6182 ? 4 : 5;
                                            _17696 = _6111.z;
                                            _17691 = -_5939.y;
                                            _17686 = _17688;
                                        }
                                        _17699 = _17701;
                                        _17694 = _17696;
                                        _17689 = _17691;
                                        _17684 = _17686;
                                    }
                                    float2 _6207 = (float2(_17684, _17689) / float2(2.0 * _17694)) + float2(0.5);
                                    _6207.y = 1.0 - _6207.y;
                                    float3 _5963 = float3(fast::clamp(_5802 + (_6207 * float2(0.03125)), _5867, _5873), _5852);
                                    float _17704;
                                    do
                                    {
                                        if (_17699 == 0)
                                        {
                                            _17704 = _2354.sample_compare(_2354Smplr, _5963.xy, _5852);
                                            break;
                                        }
                                        else
                                        {
                                            if (_17699 == 1)
                                            {
                                                _17704 = _2365.sample_compare(_2365Smplr, _5963.xy, _5852);
                                                break;
                                            }
                                            else
                                            {
                                                if (_17699 == 2)
                                                {
                                                    _17704 = _2376.sample_compare(_2376Smplr, _5963.xy, _5852);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_17699 == 3)
                                                    {
                                                        _17704 = _2387.sample_compare(_2387Smplr, _5963.xy, _5852);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_17699 == 4)
                                                        {
                                                            _17704 = _2398.sample_compare(_2398Smplr, _5963.xy, _5852);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            _17704 = _2405.sample_compare(_2405Smplr, _5963.xy, _5852);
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
                                    _5967 = _17683 + _17704;
                                }
                                _17721 = _17683 / float(_5893);
                                break;
                            } while(false);
                            if (_17721 <= 0.0)
                            {
                                _17816 = _17321;
                                _17815 = _17318;
                                break;
                            }
                            _17816 = _17321 + ((_5732 * _17663) * _17721);
                            _17815 = _17318 + (((_5732 * _17721) * _15819.xyz) * powr(fast::max(0.0, dot(fast::normalize(_5632 + _3623), _17305)), _17304.w));
                            break;
                        } while(false);
                        _18189 = _17816;
                        _18188 = _17815;
                    }
                    else
                    {
                        _18189 = _17321;
                        _18188 = _17318;
                    }
                }
                float3 _17372;
                do
                {
                    float4 _6383 = _1460.sample(_1460Smplr, _3618._m7);
                    float3 _6391 = ((_6383.xyz * 2.0) - float3(1.0)) * _338._m15;
                    float _6309 = length(_6391);
                    if (_6309 == 0.0)
                    {
                        _17372 = _17321;
                        break;
                    }
                    float _6335 = _6309 * ((dot(_3618._m3, fast::normalize(float3x3(_338._m2[0].xyz, _338._m2[1].xyz, _338._m2[2].xyz) * _6391)) < (-0.25)) ? 0.25 : 1.0);
                    if (_6335 == 0.0)
                    {
                        _17372 = _17321;
                        break;
                    }
                    float3 _6351 = (_3618._m0 * 0.0500000007450580596923828125) + float3(float(_338._m11) * 0.0005000000237487256526947021484375);
                    float3 _6406 = floor(_6351);
                    float3 _6409 = _6351 - _6406;
                    float3 _6417 = (_6409 * _6409) * (float3(3.0) - (_6409 * 2.0));
                    float3 _6491 = fract(_6406 * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6500 = _6491 + float3(dot(_6491, _6491.yxz + float3(19.1900005340576171875)));
                    float _6502 = _6500.x;
                    float _6504 = _6500.y;
                    float _6507 = _6500.z;
                    float3 _6534 = fract((_6406 + float3(1.0, 0.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6543 = _6534 + float3(dot(_6534, _6534.yxz + float3(19.1900005340576171875)));
                    float _6545 = _6543.x;
                    float _6547 = _6543.y;
                    float _6550 = _6543.z;
                    float _6431 = _6417.x;
                    float3 _6577 = fract((_6406 + float3(0.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6586 = _6577 + float3(dot(_6577, _6577.yxz + float3(19.1900005340576171875)));
                    float _6588 = _6586.x;
                    float _6590 = _6586.y;
                    float _6593 = _6586.z;
                    float3 _6620 = fract((_6406 + float3(1.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6629 = _6620 + float3(dot(_6620, _6620.yxz + float3(19.1900005340576171875)));
                    float _6631 = _6629.x;
                    float _6633 = _6629.y;
                    float _6636 = _6629.z;
                    float _6449 = _6417.z;
                    float3 _6663 = fract((_6406 + float3(0.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6672 = _6663 + float3(dot(_6663, _6663.yxz + float3(19.1900005340576171875)));
                    float _6674 = _6672.x;
                    float _6676 = _6672.y;
                    float _6679 = _6672.z;
                    float3 _6706 = fract((_6406 + float3(1.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6715 = _6706 + float3(dot(_6706, _6706.yxz + float3(19.1900005340576171875)));
                    float _6717 = _6715.x;
                    float _6719 = _6715.y;
                    float _6722 = _6715.z;
                    float3 _6749 = fract((_6406 + float3(0.0, 1.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6758 = _6749 + float3(dot(_6749, _6749.yxz + float3(19.1900005340576171875)));
                    float _6760 = _6758.x;
                    float _6762 = _6758.y;
                    float _6765 = _6758.z;
                    float3 _6792 = fract((_6406 + float3(1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6801 = _6792 + float3(dot(_6792, _6792.yxz + float3(19.1900005340576171875)));
                    float _6803 = _6801.x;
                    float _6805 = _6801.y;
                    float _6808 = _6801.z;
                    float _6486 = mix(mix(mix(dot(_6409, float3(-1.0) + (fract(float3((_6502 + _6504) * _6507, (_6502 + _6507) * _6504, (_6504 + _6507) * _6502)) * 2.0)), dot(_6409 - float3(1.0, 0.0, 0.0), float3(-1.0) + (fract(float3((_6545 + _6547) * _6550, (_6545 + _6550) * _6547, (_6547 + _6550) * _6545)) * 2.0)), _6431), mix(dot(_6409 - float3(0.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_6588 + _6590) * _6593, (_6588 + _6593) * _6590, (_6590 + _6593) * _6588)) * 2.0)), dot(_6409 - float3(1.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_6631 + _6633) * _6636, (_6631 + _6636) * _6633, (_6633 + _6636) * _6631)) * 2.0)), _6431), _6449), mix(mix(dot(_6409 - float3(0.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_6674 + _6676) * _6679, (_6674 + _6679) * _6676, (_6676 + _6679) * _6674)) * 2.0)), dot(_6409 - float3(1.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_6717 + _6719) * _6722, (_6717 + _6722) * _6719, (_6719 + _6722) * _6717)) * 2.0)), _6431), mix(dot(_6409 - float3(0.0, 1.0, 1.0), float3(-1.0) + (fract(float3((_6760 + _6762) * _6765, (_6760 + _6765) * _6762, (_6762 + _6765) * _6760)) * 2.0)), dot(_6409 - float3(1.0), float3(-1.0) + (fract(float3((_6803 + _6805) * _6808, (_6803 + _6808) * _6805, (_6805 + _6808) * _6803)) * 2.0)), _6431), _6449), _6417.y);
                    _17372 = _17321 + fast::max(float3(0.0), ((_4715 + _17321) * _6335) * fast::clamp(powr(1.019999980926513671875 - abs(_6486), 5.0), 0.0, 1.0));
                    break;
                } while(false);
                bool _6853 = (_1041._m7 & 112) != int(0u);
                bool _6857 = (_1041._m7 & 8) != int(0u);
                bool _6860 = _1041._m14 != 0;
                float3 _17374;
                float3 _17375;
                _17375 = _17372;
                _17374 = _17318;
                float3 _18202;
                float3 _18203;
                float _18348;
                float _17579;
                for (int _17373 = 0; _17373 < _338._m27; _17579 = _18348, _17375 = _18203, _17374 = _18202, _17373++)
                {
                    float3 _6880 = fast::normalize(_338._m2 * float4(_338._m29[_17373]._m0.xyz, 0.0)).xyz;
                    float _6884 = dot(_6880, _17305);
                    float _17547;
                    if ((_6853 || _6857) || _6860)
                    {
                        _17547 = abs(_6884);
                    }
                    else
                    {
                        _17547 = fast::max(0.0, _6884);
                    }
                    if (_17547 <= 0.0)
                    {
                        _18348 = _17579;
                        _18203 = _17375;
                        _18202 = _17374;
                        continue;
                    }
                    float _17592;
                    if (_338._m29[_17373]._m5 > 0.0)
                    {
                        float _6999 = mix(1.0, _1809.sample(_1809Smplr, (((_3618._m0.xy + (_338._m41.xy * (_338._m41.z - _3618._m0.z))) - _338._m40.xy) * _338._m40.zw), level(0.0)).x, _338._m29[_17373]._m5 * fast::clamp(1.0 - ((_3618._m0.z - _338._m41.z) * _338._m41.w), 0.0, 1.0));
                        if (_6999 <= 0.0)
                        {
                            _18348 = _17579;
                            _18203 = _17375;
                            _18202 = _17374;
                            continue;
                        }
                        _17592 = _6999;
                    }
                    else
                    {
                        _17592 = 1.0;
                    }
                    float _17574;
                    do
                    {
                        if (_338._m29[_17373]._m3 == 0)
                        {
                            _17574 = 1.0;
                            break;
                        }
                        float2 _7051 = float2(1.0) / float2(int3(_1924.get_width(), _1924.get_height(), _1924.get_array_size()).xy);
                        bool _17566;
                        float _17575;
                        int _17550 = 0;
                        for (;;)
                        {
                            if (_17550 < _338._m29[_17373]._m3)
                            {
                                int _7134 = _17550 / 4;
                                int _7136 = spvSMod(_17550, 4);
                                float4 _7152 = _338._m29[_17373]._m7[_17550] * float4(_3618._m0 + (_4661 * _338._m29[_17373]._m2[_7134][_7136]), 1.0);
                                float _7155 = _7152.x * 0.5;
                                float _7156 = _7155 + 0.5;
                                float _7159 = _7152.y * 0.5;
                                float _7160 = 0.5 - _7159;
                                float _7162 = _7152.z;
                                float3 _7163 = float3(_7156, _7160, _7162);
                                float _7179 = _7051.x * 2.0;
                                float _7180 = fast::min(fast::min(_7156, _7160), fast::min(0.5 - _7155, _7159 + 0.5)) - _7179;
                                if ((isunordered(_7180, 0.0) || _7180 < 0.0))
                                {
                                    _17550++;
                                    continue;
                                }
                                float _7228 = float(_338._m29[_17373]._m4 + _17550);
                                int _17551;
                                float _17552;
                                _17552 = 0.0;
                                _17551 = -1;
                                float _17573;
                                for (; _17551 <= 1; _17552 = _17573, _17551++)
                                {
                                    _17573 = _17552;
                                    for (int _17571 = -1; _17571 <= 1; )
                                    {
                                        float4 _7255 = float4(_7163.xy + (float2(float(_17551), float(_17571)) * _7051), _7228, _7162);
                                        _17573 += _1924.sample_compare(_1924Smplr, _7255.xy, uint(rint(_7255.z)), _7162);
                                        _17571++;
                                        continue;
                                    }
                                }
                                float _7269 = _17552 * 0.111111111938953399658203125;
                                int _7200 = _17550 + 1;
                                bool _7206 = _338._m29[_17373]._m6 > 0.0;
                                float _17553;
                                if ((_7200 == _338._m29[_17373]._m3) && _7206)
                                {
                                    _17553 = mix(1.0, _7269, fast::clamp(_7180 / _338._m29[_17373]._m6, 0.0, 1.0));
                                }
                                else
                                {
                                    _17553 = _7269;
                                }
                                float _7076 = _7180 * 10.0;
                                bool _7078 = _7076 < 1.0;
                                bool _7085;
                                if (_7078)
                                {
                                    _7085 = _7200 < _338._m29[_17373]._m3;
                                }
                                else
                                {
                                    _7085 = _7078;
                                }
                                float _17563;
                                if (_7085)
                                {
                                    float4 _7294 = _338._m29[_17373]._m7[_7200] * float4(_3618._m0 + (_4661 * _338._m29[_17373]._m2[_7200 / 4][spvSMod(_7200, 4)]), 1.0);
                                    float _7297 = _7294.x * 0.5;
                                    float _7298 = _7297 + 0.5;
                                    float _7301 = _7294.y * 0.5;
                                    float _7302 = 0.5 - _7301;
                                    float _7304 = _7294.z;
                                    float3 _7305 = float3(_7298, _7302, _7304);
                                    float _7322 = fast::min(fast::min(_7298, _7302), fast::min(0.5 - _7297, _7301 + 0.5)) - _7179;
                                    float _17564;
                                    if (_7322 >= 0.0)
                                    {
                                        float _7370 = float(_338._m29[_17373]._m4 + _7200);
                                        int _17558;
                                        float _17559;
                                        _17559 = 0.0;
                                        _17558 = -1;
                                        float _17570;
                                        for (; _17558 <= 1; _17559 = _17570, _17558++)
                                        {
                                            _17570 = _17559;
                                            for (int _17568 = -1; _17568 <= 1; )
                                            {
                                                float4 _7397 = float4(_7305.xy + (float2(float(_17558), float(_17568)) * _7051), _7370, _7304);
                                                _17570 += _1924.sample_compare(_1924Smplr, _7397.xy, uint(rint(_7397.z)), _7304);
                                                _17568++;
                                                continue;
                                            }
                                        }
                                        float _7411 = _17559 * 0.111111111938953399658203125;
                                        float _17560;
                                        if (((_17550 + 2) == _338._m29[_17373]._m3) && _7206)
                                        {
                                            _17560 = mix(1.0, _7411, fast::clamp(_7322 / _338._m29[_17373]._m6, 0.0, 1.0));
                                        }
                                        else
                                        {
                                            _17560 = _7411;
                                        }
                                        _17564 = mix(_17560, _17553, _7076);
                                    }
                                    else
                                    {
                                        float _17565;
                                        if (_7206)
                                        {
                                            _17565 = mix(1.0, _17553, _7076);
                                        }
                                        else
                                        {
                                            _17565 = _17553;
                                        }
                                        _17564 = _17565;
                                    }
                                    _17563 = _17564;
                                }
                                else
                                {
                                    _17563 = _17553;
                                }
                                _17575 = _17563;
                                _17566 = true;
                                break;
                            }
                            else
                            {
                                _17575 = _17579;
                                _17566 = false;
                                break;
                            }
                        }
                        if (_17566)
                        {
                            _17574 = _17575;
                            break;
                        }
                        _17574 = 1.0;
                        break;
                    } while(false);
                    float _6926 = _17592 * _17574;
                    if (_6926 <= 0.0)
                    {
                        _18348 = _17574;
                        _18203 = _17375;
                        _18202 = _17374;
                        continue;
                    }
                    float3 _7431 = (_338._m29[_17373]._m1.xyz * _338._m29[_17373]._m1.w) * _338._m13;
                    float3 _7444 = powr(fast::max(mix(float3(dot(_7431, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _7431, float3(_338._m14)), float3(0.0)), float3(2.2000000476837158203125));
                    _18348 = _17574;
                    _18203 = _17375 + ((_7444 * _17547) * _6926);
                    _18202 = _17374 + (((_7444 * _6926) * _15819.xyz) * powr(fast::max(0.0, dot(fast::normalize(_6880 + _3623), _17305)), _17304.w));
                }
                _17401 = _17305;
                _17397 = _15819;
                _17382 = _17374;
                _17377 = _17375;
                _17376 = _4715;
            }
            else
            {
                _17401 = _16428;
                _17397 = _16453;
                _17382 = float3(0.0);
                _17377 = float3(0.0);
                _17376 = float3(0.0);
            }
            float3 _17391;
            float3 _17392;
            float3 _17393;
            if (_4244 > 0.0)
            {
                float3 _4282 = float3(_4244);
                bool _7496;
                if (_3638)
                {
                    _7496 = (_1041._m7 & 120) == 0;
                }
                else
                {
                    _7496 = _3638;
                }
                float3 _7499 = fast::normalize(_3618._m1);
                float3 _17379;
                _17379 = float3(0.0);
                float3 _18204;
                for (int _17378 = 0; _17378 < _338._m27; _17379 = _18204, _17378++)
                {
                    float _7512 = dot(_338._m29[_17378]._m0.xyz, _7499);
                    float _17525;
                    if (_7496)
                    {
                        _17525 = fast::max(0.0, _7512);
                    }
                    else
                    {
                        _17525 = abs(_7512);
                    }
                    if (_17525 <= 0.0)
                    {
                        _18204 = _17379;
                        continue;
                    }
                    float _17527;
                    if (_338._m29[_17378]._m5 > 0.0)
                    {
                        _17527 = mix(1.0, _1809.sample(_1809Smplr, (((_3618._m0.xy + (_338._m41.xy * (_338._m41.z - _3618._m0.z))) - _338._m40.xy) * _338._m40.zw), level(0.0)).x, _338._m29[_17378]._m5 * fast::clamp(1.0 - ((_3618._m0.z - _338._m41.z) * _338._m41.w), 0.0, 1.0));
                    }
                    else
                    {
                        _17527 = 1.0;
                    }
                    float _17540;
                    if (_17527 > 0.0)
                    {
                        float _17530;
                        do
                        {
                            int _7628 = _338._m29[_17378]._m3 - 1;
                            if (_7628 < 0)
                            {
                                _17530 = 1.0;
                                break;
                            }
                            float4 _7709 = _338._m29[_17378]._m7[_7628] * float4(_3618._m0 + (_7499 * _338._m29[_17378]._m2[_7628 / 4][spvSMod(_7628, 4)]), 1.0);
                            float _7712 = _7709.x * 0.5;
                            float _7713 = _7712 + 0.5;
                            float _7716 = _7709.y * 0.5;
                            float _7717 = 0.5 - _7716;
                            float _7719 = _7709.z;
                            float _7737 = fast::min(fast::min(_7713, _7717), fast::min(0.5 - _7712, _7716 + 0.5)) - ((float2(1.0) / float2(int3(_1924.get_width(), _1924.get_height(), _1924.get_array_size()).xy)).x * 2.0);
                            if ((isunordered(_7737, 0.0) || _7737 < 0.0))
                            {
                                _17530 = 1.0;
                                break;
                            }
                            float4 _7664 = float4(_7713, _7717, float(_338._m29[_17378]._m4 + _7628), _7719);
                            float _7666 = _1924.sample_compare(_1924Smplr, _7664.xy, uint(rint(_7664.z)), _7719);
                            float _17529;
                            if (_338._m29[_17378]._m6 > 0.0)
                            {
                                _17529 = mix(1.0, _7666, fast::clamp(_7737 / _338._m29[_17378]._m6, 0.0, 1.0));
                            }
                            else
                            {
                                _17529 = _7666;
                            }
                            _17530 = _17529;
                            break;
                        } while(false);
                        _17540 = _17527 * _17530;
                    }
                    else
                    {
                        _17540 = _17527;
                    }
                    float3 _7759 = (_338._m29[_17378]._m1.xyz * _338._m29[_17378]._m1.w) * _338._m13;
                    _18204 = _17379 + ((powr(fast::max(mix(float3(dot(_7759, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _7759, float3(_338._m14)), float3(0.0)), float3(2.2000000476837158203125)) * _17525) * _17540);
                }
                _17393 = mix(_17376, _3618._m9, _4282);
                _17392 = mix(_17377, _3618._m10 + _17379, _4282);
                _17391 = _17382 * (1.0 - _4244);
            }
            else
            {
                _17393 = _17376;
                _17392 = _17377;
                _17391 = _17382;
            }
            bool _7798;
            float _17444;
            do
            {
                _7798 = _338._m42.x <= 0.0;
                if (_7798)
                {
                    _17444 = 1.0;
                    break;
                }
                float _17440;
                if (gl_FragCoord.z >= 0.89999997615814208984375)
                {
                    _17440 = (gl_FragCoord.z - 0.89999997615814208984375) * 10.0;
                }
                else
                {
                    _17440 = gl_FragCoord.z;
                }
                float _7828 = (_338._m9.x * _338._m9.y) / ((_17440 * (_338._m9.y - _338._m9.x)) + _338._m9.x);
                int2 _7831 = int2(_1537.get_width(), _1537.get_height());
                float2 _7843 = ((gl_FragCoord.xy / float2(_338._m0.zw)) * float2(_7831)) - float2(0.5);
                int2 _7846 = int2(floor(_7843));
                float2 _7850 = _7843 - float2(_7846);
                float _7853 = (0.02999999932944774627685546875 * _7828) + 0.0500000007450580596923828125;
                float _17442;
                float _17443;
                _17443 = 0.0;
                _17442 = 0.0;
                for (int _17441 = 0; _17441 < 4; )
                {
                    int2 _7863 = int2(_17441 & 1, _17441 >> 1);
                    float4 _7873 = _1537.read(uint2(clamp(_7846 + _7863, int2(0), _7831 - int2(1))), 0);
                    float2 _7880 = mix(float2(1.0) - _7850, _7850, float2(_7863));
                    float _7886 = (_7873.y - _7828) / _7853;
                    float _7896 = 1.0 + (_7886 * _7886);
                    float _7902 = ((_7880.x * _7880.y) + 0.001000000047497451305389404296875) / (_7896 * _7896);
                    _17443 += _7902;
                    _17442 += (_7873.x * _7902);
                    _17441++;
                    continue;
                }
                _17444 = _17442 / _17443;
                break;
            } while(false);
            float4 _3758 = out.m_3612;
            float3 _7941 = powr(fast::max((powr(fast::max(_3758.xyz, float3(0.0)), float3(2.2000000476837158203125)) * (((_17393 * (1.0 - (in.m_3451 * _338._m16))) * _17444) + _17392)) + _17391, float3(0.0)), float3(0.4545454680919647216796875));
            out.m_3612.x = _7941.x;
            out.m_3612.y = _7941.y;
            out.m_3612.z = _7941.z;
            if (_1041._m31 > 0.0)
            {
                float3 _17502;
                do
                {
                    float _7969 = 1.0 - _4244;
                    if (_7969 <= 0.0)
                    {
                        _17502 = out.m_3612.xyz;
                        break;
                    }
                    float3x3 _7984 = transpose(float3x3(_338._m2[0].xyz, _338._m2[1].xyz, _338._m2[2].xyz));
                    float3 _7991 = _7984 * reflect(-_3623, _17401);
                    float _8063 = _7991.z;
                    float _8089 = fast::max(dot(_7991, _338._m31.xyz), 0.0);
                    float _8093 = 1.0 - abs(_8063);
                    float _17494;
                    do
                    {
                        if (_338._m7.z <= 0.0)
                        {
                            _17494 = 0.0;
                            break;
                        }
                        float3 _8148 = fast::normalize(_7991);
                        float _8150 = _8148.z;
                        float _17493;
                        if (_8150 > 0.0)
                        {
                            float3 _8214 = -(_7984 * _338._m2[3].xyz);
                            float _8154 = _8214.z;
                            _17493 = fast::clamp((fast::max(_338._m35 - _8154, 0.0) + (_338._m37 * exp((-fast::max(fast::max(_8154, _338._m35) - _338._m35, 0.0)) / _338._m37))) / (_8150 * _338._m7.y), 0.0, 1.0);
                        }
                        else
                        {
                            _17493 = 1.0;
                        }
                        _17494 = ((_338._m6.w * _338._m34) * (1.0 - smoothstep(0.0, _338._m7.z, _8150))) * mix(_17493, 1.0, _338._m36);
                        break;
                    } while(false);
                    float3 _17496;
                    _17496 = float3(0.0);
                    for (int _17495 = 0; _17495 < _338._m27; )
                    {
                        float3 _8278 = (_338._m29[_17495]._m1.xyz * _338._m29[_17495]._m1.w) * _338._m13;
                        _17496 += (powr(fast::max(mix(float3(dot(_8278, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _8278, float3(_338._m14)), float3(0.0)), float3(2.2000000476837158203125)) * fast::max(_338._m29[_17495]._m0.z, 0.0));
                        _17495++;
                        continue;
                    }
                    float _8015 = 1.0 - fast::clamp(dot(_17401, _3623), 0.0, 1.0);
                    float _8018 = _8015 * _8015;
                    float3 _8022 = fast::min(_17397.xyz, float3(1.0));
                    float _17501;
                    do
                    {
                        if (_7798)
                        {
                            _17501 = 1.0;
                            break;
                        }
                        float _17497;
                        if (gl_FragCoord.z >= 0.89999997615814208984375)
                        {
                            _17497 = (gl_FragCoord.z - 0.89999997615814208984375) * 10.0;
                        }
                        else
                        {
                            _17497 = gl_FragCoord.z;
                        }
                        float _8347 = (_338._m9.x * _338._m9.y) / ((_17497 * (_338._m9.y - _338._m9.x)) + _338._m9.x);
                        int2 _8350 = int2(_1537.get_width(), _1537.get_height());
                        float2 _8362 = ((gl_FragCoord.xy / float2(_338._m0.zw)) * float2(_8350)) - float2(0.5);
                        int2 _8365 = int2(floor(_8362));
                        float2 _8369 = _8362 - float2(_8365);
                        float _8372 = (0.02999999932944774627685546875 * _8347) + 0.0500000007450580596923828125;
                        float _17499;
                        float _17500;
                        _17500 = 0.0;
                        _17499 = 0.0;
                        for (int _17498 = 0; _17498 < 4; )
                        {
                            int2 _8382 = int2(_17498 & 1, _17498 >> 1);
                            float4 _8392 = _1537.read(uint2(clamp(_8365 + _8382, int2(0), _8350 - int2(1))), 0);
                            float2 _8399 = mix(float2(1.0) - _8369, _8369, float2(_8382));
                            float _8405 = (_8392.y - _8347) / _8372;
                            float _8415 = 1.0 + (_8405 * _8405);
                            float _8421 = ((_8399.x * _8399.y) + 0.001000000047497451305389404296875) / (_8415 * _8415);
                            _17500 += _8421;
                            _17499 += (_8392.x * _8421);
                            _17498++;
                            continue;
                        }
                        _17501 = _17499 / _17500;
                        break;
                    } while(false);
                    float3 _8448 = fast::max(powr(fast::max(out.m_3612.xyz, float3(0.0)), float3(2.2000000476837158203125)) + (((((_8022 + ((float3(1.0) - _8022) * ((_8018 * _8018) * _8015))) * mix(_17496 * float3(0.1500000059604644775390625, 0.1599999964237213134765625, 0.0900000035762786865234375), powr(fast::max(mix((_911.sample(_911Smplr, float3(-_7991.x, _7991.y, _8063), level(fast::clamp(7.0 - log2(_17397.w + 1.0), 0.0, 6.0))).xyz * _338._m30.xyz) + (_338._m33.xyz * ((((((_8089 * _8089) * _8089) * _8089) * _8093) * _8093) + (0.5 * powr(_8089, 64.0)))), _338._m6.xyz, float3(fast::max(_17494, _338._m6.w * _338._m30.w))), float3(0.0)), float3(2.2000000476837158203125)), float3(smoothstep(-0.100000001490116119384765625, 0.100000001490116119384765625, _8063)))) * _17501) * _1041._m31) * _7969), float3(0.0));
                    _17502 = powr(_8448, float3(0.4545454680919647216796875));
                    break;
                } while(false);
                out.m_3612.x = _17502.x;
                out.m_3612.y = _17502.y;
                out.m_3612.z = _17502.z;
            }
            float4 _3788 = out.m_3612;
            float _8457 = _338._m6.w * _338._m34;
            float3 _8531 = transpose(float3x3(_338._m2[0].xyz, _338._m2[1].xyz, _338._m2[2].xyz)) * _338._m2[3].xyz;
            float3 _8532 = -_8531;
            float _8484 = _8532.z;
            float _8488 = fast::min(_8484, _3618._m0.z);
            float _8492 = fast::max(_8484, _3618._m0.z);
            float _8495 = _8492 - _8488;
            float _17511;
            if (_8495 > 1.0)
            {
                _17511 = ((fast::min(_8492, _338._m35) - fast::min(_8488, _338._m35)) + (_338._m37 * (exp((-fast::max(fast::max(_8488, _338._m35) - _338._m35, 0.0)) / _338._m37) - exp((-fast::max(fast::max(_8492, _338._m35) - _338._m35, 0.0)) / _338._m37)))) / _8495;
            }
            else
            {
                _17511 = exp((-fast::max((0.5 * (_8488 + _8492)) - _338._m35, 0.0)) / _338._m37);
            }
            float3 _3801 = mix(_3788.xyz, _338._m6.xyz, float3(_8457 * smoothstep(_338._m7.x, fast::max(_338._m7.y, _338._m7.x + 1.0), _3628 * mix(_17511, 1.0, _338._m36))));
            out.m_3612.x = _3801.x;
            out.m_3612.y = _3801.y;
            out.m_3612.z = _3801.z;
            if (_338._m42.z > 0.0)
            {
                float _17516;
                do
                {
                    if (_7798)
                    {
                        _17516 = 1.0;
                        break;
                    }
                    float _17512;
                    if (gl_FragCoord.z >= 0.89999997615814208984375)
                    {
                        _17512 = (gl_FragCoord.z - 0.89999997615814208984375) * 10.0;
                    }
                    else
                    {
                        _17512 = gl_FragCoord.z;
                    }
                    float _8656 = (_338._m9.x * _338._m9.y) / ((_17512 * (_338._m9.y - _338._m9.x)) + _338._m9.x);
                    int2 _8659 = int2(_1537.get_width(), _1537.get_height());
                    float2 _8671 = ((gl_FragCoord.xy / float2(_338._m0.zw)) * float2(_8659)) - float2(0.5);
                    int2 _8674 = int2(floor(_8671));
                    float2 _8678 = _8671 - float2(_8674);
                    float _8681 = (0.02999999932944774627685546875 * _8656) + 0.0500000007450580596923828125;
                    float _17514;
                    float _17515;
                    _17515 = 0.0;
                    _17514 = 0.0;
                    for (int _17513 = 0; _17513 < 4; )
                    {
                        int2 _8691 = int2(_17513 & 1, _17513 >> 1);
                        float4 _8701 = _1537.read(uint2(clamp(_8674 + _8691, int2(0), _8659 - int2(1))), 0);
                        float2 _8708 = mix(float2(1.0) - _8678, _8678, float2(_8691));
                        float _8714 = (_8701.y - _8656) / _8681;
                        float _8724 = 1.0 + (_8714 * _8714);
                        float _8730 = ((_8708.x * _8708.y) + 0.001000000047497451305389404296875) / (_8724 * _8724);
                        _17515 += _8730;
                        _17514 += (_8701.x * _8730);
                        _17513++;
                        continue;
                    }
                    _17516 = _17514 / _17515;
                    break;
                } while(false);
                out.m_3612.x = _17516;
                out.m_3612.y = _17516;
                out.m_3612.z = _17516;
            }
            float _17521;
            do
            {
                if (_338._m6.w <= 0.0)
                {
                    _17521 = 0.0;
                    break;
                }
                float _17517;
                do
                {
                    if (_338._m28.y <= 0.0)
                    {
                        _17517 = 0.0;
                        break;
                    }
                    _17517 = smoothstep(_338._m28.x, fast::max(_338._m28.y, _338._m28.x + 1.0), distance(_8532, _3618._m0));
                    break;
                } while(false);
                float _17520;
                do
                {
                    if (_338._m7.w <= 0.0)
                    {
                        _17520 = 0.0;
                        break;
                    }
                    float _17519;
                    _17519 = 0.0;
                    for (int _17518 = 0; _17518 < 16; )
                    {
                        float2 _8847 = mix(_8532.xy, _3618._m0.xy, float2((float(_17518) + 0.5) * 0.0625));
                        float2 _8858 = fast::min(_8847 - _338._m8.xy, _338._m8.zw - _8847);
                        _17519 += (1.0 - smoothstep(0.0, _338._m7.w, fast::min(_8858.x, _8858.y)));
                        _17518++;
                        continue;
                    }
                    _17520 = 1.0 - exp(-(((_17519 * 0.375) * distance(_8532.xy, _3618._m0.xy)) / _338._m7.w));
                    break;
                } while(false);
                _17521 = _338._m6.w * fast::max(_17517, _17520);
                break;
            } while(false);
            if (_17521 > 0.0)
            {
                float4 _3830 = out.m_3612;
                float3 _8898 = fast::normalize(_3618._m0 + _8531);
                float4 _8932 = _911.sample(_911Smplr, float3(-_8898.x, _8898.yz));
                float _8955 = fast::max(dot(_8898, _338._m31.xyz), 0.0);
                float _8959 = 1.0 - abs(_8898.z);
                float _17523;
                do
                {
                    if (_338._m7.z <= 0.0)
                    {
                        _17523 = 0.0;
                        break;
                    }
                    float3 _9014 = fast::normalize(_8898);
                    float _9016 = _9014.z;
                    float _17522;
                    if (_9016 > 0.0)
                    {
                        _17522 = fast::clamp((fast::max(_338._m35 - _8484, 0.0) + (_338._m37 * exp((-fast::max(fast::max(_8484, _338._m35) - _338._m35, 0.0)) / _338._m37))) / (_9016 * _338._m7.y), 0.0, 1.0);
                    }
                    else
                    {
                        _17522 = 1.0;
                    }
                    _17523 = (_8457 * (1.0 - smoothstep(0.0, _338._m7.z, _9016))) * mix(_17522, 1.0, _338._m36);
                    break;
                } while(false);
                float3 _3838 = mix(_3830.xyz, mix((_8932.xyz * _338._m30.xyz) + (_338._m33.xyz * ((((((_8955 * _8955) * _8955) * _8955) * _8959) * _8959) + (0.5 * powr(_8955, 64.0)))), _338._m6.xyz, float3(fast::max(_17523, _338._m6.w * _338._m30.w))), float3(_17521));
                out.m_3612.x = _3838.x;
                out.m_3612.y = _3838.y;
                out.m_3612.z = _3838.z;
            }
        }
        else
        {
            float4 _16401;
            if ((_1041._m14 & 33554432) == 33554432)
            {
                float3 _9146 = transpose(float3x3(_338._m2[0].xyz, _338._m2[1].xyz, _338._m2[2].xyz)) * _338._m2[3].xyz;
                float3 _9147 = -_9146;
                float3 _9102 = fast::normalize(_3618._m0 + _9146);
                float3 _9107 = faceforward(fast::normalize(_3618._m1), _9102, _3618._m1);
                float _9112 = fast::clamp(1.0 + dot(_9107, _9102), 0.0, 1.0);
                float3 _9115 = reflect(_9102, _9107);
                float4 _9163 = _911.sample(_911Smplr, float3(-_9115.x, _9115.yz));
                float _9186 = fast::max(dot(_9115, _338._m31.xyz), 0.0);
                float _9190 = 1.0 - abs(_9115.z);
                float _16400;
                do
                {
                    if (_338._m7.z <= 0.0)
                    {
                        _16400 = 0.0;
                        break;
                    }
                    float3 _9245 = fast::normalize(_9115);
                    float _9247 = _9245.z;
                    float _16399;
                    if (_9247 > 0.0)
                    {
                        float _9251 = _9147.z;
                        _16399 = fast::clamp((fast::max(_338._m35 - _9251, 0.0) + (_338._m37 * exp((-fast::max(fast::max(_9251, _338._m35) - _338._m35, 0.0)) / _338._m37))) / (_9247 * _338._m7.y), 0.0, 1.0);
                    }
                    else
                    {
                        _16399 = 1.0;
                    }
                    _16400 = ((_338._m6.w * _338._m34) * (1.0 - smoothstep(0.0, _338._m7.z, _9247))) * mix(_16399, 1.0, _338._m36);
                    break;
                } while(false);
                float3 _9174 = mix((_9163.xyz * _338._m30.xyz) + (_338._m33.xyz * ((((((_9186 * _9186) * _9186) * _9186) * _9190) * _9190) + (0.5 * powr(_9186, 64.0)))), _338._m6.xyz, float3(fast::max(_16400, _338._m6.w * _338._m30.w)));
                _16401 = float4(_9174, mix(0.07999999821186065673828125, 1.0, (((_9112 * _9112) * _9112) * _9112) * _9112)) * _3618._m8;
            }
            else
            {
                float4 _16398;
                do
                {
                    if ((_1041._m14 & 2048) == 2048)
                    {
                        _16398 = mix(_1178.sample(_1178Smplr, _3618._m6), _1182.sample(_1182Smplr, _3618._m6), float4(_1041._m21));
                        break;
                    }
                    _16398 = _1178.sample(_1178Smplr, _3618._m6);
                    break;
                } while(false);
                _16401 = _16398 * _3618._m8;
            }
            float4 _16404;
            if (_338._m26 == 2)
            {
                float3 _16402;
                do
                {
                    int3 _9409 = clamp(int3(floor(((_3618._m0 - _338._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_338._m5._m3.xyz) - int3(1));
                    int _9436 = (((((_9409.z * int(_338._m5._m3.y)) + _9409.y) * int(_338._m5._m3.x)) + _9409.x) * 2) + 1;
                    if (_1386._m0[_9436] < 3)
                    {
                        _16402 = float3(0.0, 0.20000000298023223876953125, 1.0);
                        break;
                    }
                    else
                    {
                        if (_1386._m0[_9436] < 6)
                        {
                            _16402 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                            break;
                        }
                        else
                        {
                            if (_1386._m0[_9436] < 9)
                            {
                                _16402 = float3(1.0, 0.60000002384185791015625, 0.0);
                                break;
                            }
                        }
                    }
                    _16402 = float3(1.0, 0.100000001490116119384765625, 0.0);
                    break;
                } while(false);
                float3 _9358 = _16402 * (0.5 + dot(_16401.xyz, float3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625)));
                float4 _16094 = _16401;
                _16094.x = _9358.x;
                _16094.y = _9358.y;
                _16094.z = _9358.z;
                _16404 = _16094;
            }
            else
            {
                _16404 = _16401;
            }
            out.m_3612 = _16404;
            if ((_1041._m14 & 65536) == 65536)
            {
                float _9478 = fast::clamp((_3628 - _338._m17) * 0.0078125, 0.0, 1.0);
                float3 _16604;
                float3 _16605;
                float3 _16610;
                if (_9478 < 1.0)
                {
                    float4 _16532;
                    float3 _16533;
                    if ((_1041._m14 & 131072) == 131072)
                    {
                        _16533 = fast::normalize(_3618._m3);
                        _16532 = float4(_16404.xyz, powr(1.0 + _1041._m11, 4.0));
                    }
                    else
                    {
                        float3 _9610 = float3(_3618._m6, 1.0);
                        float3 _9621 = float3(_1041._m9, _1041._m9, 1.0);
                        float3 _9646 = float3(_3618._m6, 2.0);
                        float4 _9647 = _1016.sample(_1016Smplr, _9646.xy, uint(rint(_9646.z)));
                        float3 _9652 = _9647.xyz * _1041._m10;
                        float4 _16100;
                        _16100.x = _9652.x;
                        _16100.y = _9652.y;
                        _16100.z = _9652.z;
                        float2 _9679;
                        _9679.x = _1016.calculate_clamped_lod(_1016Smplr, _3618._m6);
                        _9679.y = _1016.calculate_unclamped_lod(_1016Smplr, _3618._m6);
                        float _9701 = powr(1.0 + (_1041._m11 * _9647.w), 4.0);
                        _16533 = fast::normalize(float3x3(_3618._m4, _3618._m5, _3618._m3) * (((_1016.sample(_1016Smplr, _9610.xy, uint(rint(_9610.z))).xyz * 2.0) - float3(1.0)) * _9621));
                        _16532 = float4(_16100.xyz * powr((_9701 + 8.0) / (powr(1.0 + _1041._m11, 4.0) + 8.0), 0.4545454680919647216796875), _9701 * fast::min(1.0 / (1.0 + (_9701 * ((1.0 / fast::clamp(length(((_1016.sample(_1016Smplr, _9610.xy, uint(rint(_9610.z)), level(0.0)).xyz * 2.0) - float3(1.0)) * _9621), 0.0, 1.0)) - 1.0))), 1.0 / (1.0 + (_9701 * ((1.0 / fast::clamp(length(((_1016.sample(_1016Smplr, _9610.xy, uint(rint(_9610.z)), level(fast::max(1.0, _9679.x))).xyz * 2.0) - float3(1.0)) * _9621), 0.0, 1.0)) - 1.0)))));
                    }
                    float3 _9772 = powr(fast::max(_16532.xyz, float3(0.0)), float3(2.2000000476837158203125));
                    float4 _16115;
                    _16115.x = _9772.x;
                    _16115.y = _9772.y;
                    _16115.z = _9772.z;
                    float _9780 = fract(sin(dot(_3618._m0, float3(12.98980045318603515625, 78.233001708984375, 45.16400146484375))) * 43758.546875) * 6.28318500518798828125;
                    float _9490 = sin(_9780);
                    float _9492 = cos(_9780);
                    float3 _9895 = fast::normalize(_3618._m1);
                    float _9916 = 0.5 * _9895.z;
                    float4 _9954 = _1475.sample(_1475Smplr, _3618._m7);
                    float4 _9961 = _1475.sample(_1475Smplr, _3618._m7);
                    float _9926 = fast::max(0.25, _9954.y) * (1.0 - (_9961.x * _338._m16));
                    float3 _16535;
                    _16535 = float3(0.0);
                    for (int _16534 = 0; _16534 < _338._m27; )
                    {
                        float3 _10014 = (_338._m29[_16534]._m1.xyz * _338._m29[_16534]._m1.w) * _338._m13;
                        _16535 += (powr(fast::max(mix(float3(dot(_10014, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _10014, float3(_338._m14)), float3(0.0)), float3(2.2000000476837158203125)) * fast::max(_338._m29[_16534]._m0.z, 0.0));
                        _16534++;
                        continue;
                    }
                    float3 _9949 = (powr(fast::max((powr(float3(2.0) + _911.sample(_911Smplr, _9895, level(6.0)).xyz, float3(2.0)) * float3(_338._m12)) * _9926, float3(0.0)), float3(2.2000000476837158203125)) * mix(0.5, 1.0, 0.5 + _9916)) + (((_16535 * float3(0.1500000059604644775390625, 0.1599999964237213134765625, 0.0900000035762786865234375)) * powr(fast::max(float3(_9926), float3(0.0)), float3(2.2000000476837158203125))) * (0.5 - _9916));
                    float3 _16547;
                    float3 _16550;
                    if (_338._m23 == 0)
                    {
                        int3 _10055 = clamp(int3(floor(((_3618._m0 - _338._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_338._m5._m3.xyz) - int3(1));
                        int _10076 = ((((_10055.z * int(_338._m5._m3.y)) + _10055.y) * int(_338._m5._m3.x)) + _10055.x) * 2;
                        int _10082 = _10076 + 1;
                        float3 _16548;
                        float3 _16551;
                        _16551 = float3(0.0);
                        _16548 = float3(0.0);
                        float3 _17222;
                        float3 _17223;
                        for (int _16536 = 0; _16536 < _1386._m0[_10082]; _16551 = _17223, _16548 = _17222, _16536++)
                        {
                            int _9825 = _1386._m0[_10076] + _16536;
                            do
                            {
                                float3 _10119 = _3004._m1[_1403._m0[_9825]]._m0.xyz - _3618._m0;
                                float _10128 = fast::clamp(1.0 - (length(_10119) / _3004._m1[_1403._m0[_9825]]._m0.w), 0.0, 1.0);
                                if (_10128 <= 0.0)
                                {
                                    _17223 = _16551;
                                    _17222 = _16548;
                                    break;
                                }
                                float3 _10142 = fast::normalize(_338._m2 * float4(_10119, 0.0)).xyz;
                                float _10157 = dot(_10142, _16533);
                                float _17070;
                                if ((((_1041._m7 & 112) != int(0u)) || ((_1041._m7 & 8) != int(0u))) || (_1041._m14 != 0))
                                {
                                    _17070 = abs(_10157);
                                }
                                else
                                {
                                    _17070 = fast::max(0.0, _10157);
                                }
                                if ((_10128 * _17070) <= 0.0)
                                {
                                    _17223 = _16551;
                                    _17222 = _16548;
                                    break;
                                }
                                float3 _10229 = (_3004._m1[_1403._m0[_9825]]._m1.xyz * _3004._m1[_1403._m0[_9825]]._m1.w) * _338._m13;
                                float3 _10242 = powr(fast::max(mix(float3(dot(_10229, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _10229, float3(_338._m14)) * _10128, float3(0.0)), float3(2.2000000476837158203125));
                                float _17128;
                                do
                                {
                                    if (_3004._m1[_1403._m0[_9825]]._m2.x < 0.0)
                                    {
                                        _17128 = 1.0;
                                        break;
                                    }
                                    float2 _10305 = float2(int2(_2354.get_width(), _2354.get_height()));
                                    float2 _10312 = _3004._m1[_1403._m0[_9825]]._m2 / _10305;
                                    float3 _10322 = _3618._m0 - _3004._m1[_1403._m0[_9825]]._m0.xyz;
                                    float _10334 = ((_3004._m1[_1403._m0[_9825]]._m0.w * 3.0) * (length(_10322) / _3004._m1[_1403._m0[_9825]]._m0.w)) * 0.004999999888241291046142578125;
                                    float3 _10356 = (_3618._m0 + ((_3618._m1 * _10334) * (1.0 - fast::max(dot(_3618._m1, fast::normalize(-_10322)), 0.0)))) - _3004._m1[_1403._m0[_9825]]._m0.xyz;
                                    float _10362 = length(_10356) / _3004._m1[_1403._m0[_9825]]._m0.w;
                                    float3 _10493 = abs(_10356);
                                    float _10495 = _10493.x;
                                    float _10497 = _10493.y;
                                    bool _10498 = _10495 >= _10497;
                                    bool _10506;
                                    if (_10498)
                                    {
                                        _10506 = _10495 >= _10493.z;
                                    }
                                    else
                                    {
                                        _10506 = _10498;
                                    }
                                    int _17073;
                                    if (_10506)
                                    {
                                        _17073 = (_10356.x > 0.0) ? 0 : 1;
                                    }
                                    else
                                    {
                                        bool _10532 = _10497 >= _10495;
                                        bool _10540;
                                        if (_10532)
                                        {
                                            _10540 = _10497 >= _10493.z;
                                        }
                                        else
                                        {
                                            _10540 = _10532;
                                        }
                                        int _17075;
                                        if (_10540)
                                        {
                                            _17075 = (_10356.y > 0.0) ? 2 : 3;
                                        }
                                        else
                                        {
                                            _17075 = (_10356.z > 0.0) ? 4 : 5;
                                        }
                                        _17073 = _17075;
                                    }
                                    float3 _17078;
                                    float3 _17083;
                                    if (_17073 == 0)
                                    {
                                        _17083 = float3(0.0, -1.0, 0.0);
                                        _17078 = float3(0.0, 0.0, -1.0);
                                    }
                                    else
                                    {
                                        float3 _17079;
                                        float3 _17084;
                                        if (_17073 == 1)
                                        {
                                            _17084 = float3(0.0, -1.0, 0.0);
                                            _17079 = float3(0.0, 0.0, 1.0);
                                        }
                                        else
                                        {
                                            float3 _17080;
                                            float3 _17085;
                                            if (_17073 == 2)
                                            {
                                                _17085 = float3(0.0, 0.0, 1.0);
                                                _17080 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                bool _10604 = _17073 == 3;
                                                float3 _17081;
                                                if (_10604)
                                                {
                                                    _17081 = float3(1.0, 0.0, 0.0);
                                                }
                                                else
                                                {
                                                    _17081 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_17073 == 4));
                                                }
                                                _17085 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_10604));
                                                _17080 = _17081;
                                            }
                                            _17084 = _17085;
                                            _17079 = _17080;
                                        }
                                        _17083 = _17084;
                                        _17078 = _17079;
                                    }
                                    float2 _10374 = float2(0.5) / _10305;
                                    float2 _10377 = _10312 + _10374;
                                    float2 _10383 = (_10312 + float2(0.03125)) - _10374;
                                    float _10390 = _10128 * fast::clamp(1.0 - (_3628 * 0.00048828125), 0.0, 1.0);
                                    int _17088;
                                    if (_10390 > 0.300000011920928955078125)
                                    {
                                        _17088 = 1;
                                    }
                                    else
                                    {
                                        _17088 = (_10390 > 0.100000001490116119384765625) ? 2 : 4;
                                    }
                                    int _10403 = max(1, (_338._m18 / _17088));
                                    float _17090;
                                    _17090 = 0.0;
                                    float _10477;
                                    for (int _17089 = 0; _17089 < _10403; _17090 = _10477, _17089++)
                                    {
                                        float3 _10449 = _10356 + (((_17078 * ((_9492 * _2621[_17089].x) - (_9490 * _2621[_17089].y))) - (_17083 * ((_9490 * _2621[_17089].x) + (_9492 * _2621[_17089].y)))) * _10334);
                                        float3 _10621 = abs(_10449);
                                        float _10623 = _10621.x;
                                        float _10625 = _10621.y;
                                        bool _10626 = _10623 >= _10625;
                                        bool _10634;
                                        if (_10626)
                                        {
                                            _10634 = _10623 >= _10621.z;
                                        }
                                        else
                                        {
                                            _10634 = _10626;
                                        }
                                        float _17091;
                                        float _17096;
                                        float _17101;
                                        int _17106;
                                        if (_10634)
                                        {
                                            bool _10640 = _10449.x > 0.0;
                                            float _17092;
                                            if (_10640)
                                            {
                                                _17092 = -_10449.z;
                                            }
                                            else
                                            {
                                                _17092 = _10449.z;
                                            }
                                            _17106 = _10640 ? 0 : 1;
                                            _17101 = _10623;
                                            _17096 = -_10449.y;
                                            _17091 = _17092;
                                        }
                                        else
                                        {
                                            bool _10660 = _10625 >= _10623;
                                            bool _10668;
                                            if (_10660)
                                            {
                                                _10668 = _10625 >= _10621.z;
                                            }
                                            else
                                            {
                                                _10668 = _10660;
                                            }
                                            float _17093;
                                            float _17098;
                                            float _17103;
                                            int _17108;
                                            if (_10668)
                                            {
                                                bool _10674 = _10449.y > 0.0;
                                                float _17099;
                                                if (_10674)
                                                {
                                                    _17099 = _10449.z;
                                                }
                                                else
                                                {
                                                    _17099 = -_10449.z;
                                                }
                                                _17108 = _10674 ? 2 : 3;
                                                _17103 = _10625;
                                                _17098 = _17099;
                                                _17093 = _10449.x;
                                            }
                                            else
                                            {
                                                bool _10692 = _10449.z > 0.0;
                                                float _17095;
                                                if (_10692)
                                                {
                                                    _17095 = _10449.x;
                                                }
                                                else
                                                {
                                                    _17095 = -_10449.x;
                                                }
                                                _17108 = _10692 ? 4 : 5;
                                                _17103 = _10621.z;
                                                _17098 = -_10449.y;
                                                _17093 = _17095;
                                            }
                                            _17106 = _17108;
                                            _17101 = _17103;
                                            _17096 = _17098;
                                            _17091 = _17093;
                                        }
                                        float2 _10717 = (float2(_17091, _17096) / float2(2.0 * _17101)) + float2(0.5);
                                        _10717.y = 1.0 - _10717.y;
                                        float3 _10473 = float3(fast::clamp(_10312 + (_10717 * float2(0.03125)), _10377, _10383), _10362);
                                        float _17111;
                                        do
                                        {
                                            if (_17106 == 0)
                                            {
                                                _17111 = _2354.sample_compare(_2354Smplr, _10473.xy, _10362);
                                                break;
                                            }
                                            else
                                            {
                                                if (_17106 == 1)
                                                {
                                                    _17111 = _2365.sample_compare(_2365Smplr, _10473.xy, _10362);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_17106 == 2)
                                                    {
                                                        _17111 = _2376.sample_compare(_2376Smplr, _10473.xy, _10362);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_17106 == 3)
                                                        {
                                                            _17111 = _2387.sample_compare(_2387Smplr, _10473.xy, _10362);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            if (_17106 == 4)
                                                            {
                                                                _17111 = _2398.sample_compare(_2398Smplr, _10473.xy, _10362);
                                                                break;
                                                            }
                                                            else
                                                            {
                                                                _17111 = _2405.sample_compare(_2405Smplr, _10473.xy, _10362);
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
                                        _10477 = _17090 + _17111;
                                    }
                                    _17128 = _17090 / float(_10403);
                                    break;
                                } while(false);
                                if (_17128 <= 0.0)
                                {
                                    _17223 = _16551;
                                    _17222 = _16548;
                                    break;
                                }
                                _17223 = _16551 + ((_10242 * _17070) * _17128);
                                _17222 = _16548 + (((_10242 * _17128) * _16115.xyz) * powr(fast::max(0.0, dot(fast::normalize(_10142 + _3623), _16533)), _16532.w));
                                break;
                            } while(false);
                        }
                        _16550 = _16551;
                        _16547 = _16548;
                    }
                    else
                    {
                        _16550 = float3(0.0);
                        _16547 = float3(0.0);
                    }
                    float3 _16546;
                    float3 _16549;
                    _16549 = _16550;
                    _16546 = _16547;
                    spvUnsafeArray<uint4, 4> _9793;
                    float3 _18024;
                    float3 _18025;
                    for (int _16537 = 0; _16537 < _3034._m0; _16549 = _18025, _16546 = _18024, _16537++)
                    {
                        _9793[0] = _3041._m0[0u];
                        _9793[1] = _3041._m0[1u];
                        _9793[2] = _3041._m0[2u];
                        _9793[3] = _3041._m0[3u];
                        if ((_9793[_16537 >> 7][(_16537 >> 5) & 3] & (1u << uint(_16537 & 31))) != 0u)
                        {
                            float3 _17042;
                            float3 _17043;
                            do
                            {
                                float3 _10843 = _3034._m1[_16537]._m0.xyz - _3618._m0;
                                float _10852 = fast::clamp(1.0 - (length(_10843) / _3034._m1[_16537]._m0.w), 0.0, 1.0);
                                if (_10852 <= 0.0)
                                {
                                    _17043 = _16549;
                                    _17042 = _16546;
                                    break;
                                }
                                float3 _10866 = fast::normalize(_338._m2 * float4(_10843, 0.0)).xyz;
                                float _10881 = dot(_10866, _16533);
                                float _16890;
                                if ((((_1041._m7 & 112) != int(0u)) || ((_1041._m7 & 8) != int(0u))) || (_1041._m14 != 0))
                                {
                                    _16890 = abs(_10881);
                                }
                                else
                                {
                                    _16890 = fast::max(0.0, _10881);
                                }
                                if ((_10852 * _16890) <= 0.0)
                                {
                                    _17043 = _16549;
                                    _17042 = _16546;
                                    break;
                                }
                                float3 _10953 = (_3034._m1[_16537]._m1.xyz * _3034._m1[_16537]._m1.w) * _338._m13;
                                float3 _10966 = powr(fast::max(mix(float3(dot(_10953, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _10953, float3(_338._m14)) * _10852, float3(0.0)), float3(2.2000000476837158203125));
                                float _16948;
                                do
                                {
                                    if (_3034._m1[_16537]._m2.x < 0.0)
                                    {
                                        _16948 = 1.0;
                                        break;
                                    }
                                    float2 _11029 = float2(int2(_2354.get_width(), _2354.get_height()));
                                    float2 _11036 = _3034._m1[_16537]._m2 / _11029;
                                    float3 _11046 = _3618._m0 - _3034._m1[_16537]._m0.xyz;
                                    float _11058 = ((_3034._m1[_16537]._m0.w * 3.0) * (length(_11046) / _3034._m1[_16537]._m0.w)) * 0.004999999888241291046142578125;
                                    float3 _11080 = (_3618._m0 + ((_3618._m1 * _11058) * (1.0 - fast::max(dot(_3618._m1, fast::normalize(-_11046)), 0.0)))) - _3034._m1[_16537]._m0.xyz;
                                    float _11086 = length(_11080) / _3034._m1[_16537]._m0.w;
                                    float3 _11217 = abs(_11080);
                                    float _11219 = _11217.x;
                                    float _11221 = _11217.y;
                                    bool _11222 = _11219 >= _11221;
                                    bool _11230;
                                    if (_11222)
                                    {
                                        _11230 = _11219 >= _11217.z;
                                    }
                                    else
                                    {
                                        _11230 = _11222;
                                    }
                                    int _16893;
                                    if (_11230)
                                    {
                                        _16893 = (_11080.x > 0.0) ? 0 : 1;
                                    }
                                    else
                                    {
                                        bool _11256 = _11221 >= _11219;
                                        bool _11264;
                                        if (_11256)
                                        {
                                            _11264 = _11221 >= _11217.z;
                                        }
                                        else
                                        {
                                            _11264 = _11256;
                                        }
                                        int _16895;
                                        if (_11264)
                                        {
                                            _16895 = (_11080.y > 0.0) ? 2 : 3;
                                        }
                                        else
                                        {
                                            _16895 = (_11080.z > 0.0) ? 4 : 5;
                                        }
                                        _16893 = _16895;
                                    }
                                    float3 _16898;
                                    float3 _16903;
                                    if (_16893 == 0)
                                    {
                                        _16903 = float3(0.0, -1.0, 0.0);
                                        _16898 = float3(0.0, 0.0, -1.0);
                                    }
                                    else
                                    {
                                        float3 _16899;
                                        float3 _16904;
                                        if (_16893 == 1)
                                        {
                                            _16904 = float3(0.0, -1.0, 0.0);
                                            _16899 = float3(0.0, 0.0, 1.0);
                                        }
                                        else
                                        {
                                            float3 _16900;
                                            float3 _16905;
                                            if (_16893 == 2)
                                            {
                                                _16905 = float3(0.0, 0.0, 1.0);
                                                _16900 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                bool _11328 = _16893 == 3;
                                                float3 _16901;
                                                if (_11328)
                                                {
                                                    _16901 = float3(1.0, 0.0, 0.0);
                                                }
                                                else
                                                {
                                                    _16901 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_16893 == 4));
                                                }
                                                _16905 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_11328));
                                                _16900 = _16901;
                                            }
                                            _16904 = _16905;
                                            _16899 = _16900;
                                        }
                                        _16903 = _16904;
                                        _16898 = _16899;
                                    }
                                    float2 _11098 = float2(0.5) / _11029;
                                    float2 _11101 = _11036 + _11098;
                                    float2 _11107 = (_11036 + float2(0.03125)) - _11098;
                                    float _11114 = _10852 * fast::clamp(1.0 - (_3628 * 0.00048828125), 0.0, 1.0);
                                    int _16908;
                                    if (_11114 > 0.300000011920928955078125)
                                    {
                                        _16908 = 1;
                                    }
                                    else
                                    {
                                        _16908 = (_11114 > 0.100000001490116119384765625) ? 2 : 4;
                                    }
                                    int _11127 = max(1, (_338._m18 / _16908));
                                    float _16910;
                                    _16910 = 0.0;
                                    float _11201;
                                    for (int _16909 = 0; _16909 < _11127; _16910 = _11201, _16909++)
                                    {
                                        float3 _11173 = _11080 + (((_16898 * ((_9492 * _2621[_16909].x) - (_9490 * _2621[_16909].y))) - (_16903 * ((_9490 * _2621[_16909].x) + (_9492 * _2621[_16909].y)))) * _11058);
                                        float3 _11345 = abs(_11173);
                                        float _11347 = _11345.x;
                                        float _11349 = _11345.y;
                                        bool _11350 = _11347 >= _11349;
                                        bool _11358;
                                        if (_11350)
                                        {
                                            _11358 = _11347 >= _11345.z;
                                        }
                                        else
                                        {
                                            _11358 = _11350;
                                        }
                                        float _16911;
                                        float _16916;
                                        float _16921;
                                        int _16926;
                                        if (_11358)
                                        {
                                            bool _11364 = _11173.x > 0.0;
                                            float _16912;
                                            if (_11364)
                                            {
                                                _16912 = -_11173.z;
                                            }
                                            else
                                            {
                                                _16912 = _11173.z;
                                            }
                                            _16926 = _11364 ? 0 : 1;
                                            _16921 = _11347;
                                            _16916 = -_11173.y;
                                            _16911 = _16912;
                                        }
                                        else
                                        {
                                            bool _11384 = _11349 >= _11347;
                                            bool _11392;
                                            if (_11384)
                                            {
                                                _11392 = _11349 >= _11345.z;
                                            }
                                            else
                                            {
                                                _11392 = _11384;
                                            }
                                            float _16913;
                                            float _16918;
                                            float _16923;
                                            int _16928;
                                            if (_11392)
                                            {
                                                bool _11398 = _11173.y > 0.0;
                                                float _16919;
                                                if (_11398)
                                                {
                                                    _16919 = _11173.z;
                                                }
                                                else
                                                {
                                                    _16919 = -_11173.z;
                                                }
                                                _16928 = _11398 ? 2 : 3;
                                                _16923 = _11349;
                                                _16918 = _16919;
                                                _16913 = _11173.x;
                                            }
                                            else
                                            {
                                                bool _11416 = _11173.z > 0.0;
                                                float _16915;
                                                if (_11416)
                                                {
                                                    _16915 = _11173.x;
                                                }
                                                else
                                                {
                                                    _16915 = -_11173.x;
                                                }
                                                _16928 = _11416 ? 4 : 5;
                                                _16923 = _11345.z;
                                                _16918 = -_11173.y;
                                                _16913 = _16915;
                                            }
                                            _16926 = _16928;
                                            _16921 = _16923;
                                            _16916 = _16918;
                                            _16911 = _16913;
                                        }
                                        float2 _11441 = (float2(_16911, _16916) / float2(2.0 * _16921)) + float2(0.5);
                                        _11441.y = 1.0 - _11441.y;
                                        float3 _11197 = float3(fast::clamp(_11036 + (_11441 * float2(0.03125)), _11101, _11107), _11086);
                                        float _16931;
                                        do
                                        {
                                            if (_16926 == 0)
                                            {
                                                _16931 = _2354.sample_compare(_2354Smplr, _11197.xy, _11086);
                                                break;
                                            }
                                            else
                                            {
                                                if (_16926 == 1)
                                                {
                                                    _16931 = _2365.sample_compare(_2365Smplr, _11197.xy, _11086);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_16926 == 2)
                                                    {
                                                        _16931 = _2376.sample_compare(_2376Smplr, _11197.xy, _11086);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_16926 == 3)
                                                        {
                                                            _16931 = _2387.sample_compare(_2387Smplr, _11197.xy, _11086);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            if (_16926 == 4)
                                                            {
                                                                _16931 = _2398.sample_compare(_2398Smplr, _11197.xy, _11086);
                                                                break;
                                                            }
                                                            else
                                                            {
                                                                _16931 = _2405.sample_compare(_2405Smplr, _11197.xy, _11086);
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
                                        _11201 = _16910 + _16931;
                                    }
                                    _16948 = _16910 / float(_11127);
                                    break;
                                } while(false);
                                if (_16948 <= 0.0)
                                {
                                    _17043 = _16549;
                                    _17042 = _16546;
                                    break;
                                }
                                _17043 = _16549 + ((_10966 * _16890) * _16948);
                                _17042 = _16546 + (((_10966 * _16948) * _16115.xyz) * powr(fast::max(0.0, dot(fast::normalize(_10866 + _3623), _16533)), _16532.w));
                                break;
                            } while(false);
                            _18025 = _17043;
                            _18024 = _17042;
                        }
                        else
                        {
                            _18025 = _16549;
                            _18024 = _16546;
                        }
                    }
                    float3 _16600;
                    do
                    {
                        float4 _11617 = _1460.sample(_1460Smplr, _3618._m7);
                        float3 _11625 = ((_11617.xyz * 2.0) - float3(1.0)) * _338._m15;
                        float _11543 = length(_11625);
                        if (_11543 == 0.0)
                        {
                            _16600 = _16549;
                            break;
                        }
                        float _11569 = _11543 * ((dot(_3618._m3, fast::normalize(float3x3(_338._m2[0].xyz, _338._m2[1].xyz, _338._m2[2].xyz) * _11625)) < (-0.25)) ? 0.25 : 1.0);
                        if (_11569 == 0.0)
                        {
                            _16600 = _16549;
                            break;
                        }
                        float3 _11585 = (_3618._m0 * 0.0500000007450580596923828125) + float3(float(_338._m11) * 0.0005000000237487256526947021484375);
                        float3 _11640 = floor(_11585);
                        float3 _11643 = _11585 - _11640;
                        float3 _11651 = (_11643 * _11643) * (float3(3.0) - (_11643 * 2.0));
                        float3 _11725 = fract(_11640 * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11734 = _11725 + float3(dot(_11725, _11725.yxz + float3(19.1900005340576171875)));
                        float _11736 = _11734.x;
                        float _11738 = _11734.y;
                        float _11741 = _11734.z;
                        float3 _11768 = fract((_11640 + float3(1.0, 0.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11777 = _11768 + float3(dot(_11768, _11768.yxz + float3(19.1900005340576171875)));
                        float _11779 = _11777.x;
                        float _11781 = _11777.y;
                        float _11784 = _11777.z;
                        float _11665 = _11651.x;
                        float3 _11811 = fract((_11640 + float3(0.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11820 = _11811 + float3(dot(_11811, _11811.yxz + float3(19.1900005340576171875)));
                        float _11822 = _11820.x;
                        float _11824 = _11820.y;
                        float _11827 = _11820.z;
                        float3 _11854 = fract((_11640 + float3(1.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11863 = _11854 + float3(dot(_11854, _11854.yxz + float3(19.1900005340576171875)));
                        float _11865 = _11863.x;
                        float _11867 = _11863.y;
                        float _11870 = _11863.z;
                        float _11683 = _11651.z;
                        float3 _11897 = fract((_11640 + float3(0.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11906 = _11897 + float3(dot(_11897, _11897.yxz + float3(19.1900005340576171875)));
                        float _11908 = _11906.x;
                        float _11910 = _11906.y;
                        float _11913 = _11906.z;
                        float3 _11940 = fract((_11640 + float3(1.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11949 = _11940 + float3(dot(_11940, _11940.yxz + float3(19.1900005340576171875)));
                        float _11951 = _11949.x;
                        float _11953 = _11949.y;
                        float _11956 = _11949.z;
                        float3 _11983 = fract((_11640 + float3(0.0, 1.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11992 = _11983 + float3(dot(_11983, _11983.yxz + float3(19.1900005340576171875)));
                        float _11994 = _11992.x;
                        float _11996 = _11992.y;
                        float _11999 = _11992.z;
                        float3 _12026 = fract((_11640 + float3(1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _12035 = _12026 + float3(dot(_12026, _12026.yxz + float3(19.1900005340576171875)));
                        float _12037 = _12035.x;
                        float _12039 = _12035.y;
                        float _12042 = _12035.z;
                        float _11720 = mix(mix(mix(dot(_11643, float3(-1.0) + (fract(float3((_11736 + _11738) * _11741, (_11736 + _11741) * _11738, (_11738 + _11741) * _11736)) * 2.0)), dot(_11643 - float3(1.0, 0.0, 0.0), float3(-1.0) + (fract(float3((_11779 + _11781) * _11784, (_11779 + _11784) * _11781, (_11781 + _11784) * _11779)) * 2.0)), _11665), mix(dot(_11643 - float3(0.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_11822 + _11824) * _11827, (_11822 + _11827) * _11824, (_11824 + _11827) * _11822)) * 2.0)), dot(_11643 - float3(1.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_11865 + _11867) * _11870, (_11865 + _11870) * _11867, (_11867 + _11870) * _11865)) * 2.0)), _11665), _11683), mix(mix(dot(_11643 - float3(0.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_11908 + _11910) * _11913, (_11908 + _11913) * _11910, (_11910 + _11913) * _11908)) * 2.0)), dot(_11643 - float3(1.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_11951 + _11953) * _11956, (_11951 + _11956) * _11953, (_11953 + _11956) * _11951)) * 2.0)), _11665), mix(dot(_11643 - float3(0.0, 1.0, 1.0), float3(-1.0) + (fract(float3((_11994 + _11996) * _11999, (_11994 + _11999) * _11996, (_11996 + _11999) * _11994)) * 2.0)), dot(_11643 - float3(1.0), float3(-1.0) + (fract(float3((_12037 + _12039) * _12042, (_12037 + _12042) * _12039, (_12039 + _12042) * _12037)) * 2.0)), _11665), _11683), _11651.y);
                        _16600 = _16549 + fast::max(float3(0.0), ((_9949 + _16549) * _11569) * fast::clamp(powr(1.019999980926513671875 - abs(_11720), 5.0), 0.0, 1.0));
                        break;
                    } while(false);
                    bool _12087 = (_1041._m7 & 112) != int(0u);
                    bool _12091 = (_1041._m7 & 8) != int(0u);
                    bool _12094 = _1041._m14 != 0;
                    float3 _16602;
                    float3 _16603;
                    _16603 = _16600;
                    _16602 = _16546;
                    float3 _18038;
                    float3 _18039;
                    float _18184;
                    float _16803;
                    for (int _16601 = 0; _16601 < _338._m27; _16803 = _18184, _16603 = _18039, _16602 = _18038, _16601++)
                    {
                        float3 _12114 = fast::normalize(_338._m2 * float4(_338._m29[_16601]._m0.xyz, 0.0)).xyz;
                        float _12118 = dot(_12114, _16533);
                        float _16771;
                        if ((_12087 || _12091) || _12094)
                        {
                            _16771 = abs(_12118);
                        }
                        else
                        {
                            _16771 = fast::max(0.0, _12118);
                        }
                        if (_16771 <= 0.0)
                        {
                            _18184 = _16803;
                            _18039 = _16603;
                            _18038 = _16602;
                            continue;
                        }
                        float _16819;
                        if (_338._m29[_16601]._m5 > 0.0)
                        {
                            float _12233 = mix(1.0, _1809.sample(_1809Smplr, (((_3618._m0.xy + (_338._m41.xy * (_338._m41.z - _3618._m0.z))) - _338._m40.xy) * _338._m40.zw), level(0.0)).x, _338._m29[_16601]._m5 * fast::clamp(1.0 - ((_3618._m0.z - _338._m41.z) * _338._m41.w), 0.0, 1.0));
                            if (_12233 <= 0.0)
                            {
                                _18184 = _16803;
                                _18039 = _16603;
                                _18038 = _16602;
                                continue;
                            }
                            _16819 = _12233;
                        }
                        else
                        {
                            _16819 = 1.0;
                        }
                        float _16798;
                        do
                        {
                            if (_338._m29[_16601]._m3 == 0)
                            {
                                _16798 = 1.0;
                                break;
                            }
                            float2 _12285 = float2(1.0) / float2(int3(_1924.get_width(), _1924.get_height(), _1924.get_array_size()).xy);
                            bool _16790;
                            float _16799;
                            int _16774 = 0;
                            for (;;)
                            {
                                if (_16774 < _338._m29[_16601]._m3)
                                {
                                    int _12368 = _16774 / 4;
                                    int _12370 = spvSMod(_16774, 4);
                                    float4 _12386 = _338._m29[_16601]._m7[_16774] * float4(_3618._m0 + (_9895 * _338._m29[_16601]._m2[_12368][_12370]), 1.0);
                                    float _12389 = _12386.x * 0.5;
                                    float _12390 = _12389 + 0.5;
                                    float _12393 = _12386.y * 0.5;
                                    float _12394 = 0.5 - _12393;
                                    float _12396 = _12386.z;
                                    float3 _12397 = float3(_12390, _12394, _12396);
                                    float _12413 = _12285.x * 2.0;
                                    float _12414 = fast::min(fast::min(_12390, _12394), fast::min(0.5 - _12389, _12393 + 0.5)) - _12413;
                                    if ((isunordered(_12414, 0.0) || _12414 < 0.0))
                                    {
                                        _16774++;
                                        continue;
                                    }
                                    float _12462 = float(_338._m29[_16601]._m4 + _16774);
                                    int _16775;
                                    float _16776;
                                    _16776 = 0.0;
                                    _16775 = -1;
                                    float _16797;
                                    for (; _16775 <= 1; _16776 = _16797, _16775++)
                                    {
                                        _16797 = _16776;
                                        for (int _16795 = -1; _16795 <= 1; )
                                        {
                                            float4 _12489 = float4(_12397.xy + (float2(float(_16775), float(_16795)) * _12285), _12462, _12396);
                                            _16797 += _1924.sample_compare(_1924Smplr, _12489.xy, uint(rint(_12489.z)), _12396);
                                            _16795++;
                                            continue;
                                        }
                                    }
                                    float _12503 = _16776 * 0.111111111938953399658203125;
                                    int _12434 = _16774 + 1;
                                    bool _12440 = _338._m29[_16601]._m6 > 0.0;
                                    float _16777;
                                    if ((_12434 == _338._m29[_16601]._m3) && _12440)
                                    {
                                        _16777 = mix(1.0, _12503, fast::clamp(_12414 / _338._m29[_16601]._m6, 0.0, 1.0));
                                    }
                                    else
                                    {
                                        _16777 = _12503;
                                    }
                                    float _12310 = _12414 * 10.0;
                                    bool _12312 = _12310 < 1.0;
                                    bool _12319;
                                    if (_12312)
                                    {
                                        _12319 = _12434 < _338._m29[_16601]._m3;
                                    }
                                    else
                                    {
                                        _12319 = _12312;
                                    }
                                    float _16787;
                                    if (_12319)
                                    {
                                        float4 _12528 = _338._m29[_16601]._m7[_12434] * float4(_3618._m0 + (_9895 * _338._m29[_16601]._m2[_12434 / 4][spvSMod(_12434, 4)]), 1.0);
                                        float _12531 = _12528.x * 0.5;
                                        float _12532 = _12531 + 0.5;
                                        float _12535 = _12528.y * 0.5;
                                        float _12536 = 0.5 - _12535;
                                        float _12538 = _12528.z;
                                        float3 _12539 = float3(_12532, _12536, _12538);
                                        float _12556 = fast::min(fast::min(_12532, _12536), fast::min(0.5 - _12531, _12535 + 0.5)) - _12413;
                                        float _16788;
                                        if (_12556 >= 0.0)
                                        {
                                            float _12604 = float(_338._m29[_16601]._m4 + _12434);
                                            int _16782;
                                            float _16783;
                                            _16783 = 0.0;
                                            _16782 = -1;
                                            float _16794;
                                            for (; _16782 <= 1; _16783 = _16794, _16782++)
                                            {
                                                _16794 = _16783;
                                                for (int _16792 = -1; _16792 <= 1; )
                                                {
                                                    float4 _12631 = float4(_12539.xy + (float2(float(_16782), float(_16792)) * _12285), _12604, _12538);
                                                    _16794 += _1924.sample_compare(_1924Smplr, _12631.xy, uint(rint(_12631.z)), _12538);
                                                    _16792++;
                                                    continue;
                                                }
                                            }
                                            float _12645 = _16783 * 0.111111111938953399658203125;
                                            float _16784;
                                            if (((_16774 + 2) == _338._m29[_16601]._m3) && _12440)
                                            {
                                                _16784 = mix(1.0, _12645, fast::clamp(_12556 / _338._m29[_16601]._m6, 0.0, 1.0));
                                            }
                                            else
                                            {
                                                _16784 = _12645;
                                            }
                                            _16788 = mix(_16784, _16777, _12310);
                                        }
                                        else
                                        {
                                            float _16789;
                                            if (_12440)
                                            {
                                                _16789 = mix(1.0, _16777, _12310);
                                            }
                                            else
                                            {
                                                _16789 = _16777;
                                            }
                                            _16788 = _16789;
                                        }
                                        _16787 = _16788;
                                    }
                                    else
                                    {
                                        _16787 = _16777;
                                    }
                                    _16799 = _16787;
                                    _16790 = true;
                                    break;
                                }
                                else
                                {
                                    _16799 = _16803;
                                    _16790 = false;
                                    break;
                                }
                            }
                            if (_16790)
                            {
                                _16798 = _16799;
                                break;
                            }
                            _16798 = 1.0;
                            break;
                        } while(false);
                        float _12160 = _16819 * _16798;
                        if (_12160 <= 0.0)
                        {
                            _18184 = _16798;
                            _18039 = _16603;
                            _18038 = _16602;
                            continue;
                        }
                        float3 _12665 = (_338._m29[_16601]._m1.xyz * _338._m29[_16601]._m1.w) * _338._m13;
                        float3 _12678 = powr(fast::max(mix(float3(dot(_12665, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _12665, float3(_338._m14)), float3(0.0)), float3(2.2000000476837158203125));
                        _18184 = _16798;
                        _18039 = _16603 + ((_12678 * _16771) * _12160);
                        _18038 = _16602 + (((_12678 * _12160) * _16115.xyz) * powr(fast::max(0.0, dot(fast::normalize(_12114 + _3623), _16533)), _16532.w));
                    }
                    _16610 = _16602;
                    _16605 = _16603;
                    _16604 = _9949;
                }
                else
                {
                    _16610 = float3(0.0);
                    _16605 = float3(0.0);
                    _16604 = float3(0.0);
                }
                float3 _16619;
                float3 _16620;
                float3 _16621;
                if (_9478 > 0.0)
                {
                    float3 _9516 = float3(_9478);
                    bool _12730;
                    if (_3638)
                    {
                        _12730 = (_1041._m7 & 120) == 0;
                    }
                    else
                    {
                        _12730 = _3638;
                    }
                    float3 _12733 = fast::normalize(_3618._m1);
                    float3 _16607;
                    _16607 = float3(0.0);
                    float3 _18040;
                    for (int _16606 = 0; _16606 < _338._m27; _16607 = _18040, _16606++)
                    {
                        float _12746 = dot(_338._m29[_16606]._m0.xyz, _12733);
                        float _16749;
                        if (_12730)
                        {
                            _16749 = fast::max(0.0, _12746);
                        }
                        else
                        {
                            _16749 = abs(_12746);
                        }
                        if (_16749 <= 0.0)
                        {
                            _18040 = _16607;
                            continue;
                        }
                        float _16751;
                        if (_338._m29[_16606]._m5 > 0.0)
                        {
                            _16751 = mix(1.0, _1809.sample(_1809Smplr, (((_3618._m0.xy + (_338._m41.xy * (_338._m41.z - _3618._m0.z))) - _338._m40.xy) * _338._m40.zw), level(0.0)).x, _338._m29[_16606]._m5 * fast::clamp(1.0 - ((_3618._m0.z - _338._m41.z) * _338._m41.w), 0.0, 1.0));
                        }
                        else
                        {
                            _16751 = 1.0;
                        }
                        float _16764;
                        if (_16751 > 0.0)
                        {
                            float _16754;
                            do
                            {
                                int _12862 = _338._m29[_16606]._m3 - 1;
                                if (_12862 < 0)
                                {
                                    _16754 = 1.0;
                                    break;
                                }
                                float4 _12943 = _338._m29[_16606]._m7[_12862] * float4(_3618._m0 + (_12733 * _338._m29[_16606]._m2[_12862 / 4][spvSMod(_12862, 4)]), 1.0);
                                float _12946 = _12943.x * 0.5;
                                float _12947 = _12946 + 0.5;
                                float _12950 = _12943.y * 0.5;
                                float _12951 = 0.5 - _12950;
                                float _12953 = _12943.z;
                                float _12971 = fast::min(fast::min(_12947, _12951), fast::min(0.5 - _12946, _12950 + 0.5)) - ((float2(1.0) / float2(int3(_1924.get_width(), _1924.get_height(), _1924.get_array_size()).xy)).x * 2.0);
                                if ((isunordered(_12971, 0.0) || _12971 < 0.0))
                                {
                                    _16754 = 1.0;
                                    break;
                                }
                                float4 _12898 = float4(_12947, _12951, float(_338._m29[_16606]._m4 + _12862), _12953);
                                float _12900 = _1924.sample_compare(_1924Smplr, _12898.xy, uint(rint(_12898.z)), _12953);
                                float _16753;
                                if (_338._m29[_16606]._m6 > 0.0)
                                {
                                    _16753 = mix(1.0, _12900, fast::clamp(_12971 / _338._m29[_16606]._m6, 0.0, 1.0));
                                }
                                else
                                {
                                    _16753 = _12900;
                                }
                                _16754 = _16753;
                                break;
                            } while(false);
                            _16764 = _16751 * _16754;
                        }
                        else
                        {
                            _16764 = _16751;
                        }
                        float3 _12993 = (_338._m29[_16606]._m1.xyz * _338._m29[_16606]._m1.w) * _338._m13;
                        _18040 = _16607 + ((powr(fast::max(mix(float3(dot(_12993, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _12993, float3(_338._m14)), float3(0.0)), float3(2.2000000476837158203125)) * _16749) * _16764);
                    }
                    _16621 = mix(_16604, _3618._m9, _9516);
                    _16620 = mix(_16605, _3618._m10 + _16607, _9516);
                    _16619 = _16610 * (1.0 - _9478);
                }
                else
                {
                    _16621 = _16604;
                    _16620 = _16605;
                    _16619 = _16610;
                }
                float _16672;
                do
                {
                    if (_338._m42.x <= 0.0)
                    {
                        _16672 = 1.0;
                        break;
                    }
                    float _16668;
                    if (gl_FragCoord.z >= 0.89999997615814208984375)
                    {
                        _16668 = (gl_FragCoord.z - 0.89999997615814208984375) * 10.0;
                    }
                    else
                    {
                        _16668 = gl_FragCoord.z;
                    }
                    float _13062 = (_338._m9.x * _338._m9.y) / ((_16668 * (_338._m9.y - _338._m9.x)) + _338._m9.x);
                    int2 _13065 = int2(_1537.get_width(), _1537.get_height());
                    float2 _13077 = ((gl_FragCoord.xy / float2(_338._m0.zw)) * float2(_13065)) - float2(0.5);
                    int2 _13080 = int2(floor(_13077));
                    float2 _13084 = _13077 - float2(_13080);
                    float _13087 = (0.02999999932944774627685546875 * _13062) + 0.0500000007450580596923828125;
                    float _16670;
                    float _16671;
                    _16671 = 0.0;
                    _16670 = 0.0;
                    for (int _16669 = 0; _16669 < 4; )
                    {
                        int2 _13097 = int2(_16669 & 1, _16669 >> 1);
                        float4 _13107 = _1537.read(uint2(clamp(_13080 + _13097, int2(0), _13065 - int2(1))), 0);
                        float2 _13114 = mix(float2(1.0) - _13084, _13084, float2(_13097));
                        float _13120 = (_13107.y - _13062) / _13087;
                        float _13130 = 1.0 + (_13120 * _13120);
                        float _13136 = ((_13114.x * _13114.y) + 0.001000000047497451305389404296875) / (_13130 * _13130);
                        _16671 += _13136;
                        _16670 += (_13107.x * _13136);
                        _16669++;
                        continue;
                    }
                    _16672 = _16670 / _16671;
                    break;
                } while(false);
                float4 _3924 = out.m_3612;
                float3 _13175 = powr(fast::max((powr(fast::max(_3924.xyz, float3(0.0)), float3(2.2000000476837158203125)) * mix(float3(1.0), ((_16621 * (1.0 - (in.m_3451 * _338._m16))) * _16672) + _16620, float3(_1041._m19))) + (_16619 * _1041._m19), float3(0.0)), float3(0.4545454680919647216796875));
                out.m_3612.x = _13175.x;
                out.m_3612.y = _13175.y;
                out.m_3612.z = _13175.z;
            }
            if ((_1041._m14 & 262144) == 262144)
            {
                float4 _3950 = out.m_3612;
                float3 _3952 = _3950.xyz + (_16404.xyz * _1041._m20);
                out.m_3612.x = _3952.x;
                out.m_3612.y = _3952.y;
                out.m_3612.z = _3952.z;
            }
            float4 _3960 = out.m_3612;
            float4 _16747;
            do
            {
                float _13303 = _338._m6.w * _338._m34;
                float3 _13377 = transpose(float3x3(_338._m2[0].xyz, _338._m2[1].xyz, _338._m2[2].xyz)) * _338._m2[3].xyz;
                float3 _13378 = -_13377;
                float _13330 = _13378.z;
                float _13334 = fast::min(_13330, _3618._m0.z);
                float _13338 = fast::max(_13330, _3618._m0.z);
                float _13341 = _13338 - _13334;
                float _16724;
                if (_13341 > 1.0)
                {
                    _16724 = ((fast::min(_13338, _338._m35) - fast::min(_13334, _338._m35)) + (_338._m37 * (exp((-fast::max(fast::max(_13334, _338._m35) - _338._m35, 0.0)) / _338._m37) - exp((-fast::max(fast::max(_13338, _338._m35) - _338._m35, 0.0)) / _338._m37)))) / _13341;
                }
                else
                {
                    _16724 = exp((-fast::max((0.5 * (_13334 + _13338)) - _338._m35, 0.0)) / _338._m37);
                }
                float _13317 = _13303 * smoothstep(_338._m7.x, fast::max(_338._m7.y, _338._m7.x + 1.0), _3628 * mix(_16724, 1.0, _338._m36));
                float _16729;
                do
                {
                    if (_338._m6.w <= 0.0)
                    {
                        _16729 = 0.0;
                        break;
                    }
                    float _16725;
                    do
                    {
                        if (_338._m28.y <= 0.0)
                        {
                            _16725 = 0.0;
                            break;
                        }
                        _16725 = smoothstep(_338._m28.x, fast::max(_338._m28.y, _338._m28.x + 1.0), distance(_13378, _3618._m0));
                        break;
                    } while(false);
                    float _16728;
                    do
                    {
                        if (_338._m7.w <= 0.0)
                        {
                            _16728 = 0.0;
                            break;
                        }
                        float _16727;
                        _16727 = 0.0;
                        for (int _16726 = 0; _16726 < 16; )
                        {
                            float2 _13545 = mix(_13378.xy, _3618._m0.xy, float2((float(_16726) + 0.5) * 0.0625));
                            float2 _13556 = fast::min(_13545 - _338._m8.xy, _338._m8.zw - _13545);
                            _16727 += (1.0 - smoothstep(0.0, _338._m7.w, fast::min(_13556.x, _13556.y)));
                            _16726++;
                            continue;
                        }
                        _16728 = 1.0 - exp(-(((_16727 * 0.375) * distance(_13378.xy, _3618._m0.xy)) / _338._m7.w));
                        break;
                    } while(false);
                    _16729 = _338._m6.w * fast::max(_16725, _16728);
                    break;
                } while(false);
                float _16736;
                if ((_1041._m14 & 16777216) == 16777216)
                {
                    _16736 = 1.0 - smoothstep(_1041._m24, _1041._m25, _3628);
                }
                else
                {
                    _16736 = 1.0;
                }
                if ((_1041._m14 & 67108864) == 67108864)
                {
                    float3 _13217 = mix(_3960.xyz, _338._m6.xyz, float3(_13317));
                    float4 _16355;
                    _16355.x = _13217.x;
                    _16355.y = _13217.y;
                    _16355.z = _13217.z;
                    float3 _13596 = fast::normalize(_3618._m0 + _13377);
                    float4 _13630 = _911.sample(_911Smplr, float3(-_13596.x, _13596.yz));
                    float _13653 = fast::max(dot(_13596, _338._m31.xyz), 0.0);
                    float _13657 = 1.0 - abs(_13596.z);
                    float _16742;
                    do
                    {
                        if (_338._m7.z <= 0.0)
                        {
                            _16742 = 0.0;
                            break;
                        }
                        float3 _13712 = fast::normalize(_13596);
                        float _13714 = _13712.z;
                        float _16741;
                        if (_13714 > 0.0)
                        {
                            _16741 = fast::clamp((fast::max(_338._m35 - _13330, 0.0) + (_338._m37 * exp((-fast::max(fast::max(_13330, _338._m35) - _338._m35, 0.0)) / _338._m37))) / (_13714 * _338._m7.y), 0.0, 1.0);
                        }
                        else
                        {
                            _16741 = 1.0;
                        }
                        _16742 = (_13303 * (1.0 - smoothstep(0.0, _338._m7.z, _13714))) * mix(_16741, 1.0, _338._m36);
                        break;
                    } while(false);
                    _16747 = float4(mix(_16355.xyz, mix((_13630.xyz * _338._m30.xyz) + (_338._m33.xyz * ((((((_13653 * _13653) * _13653) * _13653) * _13657) * _13657) + (0.5 * powr(_13653, 64.0)))), _338._m6.xyz, float3(fast::max(_16742, _338._m6.w * _338._m30.w))), float3(_16729)), _3960.w * _16736);
                    break;
                }
                float4 _16748;
                if (_1041._m26 < 0.0)
                {
                    float3 _13254 = mix(_3960.xyz, _338._m6.xyz, float3(_13317));
                    float4 _16377 = _3960;
                    _16377.x = _13254.x;
                    _16377.y = _13254.y;
                    _16377.z = _13254.z;
                    float3 _13797 = fast::normalize(_3618._m0 + _13377);
                    float4 _13831 = _911.sample(_911Smplr, float3(-_13797.x, _13797.yz));
                    float _13854 = fast::max(dot(_13797, _338._m31.xyz), 0.0);
                    float _13858 = 1.0 - abs(_13797.z);
                    float _16738;
                    do
                    {
                        if (_338._m7.z <= 0.0)
                        {
                            _16738 = 0.0;
                            break;
                        }
                        float3 _13913 = fast::normalize(_13797);
                        float _13915 = _13913.z;
                        float _16737;
                        if (_13915 > 0.0)
                        {
                            _16737 = fast::clamp((fast::max(_338._m35 - _13330, 0.0) + (_338._m37 * exp((-fast::max(fast::max(_13330, _338._m35) - _338._m35, 0.0)) / _338._m37))) / (_13915 * _338._m7.y), 0.0, 1.0);
                        }
                        else
                        {
                            _16737 = 1.0;
                        }
                        _16738 = (_13303 * (1.0 - smoothstep(0.0, _338._m7.z, _13915))) * mix(_16737, 1.0, _338._m36);
                        break;
                    } while(false);
                    float3 _13267 = mix(_16377.xyz, mix((_13831.xyz * _338._m30.xyz) + (_338._m33.xyz * ((((((_13854 * _13854) * _13854) * _13854) * _13858) * _13858) + (0.5 * powr(_13854, 64.0)))), _338._m6.xyz, float3(fast::max(_16738, _338._m6.w * _338._m30.w))), float3(_16729));
                    float4 _16390 = _16377;
                    _16390.x = _13267.x;
                    _16390.y = _13267.y;
                    _16390.z = _13267.z;
                    _16748 = _16390;
                }
                else
                {
                    _16748 = mix(float4(_1041._m26, _1041._m26, _1041._m26, _1041._m27), _3960, float4(((1.0 - _13317) * (1.0 - _16729)) * _16736));
                }
                _16747 = _16748;
                break;
            } while(false);
            out.m_3612 = _16747;
        }
        if (_338._m26 == 1)
        {
            float3 _17524;
            do
            {
                int3 _14042 = clamp(int3(floor(((_3618._m0 - _338._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_338._m5._m3.xyz) - int3(1));
                int _14069 = (((((_14042.z * int(_338._m5._m3.y)) + _14042.y) * int(_338._m5._m3.x)) + _14042.x) * 2) + 1;
                if (_1386._m0[_14069] < 3)
                {
                    _17524 = float3(0.0, 0.20000000298023223876953125, 1.0);
                    break;
                }
                else
                {
                    if (_1386._m0[_14069] < 6)
                    {
                        _17524 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                        break;
                    }
                    else
                    {
                        if (_1386._m0[_14069] < 9)
                        {
                            _17524 = float3(1.0, 0.60000002384185791015625, 0.0);
                            break;
                        }
                    }
                }
                _17524 = float3(1.0, 0.100000001490116119384765625, 0.0);
                break;
            } while(false);
            out.m_3612.x = _17524.x;
            out.m_3612.y = _17524.y;
            out.m_3612.z = _17524.z;
        }
        break;
    } while(false);
    return out;
}


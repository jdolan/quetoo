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

constant float _15729 = {};
constant float3 _15738 = {};
constant float4 _15763 = {};
constant float4 _17669 = {};

constant spvUnsafeArray<float2, 16> _2474 = spvUnsafeArray<float2, 16>({ float2(0.2770744860172271728515625, 0.69514548778533935546875), float2(-0.59327852725982666015625, -0.1203283965587615966796875), float2(0.449474990367889404296875, 0.246909797191619873046875), float2(-0.1460638940334320068359375, -0.5679666996002197265625), float2(0.64004981517791748046875, -0.407194793224334716796875), float2(-0.3631913959980010986328125, 0.79357779026031494140625), float2(0.124885700643062591552734375, -0.897523820400238037109375), float2(-0.7720317840576171875, 0.443845808506011962890625), float2(0.88518059253692626953125, 0.1653372943401336669921875), float2(-0.52380120754241943359375, -0.726029574871063232421875), float2(0.3642682135105133056640625, 0.596805393695831298828125), float2(-0.833170115947723388671875, -0.33283460140228271484375), float2(0.552725970745086669921875, -0.698580920696258544921875), float2(-0.24071229994297027587890625, 0.3153156936168670654296875), float2(0.72694051265716552734375, -0.14306400716304779052734375), float2(-0.64446747303009033203125, 0.64446747303009033203125) });

struct main0_out
{
    float4 m_3491 [[color(0)]];
    float m_3447 [[color(1)]];
};

struct main0_in
{
    float3 m_3497_m0 [[user(locn0)]];
    float3 m_3497_m1 [[user(locn1)]];
    float3 m_3497_m2 [[user(locn2)]];
    float3 m_3497_m3 [[user(locn3)]];
    float3 m_3497_m4 [[user(locn4)]];
    float3 m_3497_m5 [[user(locn5)]];
    float2 m_3497_m6 [[user(locn6)]];
    float3 m_3497_m7 [[user(locn7)]];
    float4 m_3497_m8 [[user(locn8)]];
    float3 m_3497_m9 [[user(locn9)]];
    float3 m_3497_m10 [[user(locn10)]];
    float m_3497_m11 [[user(locn11)]];
    float m_3436 [[user(locn13)]];
};

fragment main0_out main0(main0_in in [[stage_in]], constant _334& _336 [[buffer(0)]], constant _2894& _2896 [[buffer(1)]], constant _1037& _1039 [[buffer(2)]], const device _2857& _2859 [[buffer(3)]], const device _2887& _2889 [[buffer(4)]], const device _1394& _1396 [[buffer(5)]], const device _1411& _1413 [[buffer(6)]], texture2d_array<float> _1014 [[texture(0)]], depth2d<float> _2207 [[texture(1)]], depth2d<float> _2218 [[texture(2)]], depth2d<float> _2229 [[texture(3)]], depth2d<float> _2240 [[texture(4)]], depth2d<float> _2251 [[texture(5)]], depth2d<float> _2258 [[texture(6)]], texture3d<float> _1470 [[texture(7)]], texture3d<float> _1485 [[texture(8)]], texturecube<float> _909 [[texture(9)]], texture2d<float> _1183 [[texture(10)]], texture2d<float> _1187 [[texture(11)]], depth2d_array<float> _1777 [[texture(12)]], texture2d<float> _1662 [[texture(13)]], sampler _1014Smplr [[sampler(0)]], sampler _2207Smplr [[sampler(1)]], sampler _2218Smplr [[sampler(2)]], sampler _2229Smplr [[sampler(3)]], sampler _2240Smplr [[sampler(4)]], sampler _2251Smplr [[sampler(5)]], sampler _2258Smplr [[sampler(6)]], sampler _1470Smplr [[sampler(7)]], sampler _1485Smplr [[sampler(8)]], sampler _909Smplr [[sampler(9)]], sampler _1183Smplr [[sampler(10)]], sampler _1187Smplr [[sampler(11)]], sampler _1777Smplr [[sampler(12)]], sampler _1662Smplr [[sampler(13)]], float4 gl_FragCoord [[position]])
{
    main0_out out = {};
    _259 _3497 = {};
    _3497._m0 = in.m_3497_m0;
    _3497._m1 = in.m_3497_m1;
    _3497._m2 = in.m_3497_m2;
    _3497._m3 = in.m_3497_m3;
    _3497._m4 = in.m_3497_m4;
    _3497._m5 = in.m_3497_m5;
    _3497._m6 = in.m_3497_m6;
    _3497._m7 = in.m_3497_m7;
    _3497._m8 = in.m_3497_m8;
    _3497._m9 = in.m_3497_m9;
    _3497._m10 = in.m_3497_m10;
    _3497._m11 = in.m_3497_m11;
    do
    {
        out.m_3447 = gl_FragCoord.z;
        bool _3454 = _2896._m1 > 0.0;
        bool _3464;
        if (_3454)
        {
            _3464 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy, float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) < _2896._m1;
        }
        else
        {
            _3464 = _3454;
        }
        if (_3464)
        {
            discard_fragment();
        }
        bool _3470 = _2896._m1 < 0.0;
        bool _3481;
        if (_3470)
        {
            _3481 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy, float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) >= (1.0 + _2896._m1);
        }
        else
        {
            _3481 = _3470;
        }
        if (_3481)
        {
            discard_fragment();
        }
        if (_336._m25 != 0)
        {
            out.m_3491 = float4(1.0);
            break;
        }
        float3 _3502 = fast::normalize(-_3497._m2);
        float _3507 = length(_3497._m2);
        bool _3517 = _1039._m14 == 0;
        if (_3517)
        {
            float3 _3972 = float3(_3497._m6, 0.0);
            float4 _3973 = _1014.sample(_1014Smplr, _3972.xy, uint(rint(_3972.z)));
            if ((_1039._m7 & 1024) == 1024)
            {
                if (_3973.w < _1039._m8)
                {
                    discard_fragment();
                }
            }
            float4 _16510;
            do
            {
                if (int3(_1014.get_width(), _1014.get_height(), _1014.get_array_size()).z < 4)
                {
                    _16510 = float4(0.0);
                    break;
                }
                float3 _3990 = float3(_3497._m6, 3.0);
                _16510 = _1014.sample(_1014Smplr, _3990.xy, uint(rint(_3990.z)));
                break;
            } while(false);
            float3 _3552 = _3973.xyz * (1.0 - _16510.w);
            _3973.x = _3552.x;
            _3973.y = _3552.y;
            _3973.z = _3552.z;
            float3 _3571 = _3973.xyz + ((_1039._m33[0] * _16510.x).xyz * _16510.w);
            float4 _15098 = _3973;
            _15098.x = _3571.x;
            _15098.y = _3571.y;
            _15098.z = _3571.z;
            float3 _3590 = _15098.xyz + ((_1039._m33[1] * _16510.y).xyz * _16510.w);
            float4 _15106 = _15098;
            _15106.x = _3590.x;
            _15106.y = _3590.y;
            _15106.z = _3590.z;
            float3 _3609 = _15106.xyz + ((_1039._m33[2] * _16510.z).xyz * _16510.w);
            float4 _15114 = _15106;
            _15114.x = _3609.x;
            _15114.y = _3609.y;
            _15114.z = _3609.z;
            float4 _16515;
            if (_336._m26 == 2)
            {
                float3 _16513;
                do
                {
                    int3 _4053 = clamp(int3(floor(((_3497._m0 - _336._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_336._m5._m3.xyz) - int3(1));
                    int _4080 = (((((_4053.z * int(_336._m5._m3.y)) + _4053.y) * int(_336._m5._m3.x)) + _4053.x) * 2) + 1;
                    if (_1396._m0[_4080] < 3)
                    {
                        _16513 = float3(0.0, 0.20000000298023223876953125, 1.0);
                        break;
                    }
                    else
                    {
                        if (_1396._m0[_4080] < 6)
                        {
                            _16513 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                            break;
                        }
                        else
                        {
                            if (_1396._m0[_4080] < 9)
                            {
                                _16513 = float3(1.0, 0.60000002384185791015625, 0.0);
                                break;
                            }
                        }
                    }
                    _16513 = float3(1.0, 0.100000001490116119384765625, 0.0);
                    break;
                } while(false);
                float3 _4002 = _16513 * (0.5 + dot(_15114.xyz, float3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625)));
                float4 _15123 = _15114;
                _15123.x = _4002.x;
                _15123.y = _4002.y;
                _15123.z = _4002.z;
                _16515 = _15123;
            }
            else
            {
                _16515 = _15114;
            }
            out.m_3491 = _16515 * _3497._m8;
            float _4117 = fast::clamp((_3507 - _336._m17) * 0.0078125, 0.0, 1.0);
            float3 _16655;
            float3 _16656;
            float3 _16661;
            float4 _16676;
            float3 _16680;
            if (_4117 < 1.0)
            {
                float4 _16582;
                float3 _16583;
                if ((_1039._m14 & 131072) == 131072)
                {
                    _16583 = fast::normalize(_3497._m3);
                    _16582 = float4(_16515.xyz, powr(1.0 + _1039._m11, 4.0));
                }
                else
                {
                    float3 _4249 = float3(_3497._m6, 1.0);
                    float4 _4250 = _1014.sample(_1014Smplr, _4249.xy, uint(rint(_4249.z)));
                    float3 _4260 = float3(_1039._m9, _1039._m9, 1.0);
                    float3 _4285 = float3(_3497._m6, 2.0);
                    float4 _4286 = _1014.sample(_1014Smplr, _4285.xy, uint(rint(_4285.z)));
                    float3 _4291 = _4286.xyz * _1039._m10;
                    float4 _15129;
                    _15129.x = _4291.x;
                    _15129.y = _4291.y;
                    _15129.z = _4291.z;
                    float2 _4318;
                    _4318.x = _1014.calculate_clamped_lod(_1014Smplr, _3497._m6);
                    _4318.y = _1014.calculate_unclamped_lod(_1014Smplr, _3497._m6);
                    float _4340 = powr(1.0 + (_1039._m11 * _4286.w), 4.0);
                    float4 _16581;
                    if ((_1039._m7 & 65536) != int(0u))
                    {
                        float3 _4358 = _15129.xyz * powr((_4340 + 8.0) / (powr(1.0 + _1039._m11, 4.0) + 8.0), 0.4545454680919647216796875);
                        float4 _15136;
                        _15136.x = _4358.x;
                        _15136.y = _4358.y;
                        _15136.z = _4358.z;
                        _16581 = _15136;
                    }
                    else
                    {
                        _16581 = _15129;
                    }
                    float4 _15142 = _16581;
                    _15142.w = _4340 * fast::min(1.0 / (1.0 + (_4340 * ((1.0 / fast::clamp(length(((_1014.sample(_1014Smplr, _4249.xy, uint(rint(_4249.z)), level(0.0)).xyz * 2.0) - float3(1.0)) * _4260), 0.0, 1.0)) - 1.0))), 1.0 / (1.0 + (_4340 * ((1.0 / fast::clamp(length(((_1014.sample(_1014Smplr, _4249.xy, uint(rint(_4249.z)), level(fast::max(1.0, _4318.x))).xyz * 2.0) - float3(1.0)) * _4260), 0.0, 1.0)) - 1.0))));
                    _16583 = fast::normalize(float3x3(_3497._m4, _3497._m5, _3497._m3) * (((_4250.xyz * 2.0) - float3(1.0)) * _4260));
                    _16582 = _15142;
                }
                float3 _4417 = powr(fast::max(_16582.xyz, float3(0.0)), float3(2.2000000476837158203125));
                float4 _15144 = _16582;
                _15144.x = _4417.x;
                _15144.y = _4417.y;
                _15144.z = _4417.z;
                float _4425 = fract(sin(dot(_3497._m0, float3(12.98980045318603515625, 78.233001708984375, 45.16400146484375))) * 43758.546875) * 6.28318500518798828125;
                float _4129 = sin(_4425);
                float _4131 = cos(_4425);
                float3 _4540 = fast::normalize(_3497._m1);
                float _4561 = 0.5 * _4540.z;
                float4 _4599 = _1485.sample(_1485Smplr, _3497._m7);
                float4 _4606 = _1485.sample(_1485Smplr, _3497._m7);
                float _4571 = fast::max(0.25, _4599.y) * (1.0 - (_4606.x * _336._m16));
                float3 _16586;
                _16586 = float3(0.0);
                for (int _16585 = 0; _16585 < _336._m27; )
                {
                    float3 _4659 = (_336._m29[_16585]._m1.xyz * _336._m29[_16585]._m1.w) * _336._m13;
                    _16586 += (powr(fast::max(mix(float3(dot(_4659, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _4659, float3(_336._m14)), float3(0.0)), float3(2.2000000476837158203125)) * fast::max(_336._m29[_16585]._m0.z, 0.0));
                    _16585++;
                    continue;
                }
                float3 _4594 = (powr(fast::max((powr(float3(2.0) + _909.sample(_909Smplr, _4540, level(6.0)).xyz, float3(2.0)) * float3(_336._m12)) * _4571, float3(0.0)), float3(2.2000000476837158203125)) * mix(0.5, 1.0, 0.5 + _4561)) + (((_16586 * float3(0.1500000059604644775390625, 0.1599999964237213134765625, 0.0900000035762786865234375)) * powr(fast::max(float3(_4571), float3(0.0)), float3(2.2000000476837158203125))) * (0.5 - _4561));
                float3 _16598;
                float3 _16601;
                if (_336._m23 == 0)
                {
                    int3 _4700 = clamp(int3(floor(((_3497._m0 - _336._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_336._m5._m3.xyz) - int3(1));
                    int _4721 = ((((_4700.z * int(_336._m5._m3.y)) + _4700.y) * int(_336._m5._m3.x)) + _4700.x) * 2;
                    int _4727 = _4721 + 1;
                    float3 _16599;
                    float3 _16602;
                    _16602 = float3(0.0);
                    _16599 = float3(0.0);
                    float3 _17210;
                    float3 _17211;
                    for (int _16587 = 0; _16587 < _1396._m0[_4727]; _16602 = _17211, _16599 = _17210, _16587++)
                    {
                        int _4470 = _1396._m0[_4721] + _16587;
                        do
                        {
                            float3 _4764 = _2859._m1[_1413._m0[_4470]]._m0.xyz - _3497._m0;
                            float _4773 = fast::clamp(1.0 - (length(_4764) / _2859._m1[_1413._m0[_4470]]._m0.w), 0.0, 1.0);
                            if (_4773 <= 0.0)
                            {
                                _17211 = _16602;
                                _17210 = _16599;
                                break;
                            }
                            float3 _4787 = fast::normalize(_336._m2 * float4(_4764, 0.0)).xyz;
                            float _4802 = dot(_4787, _16583);
                            float _17058;
                            if ((((_1039._m7 & 112) != int(0u)) || ((_1039._m7 & 8) != int(0u))) || (_1039._m14 != 0))
                            {
                                _17058 = abs(_4802);
                            }
                            else
                            {
                                _17058 = fast::max(0.0, _4802);
                            }
                            if ((_4773 * _17058) <= 0.0)
                            {
                                _17211 = _16602;
                                _17210 = _16599;
                                break;
                            }
                            float3 _4874 = (_2859._m1[_1413._m0[_4470]]._m1.xyz * _2859._m1[_1413._m0[_4470]]._m1.w) * _336._m13;
                            float3 _4887 = powr(fast::max(mix(float3(dot(_4874, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _4874, float3(_336._m14)) * _4773, float3(0.0)), float3(2.2000000476837158203125));
                            float _17116;
                            do
                            {
                                if (_2859._m1[_1413._m0[_4470]]._m2.x < 0.0)
                                {
                                    _17116 = 1.0;
                                    break;
                                }
                                float2 _4950 = float2(int2(_2207.get_width(), _2207.get_height()));
                                float2 _4957 = _2859._m1[_1413._m0[_4470]]._m2 / _4950;
                                float3 _4967 = _3497._m0 - _2859._m1[_1413._m0[_4470]]._m0.xyz;
                                float _4979 = ((_2859._m1[_1413._m0[_4470]]._m0.w * 3.0) * (length(_4967) / _2859._m1[_1413._m0[_4470]]._m0.w)) * 0.004999999888241291046142578125;
                                float3 _5001 = (_3497._m0 + ((_3497._m1 * _4979) * (1.0 - fast::max(dot(_3497._m1, fast::normalize(-_4967)), 0.0)))) - _2859._m1[_1413._m0[_4470]]._m0.xyz;
                                float _5007 = length(_5001) / _2859._m1[_1413._m0[_4470]]._m0.w;
                                float3 _5138 = abs(_5001);
                                float _5140 = _5138.x;
                                float _5142 = _5138.y;
                                bool _5143 = _5140 >= _5142;
                                bool _5151;
                                if (_5143)
                                {
                                    _5151 = _5140 >= _5138.z;
                                }
                                else
                                {
                                    _5151 = _5143;
                                }
                                int _17061;
                                if (_5151)
                                {
                                    _17061 = (_5001.x > 0.0) ? 0 : 1;
                                }
                                else
                                {
                                    bool _5177 = _5142 >= _5140;
                                    bool _5185;
                                    if (_5177)
                                    {
                                        _5185 = _5142 >= _5138.z;
                                    }
                                    else
                                    {
                                        _5185 = _5177;
                                    }
                                    int _17063;
                                    if (_5185)
                                    {
                                        _17063 = (_5001.y > 0.0) ? 2 : 3;
                                    }
                                    else
                                    {
                                        _17063 = (_5001.z > 0.0) ? 4 : 5;
                                    }
                                    _17061 = _17063;
                                }
                                float3 _17066;
                                float3 _17071;
                                if (_17061 == 0)
                                {
                                    _17071 = float3(0.0, -1.0, 0.0);
                                    _17066 = float3(0.0, 0.0, -1.0);
                                }
                                else
                                {
                                    float3 _17067;
                                    float3 _17072;
                                    if (_17061 == 1)
                                    {
                                        _17072 = float3(0.0, -1.0, 0.0);
                                        _17067 = float3(0.0, 0.0, 1.0);
                                    }
                                    else
                                    {
                                        float3 _17068;
                                        float3 _17073;
                                        if (_17061 == 2)
                                        {
                                            _17073 = float3(0.0, 0.0, 1.0);
                                            _17068 = float3(1.0, 0.0, 0.0);
                                        }
                                        else
                                        {
                                            bool _5249 = _17061 == 3;
                                            float3 _17069;
                                            if (_5249)
                                            {
                                                _17069 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                _17069 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_17061 == 4));
                                            }
                                            _17073 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_5249));
                                            _17068 = _17069;
                                        }
                                        _17072 = _17073;
                                        _17067 = _17068;
                                    }
                                    _17071 = _17072;
                                    _17066 = _17067;
                                }
                                float2 _5019 = float2(0.5) / _4950;
                                float2 _5022 = _4957 + _5019;
                                float2 _5028 = (_4957 + float2(0.03125)) - _5019;
                                float _5035 = _4773 * fast::clamp(1.0 - (_3507 * 0.00048828125), 0.0, 1.0);
                                int _17076;
                                if (_5035 > 0.300000011920928955078125)
                                {
                                    _17076 = 1;
                                }
                                else
                                {
                                    _17076 = (_5035 > 0.100000001490116119384765625) ? 2 : 4;
                                }
                                int _5048 = max(1, (_336._m18 / _17076));
                                float _17078;
                                _17078 = 0.0;
                                float _5122;
                                for (int _17077 = 0; _17077 < _5048; _17078 = _5122, _17077++)
                                {
                                    float3 _5094 = _5001 + (((_17066 * ((_4131 * _2474[_17077].x) - (_4129 * _2474[_17077].y))) - (_17071 * ((_4129 * _2474[_17077].x) + (_4131 * _2474[_17077].y)))) * _4979);
                                    float3 _5266 = abs(_5094);
                                    float _5268 = _5266.x;
                                    float _5270 = _5266.y;
                                    bool _5271 = _5268 >= _5270;
                                    bool _5279;
                                    if (_5271)
                                    {
                                        _5279 = _5268 >= _5266.z;
                                    }
                                    else
                                    {
                                        _5279 = _5271;
                                    }
                                    float _17079;
                                    float _17084;
                                    float _17089;
                                    int _17094;
                                    if (_5279)
                                    {
                                        bool _5285 = _5094.x > 0.0;
                                        float _17080;
                                        if (_5285)
                                        {
                                            _17080 = -_5094.z;
                                        }
                                        else
                                        {
                                            _17080 = _5094.z;
                                        }
                                        _17094 = _5285 ? 0 : 1;
                                        _17089 = _5268;
                                        _17084 = -_5094.y;
                                        _17079 = _17080;
                                    }
                                    else
                                    {
                                        bool _5305 = _5270 >= _5268;
                                        bool _5313;
                                        if (_5305)
                                        {
                                            _5313 = _5270 >= _5266.z;
                                        }
                                        else
                                        {
                                            _5313 = _5305;
                                        }
                                        float _17081;
                                        float _17086;
                                        float _17091;
                                        int _17096;
                                        if (_5313)
                                        {
                                            bool _5319 = _5094.y > 0.0;
                                            float _17087;
                                            if (_5319)
                                            {
                                                _17087 = _5094.z;
                                            }
                                            else
                                            {
                                                _17087 = -_5094.z;
                                            }
                                            _17096 = _5319 ? 2 : 3;
                                            _17091 = _5270;
                                            _17086 = _17087;
                                            _17081 = _5094.x;
                                        }
                                        else
                                        {
                                            bool _5337 = _5094.z > 0.0;
                                            float _17083;
                                            if (_5337)
                                            {
                                                _17083 = _5094.x;
                                            }
                                            else
                                            {
                                                _17083 = -_5094.x;
                                            }
                                            _17096 = _5337 ? 4 : 5;
                                            _17091 = _5266.z;
                                            _17086 = -_5094.y;
                                            _17081 = _17083;
                                        }
                                        _17094 = _17096;
                                        _17089 = _17091;
                                        _17084 = _17086;
                                        _17079 = _17081;
                                    }
                                    float2 _5362 = (float2(_17079, _17084) / float2(2.0 * _17089)) + float2(0.5);
                                    _5362.y = 1.0 - _5362.y;
                                    float3 _5118 = float3(fast::clamp(_4957 + (_5362 * float2(0.03125)), _5022, _5028), _5007);
                                    float _17099;
                                    do
                                    {
                                        if (_17094 == 0)
                                        {
                                            _17099 = _2207.sample_compare(_2207Smplr, _5118.xy, _5007);
                                            break;
                                        }
                                        else
                                        {
                                            if (_17094 == 1)
                                            {
                                                _17099 = _2218.sample_compare(_2218Smplr, _5118.xy, _5007);
                                                break;
                                            }
                                            else
                                            {
                                                if (_17094 == 2)
                                                {
                                                    _17099 = _2229.sample_compare(_2229Smplr, _5118.xy, _5007);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_17094 == 3)
                                                    {
                                                        _17099 = _2240.sample_compare(_2240Smplr, _5118.xy, _5007);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_17094 == 4)
                                                        {
                                                            _17099 = _2251.sample_compare(_2251Smplr, _5118.xy, _5007);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            _17099 = _2258.sample_compare(_2258Smplr, _5118.xy, _5007);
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
                                    _5122 = _17078 + _17099;
                                }
                                _17116 = _17078 / float(_5048);
                                break;
                            } while(false);
                            if (_17116 <= 0.0)
                            {
                                _17211 = _16602;
                                _17210 = _16599;
                                break;
                            }
                            _17211 = _16602 + ((_4887 * _17058) * _17116);
                            _17210 = _16599 + (((_4887 * _17116) * _15144.xyz) * powr(fast::max(0.0, dot(fast::normalize(_4787 + _3502), _16583)), _16582.w));
                            break;
                        } while(false);
                    }
                    _16601 = _16602;
                    _16598 = _16599;
                }
                else
                {
                    _16601 = float3(0.0);
                    _16598 = float3(0.0);
                }
                float3 _16597;
                float3 _16600;
                _16600 = _16601;
                _16597 = _16598;
                spvUnsafeArray<uint4, 4> _4438;
                float3 _17403;
                float3 _17404;
                for (int _16588 = 0; _16588 < _2889._m0; _16600 = _17404, _16597 = _17403, _16588++)
                {
                    _4438[0] = _2896._m0[0u];
                    _4438[1] = _2896._m0[1u];
                    _4438[2] = _2896._m0[2u];
                    _4438[3] = _2896._m0[3u];
                    if ((_4438[_16588 >> 7][(_16588 >> 5) & 3] & (1u << uint(_16588 & 31))) != 0u)
                    {
                        float3 _17030;
                        float3 _17031;
                        do
                        {
                            float3 _5488 = _2889._m1[_16588]._m0.xyz - _3497._m0;
                            float _5497 = fast::clamp(1.0 - (length(_5488) / _2889._m1[_16588]._m0.w), 0.0, 1.0);
                            if (_5497 <= 0.0)
                            {
                                _17031 = _16600;
                                _17030 = _16597;
                                break;
                            }
                            float3 _5511 = fast::normalize(_336._m2 * float4(_5488, 0.0)).xyz;
                            float _5526 = dot(_5511, _16583);
                            float _16878;
                            if ((((_1039._m7 & 112) != int(0u)) || ((_1039._m7 & 8) != int(0u))) || (_1039._m14 != 0))
                            {
                                _16878 = abs(_5526);
                            }
                            else
                            {
                                _16878 = fast::max(0.0, _5526);
                            }
                            if ((_5497 * _16878) <= 0.0)
                            {
                                _17031 = _16600;
                                _17030 = _16597;
                                break;
                            }
                            float3 _5598 = (_2889._m1[_16588]._m1.xyz * _2889._m1[_16588]._m1.w) * _336._m13;
                            float3 _5611 = powr(fast::max(mix(float3(dot(_5598, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _5598, float3(_336._m14)) * _5497, float3(0.0)), float3(2.2000000476837158203125));
                            float _16936;
                            do
                            {
                                if (_2889._m1[_16588]._m2.x < 0.0)
                                {
                                    _16936 = 1.0;
                                    break;
                                }
                                float2 _5674 = float2(int2(_2207.get_width(), _2207.get_height()));
                                float2 _5681 = _2889._m1[_16588]._m2 / _5674;
                                float3 _5691 = _3497._m0 - _2889._m1[_16588]._m0.xyz;
                                float _5703 = ((_2889._m1[_16588]._m0.w * 3.0) * (length(_5691) / _2889._m1[_16588]._m0.w)) * 0.004999999888241291046142578125;
                                float3 _5725 = (_3497._m0 + ((_3497._m1 * _5703) * (1.0 - fast::max(dot(_3497._m1, fast::normalize(-_5691)), 0.0)))) - _2889._m1[_16588]._m0.xyz;
                                float _5731 = length(_5725) / _2889._m1[_16588]._m0.w;
                                float3 _5862 = abs(_5725);
                                float _5864 = _5862.x;
                                float _5866 = _5862.y;
                                bool _5867 = _5864 >= _5866;
                                bool _5875;
                                if (_5867)
                                {
                                    _5875 = _5864 >= _5862.z;
                                }
                                else
                                {
                                    _5875 = _5867;
                                }
                                int _16881;
                                if (_5875)
                                {
                                    _16881 = (_5725.x > 0.0) ? 0 : 1;
                                }
                                else
                                {
                                    bool _5901 = _5866 >= _5864;
                                    bool _5909;
                                    if (_5901)
                                    {
                                        _5909 = _5866 >= _5862.z;
                                    }
                                    else
                                    {
                                        _5909 = _5901;
                                    }
                                    int _16883;
                                    if (_5909)
                                    {
                                        _16883 = (_5725.y > 0.0) ? 2 : 3;
                                    }
                                    else
                                    {
                                        _16883 = (_5725.z > 0.0) ? 4 : 5;
                                    }
                                    _16881 = _16883;
                                }
                                float3 _16886;
                                float3 _16891;
                                if (_16881 == 0)
                                {
                                    _16891 = float3(0.0, -1.0, 0.0);
                                    _16886 = float3(0.0, 0.0, -1.0);
                                }
                                else
                                {
                                    float3 _16887;
                                    float3 _16892;
                                    if (_16881 == 1)
                                    {
                                        _16892 = float3(0.0, -1.0, 0.0);
                                        _16887 = float3(0.0, 0.0, 1.0);
                                    }
                                    else
                                    {
                                        float3 _16888;
                                        float3 _16893;
                                        if (_16881 == 2)
                                        {
                                            _16893 = float3(0.0, 0.0, 1.0);
                                            _16888 = float3(1.0, 0.0, 0.0);
                                        }
                                        else
                                        {
                                            bool _5973 = _16881 == 3;
                                            float3 _16889;
                                            if (_5973)
                                            {
                                                _16889 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                _16889 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_16881 == 4));
                                            }
                                            _16893 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_5973));
                                            _16888 = _16889;
                                        }
                                        _16892 = _16893;
                                        _16887 = _16888;
                                    }
                                    _16891 = _16892;
                                    _16886 = _16887;
                                }
                                float2 _5743 = float2(0.5) / _5674;
                                float2 _5746 = _5681 + _5743;
                                float2 _5752 = (_5681 + float2(0.03125)) - _5743;
                                float _5759 = _5497 * fast::clamp(1.0 - (_3507 * 0.00048828125), 0.0, 1.0);
                                int _16896;
                                if (_5759 > 0.300000011920928955078125)
                                {
                                    _16896 = 1;
                                }
                                else
                                {
                                    _16896 = (_5759 > 0.100000001490116119384765625) ? 2 : 4;
                                }
                                int _5772 = max(1, (_336._m18 / _16896));
                                float _16898;
                                _16898 = 0.0;
                                float _5846;
                                for (int _16897 = 0; _16897 < _5772; _16898 = _5846, _16897++)
                                {
                                    float3 _5818 = _5725 + (((_16886 * ((_4131 * _2474[_16897].x) - (_4129 * _2474[_16897].y))) - (_16891 * ((_4129 * _2474[_16897].x) + (_4131 * _2474[_16897].y)))) * _5703);
                                    float3 _5990 = abs(_5818);
                                    float _5992 = _5990.x;
                                    float _5994 = _5990.y;
                                    bool _5995 = _5992 >= _5994;
                                    bool _6003;
                                    if (_5995)
                                    {
                                        _6003 = _5992 >= _5990.z;
                                    }
                                    else
                                    {
                                        _6003 = _5995;
                                    }
                                    float _16899;
                                    float _16904;
                                    float _16909;
                                    int _16914;
                                    if (_6003)
                                    {
                                        bool _6009 = _5818.x > 0.0;
                                        float _16900;
                                        if (_6009)
                                        {
                                            _16900 = -_5818.z;
                                        }
                                        else
                                        {
                                            _16900 = _5818.z;
                                        }
                                        _16914 = _6009 ? 0 : 1;
                                        _16909 = _5992;
                                        _16904 = -_5818.y;
                                        _16899 = _16900;
                                    }
                                    else
                                    {
                                        bool _6029 = _5994 >= _5992;
                                        bool _6037;
                                        if (_6029)
                                        {
                                            _6037 = _5994 >= _5990.z;
                                        }
                                        else
                                        {
                                            _6037 = _6029;
                                        }
                                        float _16901;
                                        float _16906;
                                        float _16911;
                                        int _16916;
                                        if (_6037)
                                        {
                                            bool _6043 = _5818.y > 0.0;
                                            float _16907;
                                            if (_6043)
                                            {
                                                _16907 = _5818.z;
                                            }
                                            else
                                            {
                                                _16907 = -_5818.z;
                                            }
                                            _16916 = _6043 ? 2 : 3;
                                            _16911 = _5994;
                                            _16906 = _16907;
                                            _16901 = _5818.x;
                                        }
                                        else
                                        {
                                            bool _6061 = _5818.z > 0.0;
                                            float _16903;
                                            if (_6061)
                                            {
                                                _16903 = _5818.x;
                                            }
                                            else
                                            {
                                                _16903 = -_5818.x;
                                            }
                                            _16916 = _6061 ? 4 : 5;
                                            _16911 = _5990.z;
                                            _16906 = -_5818.y;
                                            _16901 = _16903;
                                        }
                                        _16914 = _16916;
                                        _16909 = _16911;
                                        _16904 = _16906;
                                        _16899 = _16901;
                                    }
                                    float2 _6086 = (float2(_16899, _16904) / float2(2.0 * _16909)) + float2(0.5);
                                    _6086.y = 1.0 - _6086.y;
                                    float3 _5842 = float3(fast::clamp(_5681 + (_6086 * float2(0.03125)), _5746, _5752), _5731);
                                    float _16919;
                                    do
                                    {
                                        if (_16914 == 0)
                                        {
                                            _16919 = _2207.sample_compare(_2207Smplr, _5842.xy, _5731);
                                            break;
                                        }
                                        else
                                        {
                                            if (_16914 == 1)
                                            {
                                                _16919 = _2218.sample_compare(_2218Smplr, _5842.xy, _5731);
                                                break;
                                            }
                                            else
                                            {
                                                if (_16914 == 2)
                                                {
                                                    _16919 = _2229.sample_compare(_2229Smplr, _5842.xy, _5731);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_16914 == 3)
                                                    {
                                                        _16919 = _2240.sample_compare(_2240Smplr, _5842.xy, _5731);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_16914 == 4)
                                                        {
                                                            _16919 = _2251.sample_compare(_2251Smplr, _5842.xy, _5731);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            _16919 = _2258.sample_compare(_2258Smplr, _5842.xy, _5731);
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
                                    _5846 = _16898 + _16919;
                                }
                                _16936 = _16898 / float(_5772);
                                break;
                            } while(false);
                            if (_16936 <= 0.0)
                            {
                                _17031 = _16600;
                                _17030 = _16597;
                                break;
                            }
                            _17031 = _16600 + ((_5611 * _16878) * _16936);
                            _17030 = _16597 + (((_5611 * _16936) * _15144.xyz) * powr(fast::max(0.0, dot(fast::normalize(_5511 + _3502), _16583)), _16582.w));
                            break;
                        } while(false);
                        _17404 = _17031;
                        _17403 = _17030;
                    }
                    else
                    {
                        _17404 = _16600;
                        _17403 = _16597;
                    }
                }
                float3 _16651;
                do
                {
                    float4 _6262 = _1470.sample(_1470Smplr, _3497._m7);
                    float3 _6270 = ((_6262.xyz * 2.0) - float3(1.0)) * _336._m15;
                    float _6188 = length(_6270);
                    if (_6188 == 0.0)
                    {
                        _16651 = _16600;
                        break;
                    }
                    float _6214 = _6188 * ((dot(_3497._m3, fast::normalize(float3x3(_336._m2[0].xyz, _336._m2[1].xyz, _336._m2[2].xyz) * _6270)) < (-0.25)) ? 0.25 : 1.0);
                    if (_6214 == 0.0)
                    {
                        _16651 = _16600;
                        break;
                    }
                    float3 _6230 = (_3497._m0 * 0.0500000007450580596923828125) + float3(float(_336._m11) * 0.0005000000237487256526947021484375);
                    float3 _6285 = floor(_6230);
                    float3 _6288 = _6230 - _6285;
                    float3 _6296 = (_6288 * _6288) * (float3(3.0) - (_6288 * 2.0));
                    float3 _6370 = fract(_6285 * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6379 = _6370 + float3(dot(_6370, _6370.yxz + float3(19.1900005340576171875)));
                    float _6381 = _6379.x;
                    float _6383 = _6379.y;
                    float _6386 = _6379.z;
                    float3 _6413 = fract((_6285 + float3(1.0, 0.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6422 = _6413 + float3(dot(_6413, _6413.yxz + float3(19.1900005340576171875)));
                    float _6424 = _6422.x;
                    float _6426 = _6422.y;
                    float _6429 = _6422.z;
                    float _6310 = _6296.x;
                    float3 _6456 = fract((_6285 + float3(0.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6465 = _6456 + float3(dot(_6456, _6456.yxz + float3(19.1900005340576171875)));
                    float _6467 = _6465.x;
                    float _6469 = _6465.y;
                    float _6472 = _6465.z;
                    float3 _6499 = fract((_6285 + float3(1.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6508 = _6499 + float3(dot(_6499, _6499.yxz + float3(19.1900005340576171875)));
                    float _6510 = _6508.x;
                    float _6512 = _6508.y;
                    float _6515 = _6508.z;
                    float _6328 = _6296.z;
                    float3 _6542 = fract((_6285 + float3(0.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6551 = _6542 + float3(dot(_6542, _6542.yxz + float3(19.1900005340576171875)));
                    float _6553 = _6551.x;
                    float _6555 = _6551.y;
                    float _6558 = _6551.z;
                    float3 _6585 = fract((_6285 + float3(1.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6594 = _6585 + float3(dot(_6585, _6585.yxz + float3(19.1900005340576171875)));
                    float _6596 = _6594.x;
                    float _6598 = _6594.y;
                    float _6601 = _6594.z;
                    float3 _6628 = fract((_6285 + float3(0.0, 1.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6637 = _6628 + float3(dot(_6628, _6628.yxz + float3(19.1900005340576171875)));
                    float _6639 = _6637.x;
                    float _6641 = _6637.y;
                    float _6644 = _6637.z;
                    float3 _6671 = fract((_6285 + float3(1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6680 = _6671 + float3(dot(_6671, _6671.yxz + float3(19.1900005340576171875)));
                    float _6682 = _6680.x;
                    float _6684 = _6680.y;
                    float _6687 = _6680.z;
                    float _6365 = mix(mix(mix(dot(_6288, float3(-1.0) + (fract(float3((_6381 + _6383) * _6386, (_6381 + _6386) * _6383, (_6383 + _6386) * _6381)) * 2.0)), dot(_6288 - float3(1.0, 0.0, 0.0), float3(-1.0) + (fract(float3((_6424 + _6426) * _6429, (_6424 + _6429) * _6426, (_6426 + _6429) * _6424)) * 2.0)), _6310), mix(dot(_6288 - float3(0.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_6467 + _6469) * _6472, (_6467 + _6472) * _6469, (_6469 + _6472) * _6467)) * 2.0)), dot(_6288 - float3(1.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_6510 + _6512) * _6515, (_6510 + _6515) * _6512, (_6512 + _6515) * _6510)) * 2.0)), _6310), _6328), mix(mix(dot(_6288 - float3(0.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_6553 + _6555) * _6558, (_6553 + _6558) * _6555, (_6555 + _6558) * _6553)) * 2.0)), dot(_6288 - float3(1.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_6596 + _6598) * _6601, (_6596 + _6601) * _6598, (_6598 + _6601) * _6596)) * 2.0)), _6310), mix(dot(_6288 - float3(0.0, 1.0, 1.0), float3(-1.0) + (fract(float3((_6639 + _6641) * _6644, (_6639 + _6644) * _6641, (_6641 + _6644) * _6639)) * 2.0)), dot(_6288 - float3(1.0), float3(-1.0) + (fract(float3((_6682 + _6684) * _6687, (_6682 + _6687) * _6684, (_6684 + _6687) * _6682)) * 2.0)), _6310), _6328), _6296.y);
                    _16651 = _16600 + fast::max(float3(0.0), ((_4594 + _16600) * _6214) * fast::clamp(powr(1.019999980926513671875 - abs(_6365), 5.0), 0.0, 1.0));
                    break;
                } while(false);
                bool _6732 = (_1039._m7 & 112) != int(0u);
                bool _6736 = (_1039._m7 & 8) != int(0u);
                bool _6739 = _1039._m14 != 0;
                float3 _16653;
                float3 _16654;
                _16654 = _16651;
                _16653 = _16597;
                float3 _17417;
                float3 _17418;
                float _17563;
                float _16792;
                for (int _16652 = 0; _16652 < _336._m27; _16792 = _17563, _16654 = _17418, _16653 = _17417, _16652++)
                {
                    float3 _6759 = fast::normalize(_336._m2 * float4(_336._m29[_16652]._m0.xyz, 0.0)).xyz;
                    float _6763 = dot(_6759, _16583);
                    float _16760;
                    if ((_6732 || _6736) || _6739)
                    {
                        _16760 = abs(_6763);
                    }
                    else
                    {
                        _16760 = fast::max(0.0, _6763);
                    }
                    if (_16760 <= 0.0)
                    {
                        _17563 = _16792;
                        _17418 = _16654;
                        _17417 = _16653;
                        continue;
                    }
                    float _16807;
                    if (_336._m29[_16652]._m5 > 0.0)
                    {
                        float _6878 = mix(1.0, _1662.sample(_1662Smplr, (((_3497._m0.xy + (_336._m41.xy * (_336._m41.z - _3497._m0.z))) - _336._m40.xy) * _336._m40.zw), level(0.0)).x, _336._m29[_16652]._m5 * fast::clamp(1.0 - ((_3497._m0.z - _336._m41.z) * _336._m41.w), 0.0, 1.0));
                        if (_6878 <= 0.0)
                        {
                            _17563 = _16792;
                            _17418 = _16654;
                            _17417 = _16653;
                            continue;
                        }
                        _16807 = _6878;
                    }
                    else
                    {
                        _16807 = 1.0;
                    }
                    float _16787;
                    do
                    {
                        if (_336._m29[_16652]._m3 == 0)
                        {
                            _16787 = 1.0;
                            break;
                        }
                        float2 _6930 = float2(1.0) / float2(int3(_1777.get_width(), _1777.get_height(), _1777.get_array_size()).xy);
                        bool _16779;
                        float _16788;
                        int _16763 = 0;
                        for (;;)
                        {
                            if (_16763 < _336._m29[_16652]._m3)
                            {
                                int _7013 = _16763 / 4;
                                int _7015 = spvSMod(_16763, 4);
                                float4 _7031 = _336._m29[_16652]._m7[_16763] * float4(_3497._m0 + (_4540 * _336._m29[_16652]._m2[_7013][_7015]), 1.0);
                                float _7034 = _7031.x * 0.5;
                                float _7035 = _7034 + 0.5;
                                float _7038 = _7031.y * 0.5;
                                float _7039 = 0.5 - _7038;
                                float _7041 = _7031.z;
                                float3 _7042 = float3(_7035, _7039, _7041);
                                float _7058 = _6930.x * 2.0;
                                float _7059 = fast::min(fast::min(_7035, _7039), fast::min(0.5 - _7034, _7038 + 0.5)) - _7058;
                                if ((isunordered(_7059, 0.0) || _7059 < 0.0))
                                {
                                    _16763++;
                                    continue;
                                }
                                float _7107 = float(_336._m29[_16652]._m4 + _16763);
                                int _16764;
                                float _16765;
                                _16765 = 0.0;
                                _16764 = -1;
                                float _16786;
                                for (; _16764 <= 1; _16765 = _16786, _16764++)
                                {
                                    _16786 = _16765;
                                    for (int _16784 = -1; _16784 <= 1; )
                                    {
                                        float4 _7134 = float4(_7042.xy + (float2(float(_16764), float(_16784)) * _6930), _7107, _7041);
                                        _16786 += _1777.sample_compare(_1777Smplr, _7134.xy, uint(rint(_7134.z)), _7041);
                                        _16784++;
                                        continue;
                                    }
                                }
                                float _7148 = _16765 * 0.111111111938953399658203125;
                                int _7079 = _16763 + 1;
                                bool _7085 = _336._m29[_16652]._m6 > 0.0;
                                float _16766;
                                if ((_7079 == _336._m29[_16652]._m3) && _7085)
                                {
                                    _16766 = mix(1.0, _7148, fast::clamp(_7059 / _336._m29[_16652]._m6, 0.0, 1.0));
                                }
                                else
                                {
                                    _16766 = _7148;
                                }
                                float _6955 = _7059 * 10.0;
                                bool _6957 = _6955 < 1.0;
                                bool _6964;
                                if (_6957)
                                {
                                    _6964 = _7079 < _336._m29[_16652]._m3;
                                }
                                else
                                {
                                    _6964 = _6957;
                                }
                                float _16776;
                                if (_6964)
                                {
                                    float4 _7173 = _336._m29[_16652]._m7[_7079] * float4(_3497._m0 + (_4540 * _336._m29[_16652]._m2[_7079 / 4][spvSMod(_7079, 4)]), 1.0);
                                    float _7176 = _7173.x * 0.5;
                                    float _7177 = _7176 + 0.5;
                                    float _7180 = _7173.y * 0.5;
                                    float _7181 = 0.5 - _7180;
                                    float _7183 = _7173.z;
                                    float3 _7184 = float3(_7177, _7181, _7183);
                                    float _7201 = fast::min(fast::min(_7177, _7181), fast::min(0.5 - _7176, _7180 + 0.5)) - _7058;
                                    float _16777;
                                    if (_7201 >= 0.0)
                                    {
                                        float _7249 = float(_336._m29[_16652]._m4 + _7079);
                                        int _16771;
                                        float _16772;
                                        _16772 = 0.0;
                                        _16771 = -1;
                                        float _16783;
                                        for (; _16771 <= 1; _16772 = _16783, _16771++)
                                        {
                                            _16783 = _16772;
                                            for (int _16781 = -1; _16781 <= 1; )
                                            {
                                                float4 _7276 = float4(_7184.xy + (float2(float(_16771), float(_16781)) * _6930), _7249, _7183);
                                                _16783 += _1777.sample_compare(_1777Smplr, _7276.xy, uint(rint(_7276.z)), _7183);
                                                _16781++;
                                                continue;
                                            }
                                        }
                                        float _7290 = _16772 * 0.111111111938953399658203125;
                                        float _16773;
                                        if (((_16763 + 2) == _336._m29[_16652]._m3) && _7085)
                                        {
                                            _16773 = mix(1.0, _7290, fast::clamp(_7201 / _336._m29[_16652]._m6, 0.0, 1.0));
                                        }
                                        else
                                        {
                                            _16773 = _7290;
                                        }
                                        _16777 = mix(_16773, _16766, _6955);
                                    }
                                    else
                                    {
                                        float _16778;
                                        if (_7085)
                                        {
                                            _16778 = mix(1.0, _16766, _6955);
                                        }
                                        else
                                        {
                                            _16778 = _16766;
                                        }
                                        _16777 = _16778;
                                    }
                                    _16776 = _16777;
                                }
                                else
                                {
                                    _16776 = _16766;
                                }
                                _16788 = _16776;
                                _16779 = true;
                                break;
                            }
                            else
                            {
                                _16788 = _16792;
                                _16779 = false;
                                break;
                            }
                        }
                        if (_16779)
                        {
                            _16787 = _16788;
                            break;
                        }
                        _16787 = 1.0;
                        break;
                    } while(false);
                    float _6805 = _16807 * _16787;
                    if (_6805 <= 0.0)
                    {
                        _17563 = _16787;
                        _17418 = _16654;
                        _17417 = _16653;
                        continue;
                    }
                    float3 _7310 = (_336._m29[_16652]._m1.xyz * _336._m29[_16652]._m1.w) * _336._m13;
                    float3 _7323 = powr(fast::max(mix(float3(dot(_7310, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _7310, float3(_336._m14)), float3(0.0)), float3(2.2000000476837158203125));
                    _17563 = _16787;
                    _17418 = _16654 + ((_7323 * _16760) * _6805);
                    _17417 = _16653 + (((_7323 * _6805) * _15144.xyz) * powr(fast::max(0.0, dot(fast::normalize(_6759 + _3502), _16583)), _16582.w));
                }
                _16680 = _16583;
                _16676 = _15144;
                _16661 = _16653;
                _16656 = _16654;
                _16655 = _4594;
            }
            else
            {
                _16680 = _15738;
                _16676 = _15763;
                _16661 = float3(0.0);
                _16656 = float3(0.0);
                _16655 = float3(0.0);
            }
            float3 _16670;
            float3 _16671;
            float3 _16672;
            if (_4117 > 0.0)
            {
                float3 _4155 = float3(_4117);
                bool _7375;
                if (_3517)
                {
                    _7375 = (_1039._m7 & 120) == 0;
                }
                else
                {
                    _7375 = _3517;
                }
                float3 _7378 = fast::normalize(_3497._m1);
                float3 _16658;
                _16658 = float3(0.0);
                float3 _17419;
                for (int _16657 = 0; _16657 < _336._m27; _16658 = _17419, _16657++)
                {
                    float _7391 = dot(_336._m29[_16657]._m0.xyz, _7378);
                    float _16738;
                    if (_7375)
                    {
                        _16738 = fast::max(0.0, _7391);
                    }
                    else
                    {
                        _16738 = abs(_7391);
                    }
                    if (_16738 <= 0.0)
                    {
                        _17419 = _16658;
                        continue;
                    }
                    float _16740;
                    if (_336._m29[_16657]._m5 > 0.0)
                    {
                        _16740 = mix(1.0, _1662.sample(_1662Smplr, (((_3497._m0.xy + (_336._m41.xy * (_336._m41.z - _3497._m0.z))) - _336._m40.xy) * _336._m40.zw), level(0.0)).x, _336._m29[_16657]._m5 * fast::clamp(1.0 - ((_3497._m0.z - _336._m41.z) * _336._m41.w), 0.0, 1.0));
                    }
                    else
                    {
                        _16740 = 1.0;
                    }
                    float _16753;
                    if (_16740 > 0.0)
                    {
                        float _16743;
                        do
                        {
                            int _7507 = _336._m29[_16657]._m3 - 1;
                            if (_7507 < 0)
                            {
                                _16743 = 1.0;
                                break;
                            }
                            float4 _7588 = _336._m29[_16657]._m7[_7507] * float4(_3497._m0 + (_7378 * _336._m29[_16657]._m2[_7507 / 4][spvSMod(_7507, 4)]), 1.0);
                            float _7591 = _7588.x * 0.5;
                            float _7592 = _7591 + 0.5;
                            float _7595 = _7588.y * 0.5;
                            float _7596 = 0.5 - _7595;
                            float _7598 = _7588.z;
                            float _7616 = fast::min(fast::min(_7592, _7596), fast::min(0.5 - _7591, _7595 + 0.5)) - ((float2(1.0) / float2(int3(_1777.get_width(), _1777.get_height(), _1777.get_array_size()).xy)).x * 2.0);
                            if ((isunordered(_7616, 0.0) || _7616 < 0.0))
                            {
                                _16743 = 1.0;
                                break;
                            }
                            float4 _7543 = float4(_7592, _7596, float(_336._m29[_16657]._m4 + _7507), _7598);
                            float _7545 = _1777.sample_compare(_1777Smplr, _7543.xy, uint(rint(_7543.z)), _7598);
                            float _16742;
                            if (_336._m29[_16657]._m6 > 0.0)
                            {
                                _16742 = mix(1.0, _7545, fast::clamp(_7616 / _336._m29[_16657]._m6, 0.0, 1.0));
                            }
                            else
                            {
                                _16742 = _7545;
                            }
                            _16743 = _16742;
                            break;
                        } while(false);
                        _16753 = _16740 * _16743;
                    }
                    else
                    {
                        _16753 = _16740;
                    }
                    float3 _7638 = (_336._m29[_16657]._m1.xyz * _336._m29[_16657]._m1.w) * _336._m13;
                    _17419 = _16658 + ((powr(fast::max(mix(float3(dot(_7638, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _7638, float3(_336._m14)), float3(0.0)), float3(2.2000000476837158203125)) * _16738) * _16753);
                }
                _16672 = mix(_16655, _3497._m9, _4155);
                _16671 = mix(_16656, _3497._m10 + _16658, _4155);
                _16670 = _16661 * (1.0 - _4117);
            }
            else
            {
                _16672 = _16655;
                _16671 = _16656;
                _16670 = _16661;
            }
            float _4095 = 1.0 - (in.m_3436 * _336._m16);
            float4 _3652 = out.m_3491;
            float3 _7672 = powr(fast::max((powr(fast::max(_3652.xyz, float3(0.0)), float3(2.2000000476837158203125)) * ((_16672 * _4095) + _16671)) + _16670, float3(0.0)), float3(0.4545454680919647216796875));
            out.m_3491.x = _7672.x;
            out.m_3491.y = _7672.y;
            out.m_3491.z = _7672.z;
            if ((_1039._m7 & 65536) != int(0u))
            {
                float3 _16723;
                do
                {
                    float _7703 = 1.0 - _4117;
                    if (_7703 <= 0.0)
                    {
                        _16723 = out.m_3491.xyz;
                        break;
                    }
                    float3 _7714 = float3(_3497._m6, 2.0);
                    float4 _7715 = _1014.sample(_1014Smplr, _7714.xy, uint(rint(_7714.z)));
                    float3x3 _7728 = transpose(float3x3(_336._m2[0].xyz, _336._m2[1].xyz, _336._m2[2].xyz));
                    float3 _7735 = _7728 * reflect(-_3502, _16680);
                    float _7817 = _7735.z;
                    float _7843 = fast::max(dot(_7735, _336._m31.xyz), 0.0);
                    float _7847 = 1.0 - abs(_7817);
                    float _16720;
                    do
                    {
                        if (_336._m7.z <= 0.0)
                        {
                            _16720 = 0.0;
                            break;
                        }
                        float3 _7902 = fast::normalize(_7735);
                        float _7904 = _7902.z;
                        float _16719;
                        if (_7904 > 0.0)
                        {
                            float3 _7968 = -(_7728 * _336._m2[3].xyz);
                            float _7908 = _7968.z;
                            _16719 = fast::clamp((fast::max(_336._m35 - _7908, 0.0) + (_336._m37 * exp((-fast::max(fast::max(_7908, _336._m35) - _336._m35, 0.0)) / _336._m37))) / (_7904 * _336._m7.y), 0.0, 1.0);
                        }
                        else
                        {
                            _16719 = 1.0;
                        }
                        _16720 = ((_336._m6.w * _336._m34) * (1.0 - smoothstep(0.0, _336._m7.z, _7904))) * mix(_16719, 1.0, _336._m36);
                        break;
                    } while(false);
                    float3 _16722;
                    _16722 = float3(0.0);
                    for (int _16721 = 0; _16721 < _336._m27; )
                    {
                        float3 _8032 = (_336._m29[_16721]._m1.xyz * _336._m29[_16721]._m1.w) * _336._m13;
                        _16722 += (powr(fast::max(mix(float3(dot(_8032, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _8032, float3(_336._m14)), float3(0.0)), float3(2.2000000476837158203125)) * fast::max(_336._m29[_16721]._m0.z, 0.0));
                        _16721++;
                        continue;
                    }
                    float3 _7752 = mix(_16722 * float3(0.1500000059604644775390625, 0.1599999964237213134765625, 0.0900000035762786865234375), powr(fast::max(mix((_909.sample(_909Smplr, float3(-_7735.x, _7735.y, _7817), level(fast::clamp(7.0 - log2(_16676.w + 1.0), 0.0, 6.0))).xyz * _336._m30.xyz) + (_336._m33.xyz * ((((((_7843 * _7843) * _7843) * _7843) * _7847) * _7847) + (0.5 * powr(_7843, 64.0)))), _336._m6.xyz, float3(fast::max(_16720, _336._m6.w * _336._m30.w))), float3(0.0)), float3(2.2000000476837158203125)), float3(smoothstep(-0.100000001490116119384765625, 0.100000001490116119384765625, _7817)));
                    float _7765 = 1.0 - fast::clamp(dot(_16680, _3502), 0.0, 1.0);
                    float _7768 = _7765 * _7765;
                    float3 _7773 = fast::clamp(powr(fast::max(_7715.xyz, float3(0.0)), float3(2.2000000476837158203125)) * 2.0, float3(0.0), float3(1.0));
                    _16723 = powr(fast::max(powr(fast::max(out.m_3491.xyz, float3(0.0)), float3(2.2000000476837158203125)) + (((((_7773 + ((float3(1.0) - _7773) * ((_7768 * _7768) * _7765))) * mix(float3(dot(_7752, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _7752, float3(0.1500000059604644775390625))) * powr(_7715.w, 4.0)) * _4095) * _7703), float3(0.0)), float3(0.4545454680919647216796875));
                    break;
                } while(false);
                out.m_3491.x = _16723.x;
                out.m_3491.y = _16723.y;
                out.m_3491.z = _16723.z;
            }
            float4 _3685 = out.m_3491;
            float _8068 = _336._m6.w * _336._m34;
            float3 _8142 = transpose(float3x3(_336._m2[0].xyz, _336._m2[1].xyz, _336._m2[2].xyz)) * _336._m2[3].xyz;
            float3 _8143 = -_8142;
            float _8095 = _8143.z;
            float _8099 = fast::min(_8095, _3497._m0.z);
            float _8103 = fast::max(_8095, _3497._m0.z);
            float _8106 = _8103 - _8099;
            float _16729;
            if (_8106 > 1.0)
            {
                _16729 = ((fast::min(_8103, _336._m35) - fast::min(_8099, _336._m35)) + (_336._m37 * (exp((-fast::max(fast::max(_8099, _336._m35) - _336._m35, 0.0)) / _336._m37) - exp((-fast::max(fast::max(_8103, _336._m35) - _336._m35, 0.0)) / _336._m37)))) / _8106;
            }
            else
            {
                _16729 = exp((-fast::max((0.5 * (_8099 + _8103)) - _336._m35, 0.0)) / _336._m37);
            }
            float3 _3698 = mix(_3685.xyz, _336._m6.xyz, float3(_8068 * smoothstep(_336._m7.x, fast::max(_336._m7.y, _336._m7.x + 1.0), _3507 * mix(_16729, 1.0, _336._m36))));
            out.m_3491.x = _3698.x;
            out.m_3491.y = _3698.y;
            out.m_3491.z = _3698.z;
            float _16734;
            do
            {
                if (_336._m6.w <= 0.0)
                {
                    _16734 = 0.0;
                    break;
                }
                float _16730;
                do
                {
                    if (_336._m28.y <= 0.0)
                    {
                        _16730 = 0.0;
                        break;
                    }
                    _16730 = smoothstep(_336._m28.x, fast::max(_336._m28.y, _336._m28.x + 1.0), distance(_8143, _3497._m0));
                    break;
                } while(false);
                float _16733;
                do
                {
                    if (_336._m7.w <= 0.0)
                    {
                        _16733 = 0.0;
                        break;
                    }
                    float _16732;
                    _16732 = 0.0;
                    for (int _16731 = 0; _16731 < 16; )
                    {
                        float2 _8310 = mix(_8143.xy, _3497._m0.xy, float2((float(_16731) + 0.5) * 0.0625));
                        float2 _8321 = fast::min(_8310 - _336._m8.xy, _336._m8.zw - _8310);
                        _16732 += (1.0 - smoothstep(0.0, _336._m7.w, fast::min(_8321.x, _8321.y)));
                        _16731++;
                        continue;
                    }
                    _16733 = 1.0 - exp(-(((_16732 * 0.375) * distance(_8143.xy, _3497._m0.xy)) / _336._m7.w));
                    break;
                } while(false);
                _16734 = _336._m6.w * fast::max(_16730, _16733);
                break;
            } while(false);
            if (_16734 > 0.0)
            {
                float4 _3714 = out.m_3491;
                float3 _8361 = fast::normalize(_3497._m0 + _8142);
                float4 _8395 = _909.sample(_909Smplr, float3(-_8361.x, _8361.yz));
                float _8418 = fast::max(dot(_8361, _336._m31.xyz), 0.0);
                float _8422 = 1.0 - abs(_8361.z);
                float _16736;
                do
                {
                    if (_336._m7.z <= 0.0)
                    {
                        _16736 = 0.0;
                        break;
                    }
                    float3 _8477 = fast::normalize(_8361);
                    float _8479 = _8477.z;
                    float _16735;
                    if (_8479 > 0.0)
                    {
                        _16735 = fast::clamp((fast::max(_336._m35 - _8095, 0.0) + (_336._m37 * exp((-fast::max(fast::max(_8095, _336._m35) - _336._m35, 0.0)) / _336._m37))) / (_8479 * _336._m7.y), 0.0, 1.0);
                    }
                    else
                    {
                        _16735 = 1.0;
                    }
                    _16736 = (_8068 * (1.0 - smoothstep(0.0, _336._m7.z, _8479))) * mix(_16735, 1.0, _336._m36);
                    break;
                } while(false);
                float3 _3722 = mix(_3714.xyz, mix((_8395.xyz * _336._m30.xyz) + (_336._m33.xyz * ((((((_8418 * _8418) * _8418) * _8418) * _8422) * _8422) + (0.5 * powr(_8418, 64.0)))), _336._m6.xyz, float3(fast::max(_16736, _336._m6.w * _336._m30.w))), float3(_16734));
                out.m_3491.x = _3722.x;
                out.m_3491.y = _3722.y;
                out.m_3491.z = _3722.z;
            }
        }
        else
        {
            float4 _15711;
            if ((_1039._m14 & 33554432) == 33554432)
            {
                float3 _8609 = transpose(float3x3(_336._m2[0].xyz, _336._m2[1].xyz, _336._m2[2].xyz)) * _336._m2[3].xyz;
                float3 _8610 = -_8609;
                float3 _8565 = fast::normalize(_3497._m0 + _8609);
                float3 _8570 = faceforward(fast::normalize(_3497._m1), _8565, _3497._m1);
                float _8575 = fast::clamp(1.0 + dot(_8570, _8565), 0.0, 1.0);
                float3 _8578 = reflect(_8565, _8570);
                float4 _8626 = _909.sample(_909Smplr, float3(-_8578.x, _8578.yz));
                float _8649 = fast::max(dot(_8578, _336._m31.xyz), 0.0);
                float _8653 = 1.0 - abs(_8578.z);
                float _15710;
                do
                {
                    if (_336._m7.z <= 0.0)
                    {
                        _15710 = 0.0;
                        break;
                    }
                    float3 _8708 = fast::normalize(_8578);
                    float _8710 = _8708.z;
                    float _15709;
                    if (_8710 > 0.0)
                    {
                        float _8714 = _8610.z;
                        _15709 = fast::clamp((fast::max(_336._m35 - _8714, 0.0) + (_336._m37 * exp((-fast::max(fast::max(_8714, _336._m35) - _336._m35, 0.0)) / _336._m37))) / (_8710 * _336._m7.y), 0.0, 1.0);
                    }
                    else
                    {
                        _15709 = 1.0;
                    }
                    _15710 = ((_336._m6.w * _336._m34) * (1.0 - smoothstep(0.0, _336._m7.z, _8710))) * mix(_15709, 1.0, _336._m36);
                    break;
                } while(false);
                float3 _8637 = mix((_8626.xyz * _336._m30.xyz) + (_336._m33.xyz * ((((((_8649 * _8649) * _8649) * _8649) * _8653) * _8653) + (0.5 * powr(_8649, 64.0)))), _336._m6.xyz, float3(fast::max(_15710, _336._m6.w * _336._m30.w)));
                _15711 = float4(_8637, mix(0.07999999821186065673828125, 1.0, (((_8575 * _8575) * _8575) * _8575) * _8575)) * _3497._m8;
            }
            else
            {
                float4 _15708;
                do
                {
                    if ((_1039._m14 & 2048) == 2048)
                    {
                        _15708 = mix(_1183.sample(_1183Smplr, _3497._m6), _1187.sample(_1187Smplr, _3497._m6), float4(_1039._m21));
                        break;
                    }
                    _15708 = _1183.sample(_1183Smplr, _3497._m6);
                    break;
                } while(false);
                _15711 = _15708 * _3497._m8;
            }
            float4 _15714;
            if (_336._m26 == 2)
            {
                float3 _15712;
                do
                {
                    int3 _8872 = clamp(int3(floor(((_3497._m0 - _336._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_336._m5._m3.xyz) - int3(1));
                    int _8899 = (((((_8872.z * int(_336._m5._m3.y)) + _8872.y) * int(_336._m5._m3.x)) + _8872.x) * 2) + 1;
                    if (_1396._m0[_8899] < 3)
                    {
                        _15712 = float3(0.0, 0.20000000298023223876953125, 1.0);
                        break;
                    }
                    else
                    {
                        if (_1396._m0[_8899] < 6)
                        {
                            _15712 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                            break;
                        }
                        else
                        {
                            if (_1396._m0[_8899] < 9)
                            {
                                _15712 = float3(1.0, 0.60000002384185791015625, 0.0);
                                break;
                            }
                        }
                    }
                    _15712 = float3(1.0, 0.100000001490116119384765625, 0.0);
                    break;
                } while(false);
                float3 _8821 = _15712 * (0.5 + dot(_15711.xyz, float3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625)));
                float4 _15408 = _15711;
                _15408.x = _8821.x;
                _15408.y = _8821.y;
                _15408.z = _8821.z;
                _15714 = _15408;
            }
            else
            {
                _15714 = _15711;
            }
            out.m_3491 = _15714;
            if ((_1039._m14 & 65536) == 65536)
            {
                float _8936 = fast::clamp((_3507 - _336._m17) * 0.0078125, 0.0, 1.0);
                float3 _15916;
                float3 _15917;
                float3 _15922;
                if (_8936 < 1.0)
                {
                    float4 _15843;
                    float3 _15844;
                    if ((_1039._m14 & 131072) == 131072)
                    {
                        _15844 = fast::normalize(_3497._m3);
                        _15843 = float4(_15714.xyz, powr(1.0 + _1039._m11, 4.0));
                    }
                    else
                    {
                        float3 _9068 = float3(_3497._m6, 1.0);
                        float4 _9069 = _1014.sample(_1014Smplr, _9068.xy, uint(rint(_9068.z)));
                        float3 _9079 = float3(_1039._m9, _1039._m9, 1.0);
                        float3 _9104 = float3(_3497._m6, 2.0);
                        float4 _9105 = _1014.sample(_1014Smplr, _9104.xy, uint(rint(_9104.z)));
                        float3 _9110 = _9105.xyz * _1039._m10;
                        float4 _15414;
                        _15414.x = _9110.x;
                        _15414.y = _9110.y;
                        _15414.z = _9110.z;
                        float2 _9137;
                        _9137.x = _1014.calculate_clamped_lod(_1014Smplr, _3497._m6);
                        _9137.y = _1014.calculate_unclamped_lod(_1014Smplr, _3497._m6);
                        float _9159 = powr(1.0 + (_1039._m11 * _9105.w), 4.0);
                        float4 _15842;
                        if ((_1039._m7 & 65536) != int(0u))
                        {
                            float3 _9177 = _15414.xyz * powr((_9159 + 8.0) / (powr(1.0 + _1039._m11, 4.0) + 8.0), 0.4545454680919647216796875);
                            float4 _15421;
                            _15421.x = _9177.x;
                            _15421.y = _9177.y;
                            _15421.z = _9177.z;
                            _15842 = _15421;
                        }
                        else
                        {
                            _15842 = _15414;
                        }
                        float4 _15427 = _15842;
                        _15427.w = _9159 * fast::min(1.0 / (1.0 + (_9159 * ((1.0 / fast::clamp(length(((_1014.sample(_1014Smplr, _9068.xy, uint(rint(_9068.z)), level(0.0)).xyz * 2.0) - float3(1.0)) * _9079), 0.0, 1.0)) - 1.0))), 1.0 / (1.0 + (_9159 * ((1.0 / fast::clamp(length(((_1014.sample(_1014Smplr, _9068.xy, uint(rint(_9068.z)), level(fast::max(1.0, _9137.x))).xyz * 2.0) - float3(1.0)) * _9079), 0.0, 1.0)) - 1.0))));
                        _15844 = fast::normalize(float3x3(_3497._m4, _3497._m5, _3497._m3) * (((_9069.xyz * 2.0) - float3(1.0)) * _9079));
                        _15843 = _15427;
                    }
                    float3 _9236 = powr(fast::max(_15843.xyz, float3(0.0)), float3(2.2000000476837158203125));
                    float4 _15429;
                    _15429.x = _9236.x;
                    _15429.y = _9236.y;
                    _15429.z = _9236.z;
                    float _9244 = fract(sin(dot(_3497._m0, float3(12.98980045318603515625, 78.233001708984375, 45.16400146484375))) * 43758.546875) * 6.28318500518798828125;
                    float _8948 = sin(_9244);
                    float _8950 = cos(_9244);
                    float3 _9359 = fast::normalize(_3497._m1);
                    float _9380 = 0.5 * _9359.z;
                    float4 _9418 = _1485.sample(_1485Smplr, _3497._m7);
                    float4 _9425 = _1485.sample(_1485Smplr, _3497._m7);
                    float _9390 = fast::max(0.25, _9418.y) * (1.0 - (_9425.x * _336._m16));
                    float3 _15847;
                    _15847 = float3(0.0);
                    for (int _15846 = 0; _15846 < _336._m27; )
                    {
                        float3 _9478 = (_336._m29[_15846]._m1.xyz * _336._m29[_15846]._m1.w) * _336._m13;
                        _15847 += (powr(fast::max(mix(float3(dot(_9478, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _9478, float3(_336._m14)), float3(0.0)), float3(2.2000000476837158203125)) * fast::max(_336._m29[_15846]._m0.z, 0.0));
                        _15846++;
                        continue;
                    }
                    float3 _9413 = (powr(fast::max((powr(float3(2.0) + _909.sample(_909Smplr, _9359, level(6.0)).xyz, float3(2.0)) * float3(_336._m12)) * _9390, float3(0.0)), float3(2.2000000476837158203125)) * mix(0.5, 1.0, 0.5 + _9380)) + (((_15847 * float3(0.1500000059604644775390625, 0.1599999964237213134765625, 0.0900000035762786865234375)) * powr(fast::max(float3(_9390), float3(0.0)), float3(2.2000000476837158203125))) * (0.5 - _9380));
                    float3 _15859;
                    float3 _15862;
                    if (_336._m23 == 0)
                    {
                        int3 _9519 = clamp(int3(floor(((_3497._m0 - _336._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_336._m5._m3.xyz) - int3(1));
                        int _9540 = ((((_9519.z * int(_336._m5._m3.y)) + _9519.y) * int(_336._m5._m3.x)) + _9519.x) * 2;
                        int _9546 = _9540 + 1;
                        float3 _15860;
                        float3 _15863;
                        _15863 = float3(0.0);
                        _15860 = float3(0.0);
                        float3 _16482;
                        float3 _16483;
                        for (int _15848 = 0; _15848 < _1396._m0[_9546]; _15863 = _16483, _15860 = _16482, _15848++)
                        {
                            int _9289 = _1396._m0[_9540] + _15848;
                            do
                            {
                                float3 _9583 = _2859._m1[_1413._m0[_9289]]._m0.xyz - _3497._m0;
                                float _9592 = fast::clamp(1.0 - (length(_9583) / _2859._m1[_1413._m0[_9289]]._m0.w), 0.0, 1.0);
                                if (_9592 <= 0.0)
                                {
                                    _16483 = _15863;
                                    _16482 = _15860;
                                    break;
                                }
                                float3 _9606 = fast::normalize(_336._m2 * float4(_9583, 0.0)).xyz;
                                float _9621 = dot(_9606, _15844);
                                float _16330;
                                if ((((_1039._m7 & 112) != int(0u)) || ((_1039._m7 & 8) != int(0u))) || (_1039._m14 != 0))
                                {
                                    _16330 = abs(_9621);
                                }
                                else
                                {
                                    _16330 = fast::max(0.0, _9621);
                                }
                                if ((_9592 * _16330) <= 0.0)
                                {
                                    _16483 = _15863;
                                    _16482 = _15860;
                                    break;
                                }
                                float3 _9693 = (_2859._m1[_1413._m0[_9289]]._m1.xyz * _2859._m1[_1413._m0[_9289]]._m1.w) * _336._m13;
                                float3 _9706 = powr(fast::max(mix(float3(dot(_9693, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _9693, float3(_336._m14)) * _9592, float3(0.0)), float3(2.2000000476837158203125));
                                float _16388;
                                do
                                {
                                    if (_2859._m1[_1413._m0[_9289]]._m2.x < 0.0)
                                    {
                                        _16388 = 1.0;
                                        break;
                                    }
                                    float2 _9769 = float2(int2(_2207.get_width(), _2207.get_height()));
                                    float2 _9776 = _2859._m1[_1413._m0[_9289]]._m2 / _9769;
                                    float3 _9786 = _3497._m0 - _2859._m1[_1413._m0[_9289]]._m0.xyz;
                                    float _9798 = ((_2859._m1[_1413._m0[_9289]]._m0.w * 3.0) * (length(_9786) / _2859._m1[_1413._m0[_9289]]._m0.w)) * 0.004999999888241291046142578125;
                                    float3 _9820 = (_3497._m0 + ((_3497._m1 * _9798) * (1.0 - fast::max(dot(_3497._m1, fast::normalize(-_9786)), 0.0)))) - _2859._m1[_1413._m0[_9289]]._m0.xyz;
                                    float _9826 = length(_9820) / _2859._m1[_1413._m0[_9289]]._m0.w;
                                    float3 _9957 = abs(_9820);
                                    float _9959 = _9957.x;
                                    float _9961 = _9957.y;
                                    bool _9962 = _9959 >= _9961;
                                    bool _9970;
                                    if (_9962)
                                    {
                                        _9970 = _9959 >= _9957.z;
                                    }
                                    else
                                    {
                                        _9970 = _9962;
                                    }
                                    int _16333;
                                    if (_9970)
                                    {
                                        _16333 = (_9820.x > 0.0) ? 0 : 1;
                                    }
                                    else
                                    {
                                        bool _9996 = _9961 >= _9959;
                                        bool _10004;
                                        if (_9996)
                                        {
                                            _10004 = _9961 >= _9957.z;
                                        }
                                        else
                                        {
                                            _10004 = _9996;
                                        }
                                        int _16335;
                                        if (_10004)
                                        {
                                            _16335 = (_9820.y > 0.0) ? 2 : 3;
                                        }
                                        else
                                        {
                                            _16335 = (_9820.z > 0.0) ? 4 : 5;
                                        }
                                        _16333 = _16335;
                                    }
                                    float3 _16338;
                                    float3 _16343;
                                    if (_16333 == 0)
                                    {
                                        _16343 = float3(0.0, -1.0, 0.0);
                                        _16338 = float3(0.0, 0.0, -1.0);
                                    }
                                    else
                                    {
                                        float3 _16339;
                                        float3 _16344;
                                        if (_16333 == 1)
                                        {
                                            _16344 = float3(0.0, -1.0, 0.0);
                                            _16339 = float3(0.0, 0.0, 1.0);
                                        }
                                        else
                                        {
                                            float3 _16340;
                                            float3 _16345;
                                            if (_16333 == 2)
                                            {
                                                _16345 = float3(0.0, 0.0, 1.0);
                                                _16340 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                bool _10068 = _16333 == 3;
                                                float3 _16341;
                                                if (_10068)
                                                {
                                                    _16341 = float3(1.0, 0.0, 0.0);
                                                }
                                                else
                                                {
                                                    _16341 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_16333 == 4));
                                                }
                                                _16345 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_10068));
                                                _16340 = _16341;
                                            }
                                            _16344 = _16345;
                                            _16339 = _16340;
                                        }
                                        _16343 = _16344;
                                        _16338 = _16339;
                                    }
                                    float2 _9838 = float2(0.5) / _9769;
                                    float2 _9841 = _9776 + _9838;
                                    float2 _9847 = (_9776 + float2(0.03125)) - _9838;
                                    float _9854 = _9592 * fast::clamp(1.0 - (_3507 * 0.00048828125), 0.0, 1.0);
                                    int _16348;
                                    if (_9854 > 0.300000011920928955078125)
                                    {
                                        _16348 = 1;
                                    }
                                    else
                                    {
                                        _16348 = (_9854 > 0.100000001490116119384765625) ? 2 : 4;
                                    }
                                    int _9867 = max(1, (_336._m18 / _16348));
                                    float _16350;
                                    _16350 = 0.0;
                                    float _9941;
                                    for (int _16349 = 0; _16349 < _9867; _16350 = _9941, _16349++)
                                    {
                                        float3 _9913 = _9820 + (((_16338 * ((_8950 * _2474[_16349].x) - (_8948 * _2474[_16349].y))) - (_16343 * ((_8948 * _2474[_16349].x) + (_8950 * _2474[_16349].y)))) * _9798);
                                        float3 _10085 = abs(_9913);
                                        float _10087 = _10085.x;
                                        float _10089 = _10085.y;
                                        bool _10090 = _10087 >= _10089;
                                        bool _10098;
                                        if (_10090)
                                        {
                                            _10098 = _10087 >= _10085.z;
                                        }
                                        else
                                        {
                                            _10098 = _10090;
                                        }
                                        float _16351;
                                        float _16356;
                                        float _16361;
                                        int _16366;
                                        if (_10098)
                                        {
                                            bool _10104 = _9913.x > 0.0;
                                            float _16352;
                                            if (_10104)
                                            {
                                                _16352 = -_9913.z;
                                            }
                                            else
                                            {
                                                _16352 = _9913.z;
                                            }
                                            _16366 = _10104 ? 0 : 1;
                                            _16361 = _10087;
                                            _16356 = -_9913.y;
                                            _16351 = _16352;
                                        }
                                        else
                                        {
                                            bool _10124 = _10089 >= _10087;
                                            bool _10132;
                                            if (_10124)
                                            {
                                                _10132 = _10089 >= _10085.z;
                                            }
                                            else
                                            {
                                                _10132 = _10124;
                                            }
                                            float _16353;
                                            float _16358;
                                            float _16363;
                                            int _16368;
                                            if (_10132)
                                            {
                                                bool _10138 = _9913.y > 0.0;
                                                float _16359;
                                                if (_10138)
                                                {
                                                    _16359 = _9913.z;
                                                }
                                                else
                                                {
                                                    _16359 = -_9913.z;
                                                }
                                                _16368 = _10138 ? 2 : 3;
                                                _16363 = _10089;
                                                _16358 = _16359;
                                                _16353 = _9913.x;
                                            }
                                            else
                                            {
                                                bool _10156 = _9913.z > 0.0;
                                                float _16355;
                                                if (_10156)
                                                {
                                                    _16355 = _9913.x;
                                                }
                                                else
                                                {
                                                    _16355 = -_9913.x;
                                                }
                                                _16368 = _10156 ? 4 : 5;
                                                _16363 = _10085.z;
                                                _16358 = -_9913.y;
                                                _16353 = _16355;
                                            }
                                            _16366 = _16368;
                                            _16361 = _16363;
                                            _16356 = _16358;
                                            _16351 = _16353;
                                        }
                                        float2 _10181 = (float2(_16351, _16356) / float2(2.0 * _16361)) + float2(0.5);
                                        _10181.y = 1.0 - _10181.y;
                                        float3 _9937 = float3(fast::clamp(_9776 + (_10181 * float2(0.03125)), _9841, _9847), _9826);
                                        float _16371;
                                        do
                                        {
                                            if (_16366 == 0)
                                            {
                                                _16371 = _2207.sample_compare(_2207Smplr, _9937.xy, _9826);
                                                break;
                                            }
                                            else
                                            {
                                                if (_16366 == 1)
                                                {
                                                    _16371 = _2218.sample_compare(_2218Smplr, _9937.xy, _9826);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_16366 == 2)
                                                    {
                                                        _16371 = _2229.sample_compare(_2229Smplr, _9937.xy, _9826);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_16366 == 3)
                                                        {
                                                            _16371 = _2240.sample_compare(_2240Smplr, _9937.xy, _9826);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            if (_16366 == 4)
                                                            {
                                                                _16371 = _2251.sample_compare(_2251Smplr, _9937.xy, _9826);
                                                                break;
                                                            }
                                                            else
                                                            {
                                                                _16371 = _2258.sample_compare(_2258Smplr, _9937.xy, _9826);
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
                                        _9941 = _16350 + _16371;
                                    }
                                    _16388 = _16350 / float(_9867);
                                    break;
                                } while(false);
                                if (_16388 <= 0.0)
                                {
                                    _16483 = _15863;
                                    _16482 = _15860;
                                    break;
                                }
                                _16483 = _15863 + ((_9706 * _16330) * _16388);
                                _16482 = _15860 + (((_9706 * _16388) * _15429.xyz) * powr(fast::max(0.0, dot(fast::normalize(_9606 + _3502), _15844)), _15843.w));
                                break;
                            } while(false);
                        }
                        _15862 = _15863;
                        _15859 = _15860;
                    }
                    else
                    {
                        _15862 = float3(0.0);
                        _15859 = float3(0.0);
                    }
                    float3 _15858;
                    float3 _15861;
                    _15861 = _15862;
                    _15858 = _15859;
                    spvUnsafeArray<uint4, 4> _9257;
                    float3 _17239;
                    float3 _17240;
                    for (int _15849 = 0; _15849 < _2889._m0; _15861 = _17240, _15858 = _17239, _15849++)
                    {
                        _9257[0] = _2896._m0[0u];
                        _9257[1] = _2896._m0[1u];
                        _9257[2] = _2896._m0[2u];
                        _9257[3] = _2896._m0[3u];
                        if ((_9257[_15849 >> 7][(_15849 >> 5) & 3] & (1u << uint(_15849 & 31))) != 0u)
                        {
                            float3 _16302;
                            float3 _16303;
                            do
                            {
                                float3 _10307 = _2889._m1[_15849]._m0.xyz - _3497._m0;
                                float _10316 = fast::clamp(1.0 - (length(_10307) / _2889._m1[_15849]._m0.w), 0.0, 1.0);
                                if (_10316 <= 0.0)
                                {
                                    _16303 = _15861;
                                    _16302 = _15858;
                                    break;
                                }
                                float3 _10330 = fast::normalize(_336._m2 * float4(_10307, 0.0)).xyz;
                                float _10345 = dot(_10330, _15844);
                                float _16150;
                                if ((((_1039._m7 & 112) != int(0u)) || ((_1039._m7 & 8) != int(0u))) || (_1039._m14 != 0))
                                {
                                    _16150 = abs(_10345);
                                }
                                else
                                {
                                    _16150 = fast::max(0.0, _10345);
                                }
                                if ((_10316 * _16150) <= 0.0)
                                {
                                    _16303 = _15861;
                                    _16302 = _15858;
                                    break;
                                }
                                float3 _10417 = (_2889._m1[_15849]._m1.xyz * _2889._m1[_15849]._m1.w) * _336._m13;
                                float3 _10430 = powr(fast::max(mix(float3(dot(_10417, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _10417, float3(_336._m14)) * _10316, float3(0.0)), float3(2.2000000476837158203125));
                                float _16208;
                                do
                                {
                                    if (_2889._m1[_15849]._m2.x < 0.0)
                                    {
                                        _16208 = 1.0;
                                        break;
                                    }
                                    float2 _10493 = float2(int2(_2207.get_width(), _2207.get_height()));
                                    float2 _10500 = _2889._m1[_15849]._m2 / _10493;
                                    float3 _10510 = _3497._m0 - _2889._m1[_15849]._m0.xyz;
                                    float _10522 = ((_2889._m1[_15849]._m0.w * 3.0) * (length(_10510) / _2889._m1[_15849]._m0.w)) * 0.004999999888241291046142578125;
                                    float3 _10544 = (_3497._m0 + ((_3497._m1 * _10522) * (1.0 - fast::max(dot(_3497._m1, fast::normalize(-_10510)), 0.0)))) - _2889._m1[_15849]._m0.xyz;
                                    float _10550 = length(_10544) / _2889._m1[_15849]._m0.w;
                                    float3 _10681 = abs(_10544);
                                    float _10683 = _10681.x;
                                    float _10685 = _10681.y;
                                    bool _10686 = _10683 >= _10685;
                                    bool _10694;
                                    if (_10686)
                                    {
                                        _10694 = _10683 >= _10681.z;
                                    }
                                    else
                                    {
                                        _10694 = _10686;
                                    }
                                    int _16153;
                                    if (_10694)
                                    {
                                        _16153 = (_10544.x > 0.0) ? 0 : 1;
                                    }
                                    else
                                    {
                                        bool _10720 = _10685 >= _10683;
                                        bool _10728;
                                        if (_10720)
                                        {
                                            _10728 = _10685 >= _10681.z;
                                        }
                                        else
                                        {
                                            _10728 = _10720;
                                        }
                                        int _16155;
                                        if (_10728)
                                        {
                                            _16155 = (_10544.y > 0.0) ? 2 : 3;
                                        }
                                        else
                                        {
                                            _16155 = (_10544.z > 0.0) ? 4 : 5;
                                        }
                                        _16153 = _16155;
                                    }
                                    float3 _16158;
                                    float3 _16163;
                                    if (_16153 == 0)
                                    {
                                        _16163 = float3(0.0, -1.0, 0.0);
                                        _16158 = float3(0.0, 0.0, -1.0);
                                    }
                                    else
                                    {
                                        float3 _16159;
                                        float3 _16164;
                                        if (_16153 == 1)
                                        {
                                            _16164 = float3(0.0, -1.0, 0.0);
                                            _16159 = float3(0.0, 0.0, 1.0);
                                        }
                                        else
                                        {
                                            float3 _16160;
                                            float3 _16165;
                                            if (_16153 == 2)
                                            {
                                                _16165 = float3(0.0, 0.0, 1.0);
                                                _16160 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                bool _10792 = _16153 == 3;
                                                float3 _16161;
                                                if (_10792)
                                                {
                                                    _16161 = float3(1.0, 0.0, 0.0);
                                                }
                                                else
                                                {
                                                    _16161 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_16153 == 4));
                                                }
                                                _16165 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_10792));
                                                _16160 = _16161;
                                            }
                                            _16164 = _16165;
                                            _16159 = _16160;
                                        }
                                        _16163 = _16164;
                                        _16158 = _16159;
                                    }
                                    float2 _10562 = float2(0.5) / _10493;
                                    float2 _10565 = _10500 + _10562;
                                    float2 _10571 = (_10500 + float2(0.03125)) - _10562;
                                    float _10578 = _10316 * fast::clamp(1.0 - (_3507 * 0.00048828125), 0.0, 1.0);
                                    int _16168;
                                    if (_10578 > 0.300000011920928955078125)
                                    {
                                        _16168 = 1;
                                    }
                                    else
                                    {
                                        _16168 = (_10578 > 0.100000001490116119384765625) ? 2 : 4;
                                    }
                                    int _10591 = max(1, (_336._m18 / _16168));
                                    float _16170;
                                    _16170 = 0.0;
                                    float _10665;
                                    for (int _16169 = 0; _16169 < _10591; _16170 = _10665, _16169++)
                                    {
                                        float3 _10637 = _10544 + (((_16158 * ((_8950 * _2474[_16169].x) - (_8948 * _2474[_16169].y))) - (_16163 * ((_8948 * _2474[_16169].x) + (_8950 * _2474[_16169].y)))) * _10522);
                                        float3 _10809 = abs(_10637);
                                        float _10811 = _10809.x;
                                        float _10813 = _10809.y;
                                        bool _10814 = _10811 >= _10813;
                                        bool _10822;
                                        if (_10814)
                                        {
                                            _10822 = _10811 >= _10809.z;
                                        }
                                        else
                                        {
                                            _10822 = _10814;
                                        }
                                        float _16171;
                                        float _16176;
                                        float _16181;
                                        int _16186;
                                        if (_10822)
                                        {
                                            bool _10828 = _10637.x > 0.0;
                                            float _16172;
                                            if (_10828)
                                            {
                                                _16172 = -_10637.z;
                                            }
                                            else
                                            {
                                                _16172 = _10637.z;
                                            }
                                            _16186 = _10828 ? 0 : 1;
                                            _16181 = _10811;
                                            _16176 = -_10637.y;
                                            _16171 = _16172;
                                        }
                                        else
                                        {
                                            bool _10848 = _10813 >= _10811;
                                            bool _10856;
                                            if (_10848)
                                            {
                                                _10856 = _10813 >= _10809.z;
                                            }
                                            else
                                            {
                                                _10856 = _10848;
                                            }
                                            float _16173;
                                            float _16178;
                                            float _16183;
                                            int _16188;
                                            if (_10856)
                                            {
                                                bool _10862 = _10637.y > 0.0;
                                                float _16179;
                                                if (_10862)
                                                {
                                                    _16179 = _10637.z;
                                                }
                                                else
                                                {
                                                    _16179 = -_10637.z;
                                                }
                                                _16188 = _10862 ? 2 : 3;
                                                _16183 = _10813;
                                                _16178 = _16179;
                                                _16173 = _10637.x;
                                            }
                                            else
                                            {
                                                bool _10880 = _10637.z > 0.0;
                                                float _16175;
                                                if (_10880)
                                                {
                                                    _16175 = _10637.x;
                                                }
                                                else
                                                {
                                                    _16175 = -_10637.x;
                                                }
                                                _16188 = _10880 ? 4 : 5;
                                                _16183 = _10809.z;
                                                _16178 = -_10637.y;
                                                _16173 = _16175;
                                            }
                                            _16186 = _16188;
                                            _16181 = _16183;
                                            _16176 = _16178;
                                            _16171 = _16173;
                                        }
                                        float2 _10905 = (float2(_16171, _16176) / float2(2.0 * _16181)) + float2(0.5);
                                        _10905.y = 1.0 - _10905.y;
                                        float3 _10661 = float3(fast::clamp(_10500 + (_10905 * float2(0.03125)), _10565, _10571), _10550);
                                        float _16191;
                                        do
                                        {
                                            if (_16186 == 0)
                                            {
                                                _16191 = _2207.sample_compare(_2207Smplr, _10661.xy, _10550);
                                                break;
                                            }
                                            else
                                            {
                                                if (_16186 == 1)
                                                {
                                                    _16191 = _2218.sample_compare(_2218Smplr, _10661.xy, _10550);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_16186 == 2)
                                                    {
                                                        _16191 = _2229.sample_compare(_2229Smplr, _10661.xy, _10550);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_16186 == 3)
                                                        {
                                                            _16191 = _2240.sample_compare(_2240Smplr, _10661.xy, _10550);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            if (_16186 == 4)
                                                            {
                                                                _16191 = _2251.sample_compare(_2251Smplr, _10661.xy, _10550);
                                                                break;
                                                            }
                                                            else
                                                            {
                                                                _16191 = _2258.sample_compare(_2258Smplr, _10661.xy, _10550);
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
                                        _10665 = _16170 + _16191;
                                    }
                                    _16208 = _16170 / float(_10591);
                                    break;
                                } while(false);
                                if (_16208 <= 0.0)
                                {
                                    _16303 = _15861;
                                    _16302 = _15858;
                                    break;
                                }
                                _16303 = _15861 + ((_10430 * _16150) * _16208);
                                _16302 = _15858 + (((_10430 * _16208) * _15429.xyz) * powr(fast::max(0.0, dot(fast::normalize(_10330 + _3502), _15844)), _15843.w));
                                break;
                            } while(false);
                            _17240 = _16303;
                            _17239 = _16302;
                        }
                        else
                        {
                            _17240 = _15861;
                            _17239 = _15858;
                        }
                    }
                    float3 _15912;
                    do
                    {
                        float4 _11081 = _1470.sample(_1470Smplr, _3497._m7);
                        float3 _11089 = ((_11081.xyz * 2.0) - float3(1.0)) * _336._m15;
                        float _11007 = length(_11089);
                        if (_11007 == 0.0)
                        {
                            _15912 = _15861;
                            break;
                        }
                        float _11033 = _11007 * ((dot(_3497._m3, fast::normalize(float3x3(_336._m2[0].xyz, _336._m2[1].xyz, _336._m2[2].xyz) * _11089)) < (-0.25)) ? 0.25 : 1.0);
                        if (_11033 == 0.0)
                        {
                            _15912 = _15861;
                            break;
                        }
                        float3 _11049 = (_3497._m0 * 0.0500000007450580596923828125) + float3(float(_336._m11) * 0.0005000000237487256526947021484375);
                        float3 _11104 = floor(_11049);
                        float3 _11107 = _11049 - _11104;
                        float3 _11115 = (_11107 * _11107) * (float3(3.0) - (_11107 * 2.0));
                        float3 _11189 = fract(_11104 * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11198 = _11189 + float3(dot(_11189, _11189.yxz + float3(19.1900005340576171875)));
                        float _11200 = _11198.x;
                        float _11202 = _11198.y;
                        float _11205 = _11198.z;
                        float3 _11232 = fract((_11104 + float3(1.0, 0.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11241 = _11232 + float3(dot(_11232, _11232.yxz + float3(19.1900005340576171875)));
                        float _11243 = _11241.x;
                        float _11245 = _11241.y;
                        float _11248 = _11241.z;
                        float _11129 = _11115.x;
                        float3 _11275 = fract((_11104 + float3(0.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11284 = _11275 + float3(dot(_11275, _11275.yxz + float3(19.1900005340576171875)));
                        float _11286 = _11284.x;
                        float _11288 = _11284.y;
                        float _11291 = _11284.z;
                        float3 _11318 = fract((_11104 + float3(1.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11327 = _11318 + float3(dot(_11318, _11318.yxz + float3(19.1900005340576171875)));
                        float _11329 = _11327.x;
                        float _11331 = _11327.y;
                        float _11334 = _11327.z;
                        float _11147 = _11115.z;
                        float3 _11361 = fract((_11104 + float3(0.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11370 = _11361 + float3(dot(_11361, _11361.yxz + float3(19.1900005340576171875)));
                        float _11372 = _11370.x;
                        float _11374 = _11370.y;
                        float _11377 = _11370.z;
                        float3 _11404 = fract((_11104 + float3(1.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11413 = _11404 + float3(dot(_11404, _11404.yxz + float3(19.1900005340576171875)));
                        float _11415 = _11413.x;
                        float _11417 = _11413.y;
                        float _11420 = _11413.z;
                        float3 _11447 = fract((_11104 + float3(0.0, 1.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11456 = _11447 + float3(dot(_11447, _11447.yxz + float3(19.1900005340576171875)));
                        float _11458 = _11456.x;
                        float _11460 = _11456.y;
                        float _11463 = _11456.z;
                        float3 _11490 = fract((_11104 + float3(1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11499 = _11490 + float3(dot(_11490, _11490.yxz + float3(19.1900005340576171875)));
                        float _11501 = _11499.x;
                        float _11503 = _11499.y;
                        float _11506 = _11499.z;
                        float _11184 = mix(mix(mix(dot(_11107, float3(-1.0) + (fract(float3((_11200 + _11202) * _11205, (_11200 + _11205) * _11202, (_11202 + _11205) * _11200)) * 2.0)), dot(_11107 - float3(1.0, 0.0, 0.0), float3(-1.0) + (fract(float3((_11243 + _11245) * _11248, (_11243 + _11248) * _11245, (_11245 + _11248) * _11243)) * 2.0)), _11129), mix(dot(_11107 - float3(0.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_11286 + _11288) * _11291, (_11286 + _11291) * _11288, (_11288 + _11291) * _11286)) * 2.0)), dot(_11107 - float3(1.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_11329 + _11331) * _11334, (_11329 + _11334) * _11331, (_11331 + _11334) * _11329)) * 2.0)), _11129), _11147), mix(mix(dot(_11107 - float3(0.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_11372 + _11374) * _11377, (_11372 + _11377) * _11374, (_11374 + _11377) * _11372)) * 2.0)), dot(_11107 - float3(1.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_11415 + _11417) * _11420, (_11415 + _11420) * _11417, (_11417 + _11420) * _11415)) * 2.0)), _11129), mix(dot(_11107 - float3(0.0, 1.0, 1.0), float3(-1.0) + (fract(float3((_11458 + _11460) * _11463, (_11458 + _11463) * _11460, (_11460 + _11463) * _11458)) * 2.0)), dot(_11107 - float3(1.0), float3(-1.0) + (fract(float3((_11501 + _11503) * _11506, (_11501 + _11506) * _11503, (_11503 + _11506) * _11501)) * 2.0)), _11129), _11147), _11115.y);
                        _15912 = _15861 + fast::max(float3(0.0), ((_9413 + _15861) * _11033) * fast::clamp(powr(1.019999980926513671875 - abs(_11184), 5.0), 0.0, 1.0));
                        break;
                    } while(false);
                    bool _11551 = (_1039._m7 & 112) != int(0u);
                    bool _11555 = (_1039._m7 & 8) != int(0u);
                    bool _11558 = _1039._m14 != 0;
                    float3 _15914;
                    float3 _15915;
                    _15915 = _15912;
                    _15914 = _15858;
                    float3 _17253;
                    float3 _17254;
                    float _17399;
                    float _16062;
                    for (int _15913 = 0; _15913 < _336._m27; _16062 = _17399, _15915 = _17254, _15914 = _17253, _15913++)
                    {
                        float3 _11578 = fast::normalize(_336._m2 * float4(_336._m29[_15913]._m0.xyz, 0.0)).xyz;
                        float _11582 = dot(_11578, _15844);
                        float _16030;
                        if ((_11551 || _11555) || _11558)
                        {
                            _16030 = abs(_11582);
                        }
                        else
                        {
                            _16030 = fast::max(0.0, _11582);
                        }
                        if (_16030 <= 0.0)
                        {
                            _17399 = _16062;
                            _17254 = _15915;
                            _17253 = _15914;
                            continue;
                        }
                        float _16079;
                        if (_336._m29[_15913]._m5 > 0.0)
                        {
                            float _11697 = mix(1.0, _1662.sample(_1662Smplr, (((_3497._m0.xy + (_336._m41.xy * (_336._m41.z - _3497._m0.z))) - _336._m40.xy) * _336._m40.zw), level(0.0)).x, _336._m29[_15913]._m5 * fast::clamp(1.0 - ((_3497._m0.z - _336._m41.z) * _336._m41.w), 0.0, 1.0));
                            if (_11697 <= 0.0)
                            {
                                _17399 = _16062;
                                _17254 = _15915;
                                _17253 = _15914;
                                continue;
                            }
                            _16079 = _11697;
                        }
                        else
                        {
                            _16079 = 1.0;
                        }
                        float _16057;
                        do
                        {
                            if (_336._m29[_15913]._m3 == 0)
                            {
                                _16057 = 1.0;
                                break;
                            }
                            float2 _11749 = float2(1.0) / float2(int3(_1777.get_width(), _1777.get_height(), _1777.get_array_size()).xy);
                            bool _16049;
                            float _16058;
                            int _16033 = 0;
                            for (;;)
                            {
                                if (_16033 < _336._m29[_15913]._m3)
                                {
                                    int _11832 = _16033 / 4;
                                    int _11834 = spvSMod(_16033, 4);
                                    float4 _11850 = _336._m29[_15913]._m7[_16033] * float4(_3497._m0 + (_9359 * _336._m29[_15913]._m2[_11832][_11834]), 1.0);
                                    float _11853 = _11850.x * 0.5;
                                    float _11854 = _11853 + 0.5;
                                    float _11857 = _11850.y * 0.5;
                                    float _11858 = 0.5 - _11857;
                                    float _11860 = _11850.z;
                                    float3 _11861 = float3(_11854, _11858, _11860);
                                    float _11877 = _11749.x * 2.0;
                                    float _11878 = fast::min(fast::min(_11854, _11858), fast::min(0.5 - _11853, _11857 + 0.5)) - _11877;
                                    if ((isunordered(_11878, 0.0) || _11878 < 0.0))
                                    {
                                        _16033++;
                                        continue;
                                    }
                                    float _11926 = float(_336._m29[_15913]._m4 + _16033);
                                    int _16034;
                                    float _16035;
                                    _16035 = 0.0;
                                    _16034 = -1;
                                    float _16056;
                                    for (; _16034 <= 1; _16035 = _16056, _16034++)
                                    {
                                        _16056 = _16035;
                                        for (int _16054 = -1; _16054 <= 1; )
                                        {
                                            float4 _11953 = float4(_11861.xy + (float2(float(_16034), float(_16054)) * _11749), _11926, _11860);
                                            _16056 += _1777.sample_compare(_1777Smplr, _11953.xy, uint(rint(_11953.z)), _11860);
                                            _16054++;
                                            continue;
                                        }
                                    }
                                    float _11967 = _16035 * 0.111111111938953399658203125;
                                    int _11898 = _16033 + 1;
                                    bool _11904 = _336._m29[_15913]._m6 > 0.0;
                                    float _16036;
                                    if ((_11898 == _336._m29[_15913]._m3) && _11904)
                                    {
                                        _16036 = mix(1.0, _11967, fast::clamp(_11878 / _336._m29[_15913]._m6, 0.0, 1.0));
                                    }
                                    else
                                    {
                                        _16036 = _11967;
                                    }
                                    float _11774 = _11878 * 10.0;
                                    bool _11776 = _11774 < 1.0;
                                    bool _11783;
                                    if (_11776)
                                    {
                                        _11783 = _11898 < _336._m29[_15913]._m3;
                                    }
                                    else
                                    {
                                        _11783 = _11776;
                                    }
                                    float _16046;
                                    if (_11783)
                                    {
                                        float4 _11992 = _336._m29[_15913]._m7[_11898] * float4(_3497._m0 + (_9359 * _336._m29[_15913]._m2[_11898 / 4][spvSMod(_11898, 4)]), 1.0);
                                        float _11995 = _11992.x * 0.5;
                                        float _11996 = _11995 + 0.5;
                                        float _11999 = _11992.y * 0.5;
                                        float _12000 = 0.5 - _11999;
                                        float _12002 = _11992.z;
                                        float3 _12003 = float3(_11996, _12000, _12002);
                                        float _12020 = fast::min(fast::min(_11996, _12000), fast::min(0.5 - _11995, _11999 + 0.5)) - _11877;
                                        float _16047;
                                        if (_12020 >= 0.0)
                                        {
                                            float _12068 = float(_336._m29[_15913]._m4 + _11898);
                                            int _16041;
                                            float _16042;
                                            _16042 = 0.0;
                                            _16041 = -1;
                                            float _16053;
                                            for (; _16041 <= 1; _16042 = _16053, _16041++)
                                            {
                                                _16053 = _16042;
                                                for (int _16051 = -1; _16051 <= 1; )
                                                {
                                                    float4 _12095 = float4(_12003.xy + (float2(float(_16041), float(_16051)) * _11749), _12068, _12002);
                                                    _16053 += _1777.sample_compare(_1777Smplr, _12095.xy, uint(rint(_12095.z)), _12002);
                                                    _16051++;
                                                    continue;
                                                }
                                            }
                                            float _12109 = _16042 * 0.111111111938953399658203125;
                                            float _16043;
                                            if (((_16033 + 2) == _336._m29[_15913]._m3) && _11904)
                                            {
                                                _16043 = mix(1.0, _12109, fast::clamp(_12020 / _336._m29[_15913]._m6, 0.0, 1.0));
                                            }
                                            else
                                            {
                                                _16043 = _12109;
                                            }
                                            _16047 = mix(_16043, _16036, _11774);
                                        }
                                        else
                                        {
                                            float _16048;
                                            if (_11904)
                                            {
                                                _16048 = mix(1.0, _16036, _11774);
                                            }
                                            else
                                            {
                                                _16048 = _16036;
                                            }
                                            _16047 = _16048;
                                        }
                                        _16046 = _16047;
                                    }
                                    else
                                    {
                                        _16046 = _16036;
                                    }
                                    _16058 = _16046;
                                    _16049 = true;
                                    break;
                                }
                                else
                                {
                                    _16058 = _16062;
                                    _16049 = false;
                                    break;
                                }
                            }
                            if (_16049)
                            {
                                _16057 = _16058;
                                break;
                            }
                            _16057 = 1.0;
                            break;
                        } while(false);
                        float _11624 = _16079 * _16057;
                        if (_11624 <= 0.0)
                        {
                            _17399 = _16057;
                            _17254 = _15915;
                            _17253 = _15914;
                            continue;
                        }
                        float3 _12129 = (_336._m29[_15913]._m1.xyz * _336._m29[_15913]._m1.w) * _336._m13;
                        float3 _12142 = powr(fast::max(mix(float3(dot(_12129, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _12129, float3(_336._m14)), float3(0.0)), float3(2.2000000476837158203125));
                        _17399 = _16057;
                        _17254 = _15915 + ((_12142 * _16030) * _11624);
                        _17253 = _15914 + (((_12142 * _11624) * _15429.xyz) * powr(fast::max(0.0, dot(fast::normalize(_11578 + _3502), _15844)), _15843.w));
                    }
                    _15922 = _15914;
                    _15917 = _15915;
                    _15916 = _9413;
                }
                else
                {
                    _15922 = float3(0.0);
                    _15917 = float3(0.0);
                    _15916 = float3(0.0);
                }
                float3 _15931;
                float3 _15932;
                float3 _15933;
                if (_8936 > 0.0)
                {
                    float3 _8974 = float3(_8936);
                    bool _12194;
                    if (_3517)
                    {
                        _12194 = (_1039._m7 & 120) == 0;
                    }
                    else
                    {
                        _12194 = _3517;
                    }
                    float3 _12197 = fast::normalize(_3497._m1);
                    float3 _15919;
                    _15919 = float3(0.0);
                    float3 _17255;
                    for (int _15918 = 0; _15918 < _336._m27; _15919 = _17255, _15918++)
                    {
                        float _12210 = dot(_336._m29[_15918]._m0.xyz, _12197);
                        float _16008;
                        if (_12194)
                        {
                            _16008 = fast::max(0.0, _12210);
                        }
                        else
                        {
                            _16008 = abs(_12210);
                        }
                        if (_16008 <= 0.0)
                        {
                            _17255 = _15919;
                            continue;
                        }
                        float _16010;
                        if (_336._m29[_15918]._m5 > 0.0)
                        {
                            _16010 = mix(1.0, _1662.sample(_1662Smplr, (((_3497._m0.xy + (_336._m41.xy * (_336._m41.z - _3497._m0.z))) - _336._m40.xy) * _336._m40.zw), level(0.0)).x, _336._m29[_15918]._m5 * fast::clamp(1.0 - ((_3497._m0.z - _336._m41.z) * _336._m41.w), 0.0, 1.0));
                        }
                        else
                        {
                            _16010 = 1.0;
                        }
                        float _16023;
                        if (_16010 > 0.0)
                        {
                            float _16013;
                            do
                            {
                                int _12326 = _336._m29[_15918]._m3 - 1;
                                if (_12326 < 0)
                                {
                                    _16013 = 1.0;
                                    break;
                                }
                                float4 _12407 = _336._m29[_15918]._m7[_12326] * float4(_3497._m0 + (_12197 * _336._m29[_15918]._m2[_12326 / 4][spvSMod(_12326, 4)]), 1.0);
                                float _12410 = _12407.x * 0.5;
                                float _12411 = _12410 + 0.5;
                                float _12414 = _12407.y * 0.5;
                                float _12415 = 0.5 - _12414;
                                float _12417 = _12407.z;
                                float _12435 = fast::min(fast::min(_12411, _12415), fast::min(0.5 - _12410, _12414 + 0.5)) - ((float2(1.0) / float2(int3(_1777.get_width(), _1777.get_height(), _1777.get_array_size()).xy)).x * 2.0);
                                if ((isunordered(_12435, 0.0) || _12435 < 0.0))
                                {
                                    _16013 = 1.0;
                                    break;
                                }
                                float4 _12362 = float4(_12411, _12415, float(_336._m29[_15918]._m4 + _12326), _12417);
                                float _12364 = _1777.sample_compare(_1777Smplr, _12362.xy, uint(rint(_12362.z)), _12417);
                                float _16012;
                                if (_336._m29[_15918]._m6 > 0.0)
                                {
                                    _16012 = mix(1.0, _12364, fast::clamp(_12435 / _336._m29[_15918]._m6, 0.0, 1.0));
                                }
                                else
                                {
                                    _16012 = _12364;
                                }
                                _16013 = _16012;
                                break;
                            } while(false);
                            _16023 = _16010 * _16013;
                        }
                        else
                        {
                            _16023 = _16010;
                        }
                        float3 _12457 = (_336._m29[_15918]._m1.xyz * _336._m29[_15918]._m1.w) * _336._m13;
                        _17255 = _15919 + ((powr(fast::max(mix(float3(dot(_12457, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _12457, float3(_336._m14)), float3(0.0)), float3(2.2000000476837158203125)) * _16008) * _16023);
                    }
                    _15933 = mix(_15916, _3497._m9, _8974);
                    _15932 = mix(_15917, _3497._m10 + _15919, _8974);
                    _15931 = _15922 * (1.0 - _8936);
                }
                else
                {
                    _15933 = _15916;
                    _15932 = _15917;
                    _15931 = _15922;
                }
                float4 _3807 = out.m_3491;
                float3 _12491 = powr(fast::max((powr(fast::max(_3807.xyz, float3(0.0)), float3(2.2000000476837158203125)) * mix(float3(1.0), (_15933 * (1.0 - (in.m_3436 * _336._m16))) + _15932, float3(_1039._m19))) + (_15931 * _1039._m19), float3(0.0)), float3(0.4545454680919647216796875));
                out.m_3491.x = _12491.x;
                out.m_3491.y = _12491.y;
                out.m_3491.z = _12491.z;
            }
            if ((_1039._m14 & 262144) == 262144)
            {
                float4 _3833 = out.m_3491;
                float3 _3835 = _3833.xyz + (_15714.xyz * _1039._m20);
                out.m_3491.x = _3835.x;
                out.m_3491.y = _3835.y;
                out.m_3491.z = _3835.z;
            }
            float4 _3843 = out.m_3491;
            float4 _16006;
            do
            {
                float _12624 = _336._m6.w * _336._m34;
                float3 _12698 = transpose(float3x3(_336._m2[0].xyz, _336._m2[1].xyz, _336._m2[2].xyz)) * _336._m2[3].xyz;
                float3 _12699 = -_12698;
                float _12651 = _12699.z;
                float _12655 = fast::min(_12651, _3497._m0.z);
                float _12659 = fast::max(_12651, _3497._m0.z);
                float _12662 = _12659 - _12655;
                float _15983;
                if (_12662 > 1.0)
                {
                    _15983 = ((fast::min(_12659, _336._m35) - fast::min(_12655, _336._m35)) + (_336._m37 * (exp((-fast::max(fast::max(_12655, _336._m35) - _336._m35, 0.0)) / _336._m37) - exp((-fast::max(fast::max(_12659, _336._m35) - _336._m35, 0.0)) / _336._m37)))) / _12662;
                }
                else
                {
                    _15983 = exp((-fast::max((0.5 * (_12655 + _12659)) - _336._m35, 0.0)) / _336._m37);
                }
                float _12638 = _12624 * smoothstep(_336._m7.x, fast::max(_336._m7.y, _336._m7.x + 1.0), _3507 * mix(_15983, 1.0, _336._m36));
                float _15988;
                do
                {
                    if (_336._m6.w <= 0.0)
                    {
                        _15988 = 0.0;
                        break;
                    }
                    float _15984;
                    do
                    {
                        if (_336._m28.y <= 0.0)
                        {
                            _15984 = 0.0;
                            break;
                        }
                        _15984 = smoothstep(_336._m28.x, fast::max(_336._m28.y, _336._m28.x + 1.0), distance(_12699, _3497._m0));
                        break;
                    } while(false);
                    float _15987;
                    do
                    {
                        if (_336._m7.w <= 0.0)
                        {
                            _15987 = 0.0;
                            break;
                        }
                        float _15986;
                        _15986 = 0.0;
                        for (int _15985 = 0; _15985 < 16; )
                        {
                            float2 _12866 = mix(_12699.xy, _3497._m0.xy, float2((float(_15985) + 0.5) * 0.0625));
                            float2 _12877 = fast::min(_12866 - _336._m8.xy, _336._m8.zw - _12866);
                            _15986 += (1.0 - smoothstep(0.0, _336._m7.w, fast::min(_12877.x, _12877.y)));
                            _15985++;
                            continue;
                        }
                        _15987 = 1.0 - exp(-(((_15986 * 0.375) * distance(_12699.xy, _3497._m0.xy)) / _336._m7.w));
                        break;
                    } while(false);
                    _15988 = _336._m6.w * fast::max(_15984, _15987);
                    break;
                } while(false);
                float _15995;
                if ((_1039._m14 & 16777216) == 16777216)
                {
                    _15995 = 1.0 - smoothstep(_1039._m24, _1039._m25, _3507);
                }
                else
                {
                    _15995 = 1.0;
                }
                if ((_1039._m14 & 67108864) == 67108864)
                {
                    float3 _12533 = mix(_3843.xyz, _336._m6.xyz, float3(_12638));
                    float4 _15665;
                    _15665.x = _12533.x;
                    _15665.y = _12533.y;
                    _15665.z = _12533.z;
                    float3 _12917 = fast::normalize(_3497._m0 + _12698);
                    float4 _12951 = _909.sample(_909Smplr, float3(-_12917.x, _12917.yz));
                    float _12974 = fast::max(dot(_12917, _336._m31.xyz), 0.0);
                    float _12978 = 1.0 - abs(_12917.z);
                    float _16001;
                    do
                    {
                        if (_336._m7.z <= 0.0)
                        {
                            _16001 = 0.0;
                            break;
                        }
                        float3 _13033 = fast::normalize(_12917);
                        float _13035 = _13033.z;
                        float _16000;
                        if (_13035 > 0.0)
                        {
                            _16000 = fast::clamp((fast::max(_336._m35 - _12651, 0.0) + (_336._m37 * exp((-fast::max(fast::max(_12651, _336._m35) - _336._m35, 0.0)) / _336._m37))) / (_13035 * _336._m7.y), 0.0, 1.0);
                        }
                        else
                        {
                            _16000 = 1.0;
                        }
                        _16001 = (_12624 * (1.0 - smoothstep(0.0, _336._m7.z, _13035))) * mix(_16000, 1.0, _336._m36);
                        break;
                    } while(false);
                    _16006 = float4(mix(_15665.xyz, mix((_12951.xyz * _336._m30.xyz) + (_336._m33.xyz * ((((((_12974 * _12974) * _12974) * _12974) * _12978) * _12978) + (0.5 * powr(_12974, 64.0)))), _336._m6.xyz, float3(fast::max(_16001, _336._m6.w * _336._m30.w))), float3(_15988)), _3843.w * _15995);
                    break;
                }
                float4 _16007;
                if (_1039._m26 < 0.0)
                {
                    if (_15995 < 0.5)
                    {
                        discard_fragment();
                    }
                    float3 _12574 = mix(_3843.xyz, _336._m6.xyz, float3(_12638));
                    float4 _15687 = _3843;
                    _15687.x = _12574.x;
                    _15687.y = _12574.y;
                    _15687.z = _12574.z;
                    float3 _13118 = fast::normalize(_3497._m0 + _12698);
                    float4 _13152 = _909.sample(_909Smplr, float3(-_13118.x, _13118.yz));
                    float _13175 = fast::max(dot(_13118, _336._m31.xyz), 0.0);
                    float _13179 = 1.0 - abs(_13118.z);
                    float _15997;
                    do
                    {
                        if (_336._m7.z <= 0.0)
                        {
                            _15997 = 0.0;
                            break;
                        }
                        float3 _13234 = fast::normalize(_13118);
                        float _13236 = _13234.z;
                        float _15996;
                        if (_13236 > 0.0)
                        {
                            _15996 = fast::clamp((fast::max(_336._m35 - _12651, 0.0) + (_336._m37 * exp((-fast::max(fast::max(_12651, _336._m35) - _336._m35, 0.0)) / _336._m37))) / (_13236 * _336._m7.y), 0.0, 1.0);
                        }
                        else
                        {
                            _15996 = 1.0;
                        }
                        _15997 = (_12624 * (1.0 - smoothstep(0.0, _336._m7.z, _13236))) * mix(_15996, 1.0, _336._m36);
                        break;
                    } while(false);
                    float3 _12587 = mix(_15687.xyz, mix((_13152.xyz * _336._m30.xyz) + (_336._m33.xyz * ((((((_13175 * _13175) * _13175) * _13175) * _13179) * _13179) + (0.5 * powr(_13175, 64.0)))), _336._m6.xyz, float3(fast::max(_15997, _336._m6.w * _336._m30.w))), float3(_15988));
                    float4 _15700 = _15687;
                    _15700.x = _12587.x;
                    _15700.y = _12587.y;
                    _15700.z = _12587.z;
                    _16007 = _15700;
                }
                else
                {
                    _16007 = mix(float4(_1039._m26, _1039._m26, _1039._m26, _1039._m27), _3843, float4(((1.0 - _12638) * (1.0 - _15988)) * _15995));
                }
                _16006 = _16007;
                break;
            } while(false);
            out.m_3491 = _16006;
        }
        if (_336._m26 == 1)
        {
            float3 _16737;
            do
            {
                int3 _13363 = clamp(int3(floor(((_3497._m0 - _336._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_336._m5._m3.xyz) - int3(1));
                int _13390 = (((((_13363.z * int(_336._m5._m3.y)) + _13363.y) * int(_336._m5._m3.x)) + _13363.x) * 2) + 1;
                if (_1396._m0[_13390] < 3)
                {
                    _16737 = float3(0.0, 0.20000000298023223876953125, 1.0);
                    break;
                }
                else
                {
                    if (_1396._m0[_13390] < 6)
                    {
                        _16737 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                        break;
                    }
                    else
                    {
                        if (_1396._m0[_13390] < 9)
                        {
                            _16737 = float3(1.0, 0.60000002384185791015625, 0.0);
                            break;
                        }
                    }
                }
                _16737 = float3(1.0, 0.100000001490116119384765625, 0.0);
                break;
            } while(false);
            out.m_3491.x = _16737.x;
            out.m_3491.y = _16737.y;
            out.m_3491.z = _16737.z;
        }
        break;
    } while(false);
    return out;
}


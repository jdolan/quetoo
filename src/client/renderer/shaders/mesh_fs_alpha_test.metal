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

struct _254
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

struct _316
{
    float4 _m0;
    float4 _m1;
    float4 _m2;
    float4 _m3;
};

struct _321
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

struct _323
{
    int4 _m0;
    float4x4 _m1;
    float4x4 _m2;
    float4x4 _m3;
    float4x4 _m4;
    _316 _m5;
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
    _321 _m29[2];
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

struct _998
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

struct _1326
{
    int _m0[1];
};

struct _1343
{
    int _m0[1];
};

struct _2788
{
    float4 _m0;
    float4 _m1;
    float2 _m2;
};

struct _2790
{
    int _m0;
    _2788 _m1[1];
};

struct _2820
{
    int _m0;
    _2788 _m1[1];
};

struct _2827
{
    uint4 _m0[4];
    float _m1;
};

constant float _15018 = {};
constant float4 _16943 = {};

constant spvUnsafeArray<float2, 16> _2407 = spvUnsafeArray<float2, 16>({ float2(0.2770744860172271728515625, 0.69514548778533935546875), float2(-0.59327852725982666015625, -0.1203283965587615966796875), float2(0.449474990367889404296875, 0.246909797191619873046875), float2(-0.1460638940334320068359375, -0.5679666996002197265625), float2(0.64004981517791748046875, -0.407194793224334716796875), float2(-0.3631913959980010986328125, 0.79357779026031494140625), float2(0.124885700643062591552734375, -0.897523820400238037109375), float2(-0.7720317840576171875, 0.443845808506011962890625), float2(0.88518059253692626953125, 0.1653372943401336669921875), float2(-0.52380120754241943359375, -0.726029574871063232421875), float2(0.3642682135105133056640625, 0.596805393695831298828125), float2(-0.833170115947723388671875, -0.33283460140228271484375), float2(0.552725970745086669921875, -0.698580920696258544921875), float2(-0.24071229994297027587890625, 0.3153156936168670654296875), float2(0.72694051265716552734375, -0.14306400716304779052734375), float2(-0.64446747303009033203125, 0.64446747303009033203125) });

struct main0_out
{
    float4 m_3295 [[color(0)]];
    float m_3251 [[color(1)]];
};

struct main0_in
{
    float3 m_3301_m0 [[user(locn0)]];
    float3 m_3301_m1 [[user(locn1)]];
    float3 m_3301_m2 [[user(locn2)]];
    float3 m_3301_m3 [[user(locn3)]];
    float3 m_3301_m4 [[user(locn4)]];
    float3 m_3301_m5 [[user(locn5)]];
    float2 m_3301_m6 [[user(locn6)]];
    float3 m_3301_m7 [[user(locn7)]];
    float4 m_3301_m8 [[user(locn8)]];
    float3 m_3301_m9 [[user(locn9)]];
    float3 m_3301_m10 [[user(locn10)]];
    float m_3301_m11 [[user(locn11)]];
    float m_3240 [[user(locn13)]];
};

fragment main0_out main0(main0_in in [[stage_in]], constant _323& _325 [[buffer(0)]], constant _2827& _2829 [[buffer(1)]], constant _998& _1000 [[buffer(2)]], const device _2790& _2792 [[buffer(3)]], const device _2820& _2822 [[buffer(4)]], const device _1326& _1328 [[buffer(5)]], const device _1343& _1345 [[buffer(6)]], texture2d_array<float> _975 [[texture(0)]], depth2d<float> _2140 [[texture(1)]], depth2d<float> _2151 [[texture(2)]], depth2d<float> _2162 [[texture(3)]], depth2d<float> _2173 [[texture(4)]], depth2d<float> _2184 [[texture(5)]], depth2d<float> _2191 [[texture(6)]], texture3d<float> _1402 [[texture(7)]], texture3d<float> _1417 [[texture(8)]], texturecube<float> _898 [[texture(9)]], texture2d<float> _1115 [[texture(10)]], texture2d<float> _1119 [[texture(11)]], depth2d_array<float> _1710 [[texture(12)]], texture2d<float> _1595 [[texture(13)]], sampler _975Smplr [[sampler(0)]], sampler _2140Smplr [[sampler(1)]], sampler _2151Smplr [[sampler(2)]], sampler _2162Smplr [[sampler(3)]], sampler _2173Smplr [[sampler(4)]], sampler _2184Smplr [[sampler(5)]], sampler _2191Smplr [[sampler(6)]], sampler _1402Smplr [[sampler(7)]], sampler _1417Smplr [[sampler(8)]], sampler _898Smplr [[sampler(9)]], sampler _1115Smplr [[sampler(10)]], sampler _1119Smplr [[sampler(11)]], sampler _1710Smplr [[sampler(12)]], sampler _1595Smplr [[sampler(13)]], float4 gl_FragCoord [[position]])
{
    main0_out out = {};
    _254 _3301 = {};
    _3301._m0 = in.m_3301_m0;
    _3301._m1 = in.m_3301_m1;
    _3301._m2 = in.m_3301_m2;
    _3301._m3 = in.m_3301_m3;
    _3301._m4 = in.m_3301_m4;
    _3301._m5 = in.m_3301_m5;
    _3301._m6 = in.m_3301_m6;
    _3301._m7 = in.m_3301_m7;
    _3301._m8 = in.m_3301_m8;
    _3301._m9 = in.m_3301_m9;
    _3301._m10 = in.m_3301_m10;
    _3301._m11 = in.m_3301_m11;
    do
    {
        out.m_3251 = gl_FragCoord.z;
        bool _3258 = _2829._m1 > 0.0;
        bool _3268;
        if (_3258)
        {
            _3268 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy, float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) < _2829._m1;
        }
        else
        {
            _3268 = _3258;
        }
        if (_3268)
        {
            discard_fragment();
        }
        bool _3274 = _2829._m1 < 0.0;
        bool _3285;
        if (_3274)
        {
            _3285 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy, float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) >= (1.0 + _2829._m1);
        }
        else
        {
            _3285 = _3274;
        }
        if (_3285)
        {
            discard_fragment();
        }
        if (_325._m25 != 0)
        {
            out.m_3295 = float4(1.0);
            break;
        }
        float3 _3306 = fast::normalize(-_3301._m2);
        float _3311 = length(_3301._m2);
        bool _3321 = _1000._m14 == 0;
        if (_3321)
        {
            float3 _3752 = float3(_3301._m6, 0.0);
            float4 _3753 = _975.sample(_975Smplr, _3752.xy, uint(rint(_3752.z)));
            if ((_1000._m7 & 1024) == 1024)
            {
                if (_3753.w < _1000._m8)
                {
                    discard_fragment();
                }
            }
            float4 _15796;
            do
            {
                if (int3(_975.get_width(), _975.get_height(), _975.get_array_size()).z < 4)
                {
                    _15796 = float4(0.0);
                    break;
                }
                float3 _3770 = float3(_3301._m6, 3.0);
                _15796 = _975.sample(_975Smplr, _3770.xy, uint(rint(_3770.z)));
                break;
            } while(false);
            float3 _3356 = _3753.xyz * (1.0 - _15796.w);
            _3753.x = _3356.x;
            _3753.y = _3356.y;
            _3753.z = _3356.z;
            float3 _3375 = _3753.xyz + ((_1000._m33[0] * _15796.x).xyz * _15796.w);
            float4 _14410 = _3753;
            _14410.x = _3375.x;
            _14410.y = _3375.y;
            _14410.z = _3375.z;
            float3 _3394 = _14410.xyz + ((_1000._m33[1] * _15796.y).xyz * _15796.w);
            float4 _14418 = _14410;
            _14418.x = _3394.x;
            _14418.y = _3394.y;
            _14418.z = _3394.z;
            float3 _3413 = _14418.xyz + ((_1000._m33[2] * _15796.z).xyz * _15796.w);
            float4 _14426 = _14418;
            _14426.x = _3413.x;
            _14426.y = _3413.y;
            _14426.z = _3413.z;
            float4 _15801;
            if (_325._m26 == 2)
            {
                float3 _15799;
                do
                {
                    int3 _3833 = clamp(int3(floor(((_3301._m0 - _325._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_325._m5._m3.xyz) - int3(1));
                    int _3860 = (((((_3833.z * int(_325._m5._m3.y)) + _3833.y) * int(_325._m5._m3.x)) + _3833.x) * 2) + 1;
                    if (_1328._m0[_3860] < 3)
                    {
                        _15799 = float3(0.0, 0.20000000298023223876953125, 1.0);
                        break;
                    }
                    else
                    {
                        if (_1328._m0[_3860] < 6)
                        {
                            _15799 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                            break;
                        }
                        else
                        {
                            if (_1328._m0[_3860] < 9)
                            {
                                _15799 = float3(1.0, 0.60000002384185791015625, 0.0);
                                break;
                            }
                        }
                    }
                    _15799 = float3(1.0, 0.100000001490116119384765625, 0.0);
                    break;
                } while(false);
                float3 _3782 = _15799 * (0.5 + dot(_14426.xyz, float3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625)));
                float4 _14435 = _14426;
                _14435.x = _3782.x;
                _14435.y = _3782.y;
                _14435.z = _3782.z;
                _15801 = _14435;
            }
            else
            {
                _15801 = _14426;
            }
            out.m_3295 = _15801 * _3301._m8;
            float _3897 = fast::clamp((_3311 - _325._m17) * 0.0078125, 0.0, 1.0);
            float3 _15939;
            float3 _15940;
            float3 _15945;
            if (_3897 < 1.0)
            {
                float4 _15867;
                float3 _15868;
                if ((_1000._m14 & 131072) == 131072)
                {
                    _15868 = fast::normalize(_3301._m3);
                    _15867 = float4(_15801.xyz, powr(1.0 + _1000._m11, 4.0));
                }
                else
                {
                    float3 _4029 = float3(_3301._m6, 1.0);
                    float3 _4040 = float3(_1000._m9, _1000._m9, 1.0);
                    float3 _4064 = float3(_3301._m6, 2.0);
                    float4 _4065 = _975.sample(_975Smplr, _4064.xy, uint(rint(_4064.z)));
                    float2 _4097;
                    _4097.x = _975.calculate_clamped_lod(_975Smplr, _3301._m6);
                    _4097.y = _975.calculate_unclamped_lod(_975Smplr, _3301._m6);
                    float _4119 = powr(1.0 + (_1000._m11 * _4065.w), 4.0);
                    _15868 = fast::normalize(float3x3(_3301._m4, _3301._m5, _3301._m3) * (((_975.sample(_975Smplr, _4029.xy, uint(rint(_4029.z))).xyz * 2.0) - float3(1.0)) * _4040));
                    _15867 = float4(_4065.xyz * _1000._m10, _4119 * fast::min(1.0 / (1.0 + (_4119 * ((1.0 / fast::clamp(length(((_975.sample(_975Smplr, _4029.xy, uint(rint(_4029.z)), level(0.0)).xyz * 2.0) - float3(1.0)) * _4040), 0.0, 1.0)) - 1.0))), 1.0 / (1.0 + (_4119 * ((1.0 / fast::clamp(length(((_975.sample(_975Smplr, _4029.xy, uint(rint(_4029.z)), level(fast::max(1.0, _4097.x))).xyz * 2.0) - float3(1.0)) * _4040), 0.0, 1.0)) - 1.0)))));
                }
                float3 _4171 = powr(fast::max(_15867.xyz, float3(0.0)), float3(2.2000000476837158203125));
                float4 _14450;
                _14450.x = _4171.x;
                _14450.y = _4171.y;
                _14450.z = _4171.z;
                float _4179 = fract(sin(dot(_3301._m0, float3(12.98980045318603515625, 78.233001708984375, 45.16400146484375))) * 43758.546875) * 6.28318500518798828125;
                float _3909 = sin(_4179);
                float _3911 = cos(_4179);
                float3 _4294 = fast::normalize(_3301._m1);
                float _4315 = 0.5 * _4294.z;
                float4 _4353 = _1417.sample(_1417Smplr, _3301._m7);
                float4 _4360 = _1417.sample(_1417Smplr, _3301._m7);
                float _4325 = fast::max(0.25, _4353.y) * (1.0 - (_4360.x * _325._m16));
                float3 _15870;
                _15870 = float3(0.0);
                for (int _15869 = 0; _15869 < _325._m27; )
                {
                    float3 _4413 = (_325._m29[_15869]._m1.xyz * _325._m29[_15869]._m1.w) * _325._m13;
                    _15870 += (powr(fast::max(mix(float3(dot(_4413, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _4413, float3(_325._m14)), float3(0.0)), float3(2.2000000476837158203125)) * fast::max(_325._m29[_15869]._m0.z, 0.0));
                    _15869++;
                    continue;
                }
                float3 _4348 = (powr(fast::max((powr(float3(2.0) + _898.sample(_898Smplr, _4294, level(6.0)).xyz, float3(2.0)) * float3(_325._m12)) * _4325, float3(0.0)), float3(2.2000000476837158203125)) * mix(0.5, 1.0, 0.5 + _4315)) + (((_15870 * float3(0.1500000059604644775390625, 0.1599999964237213134765625, 0.0900000035762786865234375)) * powr(fast::max(float3(_4325), float3(0.0)), float3(2.2000000476837158203125))) * (0.5 - _4315));
                float3 _15882;
                float3 _15885;
                if (_325._m23 == 0)
                {
                    int3 _4454 = clamp(int3(floor(((_3301._m0 - _325._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_325._m5._m3.xyz) - int3(1));
                    int _4475 = ((((_4454.z * int(_325._m5._m3.y)) + _4454.y) * int(_325._m5._m3.x)) + _4454.x) * 2;
                    int _4481 = _4475 + 1;
                    float3 _15883;
                    float3 _15886;
                    _15886 = float3(0.0);
                    _15883 = float3(0.0);
                    float3 _16483;
                    float3 _16484;
                    for (int _15871 = 0; _15871 < _1328._m0[_4481]; _15886 = _16484, _15883 = _16483, _15871++)
                    {
                        int _4224 = _1328._m0[_4475] + _15871;
                        do
                        {
                            float3 _4518 = _2792._m1[_1345._m0[_4224]]._m0.xyz - _3301._m0;
                            float _4527 = fast::clamp(1.0 - (length(_4518) / _2792._m1[_1345._m0[_4224]]._m0.w), 0.0, 1.0);
                            if (_4527 <= 0.0)
                            {
                                _16484 = _15886;
                                _16483 = _15883;
                                break;
                            }
                            float3 _4541 = fast::normalize(_325._m2 * float4(_4518, 0.0)).xyz;
                            float _4556 = dot(_4541, _15868);
                            float _16331;
                            if ((((_1000._m7 & 112) != int(0u)) || ((_1000._m7 & 8) != int(0u))) || (_1000._m14 != 0))
                            {
                                _16331 = abs(_4556);
                            }
                            else
                            {
                                _16331 = fast::max(0.0, _4556);
                            }
                            if ((_4527 * _16331) <= 0.0)
                            {
                                _16484 = _15886;
                                _16483 = _15883;
                                break;
                            }
                            float3 _4628 = (_2792._m1[_1345._m0[_4224]]._m1.xyz * _2792._m1[_1345._m0[_4224]]._m1.w) * _325._m13;
                            float3 _4641 = powr(fast::max(mix(float3(dot(_4628, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _4628, float3(_325._m14)) * _4527, float3(0.0)), float3(2.2000000476837158203125));
                            float _16389;
                            do
                            {
                                if (_2792._m1[_1345._m0[_4224]]._m2.x < 0.0)
                                {
                                    _16389 = 1.0;
                                    break;
                                }
                                float2 _4704 = float2(int2(_2140.get_width(), _2140.get_height()));
                                float2 _4711 = _2792._m1[_1345._m0[_4224]]._m2 / _4704;
                                float3 _4721 = _3301._m0 - _2792._m1[_1345._m0[_4224]]._m0.xyz;
                                float _4733 = ((_2792._m1[_1345._m0[_4224]]._m0.w * 3.0) * (length(_4721) / _2792._m1[_1345._m0[_4224]]._m0.w)) * 0.004999999888241291046142578125;
                                float3 _4755 = (_3301._m0 + ((_3301._m1 * _4733) * (1.0 - fast::max(dot(_3301._m1, fast::normalize(-_4721)), 0.0)))) - _2792._m1[_1345._m0[_4224]]._m0.xyz;
                                float _4761 = length(_4755) / _2792._m1[_1345._m0[_4224]]._m0.w;
                                float3 _4892 = abs(_4755);
                                float _4894 = _4892.x;
                                float _4896 = _4892.y;
                                bool _4897 = _4894 >= _4896;
                                bool _4905;
                                if (_4897)
                                {
                                    _4905 = _4894 >= _4892.z;
                                }
                                else
                                {
                                    _4905 = _4897;
                                }
                                int _16334;
                                if (_4905)
                                {
                                    _16334 = (_4755.x > 0.0) ? 0 : 1;
                                }
                                else
                                {
                                    bool _4931 = _4896 >= _4894;
                                    bool _4939;
                                    if (_4931)
                                    {
                                        _4939 = _4896 >= _4892.z;
                                    }
                                    else
                                    {
                                        _4939 = _4931;
                                    }
                                    int _16336;
                                    if (_4939)
                                    {
                                        _16336 = (_4755.y > 0.0) ? 2 : 3;
                                    }
                                    else
                                    {
                                        _16336 = (_4755.z > 0.0) ? 4 : 5;
                                    }
                                    _16334 = _16336;
                                }
                                float3 _16339;
                                float3 _16344;
                                if (_16334 == 0)
                                {
                                    _16344 = float3(0.0, -1.0, 0.0);
                                    _16339 = float3(0.0, 0.0, -1.0);
                                }
                                else
                                {
                                    float3 _16340;
                                    float3 _16345;
                                    if (_16334 == 1)
                                    {
                                        _16345 = float3(0.0, -1.0, 0.0);
                                        _16340 = float3(0.0, 0.0, 1.0);
                                    }
                                    else
                                    {
                                        float3 _16341;
                                        float3 _16346;
                                        if (_16334 == 2)
                                        {
                                            _16346 = float3(0.0, 0.0, 1.0);
                                            _16341 = float3(1.0, 0.0, 0.0);
                                        }
                                        else
                                        {
                                            bool _5003 = _16334 == 3;
                                            float3 _16342;
                                            if (_5003)
                                            {
                                                _16342 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                _16342 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_16334 == 4));
                                            }
                                            _16346 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_5003));
                                            _16341 = _16342;
                                        }
                                        _16345 = _16346;
                                        _16340 = _16341;
                                    }
                                    _16344 = _16345;
                                    _16339 = _16340;
                                }
                                float2 _4773 = float2(0.5) / _4704;
                                float2 _4776 = _4711 + _4773;
                                float2 _4782 = (_4711 + float2(0.03125)) - _4773;
                                float _4789 = _4527 * fast::clamp(1.0 - (_3311 * 0.00048828125), 0.0, 1.0);
                                int _16349;
                                if (_4789 > 0.300000011920928955078125)
                                {
                                    _16349 = 1;
                                }
                                else
                                {
                                    _16349 = (_4789 > 0.100000001490116119384765625) ? 2 : 4;
                                }
                                int _4802 = max(1, (_325._m18 / _16349));
                                float _16351;
                                _16351 = 0.0;
                                float _4876;
                                for (int _16350 = 0; _16350 < _4802; _16351 = _4876, _16350++)
                                {
                                    float3 _4848 = _4755 + (((_16339 * ((_3911 * _2407[_16350].x) - (_3909 * _2407[_16350].y))) - (_16344 * ((_3909 * _2407[_16350].x) + (_3911 * _2407[_16350].y)))) * _4733);
                                    float3 _5020 = abs(_4848);
                                    float _5022 = _5020.x;
                                    float _5024 = _5020.y;
                                    bool _5025 = _5022 >= _5024;
                                    bool _5033;
                                    if (_5025)
                                    {
                                        _5033 = _5022 >= _5020.z;
                                    }
                                    else
                                    {
                                        _5033 = _5025;
                                    }
                                    float _16352;
                                    float _16357;
                                    float _16362;
                                    int _16367;
                                    if (_5033)
                                    {
                                        bool _5039 = _4848.x > 0.0;
                                        float _16353;
                                        if (_5039)
                                        {
                                            _16353 = -_4848.z;
                                        }
                                        else
                                        {
                                            _16353 = _4848.z;
                                        }
                                        _16367 = _5039 ? 0 : 1;
                                        _16362 = _5022;
                                        _16357 = -_4848.y;
                                        _16352 = _16353;
                                    }
                                    else
                                    {
                                        bool _5059 = _5024 >= _5022;
                                        bool _5067;
                                        if (_5059)
                                        {
                                            _5067 = _5024 >= _5020.z;
                                        }
                                        else
                                        {
                                            _5067 = _5059;
                                        }
                                        float _16354;
                                        float _16359;
                                        float _16364;
                                        int _16369;
                                        if (_5067)
                                        {
                                            bool _5073 = _4848.y > 0.0;
                                            float _16360;
                                            if (_5073)
                                            {
                                                _16360 = _4848.z;
                                            }
                                            else
                                            {
                                                _16360 = -_4848.z;
                                            }
                                            _16369 = _5073 ? 2 : 3;
                                            _16364 = _5024;
                                            _16359 = _16360;
                                            _16354 = _4848.x;
                                        }
                                        else
                                        {
                                            bool _5091 = _4848.z > 0.0;
                                            float _16356;
                                            if (_5091)
                                            {
                                                _16356 = _4848.x;
                                            }
                                            else
                                            {
                                                _16356 = -_4848.x;
                                            }
                                            _16369 = _5091 ? 4 : 5;
                                            _16364 = _5020.z;
                                            _16359 = -_4848.y;
                                            _16354 = _16356;
                                        }
                                        _16367 = _16369;
                                        _16362 = _16364;
                                        _16357 = _16359;
                                        _16352 = _16354;
                                    }
                                    float2 _5116 = (float2(_16352, _16357) / float2(2.0 * _16362)) + float2(0.5);
                                    _5116.y = 1.0 - _5116.y;
                                    float3 _4872 = float3(fast::clamp(_4711 + (_5116 * float2(0.03125)), _4776, _4782), _4761);
                                    float _16372;
                                    do
                                    {
                                        if (_16367 == 0)
                                        {
                                            _16372 = _2140.sample_compare(_2140Smplr, _4872.xy, _4761);
                                            break;
                                        }
                                        else
                                        {
                                            if (_16367 == 1)
                                            {
                                                _16372 = _2151.sample_compare(_2151Smplr, _4872.xy, _4761);
                                                break;
                                            }
                                            else
                                            {
                                                if (_16367 == 2)
                                                {
                                                    _16372 = _2162.sample_compare(_2162Smplr, _4872.xy, _4761);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_16367 == 3)
                                                    {
                                                        _16372 = _2173.sample_compare(_2173Smplr, _4872.xy, _4761);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_16367 == 4)
                                                        {
                                                            _16372 = _2184.sample_compare(_2184Smplr, _4872.xy, _4761);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            _16372 = _2191.sample_compare(_2191Smplr, _4872.xy, _4761);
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
                                    _4876 = _16351 + _16372;
                                }
                                _16389 = _16351 / float(_4802);
                                break;
                            } while(false);
                            if (_16389 <= 0.0)
                            {
                                _16484 = _15886;
                                _16483 = _15883;
                                break;
                            }
                            _16484 = _15886 + ((_4641 * _16331) * _16389);
                            _16483 = _15883 + (((_4641 * _16389) * _14450.xyz) * powr(fast::max(0.0, dot(fast::normalize(_4541 + _3306), _15868)), _15867.w));
                            break;
                        } while(false);
                    }
                    _15885 = _15886;
                    _15882 = _15883;
                }
                else
                {
                    _15885 = float3(0.0);
                    _15882 = float3(0.0);
                }
                float3 _15881;
                float3 _15884;
                _15884 = _15885;
                _15881 = _15882;
                spvUnsafeArray<uint4, 4> _4192;
                float3 _16676;
                float3 _16677;
                for (int _15872 = 0; _15872 < _2822._m0; _15884 = _16677, _15881 = _16676, _15872++)
                {
                    _4192[0] = _2829._m0[0u];
                    _4192[1] = _2829._m0[1u];
                    _4192[2] = _2829._m0[2u];
                    _4192[3] = _2829._m0[3u];
                    if ((_4192[_15872 >> 7][(_15872 >> 5) & 3] & (1u << uint(_15872 & 31))) != 0u)
                    {
                        float3 _16303;
                        float3 _16304;
                        do
                        {
                            float3 _5242 = _2822._m1[_15872]._m0.xyz - _3301._m0;
                            float _5251 = fast::clamp(1.0 - (length(_5242) / _2822._m1[_15872]._m0.w), 0.0, 1.0);
                            if (_5251 <= 0.0)
                            {
                                _16304 = _15884;
                                _16303 = _15881;
                                break;
                            }
                            float3 _5265 = fast::normalize(_325._m2 * float4(_5242, 0.0)).xyz;
                            float _5280 = dot(_5265, _15868);
                            float _16151;
                            if ((((_1000._m7 & 112) != int(0u)) || ((_1000._m7 & 8) != int(0u))) || (_1000._m14 != 0))
                            {
                                _16151 = abs(_5280);
                            }
                            else
                            {
                                _16151 = fast::max(0.0, _5280);
                            }
                            if ((_5251 * _16151) <= 0.0)
                            {
                                _16304 = _15884;
                                _16303 = _15881;
                                break;
                            }
                            float3 _5352 = (_2822._m1[_15872]._m1.xyz * _2822._m1[_15872]._m1.w) * _325._m13;
                            float3 _5365 = powr(fast::max(mix(float3(dot(_5352, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _5352, float3(_325._m14)) * _5251, float3(0.0)), float3(2.2000000476837158203125));
                            float _16209;
                            do
                            {
                                if (_2822._m1[_15872]._m2.x < 0.0)
                                {
                                    _16209 = 1.0;
                                    break;
                                }
                                float2 _5428 = float2(int2(_2140.get_width(), _2140.get_height()));
                                float2 _5435 = _2822._m1[_15872]._m2 / _5428;
                                float3 _5445 = _3301._m0 - _2822._m1[_15872]._m0.xyz;
                                float _5457 = ((_2822._m1[_15872]._m0.w * 3.0) * (length(_5445) / _2822._m1[_15872]._m0.w)) * 0.004999999888241291046142578125;
                                float3 _5479 = (_3301._m0 + ((_3301._m1 * _5457) * (1.0 - fast::max(dot(_3301._m1, fast::normalize(-_5445)), 0.0)))) - _2822._m1[_15872]._m0.xyz;
                                float _5485 = length(_5479) / _2822._m1[_15872]._m0.w;
                                float3 _5616 = abs(_5479);
                                float _5618 = _5616.x;
                                float _5620 = _5616.y;
                                bool _5621 = _5618 >= _5620;
                                bool _5629;
                                if (_5621)
                                {
                                    _5629 = _5618 >= _5616.z;
                                }
                                else
                                {
                                    _5629 = _5621;
                                }
                                int _16154;
                                if (_5629)
                                {
                                    _16154 = (_5479.x > 0.0) ? 0 : 1;
                                }
                                else
                                {
                                    bool _5655 = _5620 >= _5618;
                                    bool _5663;
                                    if (_5655)
                                    {
                                        _5663 = _5620 >= _5616.z;
                                    }
                                    else
                                    {
                                        _5663 = _5655;
                                    }
                                    int _16156;
                                    if (_5663)
                                    {
                                        _16156 = (_5479.y > 0.0) ? 2 : 3;
                                    }
                                    else
                                    {
                                        _16156 = (_5479.z > 0.0) ? 4 : 5;
                                    }
                                    _16154 = _16156;
                                }
                                float3 _16159;
                                float3 _16164;
                                if (_16154 == 0)
                                {
                                    _16164 = float3(0.0, -1.0, 0.0);
                                    _16159 = float3(0.0, 0.0, -1.0);
                                }
                                else
                                {
                                    float3 _16160;
                                    float3 _16165;
                                    if (_16154 == 1)
                                    {
                                        _16165 = float3(0.0, -1.0, 0.0);
                                        _16160 = float3(0.0, 0.0, 1.0);
                                    }
                                    else
                                    {
                                        float3 _16161;
                                        float3 _16166;
                                        if (_16154 == 2)
                                        {
                                            _16166 = float3(0.0, 0.0, 1.0);
                                            _16161 = float3(1.0, 0.0, 0.0);
                                        }
                                        else
                                        {
                                            bool _5727 = _16154 == 3;
                                            float3 _16162;
                                            if (_5727)
                                            {
                                                _16162 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                _16162 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_16154 == 4));
                                            }
                                            _16166 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_5727));
                                            _16161 = _16162;
                                        }
                                        _16165 = _16166;
                                        _16160 = _16161;
                                    }
                                    _16164 = _16165;
                                    _16159 = _16160;
                                }
                                float2 _5497 = float2(0.5) / _5428;
                                float2 _5500 = _5435 + _5497;
                                float2 _5506 = (_5435 + float2(0.03125)) - _5497;
                                float _5513 = _5251 * fast::clamp(1.0 - (_3311 * 0.00048828125), 0.0, 1.0);
                                int _16169;
                                if (_5513 > 0.300000011920928955078125)
                                {
                                    _16169 = 1;
                                }
                                else
                                {
                                    _16169 = (_5513 > 0.100000001490116119384765625) ? 2 : 4;
                                }
                                int _5526 = max(1, (_325._m18 / _16169));
                                float _16171;
                                _16171 = 0.0;
                                float _5600;
                                for (int _16170 = 0; _16170 < _5526; _16171 = _5600, _16170++)
                                {
                                    float3 _5572 = _5479 + (((_16159 * ((_3911 * _2407[_16170].x) - (_3909 * _2407[_16170].y))) - (_16164 * ((_3909 * _2407[_16170].x) + (_3911 * _2407[_16170].y)))) * _5457);
                                    float3 _5744 = abs(_5572);
                                    float _5746 = _5744.x;
                                    float _5748 = _5744.y;
                                    bool _5749 = _5746 >= _5748;
                                    bool _5757;
                                    if (_5749)
                                    {
                                        _5757 = _5746 >= _5744.z;
                                    }
                                    else
                                    {
                                        _5757 = _5749;
                                    }
                                    float _16172;
                                    float _16177;
                                    float _16182;
                                    int _16187;
                                    if (_5757)
                                    {
                                        bool _5763 = _5572.x > 0.0;
                                        float _16173;
                                        if (_5763)
                                        {
                                            _16173 = -_5572.z;
                                        }
                                        else
                                        {
                                            _16173 = _5572.z;
                                        }
                                        _16187 = _5763 ? 0 : 1;
                                        _16182 = _5746;
                                        _16177 = -_5572.y;
                                        _16172 = _16173;
                                    }
                                    else
                                    {
                                        bool _5783 = _5748 >= _5746;
                                        bool _5791;
                                        if (_5783)
                                        {
                                            _5791 = _5748 >= _5744.z;
                                        }
                                        else
                                        {
                                            _5791 = _5783;
                                        }
                                        float _16174;
                                        float _16179;
                                        float _16184;
                                        int _16189;
                                        if (_5791)
                                        {
                                            bool _5797 = _5572.y > 0.0;
                                            float _16180;
                                            if (_5797)
                                            {
                                                _16180 = _5572.z;
                                            }
                                            else
                                            {
                                                _16180 = -_5572.z;
                                            }
                                            _16189 = _5797 ? 2 : 3;
                                            _16184 = _5748;
                                            _16179 = _16180;
                                            _16174 = _5572.x;
                                        }
                                        else
                                        {
                                            bool _5815 = _5572.z > 0.0;
                                            float _16176;
                                            if (_5815)
                                            {
                                                _16176 = _5572.x;
                                            }
                                            else
                                            {
                                                _16176 = -_5572.x;
                                            }
                                            _16189 = _5815 ? 4 : 5;
                                            _16184 = _5744.z;
                                            _16179 = -_5572.y;
                                            _16174 = _16176;
                                        }
                                        _16187 = _16189;
                                        _16182 = _16184;
                                        _16177 = _16179;
                                        _16172 = _16174;
                                    }
                                    float2 _5840 = (float2(_16172, _16177) / float2(2.0 * _16182)) + float2(0.5);
                                    _5840.y = 1.0 - _5840.y;
                                    float3 _5596 = float3(fast::clamp(_5435 + (_5840 * float2(0.03125)), _5500, _5506), _5485);
                                    float _16192;
                                    do
                                    {
                                        if (_16187 == 0)
                                        {
                                            _16192 = _2140.sample_compare(_2140Smplr, _5596.xy, _5485);
                                            break;
                                        }
                                        else
                                        {
                                            if (_16187 == 1)
                                            {
                                                _16192 = _2151.sample_compare(_2151Smplr, _5596.xy, _5485);
                                                break;
                                            }
                                            else
                                            {
                                                if (_16187 == 2)
                                                {
                                                    _16192 = _2162.sample_compare(_2162Smplr, _5596.xy, _5485);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_16187 == 3)
                                                    {
                                                        _16192 = _2173.sample_compare(_2173Smplr, _5596.xy, _5485);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_16187 == 4)
                                                        {
                                                            _16192 = _2184.sample_compare(_2184Smplr, _5596.xy, _5485);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            _16192 = _2191.sample_compare(_2191Smplr, _5596.xy, _5485);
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
                                    _5600 = _16171 + _16192;
                                }
                                _16209 = _16171 / float(_5526);
                                break;
                            } while(false);
                            if (_16209 <= 0.0)
                            {
                                _16304 = _15884;
                                _16303 = _15881;
                                break;
                            }
                            _16304 = _15884 + ((_5365 * _16151) * _16209);
                            _16303 = _15881 + (((_5365 * _16209) * _14450.xyz) * powr(fast::max(0.0, dot(fast::normalize(_5265 + _3306), _15868)), _15867.w));
                            break;
                        } while(false);
                        _16677 = _16304;
                        _16676 = _16303;
                    }
                    else
                    {
                        _16677 = _15884;
                        _16676 = _15881;
                    }
                }
                float3 _15935;
                do
                {
                    float4 _6016 = _1402.sample(_1402Smplr, _3301._m7);
                    float3 _6024 = ((_6016.xyz * 2.0) - float3(1.0)) * _325._m15;
                    float _5942 = length(_6024);
                    if (_5942 == 0.0)
                    {
                        _15935 = _15884;
                        break;
                    }
                    float _5968 = _5942 * ((dot(_3301._m3, fast::normalize(float3x3(_325._m2[0].xyz, _325._m2[1].xyz, _325._m2[2].xyz) * _6024)) < (-0.25)) ? 0.25 : 1.0);
                    if (_5968 == 0.0)
                    {
                        _15935 = _15884;
                        break;
                    }
                    float3 _5984 = (_3301._m0 * 0.0500000007450580596923828125) + float3(float(_325._m11) * 0.0005000000237487256526947021484375);
                    float3 _6039 = floor(_5984);
                    float3 _6042 = _5984 - _6039;
                    float3 _6050 = (_6042 * _6042) * (float3(3.0) - (_6042 * 2.0));
                    float3 _6124 = fract(_6039 * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6133 = _6124 + float3(dot(_6124, _6124.yxz + float3(19.1900005340576171875)));
                    float _6135 = _6133.x;
                    float _6137 = _6133.y;
                    float _6140 = _6133.z;
                    float3 _6167 = fract((_6039 + float3(1.0, 0.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6176 = _6167 + float3(dot(_6167, _6167.yxz + float3(19.1900005340576171875)));
                    float _6178 = _6176.x;
                    float _6180 = _6176.y;
                    float _6183 = _6176.z;
                    float _6064 = _6050.x;
                    float3 _6210 = fract((_6039 + float3(0.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6219 = _6210 + float3(dot(_6210, _6210.yxz + float3(19.1900005340576171875)));
                    float _6221 = _6219.x;
                    float _6223 = _6219.y;
                    float _6226 = _6219.z;
                    float3 _6253 = fract((_6039 + float3(1.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6262 = _6253 + float3(dot(_6253, _6253.yxz + float3(19.1900005340576171875)));
                    float _6264 = _6262.x;
                    float _6266 = _6262.y;
                    float _6269 = _6262.z;
                    float _6082 = _6050.z;
                    float3 _6296 = fract((_6039 + float3(0.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6305 = _6296 + float3(dot(_6296, _6296.yxz + float3(19.1900005340576171875)));
                    float _6307 = _6305.x;
                    float _6309 = _6305.y;
                    float _6312 = _6305.z;
                    float3 _6339 = fract((_6039 + float3(1.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6348 = _6339 + float3(dot(_6339, _6339.yxz + float3(19.1900005340576171875)));
                    float _6350 = _6348.x;
                    float _6352 = _6348.y;
                    float _6355 = _6348.z;
                    float3 _6382 = fract((_6039 + float3(0.0, 1.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6391 = _6382 + float3(dot(_6382, _6382.yxz + float3(19.1900005340576171875)));
                    float _6393 = _6391.x;
                    float _6395 = _6391.y;
                    float _6398 = _6391.z;
                    float3 _6425 = fract((_6039 + float3(1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6434 = _6425 + float3(dot(_6425, _6425.yxz + float3(19.1900005340576171875)));
                    float _6436 = _6434.x;
                    float _6438 = _6434.y;
                    float _6441 = _6434.z;
                    float _6119 = mix(mix(mix(dot(_6042, float3(-1.0) + (fract(float3((_6135 + _6137) * _6140, (_6135 + _6140) * _6137, (_6137 + _6140) * _6135)) * 2.0)), dot(_6042 - float3(1.0, 0.0, 0.0), float3(-1.0) + (fract(float3((_6178 + _6180) * _6183, (_6178 + _6183) * _6180, (_6180 + _6183) * _6178)) * 2.0)), _6064), mix(dot(_6042 - float3(0.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_6221 + _6223) * _6226, (_6221 + _6226) * _6223, (_6223 + _6226) * _6221)) * 2.0)), dot(_6042 - float3(1.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_6264 + _6266) * _6269, (_6264 + _6269) * _6266, (_6266 + _6269) * _6264)) * 2.0)), _6064), _6082), mix(mix(dot(_6042 - float3(0.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_6307 + _6309) * _6312, (_6307 + _6312) * _6309, (_6309 + _6312) * _6307)) * 2.0)), dot(_6042 - float3(1.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_6350 + _6352) * _6355, (_6350 + _6355) * _6352, (_6352 + _6355) * _6350)) * 2.0)), _6064), mix(dot(_6042 - float3(0.0, 1.0, 1.0), float3(-1.0) + (fract(float3((_6393 + _6395) * _6398, (_6393 + _6398) * _6395, (_6395 + _6398) * _6393)) * 2.0)), dot(_6042 - float3(1.0), float3(-1.0) + (fract(float3((_6436 + _6438) * _6441, (_6436 + _6441) * _6438, (_6438 + _6441) * _6436)) * 2.0)), _6064), _6082), _6050.y);
                    _15935 = _15884 + fast::max(float3(0.0), ((_4348 + _15884) * _5968) * fast::clamp(powr(1.019999980926513671875 - abs(_6119), 5.0), 0.0, 1.0));
                    break;
                } while(false);
                bool _6486 = (_1000._m7 & 112) != int(0u);
                bool _6490 = (_1000._m7 & 8) != int(0u);
                bool _6493 = _1000._m14 != 0;
                float3 _15937;
                float3 _15938;
                _15938 = _15935;
                _15937 = _15881;
                float3 _16690;
                float3 _16691;
                float _16836;
                float _16066;
                for (int _15936 = 0; _15936 < _325._m27; _16066 = _16836, _15938 = _16691, _15937 = _16690, _15936++)
                {
                    float3 _6513 = fast::normalize(_325._m2 * float4(_325._m29[_15936]._m0.xyz, 0.0)).xyz;
                    float _6517 = dot(_6513, _15868);
                    float _16034;
                    if ((_6486 || _6490) || _6493)
                    {
                        _16034 = abs(_6517);
                    }
                    else
                    {
                        _16034 = fast::max(0.0, _6517);
                    }
                    if (_16034 <= 0.0)
                    {
                        _16836 = _16066;
                        _16691 = _15938;
                        _16690 = _15937;
                        continue;
                    }
                    float _16080;
                    if (_325._m29[_15936]._m5 > 0.0)
                    {
                        float _6632 = mix(1.0, _1595.sample(_1595Smplr, (((_3301._m0.xy + (_325._m41.xy * (_325._m41.z - _3301._m0.z))) - _325._m40.xy) * _325._m40.zw), level(0.0)).x, _325._m29[_15936]._m5 * fast::clamp(1.0 - ((_3301._m0.z - _325._m41.z) * _325._m41.w), 0.0, 1.0));
                        if (_6632 <= 0.0)
                        {
                            _16836 = _16066;
                            _16691 = _15938;
                            _16690 = _15937;
                            continue;
                        }
                        _16080 = _6632;
                    }
                    else
                    {
                        _16080 = 1.0;
                    }
                    float _16061;
                    do
                    {
                        if (_325._m29[_15936]._m3 == 0)
                        {
                            _16061 = 1.0;
                            break;
                        }
                        float2 _6684 = float2(1.0) / float2(int3(_1710.get_width(), _1710.get_height(), _1710.get_array_size()).xy);
                        bool _16053;
                        float _16062;
                        int _16037 = 0;
                        for (;;)
                        {
                            if (_16037 < _325._m29[_15936]._m3)
                            {
                                int _6767 = _16037 / 4;
                                int _6769 = spvSMod(_16037, 4);
                                float4 _6785 = _325._m29[_15936]._m7[_16037] * float4(_3301._m0 + (_4294 * _325._m29[_15936]._m2[_6767][_6769]), 1.0);
                                float _6788 = _6785.x * 0.5;
                                float _6789 = _6788 + 0.5;
                                float _6792 = _6785.y * 0.5;
                                float _6793 = 0.5 - _6792;
                                float _6795 = _6785.z;
                                float3 _6796 = float3(_6789, _6793, _6795);
                                float _6812 = _6684.x * 2.0;
                                float _6813 = fast::min(fast::min(_6789, _6793), fast::min(0.5 - _6788, _6792 + 0.5)) - _6812;
                                if ((isunordered(_6813, 0.0) || _6813 < 0.0))
                                {
                                    _16037++;
                                    continue;
                                }
                                float _6861 = float(_325._m29[_15936]._m4 + _16037);
                                int _16038;
                                float _16039;
                                _16039 = 0.0;
                                _16038 = -1;
                                float _16060;
                                for (; _16038 <= 1; _16039 = _16060, _16038++)
                                {
                                    _16060 = _16039;
                                    for (int _16058 = -1; _16058 <= 1; )
                                    {
                                        float4 _6888 = float4(_6796.xy + (float2(float(_16038), float(_16058)) * _6684), _6861, _6795);
                                        _16060 += _1710.sample_compare(_1710Smplr, _6888.xy, uint(rint(_6888.z)), _6795);
                                        _16058++;
                                        continue;
                                    }
                                }
                                float _6902 = _16039 * 0.111111111938953399658203125;
                                int _6833 = _16037 + 1;
                                bool _6839 = _325._m29[_15936]._m6 > 0.0;
                                float _16040;
                                if ((_6833 == _325._m29[_15936]._m3) && _6839)
                                {
                                    _16040 = mix(1.0, _6902, fast::clamp(_6813 / _325._m29[_15936]._m6, 0.0, 1.0));
                                }
                                else
                                {
                                    _16040 = _6902;
                                }
                                float _6709 = _6813 * 10.0;
                                bool _6711 = _6709 < 1.0;
                                bool _6718;
                                if (_6711)
                                {
                                    _6718 = _6833 < _325._m29[_15936]._m3;
                                }
                                else
                                {
                                    _6718 = _6711;
                                }
                                float _16050;
                                if (_6718)
                                {
                                    float4 _6927 = _325._m29[_15936]._m7[_6833] * float4(_3301._m0 + (_4294 * _325._m29[_15936]._m2[_6833 / 4][spvSMod(_6833, 4)]), 1.0);
                                    float _6930 = _6927.x * 0.5;
                                    float _6931 = _6930 + 0.5;
                                    float _6934 = _6927.y * 0.5;
                                    float _6935 = 0.5 - _6934;
                                    float _6937 = _6927.z;
                                    float3 _6938 = float3(_6931, _6935, _6937);
                                    float _6955 = fast::min(fast::min(_6931, _6935), fast::min(0.5 - _6930, _6934 + 0.5)) - _6812;
                                    float _16051;
                                    if (_6955 >= 0.0)
                                    {
                                        float _7003 = float(_325._m29[_15936]._m4 + _6833);
                                        int _16045;
                                        float _16046;
                                        _16046 = 0.0;
                                        _16045 = -1;
                                        float _16057;
                                        for (; _16045 <= 1; _16046 = _16057, _16045++)
                                        {
                                            _16057 = _16046;
                                            for (int _16055 = -1; _16055 <= 1; )
                                            {
                                                float4 _7030 = float4(_6938.xy + (float2(float(_16045), float(_16055)) * _6684), _7003, _6937);
                                                _16057 += _1710.sample_compare(_1710Smplr, _7030.xy, uint(rint(_7030.z)), _6937);
                                                _16055++;
                                                continue;
                                            }
                                        }
                                        float _7044 = _16046 * 0.111111111938953399658203125;
                                        float _16047;
                                        if (((_16037 + 2) == _325._m29[_15936]._m3) && _6839)
                                        {
                                            _16047 = mix(1.0, _7044, fast::clamp(_6955 / _325._m29[_15936]._m6, 0.0, 1.0));
                                        }
                                        else
                                        {
                                            _16047 = _7044;
                                        }
                                        _16051 = mix(_16047, _16040, _6709);
                                    }
                                    else
                                    {
                                        float _16052;
                                        if (_6839)
                                        {
                                            _16052 = mix(1.0, _16040, _6709);
                                        }
                                        else
                                        {
                                            _16052 = _16040;
                                        }
                                        _16051 = _16052;
                                    }
                                    _16050 = _16051;
                                }
                                else
                                {
                                    _16050 = _16040;
                                }
                                _16062 = _16050;
                                _16053 = true;
                                break;
                            }
                            else
                            {
                                _16062 = _16066;
                                _16053 = false;
                                break;
                            }
                        }
                        if (_16053)
                        {
                            _16061 = _16062;
                            break;
                        }
                        _16061 = 1.0;
                        break;
                    } while(false);
                    float _6559 = _16080 * _16061;
                    if (_6559 <= 0.0)
                    {
                        _16836 = _16061;
                        _16691 = _15938;
                        _16690 = _15937;
                        continue;
                    }
                    float3 _7064 = (_325._m29[_15936]._m1.xyz * _325._m29[_15936]._m1.w) * _325._m13;
                    float3 _7077 = powr(fast::max(mix(float3(dot(_7064, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _7064, float3(_325._m14)), float3(0.0)), float3(2.2000000476837158203125));
                    _16836 = _16061;
                    _16691 = _15938 + ((_7077 * _16034) * _6559);
                    _16690 = _15937 + (((_7077 * _6559) * _14450.xyz) * powr(fast::max(0.0, dot(fast::normalize(_6513 + _3306), _15868)), _15867.w));
                }
                _15945 = _15937;
                _15940 = _15938;
                _15939 = _4348;
            }
            else
            {
                _15945 = float3(0.0);
                _15940 = float3(0.0);
                _15939 = float3(0.0);
            }
            float3 _15954;
            float3 _15955;
            float3 _15956;
            if (_3897 > 0.0)
            {
                float3 _3935 = float3(_3897);
                bool _7129;
                if (_3321)
                {
                    _7129 = (_1000._m7 & 120) == 0;
                }
                else
                {
                    _7129 = _3321;
                }
                float3 _7132 = fast::normalize(_3301._m1);
                float3 _15942;
                _15942 = float3(0.0);
                float3 _16692;
                for (int _15941 = 0; _15941 < _325._m27; _15942 = _16692, _15941++)
                {
                    float _7145 = dot(_325._m29[_15941]._m0.xyz, _7132);
                    float _16012;
                    if (_7129)
                    {
                        _16012 = fast::max(0.0, _7145);
                    }
                    else
                    {
                        _16012 = abs(_7145);
                    }
                    if (_16012 <= 0.0)
                    {
                        _16692 = _15942;
                        continue;
                    }
                    float _16014;
                    if (_325._m29[_15941]._m5 > 0.0)
                    {
                        _16014 = mix(1.0, _1595.sample(_1595Smplr, (((_3301._m0.xy + (_325._m41.xy * (_325._m41.z - _3301._m0.z))) - _325._m40.xy) * _325._m40.zw), level(0.0)).x, _325._m29[_15941]._m5 * fast::clamp(1.0 - ((_3301._m0.z - _325._m41.z) * _325._m41.w), 0.0, 1.0));
                    }
                    else
                    {
                        _16014 = 1.0;
                    }
                    float _16027;
                    if (_16014 > 0.0)
                    {
                        float _16017;
                        do
                        {
                            int _7261 = _325._m29[_15941]._m3 - 1;
                            if (_7261 < 0)
                            {
                                _16017 = 1.0;
                                break;
                            }
                            float4 _7342 = _325._m29[_15941]._m7[_7261] * float4(_3301._m0 + (_7132 * _325._m29[_15941]._m2[_7261 / 4][spvSMod(_7261, 4)]), 1.0);
                            float _7345 = _7342.x * 0.5;
                            float _7346 = _7345 + 0.5;
                            float _7349 = _7342.y * 0.5;
                            float _7350 = 0.5 - _7349;
                            float _7352 = _7342.z;
                            float _7370 = fast::min(fast::min(_7346, _7350), fast::min(0.5 - _7345, _7349 + 0.5)) - ((float2(1.0) / float2(int3(_1710.get_width(), _1710.get_height(), _1710.get_array_size()).xy)).x * 2.0);
                            if ((isunordered(_7370, 0.0) || _7370 < 0.0))
                            {
                                _16017 = 1.0;
                                break;
                            }
                            float4 _7297 = float4(_7346, _7350, float(_325._m29[_15941]._m4 + _7261), _7352);
                            float _7299 = _1710.sample_compare(_1710Smplr, _7297.xy, uint(rint(_7297.z)), _7352);
                            float _16016;
                            if (_325._m29[_15941]._m6 > 0.0)
                            {
                                _16016 = mix(1.0, _7299, fast::clamp(_7370 / _325._m29[_15941]._m6, 0.0, 1.0));
                            }
                            else
                            {
                                _16016 = _7299;
                            }
                            _16017 = _16016;
                            break;
                        } while(false);
                        _16027 = _16014 * _16017;
                    }
                    else
                    {
                        _16027 = _16014;
                    }
                    float3 _7392 = (_325._m29[_15941]._m1.xyz * _325._m29[_15941]._m1.w) * _325._m13;
                    _16692 = _15942 + ((powr(fast::max(mix(float3(dot(_7392, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _7392, float3(_325._m14)), float3(0.0)), float3(2.2000000476837158203125)) * _16012) * _16027);
                }
                _15956 = mix(_15939, _3301._m9, _3935);
                _15955 = mix(_15940, _3301._m10 + _15942, _3935);
                _15954 = _15945 * (1.0 - _3897);
            }
            else
            {
                _15956 = _15939;
                _15955 = _15940;
                _15954 = _15945;
            }
            float4 _3456 = out.m_3295;
            float3 _7426 = powr(fast::max((powr(fast::max(_3456.xyz, float3(0.0)), float3(2.2000000476837158203125)) * ((_15956 * (1.0 - (in.m_3240 * _325._m16))) + _15955)) + _15954, float3(0.0)), float3(0.4545454680919647216796875));
            out.m_3295.x = _7426.x;
            out.m_3295.y = _7426.y;
            out.m_3295.z = _7426.z;
            float4 _3469 = out.m_3295;
            float _7434 = _325._m6.w * _325._m34;
            float3 _7508 = transpose(float3x3(_325._m2[0].xyz, _325._m2[1].xyz, _325._m2[2].xyz)) * _325._m2[3].xyz;
            float3 _7509 = -_7508;
            float _7461 = _7509.z;
            float _7465 = fast::min(_7461, _3301._m0.z);
            float _7469 = fast::max(_7461, _3301._m0.z);
            float _7472 = _7469 - _7465;
            float _16003;
            if (_7472 > 1.0)
            {
                _16003 = ((fast::min(_7469, _325._m35) - fast::min(_7465, _325._m35)) + (_325._m37 * (exp((-fast::max(fast::max(_7465, _325._m35) - _325._m35, 0.0)) / _325._m37) - exp((-fast::max(fast::max(_7469, _325._m35) - _325._m35, 0.0)) / _325._m37)))) / _7472;
            }
            else
            {
                _16003 = exp((-fast::max((0.5 * (_7465 + _7469)) - _325._m35, 0.0)) / _325._m37);
            }
            float3 _3482 = mix(_3469.xyz, _325._m6.xyz, float3(_7434 * smoothstep(_325._m7.x, fast::max(_325._m7.y, _325._m7.x + 1.0), _3311 * mix(_16003, 1.0, _325._m36))));
            out.m_3295.x = _3482.x;
            out.m_3295.y = _3482.y;
            out.m_3295.z = _3482.z;
            float _16008;
            do
            {
                if (_325._m6.w <= 0.0)
                {
                    _16008 = 0.0;
                    break;
                }
                float _16004;
                do
                {
                    if (_325._m28.y <= 0.0)
                    {
                        _16004 = 0.0;
                        break;
                    }
                    _16004 = smoothstep(_325._m28.x, fast::max(_325._m28.y, _325._m28.x + 1.0), distance(_7509, _3301._m0));
                    break;
                } while(false);
                float _16007;
                do
                {
                    if (_325._m7.w <= 0.0)
                    {
                        _16007 = 0.0;
                        break;
                    }
                    float _16006;
                    _16006 = 0.0;
                    for (int _16005 = 0; _16005 < 16; )
                    {
                        float2 _7676 = mix(_7509.xy, _3301._m0.xy, float2((float(_16005) + 0.5) * 0.0625));
                        float2 _7687 = fast::min(_7676 - _325._m8.xy, _325._m8.zw - _7676);
                        _16006 += (1.0 - smoothstep(0.0, _325._m7.w, fast::min(_7687.x, _7687.y)));
                        _16005++;
                        continue;
                    }
                    _16007 = 1.0 - exp(-(((_16006 * 0.375) * distance(_7509.xy, _3301._m0.xy)) / _325._m7.w));
                    break;
                } while(false);
                _16008 = _325._m6.w * fast::max(_16004, _16007);
                break;
            } while(false);
            if (_16008 > 0.0)
            {
                float4 _3498 = out.m_3295;
                float3 _7727 = fast::normalize(_3301._m0 + _7508);
                float4 _7761 = _898.sample(_898Smplr, float3(-_7727.x, _7727.yz));
                float _7784 = fast::max(dot(_7727, _325._m31.xyz), 0.0);
                float _7788 = 1.0 - abs(_7727.z);
                float _16010;
                do
                {
                    if (_325._m7.z <= 0.0)
                    {
                        _16010 = 0.0;
                        break;
                    }
                    float3 _7843 = fast::normalize(_7727);
                    float _7845 = _7843.z;
                    float _16009;
                    if (_7845 > 0.0)
                    {
                        _16009 = fast::clamp((fast::max(_325._m35 - _7461, 0.0) + (_325._m37 * exp((-fast::max(fast::max(_7461, _325._m35) - _325._m35, 0.0)) / _325._m37))) / (_7845 * _325._m7.y), 0.0, 1.0);
                    }
                    else
                    {
                        _16009 = 1.0;
                    }
                    _16010 = (_7434 * (1.0 - smoothstep(0.0, _325._m7.z, _7845))) * mix(_16009, 1.0, _325._m36);
                    break;
                } while(false);
                float3 _3506 = mix(_3498.xyz, mix((_7761.xyz * _325._m30.xyz) + (_325._m33.xyz * ((((((_7784 * _7784) * _7784) * _7784) * _7788) * _7788) + (0.5 * powr(_7784, 64.0)))), _325._m6.xyz, float3(fast::max(_16010, _325._m6.w * _325._m30.w))), float3(_16008));
                out.m_3295.x = _3506.x;
                out.m_3295.y = _3506.y;
                out.m_3295.z = _3506.z;
            }
        }
        else
        {
            float4 _15000;
            if ((_1000._m14 & 33554432) == 33554432)
            {
                float3 _7975 = transpose(float3x3(_325._m2[0].xyz, _325._m2[1].xyz, _325._m2[2].xyz)) * _325._m2[3].xyz;
                float3 _7976 = -_7975;
                float3 _7931 = fast::normalize(_3301._m0 + _7975);
                float3 _7936 = faceforward(fast::normalize(_3301._m1), _7931, _3301._m1);
                float _7941 = fast::clamp(1.0 + dot(_7936, _7931), 0.0, 1.0);
                float3 _7944 = reflect(_7931, _7936);
                float4 _7992 = _898.sample(_898Smplr, float3(-_7944.x, _7944.yz));
                float _8015 = fast::max(dot(_7944, _325._m31.xyz), 0.0);
                float _8019 = 1.0 - abs(_7944.z);
                float _14999;
                do
                {
                    if (_325._m7.z <= 0.0)
                    {
                        _14999 = 0.0;
                        break;
                    }
                    float3 _8074 = fast::normalize(_7944);
                    float _8076 = _8074.z;
                    float _14998;
                    if (_8076 > 0.0)
                    {
                        float _8080 = _7976.z;
                        _14998 = fast::clamp((fast::max(_325._m35 - _8080, 0.0) + (_325._m37 * exp((-fast::max(fast::max(_8080, _325._m35) - _325._m35, 0.0)) / _325._m37))) / (_8076 * _325._m7.y), 0.0, 1.0);
                    }
                    else
                    {
                        _14998 = 1.0;
                    }
                    _14999 = ((_325._m6.w * _325._m34) * (1.0 - smoothstep(0.0, _325._m7.z, _8076))) * mix(_14998, 1.0, _325._m36);
                    break;
                } while(false);
                float3 _8003 = mix((_7992.xyz * _325._m30.xyz) + (_325._m33.xyz * ((((((_8015 * _8015) * _8015) * _8015) * _8019) * _8019) + (0.5 * powr(_8015, 64.0)))), _325._m6.xyz, float3(fast::max(_14999, _325._m6.w * _325._m30.w)));
                _15000 = float4(_8003, mix(0.07999999821186065673828125, 1.0, (((_7941 * _7941) * _7941) * _7941) * _7941)) * _3301._m8;
            }
            else
            {
                float4 _14997;
                do
                {
                    if ((_1000._m14 & 2048) == 2048)
                    {
                        _14997 = mix(_1115.sample(_1115Smplr, _3301._m6), _1119.sample(_1119Smplr, _3301._m6), float4(_1000._m21));
                        break;
                    }
                    _14997 = _1115.sample(_1115Smplr, _3301._m6);
                    break;
                } while(false);
                _15000 = _14997 * _3301._m8;
            }
            float4 _15003;
            if (_325._m26 == 2)
            {
                float3 _15001;
                do
                {
                    int3 _8238 = clamp(int3(floor(((_3301._m0 - _325._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_325._m5._m3.xyz) - int3(1));
                    int _8265 = (((((_8238.z * int(_325._m5._m3.y)) + _8238.y) * int(_325._m5._m3.x)) + _8238.x) * 2) + 1;
                    if (_1328._m0[_8265] < 3)
                    {
                        _15001 = float3(0.0, 0.20000000298023223876953125, 1.0);
                        break;
                    }
                    else
                    {
                        if (_1328._m0[_8265] < 6)
                        {
                            _15001 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                            break;
                        }
                        else
                        {
                            if (_1328._m0[_8265] < 9)
                            {
                                _15001 = float3(1.0, 0.60000002384185791015625, 0.0);
                                break;
                            }
                        }
                    }
                    _15001 = float3(1.0, 0.100000001490116119384765625, 0.0);
                    break;
                } while(false);
                float3 _8187 = _15001 * (0.5 + dot(_15000.xyz, float3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625)));
                float4 _14703 = _15000;
                _14703.x = _8187.x;
                _14703.y = _8187.y;
                _14703.z = _8187.z;
                _15003 = _14703;
            }
            else
            {
                _15003 = _15000;
            }
            out.m_3295 = _15003;
            if ((_1000._m14 & 65536) == 65536)
            {
                float _8302 = fast::clamp((_3311 - _325._m17) * 0.0078125, 0.0, 1.0);
                float3 _15203;
                float3 _15204;
                float3 _15209;
                if (_8302 < 1.0)
                {
                    float4 _15131;
                    float3 _15132;
                    if ((_1000._m14 & 131072) == 131072)
                    {
                        _15132 = fast::normalize(_3301._m3);
                        _15131 = float4(_15003.xyz, powr(1.0 + _1000._m11, 4.0));
                    }
                    else
                    {
                        float3 _8434 = float3(_3301._m6, 1.0);
                        float3 _8445 = float3(_1000._m9, _1000._m9, 1.0);
                        float3 _8469 = float3(_3301._m6, 2.0);
                        float4 _8470 = _975.sample(_975Smplr, _8469.xy, uint(rint(_8469.z)));
                        float2 _8502;
                        _8502.x = _975.calculate_clamped_lod(_975Smplr, _3301._m6);
                        _8502.y = _975.calculate_unclamped_lod(_975Smplr, _3301._m6);
                        float _8524 = powr(1.0 + (_1000._m11 * _8470.w), 4.0);
                        _15132 = fast::normalize(float3x3(_3301._m4, _3301._m5, _3301._m3) * (((_975.sample(_975Smplr, _8434.xy, uint(rint(_8434.z))).xyz * 2.0) - float3(1.0)) * _8445));
                        _15131 = float4(_8470.xyz * _1000._m10, _8524 * fast::min(1.0 / (1.0 + (_8524 * ((1.0 / fast::clamp(length(((_975.sample(_975Smplr, _8434.xy, uint(rint(_8434.z)), level(0.0)).xyz * 2.0) - float3(1.0)) * _8445), 0.0, 1.0)) - 1.0))), 1.0 / (1.0 + (_8524 * ((1.0 / fast::clamp(length(((_975.sample(_975Smplr, _8434.xy, uint(rint(_8434.z)), level(fast::max(1.0, _8502.x))).xyz * 2.0) - float3(1.0)) * _8445), 0.0, 1.0)) - 1.0)))));
                    }
                    float3 _8576 = powr(fast::max(_15131.xyz, float3(0.0)), float3(2.2000000476837158203125));
                    float4 _14718;
                    _14718.x = _8576.x;
                    _14718.y = _8576.y;
                    _14718.z = _8576.z;
                    float _8584 = fract(sin(dot(_3301._m0, float3(12.98980045318603515625, 78.233001708984375, 45.16400146484375))) * 43758.546875) * 6.28318500518798828125;
                    float _8314 = sin(_8584);
                    float _8316 = cos(_8584);
                    float3 _8699 = fast::normalize(_3301._m1);
                    float _8720 = 0.5 * _8699.z;
                    float4 _8758 = _1417.sample(_1417Smplr, _3301._m7);
                    float4 _8765 = _1417.sample(_1417Smplr, _3301._m7);
                    float _8730 = fast::max(0.25, _8758.y) * (1.0 - (_8765.x * _325._m16));
                    float3 _15134;
                    _15134 = float3(0.0);
                    for (int _15133 = 0; _15133 < _325._m27; )
                    {
                        float3 _8818 = (_325._m29[_15133]._m1.xyz * _325._m29[_15133]._m1.w) * _325._m13;
                        _15134 += (powr(fast::max(mix(float3(dot(_8818, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _8818, float3(_325._m14)), float3(0.0)), float3(2.2000000476837158203125)) * fast::max(_325._m29[_15133]._m0.z, 0.0));
                        _15133++;
                        continue;
                    }
                    float3 _8753 = (powr(fast::max((powr(float3(2.0) + _898.sample(_898Smplr, _8699, level(6.0)).xyz, float3(2.0)) * float3(_325._m12)) * _8730, float3(0.0)), float3(2.2000000476837158203125)) * mix(0.5, 1.0, 0.5 + _8720)) + (((_15134 * float3(0.1500000059604644775390625, 0.1599999964237213134765625, 0.0900000035762786865234375)) * powr(fast::max(float3(_8730), float3(0.0)), float3(2.2000000476837158203125))) * (0.5 - _8720));
                    float3 _15146;
                    float3 _15149;
                    if (_325._m23 == 0)
                    {
                        int3 _8859 = clamp(int3(floor(((_3301._m0 - _325._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_325._m5._m3.xyz) - int3(1));
                        int _8880 = ((((_8859.z * int(_325._m5._m3.y)) + _8859.y) * int(_325._m5._m3.x)) + _8859.x) * 2;
                        int _8886 = _8880 + 1;
                        float3 _15147;
                        float3 _15150;
                        _15150 = float3(0.0);
                        _15147 = float3(0.0);
                        float3 _15768;
                        float3 _15769;
                        for (int _15135 = 0; _15135 < _1328._m0[_8886]; _15150 = _15769, _15147 = _15768, _15135++)
                        {
                            int _8629 = _1328._m0[_8880] + _15135;
                            do
                            {
                                float3 _8923 = _2792._m1[_1345._m0[_8629]]._m0.xyz - _3301._m0;
                                float _8932 = fast::clamp(1.0 - (length(_8923) / _2792._m1[_1345._m0[_8629]]._m0.w), 0.0, 1.0);
                                if (_8932 <= 0.0)
                                {
                                    _15769 = _15150;
                                    _15768 = _15147;
                                    break;
                                }
                                float3 _8946 = fast::normalize(_325._m2 * float4(_8923, 0.0)).xyz;
                                float _8961 = dot(_8946, _15132);
                                float _15616;
                                if ((((_1000._m7 & 112) != int(0u)) || ((_1000._m7 & 8) != int(0u))) || (_1000._m14 != 0))
                                {
                                    _15616 = abs(_8961);
                                }
                                else
                                {
                                    _15616 = fast::max(0.0, _8961);
                                }
                                if ((_8932 * _15616) <= 0.0)
                                {
                                    _15769 = _15150;
                                    _15768 = _15147;
                                    break;
                                }
                                float3 _9033 = (_2792._m1[_1345._m0[_8629]]._m1.xyz * _2792._m1[_1345._m0[_8629]]._m1.w) * _325._m13;
                                float3 _9046 = powr(fast::max(mix(float3(dot(_9033, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _9033, float3(_325._m14)) * _8932, float3(0.0)), float3(2.2000000476837158203125));
                                float _15674;
                                do
                                {
                                    if (_2792._m1[_1345._m0[_8629]]._m2.x < 0.0)
                                    {
                                        _15674 = 1.0;
                                        break;
                                    }
                                    float2 _9109 = float2(int2(_2140.get_width(), _2140.get_height()));
                                    float2 _9116 = _2792._m1[_1345._m0[_8629]]._m2 / _9109;
                                    float3 _9126 = _3301._m0 - _2792._m1[_1345._m0[_8629]]._m0.xyz;
                                    float _9138 = ((_2792._m1[_1345._m0[_8629]]._m0.w * 3.0) * (length(_9126) / _2792._m1[_1345._m0[_8629]]._m0.w)) * 0.004999999888241291046142578125;
                                    float3 _9160 = (_3301._m0 + ((_3301._m1 * _9138) * (1.0 - fast::max(dot(_3301._m1, fast::normalize(-_9126)), 0.0)))) - _2792._m1[_1345._m0[_8629]]._m0.xyz;
                                    float _9166 = length(_9160) / _2792._m1[_1345._m0[_8629]]._m0.w;
                                    float3 _9297 = abs(_9160);
                                    float _9299 = _9297.x;
                                    float _9301 = _9297.y;
                                    bool _9302 = _9299 >= _9301;
                                    bool _9310;
                                    if (_9302)
                                    {
                                        _9310 = _9299 >= _9297.z;
                                    }
                                    else
                                    {
                                        _9310 = _9302;
                                    }
                                    int _15619;
                                    if (_9310)
                                    {
                                        _15619 = (_9160.x > 0.0) ? 0 : 1;
                                    }
                                    else
                                    {
                                        bool _9336 = _9301 >= _9299;
                                        bool _9344;
                                        if (_9336)
                                        {
                                            _9344 = _9301 >= _9297.z;
                                        }
                                        else
                                        {
                                            _9344 = _9336;
                                        }
                                        int _15621;
                                        if (_9344)
                                        {
                                            _15621 = (_9160.y > 0.0) ? 2 : 3;
                                        }
                                        else
                                        {
                                            _15621 = (_9160.z > 0.0) ? 4 : 5;
                                        }
                                        _15619 = _15621;
                                    }
                                    float3 _15624;
                                    float3 _15629;
                                    if (_15619 == 0)
                                    {
                                        _15629 = float3(0.0, -1.0, 0.0);
                                        _15624 = float3(0.0, 0.0, -1.0);
                                    }
                                    else
                                    {
                                        float3 _15625;
                                        float3 _15630;
                                        if (_15619 == 1)
                                        {
                                            _15630 = float3(0.0, -1.0, 0.0);
                                            _15625 = float3(0.0, 0.0, 1.0);
                                        }
                                        else
                                        {
                                            float3 _15626;
                                            float3 _15631;
                                            if (_15619 == 2)
                                            {
                                                _15631 = float3(0.0, 0.0, 1.0);
                                                _15626 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                bool _9408 = _15619 == 3;
                                                float3 _15627;
                                                if (_9408)
                                                {
                                                    _15627 = float3(1.0, 0.0, 0.0);
                                                }
                                                else
                                                {
                                                    _15627 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_15619 == 4));
                                                }
                                                _15631 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_9408));
                                                _15626 = _15627;
                                            }
                                            _15630 = _15631;
                                            _15625 = _15626;
                                        }
                                        _15629 = _15630;
                                        _15624 = _15625;
                                    }
                                    float2 _9178 = float2(0.5) / _9109;
                                    float2 _9181 = _9116 + _9178;
                                    float2 _9187 = (_9116 + float2(0.03125)) - _9178;
                                    float _9194 = _8932 * fast::clamp(1.0 - (_3311 * 0.00048828125), 0.0, 1.0);
                                    int _15634;
                                    if (_9194 > 0.300000011920928955078125)
                                    {
                                        _15634 = 1;
                                    }
                                    else
                                    {
                                        _15634 = (_9194 > 0.100000001490116119384765625) ? 2 : 4;
                                    }
                                    int _9207 = max(1, (_325._m18 / _15634));
                                    float _15636;
                                    _15636 = 0.0;
                                    float _9281;
                                    for (int _15635 = 0; _15635 < _9207; _15636 = _9281, _15635++)
                                    {
                                        float3 _9253 = _9160 + (((_15624 * ((_8316 * _2407[_15635].x) - (_8314 * _2407[_15635].y))) - (_15629 * ((_8314 * _2407[_15635].x) + (_8316 * _2407[_15635].y)))) * _9138);
                                        float3 _9425 = abs(_9253);
                                        float _9427 = _9425.x;
                                        float _9429 = _9425.y;
                                        bool _9430 = _9427 >= _9429;
                                        bool _9438;
                                        if (_9430)
                                        {
                                            _9438 = _9427 >= _9425.z;
                                        }
                                        else
                                        {
                                            _9438 = _9430;
                                        }
                                        float _15637;
                                        float _15642;
                                        float _15647;
                                        int _15652;
                                        if (_9438)
                                        {
                                            bool _9444 = _9253.x > 0.0;
                                            float _15638;
                                            if (_9444)
                                            {
                                                _15638 = -_9253.z;
                                            }
                                            else
                                            {
                                                _15638 = _9253.z;
                                            }
                                            _15652 = _9444 ? 0 : 1;
                                            _15647 = _9427;
                                            _15642 = -_9253.y;
                                            _15637 = _15638;
                                        }
                                        else
                                        {
                                            bool _9464 = _9429 >= _9427;
                                            bool _9472;
                                            if (_9464)
                                            {
                                                _9472 = _9429 >= _9425.z;
                                            }
                                            else
                                            {
                                                _9472 = _9464;
                                            }
                                            float _15639;
                                            float _15644;
                                            float _15649;
                                            int _15654;
                                            if (_9472)
                                            {
                                                bool _9478 = _9253.y > 0.0;
                                                float _15645;
                                                if (_9478)
                                                {
                                                    _15645 = _9253.z;
                                                }
                                                else
                                                {
                                                    _15645 = -_9253.z;
                                                }
                                                _15654 = _9478 ? 2 : 3;
                                                _15649 = _9429;
                                                _15644 = _15645;
                                                _15639 = _9253.x;
                                            }
                                            else
                                            {
                                                bool _9496 = _9253.z > 0.0;
                                                float _15641;
                                                if (_9496)
                                                {
                                                    _15641 = _9253.x;
                                                }
                                                else
                                                {
                                                    _15641 = -_9253.x;
                                                }
                                                _15654 = _9496 ? 4 : 5;
                                                _15649 = _9425.z;
                                                _15644 = -_9253.y;
                                                _15639 = _15641;
                                            }
                                            _15652 = _15654;
                                            _15647 = _15649;
                                            _15642 = _15644;
                                            _15637 = _15639;
                                        }
                                        float2 _9521 = (float2(_15637, _15642) / float2(2.0 * _15647)) + float2(0.5);
                                        _9521.y = 1.0 - _9521.y;
                                        float3 _9277 = float3(fast::clamp(_9116 + (_9521 * float2(0.03125)), _9181, _9187), _9166);
                                        float _15657;
                                        do
                                        {
                                            if (_15652 == 0)
                                            {
                                                _15657 = _2140.sample_compare(_2140Smplr, _9277.xy, _9166);
                                                break;
                                            }
                                            else
                                            {
                                                if (_15652 == 1)
                                                {
                                                    _15657 = _2151.sample_compare(_2151Smplr, _9277.xy, _9166);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_15652 == 2)
                                                    {
                                                        _15657 = _2162.sample_compare(_2162Smplr, _9277.xy, _9166);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_15652 == 3)
                                                        {
                                                            _15657 = _2173.sample_compare(_2173Smplr, _9277.xy, _9166);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            if (_15652 == 4)
                                                            {
                                                                _15657 = _2184.sample_compare(_2184Smplr, _9277.xy, _9166);
                                                                break;
                                                            }
                                                            else
                                                            {
                                                                _15657 = _2191.sample_compare(_2191Smplr, _9277.xy, _9166);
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
                                        _9281 = _15636 + _15657;
                                    }
                                    _15674 = _15636 / float(_9207);
                                    break;
                                } while(false);
                                if (_15674 <= 0.0)
                                {
                                    _15769 = _15150;
                                    _15768 = _15147;
                                    break;
                                }
                                _15769 = _15150 + ((_9046 * _15616) * _15674);
                                _15768 = _15147 + (((_9046 * _15674) * _14718.xyz) * powr(fast::max(0.0, dot(fast::normalize(_8946 + _3306), _15132)), _15131.w));
                                break;
                            } while(false);
                        }
                        _15149 = _15150;
                        _15146 = _15147;
                    }
                    else
                    {
                        _15149 = float3(0.0);
                        _15146 = float3(0.0);
                    }
                    float3 _15145;
                    float3 _15148;
                    _15148 = _15149;
                    _15145 = _15146;
                    spvUnsafeArray<uint4, 4> _8597;
                    float3 _16512;
                    float3 _16513;
                    for (int _15136 = 0; _15136 < _2822._m0; _15148 = _16513, _15145 = _16512, _15136++)
                    {
                        _8597[0] = _2829._m0[0u];
                        _8597[1] = _2829._m0[1u];
                        _8597[2] = _2829._m0[2u];
                        _8597[3] = _2829._m0[3u];
                        if ((_8597[_15136 >> 7][(_15136 >> 5) & 3] & (1u << uint(_15136 & 31))) != 0u)
                        {
                            float3 _15588;
                            float3 _15589;
                            do
                            {
                                float3 _9647 = _2822._m1[_15136]._m0.xyz - _3301._m0;
                                float _9656 = fast::clamp(1.0 - (length(_9647) / _2822._m1[_15136]._m0.w), 0.0, 1.0);
                                if (_9656 <= 0.0)
                                {
                                    _15589 = _15148;
                                    _15588 = _15145;
                                    break;
                                }
                                float3 _9670 = fast::normalize(_325._m2 * float4(_9647, 0.0)).xyz;
                                float _9685 = dot(_9670, _15132);
                                float _15436;
                                if ((((_1000._m7 & 112) != int(0u)) || ((_1000._m7 & 8) != int(0u))) || (_1000._m14 != 0))
                                {
                                    _15436 = abs(_9685);
                                }
                                else
                                {
                                    _15436 = fast::max(0.0, _9685);
                                }
                                if ((_9656 * _15436) <= 0.0)
                                {
                                    _15589 = _15148;
                                    _15588 = _15145;
                                    break;
                                }
                                float3 _9757 = (_2822._m1[_15136]._m1.xyz * _2822._m1[_15136]._m1.w) * _325._m13;
                                float3 _9770 = powr(fast::max(mix(float3(dot(_9757, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _9757, float3(_325._m14)) * _9656, float3(0.0)), float3(2.2000000476837158203125));
                                float _15494;
                                do
                                {
                                    if (_2822._m1[_15136]._m2.x < 0.0)
                                    {
                                        _15494 = 1.0;
                                        break;
                                    }
                                    float2 _9833 = float2(int2(_2140.get_width(), _2140.get_height()));
                                    float2 _9840 = _2822._m1[_15136]._m2 / _9833;
                                    float3 _9850 = _3301._m0 - _2822._m1[_15136]._m0.xyz;
                                    float _9862 = ((_2822._m1[_15136]._m0.w * 3.0) * (length(_9850) / _2822._m1[_15136]._m0.w)) * 0.004999999888241291046142578125;
                                    float3 _9884 = (_3301._m0 + ((_3301._m1 * _9862) * (1.0 - fast::max(dot(_3301._m1, fast::normalize(-_9850)), 0.0)))) - _2822._m1[_15136]._m0.xyz;
                                    float _9890 = length(_9884) / _2822._m1[_15136]._m0.w;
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
                                    int _15439;
                                    if (_10034)
                                    {
                                        _15439 = (_9884.x > 0.0) ? 0 : 1;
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
                                        int _15441;
                                        if (_10068)
                                        {
                                            _15441 = (_9884.y > 0.0) ? 2 : 3;
                                        }
                                        else
                                        {
                                            _15441 = (_9884.z > 0.0) ? 4 : 5;
                                        }
                                        _15439 = _15441;
                                    }
                                    float3 _15444;
                                    float3 _15449;
                                    if (_15439 == 0)
                                    {
                                        _15449 = float3(0.0, -1.0, 0.0);
                                        _15444 = float3(0.0, 0.0, -1.0);
                                    }
                                    else
                                    {
                                        float3 _15445;
                                        float3 _15450;
                                        if (_15439 == 1)
                                        {
                                            _15450 = float3(0.0, -1.0, 0.0);
                                            _15445 = float3(0.0, 0.0, 1.0);
                                        }
                                        else
                                        {
                                            float3 _15446;
                                            float3 _15451;
                                            if (_15439 == 2)
                                            {
                                                _15451 = float3(0.0, 0.0, 1.0);
                                                _15446 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                bool _10132 = _15439 == 3;
                                                float3 _15447;
                                                if (_10132)
                                                {
                                                    _15447 = float3(1.0, 0.0, 0.0);
                                                }
                                                else
                                                {
                                                    _15447 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_15439 == 4));
                                                }
                                                _15451 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_10132));
                                                _15446 = _15447;
                                            }
                                            _15450 = _15451;
                                            _15445 = _15446;
                                        }
                                        _15449 = _15450;
                                        _15444 = _15445;
                                    }
                                    float2 _9902 = float2(0.5) / _9833;
                                    float2 _9905 = _9840 + _9902;
                                    float2 _9911 = (_9840 + float2(0.03125)) - _9902;
                                    float _9918 = _9656 * fast::clamp(1.0 - (_3311 * 0.00048828125), 0.0, 1.0);
                                    int _15454;
                                    if (_9918 > 0.300000011920928955078125)
                                    {
                                        _15454 = 1;
                                    }
                                    else
                                    {
                                        _15454 = (_9918 > 0.100000001490116119384765625) ? 2 : 4;
                                    }
                                    int _9931 = max(1, (_325._m18 / _15454));
                                    float _15456;
                                    _15456 = 0.0;
                                    float _10005;
                                    for (int _15455 = 0; _15455 < _9931; _15456 = _10005, _15455++)
                                    {
                                        float3 _9977 = _9884 + (((_15444 * ((_8316 * _2407[_15455].x) - (_8314 * _2407[_15455].y))) - (_15449 * ((_8314 * _2407[_15455].x) + (_8316 * _2407[_15455].y)))) * _9862);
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
                                        float _15457;
                                        float _15462;
                                        float _15467;
                                        int _15472;
                                        if (_10162)
                                        {
                                            bool _10168 = _9977.x > 0.0;
                                            float _15458;
                                            if (_10168)
                                            {
                                                _15458 = -_9977.z;
                                            }
                                            else
                                            {
                                                _15458 = _9977.z;
                                            }
                                            _15472 = _10168 ? 0 : 1;
                                            _15467 = _10151;
                                            _15462 = -_9977.y;
                                            _15457 = _15458;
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
                                            float _15459;
                                            float _15464;
                                            float _15469;
                                            int _15474;
                                            if (_10196)
                                            {
                                                bool _10202 = _9977.y > 0.0;
                                                float _15465;
                                                if (_10202)
                                                {
                                                    _15465 = _9977.z;
                                                }
                                                else
                                                {
                                                    _15465 = -_9977.z;
                                                }
                                                _15474 = _10202 ? 2 : 3;
                                                _15469 = _10153;
                                                _15464 = _15465;
                                                _15459 = _9977.x;
                                            }
                                            else
                                            {
                                                bool _10220 = _9977.z > 0.0;
                                                float _15461;
                                                if (_10220)
                                                {
                                                    _15461 = _9977.x;
                                                }
                                                else
                                                {
                                                    _15461 = -_9977.x;
                                                }
                                                _15474 = _10220 ? 4 : 5;
                                                _15469 = _10149.z;
                                                _15464 = -_9977.y;
                                                _15459 = _15461;
                                            }
                                            _15472 = _15474;
                                            _15467 = _15469;
                                            _15462 = _15464;
                                            _15457 = _15459;
                                        }
                                        float2 _10245 = (float2(_15457, _15462) / float2(2.0 * _15467)) + float2(0.5);
                                        _10245.y = 1.0 - _10245.y;
                                        float3 _10001 = float3(fast::clamp(_9840 + (_10245 * float2(0.03125)), _9905, _9911), _9890);
                                        float _15477;
                                        do
                                        {
                                            if (_15472 == 0)
                                            {
                                                _15477 = _2140.sample_compare(_2140Smplr, _10001.xy, _9890);
                                                break;
                                            }
                                            else
                                            {
                                                if (_15472 == 1)
                                                {
                                                    _15477 = _2151.sample_compare(_2151Smplr, _10001.xy, _9890);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_15472 == 2)
                                                    {
                                                        _15477 = _2162.sample_compare(_2162Smplr, _10001.xy, _9890);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_15472 == 3)
                                                        {
                                                            _15477 = _2173.sample_compare(_2173Smplr, _10001.xy, _9890);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            if (_15472 == 4)
                                                            {
                                                                _15477 = _2184.sample_compare(_2184Smplr, _10001.xy, _9890);
                                                                break;
                                                            }
                                                            else
                                                            {
                                                                _15477 = _2191.sample_compare(_2191Smplr, _10001.xy, _9890);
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
                                        _10005 = _15456 + _15477;
                                    }
                                    _15494 = _15456 / float(_9931);
                                    break;
                                } while(false);
                                if (_15494 <= 0.0)
                                {
                                    _15589 = _15148;
                                    _15588 = _15145;
                                    break;
                                }
                                _15589 = _15148 + ((_9770 * _15436) * _15494);
                                _15588 = _15145 + (((_9770 * _15494) * _14718.xyz) * powr(fast::max(0.0, dot(fast::normalize(_9670 + _3306), _15132)), _15131.w));
                                break;
                            } while(false);
                            _16513 = _15589;
                            _16512 = _15588;
                        }
                        else
                        {
                            _16513 = _15148;
                            _16512 = _15145;
                        }
                    }
                    float3 _15199;
                    do
                    {
                        float4 _10421 = _1402.sample(_1402Smplr, _3301._m7);
                        float3 _10429 = ((_10421.xyz * 2.0) - float3(1.0)) * _325._m15;
                        float _10347 = length(_10429);
                        if (_10347 == 0.0)
                        {
                            _15199 = _15148;
                            break;
                        }
                        float _10373 = _10347 * ((dot(_3301._m3, fast::normalize(float3x3(_325._m2[0].xyz, _325._m2[1].xyz, _325._m2[2].xyz) * _10429)) < (-0.25)) ? 0.25 : 1.0);
                        if (_10373 == 0.0)
                        {
                            _15199 = _15148;
                            break;
                        }
                        float3 _10389 = (_3301._m0 * 0.0500000007450580596923828125) + float3(float(_325._m11) * 0.0005000000237487256526947021484375);
                        float3 _10444 = floor(_10389);
                        float3 _10447 = _10389 - _10444;
                        float3 _10455 = (_10447 * _10447) * (float3(3.0) - (_10447 * 2.0));
                        float3 _10529 = fract(_10444 * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _10538 = _10529 + float3(dot(_10529, _10529.yxz + float3(19.1900005340576171875)));
                        float _10540 = _10538.x;
                        float _10542 = _10538.y;
                        float _10545 = _10538.z;
                        float3 _10572 = fract((_10444 + float3(1.0, 0.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _10581 = _10572 + float3(dot(_10572, _10572.yxz + float3(19.1900005340576171875)));
                        float _10583 = _10581.x;
                        float _10585 = _10581.y;
                        float _10588 = _10581.z;
                        float _10469 = _10455.x;
                        float3 _10615 = fract((_10444 + float3(0.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _10624 = _10615 + float3(dot(_10615, _10615.yxz + float3(19.1900005340576171875)));
                        float _10626 = _10624.x;
                        float _10628 = _10624.y;
                        float _10631 = _10624.z;
                        float3 _10658 = fract((_10444 + float3(1.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _10667 = _10658 + float3(dot(_10658, _10658.yxz + float3(19.1900005340576171875)));
                        float _10669 = _10667.x;
                        float _10671 = _10667.y;
                        float _10674 = _10667.z;
                        float _10487 = _10455.z;
                        float3 _10701 = fract((_10444 + float3(0.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _10710 = _10701 + float3(dot(_10701, _10701.yxz + float3(19.1900005340576171875)));
                        float _10712 = _10710.x;
                        float _10714 = _10710.y;
                        float _10717 = _10710.z;
                        float3 _10744 = fract((_10444 + float3(1.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _10753 = _10744 + float3(dot(_10744, _10744.yxz + float3(19.1900005340576171875)));
                        float _10755 = _10753.x;
                        float _10757 = _10753.y;
                        float _10760 = _10753.z;
                        float3 _10787 = fract((_10444 + float3(0.0, 1.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _10796 = _10787 + float3(dot(_10787, _10787.yxz + float3(19.1900005340576171875)));
                        float _10798 = _10796.x;
                        float _10800 = _10796.y;
                        float _10803 = _10796.z;
                        float3 _10830 = fract((_10444 + float3(1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _10839 = _10830 + float3(dot(_10830, _10830.yxz + float3(19.1900005340576171875)));
                        float _10841 = _10839.x;
                        float _10843 = _10839.y;
                        float _10846 = _10839.z;
                        float _10524 = mix(mix(mix(dot(_10447, float3(-1.0) + (fract(float3((_10540 + _10542) * _10545, (_10540 + _10545) * _10542, (_10542 + _10545) * _10540)) * 2.0)), dot(_10447 - float3(1.0, 0.0, 0.0), float3(-1.0) + (fract(float3((_10583 + _10585) * _10588, (_10583 + _10588) * _10585, (_10585 + _10588) * _10583)) * 2.0)), _10469), mix(dot(_10447 - float3(0.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_10626 + _10628) * _10631, (_10626 + _10631) * _10628, (_10628 + _10631) * _10626)) * 2.0)), dot(_10447 - float3(1.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_10669 + _10671) * _10674, (_10669 + _10674) * _10671, (_10671 + _10674) * _10669)) * 2.0)), _10469), _10487), mix(mix(dot(_10447 - float3(0.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_10712 + _10714) * _10717, (_10712 + _10717) * _10714, (_10714 + _10717) * _10712)) * 2.0)), dot(_10447 - float3(1.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_10755 + _10757) * _10760, (_10755 + _10760) * _10757, (_10757 + _10760) * _10755)) * 2.0)), _10469), mix(dot(_10447 - float3(0.0, 1.0, 1.0), float3(-1.0) + (fract(float3((_10798 + _10800) * _10803, (_10798 + _10803) * _10800, (_10800 + _10803) * _10798)) * 2.0)), dot(_10447 - float3(1.0), float3(-1.0) + (fract(float3((_10841 + _10843) * _10846, (_10841 + _10846) * _10843, (_10843 + _10846) * _10841)) * 2.0)), _10469), _10487), _10455.y);
                        _15199 = _15148 + fast::max(float3(0.0), ((_8753 + _15148) * _10373) * fast::clamp(powr(1.019999980926513671875 - abs(_10524), 5.0), 0.0, 1.0));
                        break;
                    } while(false);
                    bool _10891 = (_1000._m7 & 112) != int(0u);
                    bool _10895 = (_1000._m7 & 8) != int(0u);
                    bool _10898 = _1000._m14 != 0;
                    float3 _15201;
                    float3 _15202;
                    _15202 = _15199;
                    _15201 = _15145;
                    float3 _16526;
                    float3 _16527;
                    float _16672;
                    float _15349;
                    for (int _15200 = 0; _15200 < _325._m27; _15349 = _16672, _15202 = _16527, _15201 = _16526, _15200++)
                    {
                        float3 _10918 = fast::normalize(_325._m2 * float4(_325._m29[_15200]._m0.xyz, 0.0)).xyz;
                        float _10922 = dot(_10918, _15132);
                        float _15317;
                        if ((_10891 || _10895) || _10898)
                        {
                            _15317 = abs(_10922);
                        }
                        else
                        {
                            _15317 = fast::max(0.0, _10922);
                        }
                        if (_15317 <= 0.0)
                        {
                            _16672 = _15349;
                            _16527 = _15202;
                            _16526 = _15201;
                            continue;
                        }
                        float _15365;
                        if (_325._m29[_15200]._m5 > 0.0)
                        {
                            float _11037 = mix(1.0, _1595.sample(_1595Smplr, (((_3301._m0.xy + (_325._m41.xy * (_325._m41.z - _3301._m0.z))) - _325._m40.xy) * _325._m40.zw), level(0.0)).x, _325._m29[_15200]._m5 * fast::clamp(1.0 - ((_3301._m0.z - _325._m41.z) * _325._m41.w), 0.0, 1.0));
                            if (_11037 <= 0.0)
                            {
                                _16672 = _15349;
                                _16527 = _15202;
                                _16526 = _15201;
                                continue;
                            }
                            _15365 = _11037;
                        }
                        else
                        {
                            _15365 = 1.0;
                        }
                        float _15344;
                        do
                        {
                            if (_325._m29[_15200]._m3 == 0)
                            {
                                _15344 = 1.0;
                                break;
                            }
                            float2 _11089 = float2(1.0) / float2(int3(_1710.get_width(), _1710.get_height(), _1710.get_array_size()).xy);
                            bool _15336;
                            float _15345;
                            int _15320 = 0;
                            for (;;)
                            {
                                if (_15320 < _325._m29[_15200]._m3)
                                {
                                    int _11172 = _15320 / 4;
                                    int _11174 = spvSMod(_15320, 4);
                                    float4 _11190 = _325._m29[_15200]._m7[_15320] * float4(_3301._m0 + (_8699 * _325._m29[_15200]._m2[_11172][_11174]), 1.0);
                                    float _11193 = _11190.x * 0.5;
                                    float _11194 = _11193 + 0.5;
                                    float _11197 = _11190.y * 0.5;
                                    float _11198 = 0.5 - _11197;
                                    float _11200 = _11190.z;
                                    float3 _11201 = float3(_11194, _11198, _11200);
                                    float _11217 = _11089.x * 2.0;
                                    float _11218 = fast::min(fast::min(_11194, _11198), fast::min(0.5 - _11193, _11197 + 0.5)) - _11217;
                                    if ((isunordered(_11218, 0.0) || _11218 < 0.0))
                                    {
                                        _15320++;
                                        continue;
                                    }
                                    float _11266 = float(_325._m29[_15200]._m4 + _15320);
                                    int _15321;
                                    float _15322;
                                    _15322 = 0.0;
                                    _15321 = -1;
                                    float _15343;
                                    for (; _15321 <= 1; _15322 = _15343, _15321++)
                                    {
                                        _15343 = _15322;
                                        for (int _15341 = -1; _15341 <= 1; )
                                        {
                                            float4 _11293 = float4(_11201.xy + (float2(float(_15321), float(_15341)) * _11089), _11266, _11200);
                                            _15343 += _1710.sample_compare(_1710Smplr, _11293.xy, uint(rint(_11293.z)), _11200);
                                            _15341++;
                                            continue;
                                        }
                                    }
                                    float _11307 = _15322 * 0.111111111938953399658203125;
                                    int _11238 = _15320 + 1;
                                    bool _11244 = _325._m29[_15200]._m6 > 0.0;
                                    float _15323;
                                    if ((_11238 == _325._m29[_15200]._m3) && _11244)
                                    {
                                        _15323 = mix(1.0, _11307, fast::clamp(_11218 / _325._m29[_15200]._m6, 0.0, 1.0));
                                    }
                                    else
                                    {
                                        _15323 = _11307;
                                    }
                                    float _11114 = _11218 * 10.0;
                                    bool _11116 = _11114 < 1.0;
                                    bool _11123;
                                    if (_11116)
                                    {
                                        _11123 = _11238 < _325._m29[_15200]._m3;
                                    }
                                    else
                                    {
                                        _11123 = _11116;
                                    }
                                    float _15333;
                                    if (_11123)
                                    {
                                        float4 _11332 = _325._m29[_15200]._m7[_11238] * float4(_3301._m0 + (_8699 * _325._m29[_15200]._m2[_11238 / 4][spvSMod(_11238, 4)]), 1.0);
                                        float _11335 = _11332.x * 0.5;
                                        float _11336 = _11335 + 0.5;
                                        float _11339 = _11332.y * 0.5;
                                        float _11340 = 0.5 - _11339;
                                        float _11342 = _11332.z;
                                        float3 _11343 = float3(_11336, _11340, _11342);
                                        float _11360 = fast::min(fast::min(_11336, _11340), fast::min(0.5 - _11335, _11339 + 0.5)) - _11217;
                                        float _15334;
                                        if (_11360 >= 0.0)
                                        {
                                            float _11408 = float(_325._m29[_15200]._m4 + _11238);
                                            int _15328;
                                            float _15329;
                                            _15329 = 0.0;
                                            _15328 = -1;
                                            float _15340;
                                            for (; _15328 <= 1; _15329 = _15340, _15328++)
                                            {
                                                _15340 = _15329;
                                                for (int _15338 = -1; _15338 <= 1; )
                                                {
                                                    float4 _11435 = float4(_11343.xy + (float2(float(_15328), float(_15338)) * _11089), _11408, _11342);
                                                    _15340 += _1710.sample_compare(_1710Smplr, _11435.xy, uint(rint(_11435.z)), _11342);
                                                    _15338++;
                                                    continue;
                                                }
                                            }
                                            float _11449 = _15329 * 0.111111111938953399658203125;
                                            float _15330;
                                            if (((_15320 + 2) == _325._m29[_15200]._m3) && _11244)
                                            {
                                                _15330 = mix(1.0, _11449, fast::clamp(_11360 / _325._m29[_15200]._m6, 0.0, 1.0));
                                            }
                                            else
                                            {
                                                _15330 = _11449;
                                            }
                                            _15334 = mix(_15330, _15323, _11114);
                                        }
                                        else
                                        {
                                            float _15335;
                                            if (_11244)
                                            {
                                                _15335 = mix(1.0, _15323, _11114);
                                            }
                                            else
                                            {
                                                _15335 = _15323;
                                            }
                                            _15334 = _15335;
                                        }
                                        _15333 = _15334;
                                    }
                                    else
                                    {
                                        _15333 = _15323;
                                    }
                                    _15345 = _15333;
                                    _15336 = true;
                                    break;
                                }
                                else
                                {
                                    _15345 = _15349;
                                    _15336 = false;
                                    break;
                                }
                            }
                            if (_15336)
                            {
                                _15344 = _15345;
                                break;
                            }
                            _15344 = 1.0;
                            break;
                        } while(false);
                        float _10964 = _15365 * _15344;
                        if (_10964 <= 0.0)
                        {
                            _16672 = _15344;
                            _16527 = _15202;
                            _16526 = _15201;
                            continue;
                        }
                        float3 _11469 = (_325._m29[_15200]._m1.xyz * _325._m29[_15200]._m1.w) * _325._m13;
                        float3 _11482 = powr(fast::max(mix(float3(dot(_11469, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _11469, float3(_325._m14)), float3(0.0)), float3(2.2000000476837158203125));
                        _16672 = _15344;
                        _16527 = _15202 + ((_11482 * _15317) * _10964);
                        _16526 = _15201 + (((_11482 * _10964) * _14718.xyz) * powr(fast::max(0.0, dot(fast::normalize(_10918 + _3306), _15132)), _15131.w));
                    }
                    _15209 = _15201;
                    _15204 = _15202;
                    _15203 = _8753;
                }
                else
                {
                    _15209 = float3(0.0);
                    _15204 = float3(0.0);
                    _15203 = float3(0.0);
                }
                float3 _15218;
                float3 _15219;
                float3 _15220;
                if (_8302 > 0.0)
                {
                    float3 _8340 = float3(_8302);
                    bool _11534;
                    if (_3321)
                    {
                        _11534 = (_1000._m7 & 120) == 0;
                    }
                    else
                    {
                        _11534 = _3321;
                    }
                    float3 _11537 = fast::normalize(_3301._m1);
                    float3 _15206;
                    _15206 = float3(0.0);
                    float3 _16528;
                    for (int _15205 = 0; _15205 < _325._m27; _15206 = _16528, _15205++)
                    {
                        float _11550 = dot(_325._m29[_15205]._m0.xyz, _11537);
                        float _15295;
                        if (_11534)
                        {
                            _15295 = fast::max(0.0, _11550);
                        }
                        else
                        {
                            _15295 = abs(_11550);
                        }
                        if (_15295 <= 0.0)
                        {
                            _16528 = _15206;
                            continue;
                        }
                        float _15297;
                        if (_325._m29[_15205]._m5 > 0.0)
                        {
                            _15297 = mix(1.0, _1595.sample(_1595Smplr, (((_3301._m0.xy + (_325._m41.xy * (_325._m41.z - _3301._m0.z))) - _325._m40.xy) * _325._m40.zw), level(0.0)).x, _325._m29[_15205]._m5 * fast::clamp(1.0 - ((_3301._m0.z - _325._m41.z) * _325._m41.w), 0.0, 1.0));
                        }
                        else
                        {
                            _15297 = 1.0;
                        }
                        float _15310;
                        if (_15297 > 0.0)
                        {
                            float _15300;
                            do
                            {
                                int _11666 = _325._m29[_15205]._m3 - 1;
                                if (_11666 < 0)
                                {
                                    _15300 = 1.0;
                                    break;
                                }
                                float4 _11747 = _325._m29[_15205]._m7[_11666] * float4(_3301._m0 + (_11537 * _325._m29[_15205]._m2[_11666 / 4][spvSMod(_11666, 4)]), 1.0);
                                float _11750 = _11747.x * 0.5;
                                float _11751 = _11750 + 0.5;
                                float _11754 = _11747.y * 0.5;
                                float _11755 = 0.5 - _11754;
                                float _11757 = _11747.z;
                                float _11775 = fast::min(fast::min(_11751, _11755), fast::min(0.5 - _11750, _11754 + 0.5)) - ((float2(1.0) / float2(int3(_1710.get_width(), _1710.get_height(), _1710.get_array_size()).xy)).x * 2.0);
                                if ((isunordered(_11775, 0.0) || _11775 < 0.0))
                                {
                                    _15300 = 1.0;
                                    break;
                                }
                                float4 _11702 = float4(_11751, _11755, float(_325._m29[_15205]._m4 + _11666), _11757);
                                float _11704 = _1710.sample_compare(_1710Smplr, _11702.xy, uint(rint(_11702.z)), _11757);
                                float _15299;
                                if (_325._m29[_15205]._m6 > 0.0)
                                {
                                    _15299 = mix(1.0, _11704, fast::clamp(_11775 / _325._m29[_15205]._m6, 0.0, 1.0));
                                }
                                else
                                {
                                    _15299 = _11704;
                                }
                                _15300 = _15299;
                                break;
                            } while(false);
                            _15310 = _15297 * _15300;
                        }
                        else
                        {
                            _15310 = _15297;
                        }
                        float3 _11797 = (_325._m29[_15205]._m1.xyz * _325._m29[_15205]._m1.w) * _325._m13;
                        _16528 = _15206 + ((powr(fast::max(mix(float3(dot(_11797, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _11797, float3(_325._m14)), float3(0.0)), float3(2.2000000476837158203125)) * _15295) * _15310);
                    }
                    _15220 = mix(_15203, _3301._m9, _8340);
                    _15219 = mix(_15204, _3301._m10 + _15206, _8340);
                    _15218 = _15209 * (1.0 - _8302);
                }
                else
                {
                    _15220 = _15203;
                    _15219 = _15204;
                    _15218 = _15209;
                }
                float4 _3592 = out.m_3295;
                float3 _11831 = powr(fast::max((powr(fast::max(_3592.xyz, float3(0.0)), float3(2.2000000476837158203125)) * mix(float3(1.0), (_15220 * (1.0 - (in.m_3240 * _325._m16))) + _15219, float3(_1000._m19))) + (_15218 * _1000._m19), float3(0.0)), float3(0.4545454680919647216796875));
                out.m_3295.x = _11831.x;
                out.m_3295.y = _11831.y;
                out.m_3295.z = _11831.z;
            }
            if ((_1000._m14 & 262144) == 262144)
            {
                float4 _3618 = out.m_3295;
                float3 _3620 = _3618.xyz + (_15003.xyz * _1000._m20);
                out.m_3295.x = _3620.x;
                out.m_3295.y = _3620.y;
                out.m_3295.z = _3620.z;
            }
            float4 _3628 = out.m_3295;
            float4 _15293;
            do
            {
                float _11964 = _325._m6.w * _325._m34;
                float3 _12038 = transpose(float3x3(_325._m2[0].xyz, _325._m2[1].xyz, _325._m2[2].xyz)) * _325._m2[3].xyz;
                float3 _12039 = -_12038;
                float _11991 = _12039.z;
                float _11995 = fast::min(_11991, _3301._m0.z);
                float _11999 = fast::max(_11991, _3301._m0.z);
                float _12002 = _11999 - _11995;
                float _15270;
                if (_12002 > 1.0)
                {
                    _15270 = ((fast::min(_11999, _325._m35) - fast::min(_11995, _325._m35)) + (_325._m37 * (exp((-fast::max(fast::max(_11995, _325._m35) - _325._m35, 0.0)) / _325._m37) - exp((-fast::max(fast::max(_11999, _325._m35) - _325._m35, 0.0)) / _325._m37)))) / _12002;
                }
                else
                {
                    _15270 = exp((-fast::max((0.5 * (_11995 + _11999)) - _325._m35, 0.0)) / _325._m37);
                }
                float _11978 = _11964 * smoothstep(_325._m7.x, fast::max(_325._m7.y, _325._m7.x + 1.0), _3311 * mix(_15270, 1.0, _325._m36));
                float _15275;
                do
                {
                    if (_325._m6.w <= 0.0)
                    {
                        _15275 = 0.0;
                        break;
                    }
                    float _15271;
                    do
                    {
                        if (_325._m28.y <= 0.0)
                        {
                            _15271 = 0.0;
                            break;
                        }
                        _15271 = smoothstep(_325._m28.x, fast::max(_325._m28.y, _325._m28.x + 1.0), distance(_12039, _3301._m0));
                        break;
                    } while(false);
                    float _15274;
                    do
                    {
                        if (_325._m7.w <= 0.0)
                        {
                            _15274 = 0.0;
                            break;
                        }
                        float _15273;
                        _15273 = 0.0;
                        for (int _15272 = 0; _15272 < 16; )
                        {
                            float2 _12206 = mix(_12039.xy, _3301._m0.xy, float2((float(_15272) + 0.5) * 0.0625));
                            float2 _12217 = fast::min(_12206 - _325._m8.xy, _325._m8.zw - _12206);
                            _15273 += (1.0 - smoothstep(0.0, _325._m7.w, fast::min(_12217.x, _12217.y)));
                            _15272++;
                            continue;
                        }
                        _15274 = 1.0 - exp(-(((_15273 * 0.375) * distance(_12039.xy, _3301._m0.xy)) / _325._m7.w));
                        break;
                    } while(false);
                    _15275 = _325._m6.w * fast::max(_15271, _15274);
                    break;
                } while(false);
                float _15282;
                if ((_1000._m14 & 16777216) == 16777216)
                {
                    _15282 = 1.0 - smoothstep(_1000._m24, _1000._m25, _3311);
                }
                else
                {
                    _15282 = 1.0;
                }
                if ((_1000._m14 & 67108864) == 67108864)
                {
                    float3 _11873 = mix(_3628.xyz, _325._m6.xyz, float3(_11978));
                    float4 _14954;
                    _14954.x = _11873.x;
                    _14954.y = _11873.y;
                    _14954.z = _11873.z;
                    float3 _12257 = fast::normalize(_3301._m0 + _12038);
                    float4 _12291 = _898.sample(_898Smplr, float3(-_12257.x, _12257.yz));
                    float _12314 = fast::max(dot(_12257, _325._m31.xyz), 0.0);
                    float _12318 = 1.0 - abs(_12257.z);
                    float _15288;
                    do
                    {
                        if (_325._m7.z <= 0.0)
                        {
                            _15288 = 0.0;
                            break;
                        }
                        float3 _12373 = fast::normalize(_12257);
                        float _12375 = _12373.z;
                        float _15287;
                        if (_12375 > 0.0)
                        {
                            _15287 = fast::clamp((fast::max(_325._m35 - _11991, 0.0) + (_325._m37 * exp((-fast::max(fast::max(_11991, _325._m35) - _325._m35, 0.0)) / _325._m37))) / (_12375 * _325._m7.y), 0.0, 1.0);
                        }
                        else
                        {
                            _15287 = 1.0;
                        }
                        _15288 = (_11964 * (1.0 - smoothstep(0.0, _325._m7.z, _12375))) * mix(_15287, 1.0, _325._m36);
                        break;
                    } while(false);
                    _15293 = float4(mix(_14954.xyz, mix((_12291.xyz * _325._m30.xyz) + (_325._m33.xyz * ((((((_12314 * _12314) * _12314) * _12314) * _12318) * _12318) + (0.5 * powr(_12314, 64.0)))), _325._m6.xyz, float3(fast::max(_15288, _325._m6.w * _325._m30.w))), float3(_15275)), _3628.w * _15282);
                    break;
                }
                float4 _15294;
                if (_1000._m26 < 0.0)
                {
                    if (_15282 < 0.5)
                    {
                        discard_fragment();
                    }
                    float3 _11914 = mix(_3628.xyz, _325._m6.xyz, float3(_11978));
                    float4 _14976 = _3628;
                    _14976.x = _11914.x;
                    _14976.y = _11914.y;
                    _14976.z = _11914.z;
                    float3 _12458 = fast::normalize(_3301._m0 + _12038);
                    float4 _12492 = _898.sample(_898Smplr, float3(-_12458.x, _12458.yz));
                    float _12515 = fast::max(dot(_12458, _325._m31.xyz), 0.0);
                    float _12519 = 1.0 - abs(_12458.z);
                    float _15284;
                    do
                    {
                        if (_325._m7.z <= 0.0)
                        {
                            _15284 = 0.0;
                            break;
                        }
                        float3 _12574 = fast::normalize(_12458);
                        float _12576 = _12574.z;
                        float _15283;
                        if (_12576 > 0.0)
                        {
                            _15283 = fast::clamp((fast::max(_325._m35 - _11991, 0.0) + (_325._m37 * exp((-fast::max(fast::max(_11991, _325._m35) - _325._m35, 0.0)) / _325._m37))) / (_12576 * _325._m7.y), 0.0, 1.0);
                        }
                        else
                        {
                            _15283 = 1.0;
                        }
                        _15284 = (_11964 * (1.0 - smoothstep(0.0, _325._m7.z, _12576))) * mix(_15283, 1.0, _325._m36);
                        break;
                    } while(false);
                    float3 _11927 = mix(_14976.xyz, mix((_12492.xyz * _325._m30.xyz) + (_325._m33.xyz * ((((((_12515 * _12515) * _12515) * _12515) * _12519) * _12519) + (0.5 * powr(_12515, 64.0)))), _325._m6.xyz, float3(fast::max(_15284, _325._m6.w * _325._m30.w))), float3(_15275));
                    float4 _14989 = _14976;
                    _14989.x = _11927.x;
                    _14989.y = _11927.y;
                    _14989.z = _11927.z;
                    _15294 = _14989;
                }
                else
                {
                    _15294 = mix(float4(_1000._m26, _1000._m26, _1000._m26, _1000._m27), _3628, float4(((1.0 - _11978) * (1.0 - _15275)) * _15282));
                }
                _15293 = _15294;
                break;
            } while(false);
            out.m_3295 = _15293;
        }
        if (_325._m26 == 1)
        {
            float3 _16011;
            do
            {
                int3 _12703 = clamp(int3(floor(((_3301._m0 - _325._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_325._m5._m3.xyz) - int3(1));
                int _12730 = (((((_12703.z * int(_325._m5._m3.y)) + _12703.y) * int(_325._m5._m3.x)) + _12703.x) * 2) + 1;
                if (_1328._m0[_12730] < 3)
                {
                    _16011 = float3(0.0, 0.20000000298023223876953125, 1.0);
                    break;
                }
                else
                {
                    if (_1328._m0[_12730] < 6)
                    {
                        _16011 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                        break;
                    }
                    else
                    {
                        if (_1328._m0[_12730] < 9)
                        {
                            _16011 = float3(1.0, 0.60000002384185791015625, 0.0);
                            break;
                        }
                    }
                }
                _16011 = float3(1.0, 0.100000001490116119384765625, 0.0);
                break;
            } while(false);
            out.m_3295.x = _16011.x;
            out.m_3295.y = _16011.y;
            out.m_3295.z = _16011.z;
        }
        break;
    } while(false);
    return out;
}


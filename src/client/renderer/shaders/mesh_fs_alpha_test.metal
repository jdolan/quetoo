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

struct _249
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

struct _308
{
    float4 _m0;
    float4 _m1;
    float4 _m2;
    float4 _m3;
};

struct _313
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

struct _315
{
    int4 _m0;
    float4x4 _m1;
    float4x4 _m2;
    float4x4 _m3;
    float4x4 _m4;
    _308 _m5;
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
    _313 _m29[2];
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

struct _989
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
    float4 _m31[3];
};

struct _1317
{
    int _m0[1];
};

struct _1334
{
    int _m0[1];
};

struct _2703
{
    float4 _m0;
    float4 _m1;
    float2 _m2;
};

struct _2705
{
    int _m0;
    _2703 _m1[1];
};

struct _2735
{
    int _m0;
    _2703 _m1[1];
};

struct _2742
{
    uint4 _m0[4];
    float _m1;
};

constant float _14214 = {};
constant float3 _14223 = {};
constant float4 _14248 = {};
constant float4 _15857 = {};

constant spvUnsafeArray<float2, 16> _2322 = spvUnsafeArray<float2, 16>({ float2(0.2770744860172271728515625, 0.69514548778533935546875), float2(-0.59327852725982666015625, -0.1203283965587615966796875), float2(0.449474990367889404296875, 0.246909797191619873046875), float2(-0.1460638940334320068359375, -0.5679666996002197265625), float2(0.64004981517791748046875, -0.407194793224334716796875), float2(-0.3631913959980010986328125, 0.79357779026031494140625), float2(0.124885700643062591552734375, -0.897523820400238037109375), float2(-0.7720317840576171875, 0.443845808506011962890625), float2(0.88518059253692626953125, 0.1653372943401336669921875), float2(-0.52380120754241943359375, -0.726029574871063232421875), float2(0.3642682135105133056640625, 0.596805393695831298828125), float2(-0.833170115947723388671875, -0.33283460140228271484375), float2(0.552725970745086669921875, -0.698580920696258544921875), float2(-0.24071229994297027587890625, 0.3153156936168670654296875), float2(0.72694051265716552734375, -0.14306400716304779052734375), float2(-0.64446747303009033203125, 0.64446747303009033203125) });

struct main0_out
{
    float4 m_3122 [[color(0)]];
    float m_3078 [[color(1)]];
};

struct main0_in
{
    float3 m_3128_m0 [[user(locn0)]];
    float3 m_3128_m1 [[user(locn1)]];
    float3 m_3128_m2 [[user(locn2)]];
    float3 m_3128_m3 [[user(locn3)]];
    float3 m_3128_m4 [[user(locn4)]];
    float3 m_3128_m5 [[user(locn5)]];
    float2 m_3128_m6 [[user(locn6)]];
    float3 m_3128_m7 [[user(locn7)]];
    float4 m_3128_m8 [[user(locn8)]];
    float3 m_3128_m9 [[user(locn9)]];
    float3 m_3128_m10 [[user(locn10)]];
    float m_3128_m11 [[user(locn11)]];
    float m_3067 [[user(locn13)]];
};

fragment main0_out main0(main0_in in [[stage_in]], constant _315& _317 [[buffer(0)]], constant _2742& _2744 [[buffer(1)]], constant _989& _991 [[buffer(2)]], const device _2705& _2707 [[buffer(3)]], const device _2735& _2737 [[buffer(4)]], const device _1317& _1319 [[buffer(5)]], const device _1334& _1336 [[buffer(6)]], texture2d_array<float> _967 [[texture(0)]], depth2d<float> _2055 [[texture(1)]], depth2d<float> _2066 [[texture(2)]], depth2d<float> _2077 [[texture(3)]], depth2d<float> _2088 [[texture(4)]], depth2d<float> _2099 [[texture(5)]], depth2d<float> _2106 [[texture(6)]], texture3d<float> _1393 [[texture(7)]], texture3d<float> _1408 [[texture(8)]], texturecube<float> _890 [[texture(9)]], texture2d<float> _1106 [[texture(10)]], texture2d<float> _1110 [[texture(11)]], depth2d_array<float> _1701 [[texture(12)]], texture2d<float> _1586 [[texture(13)]], sampler _967Smplr [[sampler(0)]], sampler _2055Smplr [[sampler(1)]], sampler _2066Smplr [[sampler(2)]], sampler _2077Smplr [[sampler(3)]], sampler _2088Smplr [[sampler(4)]], sampler _2099Smplr [[sampler(5)]], sampler _2106Smplr [[sampler(6)]], sampler _1393Smplr [[sampler(7)]], sampler _1408Smplr [[sampler(8)]], sampler _890Smplr [[sampler(9)]], sampler _1106Smplr [[sampler(10)]], sampler _1110Smplr [[sampler(11)]], sampler _1701Smplr [[sampler(12)]], sampler _1586Smplr [[sampler(13)]], float4 gl_FragCoord [[position]])
{
    main0_out out = {};
    _249 _3128 = {};
    _3128._m0 = in.m_3128_m0;
    _3128._m1 = in.m_3128_m1;
    _3128._m2 = in.m_3128_m2;
    _3128._m3 = in.m_3128_m3;
    _3128._m4 = in.m_3128_m4;
    _3128._m5 = in.m_3128_m5;
    _3128._m6 = in.m_3128_m6;
    _3128._m7 = in.m_3128_m7;
    _3128._m8 = in.m_3128_m8;
    _3128._m9 = in.m_3128_m9;
    _3128._m10 = in.m_3128_m10;
    _3128._m11 = in.m_3128_m11;
    do
    {
        out.m_3078 = gl_FragCoord.z;
        bool _3085 = _2744._m1 > 0.0;
        bool _3095;
        if (_3085)
        {
            _3095 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy, float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) < _2744._m1;
        }
        else
        {
            _3095 = _3085;
        }
        if (_3095)
        {
            discard_fragment();
        }
        bool _3101 = _2744._m1 < 0.0;
        bool _3112;
        if (_3101)
        {
            _3112 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy, float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) >= (1.0 + _2744._m1);
        }
        else
        {
            _3112 = _3101;
        }
        if (_3112)
        {
            discard_fragment();
        }
        if (_317._m25 != 0)
        {
            out.m_3122 = float4(1.0);
            break;
        }
        float3 _3133 = fast::normalize(-_3128._m2);
        float _3138 = length(_3128._m2);
        if (_991._m14 == 0)
        {
            float3 _3574 = float3(_3128._m6, 0.0);
            float4 _3575 = _967.sample(_967Smplr, _3574.xy, uint(rint(_3574.z)));
            if ((_991._m7 & 1024) == 1024)
            {
                if (_3575.w < _991._m8)
                {
                    discard_fragment();
                }
            }
            float4 _14940;
            do
            {
                if (int3(_967.get_width(), _967.get_height(), _967.get_array_size()).z < 4)
                {
                    _14940 = float4(0.0);
                    break;
                }
                float3 _3592 = float3(_3128._m6, 3.0);
                _14940 = _967.sample(_967Smplr, _3592.xy, uint(rint(_3592.z)));
                break;
            } while(false);
            float3 _3183 = _3575.xyz * (1.0 - _14940.w);
            _3575.x = _3183.x;
            _3575.y = _3183.y;
            _3575.z = _3183.z;
            float3 _3202 = _3575.xyz + ((_991._m31[0] * _14940.x).xyz * _14940.w);
            float4 _13630 = _3575;
            _13630.x = _3202.x;
            _13630.y = _3202.y;
            _13630.z = _3202.z;
            float3 _3221 = _13630.xyz + ((_991._m31[1] * _14940.y).xyz * _14940.w);
            float4 _13638 = _13630;
            _13638.x = _3221.x;
            _13638.y = _3221.y;
            _13638.z = _3221.z;
            float3 _3240 = _13638.xyz + ((_991._m31[2] * _14940.z).xyz * _14940.w);
            float4 _13646 = _13638;
            _13646.x = _3240.x;
            _13646.y = _3240.y;
            _13646.z = _3240.z;
            float4 _14945;
            if (_317._m26 == 2)
            {
                float3 _14943;
                do
                {
                    int3 _3655 = clamp(int3(floor(((_3128._m0 - _317._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_317._m5._m3.xyz) - int3(1));
                    int _3682 = (((((_3655.z * int(_317._m5._m3.y)) + _3655.y) * int(_317._m5._m3.x)) + _3655.x) * 2) + 1;
                    if (_1319._m0[_3682] < 3)
                    {
                        _14943 = float3(0.0, 0.20000000298023223876953125, 1.0);
                        break;
                    }
                    else
                    {
                        if (_1319._m0[_3682] < 6)
                        {
                            _14943 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                            break;
                        }
                        else
                        {
                            if (_1319._m0[_3682] < 9)
                            {
                                _14943 = float3(1.0, 0.60000002384185791015625, 0.0);
                                break;
                            }
                        }
                    }
                    _14943 = float3(1.0, 0.100000001490116119384765625, 0.0);
                    break;
                } while(false);
                float3 _3604 = _14943 * (0.5 + dot(_13646.xyz, float3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625)));
                float4 _13655 = _13646;
                _13655.x = _3604.x;
                _13655.y = _3604.y;
                _13655.z = _3604.z;
                _14945 = _13655;
            }
            else
            {
                _14945 = _13646;
            }
            out.m_3122 = _14945 * _3128._m8;
            float _3718 = fast::clamp((_3138 - _317._m17) * 0.0078125, 0.0, 1.0);
            bool _3723 = _3718 < 1.0;
            float4 _15017;
            float3 _15018;
            if ((_317._m27 > 0) || _3723)
            {
                float4 _15011;
                float3 _15012;
                if ((_991._m14 & 131072) == 131072)
                {
                    _15012 = fast::normalize(_3128._m3);
                    _15011 = float4(_14945.xyz, powr(1.0 + _991._m11, 4.0));
                }
                else
                {
                    float3 _3855 = float3(_3128._m6, 1.0);
                    float3 _3866 = float3(_991._m9, _991._m9, 1.0);
                    float3 _3890 = float3(_3128._m6, 2.0);
                    float4 _3891 = _967.sample(_967Smplr, _3890.xy, uint(rint(_3890.z)));
                    float2 _3923;
                    _3923.x = _967.calculate_clamped_lod(_967Smplr, _3128._m6);
                    _3923.y = _967.calculate_unclamped_lod(_967Smplr, _3128._m6);
                    float _3945 = powr(1.0 + (_991._m11 * _3891.w), 4.0);
                    _15012 = fast::normalize(float3x3(_3128._m4, _3128._m5, _3128._m3) * (((_967.sample(_967Smplr, _3855.xy, uint(rint(_3855.z))).xyz * 2.0) - float3(1.0)) * _3866));
                    _15011 = float4(_3891.xyz * _991._m10, _3945 * fast::min(1.0 / (1.0 + (_3945 * ((1.0 / fast::clamp(length(((_967.sample(_967Smplr, _3855.xy, uint(rint(_3855.z)), level(0.0)).xyz * 2.0) - float3(1.0)) * _3866), 0.0, 1.0)) - 1.0))), 1.0 / (1.0 + (_3945 * ((1.0 / fast::clamp(length(((_967.sample(_967Smplr, _3855.xy, uint(rint(_3855.z)), level(fast::max(1.0, _3923.x))).xyz * 2.0) - float3(1.0)) * _3866), 0.0, 1.0)) - 1.0)))));
                }
                float3 _3997 = powr(fast::max(_15011.xyz, float3(0.0)), float3(2.2000000476837158203125));
                float4 _13670 = _15011;
                _13670.x = _3997.x;
                _13670.y = _3997.y;
                _13670.z = _3997.z;
                _15018 = _15012;
                _15017 = _13670;
            }
            else
            {
                _15018 = _14223;
                _15017 = _14248;
            }
            float3 _15098;
            float3 _15099;
            float3 _15100;
            if (_3723)
            {
                float _4005 = fract(sin(dot(_3128._m0, float3(12.98980045318603515625, 78.233001708984375, 45.16400146484375))) * 43758.546875) * 6.28318500518798828125;
                float _3738 = sin(_4005);
                float _3740 = cos(_4005);
                float3 _4120 = fast::normalize(_3128._m1);
                float _4141 = 0.5 * _4120.z;
                float4 _4179 = _1408.sample(_1408Smplr, _3128._m7);
                float4 _4186 = _1408.sample(_1408Smplr, _3128._m7);
                float _4151 = fast::max(0.25, _4179.y) * (1.0 - (_4186.x * _317._m16));
                float3 _15029;
                _15029 = float3(0.0);
                for (int _15028 = 0; _15028 < _317._m27; )
                {
                    float3 _4239 = (_317._m29[_15028]._m1.xyz * _317._m29[_15028]._m1.w) * _317._m13;
                    _15029 += (powr(fast::max(mix(float3(dot(_4239, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _4239, float3(_317._m14)), float3(0.0)), float3(2.2000000476837158203125)) * fast::max(_317._m29[_15028]._m0.z, 0.0));
                    _15028++;
                    continue;
                }
                float3 _4174 = (powr(fast::max((powr(float3(2.0) + _890.sample(_890Smplr, _4120, level(6.0)).xyz, float3(2.0)) * float3(_317._m12)) * _4151, float3(0.0)), float3(2.2000000476837158203125)) * mix(0.5, 1.0, 0.5 + _4141)) + (((_15029 * float3(0.1500000059604644775390625, 0.1599999964237213134765625, 0.0900000035762786865234375)) * powr(fast::max(float3(_4151), float3(0.0)), float3(2.2000000476837158203125))) * (0.5 - _4141));
                float3 _15041;
                float3 _15044;
                if (_317._m23 == 0)
                {
                    int3 _4280 = clamp(int3(floor(((_3128._m0 - _317._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_317._m5._m3.xyz) - int3(1));
                    int _4301 = ((((_4280.z * int(_317._m5._m3.y)) + _4280.y) * int(_317._m5._m3.x)) + _4280.x) * 2;
                    int _4307 = _4301 + 1;
                    float3 _15042;
                    float3 _15045;
                    _15045 = float3(0.0);
                    _15042 = float3(0.0);
                    float3 _15575;
                    float3 _15576;
                    for (int _15030 = 0; _15030 < _1319._m0[_4307]; _15045 = _15576, _15042 = _15575, _15030++)
                    {
                        int _4050 = _1319._m0[_4301] + _15030;
                        do
                        {
                            float3 _4344 = _2707._m1[_1336._m0[_4050]]._m0.xyz - _3128._m0;
                            float _4353 = fast::clamp(1.0 - (length(_4344) / _2707._m1[_1336._m0[_4050]]._m0.w), 0.0, 1.0);
                            if (_4353 <= 0.0)
                            {
                                _15576 = _15045;
                                _15575 = _15042;
                                break;
                            }
                            float3 _4367 = fast::normalize(_317._m2 * float4(_4344, 0.0)).xyz;
                            float _4382 = dot(_4367, _15018);
                            float _15423;
                            if ((((_991._m7 & 112) != int(0u)) || ((_991._m7 & 8) != int(0u))) || (_991._m14 != 0))
                            {
                                _15423 = abs(_4382);
                            }
                            else
                            {
                                _15423 = fast::max(0.0, _4382);
                            }
                            if ((_4353 * _15423) <= 0.0)
                            {
                                _15576 = _15045;
                                _15575 = _15042;
                                break;
                            }
                            float3 _4454 = (_2707._m1[_1336._m0[_4050]]._m1.xyz * _2707._m1[_1336._m0[_4050]]._m1.w) * _317._m13;
                            float3 _4467 = powr(fast::max(mix(float3(dot(_4454, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _4454, float3(_317._m14)) * _4353, float3(0.0)), float3(2.2000000476837158203125));
                            float _15481;
                            do
                            {
                                if (_2707._m1[_1336._m0[_4050]]._m2.x < 0.0)
                                {
                                    _15481 = 1.0;
                                    break;
                                }
                                float2 _4530 = float2(int2(_2055.get_width(), _2055.get_height()));
                                float2 _4537 = _2707._m1[_1336._m0[_4050]]._m2 / _4530;
                                float3 _4547 = _3128._m0 - _2707._m1[_1336._m0[_4050]]._m0.xyz;
                                float _4559 = ((_2707._m1[_1336._m0[_4050]]._m0.w * 3.0) * (length(_4547) / _2707._m1[_1336._m0[_4050]]._m0.w)) * 0.004999999888241291046142578125;
                                float3 _4581 = (_3128._m0 + ((_3128._m1 * _4559) * (1.0 - fast::max(dot(_3128._m1, fast::normalize(-_4547)), 0.0)))) - _2707._m1[_1336._m0[_4050]]._m0.xyz;
                                float _4587 = length(_4581) / _2707._m1[_1336._m0[_4050]]._m0.w;
                                float3 _4718 = abs(_4581);
                                float _4720 = _4718.x;
                                float _4722 = _4718.y;
                                bool _4723 = _4720 >= _4722;
                                bool _4731;
                                if (_4723)
                                {
                                    _4731 = _4720 >= _4718.z;
                                }
                                else
                                {
                                    _4731 = _4723;
                                }
                                int _15426;
                                if (_4731)
                                {
                                    _15426 = (_4581.x > 0.0) ? 0 : 1;
                                }
                                else
                                {
                                    bool _4757 = _4722 >= _4720;
                                    bool _4765;
                                    if (_4757)
                                    {
                                        _4765 = _4722 >= _4718.z;
                                    }
                                    else
                                    {
                                        _4765 = _4757;
                                    }
                                    int _15428;
                                    if (_4765)
                                    {
                                        _15428 = (_4581.y > 0.0) ? 2 : 3;
                                    }
                                    else
                                    {
                                        _15428 = (_4581.z > 0.0) ? 4 : 5;
                                    }
                                    _15426 = _15428;
                                }
                                float3 _15431;
                                float3 _15436;
                                if (_15426 == 0)
                                {
                                    _15436 = float3(0.0, -1.0, 0.0);
                                    _15431 = float3(0.0, 0.0, -1.0);
                                }
                                else
                                {
                                    float3 _15432;
                                    float3 _15437;
                                    if (_15426 == 1)
                                    {
                                        _15437 = float3(0.0, -1.0, 0.0);
                                        _15432 = float3(0.0, 0.0, 1.0);
                                    }
                                    else
                                    {
                                        float3 _15433;
                                        float3 _15438;
                                        if (_15426 == 2)
                                        {
                                            _15438 = float3(0.0, 0.0, 1.0);
                                            _15433 = float3(1.0, 0.0, 0.0);
                                        }
                                        else
                                        {
                                            bool _4829 = _15426 == 3;
                                            float3 _15434;
                                            if (_4829)
                                            {
                                                _15434 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                _15434 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_15426 == 4));
                                            }
                                            _15438 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_4829));
                                            _15433 = _15434;
                                        }
                                        _15437 = _15438;
                                        _15432 = _15433;
                                    }
                                    _15436 = _15437;
                                    _15431 = _15432;
                                }
                                float2 _4599 = float2(0.5) / _4530;
                                float2 _4602 = _4537 + _4599;
                                float2 _4608 = (_4537 + float2(0.03125)) - _4599;
                                float _4615 = _4353 * fast::clamp(1.0 - (_3138 * 0.00048828125), 0.0, 1.0);
                                int _15441;
                                if (_4615 > 0.300000011920928955078125)
                                {
                                    _15441 = 1;
                                }
                                else
                                {
                                    _15441 = (_4615 > 0.100000001490116119384765625) ? 2 : 4;
                                }
                                int _4628 = max(1, (_317._m18 / _15441));
                                float _15443;
                                _15443 = 0.0;
                                float _4702;
                                for (int _15442 = 0; _15442 < _4628; _15443 = _4702, _15442++)
                                {
                                    float3 _4674 = _4581 + (((_15431 * ((_3740 * _2322[_15442].x) - (_3738 * _2322[_15442].y))) - (_15436 * ((_3738 * _2322[_15442].x) + (_3740 * _2322[_15442].y)))) * _4559);
                                    float3 _4846 = abs(_4674);
                                    float _4848 = _4846.x;
                                    float _4850 = _4846.y;
                                    bool _4851 = _4848 >= _4850;
                                    bool _4859;
                                    if (_4851)
                                    {
                                        _4859 = _4848 >= _4846.z;
                                    }
                                    else
                                    {
                                        _4859 = _4851;
                                    }
                                    float _15444;
                                    float _15449;
                                    float _15454;
                                    int _15459;
                                    if (_4859)
                                    {
                                        bool _4865 = _4674.x > 0.0;
                                        float _15445;
                                        if (_4865)
                                        {
                                            _15445 = -_4674.z;
                                        }
                                        else
                                        {
                                            _15445 = _4674.z;
                                        }
                                        _15459 = _4865 ? 0 : 1;
                                        _15454 = _4848;
                                        _15449 = -_4674.y;
                                        _15444 = _15445;
                                    }
                                    else
                                    {
                                        bool _4885 = _4850 >= _4848;
                                        bool _4893;
                                        if (_4885)
                                        {
                                            _4893 = _4850 >= _4846.z;
                                        }
                                        else
                                        {
                                            _4893 = _4885;
                                        }
                                        float _15446;
                                        float _15451;
                                        float _15456;
                                        int _15461;
                                        if (_4893)
                                        {
                                            bool _4899 = _4674.y > 0.0;
                                            float _15452;
                                            if (_4899)
                                            {
                                                _15452 = _4674.z;
                                            }
                                            else
                                            {
                                                _15452 = -_4674.z;
                                            }
                                            _15461 = _4899 ? 2 : 3;
                                            _15456 = _4850;
                                            _15451 = _15452;
                                            _15446 = _4674.x;
                                        }
                                        else
                                        {
                                            bool _4917 = _4674.z > 0.0;
                                            float _15448;
                                            if (_4917)
                                            {
                                                _15448 = _4674.x;
                                            }
                                            else
                                            {
                                                _15448 = -_4674.x;
                                            }
                                            _15461 = _4917 ? 4 : 5;
                                            _15456 = _4846.z;
                                            _15451 = -_4674.y;
                                            _15446 = _15448;
                                        }
                                        _15459 = _15461;
                                        _15454 = _15456;
                                        _15449 = _15451;
                                        _15444 = _15446;
                                    }
                                    float2 _4942 = (float2(_15444, _15449) / float2(2.0 * _15454)) + float2(0.5);
                                    _4942.y = 1.0 - _4942.y;
                                    float3 _4698 = float3(fast::clamp(_4537 + (_4942 * float2(0.03125)), _4602, _4608), _4587);
                                    float _15464;
                                    do
                                    {
                                        if (_15459 == 0)
                                        {
                                            _15464 = _2055.sample_compare(_2055Smplr, _4698.xy, _4587);
                                            break;
                                        }
                                        else
                                        {
                                            if (_15459 == 1)
                                            {
                                                _15464 = _2066.sample_compare(_2066Smplr, _4698.xy, _4587);
                                                break;
                                            }
                                            else
                                            {
                                                if (_15459 == 2)
                                                {
                                                    _15464 = _2077.sample_compare(_2077Smplr, _4698.xy, _4587);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_15459 == 3)
                                                    {
                                                        _15464 = _2088.sample_compare(_2088Smplr, _4698.xy, _4587);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_15459 == 4)
                                                        {
                                                            _15464 = _2099.sample_compare(_2099Smplr, _4698.xy, _4587);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            _15464 = _2106.sample_compare(_2106Smplr, _4698.xy, _4587);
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
                                    _4702 = _15443 + _15464;
                                }
                                _15481 = _15443 / float(_4628);
                                break;
                            } while(false);
                            if (_15481 <= 0.0)
                            {
                                _15576 = _15045;
                                _15575 = _15042;
                                break;
                            }
                            _15576 = _15045 + ((_4467 * _15423) * _15481);
                            _15575 = _15042 + (((_4467 * _15481) * _15017.xyz) * powr(fast::max(0.0, dot(fast::normalize(_4367 + _3133), _15018)), _15017.w));
                            break;
                        } while(false);
                    }
                    _15044 = _15045;
                    _15041 = _15042;
                }
                else
                {
                    _15044 = float3(0.0);
                    _15041 = float3(0.0);
                }
                float3 _15040;
                float3 _15043;
                _15043 = _15044;
                _15040 = _15041;
                spvUnsafeArray<uint4, 4> _4018;
                float3 _15677;
                float3 _15678;
                for (int _15031 = 0; _15031 < _2737._m0; _15043 = _15678, _15040 = _15677, _15031++)
                {
                    _4018[0] = _2744._m0[0u];
                    _4018[1] = _2744._m0[1u];
                    _4018[2] = _2744._m0[2u];
                    _4018[3] = _2744._m0[3u];
                    if ((_4018[_15031 >> 7][(_15031 >> 5) & 3] & (1u << uint(_15031 & 31))) != 0u)
                    {
                        float3 _15395;
                        float3 _15396;
                        do
                        {
                            float3 _5068 = _2737._m1[_15031]._m0.xyz - _3128._m0;
                            float _5077 = fast::clamp(1.0 - (length(_5068) / _2737._m1[_15031]._m0.w), 0.0, 1.0);
                            if (_5077 <= 0.0)
                            {
                                _15396 = _15043;
                                _15395 = _15040;
                                break;
                            }
                            float3 _5091 = fast::normalize(_317._m2 * float4(_5068, 0.0)).xyz;
                            float _5106 = dot(_5091, _15018);
                            float _15243;
                            if ((((_991._m7 & 112) != int(0u)) || ((_991._m7 & 8) != int(0u))) || (_991._m14 != 0))
                            {
                                _15243 = abs(_5106);
                            }
                            else
                            {
                                _15243 = fast::max(0.0, _5106);
                            }
                            if ((_5077 * _15243) <= 0.0)
                            {
                                _15396 = _15043;
                                _15395 = _15040;
                                break;
                            }
                            float3 _5178 = (_2737._m1[_15031]._m1.xyz * _2737._m1[_15031]._m1.w) * _317._m13;
                            float3 _5191 = powr(fast::max(mix(float3(dot(_5178, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _5178, float3(_317._m14)) * _5077, float3(0.0)), float3(2.2000000476837158203125));
                            float _15301;
                            do
                            {
                                if (_2737._m1[_15031]._m2.x < 0.0)
                                {
                                    _15301 = 1.0;
                                    break;
                                }
                                float2 _5254 = float2(int2(_2055.get_width(), _2055.get_height()));
                                float2 _5261 = _2737._m1[_15031]._m2 / _5254;
                                float3 _5271 = _3128._m0 - _2737._m1[_15031]._m0.xyz;
                                float _5283 = ((_2737._m1[_15031]._m0.w * 3.0) * (length(_5271) / _2737._m1[_15031]._m0.w)) * 0.004999999888241291046142578125;
                                float3 _5305 = (_3128._m0 + ((_3128._m1 * _5283) * (1.0 - fast::max(dot(_3128._m1, fast::normalize(-_5271)), 0.0)))) - _2737._m1[_15031]._m0.xyz;
                                float _5311 = length(_5305) / _2737._m1[_15031]._m0.w;
                                float3 _5442 = abs(_5305);
                                float _5444 = _5442.x;
                                float _5446 = _5442.y;
                                bool _5447 = _5444 >= _5446;
                                bool _5455;
                                if (_5447)
                                {
                                    _5455 = _5444 >= _5442.z;
                                }
                                else
                                {
                                    _5455 = _5447;
                                }
                                int _15246;
                                if (_5455)
                                {
                                    _15246 = (_5305.x > 0.0) ? 0 : 1;
                                }
                                else
                                {
                                    bool _5481 = _5446 >= _5444;
                                    bool _5489;
                                    if (_5481)
                                    {
                                        _5489 = _5446 >= _5442.z;
                                    }
                                    else
                                    {
                                        _5489 = _5481;
                                    }
                                    int _15248;
                                    if (_5489)
                                    {
                                        _15248 = (_5305.y > 0.0) ? 2 : 3;
                                    }
                                    else
                                    {
                                        _15248 = (_5305.z > 0.0) ? 4 : 5;
                                    }
                                    _15246 = _15248;
                                }
                                float3 _15251;
                                float3 _15256;
                                if (_15246 == 0)
                                {
                                    _15256 = float3(0.0, -1.0, 0.0);
                                    _15251 = float3(0.0, 0.0, -1.0);
                                }
                                else
                                {
                                    float3 _15252;
                                    float3 _15257;
                                    if (_15246 == 1)
                                    {
                                        _15257 = float3(0.0, -1.0, 0.0);
                                        _15252 = float3(0.0, 0.0, 1.0);
                                    }
                                    else
                                    {
                                        float3 _15253;
                                        float3 _15258;
                                        if (_15246 == 2)
                                        {
                                            _15258 = float3(0.0, 0.0, 1.0);
                                            _15253 = float3(1.0, 0.0, 0.0);
                                        }
                                        else
                                        {
                                            bool _5553 = _15246 == 3;
                                            float3 _15254;
                                            if (_5553)
                                            {
                                                _15254 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                _15254 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_15246 == 4));
                                            }
                                            _15258 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_5553));
                                            _15253 = _15254;
                                        }
                                        _15257 = _15258;
                                        _15252 = _15253;
                                    }
                                    _15256 = _15257;
                                    _15251 = _15252;
                                }
                                float2 _5323 = float2(0.5) / _5254;
                                float2 _5326 = _5261 + _5323;
                                float2 _5332 = (_5261 + float2(0.03125)) - _5323;
                                float _5339 = _5077 * fast::clamp(1.0 - (_3138 * 0.00048828125), 0.0, 1.0);
                                int _15261;
                                if (_5339 > 0.300000011920928955078125)
                                {
                                    _15261 = 1;
                                }
                                else
                                {
                                    _15261 = (_5339 > 0.100000001490116119384765625) ? 2 : 4;
                                }
                                int _5352 = max(1, (_317._m18 / _15261));
                                float _15263;
                                _15263 = 0.0;
                                float _5426;
                                for (int _15262 = 0; _15262 < _5352; _15263 = _5426, _15262++)
                                {
                                    float3 _5398 = _5305 + (((_15251 * ((_3740 * _2322[_15262].x) - (_3738 * _2322[_15262].y))) - (_15256 * ((_3738 * _2322[_15262].x) + (_3740 * _2322[_15262].y)))) * _5283);
                                    float3 _5570 = abs(_5398);
                                    float _5572 = _5570.x;
                                    float _5574 = _5570.y;
                                    bool _5575 = _5572 >= _5574;
                                    bool _5583;
                                    if (_5575)
                                    {
                                        _5583 = _5572 >= _5570.z;
                                    }
                                    else
                                    {
                                        _5583 = _5575;
                                    }
                                    float _15264;
                                    float _15269;
                                    float _15274;
                                    int _15279;
                                    if (_5583)
                                    {
                                        bool _5589 = _5398.x > 0.0;
                                        float _15265;
                                        if (_5589)
                                        {
                                            _15265 = -_5398.z;
                                        }
                                        else
                                        {
                                            _15265 = _5398.z;
                                        }
                                        _15279 = _5589 ? 0 : 1;
                                        _15274 = _5572;
                                        _15269 = -_5398.y;
                                        _15264 = _15265;
                                    }
                                    else
                                    {
                                        bool _5609 = _5574 >= _5572;
                                        bool _5617;
                                        if (_5609)
                                        {
                                            _5617 = _5574 >= _5570.z;
                                        }
                                        else
                                        {
                                            _5617 = _5609;
                                        }
                                        float _15266;
                                        float _15271;
                                        float _15276;
                                        int _15281;
                                        if (_5617)
                                        {
                                            bool _5623 = _5398.y > 0.0;
                                            float _15272;
                                            if (_5623)
                                            {
                                                _15272 = _5398.z;
                                            }
                                            else
                                            {
                                                _15272 = -_5398.z;
                                            }
                                            _15281 = _5623 ? 2 : 3;
                                            _15276 = _5574;
                                            _15271 = _15272;
                                            _15266 = _5398.x;
                                        }
                                        else
                                        {
                                            bool _5641 = _5398.z > 0.0;
                                            float _15268;
                                            if (_5641)
                                            {
                                                _15268 = _5398.x;
                                            }
                                            else
                                            {
                                                _15268 = -_5398.x;
                                            }
                                            _15281 = _5641 ? 4 : 5;
                                            _15276 = _5570.z;
                                            _15271 = -_5398.y;
                                            _15266 = _15268;
                                        }
                                        _15279 = _15281;
                                        _15274 = _15276;
                                        _15269 = _15271;
                                        _15264 = _15266;
                                    }
                                    float2 _5666 = (float2(_15264, _15269) / float2(2.0 * _15274)) + float2(0.5);
                                    _5666.y = 1.0 - _5666.y;
                                    float3 _5422 = float3(fast::clamp(_5261 + (_5666 * float2(0.03125)), _5326, _5332), _5311);
                                    float _15284;
                                    do
                                    {
                                        if (_15279 == 0)
                                        {
                                            _15284 = _2055.sample_compare(_2055Smplr, _5422.xy, _5311);
                                            break;
                                        }
                                        else
                                        {
                                            if (_15279 == 1)
                                            {
                                                _15284 = _2066.sample_compare(_2066Smplr, _5422.xy, _5311);
                                                break;
                                            }
                                            else
                                            {
                                                if (_15279 == 2)
                                                {
                                                    _15284 = _2077.sample_compare(_2077Smplr, _5422.xy, _5311);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_15279 == 3)
                                                    {
                                                        _15284 = _2088.sample_compare(_2088Smplr, _5422.xy, _5311);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_15279 == 4)
                                                        {
                                                            _15284 = _2099.sample_compare(_2099Smplr, _5422.xy, _5311);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            _15284 = _2106.sample_compare(_2106Smplr, _5422.xy, _5311);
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
                                    _5426 = _15263 + _15284;
                                }
                                _15301 = _15263 / float(_5352);
                                break;
                            } while(false);
                            if (_15301 <= 0.0)
                            {
                                _15396 = _15043;
                                _15395 = _15040;
                                break;
                            }
                            _15396 = _15043 + ((_5191 * _15243) * _15301);
                            _15395 = _15040 + (((_5191 * _15301) * _15017.xyz) * powr(fast::max(0.0, dot(fast::normalize(_5091 + _3133), _15018)), _15017.w));
                            break;
                        } while(false);
                        _15678 = _15396;
                        _15677 = _15395;
                    }
                    else
                    {
                        _15678 = _15043;
                        _15677 = _15040;
                    }
                }
                float3 _15094;
                do
                {
                    float4 _5842 = _1393.sample(_1393Smplr, _3128._m7);
                    float3 _5850 = ((_5842.xyz * 2.0) - float3(1.0)) * _317._m15;
                    float _5768 = length(_5850);
                    if (_5768 == 0.0)
                    {
                        _15094 = _15043;
                        break;
                    }
                    float _5794 = _5768 * ((dot(_3128._m3, fast::normalize(float3x3(_317._m2[0].xyz, _317._m2[1].xyz, _317._m2[2].xyz) * _5850)) < (-0.25)) ? 0.25 : 1.0);
                    if (_5794 == 0.0)
                    {
                        _15094 = _15043;
                        break;
                    }
                    float3 _5810 = (_3128._m0 * 0.0500000007450580596923828125) + float3(float(_317._m11) * 0.0005000000237487256526947021484375);
                    float3 _5865 = floor(_5810);
                    float3 _5868 = _5810 - _5865;
                    float3 _5876 = (_5868 * _5868) * (float3(3.0) - (_5868 * 2.0));
                    float3 _5950 = fract(_5865 * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _5959 = _5950 + float3(dot(_5950, _5950.yxz + float3(19.1900005340576171875)));
                    float _5961 = _5959.x;
                    float _5963 = _5959.y;
                    float _5966 = _5959.z;
                    float3 _5993 = fract((_5865 + float3(1.0, 0.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6002 = _5993 + float3(dot(_5993, _5993.yxz + float3(19.1900005340576171875)));
                    float _6004 = _6002.x;
                    float _6006 = _6002.y;
                    float _6009 = _6002.z;
                    float _5890 = _5876.x;
                    float3 _6036 = fract((_5865 + float3(0.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6045 = _6036 + float3(dot(_6036, _6036.yxz + float3(19.1900005340576171875)));
                    float _6047 = _6045.x;
                    float _6049 = _6045.y;
                    float _6052 = _6045.z;
                    float3 _6079 = fract((_5865 + float3(1.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6088 = _6079 + float3(dot(_6079, _6079.yxz + float3(19.1900005340576171875)));
                    float _6090 = _6088.x;
                    float _6092 = _6088.y;
                    float _6095 = _6088.z;
                    float _5908 = _5876.z;
                    float3 _6122 = fract((_5865 + float3(0.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6131 = _6122 + float3(dot(_6122, _6122.yxz + float3(19.1900005340576171875)));
                    float _6133 = _6131.x;
                    float _6135 = _6131.y;
                    float _6138 = _6131.z;
                    float3 _6165 = fract((_5865 + float3(1.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6174 = _6165 + float3(dot(_6165, _6165.yxz + float3(19.1900005340576171875)));
                    float _6176 = _6174.x;
                    float _6178 = _6174.y;
                    float _6181 = _6174.z;
                    float3 _6208 = fract((_5865 + float3(0.0, 1.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6217 = _6208 + float3(dot(_6208, _6208.yxz + float3(19.1900005340576171875)));
                    float _6219 = _6217.x;
                    float _6221 = _6217.y;
                    float _6224 = _6217.z;
                    float3 _6251 = fract((_5865 + float3(1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6260 = _6251 + float3(dot(_6251, _6251.yxz + float3(19.1900005340576171875)));
                    float _6262 = _6260.x;
                    float _6264 = _6260.y;
                    float _6267 = _6260.z;
                    float _5945 = mix(mix(mix(dot(_5868, float3(-1.0) + (fract(float3((_5961 + _5963) * _5966, (_5961 + _5966) * _5963, (_5963 + _5966) * _5961)) * 2.0)), dot(_5868 - float3(1.0, 0.0, 0.0), float3(-1.0) + (fract(float3((_6004 + _6006) * _6009, (_6004 + _6009) * _6006, (_6006 + _6009) * _6004)) * 2.0)), _5890), mix(dot(_5868 - float3(0.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_6047 + _6049) * _6052, (_6047 + _6052) * _6049, (_6049 + _6052) * _6047)) * 2.0)), dot(_5868 - float3(1.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_6090 + _6092) * _6095, (_6090 + _6095) * _6092, (_6092 + _6095) * _6090)) * 2.0)), _5890), _5908), mix(mix(dot(_5868 - float3(0.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_6133 + _6135) * _6138, (_6133 + _6138) * _6135, (_6135 + _6138) * _6133)) * 2.0)), dot(_5868 - float3(1.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_6176 + _6178) * _6181, (_6176 + _6181) * _6178, (_6178 + _6181) * _6176)) * 2.0)), _5890), mix(dot(_5868 - float3(0.0, 1.0, 1.0), float3(-1.0) + (fract(float3((_6219 + _6221) * _6224, (_6219 + _6224) * _6221, (_6221 + _6224) * _6219)) * 2.0)), dot(_5868 - float3(1.0), float3(-1.0) + (fract(float3((_6262 + _6264) * _6267, (_6262 + _6267) * _6264, (_6264 + _6267) * _6262)) * 2.0)), _5890), _5908), _5876.y);
                    _15094 = _15043 + fast::max(float3(0.0), ((_4174 + _15043) * _5794) * fast::clamp(powr(1.019999980926513671875 - abs(_5945), 5.0), 0.0, 1.0));
                    break;
                } while(false);
                float3 _3752 = float3(_3718);
                _15100 = mix(_4174, _3128._m9, _3752);
                _15099 = mix(_15094, _3128._m10, _3752);
                _15098 = _15040 * (1.0 - _3718);
            }
            else
            {
                _15100 = _3128._m9;
                _15099 = _3128._m10;
                _15098 = float3(0.0);
            }
            bool _6312 = (_991._m7 & 112) != int(0u);
            bool _6316 = (_991._m7 & 8) != int(0u);
            bool _6319 = _991._m14 != 0;
            float3 _15113;
            float3 _15114;
            _15114 = _15099;
            _15113 = _15098;
            float3 _15691;
            float3 _15692;
            float _15746;
            float _15156;
            for (int _15112 = 0; _15112 < _317._m27; _15156 = _15746, _15114 = _15692, _15113 = _15691, _15112++)
            {
                float3 _6339 = fast::normalize(_317._m2 * float4(_317._m29[_15112]._m0.xyz, 0.0)).xyz;
                float _6343 = dot(_6339, _15018);
                float _15124;
                if ((_6312 || _6316) || _6319)
                {
                    _15124 = abs(_6343);
                }
                else
                {
                    _15124 = fast::max(0.0, _6343);
                }
                if (_15124 <= 0.0)
                {
                    _15746 = _15156;
                    _15692 = _15114;
                    _15691 = _15113;
                    continue;
                }
                float _15172;
                if (_317._m29[_15112]._m5 > 0.0)
                {
                    float _6458 = mix(1.0, _1586.sample(_1586Smplr, (((_3128._m0.xy + (_317._m41.xy * (_317._m41.z - _3128._m0.z))) - _317._m40.xy) * _317._m40.zw), level(0.0)).x, _317._m29[_15112]._m5 * fast::clamp(1.0 - ((_3128._m0.z - _317._m41.z) * _317._m41.w), 0.0, 1.0));
                    if (_6458 <= 0.0)
                    {
                        _15746 = _15156;
                        _15692 = _15114;
                        _15691 = _15113;
                        continue;
                    }
                    _15172 = _6458;
                }
                else
                {
                    _15172 = 1.0;
                }
                float3 _6379 = fast::normalize(_3128._m1);
                float _15151;
                do
                {
                    if (_317._m29[_15112]._m3 == 0)
                    {
                        _15151 = 1.0;
                        break;
                    }
                    float2 _6510 = float2(1.0) / float2(int3(_1701.get_width(), _1701.get_height(), _1701.get_array_size()).xy);
                    bool _15143;
                    float _15152;
                    int _15127 = 0;
                    for (;;)
                    {
                        if (_15127 < _317._m29[_15112]._m3)
                        {
                            int _6593 = _15127 / 4;
                            int _6595 = spvSMod(_15127, 4);
                            float4 _6611 = _317._m29[_15112]._m7[_15127] * float4(_3128._m0 + (_6379 * _317._m29[_15112]._m2[_6593][_6595]), 1.0);
                            float _6614 = _6611.x * 0.5;
                            float _6615 = _6614 + 0.5;
                            float _6618 = _6611.y * 0.5;
                            float _6619 = 0.5 - _6618;
                            float _6621 = _6611.z;
                            float3 _6622 = float3(_6615, _6619, _6621);
                            float _6638 = _6510.x * 2.0;
                            float _6639 = fast::min(fast::min(_6615, _6619), fast::min(0.5 - _6614, _6618 + 0.5)) - _6638;
                            if ((isunordered(_6639, 0.0) || _6639 < 0.0))
                            {
                                _15127++;
                                continue;
                            }
                            float _6687 = float(_317._m29[_15112]._m4 + _15127);
                            int _15128;
                            float _15129;
                            _15129 = 0.0;
                            _15128 = -1;
                            float _15150;
                            for (; _15128 <= 1; _15129 = _15150, _15128++)
                            {
                                _15150 = _15129;
                                for (int _15148 = -1; _15148 <= 1; )
                                {
                                    float4 _6714 = float4(_6622.xy + (float2(float(_15128), float(_15148)) * _6510), _6687, _6621);
                                    _15150 += _1701.sample_compare(_1701Smplr, _6714.xy, uint(rint(_6714.z)), _6621);
                                    _15148++;
                                    continue;
                                }
                            }
                            float _6728 = _15129 * 0.111111111938953399658203125;
                            int _6659 = _15127 + 1;
                            bool _6665 = _317._m29[_15112]._m6 > 0.0;
                            float _15130;
                            if ((_6659 == _317._m29[_15112]._m3) && _6665)
                            {
                                _15130 = mix(1.0, _6728, fast::clamp(_6639 / _317._m29[_15112]._m6, 0.0, 1.0));
                            }
                            else
                            {
                                _15130 = _6728;
                            }
                            float _6535 = _6639 * 10.0;
                            bool _6537 = _6535 < 1.0;
                            bool _6544;
                            if (_6537)
                            {
                                _6544 = _6659 < _317._m29[_15112]._m3;
                            }
                            else
                            {
                                _6544 = _6537;
                            }
                            float _15140;
                            if (_6544)
                            {
                                float4 _6753 = _317._m29[_15112]._m7[_6659] * float4(_3128._m0 + (_6379 * _317._m29[_15112]._m2[_6659 / 4][spvSMod(_6659, 4)]), 1.0);
                                float _6756 = _6753.x * 0.5;
                                float _6757 = _6756 + 0.5;
                                float _6760 = _6753.y * 0.5;
                                float _6761 = 0.5 - _6760;
                                float _6763 = _6753.z;
                                float3 _6764 = float3(_6757, _6761, _6763);
                                float _6781 = fast::min(fast::min(_6757, _6761), fast::min(0.5 - _6756, _6760 + 0.5)) - _6638;
                                float _15141;
                                if (_6781 >= 0.0)
                                {
                                    float _6829 = float(_317._m29[_15112]._m4 + _6659);
                                    int _15135;
                                    float _15136;
                                    _15136 = 0.0;
                                    _15135 = -1;
                                    float _15147;
                                    for (; _15135 <= 1; _15136 = _15147, _15135++)
                                    {
                                        _15147 = _15136;
                                        for (int _15145 = -1; _15145 <= 1; )
                                        {
                                            float4 _6856 = float4(_6764.xy + (float2(float(_15135), float(_15145)) * _6510), _6829, _6763);
                                            _15147 += _1701.sample_compare(_1701Smplr, _6856.xy, uint(rint(_6856.z)), _6763);
                                            _15145++;
                                            continue;
                                        }
                                    }
                                    float _6870 = _15136 * 0.111111111938953399658203125;
                                    float _15137;
                                    if (((_15127 + 2) == _317._m29[_15112]._m3) && _6665)
                                    {
                                        _15137 = mix(1.0, _6870, fast::clamp(_6781 / _317._m29[_15112]._m6, 0.0, 1.0));
                                    }
                                    else
                                    {
                                        _15137 = _6870;
                                    }
                                    _15141 = mix(_15137, _15130, _6535);
                                }
                                else
                                {
                                    float _15142;
                                    if (_6665)
                                    {
                                        _15142 = mix(1.0, _15130, _6535);
                                    }
                                    else
                                    {
                                        _15142 = _15130;
                                    }
                                    _15141 = _15142;
                                }
                                _15140 = _15141;
                            }
                            else
                            {
                                _15140 = _15130;
                            }
                            _15152 = _15140;
                            _15143 = true;
                            break;
                        }
                        else
                        {
                            _15152 = _15156;
                            _15143 = false;
                            break;
                        }
                    }
                    if (_15143)
                    {
                        _15151 = _15152;
                        break;
                    }
                    _15151 = 1.0;
                    break;
                } while(false);
                float _6385 = _15172 * _15151;
                if (_6385 <= 0.0)
                {
                    _15746 = _15151;
                    _15692 = _15114;
                    _15691 = _15113;
                    continue;
                }
                float3 _6890 = (_317._m29[_15112]._m1.xyz * _317._m29[_15112]._m1.w) * _317._m13;
                float3 _6903 = powr(fast::max(mix(float3(dot(_6890, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _6890, float3(_317._m14)), float3(0.0)), float3(2.2000000476837158203125));
                _15746 = _15151;
                _15692 = _15114 + ((_6903 * _15124) * _6385);
                _15691 = _15113 + (((_6903 * _6385) * _15017.xyz) * powr(fast::max(0.0, dot(fast::normalize(_6339 + _3133), _15018)), _15017.w));
            }
            float4 _3283 = out.m_3122;
            float3 _6951 = powr(fast::max((powr(fast::max(_3283.xyz, float3(0.0)), float3(2.2000000476837158203125)) * ((_15100 * (1.0 - (in.m_3067 * _317._m16))) + _15114)) + _15113, float3(0.0)), float3(0.4545454680919647216796875));
            out.m_3122.x = _6951.x;
            out.m_3122.y = _6951.y;
            out.m_3122.z = _6951.z;
            float4 _3296 = out.m_3122;
            float _6959 = _317._m6.w * _317._m34;
            float3 _7033 = transpose(float3x3(_317._m2[0].xyz, _317._m2[1].xyz, _317._m2[2].xyz)) * _317._m2[3].xyz;
            float3 _7034 = -_7033;
            float _6986 = _7034.z;
            float _6990 = fast::min(_6986, _3128._m0.z);
            float _6994 = fast::max(_6986, _3128._m0.z);
            float _6997 = _6994 - _6990;
            float _15115;
            if (_6997 > 1.0)
            {
                _15115 = ((fast::min(_6994, _317._m35) - fast::min(_6990, _317._m35)) + (_317._m37 * (exp((-fast::max(fast::max(_6990, _317._m35) - _317._m35, 0.0)) / _317._m37) - exp((-fast::max(fast::max(_6994, _317._m35) - _317._m35, 0.0)) / _317._m37)))) / _6997;
            }
            else
            {
                _15115 = exp((-fast::max((0.5 * (_6990 + _6994)) - _317._m35, 0.0)) / _317._m37);
            }
            float3 _3309 = mix(_3296.xyz, _317._m6.xyz, float3(_6959 * smoothstep(_317._m7.x, fast::max(_317._m7.y, _317._m7.x + 1.0), _3138 * mix(_15115, 1.0, _317._m36))));
            out.m_3122.x = _3309.x;
            out.m_3122.y = _3309.y;
            out.m_3122.z = _3309.z;
            float _15120;
            do
            {
                if (_317._m6.w <= 0.0)
                {
                    _15120 = 0.0;
                    break;
                }
                float _15116;
                do
                {
                    if (_317._m28.y <= 0.0)
                    {
                        _15116 = 0.0;
                        break;
                    }
                    _15116 = smoothstep(_317._m28.x, fast::max(_317._m28.y, _317._m28.x + 1.0), distance(_7034, _3128._m0));
                    break;
                } while(false);
                float _15119;
                do
                {
                    if (_317._m7.w <= 0.0)
                    {
                        _15119 = 0.0;
                        break;
                    }
                    float _15118;
                    _15118 = 0.0;
                    for (int _15117 = 0; _15117 < 16; )
                    {
                        float2 _7201 = mix(_7034.xy, _3128._m0.xy, float2((float(_15117) + 0.5) * 0.0625));
                        float2 _7212 = fast::min(_7201 - _317._m8.xy, _317._m8.zw - _7201);
                        _15118 += (1.0 - smoothstep(0.0, _317._m7.w, fast::min(_7212.x, _7212.y)));
                        _15117++;
                        continue;
                    }
                    _15119 = 1.0 - exp(-(((_15118 * 0.375) * distance(_7034.xy, _3128._m0.xy)) / _317._m7.w));
                    break;
                } while(false);
                _15120 = _317._m6.w * fast::max(_15116, _15119);
                break;
            } while(false);
            if (_15120 > 0.0)
            {
                float4 _3325 = out.m_3122;
                float3 _7252 = fast::normalize(_3128._m0 + _7033);
                float4 _7286 = _890.sample(_890Smplr, float3(-_7252.x, _7252.yz));
                float _7309 = fast::max(dot(_7252, _317._m31.xyz), 0.0);
                float _7313 = 1.0 - abs(_7252.z);
                float _15122;
                do
                {
                    if (_317._m7.z <= 0.0)
                    {
                        _15122 = 0.0;
                        break;
                    }
                    float3 _7368 = fast::normalize(_7252);
                    float _7370 = _7368.z;
                    float _15121;
                    if (_7370 > 0.0)
                    {
                        _15121 = fast::clamp((fast::max(_317._m35 - _6986, 0.0) + (_317._m37 * exp((-fast::max(fast::max(_6986, _317._m35) - _317._m35, 0.0)) / _317._m37))) / (_7370 * _317._m7.y), 0.0, 1.0);
                    }
                    else
                    {
                        _15121 = 1.0;
                    }
                    _15122 = (_6959 * (1.0 - smoothstep(0.0, _317._m7.z, _7370))) * mix(_15121, 1.0, _317._m36);
                    break;
                } while(false);
                float3 _3333 = mix(_3325.xyz, mix((_7286.xyz * _317._m30.xyz) + (_317._m33.xyz * ((((((_7309 * _7309) * _7309) * _7309) * _7313) * _7313) + (0.5 * powr(_7309, 64.0)))), _317._m6.xyz, float3(fast::max(_15122, _317._m6.w * _317._m30.w))), float3(_15120));
                out.m_3122.x = _3333.x;
                out.m_3122.y = _3333.y;
                out.m_3122.z = _3333.z;
            }
        }
        else
        {
            float4 _14196;
            if ((_991._m14 & 33554432) == 33554432)
            {
                float3 _7500 = transpose(float3x3(_317._m2[0].xyz, _317._m2[1].xyz, _317._m2[2].xyz)) * _317._m2[3].xyz;
                float3 _7501 = -_7500;
                float3 _7456 = fast::normalize(_3128._m0 + _7500);
                float3 _7461 = faceforward(fast::normalize(_3128._m1), _7456, _3128._m1);
                float _7466 = fast::clamp(1.0 + dot(_7461, _7456), 0.0, 1.0);
                float3 _7469 = reflect(_7456, _7461);
                float4 _7517 = _890.sample(_890Smplr, float3(-_7469.x, _7469.yz));
                float _7540 = fast::max(dot(_7469, _317._m31.xyz), 0.0);
                float _7544 = 1.0 - abs(_7469.z);
                float _14195;
                do
                {
                    if (_317._m7.z <= 0.0)
                    {
                        _14195 = 0.0;
                        break;
                    }
                    float3 _7599 = fast::normalize(_7469);
                    float _7601 = _7599.z;
                    float _14194;
                    if (_7601 > 0.0)
                    {
                        float _7605 = _7501.z;
                        _14194 = fast::clamp((fast::max(_317._m35 - _7605, 0.0) + (_317._m37 * exp((-fast::max(fast::max(_7605, _317._m35) - _317._m35, 0.0)) / _317._m37))) / (_7601 * _317._m7.y), 0.0, 1.0);
                    }
                    else
                    {
                        _14194 = 1.0;
                    }
                    _14195 = ((_317._m6.w * _317._m34) * (1.0 - smoothstep(0.0, _317._m7.z, _7601))) * mix(_14194, 1.0, _317._m36);
                    break;
                } while(false);
                float3 _7528 = mix((_7517.xyz * _317._m30.xyz) + (_317._m33.xyz * ((((((_7540 * _7540) * _7540) * _7540) * _7544) * _7544) + (0.5 * powr(_7540, 64.0)))), _317._m6.xyz, float3(fast::max(_14195, _317._m6.w * _317._m30.w)));
                _14196 = float4(_7528, mix(0.07999999821186065673828125, 1.0, (((_7466 * _7466) * _7466) * _7466) * _7466)) * _3128._m8;
            }
            else
            {
                float4 _14193;
                do
                {
                    if ((_991._m14 & 2048) == 2048)
                    {
                        _14193 = mix(_1106.sample(_1106Smplr, _3128._m6), _1110.sample(_1110Smplr, _3128._m6), float4(_991._m21));
                        break;
                    }
                    _14193 = _1106.sample(_1106Smplr, _3128._m6);
                    break;
                } while(false);
                _14196 = _14193 * _3128._m8;
            }
            float4 _14199;
            if (_317._m26 == 2)
            {
                float3 _14197;
                do
                {
                    int3 _7763 = clamp(int3(floor(((_3128._m0 - _317._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_317._m5._m3.xyz) - int3(1));
                    int _7790 = (((((_7763.z * int(_317._m5._m3.y)) + _7763.y) * int(_317._m5._m3.x)) + _7763.x) * 2) + 1;
                    if (_1319._m0[_7790] < 3)
                    {
                        _14197 = float3(0.0, 0.20000000298023223876953125, 1.0);
                        break;
                    }
                    else
                    {
                        if (_1319._m0[_7790] < 6)
                        {
                            _14197 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                            break;
                        }
                        else
                        {
                            if (_1319._m0[_7790] < 9)
                            {
                                _14197 = float3(1.0, 0.60000002384185791015625, 0.0);
                                break;
                            }
                        }
                    }
                    _14197 = float3(1.0, 0.100000001490116119384765625, 0.0);
                    break;
                } while(false);
                float3 _7712 = _14197 * (0.5 + dot(_14196.xyz, float3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625)));
                float4 _13911 = _14196;
                _13911.x = _7712.x;
                _13911.y = _7712.y;
                _13911.z = _7712.z;
                _14199 = _13911;
            }
            else
            {
                _14199 = _14196;
            }
            out.m_3122 = _14199;
            if ((_991._m14 & 65536) == 65536)
            {
                float _7826 = fast::clamp((_3138 - _317._m17) * 0.0078125, 0.0, 1.0);
                bool _7831 = _7826 < 1.0;
                float4 _14333;
                float3 _14334;
                if ((_317._m27 > 0) || _7831)
                {
                    float4 _14327;
                    float3 _14328;
                    if ((_991._m14 & 131072) == 131072)
                    {
                        _14328 = fast::normalize(_3128._m3);
                        _14327 = float4(_14199.xyz, powr(1.0 + _991._m11, 4.0));
                    }
                    else
                    {
                        float3 _7963 = float3(_3128._m6, 1.0);
                        float3 _7974 = float3(_991._m9, _991._m9, 1.0);
                        float3 _7998 = float3(_3128._m6, 2.0);
                        float4 _7999 = _967.sample(_967Smplr, _7998.xy, uint(rint(_7998.z)));
                        float2 _8031;
                        _8031.x = _967.calculate_clamped_lod(_967Smplr, _3128._m6);
                        _8031.y = _967.calculate_unclamped_lod(_967Smplr, _3128._m6);
                        float _8053 = powr(1.0 + (_991._m11 * _7999.w), 4.0);
                        _14328 = fast::normalize(float3x3(_3128._m4, _3128._m5, _3128._m3) * (((_967.sample(_967Smplr, _7963.xy, uint(rint(_7963.z))).xyz * 2.0) - float3(1.0)) * _7974));
                        _14327 = float4(_7999.xyz * _991._m10, _8053 * fast::min(1.0 / (1.0 + (_8053 * ((1.0 / fast::clamp(length(((_967.sample(_967Smplr, _7963.xy, uint(rint(_7963.z)), level(0.0)).xyz * 2.0) - float3(1.0)) * _7974), 0.0, 1.0)) - 1.0))), 1.0 / (1.0 + (_8053 * ((1.0 / fast::clamp(length(((_967.sample(_967Smplr, _7963.xy, uint(rint(_7963.z)), level(fast::max(1.0, _8031.x))).xyz * 2.0) - float3(1.0)) * _7974), 0.0, 1.0)) - 1.0)))));
                    }
                    float3 _8105 = powr(fast::max(_14327.xyz, float3(0.0)), float3(2.2000000476837158203125));
                    float4 _13926 = _14327;
                    _13926.x = _8105.x;
                    _13926.y = _8105.y;
                    _13926.z = _8105.z;
                    _14334 = _14328;
                    _14333 = _13926;
                }
                else
                {
                    _14334 = _14223;
                    _14333 = _14248;
                }
                float3 _14414;
                float3 _14415;
                float3 _14416;
                if (_7831)
                {
                    float _8113 = fract(sin(dot(_3128._m0, float3(12.98980045318603515625, 78.233001708984375, 45.16400146484375))) * 43758.546875) * 6.28318500518798828125;
                    float _7846 = sin(_8113);
                    float _7848 = cos(_8113);
                    float3 _8228 = fast::normalize(_3128._m1);
                    float _8249 = 0.5 * _8228.z;
                    float4 _8287 = _1408.sample(_1408Smplr, _3128._m7);
                    float4 _8294 = _1408.sample(_1408Smplr, _3128._m7);
                    float _8259 = fast::max(0.25, _8287.y) * (1.0 - (_8294.x * _317._m16));
                    float3 _14345;
                    _14345 = float3(0.0);
                    for (int _14344 = 0; _14344 < _317._m27; )
                    {
                        float3 _8347 = (_317._m29[_14344]._m1.xyz * _317._m29[_14344]._m1.w) * _317._m13;
                        _14345 += (powr(fast::max(mix(float3(dot(_8347, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _8347, float3(_317._m14)), float3(0.0)), float3(2.2000000476837158203125)) * fast::max(_317._m29[_14344]._m0.z, 0.0));
                        _14344++;
                        continue;
                    }
                    float3 _8282 = (powr(fast::max((powr(float3(2.0) + _890.sample(_890Smplr, _8228, level(6.0)).xyz, float3(2.0)) * float3(_317._m12)) * _8259, float3(0.0)), float3(2.2000000476837158203125)) * mix(0.5, 1.0, 0.5 + _8249)) + (((_14345 * float3(0.1500000059604644775390625, 0.1599999964237213134765625, 0.0900000035762786865234375)) * powr(fast::max(float3(_8259), float3(0.0)), float3(2.2000000476837158203125))) * (0.5 - _8249));
                    float3 _14357;
                    float3 _14360;
                    if (_317._m23 == 0)
                    {
                        int3 _8388 = clamp(int3(floor(((_3128._m0 - _317._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_317._m5._m3.xyz) - int3(1));
                        int _8409 = ((((_8388.z * int(_317._m5._m3.y)) + _8388.y) * int(_317._m5._m3.x)) + _8388.x) * 2;
                        int _8415 = _8409 + 1;
                        float3 _14358;
                        float3 _14361;
                        _14361 = float3(0.0);
                        _14358 = float3(0.0);
                        float3 _14912;
                        float3 _14913;
                        for (int _14346 = 0; _14346 < _1319._m0[_8415]; _14361 = _14913, _14358 = _14912, _14346++)
                        {
                            int _8158 = _1319._m0[_8409] + _14346;
                            do
                            {
                                float3 _8452 = _2707._m1[_1336._m0[_8158]]._m0.xyz - _3128._m0;
                                float _8461 = fast::clamp(1.0 - (length(_8452) / _2707._m1[_1336._m0[_8158]]._m0.w), 0.0, 1.0);
                                if (_8461 <= 0.0)
                                {
                                    _14913 = _14361;
                                    _14912 = _14358;
                                    break;
                                }
                                float3 _8475 = fast::normalize(_317._m2 * float4(_8452, 0.0)).xyz;
                                float _8490 = dot(_8475, _14334);
                                float _14760;
                                if ((((_991._m7 & 112) != int(0u)) || ((_991._m7 & 8) != int(0u))) || (_991._m14 != 0))
                                {
                                    _14760 = abs(_8490);
                                }
                                else
                                {
                                    _14760 = fast::max(0.0, _8490);
                                }
                                if ((_8461 * _14760) <= 0.0)
                                {
                                    _14913 = _14361;
                                    _14912 = _14358;
                                    break;
                                }
                                float3 _8562 = (_2707._m1[_1336._m0[_8158]]._m1.xyz * _2707._m1[_1336._m0[_8158]]._m1.w) * _317._m13;
                                float3 _8575 = powr(fast::max(mix(float3(dot(_8562, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _8562, float3(_317._m14)) * _8461, float3(0.0)), float3(2.2000000476837158203125));
                                float _14818;
                                do
                                {
                                    if (_2707._m1[_1336._m0[_8158]]._m2.x < 0.0)
                                    {
                                        _14818 = 1.0;
                                        break;
                                    }
                                    float2 _8638 = float2(int2(_2055.get_width(), _2055.get_height()));
                                    float2 _8645 = _2707._m1[_1336._m0[_8158]]._m2 / _8638;
                                    float3 _8655 = _3128._m0 - _2707._m1[_1336._m0[_8158]]._m0.xyz;
                                    float _8667 = ((_2707._m1[_1336._m0[_8158]]._m0.w * 3.0) * (length(_8655) / _2707._m1[_1336._m0[_8158]]._m0.w)) * 0.004999999888241291046142578125;
                                    float3 _8689 = (_3128._m0 + ((_3128._m1 * _8667) * (1.0 - fast::max(dot(_3128._m1, fast::normalize(-_8655)), 0.0)))) - _2707._m1[_1336._m0[_8158]]._m0.xyz;
                                    float _8695 = length(_8689) / _2707._m1[_1336._m0[_8158]]._m0.w;
                                    float3 _8826 = abs(_8689);
                                    float _8828 = _8826.x;
                                    float _8830 = _8826.y;
                                    bool _8831 = _8828 >= _8830;
                                    bool _8839;
                                    if (_8831)
                                    {
                                        _8839 = _8828 >= _8826.z;
                                    }
                                    else
                                    {
                                        _8839 = _8831;
                                    }
                                    int _14763;
                                    if (_8839)
                                    {
                                        _14763 = (_8689.x > 0.0) ? 0 : 1;
                                    }
                                    else
                                    {
                                        bool _8865 = _8830 >= _8828;
                                        bool _8873;
                                        if (_8865)
                                        {
                                            _8873 = _8830 >= _8826.z;
                                        }
                                        else
                                        {
                                            _8873 = _8865;
                                        }
                                        int _14765;
                                        if (_8873)
                                        {
                                            _14765 = (_8689.y > 0.0) ? 2 : 3;
                                        }
                                        else
                                        {
                                            _14765 = (_8689.z > 0.0) ? 4 : 5;
                                        }
                                        _14763 = _14765;
                                    }
                                    float3 _14768;
                                    float3 _14773;
                                    if (_14763 == 0)
                                    {
                                        _14773 = float3(0.0, -1.0, 0.0);
                                        _14768 = float3(0.0, 0.0, -1.0);
                                    }
                                    else
                                    {
                                        float3 _14769;
                                        float3 _14774;
                                        if (_14763 == 1)
                                        {
                                            _14774 = float3(0.0, -1.0, 0.0);
                                            _14769 = float3(0.0, 0.0, 1.0);
                                        }
                                        else
                                        {
                                            float3 _14770;
                                            float3 _14775;
                                            if (_14763 == 2)
                                            {
                                                _14775 = float3(0.0, 0.0, 1.0);
                                                _14770 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                bool _8937 = _14763 == 3;
                                                float3 _14771;
                                                if (_8937)
                                                {
                                                    _14771 = float3(1.0, 0.0, 0.0);
                                                }
                                                else
                                                {
                                                    _14771 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_14763 == 4));
                                                }
                                                _14775 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_8937));
                                                _14770 = _14771;
                                            }
                                            _14774 = _14775;
                                            _14769 = _14770;
                                        }
                                        _14773 = _14774;
                                        _14768 = _14769;
                                    }
                                    float2 _8707 = float2(0.5) / _8638;
                                    float2 _8710 = _8645 + _8707;
                                    float2 _8716 = (_8645 + float2(0.03125)) - _8707;
                                    float _8723 = _8461 * fast::clamp(1.0 - (_3138 * 0.00048828125), 0.0, 1.0);
                                    int _14778;
                                    if (_8723 > 0.300000011920928955078125)
                                    {
                                        _14778 = 1;
                                    }
                                    else
                                    {
                                        _14778 = (_8723 > 0.100000001490116119384765625) ? 2 : 4;
                                    }
                                    int _8736 = max(1, (_317._m18 / _14778));
                                    float _14780;
                                    _14780 = 0.0;
                                    float _8810;
                                    for (int _14779 = 0; _14779 < _8736; _14780 = _8810, _14779++)
                                    {
                                        float3 _8782 = _8689 + (((_14768 * ((_7848 * _2322[_14779].x) - (_7846 * _2322[_14779].y))) - (_14773 * ((_7846 * _2322[_14779].x) + (_7848 * _2322[_14779].y)))) * _8667);
                                        float3 _8954 = abs(_8782);
                                        float _8956 = _8954.x;
                                        float _8958 = _8954.y;
                                        bool _8959 = _8956 >= _8958;
                                        bool _8967;
                                        if (_8959)
                                        {
                                            _8967 = _8956 >= _8954.z;
                                        }
                                        else
                                        {
                                            _8967 = _8959;
                                        }
                                        float _14781;
                                        float _14786;
                                        float _14791;
                                        int _14796;
                                        if (_8967)
                                        {
                                            bool _8973 = _8782.x > 0.0;
                                            float _14782;
                                            if (_8973)
                                            {
                                                _14782 = -_8782.z;
                                            }
                                            else
                                            {
                                                _14782 = _8782.z;
                                            }
                                            _14796 = _8973 ? 0 : 1;
                                            _14791 = _8956;
                                            _14786 = -_8782.y;
                                            _14781 = _14782;
                                        }
                                        else
                                        {
                                            bool _8993 = _8958 >= _8956;
                                            bool _9001;
                                            if (_8993)
                                            {
                                                _9001 = _8958 >= _8954.z;
                                            }
                                            else
                                            {
                                                _9001 = _8993;
                                            }
                                            float _14783;
                                            float _14788;
                                            float _14793;
                                            int _14798;
                                            if (_9001)
                                            {
                                                bool _9007 = _8782.y > 0.0;
                                                float _14789;
                                                if (_9007)
                                                {
                                                    _14789 = _8782.z;
                                                }
                                                else
                                                {
                                                    _14789 = -_8782.z;
                                                }
                                                _14798 = _9007 ? 2 : 3;
                                                _14793 = _8958;
                                                _14788 = _14789;
                                                _14783 = _8782.x;
                                            }
                                            else
                                            {
                                                bool _9025 = _8782.z > 0.0;
                                                float _14785;
                                                if (_9025)
                                                {
                                                    _14785 = _8782.x;
                                                }
                                                else
                                                {
                                                    _14785 = -_8782.x;
                                                }
                                                _14798 = _9025 ? 4 : 5;
                                                _14793 = _8954.z;
                                                _14788 = -_8782.y;
                                                _14783 = _14785;
                                            }
                                            _14796 = _14798;
                                            _14791 = _14793;
                                            _14786 = _14788;
                                            _14781 = _14783;
                                        }
                                        float2 _9050 = (float2(_14781, _14786) / float2(2.0 * _14791)) + float2(0.5);
                                        _9050.y = 1.0 - _9050.y;
                                        float3 _8806 = float3(fast::clamp(_8645 + (_9050 * float2(0.03125)), _8710, _8716), _8695);
                                        float _14801;
                                        do
                                        {
                                            if (_14796 == 0)
                                            {
                                                _14801 = _2055.sample_compare(_2055Smplr, _8806.xy, _8695);
                                                break;
                                            }
                                            else
                                            {
                                                if (_14796 == 1)
                                                {
                                                    _14801 = _2066.sample_compare(_2066Smplr, _8806.xy, _8695);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_14796 == 2)
                                                    {
                                                        _14801 = _2077.sample_compare(_2077Smplr, _8806.xy, _8695);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_14796 == 3)
                                                        {
                                                            _14801 = _2088.sample_compare(_2088Smplr, _8806.xy, _8695);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            if (_14796 == 4)
                                                            {
                                                                _14801 = _2099.sample_compare(_2099Smplr, _8806.xy, _8695);
                                                                break;
                                                            }
                                                            else
                                                            {
                                                                _14801 = _2106.sample_compare(_2106Smplr, _8806.xy, _8695);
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
                                        _8810 = _14780 + _14801;
                                    }
                                    _14818 = _14780 / float(_8736);
                                    break;
                                } while(false);
                                if (_14818 <= 0.0)
                                {
                                    _14913 = _14361;
                                    _14912 = _14358;
                                    break;
                                }
                                _14913 = _14361 + ((_8575 * _14760) * _14818);
                                _14912 = _14358 + (((_8575 * _14818) * _14333.xyz) * powr(fast::max(0.0, dot(fast::normalize(_8475 + _3133), _14334)), _14333.w));
                                break;
                            } while(false);
                        }
                        _14360 = _14361;
                        _14357 = _14358;
                    }
                    else
                    {
                        _14360 = float3(0.0);
                        _14357 = float3(0.0);
                    }
                    float3 _14356;
                    float3 _14359;
                    _14359 = _14360;
                    _14356 = _14357;
                    spvUnsafeArray<uint4, 4> _8126;
                    float3 _15604;
                    float3 _15605;
                    for (int _14347 = 0; _14347 < _2737._m0; _14359 = _15605, _14356 = _15604, _14347++)
                    {
                        _8126[0] = _2744._m0[0u];
                        _8126[1] = _2744._m0[1u];
                        _8126[2] = _2744._m0[2u];
                        _8126[3] = _2744._m0[3u];
                        if ((_8126[_14347 >> 7][(_14347 >> 5) & 3] & (1u << uint(_14347 & 31))) != 0u)
                        {
                            float3 _14732;
                            float3 _14733;
                            do
                            {
                                float3 _9176 = _2737._m1[_14347]._m0.xyz - _3128._m0;
                                float _9185 = fast::clamp(1.0 - (length(_9176) / _2737._m1[_14347]._m0.w), 0.0, 1.0);
                                if (_9185 <= 0.0)
                                {
                                    _14733 = _14359;
                                    _14732 = _14356;
                                    break;
                                }
                                float3 _9199 = fast::normalize(_317._m2 * float4(_9176, 0.0)).xyz;
                                float _9214 = dot(_9199, _14334);
                                float _14580;
                                if ((((_991._m7 & 112) != int(0u)) || ((_991._m7 & 8) != int(0u))) || (_991._m14 != 0))
                                {
                                    _14580 = abs(_9214);
                                }
                                else
                                {
                                    _14580 = fast::max(0.0, _9214);
                                }
                                if ((_9185 * _14580) <= 0.0)
                                {
                                    _14733 = _14359;
                                    _14732 = _14356;
                                    break;
                                }
                                float3 _9286 = (_2737._m1[_14347]._m1.xyz * _2737._m1[_14347]._m1.w) * _317._m13;
                                float3 _9299 = powr(fast::max(mix(float3(dot(_9286, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _9286, float3(_317._m14)) * _9185, float3(0.0)), float3(2.2000000476837158203125));
                                float _14638;
                                do
                                {
                                    if (_2737._m1[_14347]._m2.x < 0.0)
                                    {
                                        _14638 = 1.0;
                                        break;
                                    }
                                    float2 _9362 = float2(int2(_2055.get_width(), _2055.get_height()));
                                    float2 _9369 = _2737._m1[_14347]._m2 / _9362;
                                    float3 _9379 = _3128._m0 - _2737._m1[_14347]._m0.xyz;
                                    float _9391 = ((_2737._m1[_14347]._m0.w * 3.0) * (length(_9379) / _2737._m1[_14347]._m0.w)) * 0.004999999888241291046142578125;
                                    float3 _9413 = (_3128._m0 + ((_3128._m1 * _9391) * (1.0 - fast::max(dot(_3128._m1, fast::normalize(-_9379)), 0.0)))) - _2737._m1[_14347]._m0.xyz;
                                    float _9419 = length(_9413) / _2737._m1[_14347]._m0.w;
                                    float3 _9550 = abs(_9413);
                                    float _9552 = _9550.x;
                                    float _9554 = _9550.y;
                                    bool _9555 = _9552 >= _9554;
                                    bool _9563;
                                    if (_9555)
                                    {
                                        _9563 = _9552 >= _9550.z;
                                    }
                                    else
                                    {
                                        _9563 = _9555;
                                    }
                                    int _14583;
                                    if (_9563)
                                    {
                                        _14583 = (_9413.x > 0.0) ? 0 : 1;
                                    }
                                    else
                                    {
                                        bool _9589 = _9554 >= _9552;
                                        bool _9597;
                                        if (_9589)
                                        {
                                            _9597 = _9554 >= _9550.z;
                                        }
                                        else
                                        {
                                            _9597 = _9589;
                                        }
                                        int _14585;
                                        if (_9597)
                                        {
                                            _14585 = (_9413.y > 0.0) ? 2 : 3;
                                        }
                                        else
                                        {
                                            _14585 = (_9413.z > 0.0) ? 4 : 5;
                                        }
                                        _14583 = _14585;
                                    }
                                    float3 _14588;
                                    float3 _14593;
                                    if (_14583 == 0)
                                    {
                                        _14593 = float3(0.0, -1.0, 0.0);
                                        _14588 = float3(0.0, 0.0, -1.0);
                                    }
                                    else
                                    {
                                        float3 _14589;
                                        float3 _14594;
                                        if (_14583 == 1)
                                        {
                                            _14594 = float3(0.0, -1.0, 0.0);
                                            _14589 = float3(0.0, 0.0, 1.0);
                                        }
                                        else
                                        {
                                            float3 _14590;
                                            float3 _14595;
                                            if (_14583 == 2)
                                            {
                                                _14595 = float3(0.0, 0.0, 1.0);
                                                _14590 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                bool _9661 = _14583 == 3;
                                                float3 _14591;
                                                if (_9661)
                                                {
                                                    _14591 = float3(1.0, 0.0, 0.0);
                                                }
                                                else
                                                {
                                                    _14591 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_14583 == 4));
                                                }
                                                _14595 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_9661));
                                                _14590 = _14591;
                                            }
                                            _14594 = _14595;
                                            _14589 = _14590;
                                        }
                                        _14593 = _14594;
                                        _14588 = _14589;
                                    }
                                    float2 _9431 = float2(0.5) / _9362;
                                    float2 _9434 = _9369 + _9431;
                                    float2 _9440 = (_9369 + float2(0.03125)) - _9431;
                                    float _9447 = _9185 * fast::clamp(1.0 - (_3138 * 0.00048828125), 0.0, 1.0);
                                    int _14598;
                                    if (_9447 > 0.300000011920928955078125)
                                    {
                                        _14598 = 1;
                                    }
                                    else
                                    {
                                        _14598 = (_9447 > 0.100000001490116119384765625) ? 2 : 4;
                                    }
                                    int _9460 = max(1, (_317._m18 / _14598));
                                    float _14600;
                                    _14600 = 0.0;
                                    float _9534;
                                    for (int _14599 = 0; _14599 < _9460; _14600 = _9534, _14599++)
                                    {
                                        float3 _9506 = _9413 + (((_14588 * ((_7848 * _2322[_14599].x) - (_7846 * _2322[_14599].y))) - (_14593 * ((_7846 * _2322[_14599].x) + (_7848 * _2322[_14599].y)))) * _9391);
                                        float3 _9678 = abs(_9506);
                                        float _9680 = _9678.x;
                                        float _9682 = _9678.y;
                                        bool _9683 = _9680 >= _9682;
                                        bool _9691;
                                        if (_9683)
                                        {
                                            _9691 = _9680 >= _9678.z;
                                        }
                                        else
                                        {
                                            _9691 = _9683;
                                        }
                                        float _14601;
                                        float _14606;
                                        float _14611;
                                        int _14616;
                                        if (_9691)
                                        {
                                            bool _9697 = _9506.x > 0.0;
                                            float _14602;
                                            if (_9697)
                                            {
                                                _14602 = -_9506.z;
                                            }
                                            else
                                            {
                                                _14602 = _9506.z;
                                            }
                                            _14616 = _9697 ? 0 : 1;
                                            _14611 = _9680;
                                            _14606 = -_9506.y;
                                            _14601 = _14602;
                                        }
                                        else
                                        {
                                            bool _9717 = _9682 >= _9680;
                                            bool _9725;
                                            if (_9717)
                                            {
                                                _9725 = _9682 >= _9678.z;
                                            }
                                            else
                                            {
                                                _9725 = _9717;
                                            }
                                            float _14603;
                                            float _14608;
                                            float _14613;
                                            int _14618;
                                            if (_9725)
                                            {
                                                bool _9731 = _9506.y > 0.0;
                                                float _14609;
                                                if (_9731)
                                                {
                                                    _14609 = _9506.z;
                                                }
                                                else
                                                {
                                                    _14609 = -_9506.z;
                                                }
                                                _14618 = _9731 ? 2 : 3;
                                                _14613 = _9682;
                                                _14608 = _14609;
                                                _14603 = _9506.x;
                                            }
                                            else
                                            {
                                                bool _9749 = _9506.z > 0.0;
                                                float _14605;
                                                if (_9749)
                                                {
                                                    _14605 = _9506.x;
                                                }
                                                else
                                                {
                                                    _14605 = -_9506.x;
                                                }
                                                _14618 = _9749 ? 4 : 5;
                                                _14613 = _9678.z;
                                                _14608 = -_9506.y;
                                                _14603 = _14605;
                                            }
                                            _14616 = _14618;
                                            _14611 = _14613;
                                            _14606 = _14608;
                                            _14601 = _14603;
                                        }
                                        float2 _9774 = (float2(_14601, _14606) / float2(2.0 * _14611)) + float2(0.5);
                                        _9774.y = 1.0 - _9774.y;
                                        float3 _9530 = float3(fast::clamp(_9369 + (_9774 * float2(0.03125)), _9434, _9440), _9419);
                                        float _14621;
                                        do
                                        {
                                            if (_14616 == 0)
                                            {
                                                _14621 = _2055.sample_compare(_2055Smplr, _9530.xy, _9419);
                                                break;
                                            }
                                            else
                                            {
                                                if (_14616 == 1)
                                                {
                                                    _14621 = _2066.sample_compare(_2066Smplr, _9530.xy, _9419);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_14616 == 2)
                                                    {
                                                        _14621 = _2077.sample_compare(_2077Smplr, _9530.xy, _9419);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_14616 == 3)
                                                        {
                                                            _14621 = _2088.sample_compare(_2088Smplr, _9530.xy, _9419);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            if (_14616 == 4)
                                                            {
                                                                _14621 = _2099.sample_compare(_2099Smplr, _9530.xy, _9419);
                                                                break;
                                                            }
                                                            else
                                                            {
                                                                _14621 = _2106.sample_compare(_2106Smplr, _9530.xy, _9419);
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
                                        _9534 = _14600 + _14621;
                                    }
                                    _14638 = _14600 / float(_9460);
                                    break;
                                } while(false);
                                if (_14638 <= 0.0)
                                {
                                    _14733 = _14359;
                                    _14732 = _14356;
                                    break;
                                }
                                _14733 = _14359 + ((_9299 * _14580) * _14638);
                                _14732 = _14356 + (((_9299 * _14638) * _14333.xyz) * powr(fast::max(0.0, dot(fast::normalize(_9199 + _3133), _14334)), _14333.w));
                                break;
                            } while(false);
                            _15605 = _14733;
                            _15604 = _14732;
                        }
                        else
                        {
                            _15605 = _14359;
                            _15604 = _14356;
                        }
                    }
                    float3 _14410;
                    do
                    {
                        float4 _9950 = _1393.sample(_1393Smplr, _3128._m7);
                        float3 _9958 = ((_9950.xyz * 2.0) - float3(1.0)) * _317._m15;
                        float _9876 = length(_9958);
                        if (_9876 == 0.0)
                        {
                            _14410 = _14359;
                            break;
                        }
                        float _9902 = _9876 * ((dot(_3128._m3, fast::normalize(float3x3(_317._m2[0].xyz, _317._m2[1].xyz, _317._m2[2].xyz) * _9958)) < (-0.25)) ? 0.25 : 1.0);
                        if (_9902 == 0.0)
                        {
                            _14410 = _14359;
                            break;
                        }
                        float3 _9918 = (_3128._m0 * 0.0500000007450580596923828125) + float3(float(_317._m11) * 0.0005000000237487256526947021484375);
                        float3 _9973 = floor(_9918);
                        float3 _9976 = _9918 - _9973;
                        float3 _9984 = (_9976 * _9976) * (float3(3.0) - (_9976 * 2.0));
                        float3 _10058 = fract(_9973 * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _10067 = _10058 + float3(dot(_10058, _10058.yxz + float3(19.1900005340576171875)));
                        float _10069 = _10067.x;
                        float _10071 = _10067.y;
                        float _10074 = _10067.z;
                        float3 _10101 = fract((_9973 + float3(1.0, 0.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _10110 = _10101 + float3(dot(_10101, _10101.yxz + float3(19.1900005340576171875)));
                        float _10112 = _10110.x;
                        float _10114 = _10110.y;
                        float _10117 = _10110.z;
                        float _9998 = _9984.x;
                        float3 _10144 = fract((_9973 + float3(0.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _10153 = _10144 + float3(dot(_10144, _10144.yxz + float3(19.1900005340576171875)));
                        float _10155 = _10153.x;
                        float _10157 = _10153.y;
                        float _10160 = _10153.z;
                        float3 _10187 = fract((_9973 + float3(1.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _10196 = _10187 + float3(dot(_10187, _10187.yxz + float3(19.1900005340576171875)));
                        float _10198 = _10196.x;
                        float _10200 = _10196.y;
                        float _10203 = _10196.z;
                        float _10016 = _9984.z;
                        float3 _10230 = fract((_9973 + float3(0.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _10239 = _10230 + float3(dot(_10230, _10230.yxz + float3(19.1900005340576171875)));
                        float _10241 = _10239.x;
                        float _10243 = _10239.y;
                        float _10246 = _10239.z;
                        float3 _10273 = fract((_9973 + float3(1.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _10282 = _10273 + float3(dot(_10273, _10273.yxz + float3(19.1900005340576171875)));
                        float _10284 = _10282.x;
                        float _10286 = _10282.y;
                        float _10289 = _10282.z;
                        float3 _10316 = fract((_9973 + float3(0.0, 1.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _10325 = _10316 + float3(dot(_10316, _10316.yxz + float3(19.1900005340576171875)));
                        float _10327 = _10325.x;
                        float _10329 = _10325.y;
                        float _10332 = _10325.z;
                        float3 _10359 = fract((_9973 + float3(1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _10368 = _10359 + float3(dot(_10359, _10359.yxz + float3(19.1900005340576171875)));
                        float _10370 = _10368.x;
                        float _10372 = _10368.y;
                        float _10375 = _10368.z;
                        float _10053 = mix(mix(mix(dot(_9976, float3(-1.0) + (fract(float3((_10069 + _10071) * _10074, (_10069 + _10074) * _10071, (_10071 + _10074) * _10069)) * 2.0)), dot(_9976 - float3(1.0, 0.0, 0.0), float3(-1.0) + (fract(float3((_10112 + _10114) * _10117, (_10112 + _10117) * _10114, (_10114 + _10117) * _10112)) * 2.0)), _9998), mix(dot(_9976 - float3(0.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_10155 + _10157) * _10160, (_10155 + _10160) * _10157, (_10157 + _10160) * _10155)) * 2.0)), dot(_9976 - float3(1.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_10198 + _10200) * _10203, (_10198 + _10203) * _10200, (_10200 + _10203) * _10198)) * 2.0)), _9998), _10016), mix(mix(dot(_9976 - float3(0.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_10241 + _10243) * _10246, (_10241 + _10246) * _10243, (_10243 + _10246) * _10241)) * 2.0)), dot(_9976 - float3(1.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_10284 + _10286) * _10289, (_10284 + _10289) * _10286, (_10286 + _10289) * _10284)) * 2.0)), _9998), mix(dot(_9976 - float3(0.0, 1.0, 1.0), float3(-1.0) + (fract(float3((_10327 + _10329) * _10332, (_10327 + _10332) * _10329, (_10329 + _10332) * _10327)) * 2.0)), dot(_9976 - float3(1.0), float3(-1.0) + (fract(float3((_10370 + _10372) * _10375, (_10370 + _10375) * _10372, (_10372 + _10375) * _10370)) * 2.0)), _9998), _10016), _9984.y);
                        _14410 = _14359 + fast::max(float3(0.0), ((_8282 + _14359) * _9902) * fast::clamp(powr(1.019999980926513671875 - abs(_10053), 5.0), 0.0, 1.0));
                        break;
                    } while(false);
                    float3 _7860 = float3(_7826);
                    _14416 = mix(_8282, _3128._m9, _7860);
                    _14415 = mix(_14410, _3128._m10, _7860);
                    _14414 = _14356 * (1.0 - _7826);
                }
                else
                {
                    _14416 = _3128._m9;
                    _14415 = _3128._m10;
                    _14414 = float3(0.0);
                }
                bool _10420 = (_991._m7 & 112) != int(0u);
                bool _10424 = (_991._m7 & 8) != int(0u);
                bool _10427 = _991._m14 != 0;
                float3 _14429;
                float3 _14430;
                _14430 = _14415;
                _14429 = _14414;
                float3 _15618;
                float3 _15619;
                float _15673;
                float _14491;
                for (int _14428 = 0; _14428 < _317._m27; _14491 = _15673, _14430 = _15619, _14429 = _15618, _14428++)
                {
                    float3 _10447 = fast::normalize(_317._m2 * float4(_317._m29[_14428]._m0.xyz, 0.0)).xyz;
                    float _10451 = dot(_10447, _14334);
                    float _14459;
                    if ((_10420 || _10424) || _10427)
                    {
                        _14459 = abs(_10451);
                    }
                    else
                    {
                        _14459 = fast::max(0.0, _10451);
                    }
                    if (_14459 <= 0.0)
                    {
                        _15673 = _14491;
                        _15619 = _14430;
                        _15618 = _14429;
                        continue;
                    }
                    float _14509;
                    if (_317._m29[_14428]._m5 > 0.0)
                    {
                        float _10566 = mix(1.0, _1586.sample(_1586Smplr, (((_3128._m0.xy + (_317._m41.xy * (_317._m41.z - _3128._m0.z))) - _317._m40.xy) * _317._m40.zw), level(0.0)).x, _317._m29[_14428]._m5 * fast::clamp(1.0 - ((_3128._m0.z - _317._m41.z) * _317._m41.w), 0.0, 1.0));
                        if (_10566 <= 0.0)
                        {
                            _15673 = _14491;
                            _15619 = _14430;
                            _15618 = _14429;
                            continue;
                        }
                        _14509 = _10566;
                    }
                    else
                    {
                        _14509 = 1.0;
                    }
                    float3 _10487 = fast::normalize(_3128._m1);
                    float _14486;
                    do
                    {
                        if (_317._m29[_14428]._m3 == 0)
                        {
                            _14486 = 1.0;
                            break;
                        }
                        float2 _10618 = float2(1.0) / float2(int3(_1701.get_width(), _1701.get_height(), _1701.get_array_size()).xy);
                        bool _14478;
                        float _14487;
                        int _14462 = 0;
                        for (;;)
                        {
                            if (_14462 < _317._m29[_14428]._m3)
                            {
                                int _10701 = _14462 / 4;
                                int _10703 = spvSMod(_14462, 4);
                                float4 _10719 = _317._m29[_14428]._m7[_14462] * float4(_3128._m0 + (_10487 * _317._m29[_14428]._m2[_10701][_10703]), 1.0);
                                float _10722 = _10719.x * 0.5;
                                float _10723 = _10722 + 0.5;
                                float _10726 = _10719.y * 0.5;
                                float _10727 = 0.5 - _10726;
                                float _10729 = _10719.z;
                                float3 _10730 = float3(_10723, _10727, _10729);
                                float _10746 = _10618.x * 2.0;
                                float _10747 = fast::min(fast::min(_10723, _10727), fast::min(0.5 - _10722, _10726 + 0.5)) - _10746;
                                if ((isunordered(_10747, 0.0) || _10747 < 0.0))
                                {
                                    _14462++;
                                    continue;
                                }
                                float _10795 = float(_317._m29[_14428]._m4 + _14462);
                                int _14463;
                                float _14464;
                                _14464 = 0.0;
                                _14463 = -1;
                                float _14485;
                                for (; _14463 <= 1; _14464 = _14485, _14463++)
                                {
                                    _14485 = _14464;
                                    for (int _14483 = -1; _14483 <= 1; )
                                    {
                                        float4 _10822 = float4(_10730.xy + (float2(float(_14463), float(_14483)) * _10618), _10795, _10729);
                                        _14485 += _1701.sample_compare(_1701Smplr, _10822.xy, uint(rint(_10822.z)), _10729);
                                        _14483++;
                                        continue;
                                    }
                                }
                                float _10836 = _14464 * 0.111111111938953399658203125;
                                int _10767 = _14462 + 1;
                                bool _10773 = _317._m29[_14428]._m6 > 0.0;
                                float _14465;
                                if ((_10767 == _317._m29[_14428]._m3) && _10773)
                                {
                                    _14465 = mix(1.0, _10836, fast::clamp(_10747 / _317._m29[_14428]._m6, 0.0, 1.0));
                                }
                                else
                                {
                                    _14465 = _10836;
                                }
                                float _10643 = _10747 * 10.0;
                                bool _10645 = _10643 < 1.0;
                                bool _10652;
                                if (_10645)
                                {
                                    _10652 = _10767 < _317._m29[_14428]._m3;
                                }
                                else
                                {
                                    _10652 = _10645;
                                }
                                float _14475;
                                if (_10652)
                                {
                                    float4 _10861 = _317._m29[_14428]._m7[_10767] * float4(_3128._m0 + (_10487 * _317._m29[_14428]._m2[_10767 / 4][spvSMod(_10767, 4)]), 1.0);
                                    float _10864 = _10861.x * 0.5;
                                    float _10865 = _10864 + 0.5;
                                    float _10868 = _10861.y * 0.5;
                                    float _10869 = 0.5 - _10868;
                                    float _10871 = _10861.z;
                                    float3 _10872 = float3(_10865, _10869, _10871);
                                    float _10889 = fast::min(fast::min(_10865, _10869), fast::min(0.5 - _10864, _10868 + 0.5)) - _10746;
                                    float _14476;
                                    if (_10889 >= 0.0)
                                    {
                                        float _10937 = float(_317._m29[_14428]._m4 + _10767);
                                        int _14470;
                                        float _14471;
                                        _14471 = 0.0;
                                        _14470 = -1;
                                        float _14482;
                                        for (; _14470 <= 1; _14471 = _14482, _14470++)
                                        {
                                            _14482 = _14471;
                                            for (int _14480 = -1; _14480 <= 1; )
                                            {
                                                float4 _10964 = float4(_10872.xy + (float2(float(_14470), float(_14480)) * _10618), _10937, _10871);
                                                _14482 += _1701.sample_compare(_1701Smplr, _10964.xy, uint(rint(_10964.z)), _10871);
                                                _14480++;
                                                continue;
                                            }
                                        }
                                        float _10978 = _14471 * 0.111111111938953399658203125;
                                        float _14472;
                                        if (((_14462 + 2) == _317._m29[_14428]._m3) && _10773)
                                        {
                                            _14472 = mix(1.0, _10978, fast::clamp(_10889 / _317._m29[_14428]._m6, 0.0, 1.0));
                                        }
                                        else
                                        {
                                            _14472 = _10978;
                                        }
                                        _14476 = mix(_14472, _14465, _10643);
                                    }
                                    else
                                    {
                                        float _14477;
                                        if (_10773)
                                        {
                                            _14477 = mix(1.0, _14465, _10643);
                                        }
                                        else
                                        {
                                            _14477 = _14465;
                                        }
                                        _14476 = _14477;
                                    }
                                    _14475 = _14476;
                                }
                                else
                                {
                                    _14475 = _14465;
                                }
                                _14487 = _14475;
                                _14478 = true;
                                break;
                            }
                            else
                            {
                                _14487 = _14491;
                                _14478 = false;
                                break;
                            }
                        }
                        if (_14478)
                        {
                            _14486 = _14487;
                            break;
                        }
                        _14486 = 1.0;
                        break;
                    } while(false);
                    float _10493 = _14509 * _14486;
                    if (_10493 <= 0.0)
                    {
                        _15673 = _14486;
                        _15619 = _14430;
                        _15618 = _14429;
                        continue;
                    }
                    float3 _10998 = (_317._m29[_14428]._m1.xyz * _317._m29[_14428]._m1.w) * _317._m13;
                    float3 _11011 = powr(fast::max(mix(float3(dot(_10998, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _10998, float3(_317._m14)), float3(0.0)), float3(2.2000000476837158203125));
                    _15673 = _14486;
                    _15619 = _14430 + ((_11011 * _14459) * _10493);
                    _15618 = _14429 + (((_11011 * _10493) * _14333.xyz) * powr(fast::max(0.0, dot(fast::normalize(_10447 + _3133), _14334)), _14333.w));
                }
                float4 _3419 = out.m_3122;
                float3 _11059 = powr(fast::max((powr(fast::max(_3419.xyz, float3(0.0)), float3(2.2000000476837158203125)) * mix(float3(1.0), (_14416 * (1.0 - (in.m_3067 * _317._m16))) + _14430, float3(_991._m19))) + (_14429 * _991._m19), float3(0.0)), float3(0.4545454680919647216796875));
                out.m_3122.x = _11059.x;
                out.m_3122.y = _11059.y;
                out.m_3122.z = _11059.z;
            }
            if ((_991._m14 & 262144) == 262144)
            {
                float4 _3445 = out.m_3122;
                float3 _3447 = _3445.xyz + (_14199.xyz * _991._m20);
                out.m_3122.x = _3447.x;
                out.m_3122.y = _3447.y;
                out.m_3122.z = _3447.z;
            }
            float4 _3455 = out.m_3122;
            float4 _14457;
            do
            {
                float _11192 = _317._m6.w * _317._m34;
                float3 _11266 = transpose(float3x3(_317._m2[0].xyz, _317._m2[1].xyz, _317._m2[2].xyz)) * _317._m2[3].xyz;
                float3 _11267 = -_11266;
                float _11219 = _11267.z;
                float _11223 = fast::min(_11219, _3128._m0.z);
                float _11227 = fast::max(_11219, _3128._m0.z);
                float _11230 = _11227 - _11223;
                float _14434;
                if (_11230 > 1.0)
                {
                    _14434 = ((fast::min(_11227, _317._m35) - fast::min(_11223, _317._m35)) + (_317._m37 * (exp((-fast::max(fast::max(_11223, _317._m35) - _317._m35, 0.0)) / _317._m37) - exp((-fast::max(fast::max(_11227, _317._m35) - _317._m35, 0.0)) / _317._m37)))) / _11230;
                }
                else
                {
                    _14434 = exp((-fast::max((0.5 * (_11223 + _11227)) - _317._m35, 0.0)) / _317._m37);
                }
                float _11206 = _11192 * smoothstep(_317._m7.x, fast::max(_317._m7.y, _317._m7.x + 1.0), _3138 * mix(_14434, 1.0, _317._m36));
                float _14439;
                do
                {
                    if (_317._m6.w <= 0.0)
                    {
                        _14439 = 0.0;
                        break;
                    }
                    float _14435;
                    do
                    {
                        if (_317._m28.y <= 0.0)
                        {
                            _14435 = 0.0;
                            break;
                        }
                        _14435 = smoothstep(_317._m28.x, fast::max(_317._m28.y, _317._m28.x + 1.0), distance(_11267, _3128._m0));
                        break;
                    } while(false);
                    float _14438;
                    do
                    {
                        if (_317._m7.w <= 0.0)
                        {
                            _14438 = 0.0;
                            break;
                        }
                        float _14437;
                        _14437 = 0.0;
                        for (int _14436 = 0; _14436 < 16; )
                        {
                            float2 _11434 = mix(_11267.xy, _3128._m0.xy, float2((float(_14436) + 0.5) * 0.0625));
                            float2 _11445 = fast::min(_11434 - _317._m8.xy, _317._m8.zw - _11434);
                            _14437 += (1.0 - smoothstep(0.0, _317._m7.w, fast::min(_11445.x, _11445.y)));
                            _14436++;
                            continue;
                        }
                        _14438 = 1.0 - exp(-(((_14437 * 0.375) * distance(_11267.xy, _3128._m0.xy)) / _317._m7.w));
                        break;
                    } while(false);
                    _14439 = _317._m6.w * fast::max(_14435, _14438);
                    break;
                } while(false);
                float _14446;
                if ((_991._m14 & 16777216) == 16777216)
                {
                    _14446 = 1.0 - smoothstep(_991._m24, _991._m25, _3138);
                }
                else
                {
                    _14446 = 1.0;
                }
                if ((_991._m14 & 67108864) == 67108864)
                {
                    float3 _11101 = mix(_3455.xyz, _317._m6.xyz, float3(_11206));
                    float4 _14150;
                    _14150.x = _11101.x;
                    _14150.y = _11101.y;
                    _14150.z = _11101.z;
                    float3 _11485 = fast::normalize(_3128._m0 + _11266);
                    float4 _11519 = _890.sample(_890Smplr, float3(-_11485.x, _11485.yz));
                    float _11542 = fast::max(dot(_11485, _317._m31.xyz), 0.0);
                    float _11546 = 1.0 - abs(_11485.z);
                    float _14452;
                    do
                    {
                        if (_317._m7.z <= 0.0)
                        {
                            _14452 = 0.0;
                            break;
                        }
                        float3 _11601 = fast::normalize(_11485);
                        float _11603 = _11601.z;
                        float _14451;
                        if (_11603 > 0.0)
                        {
                            _14451 = fast::clamp((fast::max(_317._m35 - _11219, 0.0) + (_317._m37 * exp((-fast::max(fast::max(_11219, _317._m35) - _317._m35, 0.0)) / _317._m37))) / (_11603 * _317._m7.y), 0.0, 1.0);
                        }
                        else
                        {
                            _14451 = 1.0;
                        }
                        _14452 = (_11192 * (1.0 - smoothstep(0.0, _317._m7.z, _11603))) * mix(_14451, 1.0, _317._m36);
                        break;
                    } while(false);
                    _14457 = float4(mix(_14150.xyz, mix((_11519.xyz * _317._m30.xyz) + (_317._m33.xyz * ((((((_11542 * _11542) * _11542) * _11542) * _11546) * _11546) + (0.5 * powr(_11542, 64.0)))), _317._m6.xyz, float3(fast::max(_14452, _317._m6.w * _317._m30.w))), float3(_14439)), _3455.w * _14446);
                    break;
                }
                float4 _14458;
                if (_991._m26 < 0.0)
                {
                    if (_14446 < 0.5)
                    {
                        discard_fragment();
                    }
                    float3 _11142 = mix(_3455.xyz, _317._m6.xyz, float3(_11206));
                    float4 _14172 = _3455;
                    _14172.x = _11142.x;
                    _14172.y = _11142.y;
                    _14172.z = _11142.z;
                    float3 _11686 = fast::normalize(_3128._m0 + _11266);
                    float4 _11720 = _890.sample(_890Smplr, float3(-_11686.x, _11686.yz));
                    float _11743 = fast::max(dot(_11686, _317._m31.xyz), 0.0);
                    float _11747 = 1.0 - abs(_11686.z);
                    float _14448;
                    do
                    {
                        if (_317._m7.z <= 0.0)
                        {
                            _14448 = 0.0;
                            break;
                        }
                        float3 _11802 = fast::normalize(_11686);
                        float _11804 = _11802.z;
                        float _14447;
                        if (_11804 > 0.0)
                        {
                            _14447 = fast::clamp((fast::max(_317._m35 - _11219, 0.0) + (_317._m37 * exp((-fast::max(fast::max(_11219, _317._m35) - _317._m35, 0.0)) / _317._m37))) / (_11804 * _317._m7.y), 0.0, 1.0);
                        }
                        else
                        {
                            _14447 = 1.0;
                        }
                        _14448 = (_11192 * (1.0 - smoothstep(0.0, _317._m7.z, _11804))) * mix(_14447, 1.0, _317._m36);
                        break;
                    } while(false);
                    float3 _11155 = mix(_14172.xyz, mix((_11720.xyz * _317._m30.xyz) + (_317._m33.xyz * ((((((_11743 * _11743) * _11743) * _11743) * _11747) * _11747) + (0.5 * powr(_11743, 64.0)))), _317._m6.xyz, float3(fast::max(_14448, _317._m6.w * _317._m30.w))), float3(_14439));
                    float4 _14185 = _14172;
                    _14185.x = _11155.x;
                    _14185.y = _11155.y;
                    _14185.z = _11155.z;
                    _14458 = _14185;
                }
                else
                {
                    _14458 = mix(float4(_991._m26, _991._m26, _991._m26, _991._m27), _3455, float4(((1.0 - _11206) * (1.0 - _14439)) * _14446));
                }
                _14457 = _14458;
                break;
            } while(false);
            out.m_3122 = _14457;
        }
        if (_317._m26 == 1)
        {
            float3 _15123;
            do
            {
                int3 _11931 = clamp(int3(floor(((_3128._m0 - _317._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_317._m5._m3.xyz) - int3(1));
                int _11958 = (((((_11931.z * int(_317._m5._m3.y)) + _11931.y) * int(_317._m5._m3.x)) + _11931.x) * 2) + 1;
                if (_1319._m0[_11958] < 3)
                {
                    _15123 = float3(0.0, 0.20000000298023223876953125, 1.0);
                    break;
                }
                else
                {
                    if (_1319._m0[_11958] < 6)
                    {
                        _15123 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                        break;
                    }
                    else
                    {
                        if (_1319._m0[_11958] < 9)
                        {
                            _15123 = float3(1.0, 0.60000002384185791015625, 0.0);
                            break;
                        }
                    }
                }
                _15123 = float3(1.0, 0.100000001490116119384765625, 0.0);
                break;
            } while(false);
            out.m_3122.x = _15123.x;
            out.m_3122.y = _15123.y;
            out.m_3122.z = _15123.z;
        }
        break;
    } while(false);
    return out;
}


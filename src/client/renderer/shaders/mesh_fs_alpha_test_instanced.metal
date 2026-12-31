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

constant float _14211 = {};
constant float3 _14220 = {};
constant float4 _14245 = {};
constant float4 _15854 = {};

constant spvUnsafeArray<float2, 16> _2322 = spvUnsafeArray<float2, 16>({ float2(0.2770744860172271728515625, 0.69514548778533935546875), float2(-0.59327852725982666015625, -0.1203283965587615966796875), float2(0.449474990367889404296875, 0.246909797191619873046875), float2(-0.1460638940334320068359375, -0.5679666996002197265625), float2(0.64004981517791748046875, -0.407194793224334716796875), float2(-0.3631913959980010986328125, 0.79357779026031494140625), float2(0.124885700643062591552734375, -0.897523820400238037109375), float2(-0.7720317840576171875, 0.443845808506011962890625), float2(0.88518059253692626953125, 0.1653372943401336669921875), float2(-0.52380120754241943359375, -0.726029574871063232421875), float2(0.3642682135105133056640625, 0.596805393695831298828125), float2(-0.833170115947723388671875, -0.33283460140228271484375), float2(0.552725970745086669921875, -0.698580920696258544921875), float2(-0.24071229994297027587890625, 0.3153156936168670654296875), float2(0.72694051265716552734375, -0.14306400716304779052734375), float2(-0.64446747303009033203125, 0.64446747303009033203125) });

struct main0_out
{
    float4 m_3119 [[color(0)]];
    float m_3078 [[color(1)]];
};

struct main0_in
{
    float3 m_3125_m0 [[user(locn0)]];
    float3 m_3125_m1 [[user(locn1)]];
    float3 m_3125_m2 [[user(locn2)]];
    float3 m_3125_m3 [[user(locn3)]];
    float3 m_3125_m4 [[user(locn4)]];
    float3 m_3125_m5 [[user(locn5)]];
    float2 m_3125_m6 [[user(locn6)]];
    float3 m_3125_m7 [[user(locn7)]];
    float4 m_3125_m8 [[user(locn8)]];
    float3 m_3125_m9 [[user(locn9)]];
    float3 m_3125_m10 [[user(locn10)]];
    float m_3125_m11 [[user(locn11)]];
    float m_3083 [[user(locn12), flat]];
    float m_3067 [[user(locn13)]];
};

fragment main0_out main0(main0_in in [[stage_in]], constant _315& _317 [[buffer(0)]], constant _2742& _2744 [[buffer(1)]], constant _989& _991 [[buffer(2)]], const device _2705& _2707 [[buffer(3)]], const device _2735& _2737 [[buffer(4)]], const device _1317& _1319 [[buffer(5)]], const device _1334& _1336 [[buffer(6)]], texture2d_array<float> _967 [[texture(0)]], depth2d<float> _2055 [[texture(1)]], depth2d<float> _2066 [[texture(2)]], depth2d<float> _2077 [[texture(3)]], depth2d<float> _2088 [[texture(4)]], depth2d<float> _2099 [[texture(5)]], depth2d<float> _2106 [[texture(6)]], texture3d<float> _1393 [[texture(7)]], texture3d<float> _1408 [[texture(8)]], texturecube<float> _890 [[texture(9)]], texture2d<float> _1106 [[texture(10)]], texture2d<float> _1110 [[texture(11)]], depth2d_array<float> _1701 [[texture(12)]], texture2d<float> _1586 [[texture(13)]], sampler _967Smplr [[sampler(0)]], sampler _2055Smplr [[sampler(1)]], sampler _2066Smplr [[sampler(2)]], sampler _2077Smplr [[sampler(3)]], sampler _2088Smplr [[sampler(4)]], sampler _2099Smplr [[sampler(5)]], sampler _2106Smplr [[sampler(6)]], sampler _1393Smplr [[sampler(7)]], sampler _1408Smplr [[sampler(8)]], sampler _890Smplr [[sampler(9)]], sampler _1106Smplr [[sampler(10)]], sampler _1110Smplr [[sampler(11)]], sampler _1701Smplr [[sampler(12)]], sampler _1586Smplr [[sampler(13)]], float4 gl_FragCoord [[position]])
{
    main0_out out = {};
    _249 _3125 = {};
    _3125._m0 = in.m_3125_m0;
    _3125._m1 = in.m_3125_m1;
    _3125._m2 = in.m_3125_m2;
    _3125._m3 = in.m_3125_m3;
    _3125._m4 = in.m_3125_m4;
    _3125._m5 = in.m_3125_m5;
    _3125._m6 = in.m_3125_m6;
    _3125._m7 = in.m_3125_m7;
    _3125._m8 = in.m_3125_m8;
    _3125._m9 = in.m_3125_m9;
    _3125._m10 = in.m_3125_m10;
    _3125._m11 = in.m_3125_m11;
    do
    {
        out.m_3078 = gl_FragCoord.z;
        bool _3085 = in.m_3083 > 0.0;
        bool _3094;
        if (_3085)
        {
            _3094 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy, float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) < in.m_3083;
        }
        else
        {
            _3094 = _3085;
        }
        if (_3094)
        {
            discard_fragment();
        }
        bool _3099 = in.m_3083 < 0.0;
        bool _3109;
        if (_3099)
        {
            _3109 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy, float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) >= (1.0 + in.m_3083);
        }
        else
        {
            _3109 = _3099;
        }
        if (_3109)
        {
            discard_fragment();
        }
        if (_317._m25 != 0)
        {
            out.m_3119 = float4(1.0);
            break;
        }
        float3 _3130 = fast::normalize(-_3125._m2);
        float _3135 = length(_3125._m2);
        if (_991._m14 == 0)
        {
            float3 _3571 = float3(_3125._m6, 0.0);
            float4 _3572 = _967.sample(_967Smplr, _3571.xy, uint(rint(_3571.z)));
            if ((_991._m7 & 1024) == 1024)
            {
                if (_3572.w < _991._m8)
                {
                    discard_fragment();
                }
            }
            float4 _14937;
            do
            {
                if (int3(_967.get_width(), _967.get_height(), _967.get_array_size()).z < 4)
                {
                    _14937 = float4(0.0);
                    break;
                }
                float3 _3589 = float3(_3125._m6, 3.0);
                _14937 = _967.sample(_967Smplr, _3589.xy, uint(rint(_3589.z)));
                break;
            } while(false);
            float3 _3180 = _3572.xyz * (1.0 - _14937.w);
            _3572.x = _3180.x;
            _3572.y = _3180.y;
            _3572.z = _3180.z;
            float3 _3199 = _3572.xyz + ((_991._m31[0] * _14937.x).xyz * _14937.w);
            float4 _13627 = _3572;
            _13627.x = _3199.x;
            _13627.y = _3199.y;
            _13627.z = _3199.z;
            float3 _3218 = _13627.xyz + ((_991._m31[1] * _14937.y).xyz * _14937.w);
            float4 _13635 = _13627;
            _13635.x = _3218.x;
            _13635.y = _3218.y;
            _13635.z = _3218.z;
            float3 _3237 = _13635.xyz + ((_991._m31[2] * _14937.z).xyz * _14937.w);
            float4 _13643 = _13635;
            _13643.x = _3237.x;
            _13643.y = _3237.y;
            _13643.z = _3237.z;
            float4 _14942;
            if (_317._m26 == 2)
            {
                float3 _14940;
                do
                {
                    int3 _3652 = clamp(int3(floor(((_3125._m0 - _317._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_317._m5._m3.xyz) - int3(1));
                    int _3679 = (((((_3652.z * int(_317._m5._m3.y)) + _3652.y) * int(_317._m5._m3.x)) + _3652.x) * 2) + 1;
                    if (_1319._m0[_3679] < 3)
                    {
                        _14940 = float3(0.0, 0.20000000298023223876953125, 1.0);
                        break;
                    }
                    else
                    {
                        if (_1319._m0[_3679] < 6)
                        {
                            _14940 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                            break;
                        }
                        else
                        {
                            if (_1319._m0[_3679] < 9)
                            {
                                _14940 = float3(1.0, 0.60000002384185791015625, 0.0);
                                break;
                            }
                        }
                    }
                    _14940 = float3(1.0, 0.100000001490116119384765625, 0.0);
                    break;
                } while(false);
                float3 _3601 = _14940 * (0.5 + dot(_13643.xyz, float3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625)));
                float4 _13652 = _13643;
                _13652.x = _3601.x;
                _13652.y = _3601.y;
                _13652.z = _3601.z;
                _14942 = _13652;
            }
            else
            {
                _14942 = _13643;
            }
            out.m_3119 = _14942 * _3125._m8;
            float _3715 = fast::clamp((_3135 - _317._m17) * 0.0078125, 0.0, 1.0);
            bool _3720 = _3715 < 1.0;
            float4 _15014;
            float3 _15015;
            if ((_317._m27 > 0) || _3720)
            {
                float4 _15008;
                float3 _15009;
                if ((_991._m14 & 131072) == 131072)
                {
                    _15009 = fast::normalize(_3125._m3);
                    _15008 = float4(_14942.xyz, powr(1.0 + _991._m11, 4.0));
                }
                else
                {
                    float3 _3852 = float3(_3125._m6, 1.0);
                    float3 _3863 = float3(_991._m9, _991._m9, 1.0);
                    float3 _3887 = float3(_3125._m6, 2.0);
                    float4 _3888 = _967.sample(_967Smplr, _3887.xy, uint(rint(_3887.z)));
                    float2 _3920;
                    _3920.x = _967.calculate_clamped_lod(_967Smplr, _3125._m6);
                    _3920.y = _967.calculate_unclamped_lod(_967Smplr, _3125._m6);
                    float _3942 = powr(1.0 + (_991._m11 * _3888.w), 4.0);
                    _15009 = fast::normalize(float3x3(_3125._m4, _3125._m5, _3125._m3) * (((_967.sample(_967Smplr, _3852.xy, uint(rint(_3852.z))).xyz * 2.0) - float3(1.0)) * _3863));
                    _15008 = float4(_3888.xyz * _991._m10, _3942 * fast::min(1.0 / (1.0 + (_3942 * ((1.0 / fast::clamp(length(((_967.sample(_967Smplr, _3852.xy, uint(rint(_3852.z)), level(0.0)).xyz * 2.0) - float3(1.0)) * _3863), 0.0, 1.0)) - 1.0))), 1.0 / (1.0 + (_3942 * ((1.0 / fast::clamp(length(((_967.sample(_967Smplr, _3852.xy, uint(rint(_3852.z)), level(fast::max(1.0, _3920.x))).xyz * 2.0) - float3(1.0)) * _3863), 0.0, 1.0)) - 1.0)))));
                }
                float3 _3994 = powr(fast::max(_15008.xyz, float3(0.0)), float3(2.2000000476837158203125));
                float4 _13667 = _15008;
                _13667.x = _3994.x;
                _13667.y = _3994.y;
                _13667.z = _3994.z;
                _15015 = _15009;
                _15014 = _13667;
            }
            else
            {
                _15015 = _14220;
                _15014 = _14245;
            }
            float3 _15095;
            float3 _15096;
            float3 _15097;
            if (_3720)
            {
                float _4002 = fract(sin(dot(_3125._m0, float3(12.98980045318603515625, 78.233001708984375, 45.16400146484375))) * 43758.546875) * 6.28318500518798828125;
                float _3735 = sin(_4002);
                float _3737 = cos(_4002);
                float3 _4117 = fast::normalize(_3125._m1);
                float _4138 = 0.5 * _4117.z;
                float4 _4176 = _1408.sample(_1408Smplr, _3125._m7);
                float4 _4183 = _1408.sample(_1408Smplr, _3125._m7);
                float _4148 = fast::max(0.25, _4176.y) * (1.0 - (_4183.x * _317._m16));
                float3 _15026;
                _15026 = float3(0.0);
                for (int _15025 = 0; _15025 < _317._m27; )
                {
                    float3 _4236 = (_317._m29[_15025]._m1.xyz * _317._m29[_15025]._m1.w) * _317._m13;
                    _15026 += (powr(fast::max(mix(float3(dot(_4236, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _4236, float3(_317._m14)), float3(0.0)), float3(2.2000000476837158203125)) * fast::max(_317._m29[_15025]._m0.z, 0.0));
                    _15025++;
                    continue;
                }
                float3 _4171 = (powr(fast::max((powr(float3(2.0) + _890.sample(_890Smplr, _4117, level(6.0)).xyz, float3(2.0)) * float3(_317._m12)) * _4148, float3(0.0)), float3(2.2000000476837158203125)) * mix(0.5, 1.0, 0.5 + _4138)) + (((_15026 * float3(0.1500000059604644775390625, 0.1599999964237213134765625, 0.0900000035762786865234375)) * powr(fast::max(float3(_4148), float3(0.0)), float3(2.2000000476837158203125))) * (0.5 - _4138));
                float3 _15038;
                float3 _15041;
                if (_317._m23 == 0)
                {
                    int3 _4277 = clamp(int3(floor(((_3125._m0 - _317._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_317._m5._m3.xyz) - int3(1));
                    int _4298 = ((((_4277.z * int(_317._m5._m3.y)) + _4277.y) * int(_317._m5._m3.x)) + _4277.x) * 2;
                    int _4304 = _4298 + 1;
                    float3 _15039;
                    float3 _15042;
                    _15042 = float3(0.0);
                    _15039 = float3(0.0);
                    float3 _15572;
                    float3 _15573;
                    for (int _15027 = 0; _15027 < _1319._m0[_4304]; _15042 = _15573, _15039 = _15572, _15027++)
                    {
                        int _4047 = _1319._m0[_4298] + _15027;
                        do
                        {
                            float3 _4341 = _2707._m1[_1336._m0[_4047]]._m0.xyz - _3125._m0;
                            float _4350 = fast::clamp(1.0 - (length(_4341) / _2707._m1[_1336._m0[_4047]]._m0.w), 0.0, 1.0);
                            if (_4350 <= 0.0)
                            {
                                _15573 = _15042;
                                _15572 = _15039;
                                break;
                            }
                            float3 _4364 = fast::normalize(_317._m2 * float4(_4341, 0.0)).xyz;
                            float _4379 = dot(_4364, _15015);
                            float _15420;
                            if ((((_991._m7 & 112) != int(0u)) || ((_991._m7 & 8) != int(0u))) || (_991._m14 != 0))
                            {
                                _15420 = abs(_4379);
                            }
                            else
                            {
                                _15420 = fast::max(0.0, _4379);
                            }
                            if ((_4350 * _15420) <= 0.0)
                            {
                                _15573 = _15042;
                                _15572 = _15039;
                                break;
                            }
                            float3 _4451 = (_2707._m1[_1336._m0[_4047]]._m1.xyz * _2707._m1[_1336._m0[_4047]]._m1.w) * _317._m13;
                            float3 _4464 = powr(fast::max(mix(float3(dot(_4451, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _4451, float3(_317._m14)) * _4350, float3(0.0)), float3(2.2000000476837158203125));
                            float _15478;
                            do
                            {
                                if (_2707._m1[_1336._m0[_4047]]._m2.x < 0.0)
                                {
                                    _15478 = 1.0;
                                    break;
                                }
                                float2 _4527 = float2(int2(_2055.get_width(), _2055.get_height()));
                                float2 _4534 = _2707._m1[_1336._m0[_4047]]._m2 / _4527;
                                float3 _4544 = _3125._m0 - _2707._m1[_1336._m0[_4047]]._m0.xyz;
                                float _4556 = ((_2707._m1[_1336._m0[_4047]]._m0.w * 3.0) * (length(_4544) / _2707._m1[_1336._m0[_4047]]._m0.w)) * 0.004999999888241291046142578125;
                                float3 _4578 = (_3125._m0 + ((_3125._m1 * _4556) * (1.0 - fast::max(dot(_3125._m1, fast::normalize(-_4544)), 0.0)))) - _2707._m1[_1336._m0[_4047]]._m0.xyz;
                                float _4584 = length(_4578) / _2707._m1[_1336._m0[_4047]]._m0.w;
                                float3 _4715 = abs(_4578);
                                float _4717 = _4715.x;
                                float _4719 = _4715.y;
                                bool _4720 = _4717 >= _4719;
                                bool _4728;
                                if (_4720)
                                {
                                    _4728 = _4717 >= _4715.z;
                                }
                                else
                                {
                                    _4728 = _4720;
                                }
                                int _15423;
                                if (_4728)
                                {
                                    _15423 = (_4578.x > 0.0) ? 0 : 1;
                                }
                                else
                                {
                                    bool _4754 = _4719 >= _4717;
                                    bool _4762;
                                    if (_4754)
                                    {
                                        _4762 = _4719 >= _4715.z;
                                    }
                                    else
                                    {
                                        _4762 = _4754;
                                    }
                                    int _15425;
                                    if (_4762)
                                    {
                                        _15425 = (_4578.y > 0.0) ? 2 : 3;
                                    }
                                    else
                                    {
                                        _15425 = (_4578.z > 0.0) ? 4 : 5;
                                    }
                                    _15423 = _15425;
                                }
                                float3 _15428;
                                float3 _15433;
                                if (_15423 == 0)
                                {
                                    _15433 = float3(0.0, -1.0, 0.0);
                                    _15428 = float3(0.0, 0.0, -1.0);
                                }
                                else
                                {
                                    float3 _15429;
                                    float3 _15434;
                                    if (_15423 == 1)
                                    {
                                        _15434 = float3(0.0, -1.0, 0.0);
                                        _15429 = float3(0.0, 0.0, 1.0);
                                    }
                                    else
                                    {
                                        float3 _15430;
                                        float3 _15435;
                                        if (_15423 == 2)
                                        {
                                            _15435 = float3(0.0, 0.0, 1.0);
                                            _15430 = float3(1.0, 0.0, 0.0);
                                        }
                                        else
                                        {
                                            bool _4826 = _15423 == 3;
                                            float3 _15431;
                                            if (_4826)
                                            {
                                                _15431 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                _15431 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_15423 == 4));
                                            }
                                            _15435 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_4826));
                                            _15430 = _15431;
                                        }
                                        _15434 = _15435;
                                        _15429 = _15430;
                                    }
                                    _15433 = _15434;
                                    _15428 = _15429;
                                }
                                float2 _4596 = float2(0.5) / _4527;
                                float2 _4599 = _4534 + _4596;
                                float2 _4605 = (_4534 + float2(0.03125)) - _4596;
                                float _4612 = _4350 * fast::clamp(1.0 - (_3135 * 0.00048828125), 0.0, 1.0);
                                int _15438;
                                if (_4612 > 0.300000011920928955078125)
                                {
                                    _15438 = 1;
                                }
                                else
                                {
                                    _15438 = (_4612 > 0.100000001490116119384765625) ? 2 : 4;
                                }
                                int _4625 = max(1, (_317._m18 / _15438));
                                float _15440;
                                _15440 = 0.0;
                                float _4699;
                                for (int _15439 = 0; _15439 < _4625; _15440 = _4699, _15439++)
                                {
                                    float3 _4671 = _4578 + (((_15428 * ((_3737 * _2322[_15439].x) - (_3735 * _2322[_15439].y))) - (_15433 * ((_3735 * _2322[_15439].x) + (_3737 * _2322[_15439].y)))) * _4556);
                                    float3 _4843 = abs(_4671);
                                    float _4845 = _4843.x;
                                    float _4847 = _4843.y;
                                    bool _4848 = _4845 >= _4847;
                                    bool _4856;
                                    if (_4848)
                                    {
                                        _4856 = _4845 >= _4843.z;
                                    }
                                    else
                                    {
                                        _4856 = _4848;
                                    }
                                    float _15441;
                                    float _15446;
                                    float _15451;
                                    int _15456;
                                    if (_4856)
                                    {
                                        bool _4862 = _4671.x > 0.0;
                                        float _15442;
                                        if (_4862)
                                        {
                                            _15442 = -_4671.z;
                                        }
                                        else
                                        {
                                            _15442 = _4671.z;
                                        }
                                        _15456 = _4862 ? 0 : 1;
                                        _15451 = _4845;
                                        _15446 = -_4671.y;
                                        _15441 = _15442;
                                    }
                                    else
                                    {
                                        bool _4882 = _4847 >= _4845;
                                        bool _4890;
                                        if (_4882)
                                        {
                                            _4890 = _4847 >= _4843.z;
                                        }
                                        else
                                        {
                                            _4890 = _4882;
                                        }
                                        float _15443;
                                        float _15448;
                                        float _15453;
                                        int _15458;
                                        if (_4890)
                                        {
                                            bool _4896 = _4671.y > 0.0;
                                            float _15449;
                                            if (_4896)
                                            {
                                                _15449 = _4671.z;
                                            }
                                            else
                                            {
                                                _15449 = -_4671.z;
                                            }
                                            _15458 = _4896 ? 2 : 3;
                                            _15453 = _4847;
                                            _15448 = _15449;
                                            _15443 = _4671.x;
                                        }
                                        else
                                        {
                                            bool _4914 = _4671.z > 0.0;
                                            float _15445;
                                            if (_4914)
                                            {
                                                _15445 = _4671.x;
                                            }
                                            else
                                            {
                                                _15445 = -_4671.x;
                                            }
                                            _15458 = _4914 ? 4 : 5;
                                            _15453 = _4843.z;
                                            _15448 = -_4671.y;
                                            _15443 = _15445;
                                        }
                                        _15456 = _15458;
                                        _15451 = _15453;
                                        _15446 = _15448;
                                        _15441 = _15443;
                                    }
                                    float2 _4939 = (float2(_15441, _15446) / float2(2.0 * _15451)) + float2(0.5);
                                    _4939.y = 1.0 - _4939.y;
                                    float3 _4695 = float3(fast::clamp(_4534 + (_4939 * float2(0.03125)), _4599, _4605), _4584);
                                    float _15461;
                                    do
                                    {
                                        if (_15456 == 0)
                                        {
                                            _15461 = _2055.sample_compare(_2055Smplr, _4695.xy, _4584);
                                            break;
                                        }
                                        else
                                        {
                                            if (_15456 == 1)
                                            {
                                                _15461 = _2066.sample_compare(_2066Smplr, _4695.xy, _4584);
                                                break;
                                            }
                                            else
                                            {
                                                if (_15456 == 2)
                                                {
                                                    _15461 = _2077.sample_compare(_2077Smplr, _4695.xy, _4584);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_15456 == 3)
                                                    {
                                                        _15461 = _2088.sample_compare(_2088Smplr, _4695.xy, _4584);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_15456 == 4)
                                                        {
                                                            _15461 = _2099.sample_compare(_2099Smplr, _4695.xy, _4584);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            _15461 = _2106.sample_compare(_2106Smplr, _4695.xy, _4584);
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
                                    _4699 = _15440 + _15461;
                                }
                                _15478 = _15440 / float(_4625);
                                break;
                            } while(false);
                            if (_15478 <= 0.0)
                            {
                                _15573 = _15042;
                                _15572 = _15039;
                                break;
                            }
                            _15573 = _15042 + ((_4464 * _15420) * _15478);
                            _15572 = _15039 + (((_4464 * _15478) * _15014.xyz) * powr(fast::max(0.0, dot(fast::normalize(_4364 + _3130), _15015)), _15014.w));
                            break;
                        } while(false);
                    }
                    _15041 = _15042;
                    _15038 = _15039;
                }
                else
                {
                    _15041 = float3(0.0);
                    _15038 = float3(0.0);
                }
                float3 _15037;
                float3 _15040;
                _15040 = _15041;
                _15037 = _15038;
                spvUnsafeArray<uint4, 4> _4015;
                float3 _15674;
                float3 _15675;
                for (int _15028 = 0; _15028 < _2737._m0; _15040 = _15675, _15037 = _15674, _15028++)
                {
                    _4015[0] = _2744._m0[0u];
                    _4015[1] = _2744._m0[1u];
                    _4015[2] = _2744._m0[2u];
                    _4015[3] = _2744._m0[3u];
                    if ((_4015[_15028 >> 7][(_15028 >> 5) & 3] & (1u << uint(_15028 & 31))) != 0u)
                    {
                        float3 _15392;
                        float3 _15393;
                        do
                        {
                            float3 _5065 = _2737._m1[_15028]._m0.xyz - _3125._m0;
                            float _5074 = fast::clamp(1.0 - (length(_5065) / _2737._m1[_15028]._m0.w), 0.0, 1.0);
                            if (_5074 <= 0.0)
                            {
                                _15393 = _15040;
                                _15392 = _15037;
                                break;
                            }
                            float3 _5088 = fast::normalize(_317._m2 * float4(_5065, 0.0)).xyz;
                            float _5103 = dot(_5088, _15015);
                            float _15240;
                            if ((((_991._m7 & 112) != int(0u)) || ((_991._m7 & 8) != int(0u))) || (_991._m14 != 0))
                            {
                                _15240 = abs(_5103);
                            }
                            else
                            {
                                _15240 = fast::max(0.0, _5103);
                            }
                            if ((_5074 * _15240) <= 0.0)
                            {
                                _15393 = _15040;
                                _15392 = _15037;
                                break;
                            }
                            float3 _5175 = (_2737._m1[_15028]._m1.xyz * _2737._m1[_15028]._m1.w) * _317._m13;
                            float3 _5188 = powr(fast::max(mix(float3(dot(_5175, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _5175, float3(_317._m14)) * _5074, float3(0.0)), float3(2.2000000476837158203125));
                            float _15298;
                            do
                            {
                                if (_2737._m1[_15028]._m2.x < 0.0)
                                {
                                    _15298 = 1.0;
                                    break;
                                }
                                float2 _5251 = float2(int2(_2055.get_width(), _2055.get_height()));
                                float2 _5258 = _2737._m1[_15028]._m2 / _5251;
                                float3 _5268 = _3125._m0 - _2737._m1[_15028]._m0.xyz;
                                float _5280 = ((_2737._m1[_15028]._m0.w * 3.0) * (length(_5268) / _2737._m1[_15028]._m0.w)) * 0.004999999888241291046142578125;
                                float3 _5302 = (_3125._m0 + ((_3125._m1 * _5280) * (1.0 - fast::max(dot(_3125._m1, fast::normalize(-_5268)), 0.0)))) - _2737._m1[_15028]._m0.xyz;
                                float _5308 = length(_5302) / _2737._m1[_15028]._m0.w;
                                float3 _5439 = abs(_5302);
                                float _5441 = _5439.x;
                                float _5443 = _5439.y;
                                bool _5444 = _5441 >= _5443;
                                bool _5452;
                                if (_5444)
                                {
                                    _5452 = _5441 >= _5439.z;
                                }
                                else
                                {
                                    _5452 = _5444;
                                }
                                int _15243;
                                if (_5452)
                                {
                                    _15243 = (_5302.x > 0.0) ? 0 : 1;
                                }
                                else
                                {
                                    bool _5478 = _5443 >= _5441;
                                    bool _5486;
                                    if (_5478)
                                    {
                                        _5486 = _5443 >= _5439.z;
                                    }
                                    else
                                    {
                                        _5486 = _5478;
                                    }
                                    int _15245;
                                    if (_5486)
                                    {
                                        _15245 = (_5302.y > 0.0) ? 2 : 3;
                                    }
                                    else
                                    {
                                        _15245 = (_5302.z > 0.0) ? 4 : 5;
                                    }
                                    _15243 = _15245;
                                }
                                float3 _15248;
                                float3 _15253;
                                if (_15243 == 0)
                                {
                                    _15253 = float3(0.0, -1.0, 0.0);
                                    _15248 = float3(0.0, 0.0, -1.0);
                                }
                                else
                                {
                                    float3 _15249;
                                    float3 _15254;
                                    if (_15243 == 1)
                                    {
                                        _15254 = float3(0.0, -1.0, 0.0);
                                        _15249 = float3(0.0, 0.0, 1.0);
                                    }
                                    else
                                    {
                                        float3 _15250;
                                        float3 _15255;
                                        if (_15243 == 2)
                                        {
                                            _15255 = float3(0.0, 0.0, 1.0);
                                            _15250 = float3(1.0, 0.0, 0.0);
                                        }
                                        else
                                        {
                                            bool _5550 = _15243 == 3;
                                            float3 _15251;
                                            if (_5550)
                                            {
                                                _15251 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                _15251 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_15243 == 4));
                                            }
                                            _15255 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_5550));
                                            _15250 = _15251;
                                        }
                                        _15254 = _15255;
                                        _15249 = _15250;
                                    }
                                    _15253 = _15254;
                                    _15248 = _15249;
                                }
                                float2 _5320 = float2(0.5) / _5251;
                                float2 _5323 = _5258 + _5320;
                                float2 _5329 = (_5258 + float2(0.03125)) - _5320;
                                float _5336 = _5074 * fast::clamp(1.0 - (_3135 * 0.00048828125), 0.0, 1.0);
                                int _15258;
                                if (_5336 > 0.300000011920928955078125)
                                {
                                    _15258 = 1;
                                }
                                else
                                {
                                    _15258 = (_5336 > 0.100000001490116119384765625) ? 2 : 4;
                                }
                                int _5349 = max(1, (_317._m18 / _15258));
                                float _15260;
                                _15260 = 0.0;
                                float _5423;
                                for (int _15259 = 0; _15259 < _5349; _15260 = _5423, _15259++)
                                {
                                    float3 _5395 = _5302 + (((_15248 * ((_3737 * _2322[_15259].x) - (_3735 * _2322[_15259].y))) - (_15253 * ((_3735 * _2322[_15259].x) + (_3737 * _2322[_15259].y)))) * _5280);
                                    float3 _5567 = abs(_5395);
                                    float _5569 = _5567.x;
                                    float _5571 = _5567.y;
                                    bool _5572 = _5569 >= _5571;
                                    bool _5580;
                                    if (_5572)
                                    {
                                        _5580 = _5569 >= _5567.z;
                                    }
                                    else
                                    {
                                        _5580 = _5572;
                                    }
                                    float _15261;
                                    float _15266;
                                    float _15271;
                                    int _15276;
                                    if (_5580)
                                    {
                                        bool _5586 = _5395.x > 0.0;
                                        float _15262;
                                        if (_5586)
                                        {
                                            _15262 = -_5395.z;
                                        }
                                        else
                                        {
                                            _15262 = _5395.z;
                                        }
                                        _15276 = _5586 ? 0 : 1;
                                        _15271 = _5569;
                                        _15266 = -_5395.y;
                                        _15261 = _15262;
                                    }
                                    else
                                    {
                                        bool _5606 = _5571 >= _5569;
                                        bool _5614;
                                        if (_5606)
                                        {
                                            _5614 = _5571 >= _5567.z;
                                        }
                                        else
                                        {
                                            _5614 = _5606;
                                        }
                                        float _15263;
                                        float _15268;
                                        float _15273;
                                        int _15278;
                                        if (_5614)
                                        {
                                            bool _5620 = _5395.y > 0.0;
                                            float _15269;
                                            if (_5620)
                                            {
                                                _15269 = _5395.z;
                                            }
                                            else
                                            {
                                                _15269 = -_5395.z;
                                            }
                                            _15278 = _5620 ? 2 : 3;
                                            _15273 = _5571;
                                            _15268 = _15269;
                                            _15263 = _5395.x;
                                        }
                                        else
                                        {
                                            bool _5638 = _5395.z > 0.0;
                                            float _15265;
                                            if (_5638)
                                            {
                                                _15265 = _5395.x;
                                            }
                                            else
                                            {
                                                _15265 = -_5395.x;
                                            }
                                            _15278 = _5638 ? 4 : 5;
                                            _15273 = _5567.z;
                                            _15268 = -_5395.y;
                                            _15263 = _15265;
                                        }
                                        _15276 = _15278;
                                        _15271 = _15273;
                                        _15266 = _15268;
                                        _15261 = _15263;
                                    }
                                    float2 _5663 = (float2(_15261, _15266) / float2(2.0 * _15271)) + float2(0.5);
                                    _5663.y = 1.0 - _5663.y;
                                    float3 _5419 = float3(fast::clamp(_5258 + (_5663 * float2(0.03125)), _5323, _5329), _5308);
                                    float _15281;
                                    do
                                    {
                                        if (_15276 == 0)
                                        {
                                            _15281 = _2055.sample_compare(_2055Smplr, _5419.xy, _5308);
                                            break;
                                        }
                                        else
                                        {
                                            if (_15276 == 1)
                                            {
                                                _15281 = _2066.sample_compare(_2066Smplr, _5419.xy, _5308);
                                                break;
                                            }
                                            else
                                            {
                                                if (_15276 == 2)
                                                {
                                                    _15281 = _2077.sample_compare(_2077Smplr, _5419.xy, _5308);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_15276 == 3)
                                                    {
                                                        _15281 = _2088.sample_compare(_2088Smplr, _5419.xy, _5308);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_15276 == 4)
                                                        {
                                                            _15281 = _2099.sample_compare(_2099Smplr, _5419.xy, _5308);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            _15281 = _2106.sample_compare(_2106Smplr, _5419.xy, _5308);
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
                                    _5423 = _15260 + _15281;
                                }
                                _15298 = _15260 / float(_5349);
                                break;
                            } while(false);
                            if (_15298 <= 0.0)
                            {
                                _15393 = _15040;
                                _15392 = _15037;
                                break;
                            }
                            _15393 = _15040 + ((_5188 * _15240) * _15298);
                            _15392 = _15037 + (((_5188 * _15298) * _15014.xyz) * powr(fast::max(0.0, dot(fast::normalize(_5088 + _3130), _15015)), _15014.w));
                            break;
                        } while(false);
                        _15675 = _15393;
                        _15674 = _15392;
                    }
                    else
                    {
                        _15675 = _15040;
                        _15674 = _15037;
                    }
                }
                float3 _15091;
                do
                {
                    float4 _5839 = _1393.sample(_1393Smplr, _3125._m7);
                    float3 _5847 = ((_5839.xyz * 2.0) - float3(1.0)) * _317._m15;
                    float _5765 = length(_5847);
                    if (_5765 == 0.0)
                    {
                        _15091 = _15040;
                        break;
                    }
                    float _5791 = _5765 * ((dot(_3125._m3, fast::normalize(float3x3(_317._m2[0].xyz, _317._m2[1].xyz, _317._m2[2].xyz) * _5847)) < (-0.25)) ? 0.25 : 1.0);
                    if (_5791 == 0.0)
                    {
                        _15091 = _15040;
                        break;
                    }
                    float3 _5807 = (_3125._m0 * 0.0500000007450580596923828125) + float3(float(_317._m11) * 0.0005000000237487256526947021484375);
                    float3 _5862 = floor(_5807);
                    float3 _5865 = _5807 - _5862;
                    float3 _5873 = (_5865 * _5865) * (float3(3.0) - (_5865 * 2.0));
                    float3 _5947 = fract(_5862 * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _5956 = _5947 + float3(dot(_5947, _5947.yxz + float3(19.1900005340576171875)));
                    float _5958 = _5956.x;
                    float _5960 = _5956.y;
                    float _5963 = _5956.z;
                    float3 _5990 = fract((_5862 + float3(1.0, 0.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _5999 = _5990 + float3(dot(_5990, _5990.yxz + float3(19.1900005340576171875)));
                    float _6001 = _5999.x;
                    float _6003 = _5999.y;
                    float _6006 = _5999.z;
                    float _5887 = _5873.x;
                    float3 _6033 = fract((_5862 + float3(0.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6042 = _6033 + float3(dot(_6033, _6033.yxz + float3(19.1900005340576171875)));
                    float _6044 = _6042.x;
                    float _6046 = _6042.y;
                    float _6049 = _6042.z;
                    float3 _6076 = fract((_5862 + float3(1.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6085 = _6076 + float3(dot(_6076, _6076.yxz + float3(19.1900005340576171875)));
                    float _6087 = _6085.x;
                    float _6089 = _6085.y;
                    float _6092 = _6085.z;
                    float _5905 = _5873.z;
                    float3 _6119 = fract((_5862 + float3(0.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6128 = _6119 + float3(dot(_6119, _6119.yxz + float3(19.1900005340576171875)));
                    float _6130 = _6128.x;
                    float _6132 = _6128.y;
                    float _6135 = _6128.z;
                    float3 _6162 = fract((_5862 + float3(1.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6171 = _6162 + float3(dot(_6162, _6162.yxz + float3(19.1900005340576171875)));
                    float _6173 = _6171.x;
                    float _6175 = _6171.y;
                    float _6178 = _6171.z;
                    float3 _6205 = fract((_5862 + float3(0.0, 1.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6214 = _6205 + float3(dot(_6205, _6205.yxz + float3(19.1900005340576171875)));
                    float _6216 = _6214.x;
                    float _6218 = _6214.y;
                    float _6221 = _6214.z;
                    float3 _6248 = fract((_5862 + float3(1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6257 = _6248 + float3(dot(_6248, _6248.yxz + float3(19.1900005340576171875)));
                    float _6259 = _6257.x;
                    float _6261 = _6257.y;
                    float _6264 = _6257.z;
                    float _5942 = mix(mix(mix(dot(_5865, float3(-1.0) + (fract(float3((_5958 + _5960) * _5963, (_5958 + _5963) * _5960, (_5960 + _5963) * _5958)) * 2.0)), dot(_5865 - float3(1.0, 0.0, 0.0), float3(-1.0) + (fract(float3((_6001 + _6003) * _6006, (_6001 + _6006) * _6003, (_6003 + _6006) * _6001)) * 2.0)), _5887), mix(dot(_5865 - float3(0.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_6044 + _6046) * _6049, (_6044 + _6049) * _6046, (_6046 + _6049) * _6044)) * 2.0)), dot(_5865 - float3(1.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_6087 + _6089) * _6092, (_6087 + _6092) * _6089, (_6089 + _6092) * _6087)) * 2.0)), _5887), _5905), mix(mix(dot(_5865 - float3(0.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_6130 + _6132) * _6135, (_6130 + _6135) * _6132, (_6132 + _6135) * _6130)) * 2.0)), dot(_5865 - float3(1.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_6173 + _6175) * _6178, (_6173 + _6178) * _6175, (_6175 + _6178) * _6173)) * 2.0)), _5887), mix(dot(_5865 - float3(0.0, 1.0, 1.0), float3(-1.0) + (fract(float3((_6216 + _6218) * _6221, (_6216 + _6221) * _6218, (_6218 + _6221) * _6216)) * 2.0)), dot(_5865 - float3(1.0), float3(-1.0) + (fract(float3((_6259 + _6261) * _6264, (_6259 + _6264) * _6261, (_6261 + _6264) * _6259)) * 2.0)), _5887), _5905), _5873.y);
                    _15091 = _15040 + fast::max(float3(0.0), ((_4171 + _15040) * _5791) * fast::clamp(powr(1.019999980926513671875 - abs(_5942), 5.0), 0.0, 1.0));
                    break;
                } while(false);
                float3 _3749 = float3(_3715);
                _15097 = mix(_4171, _3125._m9, _3749);
                _15096 = mix(_15091, _3125._m10, _3749);
                _15095 = _15037 * (1.0 - _3715);
            }
            else
            {
                _15097 = _3125._m9;
                _15096 = _3125._m10;
                _15095 = float3(0.0);
            }
            bool _6309 = (_991._m7 & 112) != int(0u);
            bool _6313 = (_991._m7 & 8) != int(0u);
            bool _6316 = _991._m14 != 0;
            float3 _15110;
            float3 _15111;
            _15111 = _15096;
            _15110 = _15095;
            float3 _15688;
            float3 _15689;
            float _15743;
            float _15153;
            for (int _15109 = 0; _15109 < _317._m27; _15153 = _15743, _15111 = _15689, _15110 = _15688, _15109++)
            {
                float3 _6336 = fast::normalize(_317._m2 * float4(_317._m29[_15109]._m0.xyz, 0.0)).xyz;
                float _6340 = dot(_6336, _15015);
                float _15121;
                if ((_6309 || _6313) || _6316)
                {
                    _15121 = abs(_6340);
                }
                else
                {
                    _15121 = fast::max(0.0, _6340);
                }
                if (_15121 <= 0.0)
                {
                    _15743 = _15153;
                    _15689 = _15111;
                    _15688 = _15110;
                    continue;
                }
                float _15169;
                if (_317._m29[_15109]._m5 > 0.0)
                {
                    float _6455 = mix(1.0, _1586.sample(_1586Smplr, (((_3125._m0.xy + (_317._m41.xy * (_317._m41.z - _3125._m0.z))) - _317._m40.xy) * _317._m40.zw), level(0.0)).x, _317._m29[_15109]._m5 * fast::clamp(1.0 - ((_3125._m0.z - _317._m41.z) * _317._m41.w), 0.0, 1.0));
                    if (_6455 <= 0.0)
                    {
                        _15743 = _15153;
                        _15689 = _15111;
                        _15688 = _15110;
                        continue;
                    }
                    _15169 = _6455;
                }
                else
                {
                    _15169 = 1.0;
                }
                float3 _6376 = fast::normalize(_3125._m1);
                float _15148;
                do
                {
                    if (_317._m29[_15109]._m3 == 0)
                    {
                        _15148 = 1.0;
                        break;
                    }
                    float2 _6507 = float2(1.0) / float2(int3(_1701.get_width(), _1701.get_height(), _1701.get_array_size()).xy);
                    bool _15140;
                    float _15149;
                    int _15124 = 0;
                    for (;;)
                    {
                        if (_15124 < _317._m29[_15109]._m3)
                        {
                            int _6590 = _15124 / 4;
                            int _6592 = spvSMod(_15124, 4);
                            float4 _6608 = _317._m29[_15109]._m7[_15124] * float4(_3125._m0 + (_6376 * _317._m29[_15109]._m2[_6590][_6592]), 1.0);
                            float _6611 = _6608.x * 0.5;
                            float _6612 = _6611 + 0.5;
                            float _6615 = _6608.y * 0.5;
                            float _6616 = 0.5 - _6615;
                            float _6618 = _6608.z;
                            float3 _6619 = float3(_6612, _6616, _6618);
                            float _6635 = _6507.x * 2.0;
                            float _6636 = fast::min(fast::min(_6612, _6616), fast::min(0.5 - _6611, _6615 + 0.5)) - _6635;
                            if ((isunordered(_6636, 0.0) || _6636 < 0.0))
                            {
                                _15124++;
                                continue;
                            }
                            float _6684 = float(_317._m29[_15109]._m4 + _15124);
                            int _15125;
                            float _15126;
                            _15126 = 0.0;
                            _15125 = -1;
                            float _15147;
                            for (; _15125 <= 1; _15126 = _15147, _15125++)
                            {
                                _15147 = _15126;
                                for (int _15145 = -1; _15145 <= 1; )
                                {
                                    float4 _6711 = float4(_6619.xy + (float2(float(_15125), float(_15145)) * _6507), _6684, _6618);
                                    _15147 += _1701.sample_compare(_1701Smplr, _6711.xy, uint(rint(_6711.z)), _6618);
                                    _15145++;
                                    continue;
                                }
                            }
                            float _6725 = _15126 * 0.111111111938953399658203125;
                            int _6656 = _15124 + 1;
                            bool _6662 = _317._m29[_15109]._m6 > 0.0;
                            float _15127;
                            if ((_6656 == _317._m29[_15109]._m3) && _6662)
                            {
                                _15127 = mix(1.0, _6725, fast::clamp(_6636 / _317._m29[_15109]._m6, 0.0, 1.0));
                            }
                            else
                            {
                                _15127 = _6725;
                            }
                            float _6532 = _6636 * 10.0;
                            bool _6534 = _6532 < 1.0;
                            bool _6541;
                            if (_6534)
                            {
                                _6541 = _6656 < _317._m29[_15109]._m3;
                            }
                            else
                            {
                                _6541 = _6534;
                            }
                            float _15137;
                            if (_6541)
                            {
                                float4 _6750 = _317._m29[_15109]._m7[_6656] * float4(_3125._m0 + (_6376 * _317._m29[_15109]._m2[_6656 / 4][spvSMod(_6656, 4)]), 1.0);
                                float _6753 = _6750.x * 0.5;
                                float _6754 = _6753 + 0.5;
                                float _6757 = _6750.y * 0.5;
                                float _6758 = 0.5 - _6757;
                                float _6760 = _6750.z;
                                float3 _6761 = float3(_6754, _6758, _6760);
                                float _6778 = fast::min(fast::min(_6754, _6758), fast::min(0.5 - _6753, _6757 + 0.5)) - _6635;
                                float _15138;
                                if (_6778 >= 0.0)
                                {
                                    float _6826 = float(_317._m29[_15109]._m4 + _6656);
                                    int _15132;
                                    float _15133;
                                    _15133 = 0.0;
                                    _15132 = -1;
                                    float _15144;
                                    for (; _15132 <= 1; _15133 = _15144, _15132++)
                                    {
                                        _15144 = _15133;
                                        for (int _15142 = -1; _15142 <= 1; )
                                        {
                                            float4 _6853 = float4(_6761.xy + (float2(float(_15132), float(_15142)) * _6507), _6826, _6760);
                                            _15144 += _1701.sample_compare(_1701Smplr, _6853.xy, uint(rint(_6853.z)), _6760);
                                            _15142++;
                                            continue;
                                        }
                                    }
                                    float _6867 = _15133 * 0.111111111938953399658203125;
                                    float _15134;
                                    if (((_15124 + 2) == _317._m29[_15109]._m3) && _6662)
                                    {
                                        _15134 = mix(1.0, _6867, fast::clamp(_6778 / _317._m29[_15109]._m6, 0.0, 1.0));
                                    }
                                    else
                                    {
                                        _15134 = _6867;
                                    }
                                    _15138 = mix(_15134, _15127, _6532);
                                }
                                else
                                {
                                    float _15139;
                                    if (_6662)
                                    {
                                        _15139 = mix(1.0, _15127, _6532);
                                    }
                                    else
                                    {
                                        _15139 = _15127;
                                    }
                                    _15138 = _15139;
                                }
                                _15137 = _15138;
                            }
                            else
                            {
                                _15137 = _15127;
                            }
                            _15149 = _15137;
                            _15140 = true;
                            break;
                        }
                        else
                        {
                            _15149 = _15153;
                            _15140 = false;
                            break;
                        }
                    }
                    if (_15140)
                    {
                        _15148 = _15149;
                        break;
                    }
                    _15148 = 1.0;
                    break;
                } while(false);
                float _6382 = _15169 * _15148;
                if (_6382 <= 0.0)
                {
                    _15743 = _15148;
                    _15689 = _15111;
                    _15688 = _15110;
                    continue;
                }
                float3 _6887 = (_317._m29[_15109]._m1.xyz * _317._m29[_15109]._m1.w) * _317._m13;
                float3 _6900 = powr(fast::max(mix(float3(dot(_6887, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _6887, float3(_317._m14)), float3(0.0)), float3(2.2000000476837158203125));
                _15743 = _15148;
                _15689 = _15111 + ((_6900 * _15121) * _6382);
                _15688 = _15110 + (((_6900 * _6382) * _15014.xyz) * powr(fast::max(0.0, dot(fast::normalize(_6336 + _3130), _15015)), _15014.w));
            }
            float4 _3280 = out.m_3119;
            float3 _6948 = powr(fast::max((powr(fast::max(_3280.xyz, float3(0.0)), float3(2.2000000476837158203125)) * ((_15097 * (1.0 - (in.m_3067 * _317._m16))) + _15111)) + _15110, float3(0.0)), float3(0.4545454680919647216796875));
            out.m_3119.x = _6948.x;
            out.m_3119.y = _6948.y;
            out.m_3119.z = _6948.z;
            float4 _3293 = out.m_3119;
            float _6956 = _317._m6.w * _317._m34;
            float3 _7030 = transpose(float3x3(_317._m2[0].xyz, _317._m2[1].xyz, _317._m2[2].xyz)) * _317._m2[3].xyz;
            float3 _7031 = -_7030;
            float _6983 = _7031.z;
            float _6987 = fast::min(_6983, _3125._m0.z);
            float _6991 = fast::max(_6983, _3125._m0.z);
            float _6994 = _6991 - _6987;
            float _15112;
            if (_6994 > 1.0)
            {
                _15112 = ((fast::min(_6991, _317._m35) - fast::min(_6987, _317._m35)) + (_317._m37 * (exp((-fast::max(fast::max(_6987, _317._m35) - _317._m35, 0.0)) / _317._m37) - exp((-fast::max(fast::max(_6991, _317._m35) - _317._m35, 0.0)) / _317._m37)))) / _6994;
            }
            else
            {
                _15112 = exp((-fast::max((0.5 * (_6987 + _6991)) - _317._m35, 0.0)) / _317._m37);
            }
            float3 _3306 = mix(_3293.xyz, _317._m6.xyz, float3(_6956 * smoothstep(_317._m7.x, fast::max(_317._m7.y, _317._m7.x + 1.0), _3135 * mix(_15112, 1.0, _317._m36))));
            out.m_3119.x = _3306.x;
            out.m_3119.y = _3306.y;
            out.m_3119.z = _3306.z;
            float _15117;
            do
            {
                if (_317._m6.w <= 0.0)
                {
                    _15117 = 0.0;
                    break;
                }
                float _15113;
                do
                {
                    if (_317._m28.y <= 0.0)
                    {
                        _15113 = 0.0;
                        break;
                    }
                    _15113 = smoothstep(_317._m28.x, fast::max(_317._m28.y, _317._m28.x + 1.0), distance(_7031, _3125._m0));
                    break;
                } while(false);
                float _15116;
                do
                {
                    if (_317._m7.w <= 0.0)
                    {
                        _15116 = 0.0;
                        break;
                    }
                    float _15115;
                    _15115 = 0.0;
                    for (int _15114 = 0; _15114 < 16; )
                    {
                        float2 _7198 = mix(_7031.xy, _3125._m0.xy, float2((float(_15114) + 0.5) * 0.0625));
                        float2 _7209 = fast::min(_7198 - _317._m8.xy, _317._m8.zw - _7198);
                        _15115 += (1.0 - smoothstep(0.0, _317._m7.w, fast::min(_7209.x, _7209.y)));
                        _15114++;
                        continue;
                    }
                    _15116 = 1.0 - exp(-(((_15115 * 0.375) * distance(_7031.xy, _3125._m0.xy)) / _317._m7.w));
                    break;
                } while(false);
                _15117 = _317._m6.w * fast::max(_15113, _15116);
                break;
            } while(false);
            if (_15117 > 0.0)
            {
                float4 _3322 = out.m_3119;
                float3 _7249 = fast::normalize(_3125._m0 + _7030);
                float4 _7283 = _890.sample(_890Smplr, float3(-_7249.x, _7249.yz));
                float _7306 = fast::max(dot(_7249, _317._m31.xyz), 0.0);
                float _7310 = 1.0 - abs(_7249.z);
                float _15119;
                do
                {
                    if (_317._m7.z <= 0.0)
                    {
                        _15119 = 0.0;
                        break;
                    }
                    float3 _7365 = fast::normalize(_7249);
                    float _7367 = _7365.z;
                    float _15118;
                    if (_7367 > 0.0)
                    {
                        _15118 = fast::clamp((fast::max(_317._m35 - _6983, 0.0) + (_317._m37 * exp((-fast::max(fast::max(_6983, _317._m35) - _317._m35, 0.0)) / _317._m37))) / (_7367 * _317._m7.y), 0.0, 1.0);
                    }
                    else
                    {
                        _15118 = 1.0;
                    }
                    _15119 = (_6956 * (1.0 - smoothstep(0.0, _317._m7.z, _7367))) * mix(_15118, 1.0, _317._m36);
                    break;
                } while(false);
                float3 _3330 = mix(_3322.xyz, mix((_7283.xyz * _317._m30.xyz) + (_317._m33.xyz * ((((((_7306 * _7306) * _7306) * _7306) * _7310) * _7310) + (0.5 * powr(_7306, 64.0)))), _317._m6.xyz, float3(fast::max(_15119, _317._m6.w * _317._m30.w))), float3(_15117));
                out.m_3119.x = _3330.x;
                out.m_3119.y = _3330.y;
                out.m_3119.z = _3330.z;
            }
        }
        else
        {
            float4 _14193;
            if ((_991._m14 & 33554432) == 33554432)
            {
                float3 _7497 = transpose(float3x3(_317._m2[0].xyz, _317._m2[1].xyz, _317._m2[2].xyz)) * _317._m2[3].xyz;
                float3 _7498 = -_7497;
                float3 _7453 = fast::normalize(_3125._m0 + _7497);
                float3 _7458 = faceforward(fast::normalize(_3125._m1), _7453, _3125._m1);
                float _7463 = fast::clamp(1.0 + dot(_7458, _7453), 0.0, 1.0);
                float3 _7466 = reflect(_7453, _7458);
                float4 _7514 = _890.sample(_890Smplr, float3(-_7466.x, _7466.yz));
                float _7537 = fast::max(dot(_7466, _317._m31.xyz), 0.0);
                float _7541 = 1.0 - abs(_7466.z);
                float _14192;
                do
                {
                    if (_317._m7.z <= 0.0)
                    {
                        _14192 = 0.0;
                        break;
                    }
                    float3 _7596 = fast::normalize(_7466);
                    float _7598 = _7596.z;
                    float _14191;
                    if (_7598 > 0.0)
                    {
                        float _7602 = _7498.z;
                        _14191 = fast::clamp((fast::max(_317._m35 - _7602, 0.0) + (_317._m37 * exp((-fast::max(fast::max(_7602, _317._m35) - _317._m35, 0.0)) / _317._m37))) / (_7598 * _317._m7.y), 0.0, 1.0);
                    }
                    else
                    {
                        _14191 = 1.0;
                    }
                    _14192 = ((_317._m6.w * _317._m34) * (1.0 - smoothstep(0.0, _317._m7.z, _7598))) * mix(_14191, 1.0, _317._m36);
                    break;
                } while(false);
                float3 _7525 = mix((_7514.xyz * _317._m30.xyz) + (_317._m33.xyz * ((((((_7537 * _7537) * _7537) * _7537) * _7541) * _7541) + (0.5 * powr(_7537, 64.0)))), _317._m6.xyz, float3(fast::max(_14192, _317._m6.w * _317._m30.w)));
                _14193 = float4(_7525, mix(0.07999999821186065673828125, 1.0, (((_7463 * _7463) * _7463) * _7463) * _7463)) * _3125._m8;
            }
            else
            {
                float4 _14190;
                do
                {
                    if ((_991._m14 & 2048) == 2048)
                    {
                        _14190 = mix(_1106.sample(_1106Smplr, _3125._m6), _1110.sample(_1110Smplr, _3125._m6), float4(_991._m21));
                        break;
                    }
                    _14190 = _1106.sample(_1106Smplr, _3125._m6);
                    break;
                } while(false);
                _14193 = _14190 * _3125._m8;
            }
            float4 _14196;
            if (_317._m26 == 2)
            {
                float3 _14194;
                do
                {
                    int3 _7760 = clamp(int3(floor(((_3125._m0 - _317._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_317._m5._m3.xyz) - int3(1));
                    int _7787 = (((((_7760.z * int(_317._m5._m3.y)) + _7760.y) * int(_317._m5._m3.x)) + _7760.x) * 2) + 1;
                    if (_1319._m0[_7787] < 3)
                    {
                        _14194 = float3(0.0, 0.20000000298023223876953125, 1.0);
                        break;
                    }
                    else
                    {
                        if (_1319._m0[_7787] < 6)
                        {
                            _14194 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                            break;
                        }
                        else
                        {
                            if (_1319._m0[_7787] < 9)
                            {
                                _14194 = float3(1.0, 0.60000002384185791015625, 0.0);
                                break;
                            }
                        }
                    }
                    _14194 = float3(1.0, 0.100000001490116119384765625, 0.0);
                    break;
                } while(false);
                float3 _7709 = _14194 * (0.5 + dot(_14193.xyz, float3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625)));
                float4 _13908 = _14193;
                _13908.x = _7709.x;
                _13908.y = _7709.y;
                _13908.z = _7709.z;
                _14196 = _13908;
            }
            else
            {
                _14196 = _14193;
            }
            out.m_3119 = _14196;
            if ((_991._m14 & 65536) == 65536)
            {
                float _7823 = fast::clamp((_3135 - _317._m17) * 0.0078125, 0.0, 1.0);
                bool _7828 = _7823 < 1.0;
                float4 _14330;
                float3 _14331;
                if ((_317._m27 > 0) || _7828)
                {
                    float4 _14324;
                    float3 _14325;
                    if ((_991._m14 & 131072) == 131072)
                    {
                        _14325 = fast::normalize(_3125._m3);
                        _14324 = float4(_14196.xyz, powr(1.0 + _991._m11, 4.0));
                    }
                    else
                    {
                        float3 _7960 = float3(_3125._m6, 1.0);
                        float3 _7971 = float3(_991._m9, _991._m9, 1.0);
                        float3 _7995 = float3(_3125._m6, 2.0);
                        float4 _7996 = _967.sample(_967Smplr, _7995.xy, uint(rint(_7995.z)));
                        float2 _8028;
                        _8028.x = _967.calculate_clamped_lod(_967Smplr, _3125._m6);
                        _8028.y = _967.calculate_unclamped_lod(_967Smplr, _3125._m6);
                        float _8050 = powr(1.0 + (_991._m11 * _7996.w), 4.0);
                        _14325 = fast::normalize(float3x3(_3125._m4, _3125._m5, _3125._m3) * (((_967.sample(_967Smplr, _7960.xy, uint(rint(_7960.z))).xyz * 2.0) - float3(1.0)) * _7971));
                        _14324 = float4(_7996.xyz * _991._m10, _8050 * fast::min(1.0 / (1.0 + (_8050 * ((1.0 / fast::clamp(length(((_967.sample(_967Smplr, _7960.xy, uint(rint(_7960.z)), level(0.0)).xyz * 2.0) - float3(1.0)) * _7971), 0.0, 1.0)) - 1.0))), 1.0 / (1.0 + (_8050 * ((1.0 / fast::clamp(length(((_967.sample(_967Smplr, _7960.xy, uint(rint(_7960.z)), level(fast::max(1.0, _8028.x))).xyz * 2.0) - float3(1.0)) * _7971), 0.0, 1.0)) - 1.0)))));
                    }
                    float3 _8102 = powr(fast::max(_14324.xyz, float3(0.0)), float3(2.2000000476837158203125));
                    float4 _13923 = _14324;
                    _13923.x = _8102.x;
                    _13923.y = _8102.y;
                    _13923.z = _8102.z;
                    _14331 = _14325;
                    _14330 = _13923;
                }
                else
                {
                    _14331 = _14220;
                    _14330 = _14245;
                }
                float3 _14411;
                float3 _14412;
                float3 _14413;
                if (_7828)
                {
                    float _8110 = fract(sin(dot(_3125._m0, float3(12.98980045318603515625, 78.233001708984375, 45.16400146484375))) * 43758.546875) * 6.28318500518798828125;
                    float _7843 = sin(_8110);
                    float _7845 = cos(_8110);
                    float3 _8225 = fast::normalize(_3125._m1);
                    float _8246 = 0.5 * _8225.z;
                    float4 _8284 = _1408.sample(_1408Smplr, _3125._m7);
                    float4 _8291 = _1408.sample(_1408Smplr, _3125._m7);
                    float _8256 = fast::max(0.25, _8284.y) * (1.0 - (_8291.x * _317._m16));
                    float3 _14342;
                    _14342 = float3(0.0);
                    for (int _14341 = 0; _14341 < _317._m27; )
                    {
                        float3 _8344 = (_317._m29[_14341]._m1.xyz * _317._m29[_14341]._m1.w) * _317._m13;
                        _14342 += (powr(fast::max(mix(float3(dot(_8344, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _8344, float3(_317._m14)), float3(0.0)), float3(2.2000000476837158203125)) * fast::max(_317._m29[_14341]._m0.z, 0.0));
                        _14341++;
                        continue;
                    }
                    float3 _8279 = (powr(fast::max((powr(float3(2.0) + _890.sample(_890Smplr, _8225, level(6.0)).xyz, float3(2.0)) * float3(_317._m12)) * _8256, float3(0.0)), float3(2.2000000476837158203125)) * mix(0.5, 1.0, 0.5 + _8246)) + (((_14342 * float3(0.1500000059604644775390625, 0.1599999964237213134765625, 0.0900000035762786865234375)) * powr(fast::max(float3(_8256), float3(0.0)), float3(2.2000000476837158203125))) * (0.5 - _8246));
                    float3 _14354;
                    float3 _14357;
                    if (_317._m23 == 0)
                    {
                        int3 _8385 = clamp(int3(floor(((_3125._m0 - _317._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_317._m5._m3.xyz) - int3(1));
                        int _8406 = ((((_8385.z * int(_317._m5._m3.y)) + _8385.y) * int(_317._m5._m3.x)) + _8385.x) * 2;
                        int _8412 = _8406 + 1;
                        float3 _14355;
                        float3 _14358;
                        _14358 = float3(0.0);
                        _14355 = float3(0.0);
                        float3 _14909;
                        float3 _14910;
                        for (int _14343 = 0; _14343 < _1319._m0[_8412]; _14358 = _14910, _14355 = _14909, _14343++)
                        {
                            int _8155 = _1319._m0[_8406] + _14343;
                            do
                            {
                                float3 _8449 = _2707._m1[_1336._m0[_8155]]._m0.xyz - _3125._m0;
                                float _8458 = fast::clamp(1.0 - (length(_8449) / _2707._m1[_1336._m0[_8155]]._m0.w), 0.0, 1.0);
                                if (_8458 <= 0.0)
                                {
                                    _14910 = _14358;
                                    _14909 = _14355;
                                    break;
                                }
                                float3 _8472 = fast::normalize(_317._m2 * float4(_8449, 0.0)).xyz;
                                float _8487 = dot(_8472, _14331);
                                float _14757;
                                if ((((_991._m7 & 112) != int(0u)) || ((_991._m7 & 8) != int(0u))) || (_991._m14 != 0))
                                {
                                    _14757 = abs(_8487);
                                }
                                else
                                {
                                    _14757 = fast::max(0.0, _8487);
                                }
                                if ((_8458 * _14757) <= 0.0)
                                {
                                    _14910 = _14358;
                                    _14909 = _14355;
                                    break;
                                }
                                float3 _8559 = (_2707._m1[_1336._m0[_8155]]._m1.xyz * _2707._m1[_1336._m0[_8155]]._m1.w) * _317._m13;
                                float3 _8572 = powr(fast::max(mix(float3(dot(_8559, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _8559, float3(_317._m14)) * _8458, float3(0.0)), float3(2.2000000476837158203125));
                                float _14815;
                                do
                                {
                                    if (_2707._m1[_1336._m0[_8155]]._m2.x < 0.0)
                                    {
                                        _14815 = 1.0;
                                        break;
                                    }
                                    float2 _8635 = float2(int2(_2055.get_width(), _2055.get_height()));
                                    float2 _8642 = _2707._m1[_1336._m0[_8155]]._m2 / _8635;
                                    float3 _8652 = _3125._m0 - _2707._m1[_1336._m0[_8155]]._m0.xyz;
                                    float _8664 = ((_2707._m1[_1336._m0[_8155]]._m0.w * 3.0) * (length(_8652) / _2707._m1[_1336._m0[_8155]]._m0.w)) * 0.004999999888241291046142578125;
                                    float3 _8686 = (_3125._m0 + ((_3125._m1 * _8664) * (1.0 - fast::max(dot(_3125._m1, fast::normalize(-_8652)), 0.0)))) - _2707._m1[_1336._m0[_8155]]._m0.xyz;
                                    float _8692 = length(_8686) / _2707._m1[_1336._m0[_8155]]._m0.w;
                                    float3 _8823 = abs(_8686);
                                    float _8825 = _8823.x;
                                    float _8827 = _8823.y;
                                    bool _8828 = _8825 >= _8827;
                                    bool _8836;
                                    if (_8828)
                                    {
                                        _8836 = _8825 >= _8823.z;
                                    }
                                    else
                                    {
                                        _8836 = _8828;
                                    }
                                    int _14760;
                                    if (_8836)
                                    {
                                        _14760 = (_8686.x > 0.0) ? 0 : 1;
                                    }
                                    else
                                    {
                                        bool _8862 = _8827 >= _8825;
                                        bool _8870;
                                        if (_8862)
                                        {
                                            _8870 = _8827 >= _8823.z;
                                        }
                                        else
                                        {
                                            _8870 = _8862;
                                        }
                                        int _14762;
                                        if (_8870)
                                        {
                                            _14762 = (_8686.y > 0.0) ? 2 : 3;
                                        }
                                        else
                                        {
                                            _14762 = (_8686.z > 0.0) ? 4 : 5;
                                        }
                                        _14760 = _14762;
                                    }
                                    float3 _14765;
                                    float3 _14770;
                                    if (_14760 == 0)
                                    {
                                        _14770 = float3(0.0, -1.0, 0.0);
                                        _14765 = float3(0.0, 0.0, -1.0);
                                    }
                                    else
                                    {
                                        float3 _14766;
                                        float3 _14771;
                                        if (_14760 == 1)
                                        {
                                            _14771 = float3(0.0, -1.0, 0.0);
                                            _14766 = float3(0.0, 0.0, 1.0);
                                        }
                                        else
                                        {
                                            float3 _14767;
                                            float3 _14772;
                                            if (_14760 == 2)
                                            {
                                                _14772 = float3(0.0, 0.0, 1.0);
                                                _14767 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                bool _8934 = _14760 == 3;
                                                float3 _14768;
                                                if (_8934)
                                                {
                                                    _14768 = float3(1.0, 0.0, 0.0);
                                                }
                                                else
                                                {
                                                    _14768 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_14760 == 4));
                                                }
                                                _14772 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_8934));
                                                _14767 = _14768;
                                            }
                                            _14771 = _14772;
                                            _14766 = _14767;
                                        }
                                        _14770 = _14771;
                                        _14765 = _14766;
                                    }
                                    float2 _8704 = float2(0.5) / _8635;
                                    float2 _8707 = _8642 + _8704;
                                    float2 _8713 = (_8642 + float2(0.03125)) - _8704;
                                    float _8720 = _8458 * fast::clamp(1.0 - (_3135 * 0.00048828125), 0.0, 1.0);
                                    int _14775;
                                    if (_8720 > 0.300000011920928955078125)
                                    {
                                        _14775 = 1;
                                    }
                                    else
                                    {
                                        _14775 = (_8720 > 0.100000001490116119384765625) ? 2 : 4;
                                    }
                                    int _8733 = max(1, (_317._m18 / _14775));
                                    float _14777;
                                    _14777 = 0.0;
                                    float _8807;
                                    for (int _14776 = 0; _14776 < _8733; _14777 = _8807, _14776++)
                                    {
                                        float3 _8779 = _8686 + (((_14765 * ((_7845 * _2322[_14776].x) - (_7843 * _2322[_14776].y))) - (_14770 * ((_7843 * _2322[_14776].x) + (_7845 * _2322[_14776].y)))) * _8664);
                                        float3 _8951 = abs(_8779);
                                        float _8953 = _8951.x;
                                        float _8955 = _8951.y;
                                        bool _8956 = _8953 >= _8955;
                                        bool _8964;
                                        if (_8956)
                                        {
                                            _8964 = _8953 >= _8951.z;
                                        }
                                        else
                                        {
                                            _8964 = _8956;
                                        }
                                        float _14778;
                                        float _14783;
                                        float _14788;
                                        int _14793;
                                        if (_8964)
                                        {
                                            bool _8970 = _8779.x > 0.0;
                                            float _14779;
                                            if (_8970)
                                            {
                                                _14779 = -_8779.z;
                                            }
                                            else
                                            {
                                                _14779 = _8779.z;
                                            }
                                            _14793 = _8970 ? 0 : 1;
                                            _14788 = _8953;
                                            _14783 = -_8779.y;
                                            _14778 = _14779;
                                        }
                                        else
                                        {
                                            bool _8990 = _8955 >= _8953;
                                            bool _8998;
                                            if (_8990)
                                            {
                                                _8998 = _8955 >= _8951.z;
                                            }
                                            else
                                            {
                                                _8998 = _8990;
                                            }
                                            float _14780;
                                            float _14785;
                                            float _14790;
                                            int _14795;
                                            if (_8998)
                                            {
                                                bool _9004 = _8779.y > 0.0;
                                                float _14786;
                                                if (_9004)
                                                {
                                                    _14786 = _8779.z;
                                                }
                                                else
                                                {
                                                    _14786 = -_8779.z;
                                                }
                                                _14795 = _9004 ? 2 : 3;
                                                _14790 = _8955;
                                                _14785 = _14786;
                                                _14780 = _8779.x;
                                            }
                                            else
                                            {
                                                bool _9022 = _8779.z > 0.0;
                                                float _14782;
                                                if (_9022)
                                                {
                                                    _14782 = _8779.x;
                                                }
                                                else
                                                {
                                                    _14782 = -_8779.x;
                                                }
                                                _14795 = _9022 ? 4 : 5;
                                                _14790 = _8951.z;
                                                _14785 = -_8779.y;
                                                _14780 = _14782;
                                            }
                                            _14793 = _14795;
                                            _14788 = _14790;
                                            _14783 = _14785;
                                            _14778 = _14780;
                                        }
                                        float2 _9047 = (float2(_14778, _14783) / float2(2.0 * _14788)) + float2(0.5);
                                        _9047.y = 1.0 - _9047.y;
                                        float3 _8803 = float3(fast::clamp(_8642 + (_9047 * float2(0.03125)), _8707, _8713), _8692);
                                        float _14798;
                                        do
                                        {
                                            if (_14793 == 0)
                                            {
                                                _14798 = _2055.sample_compare(_2055Smplr, _8803.xy, _8692);
                                                break;
                                            }
                                            else
                                            {
                                                if (_14793 == 1)
                                                {
                                                    _14798 = _2066.sample_compare(_2066Smplr, _8803.xy, _8692);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_14793 == 2)
                                                    {
                                                        _14798 = _2077.sample_compare(_2077Smplr, _8803.xy, _8692);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_14793 == 3)
                                                        {
                                                            _14798 = _2088.sample_compare(_2088Smplr, _8803.xy, _8692);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            if (_14793 == 4)
                                                            {
                                                                _14798 = _2099.sample_compare(_2099Smplr, _8803.xy, _8692);
                                                                break;
                                                            }
                                                            else
                                                            {
                                                                _14798 = _2106.sample_compare(_2106Smplr, _8803.xy, _8692);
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
                                        _8807 = _14777 + _14798;
                                    }
                                    _14815 = _14777 / float(_8733);
                                    break;
                                } while(false);
                                if (_14815 <= 0.0)
                                {
                                    _14910 = _14358;
                                    _14909 = _14355;
                                    break;
                                }
                                _14910 = _14358 + ((_8572 * _14757) * _14815);
                                _14909 = _14355 + (((_8572 * _14815) * _14330.xyz) * powr(fast::max(0.0, dot(fast::normalize(_8472 + _3130), _14331)), _14330.w));
                                break;
                            } while(false);
                        }
                        _14357 = _14358;
                        _14354 = _14355;
                    }
                    else
                    {
                        _14357 = float3(0.0);
                        _14354 = float3(0.0);
                    }
                    float3 _14353;
                    float3 _14356;
                    _14356 = _14357;
                    _14353 = _14354;
                    spvUnsafeArray<uint4, 4> _8123;
                    float3 _15601;
                    float3 _15602;
                    for (int _14344 = 0; _14344 < _2737._m0; _14356 = _15602, _14353 = _15601, _14344++)
                    {
                        _8123[0] = _2744._m0[0u];
                        _8123[1] = _2744._m0[1u];
                        _8123[2] = _2744._m0[2u];
                        _8123[3] = _2744._m0[3u];
                        if ((_8123[_14344 >> 7][(_14344 >> 5) & 3] & (1u << uint(_14344 & 31))) != 0u)
                        {
                            float3 _14729;
                            float3 _14730;
                            do
                            {
                                float3 _9173 = _2737._m1[_14344]._m0.xyz - _3125._m0;
                                float _9182 = fast::clamp(1.0 - (length(_9173) / _2737._m1[_14344]._m0.w), 0.0, 1.0);
                                if (_9182 <= 0.0)
                                {
                                    _14730 = _14356;
                                    _14729 = _14353;
                                    break;
                                }
                                float3 _9196 = fast::normalize(_317._m2 * float4(_9173, 0.0)).xyz;
                                float _9211 = dot(_9196, _14331);
                                float _14577;
                                if ((((_991._m7 & 112) != int(0u)) || ((_991._m7 & 8) != int(0u))) || (_991._m14 != 0))
                                {
                                    _14577 = abs(_9211);
                                }
                                else
                                {
                                    _14577 = fast::max(0.0, _9211);
                                }
                                if ((_9182 * _14577) <= 0.0)
                                {
                                    _14730 = _14356;
                                    _14729 = _14353;
                                    break;
                                }
                                float3 _9283 = (_2737._m1[_14344]._m1.xyz * _2737._m1[_14344]._m1.w) * _317._m13;
                                float3 _9296 = powr(fast::max(mix(float3(dot(_9283, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _9283, float3(_317._m14)) * _9182, float3(0.0)), float3(2.2000000476837158203125));
                                float _14635;
                                do
                                {
                                    if (_2737._m1[_14344]._m2.x < 0.0)
                                    {
                                        _14635 = 1.0;
                                        break;
                                    }
                                    float2 _9359 = float2(int2(_2055.get_width(), _2055.get_height()));
                                    float2 _9366 = _2737._m1[_14344]._m2 / _9359;
                                    float3 _9376 = _3125._m0 - _2737._m1[_14344]._m0.xyz;
                                    float _9388 = ((_2737._m1[_14344]._m0.w * 3.0) * (length(_9376) / _2737._m1[_14344]._m0.w)) * 0.004999999888241291046142578125;
                                    float3 _9410 = (_3125._m0 + ((_3125._m1 * _9388) * (1.0 - fast::max(dot(_3125._m1, fast::normalize(-_9376)), 0.0)))) - _2737._m1[_14344]._m0.xyz;
                                    float _9416 = length(_9410) / _2737._m1[_14344]._m0.w;
                                    float3 _9547 = abs(_9410);
                                    float _9549 = _9547.x;
                                    float _9551 = _9547.y;
                                    bool _9552 = _9549 >= _9551;
                                    bool _9560;
                                    if (_9552)
                                    {
                                        _9560 = _9549 >= _9547.z;
                                    }
                                    else
                                    {
                                        _9560 = _9552;
                                    }
                                    int _14580;
                                    if (_9560)
                                    {
                                        _14580 = (_9410.x > 0.0) ? 0 : 1;
                                    }
                                    else
                                    {
                                        bool _9586 = _9551 >= _9549;
                                        bool _9594;
                                        if (_9586)
                                        {
                                            _9594 = _9551 >= _9547.z;
                                        }
                                        else
                                        {
                                            _9594 = _9586;
                                        }
                                        int _14582;
                                        if (_9594)
                                        {
                                            _14582 = (_9410.y > 0.0) ? 2 : 3;
                                        }
                                        else
                                        {
                                            _14582 = (_9410.z > 0.0) ? 4 : 5;
                                        }
                                        _14580 = _14582;
                                    }
                                    float3 _14585;
                                    float3 _14590;
                                    if (_14580 == 0)
                                    {
                                        _14590 = float3(0.0, -1.0, 0.0);
                                        _14585 = float3(0.0, 0.0, -1.0);
                                    }
                                    else
                                    {
                                        float3 _14586;
                                        float3 _14591;
                                        if (_14580 == 1)
                                        {
                                            _14591 = float3(0.0, -1.0, 0.0);
                                            _14586 = float3(0.0, 0.0, 1.0);
                                        }
                                        else
                                        {
                                            float3 _14587;
                                            float3 _14592;
                                            if (_14580 == 2)
                                            {
                                                _14592 = float3(0.0, 0.0, 1.0);
                                                _14587 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                bool _9658 = _14580 == 3;
                                                float3 _14588;
                                                if (_9658)
                                                {
                                                    _14588 = float3(1.0, 0.0, 0.0);
                                                }
                                                else
                                                {
                                                    _14588 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_14580 == 4));
                                                }
                                                _14592 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_9658));
                                                _14587 = _14588;
                                            }
                                            _14591 = _14592;
                                            _14586 = _14587;
                                        }
                                        _14590 = _14591;
                                        _14585 = _14586;
                                    }
                                    float2 _9428 = float2(0.5) / _9359;
                                    float2 _9431 = _9366 + _9428;
                                    float2 _9437 = (_9366 + float2(0.03125)) - _9428;
                                    float _9444 = _9182 * fast::clamp(1.0 - (_3135 * 0.00048828125), 0.0, 1.0);
                                    int _14595;
                                    if (_9444 > 0.300000011920928955078125)
                                    {
                                        _14595 = 1;
                                    }
                                    else
                                    {
                                        _14595 = (_9444 > 0.100000001490116119384765625) ? 2 : 4;
                                    }
                                    int _9457 = max(1, (_317._m18 / _14595));
                                    float _14597;
                                    _14597 = 0.0;
                                    float _9531;
                                    for (int _14596 = 0; _14596 < _9457; _14597 = _9531, _14596++)
                                    {
                                        float3 _9503 = _9410 + (((_14585 * ((_7845 * _2322[_14596].x) - (_7843 * _2322[_14596].y))) - (_14590 * ((_7843 * _2322[_14596].x) + (_7845 * _2322[_14596].y)))) * _9388);
                                        float3 _9675 = abs(_9503);
                                        float _9677 = _9675.x;
                                        float _9679 = _9675.y;
                                        bool _9680 = _9677 >= _9679;
                                        bool _9688;
                                        if (_9680)
                                        {
                                            _9688 = _9677 >= _9675.z;
                                        }
                                        else
                                        {
                                            _9688 = _9680;
                                        }
                                        float _14598;
                                        float _14603;
                                        float _14608;
                                        int _14613;
                                        if (_9688)
                                        {
                                            bool _9694 = _9503.x > 0.0;
                                            float _14599;
                                            if (_9694)
                                            {
                                                _14599 = -_9503.z;
                                            }
                                            else
                                            {
                                                _14599 = _9503.z;
                                            }
                                            _14613 = _9694 ? 0 : 1;
                                            _14608 = _9677;
                                            _14603 = -_9503.y;
                                            _14598 = _14599;
                                        }
                                        else
                                        {
                                            bool _9714 = _9679 >= _9677;
                                            bool _9722;
                                            if (_9714)
                                            {
                                                _9722 = _9679 >= _9675.z;
                                            }
                                            else
                                            {
                                                _9722 = _9714;
                                            }
                                            float _14600;
                                            float _14605;
                                            float _14610;
                                            int _14615;
                                            if (_9722)
                                            {
                                                bool _9728 = _9503.y > 0.0;
                                                float _14606;
                                                if (_9728)
                                                {
                                                    _14606 = _9503.z;
                                                }
                                                else
                                                {
                                                    _14606 = -_9503.z;
                                                }
                                                _14615 = _9728 ? 2 : 3;
                                                _14610 = _9679;
                                                _14605 = _14606;
                                                _14600 = _9503.x;
                                            }
                                            else
                                            {
                                                bool _9746 = _9503.z > 0.0;
                                                float _14602;
                                                if (_9746)
                                                {
                                                    _14602 = _9503.x;
                                                }
                                                else
                                                {
                                                    _14602 = -_9503.x;
                                                }
                                                _14615 = _9746 ? 4 : 5;
                                                _14610 = _9675.z;
                                                _14605 = -_9503.y;
                                                _14600 = _14602;
                                            }
                                            _14613 = _14615;
                                            _14608 = _14610;
                                            _14603 = _14605;
                                            _14598 = _14600;
                                        }
                                        float2 _9771 = (float2(_14598, _14603) / float2(2.0 * _14608)) + float2(0.5);
                                        _9771.y = 1.0 - _9771.y;
                                        float3 _9527 = float3(fast::clamp(_9366 + (_9771 * float2(0.03125)), _9431, _9437), _9416);
                                        float _14618;
                                        do
                                        {
                                            if (_14613 == 0)
                                            {
                                                _14618 = _2055.sample_compare(_2055Smplr, _9527.xy, _9416);
                                                break;
                                            }
                                            else
                                            {
                                                if (_14613 == 1)
                                                {
                                                    _14618 = _2066.sample_compare(_2066Smplr, _9527.xy, _9416);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_14613 == 2)
                                                    {
                                                        _14618 = _2077.sample_compare(_2077Smplr, _9527.xy, _9416);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_14613 == 3)
                                                        {
                                                            _14618 = _2088.sample_compare(_2088Smplr, _9527.xy, _9416);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            if (_14613 == 4)
                                                            {
                                                                _14618 = _2099.sample_compare(_2099Smplr, _9527.xy, _9416);
                                                                break;
                                                            }
                                                            else
                                                            {
                                                                _14618 = _2106.sample_compare(_2106Smplr, _9527.xy, _9416);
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
                                        _9531 = _14597 + _14618;
                                    }
                                    _14635 = _14597 / float(_9457);
                                    break;
                                } while(false);
                                if (_14635 <= 0.0)
                                {
                                    _14730 = _14356;
                                    _14729 = _14353;
                                    break;
                                }
                                _14730 = _14356 + ((_9296 * _14577) * _14635);
                                _14729 = _14353 + (((_9296 * _14635) * _14330.xyz) * powr(fast::max(0.0, dot(fast::normalize(_9196 + _3130), _14331)), _14330.w));
                                break;
                            } while(false);
                            _15602 = _14730;
                            _15601 = _14729;
                        }
                        else
                        {
                            _15602 = _14356;
                            _15601 = _14353;
                        }
                    }
                    float3 _14407;
                    do
                    {
                        float4 _9947 = _1393.sample(_1393Smplr, _3125._m7);
                        float3 _9955 = ((_9947.xyz * 2.0) - float3(1.0)) * _317._m15;
                        float _9873 = length(_9955);
                        if (_9873 == 0.0)
                        {
                            _14407 = _14356;
                            break;
                        }
                        float _9899 = _9873 * ((dot(_3125._m3, fast::normalize(float3x3(_317._m2[0].xyz, _317._m2[1].xyz, _317._m2[2].xyz) * _9955)) < (-0.25)) ? 0.25 : 1.0);
                        if (_9899 == 0.0)
                        {
                            _14407 = _14356;
                            break;
                        }
                        float3 _9915 = (_3125._m0 * 0.0500000007450580596923828125) + float3(float(_317._m11) * 0.0005000000237487256526947021484375);
                        float3 _9970 = floor(_9915);
                        float3 _9973 = _9915 - _9970;
                        float3 _9981 = (_9973 * _9973) * (float3(3.0) - (_9973 * 2.0));
                        float3 _10055 = fract(_9970 * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _10064 = _10055 + float3(dot(_10055, _10055.yxz + float3(19.1900005340576171875)));
                        float _10066 = _10064.x;
                        float _10068 = _10064.y;
                        float _10071 = _10064.z;
                        float3 _10098 = fract((_9970 + float3(1.0, 0.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _10107 = _10098 + float3(dot(_10098, _10098.yxz + float3(19.1900005340576171875)));
                        float _10109 = _10107.x;
                        float _10111 = _10107.y;
                        float _10114 = _10107.z;
                        float _9995 = _9981.x;
                        float3 _10141 = fract((_9970 + float3(0.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _10150 = _10141 + float3(dot(_10141, _10141.yxz + float3(19.1900005340576171875)));
                        float _10152 = _10150.x;
                        float _10154 = _10150.y;
                        float _10157 = _10150.z;
                        float3 _10184 = fract((_9970 + float3(1.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _10193 = _10184 + float3(dot(_10184, _10184.yxz + float3(19.1900005340576171875)));
                        float _10195 = _10193.x;
                        float _10197 = _10193.y;
                        float _10200 = _10193.z;
                        float _10013 = _9981.z;
                        float3 _10227 = fract((_9970 + float3(0.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _10236 = _10227 + float3(dot(_10227, _10227.yxz + float3(19.1900005340576171875)));
                        float _10238 = _10236.x;
                        float _10240 = _10236.y;
                        float _10243 = _10236.z;
                        float3 _10270 = fract((_9970 + float3(1.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _10279 = _10270 + float3(dot(_10270, _10270.yxz + float3(19.1900005340576171875)));
                        float _10281 = _10279.x;
                        float _10283 = _10279.y;
                        float _10286 = _10279.z;
                        float3 _10313 = fract((_9970 + float3(0.0, 1.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _10322 = _10313 + float3(dot(_10313, _10313.yxz + float3(19.1900005340576171875)));
                        float _10324 = _10322.x;
                        float _10326 = _10322.y;
                        float _10329 = _10322.z;
                        float3 _10356 = fract((_9970 + float3(1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _10365 = _10356 + float3(dot(_10356, _10356.yxz + float3(19.1900005340576171875)));
                        float _10367 = _10365.x;
                        float _10369 = _10365.y;
                        float _10372 = _10365.z;
                        float _10050 = mix(mix(mix(dot(_9973, float3(-1.0) + (fract(float3((_10066 + _10068) * _10071, (_10066 + _10071) * _10068, (_10068 + _10071) * _10066)) * 2.0)), dot(_9973 - float3(1.0, 0.0, 0.0), float3(-1.0) + (fract(float3((_10109 + _10111) * _10114, (_10109 + _10114) * _10111, (_10111 + _10114) * _10109)) * 2.0)), _9995), mix(dot(_9973 - float3(0.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_10152 + _10154) * _10157, (_10152 + _10157) * _10154, (_10154 + _10157) * _10152)) * 2.0)), dot(_9973 - float3(1.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_10195 + _10197) * _10200, (_10195 + _10200) * _10197, (_10197 + _10200) * _10195)) * 2.0)), _9995), _10013), mix(mix(dot(_9973 - float3(0.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_10238 + _10240) * _10243, (_10238 + _10243) * _10240, (_10240 + _10243) * _10238)) * 2.0)), dot(_9973 - float3(1.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_10281 + _10283) * _10286, (_10281 + _10286) * _10283, (_10283 + _10286) * _10281)) * 2.0)), _9995), mix(dot(_9973 - float3(0.0, 1.0, 1.0), float3(-1.0) + (fract(float3((_10324 + _10326) * _10329, (_10324 + _10329) * _10326, (_10326 + _10329) * _10324)) * 2.0)), dot(_9973 - float3(1.0), float3(-1.0) + (fract(float3((_10367 + _10369) * _10372, (_10367 + _10372) * _10369, (_10369 + _10372) * _10367)) * 2.0)), _9995), _10013), _9981.y);
                        _14407 = _14356 + fast::max(float3(0.0), ((_8279 + _14356) * _9899) * fast::clamp(powr(1.019999980926513671875 - abs(_10050), 5.0), 0.0, 1.0));
                        break;
                    } while(false);
                    float3 _7857 = float3(_7823);
                    _14413 = mix(_8279, _3125._m9, _7857);
                    _14412 = mix(_14407, _3125._m10, _7857);
                    _14411 = _14353 * (1.0 - _7823);
                }
                else
                {
                    _14413 = _3125._m9;
                    _14412 = _3125._m10;
                    _14411 = float3(0.0);
                }
                bool _10417 = (_991._m7 & 112) != int(0u);
                bool _10421 = (_991._m7 & 8) != int(0u);
                bool _10424 = _991._m14 != 0;
                float3 _14426;
                float3 _14427;
                _14427 = _14412;
                _14426 = _14411;
                float3 _15615;
                float3 _15616;
                float _15670;
                float _14488;
                for (int _14425 = 0; _14425 < _317._m27; _14488 = _15670, _14427 = _15616, _14426 = _15615, _14425++)
                {
                    float3 _10444 = fast::normalize(_317._m2 * float4(_317._m29[_14425]._m0.xyz, 0.0)).xyz;
                    float _10448 = dot(_10444, _14331);
                    float _14456;
                    if ((_10417 || _10421) || _10424)
                    {
                        _14456 = abs(_10448);
                    }
                    else
                    {
                        _14456 = fast::max(0.0, _10448);
                    }
                    if (_14456 <= 0.0)
                    {
                        _15670 = _14488;
                        _15616 = _14427;
                        _15615 = _14426;
                        continue;
                    }
                    float _14506;
                    if (_317._m29[_14425]._m5 > 0.0)
                    {
                        float _10563 = mix(1.0, _1586.sample(_1586Smplr, (((_3125._m0.xy + (_317._m41.xy * (_317._m41.z - _3125._m0.z))) - _317._m40.xy) * _317._m40.zw), level(0.0)).x, _317._m29[_14425]._m5 * fast::clamp(1.0 - ((_3125._m0.z - _317._m41.z) * _317._m41.w), 0.0, 1.0));
                        if (_10563 <= 0.0)
                        {
                            _15670 = _14488;
                            _15616 = _14427;
                            _15615 = _14426;
                            continue;
                        }
                        _14506 = _10563;
                    }
                    else
                    {
                        _14506 = 1.0;
                    }
                    float3 _10484 = fast::normalize(_3125._m1);
                    float _14483;
                    do
                    {
                        if (_317._m29[_14425]._m3 == 0)
                        {
                            _14483 = 1.0;
                            break;
                        }
                        float2 _10615 = float2(1.0) / float2(int3(_1701.get_width(), _1701.get_height(), _1701.get_array_size()).xy);
                        bool _14475;
                        float _14484;
                        int _14459 = 0;
                        for (;;)
                        {
                            if (_14459 < _317._m29[_14425]._m3)
                            {
                                int _10698 = _14459 / 4;
                                int _10700 = spvSMod(_14459, 4);
                                float4 _10716 = _317._m29[_14425]._m7[_14459] * float4(_3125._m0 + (_10484 * _317._m29[_14425]._m2[_10698][_10700]), 1.0);
                                float _10719 = _10716.x * 0.5;
                                float _10720 = _10719 + 0.5;
                                float _10723 = _10716.y * 0.5;
                                float _10724 = 0.5 - _10723;
                                float _10726 = _10716.z;
                                float3 _10727 = float3(_10720, _10724, _10726);
                                float _10743 = _10615.x * 2.0;
                                float _10744 = fast::min(fast::min(_10720, _10724), fast::min(0.5 - _10719, _10723 + 0.5)) - _10743;
                                if ((isunordered(_10744, 0.0) || _10744 < 0.0))
                                {
                                    _14459++;
                                    continue;
                                }
                                float _10792 = float(_317._m29[_14425]._m4 + _14459);
                                int _14460;
                                float _14461;
                                _14461 = 0.0;
                                _14460 = -1;
                                float _14482;
                                for (; _14460 <= 1; _14461 = _14482, _14460++)
                                {
                                    _14482 = _14461;
                                    for (int _14480 = -1; _14480 <= 1; )
                                    {
                                        float4 _10819 = float4(_10727.xy + (float2(float(_14460), float(_14480)) * _10615), _10792, _10726);
                                        _14482 += _1701.sample_compare(_1701Smplr, _10819.xy, uint(rint(_10819.z)), _10726);
                                        _14480++;
                                        continue;
                                    }
                                }
                                float _10833 = _14461 * 0.111111111938953399658203125;
                                int _10764 = _14459 + 1;
                                bool _10770 = _317._m29[_14425]._m6 > 0.0;
                                float _14462;
                                if ((_10764 == _317._m29[_14425]._m3) && _10770)
                                {
                                    _14462 = mix(1.0, _10833, fast::clamp(_10744 / _317._m29[_14425]._m6, 0.0, 1.0));
                                }
                                else
                                {
                                    _14462 = _10833;
                                }
                                float _10640 = _10744 * 10.0;
                                bool _10642 = _10640 < 1.0;
                                bool _10649;
                                if (_10642)
                                {
                                    _10649 = _10764 < _317._m29[_14425]._m3;
                                }
                                else
                                {
                                    _10649 = _10642;
                                }
                                float _14472;
                                if (_10649)
                                {
                                    float4 _10858 = _317._m29[_14425]._m7[_10764] * float4(_3125._m0 + (_10484 * _317._m29[_14425]._m2[_10764 / 4][spvSMod(_10764, 4)]), 1.0);
                                    float _10861 = _10858.x * 0.5;
                                    float _10862 = _10861 + 0.5;
                                    float _10865 = _10858.y * 0.5;
                                    float _10866 = 0.5 - _10865;
                                    float _10868 = _10858.z;
                                    float3 _10869 = float3(_10862, _10866, _10868);
                                    float _10886 = fast::min(fast::min(_10862, _10866), fast::min(0.5 - _10861, _10865 + 0.5)) - _10743;
                                    float _14473;
                                    if (_10886 >= 0.0)
                                    {
                                        float _10934 = float(_317._m29[_14425]._m4 + _10764);
                                        int _14467;
                                        float _14468;
                                        _14468 = 0.0;
                                        _14467 = -1;
                                        float _14479;
                                        for (; _14467 <= 1; _14468 = _14479, _14467++)
                                        {
                                            _14479 = _14468;
                                            for (int _14477 = -1; _14477 <= 1; )
                                            {
                                                float4 _10961 = float4(_10869.xy + (float2(float(_14467), float(_14477)) * _10615), _10934, _10868);
                                                _14479 += _1701.sample_compare(_1701Smplr, _10961.xy, uint(rint(_10961.z)), _10868);
                                                _14477++;
                                                continue;
                                            }
                                        }
                                        float _10975 = _14468 * 0.111111111938953399658203125;
                                        float _14469;
                                        if (((_14459 + 2) == _317._m29[_14425]._m3) && _10770)
                                        {
                                            _14469 = mix(1.0, _10975, fast::clamp(_10886 / _317._m29[_14425]._m6, 0.0, 1.0));
                                        }
                                        else
                                        {
                                            _14469 = _10975;
                                        }
                                        _14473 = mix(_14469, _14462, _10640);
                                    }
                                    else
                                    {
                                        float _14474;
                                        if (_10770)
                                        {
                                            _14474 = mix(1.0, _14462, _10640);
                                        }
                                        else
                                        {
                                            _14474 = _14462;
                                        }
                                        _14473 = _14474;
                                    }
                                    _14472 = _14473;
                                }
                                else
                                {
                                    _14472 = _14462;
                                }
                                _14484 = _14472;
                                _14475 = true;
                                break;
                            }
                            else
                            {
                                _14484 = _14488;
                                _14475 = false;
                                break;
                            }
                        }
                        if (_14475)
                        {
                            _14483 = _14484;
                            break;
                        }
                        _14483 = 1.0;
                        break;
                    } while(false);
                    float _10490 = _14506 * _14483;
                    if (_10490 <= 0.0)
                    {
                        _15670 = _14483;
                        _15616 = _14427;
                        _15615 = _14426;
                        continue;
                    }
                    float3 _10995 = (_317._m29[_14425]._m1.xyz * _317._m29[_14425]._m1.w) * _317._m13;
                    float3 _11008 = powr(fast::max(mix(float3(dot(_10995, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _10995, float3(_317._m14)), float3(0.0)), float3(2.2000000476837158203125));
                    _15670 = _14483;
                    _15616 = _14427 + ((_11008 * _14456) * _10490);
                    _15615 = _14426 + (((_11008 * _10490) * _14330.xyz) * powr(fast::max(0.0, dot(fast::normalize(_10444 + _3130), _14331)), _14330.w));
                }
                float4 _3416 = out.m_3119;
                float3 _11056 = powr(fast::max((powr(fast::max(_3416.xyz, float3(0.0)), float3(2.2000000476837158203125)) * mix(float3(1.0), (_14413 * (1.0 - (in.m_3067 * _317._m16))) + _14427, float3(_991._m19))) + (_14426 * _991._m19), float3(0.0)), float3(0.4545454680919647216796875));
                out.m_3119.x = _11056.x;
                out.m_3119.y = _11056.y;
                out.m_3119.z = _11056.z;
            }
            if ((_991._m14 & 262144) == 262144)
            {
                float4 _3442 = out.m_3119;
                float3 _3444 = _3442.xyz + (_14196.xyz * _991._m20);
                out.m_3119.x = _3444.x;
                out.m_3119.y = _3444.y;
                out.m_3119.z = _3444.z;
            }
            float4 _3452 = out.m_3119;
            float4 _14454;
            do
            {
                float _11189 = _317._m6.w * _317._m34;
                float3 _11263 = transpose(float3x3(_317._m2[0].xyz, _317._m2[1].xyz, _317._m2[2].xyz)) * _317._m2[3].xyz;
                float3 _11264 = -_11263;
                float _11216 = _11264.z;
                float _11220 = fast::min(_11216, _3125._m0.z);
                float _11224 = fast::max(_11216, _3125._m0.z);
                float _11227 = _11224 - _11220;
                float _14431;
                if (_11227 > 1.0)
                {
                    _14431 = ((fast::min(_11224, _317._m35) - fast::min(_11220, _317._m35)) + (_317._m37 * (exp((-fast::max(fast::max(_11220, _317._m35) - _317._m35, 0.0)) / _317._m37) - exp((-fast::max(fast::max(_11224, _317._m35) - _317._m35, 0.0)) / _317._m37)))) / _11227;
                }
                else
                {
                    _14431 = exp((-fast::max((0.5 * (_11220 + _11224)) - _317._m35, 0.0)) / _317._m37);
                }
                float _11203 = _11189 * smoothstep(_317._m7.x, fast::max(_317._m7.y, _317._m7.x + 1.0), _3135 * mix(_14431, 1.0, _317._m36));
                float _14436;
                do
                {
                    if (_317._m6.w <= 0.0)
                    {
                        _14436 = 0.0;
                        break;
                    }
                    float _14432;
                    do
                    {
                        if (_317._m28.y <= 0.0)
                        {
                            _14432 = 0.0;
                            break;
                        }
                        _14432 = smoothstep(_317._m28.x, fast::max(_317._m28.y, _317._m28.x + 1.0), distance(_11264, _3125._m0));
                        break;
                    } while(false);
                    float _14435;
                    do
                    {
                        if (_317._m7.w <= 0.0)
                        {
                            _14435 = 0.0;
                            break;
                        }
                        float _14434;
                        _14434 = 0.0;
                        for (int _14433 = 0; _14433 < 16; )
                        {
                            float2 _11431 = mix(_11264.xy, _3125._m0.xy, float2((float(_14433) + 0.5) * 0.0625));
                            float2 _11442 = fast::min(_11431 - _317._m8.xy, _317._m8.zw - _11431);
                            _14434 += (1.0 - smoothstep(0.0, _317._m7.w, fast::min(_11442.x, _11442.y)));
                            _14433++;
                            continue;
                        }
                        _14435 = 1.0 - exp(-(((_14434 * 0.375) * distance(_11264.xy, _3125._m0.xy)) / _317._m7.w));
                        break;
                    } while(false);
                    _14436 = _317._m6.w * fast::max(_14432, _14435);
                    break;
                } while(false);
                float _14443;
                if ((_991._m14 & 16777216) == 16777216)
                {
                    _14443 = 1.0 - smoothstep(_991._m24, _991._m25, _3135);
                }
                else
                {
                    _14443 = 1.0;
                }
                if ((_991._m14 & 67108864) == 67108864)
                {
                    float3 _11098 = mix(_3452.xyz, _317._m6.xyz, float3(_11203));
                    float4 _14147;
                    _14147.x = _11098.x;
                    _14147.y = _11098.y;
                    _14147.z = _11098.z;
                    float3 _11482 = fast::normalize(_3125._m0 + _11263);
                    float4 _11516 = _890.sample(_890Smplr, float3(-_11482.x, _11482.yz));
                    float _11539 = fast::max(dot(_11482, _317._m31.xyz), 0.0);
                    float _11543 = 1.0 - abs(_11482.z);
                    float _14449;
                    do
                    {
                        if (_317._m7.z <= 0.0)
                        {
                            _14449 = 0.0;
                            break;
                        }
                        float3 _11598 = fast::normalize(_11482);
                        float _11600 = _11598.z;
                        float _14448;
                        if (_11600 > 0.0)
                        {
                            _14448 = fast::clamp((fast::max(_317._m35 - _11216, 0.0) + (_317._m37 * exp((-fast::max(fast::max(_11216, _317._m35) - _317._m35, 0.0)) / _317._m37))) / (_11600 * _317._m7.y), 0.0, 1.0);
                        }
                        else
                        {
                            _14448 = 1.0;
                        }
                        _14449 = (_11189 * (1.0 - smoothstep(0.0, _317._m7.z, _11600))) * mix(_14448, 1.0, _317._m36);
                        break;
                    } while(false);
                    _14454 = float4(mix(_14147.xyz, mix((_11516.xyz * _317._m30.xyz) + (_317._m33.xyz * ((((((_11539 * _11539) * _11539) * _11539) * _11543) * _11543) + (0.5 * powr(_11539, 64.0)))), _317._m6.xyz, float3(fast::max(_14449, _317._m6.w * _317._m30.w))), float3(_14436)), _3452.w * _14443);
                    break;
                }
                float4 _14455;
                if (_991._m26 < 0.0)
                {
                    if (_14443 < 0.5)
                    {
                        discard_fragment();
                    }
                    float3 _11139 = mix(_3452.xyz, _317._m6.xyz, float3(_11203));
                    float4 _14169 = _3452;
                    _14169.x = _11139.x;
                    _14169.y = _11139.y;
                    _14169.z = _11139.z;
                    float3 _11683 = fast::normalize(_3125._m0 + _11263);
                    float4 _11717 = _890.sample(_890Smplr, float3(-_11683.x, _11683.yz));
                    float _11740 = fast::max(dot(_11683, _317._m31.xyz), 0.0);
                    float _11744 = 1.0 - abs(_11683.z);
                    float _14445;
                    do
                    {
                        if (_317._m7.z <= 0.0)
                        {
                            _14445 = 0.0;
                            break;
                        }
                        float3 _11799 = fast::normalize(_11683);
                        float _11801 = _11799.z;
                        float _14444;
                        if (_11801 > 0.0)
                        {
                            _14444 = fast::clamp((fast::max(_317._m35 - _11216, 0.0) + (_317._m37 * exp((-fast::max(fast::max(_11216, _317._m35) - _317._m35, 0.0)) / _317._m37))) / (_11801 * _317._m7.y), 0.0, 1.0);
                        }
                        else
                        {
                            _14444 = 1.0;
                        }
                        _14445 = (_11189 * (1.0 - smoothstep(0.0, _317._m7.z, _11801))) * mix(_14444, 1.0, _317._m36);
                        break;
                    } while(false);
                    float3 _11152 = mix(_14169.xyz, mix((_11717.xyz * _317._m30.xyz) + (_317._m33.xyz * ((((((_11740 * _11740) * _11740) * _11740) * _11744) * _11744) + (0.5 * powr(_11740, 64.0)))), _317._m6.xyz, float3(fast::max(_14445, _317._m6.w * _317._m30.w))), float3(_14436));
                    float4 _14182 = _14169;
                    _14182.x = _11152.x;
                    _14182.y = _11152.y;
                    _14182.z = _11152.z;
                    _14455 = _14182;
                }
                else
                {
                    _14455 = mix(float4(_991._m26, _991._m26, _991._m26, _991._m27), _3452, float4(((1.0 - _11203) * (1.0 - _14436)) * _14443));
                }
                _14454 = _14455;
                break;
            } while(false);
            out.m_3119 = _14454;
        }
        if (_317._m26 == 1)
        {
            float3 _15120;
            do
            {
                int3 _11928 = clamp(int3(floor(((_3125._m0 - _317._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_317._m5._m3.xyz) - int3(1));
                int _11955 = (((((_11928.z * int(_317._m5._m3.y)) + _11928.y) * int(_317._m5._m3.x)) + _11928.x) * 2) + 1;
                if (_1319._m0[_11955] < 3)
                {
                    _15120 = float3(0.0, 0.20000000298023223876953125, 1.0);
                    break;
                }
                else
                {
                    if (_1319._m0[_11955] < 6)
                    {
                        _15120 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                        break;
                    }
                    else
                    {
                        if (_1319._m0[_11955] < 9)
                        {
                            _15120 = float3(1.0, 0.60000002384185791015625, 0.0);
                            break;
                        }
                    }
                }
                _15120 = float3(1.0, 0.100000001490116119384765625, 0.0);
                break;
            } while(false);
            out.m_3119.x = _15120.x;
            out.m_3119.y = _15120.y;
            out.m_3119.z = _15120.z;
        }
        break;
    } while(false);
    return out;
}


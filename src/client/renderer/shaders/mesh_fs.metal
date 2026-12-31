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

constant float _14197 = {};
constant float3 _14206 = {};
constant float4 _14231 = {};
constant float4 _15822 = {};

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
            float3 _3559 = float3(_3128._m6, 0.0);
            float4 _3560 = _967.sample(_967Smplr, _3559.xy, uint(rint(_3559.z)));
            float4 _14922;
            do
            {
                if (int3(_967.get_width(), _967.get_height(), _967.get_array_size()).z < 4)
                {
                    _14922 = float4(0.0);
                    break;
                }
                float3 _3577 = float3(_3128._m6, 3.0);
                _14922 = _967.sample(_967Smplr, _3577.xy, uint(rint(_3577.z)));
                break;
            } while(false);
            float3 _3168 = _3560.xyz * (1.0 - _14922.w);
            _3560.x = _3168.x;
            _3560.y = _3168.y;
            _3560.z = _3168.z;
            float3 _3187 = _3560.xyz + ((_991._m31[0] * _14922.x).xyz * _14922.w);
            float4 _13613 = _3560;
            _13613.x = _3187.x;
            _13613.y = _3187.y;
            _13613.z = _3187.z;
            float3 _3206 = _13613.xyz + ((_991._m31[1] * _14922.y).xyz * _14922.w);
            float4 _13621 = _13613;
            _13621.x = _3206.x;
            _13621.y = _3206.y;
            _13621.z = _3206.z;
            float3 _3225 = _13621.xyz + ((_991._m31[2] * _14922.z).xyz * _14922.w);
            float4 _13629 = _13621;
            _13629.x = _3225.x;
            _13629.y = _3225.y;
            _13629.z = _3225.z;
            float4 _14926;
            if (_317._m26 == 2)
            {
                float3 _14924;
                do
                {
                    int3 _3640 = clamp(int3(floor(((_3128._m0 - _317._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_317._m5._m3.xyz) - int3(1));
                    int _3667 = (((((_3640.z * int(_317._m5._m3.y)) + _3640.y) * int(_317._m5._m3.x)) + _3640.x) * 2) + 1;
                    if (_1319._m0[_3667] < 3)
                    {
                        _14924 = float3(0.0, 0.20000000298023223876953125, 1.0);
                        break;
                    }
                    else
                    {
                        if (_1319._m0[_3667] < 6)
                        {
                            _14924 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                            break;
                        }
                        else
                        {
                            if (_1319._m0[_3667] < 9)
                            {
                                _14924 = float3(1.0, 0.60000002384185791015625, 0.0);
                                break;
                            }
                        }
                    }
                    _14924 = float3(1.0, 0.100000001490116119384765625, 0.0);
                    break;
                } while(false);
                float3 _3589 = _14924 * (0.5 + dot(_13629.xyz, float3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625)));
                float4 _13638 = _13629;
                _13638.x = _3589.x;
                _13638.y = _3589.y;
                _13638.z = _3589.z;
                _14926 = _13638;
            }
            else
            {
                _14926 = _13629;
            }
            out.m_3122 = _14926 * _3128._m8;
            float _3703 = fast::clamp((_3138 - _317._m17) * 0.0078125, 0.0, 1.0);
            bool _3708 = _3703 < 1.0;
            float4 _14983;
            float3 _14984;
            if ((_317._m27 > 0) || _3708)
            {
                float4 _14977;
                float3 _14978;
                if ((_991._m14 & 131072) == 131072)
                {
                    _14978 = fast::normalize(_3128._m3);
                    _14977 = float4(_14926.xyz, powr(1.0 + _991._m11, 4.0));
                }
                else
                {
                    float3 _3840 = float3(_3128._m6, 1.0);
                    float3 _3851 = float3(_991._m9, _991._m9, 1.0);
                    float3 _3875 = float3(_3128._m6, 2.0);
                    float4 _3876 = _967.sample(_967Smplr, _3875.xy, uint(rint(_3875.z)));
                    float2 _3908;
                    _3908.x = _967.calculate_clamped_lod(_967Smplr, _3128._m6);
                    _3908.y = _967.calculate_unclamped_lod(_967Smplr, _3128._m6);
                    float _3930 = powr(1.0 + (_991._m11 * _3876.w), 4.0);
                    _14978 = fast::normalize(float3x3(_3128._m4, _3128._m5, _3128._m3) * (((_967.sample(_967Smplr, _3840.xy, uint(rint(_3840.z))).xyz * 2.0) - float3(1.0)) * _3851));
                    _14977 = float4(_3876.xyz * _991._m10, _3930 * fast::min(1.0 / (1.0 + (_3930 * ((1.0 / fast::clamp(length(((_967.sample(_967Smplr, _3840.xy, uint(rint(_3840.z)), level(0.0)).xyz * 2.0) - float3(1.0)) * _3851), 0.0, 1.0)) - 1.0))), 1.0 / (1.0 + (_3930 * ((1.0 / fast::clamp(length(((_967.sample(_967Smplr, _3840.xy, uint(rint(_3840.z)), level(fast::max(1.0, _3908.x))).xyz * 2.0) - float3(1.0)) * _3851), 0.0, 1.0)) - 1.0)))));
                }
                float3 _3982 = powr(fast::max(_14977.xyz, float3(0.0)), float3(2.2000000476837158203125));
                float4 _13653 = _14977;
                _13653.x = _3982.x;
                _13653.y = _3982.y;
                _13653.z = _3982.z;
                _14984 = _14978;
                _14983 = _13653;
            }
            else
            {
                _14984 = _14206;
                _14983 = _14231;
            }
            float3 _15064;
            float3 _15065;
            float3 _15066;
            if (_3708)
            {
                float _3990 = fract(sin(dot(_3128._m0, float3(12.98980045318603515625, 78.233001708984375, 45.16400146484375))) * 43758.546875) * 6.28318500518798828125;
                float _3723 = sin(_3990);
                float _3725 = cos(_3990);
                float3 _4105 = fast::normalize(_3128._m1);
                float _4126 = 0.5 * _4105.z;
                float4 _4164 = _1408.sample(_1408Smplr, _3128._m7);
                float4 _4171 = _1408.sample(_1408Smplr, _3128._m7);
                float _4136 = fast::max(0.25, _4164.y) * (1.0 - (_4171.x * _317._m16));
                float3 _14995;
                _14995 = float3(0.0);
                for (int _14994 = 0; _14994 < _317._m27; )
                {
                    float3 _4224 = (_317._m29[_14994]._m1.xyz * _317._m29[_14994]._m1.w) * _317._m13;
                    _14995 += (powr(fast::max(mix(float3(dot(_4224, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _4224, float3(_317._m14)), float3(0.0)), float3(2.2000000476837158203125)) * fast::max(_317._m29[_14994]._m0.z, 0.0));
                    _14994++;
                    continue;
                }
                float3 _4159 = (powr(fast::max((powr(float3(2.0) + _890.sample(_890Smplr, _4105, level(6.0)).xyz, float3(2.0)) * float3(_317._m12)) * _4136, float3(0.0)), float3(2.2000000476837158203125)) * mix(0.5, 1.0, 0.5 + _4126)) + (((_14995 * float3(0.1500000059604644775390625, 0.1599999964237213134765625, 0.0900000035762786865234375)) * powr(fast::max(float3(_4136), float3(0.0)), float3(2.2000000476837158203125))) * (0.5 - _4126));
                float3 _15007;
                float3 _15010;
                if (_317._m23 == 0)
                {
                    int3 _4265 = clamp(int3(floor(((_3128._m0 - _317._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_317._m5._m3.xyz) - int3(1));
                    int _4286 = ((((_4265.z * int(_317._m5._m3.y)) + _4265.y) * int(_317._m5._m3.x)) + _4265.x) * 2;
                    int _4292 = _4286 + 1;
                    float3 _15008;
                    float3 _15011;
                    _15011 = float3(0.0);
                    _15008 = float3(0.0);
                    float3 _15540;
                    float3 _15541;
                    for (int _14996 = 0; _14996 < _1319._m0[_4292]; _15011 = _15541, _15008 = _15540, _14996++)
                    {
                        int _4035 = _1319._m0[_4286] + _14996;
                        do
                        {
                            float3 _4329 = _2707._m1[_1336._m0[_4035]]._m0.xyz - _3128._m0;
                            float _4338 = fast::clamp(1.0 - (length(_4329) / _2707._m1[_1336._m0[_4035]]._m0.w), 0.0, 1.0);
                            if (_4338 <= 0.0)
                            {
                                _15541 = _15011;
                                _15540 = _15008;
                                break;
                            }
                            float3 _4352 = fast::normalize(_317._m2 * float4(_4329, 0.0)).xyz;
                            float _4367 = dot(_4352, _14984);
                            float _15388;
                            if ((((_991._m7 & 112) != int(0u)) || ((_991._m7 & 8) != int(0u))) || (_991._m14 != 0))
                            {
                                _15388 = abs(_4367);
                            }
                            else
                            {
                                _15388 = fast::max(0.0, _4367);
                            }
                            if ((_4338 * _15388) <= 0.0)
                            {
                                _15541 = _15011;
                                _15540 = _15008;
                                break;
                            }
                            float3 _4439 = (_2707._m1[_1336._m0[_4035]]._m1.xyz * _2707._m1[_1336._m0[_4035]]._m1.w) * _317._m13;
                            float3 _4452 = powr(fast::max(mix(float3(dot(_4439, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _4439, float3(_317._m14)) * _4338, float3(0.0)), float3(2.2000000476837158203125));
                            float _15446;
                            do
                            {
                                if (_2707._m1[_1336._m0[_4035]]._m2.x < 0.0)
                                {
                                    _15446 = 1.0;
                                    break;
                                }
                                float2 _4515 = float2(int2(_2055.get_width(), _2055.get_height()));
                                float2 _4522 = _2707._m1[_1336._m0[_4035]]._m2 / _4515;
                                float3 _4532 = _3128._m0 - _2707._m1[_1336._m0[_4035]]._m0.xyz;
                                float _4544 = ((_2707._m1[_1336._m0[_4035]]._m0.w * 3.0) * (length(_4532) / _2707._m1[_1336._m0[_4035]]._m0.w)) * 0.004999999888241291046142578125;
                                float3 _4566 = (_3128._m0 + ((_3128._m1 * _4544) * (1.0 - fast::max(dot(_3128._m1, fast::normalize(-_4532)), 0.0)))) - _2707._m1[_1336._m0[_4035]]._m0.xyz;
                                float _4572 = length(_4566) / _2707._m1[_1336._m0[_4035]]._m0.w;
                                float3 _4703 = abs(_4566);
                                float _4705 = _4703.x;
                                float _4707 = _4703.y;
                                bool _4708 = _4705 >= _4707;
                                bool _4716;
                                if (_4708)
                                {
                                    _4716 = _4705 >= _4703.z;
                                }
                                else
                                {
                                    _4716 = _4708;
                                }
                                int _15391;
                                if (_4716)
                                {
                                    _15391 = (_4566.x > 0.0) ? 0 : 1;
                                }
                                else
                                {
                                    bool _4742 = _4707 >= _4705;
                                    bool _4750;
                                    if (_4742)
                                    {
                                        _4750 = _4707 >= _4703.z;
                                    }
                                    else
                                    {
                                        _4750 = _4742;
                                    }
                                    int _15393;
                                    if (_4750)
                                    {
                                        _15393 = (_4566.y > 0.0) ? 2 : 3;
                                    }
                                    else
                                    {
                                        _15393 = (_4566.z > 0.0) ? 4 : 5;
                                    }
                                    _15391 = _15393;
                                }
                                float3 _15396;
                                float3 _15401;
                                if (_15391 == 0)
                                {
                                    _15401 = float3(0.0, -1.0, 0.0);
                                    _15396 = float3(0.0, 0.0, -1.0);
                                }
                                else
                                {
                                    float3 _15397;
                                    float3 _15402;
                                    if (_15391 == 1)
                                    {
                                        _15402 = float3(0.0, -1.0, 0.0);
                                        _15397 = float3(0.0, 0.0, 1.0);
                                    }
                                    else
                                    {
                                        float3 _15398;
                                        float3 _15403;
                                        if (_15391 == 2)
                                        {
                                            _15403 = float3(0.0, 0.0, 1.0);
                                            _15398 = float3(1.0, 0.0, 0.0);
                                        }
                                        else
                                        {
                                            bool _4814 = _15391 == 3;
                                            float3 _15399;
                                            if (_4814)
                                            {
                                                _15399 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                _15399 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_15391 == 4));
                                            }
                                            _15403 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_4814));
                                            _15398 = _15399;
                                        }
                                        _15402 = _15403;
                                        _15397 = _15398;
                                    }
                                    _15401 = _15402;
                                    _15396 = _15397;
                                }
                                float2 _4584 = float2(0.5) / _4515;
                                float2 _4587 = _4522 + _4584;
                                float2 _4593 = (_4522 + float2(0.03125)) - _4584;
                                float _4600 = _4338 * fast::clamp(1.0 - (_3138 * 0.00048828125), 0.0, 1.0);
                                int _15406;
                                if (_4600 > 0.300000011920928955078125)
                                {
                                    _15406 = 1;
                                }
                                else
                                {
                                    _15406 = (_4600 > 0.100000001490116119384765625) ? 2 : 4;
                                }
                                int _4613 = max(1, (_317._m18 / _15406));
                                float _15408;
                                _15408 = 0.0;
                                float _4687;
                                for (int _15407 = 0; _15407 < _4613; _15408 = _4687, _15407++)
                                {
                                    float3 _4659 = _4566 + (((_15396 * ((_3725 * _2322[_15407].x) - (_3723 * _2322[_15407].y))) - (_15401 * ((_3723 * _2322[_15407].x) + (_3725 * _2322[_15407].y)))) * _4544);
                                    float3 _4831 = abs(_4659);
                                    float _4833 = _4831.x;
                                    float _4835 = _4831.y;
                                    bool _4836 = _4833 >= _4835;
                                    bool _4844;
                                    if (_4836)
                                    {
                                        _4844 = _4833 >= _4831.z;
                                    }
                                    else
                                    {
                                        _4844 = _4836;
                                    }
                                    float _15409;
                                    float _15414;
                                    float _15419;
                                    int _15424;
                                    if (_4844)
                                    {
                                        bool _4850 = _4659.x > 0.0;
                                        float _15410;
                                        if (_4850)
                                        {
                                            _15410 = -_4659.z;
                                        }
                                        else
                                        {
                                            _15410 = _4659.z;
                                        }
                                        _15424 = _4850 ? 0 : 1;
                                        _15419 = _4833;
                                        _15414 = -_4659.y;
                                        _15409 = _15410;
                                    }
                                    else
                                    {
                                        bool _4870 = _4835 >= _4833;
                                        bool _4878;
                                        if (_4870)
                                        {
                                            _4878 = _4835 >= _4831.z;
                                        }
                                        else
                                        {
                                            _4878 = _4870;
                                        }
                                        float _15411;
                                        float _15416;
                                        float _15421;
                                        int _15426;
                                        if (_4878)
                                        {
                                            bool _4884 = _4659.y > 0.0;
                                            float _15417;
                                            if (_4884)
                                            {
                                                _15417 = _4659.z;
                                            }
                                            else
                                            {
                                                _15417 = -_4659.z;
                                            }
                                            _15426 = _4884 ? 2 : 3;
                                            _15421 = _4835;
                                            _15416 = _15417;
                                            _15411 = _4659.x;
                                        }
                                        else
                                        {
                                            bool _4902 = _4659.z > 0.0;
                                            float _15413;
                                            if (_4902)
                                            {
                                                _15413 = _4659.x;
                                            }
                                            else
                                            {
                                                _15413 = -_4659.x;
                                            }
                                            _15426 = _4902 ? 4 : 5;
                                            _15421 = _4831.z;
                                            _15416 = -_4659.y;
                                            _15411 = _15413;
                                        }
                                        _15424 = _15426;
                                        _15419 = _15421;
                                        _15414 = _15416;
                                        _15409 = _15411;
                                    }
                                    float2 _4927 = (float2(_15409, _15414) / float2(2.0 * _15419)) + float2(0.5);
                                    _4927.y = 1.0 - _4927.y;
                                    float3 _4683 = float3(fast::clamp(_4522 + (_4927 * float2(0.03125)), _4587, _4593), _4572);
                                    float _15429;
                                    do
                                    {
                                        if (_15424 == 0)
                                        {
                                            _15429 = _2055.sample_compare(_2055Smplr, _4683.xy, _4572);
                                            break;
                                        }
                                        else
                                        {
                                            if (_15424 == 1)
                                            {
                                                _15429 = _2066.sample_compare(_2066Smplr, _4683.xy, _4572);
                                                break;
                                            }
                                            else
                                            {
                                                if (_15424 == 2)
                                                {
                                                    _15429 = _2077.sample_compare(_2077Smplr, _4683.xy, _4572);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_15424 == 3)
                                                    {
                                                        _15429 = _2088.sample_compare(_2088Smplr, _4683.xy, _4572);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_15424 == 4)
                                                        {
                                                            _15429 = _2099.sample_compare(_2099Smplr, _4683.xy, _4572);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            _15429 = _2106.sample_compare(_2106Smplr, _4683.xy, _4572);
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
                                    _4687 = _15408 + _15429;
                                }
                                _15446 = _15408 / float(_4613);
                                break;
                            } while(false);
                            if (_15446 <= 0.0)
                            {
                                _15541 = _15011;
                                _15540 = _15008;
                                break;
                            }
                            _15541 = _15011 + ((_4452 * _15388) * _15446);
                            _15540 = _15008 + (((_4452 * _15446) * _14983.xyz) * powr(fast::max(0.0, dot(fast::normalize(_4352 + _3133), _14984)), _14983.w));
                            break;
                        } while(false);
                    }
                    _15010 = _15011;
                    _15007 = _15008;
                }
                else
                {
                    _15010 = float3(0.0);
                    _15007 = float3(0.0);
                }
                float3 _15006;
                float3 _15009;
                _15009 = _15010;
                _15006 = _15007;
                spvUnsafeArray<uint4, 4> _4003;
                float3 _15642;
                float3 _15643;
                for (int _14997 = 0; _14997 < _2737._m0; _15009 = _15643, _15006 = _15642, _14997++)
                {
                    _4003[0] = _2744._m0[0u];
                    _4003[1] = _2744._m0[1u];
                    _4003[2] = _2744._m0[2u];
                    _4003[3] = _2744._m0[3u];
                    if ((_4003[_14997 >> 7][(_14997 >> 5) & 3] & (1u << uint(_14997 & 31))) != 0u)
                    {
                        float3 _15360;
                        float3 _15361;
                        do
                        {
                            float3 _5053 = _2737._m1[_14997]._m0.xyz - _3128._m0;
                            float _5062 = fast::clamp(1.0 - (length(_5053) / _2737._m1[_14997]._m0.w), 0.0, 1.0);
                            if (_5062 <= 0.0)
                            {
                                _15361 = _15009;
                                _15360 = _15006;
                                break;
                            }
                            float3 _5076 = fast::normalize(_317._m2 * float4(_5053, 0.0)).xyz;
                            float _5091 = dot(_5076, _14984);
                            float _15208;
                            if ((((_991._m7 & 112) != int(0u)) || ((_991._m7 & 8) != int(0u))) || (_991._m14 != 0))
                            {
                                _15208 = abs(_5091);
                            }
                            else
                            {
                                _15208 = fast::max(0.0, _5091);
                            }
                            if ((_5062 * _15208) <= 0.0)
                            {
                                _15361 = _15009;
                                _15360 = _15006;
                                break;
                            }
                            float3 _5163 = (_2737._m1[_14997]._m1.xyz * _2737._m1[_14997]._m1.w) * _317._m13;
                            float3 _5176 = powr(fast::max(mix(float3(dot(_5163, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _5163, float3(_317._m14)) * _5062, float3(0.0)), float3(2.2000000476837158203125));
                            float _15266;
                            do
                            {
                                if (_2737._m1[_14997]._m2.x < 0.0)
                                {
                                    _15266 = 1.0;
                                    break;
                                }
                                float2 _5239 = float2(int2(_2055.get_width(), _2055.get_height()));
                                float2 _5246 = _2737._m1[_14997]._m2 / _5239;
                                float3 _5256 = _3128._m0 - _2737._m1[_14997]._m0.xyz;
                                float _5268 = ((_2737._m1[_14997]._m0.w * 3.0) * (length(_5256) / _2737._m1[_14997]._m0.w)) * 0.004999999888241291046142578125;
                                float3 _5290 = (_3128._m0 + ((_3128._m1 * _5268) * (1.0 - fast::max(dot(_3128._m1, fast::normalize(-_5256)), 0.0)))) - _2737._m1[_14997]._m0.xyz;
                                float _5296 = length(_5290) / _2737._m1[_14997]._m0.w;
                                float3 _5427 = abs(_5290);
                                float _5429 = _5427.x;
                                float _5431 = _5427.y;
                                bool _5432 = _5429 >= _5431;
                                bool _5440;
                                if (_5432)
                                {
                                    _5440 = _5429 >= _5427.z;
                                }
                                else
                                {
                                    _5440 = _5432;
                                }
                                int _15211;
                                if (_5440)
                                {
                                    _15211 = (_5290.x > 0.0) ? 0 : 1;
                                }
                                else
                                {
                                    bool _5466 = _5431 >= _5429;
                                    bool _5474;
                                    if (_5466)
                                    {
                                        _5474 = _5431 >= _5427.z;
                                    }
                                    else
                                    {
                                        _5474 = _5466;
                                    }
                                    int _15213;
                                    if (_5474)
                                    {
                                        _15213 = (_5290.y > 0.0) ? 2 : 3;
                                    }
                                    else
                                    {
                                        _15213 = (_5290.z > 0.0) ? 4 : 5;
                                    }
                                    _15211 = _15213;
                                }
                                float3 _15216;
                                float3 _15221;
                                if (_15211 == 0)
                                {
                                    _15221 = float3(0.0, -1.0, 0.0);
                                    _15216 = float3(0.0, 0.0, -1.0);
                                }
                                else
                                {
                                    float3 _15217;
                                    float3 _15222;
                                    if (_15211 == 1)
                                    {
                                        _15222 = float3(0.0, -1.0, 0.0);
                                        _15217 = float3(0.0, 0.0, 1.0);
                                    }
                                    else
                                    {
                                        float3 _15218;
                                        float3 _15223;
                                        if (_15211 == 2)
                                        {
                                            _15223 = float3(0.0, 0.0, 1.0);
                                            _15218 = float3(1.0, 0.0, 0.0);
                                        }
                                        else
                                        {
                                            bool _5538 = _15211 == 3;
                                            float3 _15219;
                                            if (_5538)
                                            {
                                                _15219 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                _15219 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_15211 == 4));
                                            }
                                            _15223 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_5538));
                                            _15218 = _15219;
                                        }
                                        _15222 = _15223;
                                        _15217 = _15218;
                                    }
                                    _15221 = _15222;
                                    _15216 = _15217;
                                }
                                float2 _5308 = float2(0.5) / _5239;
                                float2 _5311 = _5246 + _5308;
                                float2 _5317 = (_5246 + float2(0.03125)) - _5308;
                                float _5324 = _5062 * fast::clamp(1.0 - (_3138 * 0.00048828125), 0.0, 1.0);
                                int _15226;
                                if (_5324 > 0.300000011920928955078125)
                                {
                                    _15226 = 1;
                                }
                                else
                                {
                                    _15226 = (_5324 > 0.100000001490116119384765625) ? 2 : 4;
                                }
                                int _5337 = max(1, (_317._m18 / _15226));
                                float _15228;
                                _15228 = 0.0;
                                float _5411;
                                for (int _15227 = 0; _15227 < _5337; _15228 = _5411, _15227++)
                                {
                                    float3 _5383 = _5290 + (((_15216 * ((_3725 * _2322[_15227].x) - (_3723 * _2322[_15227].y))) - (_15221 * ((_3723 * _2322[_15227].x) + (_3725 * _2322[_15227].y)))) * _5268);
                                    float3 _5555 = abs(_5383);
                                    float _5557 = _5555.x;
                                    float _5559 = _5555.y;
                                    bool _5560 = _5557 >= _5559;
                                    bool _5568;
                                    if (_5560)
                                    {
                                        _5568 = _5557 >= _5555.z;
                                    }
                                    else
                                    {
                                        _5568 = _5560;
                                    }
                                    float _15229;
                                    float _15234;
                                    float _15239;
                                    int _15244;
                                    if (_5568)
                                    {
                                        bool _5574 = _5383.x > 0.0;
                                        float _15230;
                                        if (_5574)
                                        {
                                            _15230 = -_5383.z;
                                        }
                                        else
                                        {
                                            _15230 = _5383.z;
                                        }
                                        _15244 = _5574 ? 0 : 1;
                                        _15239 = _5557;
                                        _15234 = -_5383.y;
                                        _15229 = _15230;
                                    }
                                    else
                                    {
                                        bool _5594 = _5559 >= _5557;
                                        bool _5602;
                                        if (_5594)
                                        {
                                            _5602 = _5559 >= _5555.z;
                                        }
                                        else
                                        {
                                            _5602 = _5594;
                                        }
                                        float _15231;
                                        float _15236;
                                        float _15241;
                                        int _15246;
                                        if (_5602)
                                        {
                                            bool _5608 = _5383.y > 0.0;
                                            float _15237;
                                            if (_5608)
                                            {
                                                _15237 = _5383.z;
                                            }
                                            else
                                            {
                                                _15237 = -_5383.z;
                                            }
                                            _15246 = _5608 ? 2 : 3;
                                            _15241 = _5559;
                                            _15236 = _15237;
                                            _15231 = _5383.x;
                                        }
                                        else
                                        {
                                            bool _5626 = _5383.z > 0.0;
                                            float _15233;
                                            if (_5626)
                                            {
                                                _15233 = _5383.x;
                                            }
                                            else
                                            {
                                                _15233 = -_5383.x;
                                            }
                                            _15246 = _5626 ? 4 : 5;
                                            _15241 = _5555.z;
                                            _15236 = -_5383.y;
                                            _15231 = _15233;
                                        }
                                        _15244 = _15246;
                                        _15239 = _15241;
                                        _15234 = _15236;
                                        _15229 = _15231;
                                    }
                                    float2 _5651 = (float2(_15229, _15234) / float2(2.0 * _15239)) + float2(0.5);
                                    _5651.y = 1.0 - _5651.y;
                                    float3 _5407 = float3(fast::clamp(_5246 + (_5651 * float2(0.03125)), _5311, _5317), _5296);
                                    float _15249;
                                    do
                                    {
                                        if (_15244 == 0)
                                        {
                                            _15249 = _2055.sample_compare(_2055Smplr, _5407.xy, _5296);
                                            break;
                                        }
                                        else
                                        {
                                            if (_15244 == 1)
                                            {
                                                _15249 = _2066.sample_compare(_2066Smplr, _5407.xy, _5296);
                                                break;
                                            }
                                            else
                                            {
                                                if (_15244 == 2)
                                                {
                                                    _15249 = _2077.sample_compare(_2077Smplr, _5407.xy, _5296);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_15244 == 3)
                                                    {
                                                        _15249 = _2088.sample_compare(_2088Smplr, _5407.xy, _5296);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_15244 == 4)
                                                        {
                                                            _15249 = _2099.sample_compare(_2099Smplr, _5407.xy, _5296);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            _15249 = _2106.sample_compare(_2106Smplr, _5407.xy, _5296);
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
                                    _5411 = _15228 + _15249;
                                }
                                _15266 = _15228 / float(_5337);
                                break;
                            } while(false);
                            if (_15266 <= 0.0)
                            {
                                _15361 = _15009;
                                _15360 = _15006;
                                break;
                            }
                            _15361 = _15009 + ((_5176 * _15208) * _15266);
                            _15360 = _15006 + (((_5176 * _15266) * _14983.xyz) * powr(fast::max(0.0, dot(fast::normalize(_5076 + _3133), _14984)), _14983.w));
                            break;
                        } while(false);
                        _15643 = _15361;
                        _15642 = _15360;
                    }
                    else
                    {
                        _15643 = _15009;
                        _15642 = _15006;
                    }
                }
                float3 _15060;
                do
                {
                    float4 _5827 = _1393.sample(_1393Smplr, _3128._m7);
                    float3 _5835 = ((_5827.xyz * 2.0) - float3(1.0)) * _317._m15;
                    float _5753 = length(_5835);
                    if (_5753 == 0.0)
                    {
                        _15060 = _15009;
                        break;
                    }
                    float _5779 = _5753 * ((dot(_3128._m3, fast::normalize(float3x3(_317._m2[0].xyz, _317._m2[1].xyz, _317._m2[2].xyz) * _5835)) < (-0.25)) ? 0.25 : 1.0);
                    if (_5779 == 0.0)
                    {
                        _15060 = _15009;
                        break;
                    }
                    float3 _5795 = (_3128._m0 * 0.0500000007450580596923828125) + float3(float(_317._m11) * 0.0005000000237487256526947021484375);
                    float3 _5850 = floor(_5795);
                    float3 _5853 = _5795 - _5850;
                    float3 _5861 = (_5853 * _5853) * (float3(3.0) - (_5853 * 2.0));
                    float3 _5935 = fract(_5850 * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _5944 = _5935 + float3(dot(_5935, _5935.yxz + float3(19.1900005340576171875)));
                    float _5946 = _5944.x;
                    float _5948 = _5944.y;
                    float _5951 = _5944.z;
                    float3 _5978 = fract((_5850 + float3(1.0, 0.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _5987 = _5978 + float3(dot(_5978, _5978.yxz + float3(19.1900005340576171875)));
                    float _5989 = _5987.x;
                    float _5991 = _5987.y;
                    float _5994 = _5987.z;
                    float _5875 = _5861.x;
                    float3 _6021 = fract((_5850 + float3(0.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6030 = _6021 + float3(dot(_6021, _6021.yxz + float3(19.1900005340576171875)));
                    float _6032 = _6030.x;
                    float _6034 = _6030.y;
                    float _6037 = _6030.z;
                    float3 _6064 = fract((_5850 + float3(1.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6073 = _6064 + float3(dot(_6064, _6064.yxz + float3(19.1900005340576171875)));
                    float _6075 = _6073.x;
                    float _6077 = _6073.y;
                    float _6080 = _6073.z;
                    float _5893 = _5861.z;
                    float3 _6107 = fract((_5850 + float3(0.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6116 = _6107 + float3(dot(_6107, _6107.yxz + float3(19.1900005340576171875)));
                    float _6118 = _6116.x;
                    float _6120 = _6116.y;
                    float _6123 = _6116.z;
                    float3 _6150 = fract((_5850 + float3(1.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6159 = _6150 + float3(dot(_6150, _6150.yxz + float3(19.1900005340576171875)));
                    float _6161 = _6159.x;
                    float _6163 = _6159.y;
                    float _6166 = _6159.z;
                    float3 _6193 = fract((_5850 + float3(0.0, 1.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6202 = _6193 + float3(dot(_6193, _6193.yxz + float3(19.1900005340576171875)));
                    float _6204 = _6202.x;
                    float _6206 = _6202.y;
                    float _6209 = _6202.z;
                    float3 _6236 = fract((_5850 + float3(1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6245 = _6236 + float3(dot(_6236, _6236.yxz + float3(19.1900005340576171875)));
                    float _6247 = _6245.x;
                    float _6249 = _6245.y;
                    float _6252 = _6245.z;
                    float _5930 = mix(mix(mix(dot(_5853, float3(-1.0) + (fract(float3((_5946 + _5948) * _5951, (_5946 + _5951) * _5948, (_5948 + _5951) * _5946)) * 2.0)), dot(_5853 - float3(1.0, 0.0, 0.0), float3(-1.0) + (fract(float3((_5989 + _5991) * _5994, (_5989 + _5994) * _5991, (_5991 + _5994) * _5989)) * 2.0)), _5875), mix(dot(_5853 - float3(0.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_6032 + _6034) * _6037, (_6032 + _6037) * _6034, (_6034 + _6037) * _6032)) * 2.0)), dot(_5853 - float3(1.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_6075 + _6077) * _6080, (_6075 + _6080) * _6077, (_6077 + _6080) * _6075)) * 2.0)), _5875), _5893), mix(mix(dot(_5853 - float3(0.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_6118 + _6120) * _6123, (_6118 + _6123) * _6120, (_6120 + _6123) * _6118)) * 2.0)), dot(_5853 - float3(1.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_6161 + _6163) * _6166, (_6161 + _6166) * _6163, (_6163 + _6166) * _6161)) * 2.0)), _5875), mix(dot(_5853 - float3(0.0, 1.0, 1.0), float3(-1.0) + (fract(float3((_6204 + _6206) * _6209, (_6204 + _6209) * _6206, (_6206 + _6209) * _6204)) * 2.0)), dot(_5853 - float3(1.0), float3(-1.0) + (fract(float3((_6247 + _6249) * _6252, (_6247 + _6252) * _6249, (_6249 + _6252) * _6247)) * 2.0)), _5875), _5893), _5861.y);
                    _15060 = _15009 + fast::max(float3(0.0), ((_4159 + _15009) * _5779) * fast::clamp(powr(1.019999980926513671875 - abs(_5930), 5.0), 0.0, 1.0));
                    break;
                } while(false);
                float3 _3737 = float3(_3703);
                _15066 = mix(_4159, _3128._m9, _3737);
                _15065 = mix(_15060, _3128._m10, _3737);
                _15064 = _15006 * (1.0 - _3703);
            }
            else
            {
                _15066 = _3128._m9;
                _15065 = _3128._m10;
                _15064 = float3(0.0);
            }
            bool _6297 = (_991._m7 & 112) != int(0u);
            bool _6301 = (_991._m7 & 8) != int(0u);
            bool _6304 = _991._m14 != 0;
            float3 _15079;
            float3 _15080;
            _15080 = _15065;
            _15079 = _15064;
            float3 _15656;
            float3 _15657;
            float _15711;
            float _15122;
            for (int _15078 = 0; _15078 < _317._m27; _15122 = _15711, _15080 = _15657, _15079 = _15656, _15078++)
            {
                float3 _6324 = fast::normalize(_317._m2 * float4(_317._m29[_15078]._m0.xyz, 0.0)).xyz;
                float _6328 = dot(_6324, _14984);
                float _15090;
                if ((_6297 || _6301) || _6304)
                {
                    _15090 = abs(_6328);
                }
                else
                {
                    _15090 = fast::max(0.0, _6328);
                }
                if (_15090 <= 0.0)
                {
                    _15711 = _15122;
                    _15657 = _15080;
                    _15656 = _15079;
                    continue;
                }
                float _15137;
                if (_317._m29[_15078]._m5 > 0.0)
                {
                    float _6443 = mix(1.0, _1586.sample(_1586Smplr, (((_3128._m0.xy + (_317._m41.xy * (_317._m41.z - _3128._m0.z))) - _317._m40.xy) * _317._m40.zw), level(0.0)).x, _317._m29[_15078]._m5 * fast::clamp(1.0 - ((_3128._m0.z - _317._m41.z) * _317._m41.w), 0.0, 1.0));
                    if (_6443 <= 0.0)
                    {
                        _15711 = _15122;
                        _15657 = _15080;
                        _15656 = _15079;
                        continue;
                    }
                    _15137 = _6443;
                }
                else
                {
                    _15137 = 1.0;
                }
                float3 _6364 = fast::normalize(_3128._m1);
                float _15117;
                do
                {
                    if (_317._m29[_15078]._m3 == 0)
                    {
                        _15117 = 1.0;
                        break;
                    }
                    float2 _6495 = float2(1.0) / float2(int3(_1701.get_width(), _1701.get_height(), _1701.get_array_size()).xy);
                    bool _15109;
                    float _15118;
                    int _15093 = 0;
                    for (;;)
                    {
                        if (_15093 < _317._m29[_15078]._m3)
                        {
                            int _6578 = _15093 / 4;
                            int _6580 = spvSMod(_15093, 4);
                            float4 _6596 = _317._m29[_15078]._m7[_15093] * float4(_3128._m0 + (_6364 * _317._m29[_15078]._m2[_6578][_6580]), 1.0);
                            float _6599 = _6596.x * 0.5;
                            float _6600 = _6599 + 0.5;
                            float _6603 = _6596.y * 0.5;
                            float _6604 = 0.5 - _6603;
                            float _6606 = _6596.z;
                            float3 _6607 = float3(_6600, _6604, _6606);
                            float _6623 = _6495.x * 2.0;
                            float _6624 = fast::min(fast::min(_6600, _6604), fast::min(0.5 - _6599, _6603 + 0.5)) - _6623;
                            if ((isunordered(_6624, 0.0) || _6624 < 0.0))
                            {
                                _15093++;
                                continue;
                            }
                            float _6672 = float(_317._m29[_15078]._m4 + _15093);
                            int _15094;
                            float _15095;
                            _15095 = 0.0;
                            _15094 = -1;
                            float _15116;
                            for (; _15094 <= 1; _15095 = _15116, _15094++)
                            {
                                _15116 = _15095;
                                for (int _15114 = -1; _15114 <= 1; )
                                {
                                    float4 _6699 = float4(_6607.xy + (float2(float(_15094), float(_15114)) * _6495), _6672, _6606);
                                    _15116 += _1701.sample_compare(_1701Smplr, _6699.xy, uint(rint(_6699.z)), _6606);
                                    _15114++;
                                    continue;
                                }
                            }
                            float _6713 = _15095 * 0.111111111938953399658203125;
                            int _6644 = _15093 + 1;
                            bool _6650 = _317._m29[_15078]._m6 > 0.0;
                            float _15096;
                            if ((_6644 == _317._m29[_15078]._m3) && _6650)
                            {
                                _15096 = mix(1.0, _6713, fast::clamp(_6624 / _317._m29[_15078]._m6, 0.0, 1.0));
                            }
                            else
                            {
                                _15096 = _6713;
                            }
                            float _6520 = _6624 * 10.0;
                            bool _6522 = _6520 < 1.0;
                            bool _6529;
                            if (_6522)
                            {
                                _6529 = _6644 < _317._m29[_15078]._m3;
                            }
                            else
                            {
                                _6529 = _6522;
                            }
                            float _15106;
                            if (_6529)
                            {
                                float4 _6738 = _317._m29[_15078]._m7[_6644] * float4(_3128._m0 + (_6364 * _317._m29[_15078]._m2[_6644 / 4][spvSMod(_6644, 4)]), 1.0);
                                float _6741 = _6738.x * 0.5;
                                float _6742 = _6741 + 0.5;
                                float _6745 = _6738.y * 0.5;
                                float _6746 = 0.5 - _6745;
                                float _6748 = _6738.z;
                                float3 _6749 = float3(_6742, _6746, _6748);
                                float _6766 = fast::min(fast::min(_6742, _6746), fast::min(0.5 - _6741, _6745 + 0.5)) - _6623;
                                float _15107;
                                if (_6766 >= 0.0)
                                {
                                    float _6814 = float(_317._m29[_15078]._m4 + _6644);
                                    int _15101;
                                    float _15102;
                                    _15102 = 0.0;
                                    _15101 = -1;
                                    float _15113;
                                    for (; _15101 <= 1; _15102 = _15113, _15101++)
                                    {
                                        _15113 = _15102;
                                        for (int _15111 = -1; _15111 <= 1; )
                                        {
                                            float4 _6841 = float4(_6749.xy + (float2(float(_15101), float(_15111)) * _6495), _6814, _6748);
                                            _15113 += _1701.sample_compare(_1701Smplr, _6841.xy, uint(rint(_6841.z)), _6748);
                                            _15111++;
                                            continue;
                                        }
                                    }
                                    float _6855 = _15102 * 0.111111111938953399658203125;
                                    float _15103;
                                    if (((_15093 + 2) == _317._m29[_15078]._m3) && _6650)
                                    {
                                        _15103 = mix(1.0, _6855, fast::clamp(_6766 / _317._m29[_15078]._m6, 0.0, 1.0));
                                    }
                                    else
                                    {
                                        _15103 = _6855;
                                    }
                                    _15107 = mix(_15103, _15096, _6520);
                                }
                                else
                                {
                                    float _15108;
                                    if (_6650)
                                    {
                                        _15108 = mix(1.0, _15096, _6520);
                                    }
                                    else
                                    {
                                        _15108 = _15096;
                                    }
                                    _15107 = _15108;
                                }
                                _15106 = _15107;
                            }
                            else
                            {
                                _15106 = _15096;
                            }
                            _15118 = _15106;
                            _15109 = true;
                            break;
                        }
                        else
                        {
                            _15118 = _15122;
                            _15109 = false;
                            break;
                        }
                    }
                    if (_15109)
                    {
                        _15117 = _15118;
                        break;
                    }
                    _15117 = 1.0;
                    break;
                } while(false);
                float _6370 = _15137 * _15117;
                if (_6370 <= 0.0)
                {
                    _15711 = _15117;
                    _15657 = _15080;
                    _15656 = _15079;
                    continue;
                }
                float3 _6875 = (_317._m29[_15078]._m1.xyz * _317._m29[_15078]._m1.w) * _317._m13;
                float3 _6888 = powr(fast::max(mix(float3(dot(_6875, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _6875, float3(_317._m14)), float3(0.0)), float3(2.2000000476837158203125));
                _15711 = _15117;
                _15657 = _15080 + ((_6888 * _15090) * _6370);
                _15656 = _15079 + (((_6888 * _6370) * _14983.xyz) * powr(fast::max(0.0, dot(fast::normalize(_6324 + _3133), _14984)), _14983.w));
            }
            float4 _3268 = out.m_3122;
            float3 _6936 = powr(fast::max((powr(fast::max(_3268.xyz, float3(0.0)), float3(2.2000000476837158203125)) * ((_15066 * (1.0 - (in.m_3067 * _317._m16))) + _15080)) + _15079, float3(0.0)), float3(0.4545454680919647216796875));
            out.m_3122.x = _6936.x;
            out.m_3122.y = _6936.y;
            out.m_3122.z = _6936.z;
            float4 _3281 = out.m_3122;
            float _6944 = _317._m6.w * _317._m34;
            float3 _7018 = transpose(float3x3(_317._m2[0].xyz, _317._m2[1].xyz, _317._m2[2].xyz)) * _317._m2[3].xyz;
            float3 _7019 = -_7018;
            float _6971 = _7019.z;
            float _6975 = fast::min(_6971, _3128._m0.z);
            float _6979 = fast::max(_6971, _3128._m0.z);
            float _6982 = _6979 - _6975;
            float _15081;
            if (_6982 > 1.0)
            {
                _15081 = ((fast::min(_6979, _317._m35) - fast::min(_6975, _317._m35)) + (_317._m37 * (exp((-fast::max(fast::max(_6975, _317._m35) - _317._m35, 0.0)) / _317._m37) - exp((-fast::max(fast::max(_6979, _317._m35) - _317._m35, 0.0)) / _317._m37)))) / _6982;
            }
            else
            {
                _15081 = exp((-fast::max((0.5 * (_6975 + _6979)) - _317._m35, 0.0)) / _317._m37);
            }
            float3 _3294 = mix(_3281.xyz, _317._m6.xyz, float3(_6944 * smoothstep(_317._m7.x, fast::max(_317._m7.y, _317._m7.x + 1.0), _3138 * mix(_15081, 1.0, _317._m36))));
            out.m_3122.x = _3294.x;
            out.m_3122.y = _3294.y;
            out.m_3122.z = _3294.z;
            float _15086;
            do
            {
                if (_317._m6.w <= 0.0)
                {
                    _15086 = 0.0;
                    break;
                }
                float _15082;
                do
                {
                    if (_317._m28.y <= 0.0)
                    {
                        _15082 = 0.0;
                        break;
                    }
                    _15082 = smoothstep(_317._m28.x, fast::max(_317._m28.y, _317._m28.x + 1.0), distance(_7019, _3128._m0));
                    break;
                } while(false);
                float _15085;
                do
                {
                    if (_317._m7.w <= 0.0)
                    {
                        _15085 = 0.0;
                        break;
                    }
                    float _15084;
                    _15084 = 0.0;
                    for (int _15083 = 0; _15083 < 16; )
                    {
                        float2 _7186 = mix(_7019.xy, _3128._m0.xy, float2((float(_15083) + 0.5) * 0.0625));
                        float2 _7197 = fast::min(_7186 - _317._m8.xy, _317._m8.zw - _7186);
                        _15084 += (1.0 - smoothstep(0.0, _317._m7.w, fast::min(_7197.x, _7197.y)));
                        _15083++;
                        continue;
                    }
                    _15085 = 1.0 - exp(-(((_15084 * 0.375) * distance(_7019.xy, _3128._m0.xy)) / _317._m7.w));
                    break;
                } while(false);
                _15086 = _317._m6.w * fast::max(_15082, _15085);
                break;
            } while(false);
            if (_15086 > 0.0)
            {
                float4 _3310 = out.m_3122;
                float3 _7237 = fast::normalize(_3128._m0 + _7018);
                float4 _7271 = _890.sample(_890Smplr, float3(-_7237.x, _7237.yz));
                float _7294 = fast::max(dot(_7237, _317._m31.xyz), 0.0);
                float _7298 = 1.0 - abs(_7237.z);
                float _15088;
                do
                {
                    if (_317._m7.z <= 0.0)
                    {
                        _15088 = 0.0;
                        break;
                    }
                    float3 _7353 = fast::normalize(_7237);
                    float _7355 = _7353.z;
                    float _15087;
                    if (_7355 > 0.0)
                    {
                        _15087 = fast::clamp((fast::max(_317._m35 - _6971, 0.0) + (_317._m37 * exp((-fast::max(fast::max(_6971, _317._m35) - _317._m35, 0.0)) / _317._m37))) / (_7355 * _317._m7.y), 0.0, 1.0);
                    }
                    else
                    {
                        _15087 = 1.0;
                    }
                    _15088 = (_6944 * (1.0 - smoothstep(0.0, _317._m7.z, _7355))) * mix(_15087, 1.0, _317._m36);
                    break;
                } while(false);
                float3 _3318 = mix(_3310.xyz, mix((_7271.xyz * _317._m30.xyz) + (_317._m33.xyz * ((((((_7294 * _7294) * _7294) * _7294) * _7298) * _7298) + (0.5 * powr(_7294, 64.0)))), _317._m6.xyz, float3(fast::max(_15088, _317._m6.w * _317._m30.w))), float3(_15086));
                out.m_3122.x = _3318.x;
                out.m_3122.y = _3318.y;
                out.m_3122.z = _3318.z;
            }
        }
        else
        {
            float4 _14179;
            if ((_991._m14 & 33554432) == 33554432)
            {
                float3 _7485 = transpose(float3x3(_317._m2[0].xyz, _317._m2[1].xyz, _317._m2[2].xyz)) * _317._m2[3].xyz;
                float3 _7486 = -_7485;
                float3 _7441 = fast::normalize(_3128._m0 + _7485);
                float3 _7446 = faceforward(fast::normalize(_3128._m1), _7441, _3128._m1);
                float _7451 = fast::clamp(1.0 + dot(_7446, _7441), 0.0, 1.0);
                float3 _7454 = reflect(_7441, _7446);
                float4 _7502 = _890.sample(_890Smplr, float3(-_7454.x, _7454.yz));
                float _7525 = fast::max(dot(_7454, _317._m31.xyz), 0.0);
                float _7529 = 1.0 - abs(_7454.z);
                float _14178;
                do
                {
                    if (_317._m7.z <= 0.0)
                    {
                        _14178 = 0.0;
                        break;
                    }
                    float3 _7584 = fast::normalize(_7454);
                    float _7586 = _7584.z;
                    float _14177;
                    if (_7586 > 0.0)
                    {
                        float _7590 = _7486.z;
                        _14177 = fast::clamp((fast::max(_317._m35 - _7590, 0.0) + (_317._m37 * exp((-fast::max(fast::max(_7590, _317._m35) - _317._m35, 0.0)) / _317._m37))) / (_7586 * _317._m7.y), 0.0, 1.0);
                    }
                    else
                    {
                        _14177 = 1.0;
                    }
                    _14178 = ((_317._m6.w * _317._m34) * (1.0 - smoothstep(0.0, _317._m7.z, _7586))) * mix(_14177, 1.0, _317._m36);
                    break;
                } while(false);
                float3 _7513 = mix((_7502.xyz * _317._m30.xyz) + (_317._m33.xyz * ((((((_7525 * _7525) * _7525) * _7525) * _7529) * _7529) + (0.5 * powr(_7525, 64.0)))), _317._m6.xyz, float3(fast::max(_14178, _317._m6.w * _317._m30.w)));
                _14179 = float4(_7513, mix(0.07999999821186065673828125, 1.0, (((_7451 * _7451) * _7451) * _7451) * _7451)) * _3128._m8;
            }
            else
            {
                float4 _14176;
                do
                {
                    if ((_991._m14 & 2048) == 2048)
                    {
                        _14176 = mix(_1106.sample(_1106Smplr, _3128._m6), _1110.sample(_1110Smplr, _3128._m6), float4(_991._m21));
                        break;
                    }
                    _14176 = _1106.sample(_1106Smplr, _3128._m6);
                    break;
                } while(false);
                _14179 = _14176 * _3128._m8;
            }
            float4 _14182;
            if (_317._m26 == 2)
            {
                float3 _14180;
                do
                {
                    int3 _7748 = clamp(int3(floor(((_3128._m0 - _317._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_317._m5._m3.xyz) - int3(1));
                    int _7775 = (((((_7748.z * int(_317._m5._m3.y)) + _7748.y) * int(_317._m5._m3.x)) + _7748.x) * 2) + 1;
                    if (_1319._m0[_7775] < 3)
                    {
                        _14180 = float3(0.0, 0.20000000298023223876953125, 1.0);
                        break;
                    }
                    else
                    {
                        if (_1319._m0[_7775] < 6)
                        {
                            _14180 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                            break;
                        }
                        else
                        {
                            if (_1319._m0[_7775] < 9)
                            {
                                _14180 = float3(1.0, 0.60000002384185791015625, 0.0);
                                break;
                            }
                        }
                    }
                    _14180 = float3(1.0, 0.100000001490116119384765625, 0.0);
                    break;
                } while(false);
                float3 _7697 = _14180 * (0.5 + dot(_14179.xyz, float3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625)));
                float4 _13894 = _14179;
                _13894.x = _7697.x;
                _13894.y = _7697.y;
                _13894.z = _7697.z;
                _14182 = _13894;
            }
            else
            {
                _14182 = _14179;
            }
            out.m_3122 = _14182;
            if ((_991._m14 & 65536) == 65536)
            {
                float _7811 = fast::clamp((_3138 - _317._m17) * 0.0078125, 0.0, 1.0);
                bool _7816 = _7811 < 1.0;
                float4 _14316;
                float3 _14317;
                if ((_317._m27 > 0) || _7816)
                {
                    float4 _14310;
                    float3 _14311;
                    if ((_991._m14 & 131072) == 131072)
                    {
                        _14311 = fast::normalize(_3128._m3);
                        _14310 = float4(_14182.xyz, powr(1.0 + _991._m11, 4.0));
                    }
                    else
                    {
                        float3 _7948 = float3(_3128._m6, 1.0);
                        float3 _7959 = float3(_991._m9, _991._m9, 1.0);
                        float3 _7983 = float3(_3128._m6, 2.0);
                        float4 _7984 = _967.sample(_967Smplr, _7983.xy, uint(rint(_7983.z)));
                        float2 _8016;
                        _8016.x = _967.calculate_clamped_lod(_967Smplr, _3128._m6);
                        _8016.y = _967.calculate_unclamped_lod(_967Smplr, _3128._m6);
                        float _8038 = powr(1.0 + (_991._m11 * _7984.w), 4.0);
                        _14311 = fast::normalize(float3x3(_3128._m4, _3128._m5, _3128._m3) * (((_967.sample(_967Smplr, _7948.xy, uint(rint(_7948.z))).xyz * 2.0) - float3(1.0)) * _7959));
                        _14310 = float4(_7984.xyz * _991._m10, _8038 * fast::min(1.0 / (1.0 + (_8038 * ((1.0 / fast::clamp(length(((_967.sample(_967Smplr, _7948.xy, uint(rint(_7948.z)), level(0.0)).xyz * 2.0) - float3(1.0)) * _7959), 0.0, 1.0)) - 1.0))), 1.0 / (1.0 + (_8038 * ((1.0 / fast::clamp(length(((_967.sample(_967Smplr, _7948.xy, uint(rint(_7948.z)), level(fast::max(1.0, _8016.x))).xyz * 2.0) - float3(1.0)) * _7959), 0.0, 1.0)) - 1.0)))));
                    }
                    float3 _8090 = powr(fast::max(_14310.xyz, float3(0.0)), float3(2.2000000476837158203125));
                    float4 _13909 = _14310;
                    _13909.x = _8090.x;
                    _13909.y = _8090.y;
                    _13909.z = _8090.z;
                    _14317 = _14311;
                    _14316 = _13909;
                }
                else
                {
                    _14317 = _14206;
                    _14316 = _14231;
                }
                float3 _14397;
                float3 _14398;
                float3 _14399;
                if (_7816)
                {
                    float _8098 = fract(sin(dot(_3128._m0, float3(12.98980045318603515625, 78.233001708984375, 45.16400146484375))) * 43758.546875) * 6.28318500518798828125;
                    float _7831 = sin(_8098);
                    float _7833 = cos(_8098);
                    float3 _8213 = fast::normalize(_3128._m1);
                    float _8234 = 0.5 * _8213.z;
                    float4 _8272 = _1408.sample(_1408Smplr, _3128._m7);
                    float4 _8279 = _1408.sample(_1408Smplr, _3128._m7);
                    float _8244 = fast::max(0.25, _8272.y) * (1.0 - (_8279.x * _317._m16));
                    float3 _14328;
                    _14328 = float3(0.0);
                    for (int _14327 = 0; _14327 < _317._m27; )
                    {
                        float3 _8332 = (_317._m29[_14327]._m1.xyz * _317._m29[_14327]._m1.w) * _317._m13;
                        _14328 += (powr(fast::max(mix(float3(dot(_8332, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _8332, float3(_317._m14)), float3(0.0)), float3(2.2000000476837158203125)) * fast::max(_317._m29[_14327]._m0.z, 0.0));
                        _14327++;
                        continue;
                    }
                    float3 _8267 = (powr(fast::max((powr(float3(2.0) + _890.sample(_890Smplr, _8213, level(6.0)).xyz, float3(2.0)) * float3(_317._m12)) * _8244, float3(0.0)), float3(2.2000000476837158203125)) * mix(0.5, 1.0, 0.5 + _8234)) + (((_14328 * float3(0.1500000059604644775390625, 0.1599999964237213134765625, 0.0900000035762786865234375)) * powr(fast::max(float3(_8244), float3(0.0)), float3(2.2000000476837158203125))) * (0.5 - _8234));
                    float3 _14340;
                    float3 _14343;
                    if (_317._m23 == 0)
                    {
                        int3 _8373 = clamp(int3(floor(((_3128._m0 - _317._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_317._m5._m3.xyz) - int3(1));
                        int _8394 = ((((_8373.z * int(_317._m5._m3.y)) + _8373.y) * int(_317._m5._m3.x)) + _8373.x) * 2;
                        int _8400 = _8394 + 1;
                        float3 _14341;
                        float3 _14344;
                        _14344 = float3(0.0);
                        _14341 = float3(0.0);
                        float3 _14895;
                        float3 _14896;
                        for (int _14329 = 0; _14329 < _1319._m0[_8400]; _14344 = _14896, _14341 = _14895, _14329++)
                        {
                            int _8143 = _1319._m0[_8394] + _14329;
                            do
                            {
                                float3 _8437 = _2707._m1[_1336._m0[_8143]]._m0.xyz - _3128._m0;
                                float _8446 = fast::clamp(1.0 - (length(_8437) / _2707._m1[_1336._m0[_8143]]._m0.w), 0.0, 1.0);
                                if (_8446 <= 0.0)
                                {
                                    _14896 = _14344;
                                    _14895 = _14341;
                                    break;
                                }
                                float3 _8460 = fast::normalize(_317._m2 * float4(_8437, 0.0)).xyz;
                                float _8475 = dot(_8460, _14317);
                                float _14743;
                                if ((((_991._m7 & 112) != int(0u)) || ((_991._m7 & 8) != int(0u))) || (_991._m14 != 0))
                                {
                                    _14743 = abs(_8475);
                                }
                                else
                                {
                                    _14743 = fast::max(0.0, _8475);
                                }
                                if ((_8446 * _14743) <= 0.0)
                                {
                                    _14896 = _14344;
                                    _14895 = _14341;
                                    break;
                                }
                                float3 _8547 = (_2707._m1[_1336._m0[_8143]]._m1.xyz * _2707._m1[_1336._m0[_8143]]._m1.w) * _317._m13;
                                float3 _8560 = powr(fast::max(mix(float3(dot(_8547, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _8547, float3(_317._m14)) * _8446, float3(0.0)), float3(2.2000000476837158203125));
                                float _14801;
                                do
                                {
                                    if (_2707._m1[_1336._m0[_8143]]._m2.x < 0.0)
                                    {
                                        _14801 = 1.0;
                                        break;
                                    }
                                    float2 _8623 = float2(int2(_2055.get_width(), _2055.get_height()));
                                    float2 _8630 = _2707._m1[_1336._m0[_8143]]._m2 / _8623;
                                    float3 _8640 = _3128._m0 - _2707._m1[_1336._m0[_8143]]._m0.xyz;
                                    float _8652 = ((_2707._m1[_1336._m0[_8143]]._m0.w * 3.0) * (length(_8640) / _2707._m1[_1336._m0[_8143]]._m0.w)) * 0.004999999888241291046142578125;
                                    float3 _8674 = (_3128._m0 + ((_3128._m1 * _8652) * (1.0 - fast::max(dot(_3128._m1, fast::normalize(-_8640)), 0.0)))) - _2707._m1[_1336._m0[_8143]]._m0.xyz;
                                    float _8680 = length(_8674) / _2707._m1[_1336._m0[_8143]]._m0.w;
                                    float3 _8811 = abs(_8674);
                                    float _8813 = _8811.x;
                                    float _8815 = _8811.y;
                                    bool _8816 = _8813 >= _8815;
                                    bool _8824;
                                    if (_8816)
                                    {
                                        _8824 = _8813 >= _8811.z;
                                    }
                                    else
                                    {
                                        _8824 = _8816;
                                    }
                                    int _14746;
                                    if (_8824)
                                    {
                                        _14746 = (_8674.x > 0.0) ? 0 : 1;
                                    }
                                    else
                                    {
                                        bool _8850 = _8815 >= _8813;
                                        bool _8858;
                                        if (_8850)
                                        {
                                            _8858 = _8815 >= _8811.z;
                                        }
                                        else
                                        {
                                            _8858 = _8850;
                                        }
                                        int _14748;
                                        if (_8858)
                                        {
                                            _14748 = (_8674.y > 0.0) ? 2 : 3;
                                        }
                                        else
                                        {
                                            _14748 = (_8674.z > 0.0) ? 4 : 5;
                                        }
                                        _14746 = _14748;
                                    }
                                    float3 _14751;
                                    float3 _14756;
                                    if (_14746 == 0)
                                    {
                                        _14756 = float3(0.0, -1.0, 0.0);
                                        _14751 = float3(0.0, 0.0, -1.0);
                                    }
                                    else
                                    {
                                        float3 _14752;
                                        float3 _14757;
                                        if (_14746 == 1)
                                        {
                                            _14757 = float3(0.0, -1.0, 0.0);
                                            _14752 = float3(0.0, 0.0, 1.0);
                                        }
                                        else
                                        {
                                            float3 _14753;
                                            float3 _14758;
                                            if (_14746 == 2)
                                            {
                                                _14758 = float3(0.0, 0.0, 1.0);
                                                _14753 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                bool _8922 = _14746 == 3;
                                                float3 _14754;
                                                if (_8922)
                                                {
                                                    _14754 = float3(1.0, 0.0, 0.0);
                                                }
                                                else
                                                {
                                                    _14754 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_14746 == 4));
                                                }
                                                _14758 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_8922));
                                                _14753 = _14754;
                                            }
                                            _14757 = _14758;
                                            _14752 = _14753;
                                        }
                                        _14756 = _14757;
                                        _14751 = _14752;
                                    }
                                    float2 _8692 = float2(0.5) / _8623;
                                    float2 _8695 = _8630 + _8692;
                                    float2 _8701 = (_8630 + float2(0.03125)) - _8692;
                                    float _8708 = _8446 * fast::clamp(1.0 - (_3138 * 0.00048828125), 0.0, 1.0);
                                    int _14761;
                                    if (_8708 > 0.300000011920928955078125)
                                    {
                                        _14761 = 1;
                                    }
                                    else
                                    {
                                        _14761 = (_8708 > 0.100000001490116119384765625) ? 2 : 4;
                                    }
                                    int _8721 = max(1, (_317._m18 / _14761));
                                    float _14763;
                                    _14763 = 0.0;
                                    float _8795;
                                    for (int _14762 = 0; _14762 < _8721; _14763 = _8795, _14762++)
                                    {
                                        float3 _8767 = _8674 + (((_14751 * ((_7833 * _2322[_14762].x) - (_7831 * _2322[_14762].y))) - (_14756 * ((_7831 * _2322[_14762].x) + (_7833 * _2322[_14762].y)))) * _8652);
                                        float3 _8939 = abs(_8767);
                                        float _8941 = _8939.x;
                                        float _8943 = _8939.y;
                                        bool _8944 = _8941 >= _8943;
                                        bool _8952;
                                        if (_8944)
                                        {
                                            _8952 = _8941 >= _8939.z;
                                        }
                                        else
                                        {
                                            _8952 = _8944;
                                        }
                                        float _14764;
                                        float _14769;
                                        float _14774;
                                        int _14779;
                                        if (_8952)
                                        {
                                            bool _8958 = _8767.x > 0.0;
                                            float _14765;
                                            if (_8958)
                                            {
                                                _14765 = -_8767.z;
                                            }
                                            else
                                            {
                                                _14765 = _8767.z;
                                            }
                                            _14779 = _8958 ? 0 : 1;
                                            _14774 = _8941;
                                            _14769 = -_8767.y;
                                            _14764 = _14765;
                                        }
                                        else
                                        {
                                            bool _8978 = _8943 >= _8941;
                                            bool _8986;
                                            if (_8978)
                                            {
                                                _8986 = _8943 >= _8939.z;
                                            }
                                            else
                                            {
                                                _8986 = _8978;
                                            }
                                            float _14766;
                                            float _14771;
                                            float _14776;
                                            int _14781;
                                            if (_8986)
                                            {
                                                bool _8992 = _8767.y > 0.0;
                                                float _14772;
                                                if (_8992)
                                                {
                                                    _14772 = _8767.z;
                                                }
                                                else
                                                {
                                                    _14772 = -_8767.z;
                                                }
                                                _14781 = _8992 ? 2 : 3;
                                                _14776 = _8943;
                                                _14771 = _14772;
                                                _14766 = _8767.x;
                                            }
                                            else
                                            {
                                                bool _9010 = _8767.z > 0.0;
                                                float _14768;
                                                if (_9010)
                                                {
                                                    _14768 = _8767.x;
                                                }
                                                else
                                                {
                                                    _14768 = -_8767.x;
                                                }
                                                _14781 = _9010 ? 4 : 5;
                                                _14776 = _8939.z;
                                                _14771 = -_8767.y;
                                                _14766 = _14768;
                                            }
                                            _14779 = _14781;
                                            _14774 = _14776;
                                            _14769 = _14771;
                                            _14764 = _14766;
                                        }
                                        float2 _9035 = (float2(_14764, _14769) / float2(2.0 * _14774)) + float2(0.5);
                                        _9035.y = 1.0 - _9035.y;
                                        float3 _8791 = float3(fast::clamp(_8630 + (_9035 * float2(0.03125)), _8695, _8701), _8680);
                                        float _14784;
                                        do
                                        {
                                            if (_14779 == 0)
                                            {
                                                _14784 = _2055.sample_compare(_2055Smplr, _8791.xy, _8680);
                                                break;
                                            }
                                            else
                                            {
                                                if (_14779 == 1)
                                                {
                                                    _14784 = _2066.sample_compare(_2066Smplr, _8791.xy, _8680);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_14779 == 2)
                                                    {
                                                        _14784 = _2077.sample_compare(_2077Smplr, _8791.xy, _8680);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_14779 == 3)
                                                        {
                                                            _14784 = _2088.sample_compare(_2088Smplr, _8791.xy, _8680);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            if (_14779 == 4)
                                                            {
                                                                _14784 = _2099.sample_compare(_2099Smplr, _8791.xy, _8680);
                                                                break;
                                                            }
                                                            else
                                                            {
                                                                _14784 = _2106.sample_compare(_2106Smplr, _8791.xy, _8680);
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
                                        _8795 = _14763 + _14784;
                                    }
                                    _14801 = _14763 / float(_8721);
                                    break;
                                } while(false);
                                if (_14801 <= 0.0)
                                {
                                    _14896 = _14344;
                                    _14895 = _14341;
                                    break;
                                }
                                _14896 = _14344 + ((_8560 * _14743) * _14801);
                                _14895 = _14341 + (((_8560 * _14801) * _14316.xyz) * powr(fast::max(0.0, dot(fast::normalize(_8460 + _3133), _14317)), _14316.w));
                                break;
                            } while(false);
                        }
                        _14343 = _14344;
                        _14340 = _14341;
                    }
                    else
                    {
                        _14343 = float3(0.0);
                        _14340 = float3(0.0);
                    }
                    float3 _14339;
                    float3 _14342;
                    _14342 = _14343;
                    _14339 = _14340;
                    spvUnsafeArray<uint4, 4> _8111;
                    float3 _15569;
                    float3 _15570;
                    for (int _14330 = 0; _14330 < _2737._m0; _14342 = _15570, _14339 = _15569, _14330++)
                    {
                        _8111[0] = _2744._m0[0u];
                        _8111[1] = _2744._m0[1u];
                        _8111[2] = _2744._m0[2u];
                        _8111[3] = _2744._m0[3u];
                        if ((_8111[_14330 >> 7][(_14330 >> 5) & 3] & (1u << uint(_14330 & 31))) != 0u)
                        {
                            float3 _14715;
                            float3 _14716;
                            do
                            {
                                float3 _9161 = _2737._m1[_14330]._m0.xyz - _3128._m0;
                                float _9170 = fast::clamp(1.0 - (length(_9161) / _2737._m1[_14330]._m0.w), 0.0, 1.0);
                                if (_9170 <= 0.0)
                                {
                                    _14716 = _14342;
                                    _14715 = _14339;
                                    break;
                                }
                                float3 _9184 = fast::normalize(_317._m2 * float4(_9161, 0.0)).xyz;
                                float _9199 = dot(_9184, _14317);
                                float _14563;
                                if ((((_991._m7 & 112) != int(0u)) || ((_991._m7 & 8) != int(0u))) || (_991._m14 != 0))
                                {
                                    _14563 = abs(_9199);
                                }
                                else
                                {
                                    _14563 = fast::max(0.0, _9199);
                                }
                                if ((_9170 * _14563) <= 0.0)
                                {
                                    _14716 = _14342;
                                    _14715 = _14339;
                                    break;
                                }
                                float3 _9271 = (_2737._m1[_14330]._m1.xyz * _2737._m1[_14330]._m1.w) * _317._m13;
                                float3 _9284 = powr(fast::max(mix(float3(dot(_9271, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _9271, float3(_317._m14)) * _9170, float3(0.0)), float3(2.2000000476837158203125));
                                float _14621;
                                do
                                {
                                    if (_2737._m1[_14330]._m2.x < 0.0)
                                    {
                                        _14621 = 1.0;
                                        break;
                                    }
                                    float2 _9347 = float2(int2(_2055.get_width(), _2055.get_height()));
                                    float2 _9354 = _2737._m1[_14330]._m2 / _9347;
                                    float3 _9364 = _3128._m0 - _2737._m1[_14330]._m0.xyz;
                                    float _9376 = ((_2737._m1[_14330]._m0.w * 3.0) * (length(_9364) / _2737._m1[_14330]._m0.w)) * 0.004999999888241291046142578125;
                                    float3 _9398 = (_3128._m0 + ((_3128._m1 * _9376) * (1.0 - fast::max(dot(_3128._m1, fast::normalize(-_9364)), 0.0)))) - _2737._m1[_14330]._m0.xyz;
                                    float _9404 = length(_9398) / _2737._m1[_14330]._m0.w;
                                    float3 _9535 = abs(_9398);
                                    float _9537 = _9535.x;
                                    float _9539 = _9535.y;
                                    bool _9540 = _9537 >= _9539;
                                    bool _9548;
                                    if (_9540)
                                    {
                                        _9548 = _9537 >= _9535.z;
                                    }
                                    else
                                    {
                                        _9548 = _9540;
                                    }
                                    int _14566;
                                    if (_9548)
                                    {
                                        _14566 = (_9398.x > 0.0) ? 0 : 1;
                                    }
                                    else
                                    {
                                        bool _9574 = _9539 >= _9537;
                                        bool _9582;
                                        if (_9574)
                                        {
                                            _9582 = _9539 >= _9535.z;
                                        }
                                        else
                                        {
                                            _9582 = _9574;
                                        }
                                        int _14568;
                                        if (_9582)
                                        {
                                            _14568 = (_9398.y > 0.0) ? 2 : 3;
                                        }
                                        else
                                        {
                                            _14568 = (_9398.z > 0.0) ? 4 : 5;
                                        }
                                        _14566 = _14568;
                                    }
                                    float3 _14571;
                                    float3 _14576;
                                    if (_14566 == 0)
                                    {
                                        _14576 = float3(0.0, -1.0, 0.0);
                                        _14571 = float3(0.0, 0.0, -1.0);
                                    }
                                    else
                                    {
                                        float3 _14572;
                                        float3 _14577;
                                        if (_14566 == 1)
                                        {
                                            _14577 = float3(0.0, -1.0, 0.0);
                                            _14572 = float3(0.0, 0.0, 1.0);
                                        }
                                        else
                                        {
                                            float3 _14573;
                                            float3 _14578;
                                            if (_14566 == 2)
                                            {
                                                _14578 = float3(0.0, 0.0, 1.0);
                                                _14573 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                bool _9646 = _14566 == 3;
                                                float3 _14574;
                                                if (_9646)
                                                {
                                                    _14574 = float3(1.0, 0.0, 0.0);
                                                }
                                                else
                                                {
                                                    _14574 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_14566 == 4));
                                                }
                                                _14578 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_9646));
                                                _14573 = _14574;
                                            }
                                            _14577 = _14578;
                                            _14572 = _14573;
                                        }
                                        _14576 = _14577;
                                        _14571 = _14572;
                                    }
                                    float2 _9416 = float2(0.5) / _9347;
                                    float2 _9419 = _9354 + _9416;
                                    float2 _9425 = (_9354 + float2(0.03125)) - _9416;
                                    float _9432 = _9170 * fast::clamp(1.0 - (_3138 * 0.00048828125), 0.0, 1.0);
                                    int _14581;
                                    if (_9432 > 0.300000011920928955078125)
                                    {
                                        _14581 = 1;
                                    }
                                    else
                                    {
                                        _14581 = (_9432 > 0.100000001490116119384765625) ? 2 : 4;
                                    }
                                    int _9445 = max(1, (_317._m18 / _14581));
                                    float _14583;
                                    _14583 = 0.0;
                                    float _9519;
                                    for (int _14582 = 0; _14582 < _9445; _14583 = _9519, _14582++)
                                    {
                                        float3 _9491 = _9398 + (((_14571 * ((_7833 * _2322[_14582].x) - (_7831 * _2322[_14582].y))) - (_14576 * ((_7831 * _2322[_14582].x) + (_7833 * _2322[_14582].y)))) * _9376);
                                        float3 _9663 = abs(_9491);
                                        float _9665 = _9663.x;
                                        float _9667 = _9663.y;
                                        bool _9668 = _9665 >= _9667;
                                        bool _9676;
                                        if (_9668)
                                        {
                                            _9676 = _9665 >= _9663.z;
                                        }
                                        else
                                        {
                                            _9676 = _9668;
                                        }
                                        float _14584;
                                        float _14589;
                                        float _14594;
                                        int _14599;
                                        if (_9676)
                                        {
                                            bool _9682 = _9491.x > 0.0;
                                            float _14585;
                                            if (_9682)
                                            {
                                                _14585 = -_9491.z;
                                            }
                                            else
                                            {
                                                _14585 = _9491.z;
                                            }
                                            _14599 = _9682 ? 0 : 1;
                                            _14594 = _9665;
                                            _14589 = -_9491.y;
                                            _14584 = _14585;
                                        }
                                        else
                                        {
                                            bool _9702 = _9667 >= _9665;
                                            bool _9710;
                                            if (_9702)
                                            {
                                                _9710 = _9667 >= _9663.z;
                                            }
                                            else
                                            {
                                                _9710 = _9702;
                                            }
                                            float _14586;
                                            float _14591;
                                            float _14596;
                                            int _14601;
                                            if (_9710)
                                            {
                                                bool _9716 = _9491.y > 0.0;
                                                float _14592;
                                                if (_9716)
                                                {
                                                    _14592 = _9491.z;
                                                }
                                                else
                                                {
                                                    _14592 = -_9491.z;
                                                }
                                                _14601 = _9716 ? 2 : 3;
                                                _14596 = _9667;
                                                _14591 = _14592;
                                                _14586 = _9491.x;
                                            }
                                            else
                                            {
                                                bool _9734 = _9491.z > 0.0;
                                                float _14588;
                                                if (_9734)
                                                {
                                                    _14588 = _9491.x;
                                                }
                                                else
                                                {
                                                    _14588 = -_9491.x;
                                                }
                                                _14601 = _9734 ? 4 : 5;
                                                _14596 = _9663.z;
                                                _14591 = -_9491.y;
                                                _14586 = _14588;
                                            }
                                            _14599 = _14601;
                                            _14594 = _14596;
                                            _14589 = _14591;
                                            _14584 = _14586;
                                        }
                                        float2 _9759 = (float2(_14584, _14589) / float2(2.0 * _14594)) + float2(0.5);
                                        _9759.y = 1.0 - _9759.y;
                                        float3 _9515 = float3(fast::clamp(_9354 + (_9759 * float2(0.03125)), _9419, _9425), _9404);
                                        float _14604;
                                        do
                                        {
                                            if (_14599 == 0)
                                            {
                                                _14604 = _2055.sample_compare(_2055Smplr, _9515.xy, _9404);
                                                break;
                                            }
                                            else
                                            {
                                                if (_14599 == 1)
                                                {
                                                    _14604 = _2066.sample_compare(_2066Smplr, _9515.xy, _9404);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_14599 == 2)
                                                    {
                                                        _14604 = _2077.sample_compare(_2077Smplr, _9515.xy, _9404);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_14599 == 3)
                                                        {
                                                            _14604 = _2088.sample_compare(_2088Smplr, _9515.xy, _9404);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            if (_14599 == 4)
                                                            {
                                                                _14604 = _2099.sample_compare(_2099Smplr, _9515.xy, _9404);
                                                                break;
                                                            }
                                                            else
                                                            {
                                                                _14604 = _2106.sample_compare(_2106Smplr, _9515.xy, _9404);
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
                                        _9519 = _14583 + _14604;
                                    }
                                    _14621 = _14583 / float(_9445);
                                    break;
                                } while(false);
                                if (_14621 <= 0.0)
                                {
                                    _14716 = _14342;
                                    _14715 = _14339;
                                    break;
                                }
                                _14716 = _14342 + ((_9284 * _14563) * _14621);
                                _14715 = _14339 + (((_9284 * _14621) * _14316.xyz) * powr(fast::max(0.0, dot(fast::normalize(_9184 + _3133), _14317)), _14316.w));
                                break;
                            } while(false);
                            _15570 = _14716;
                            _15569 = _14715;
                        }
                        else
                        {
                            _15570 = _14342;
                            _15569 = _14339;
                        }
                    }
                    float3 _14393;
                    do
                    {
                        float4 _9935 = _1393.sample(_1393Smplr, _3128._m7);
                        float3 _9943 = ((_9935.xyz * 2.0) - float3(1.0)) * _317._m15;
                        float _9861 = length(_9943);
                        if (_9861 == 0.0)
                        {
                            _14393 = _14342;
                            break;
                        }
                        float _9887 = _9861 * ((dot(_3128._m3, fast::normalize(float3x3(_317._m2[0].xyz, _317._m2[1].xyz, _317._m2[2].xyz) * _9943)) < (-0.25)) ? 0.25 : 1.0);
                        if (_9887 == 0.0)
                        {
                            _14393 = _14342;
                            break;
                        }
                        float3 _9903 = (_3128._m0 * 0.0500000007450580596923828125) + float3(float(_317._m11) * 0.0005000000237487256526947021484375);
                        float3 _9958 = floor(_9903);
                        float3 _9961 = _9903 - _9958;
                        float3 _9969 = (_9961 * _9961) * (float3(3.0) - (_9961 * 2.0));
                        float3 _10043 = fract(_9958 * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _10052 = _10043 + float3(dot(_10043, _10043.yxz + float3(19.1900005340576171875)));
                        float _10054 = _10052.x;
                        float _10056 = _10052.y;
                        float _10059 = _10052.z;
                        float3 _10086 = fract((_9958 + float3(1.0, 0.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _10095 = _10086 + float3(dot(_10086, _10086.yxz + float3(19.1900005340576171875)));
                        float _10097 = _10095.x;
                        float _10099 = _10095.y;
                        float _10102 = _10095.z;
                        float _9983 = _9969.x;
                        float3 _10129 = fract((_9958 + float3(0.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _10138 = _10129 + float3(dot(_10129, _10129.yxz + float3(19.1900005340576171875)));
                        float _10140 = _10138.x;
                        float _10142 = _10138.y;
                        float _10145 = _10138.z;
                        float3 _10172 = fract((_9958 + float3(1.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _10181 = _10172 + float3(dot(_10172, _10172.yxz + float3(19.1900005340576171875)));
                        float _10183 = _10181.x;
                        float _10185 = _10181.y;
                        float _10188 = _10181.z;
                        float _10001 = _9969.z;
                        float3 _10215 = fract((_9958 + float3(0.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _10224 = _10215 + float3(dot(_10215, _10215.yxz + float3(19.1900005340576171875)));
                        float _10226 = _10224.x;
                        float _10228 = _10224.y;
                        float _10231 = _10224.z;
                        float3 _10258 = fract((_9958 + float3(1.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _10267 = _10258 + float3(dot(_10258, _10258.yxz + float3(19.1900005340576171875)));
                        float _10269 = _10267.x;
                        float _10271 = _10267.y;
                        float _10274 = _10267.z;
                        float3 _10301 = fract((_9958 + float3(0.0, 1.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _10310 = _10301 + float3(dot(_10301, _10301.yxz + float3(19.1900005340576171875)));
                        float _10312 = _10310.x;
                        float _10314 = _10310.y;
                        float _10317 = _10310.z;
                        float3 _10344 = fract((_9958 + float3(1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _10353 = _10344 + float3(dot(_10344, _10344.yxz + float3(19.1900005340576171875)));
                        float _10355 = _10353.x;
                        float _10357 = _10353.y;
                        float _10360 = _10353.z;
                        float _10038 = mix(mix(mix(dot(_9961, float3(-1.0) + (fract(float3((_10054 + _10056) * _10059, (_10054 + _10059) * _10056, (_10056 + _10059) * _10054)) * 2.0)), dot(_9961 - float3(1.0, 0.0, 0.0), float3(-1.0) + (fract(float3((_10097 + _10099) * _10102, (_10097 + _10102) * _10099, (_10099 + _10102) * _10097)) * 2.0)), _9983), mix(dot(_9961 - float3(0.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_10140 + _10142) * _10145, (_10140 + _10145) * _10142, (_10142 + _10145) * _10140)) * 2.0)), dot(_9961 - float3(1.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_10183 + _10185) * _10188, (_10183 + _10188) * _10185, (_10185 + _10188) * _10183)) * 2.0)), _9983), _10001), mix(mix(dot(_9961 - float3(0.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_10226 + _10228) * _10231, (_10226 + _10231) * _10228, (_10228 + _10231) * _10226)) * 2.0)), dot(_9961 - float3(1.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_10269 + _10271) * _10274, (_10269 + _10274) * _10271, (_10271 + _10274) * _10269)) * 2.0)), _9983), mix(dot(_9961 - float3(0.0, 1.0, 1.0), float3(-1.0) + (fract(float3((_10312 + _10314) * _10317, (_10312 + _10317) * _10314, (_10314 + _10317) * _10312)) * 2.0)), dot(_9961 - float3(1.0), float3(-1.0) + (fract(float3((_10355 + _10357) * _10360, (_10355 + _10360) * _10357, (_10357 + _10360) * _10355)) * 2.0)), _9983), _10001), _9969.y);
                        _14393 = _14342 + fast::max(float3(0.0), ((_8267 + _14342) * _9887) * fast::clamp(powr(1.019999980926513671875 - abs(_10038), 5.0), 0.0, 1.0));
                        break;
                    } while(false);
                    float3 _7845 = float3(_7811);
                    _14399 = mix(_8267, _3128._m9, _7845);
                    _14398 = mix(_14393, _3128._m10, _7845);
                    _14397 = _14339 * (1.0 - _7811);
                }
                else
                {
                    _14399 = _3128._m9;
                    _14398 = _3128._m10;
                    _14397 = float3(0.0);
                }
                bool _10405 = (_991._m7 & 112) != int(0u);
                bool _10409 = (_991._m7 & 8) != int(0u);
                bool _10412 = _991._m14 != 0;
                float3 _14412;
                float3 _14413;
                _14413 = _14398;
                _14412 = _14397;
                float3 _15583;
                float3 _15584;
                float _15638;
                float _14474;
                for (int _14411 = 0; _14411 < _317._m27; _14474 = _15638, _14413 = _15584, _14412 = _15583, _14411++)
                {
                    float3 _10432 = fast::normalize(_317._m2 * float4(_317._m29[_14411]._m0.xyz, 0.0)).xyz;
                    float _10436 = dot(_10432, _14317);
                    float _14442;
                    if ((_10405 || _10409) || _10412)
                    {
                        _14442 = abs(_10436);
                    }
                    else
                    {
                        _14442 = fast::max(0.0, _10436);
                    }
                    if (_14442 <= 0.0)
                    {
                        _15638 = _14474;
                        _15584 = _14413;
                        _15583 = _14412;
                        continue;
                    }
                    float _14492;
                    if (_317._m29[_14411]._m5 > 0.0)
                    {
                        float _10551 = mix(1.0, _1586.sample(_1586Smplr, (((_3128._m0.xy + (_317._m41.xy * (_317._m41.z - _3128._m0.z))) - _317._m40.xy) * _317._m40.zw), level(0.0)).x, _317._m29[_14411]._m5 * fast::clamp(1.0 - ((_3128._m0.z - _317._m41.z) * _317._m41.w), 0.0, 1.0));
                        if (_10551 <= 0.0)
                        {
                            _15638 = _14474;
                            _15584 = _14413;
                            _15583 = _14412;
                            continue;
                        }
                        _14492 = _10551;
                    }
                    else
                    {
                        _14492 = 1.0;
                    }
                    float3 _10472 = fast::normalize(_3128._m1);
                    float _14469;
                    do
                    {
                        if (_317._m29[_14411]._m3 == 0)
                        {
                            _14469 = 1.0;
                            break;
                        }
                        float2 _10603 = float2(1.0) / float2(int3(_1701.get_width(), _1701.get_height(), _1701.get_array_size()).xy);
                        bool _14461;
                        float _14470;
                        int _14445 = 0;
                        for (;;)
                        {
                            if (_14445 < _317._m29[_14411]._m3)
                            {
                                int _10686 = _14445 / 4;
                                int _10688 = spvSMod(_14445, 4);
                                float4 _10704 = _317._m29[_14411]._m7[_14445] * float4(_3128._m0 + (_10472 * _317._m29[_14411]._m2[_10686][_10688]), 1.0);
                                float _10707 = _10704.x * 0.5;
                                float _10708 = _10707 + 0.5;
                                float _10711 = _10704.y * 0.5;
                                float _10712 = 0.5 - _10711;
                                float _10714 = _10704.z;
                                float3 _10715 = float3(_10708, _10712, _10714);
                                float _10731 = _10603.x * 2.0;
                                float _10732 = fast::min(fast::min(_10708, _10712), fast::min(0.5 - _10707, _10711 + 0.5)) - _10731;
                                if ((isunordered(_10732, 0.0) || _10732 < 0.0))
                                {
                                    _14445++;
                                    continue;
                                }
                                float _10780 = float(_317._m29[_14411]._m4 + _14445);
                                int _14446;
                                float _14447;
                                _14447 = 0.0;
                                _14446 = -1;
                                float _14468;
                                for (; _14446 <= 1; _14447 = _14468, _14446++)
                                {
                                    _14468 = _14447;
                                    for (int _14466 = -1; _14466 <= 1; )
                                    {
                                        float4 _10807 = float4(_10715.xy + (float2(float(_14446), float(_14466)) * _10603), _10780, _10714);
                                        _14468 += _1701.sample_compare(_1701Smplr, _10807.xy, uint(rint(_10807.z)), _10714);
                                        _14466++;
                                        continue;
                                    }
                                }
                                float _10821 = _14447 * 0.111111111938953399658203125;
                                int _10752 = _14445 + 1;
                                bool _10758 = _317._m29[_14411]._m6 > 0.0;
                                float _14448;
                                if ((_10752 == _317._m29[_14411]._m3) && _10758)
                                {
                                    _14448 = mix(1.0, _10821, fast::clamp(_10732 / _317._m29[_14411]._m6, 0.0, 1.0));
                                }
                                else
                                {
                                    _14448 = _10821;
                                }
                                float _10628 = _10732 * 10.0;
                                bool _10630 = _10628 < 1.0;
                                bool _10637;
                                if (_10630)
                                {
                                    _10637 = _10752 < _317._m29[_14411]._m3;
                                }
                                else
                                {
                                    _10637 = _10630;
                                }
                                float _14458;
                                if (_10637)
                                {
                                    float4 _10846 = _317._m29[_14411]._m7[_10752] * float4(_3128._m0 + (_10472 * _317._m29[_14411]._m2[_10752 / 4][spvSMod(_10752, 4)]), 1.0);
                                    float _10849 = _10846.x * 0.5;
                                    float _10850 = _10849 + 0.5;
                                    float _10853 = _10846.y * 0.5;
                                    float _10854 = 0.5 - _10853;
                                    float _10856 = _10846.z;
                                    float3 _10857 = float3(_10850, _10854, _10856);
                                    float _10874 = fast::min(fast::min(_10850, _10854), fast::min(0.5 - _10849, _10853 + 0.5)) - _10731;
                                    float _14459;
                                    if (_10874 >= 0.0)
                                    {
                                        float _10922 = float(_317._m29[_14411]._m4 + _10752);
                                        int _14453;
                                        float _14454;
                                        _14454 = 0.0;
                                        _14453 = -1;
                                        float _14465;
                                        for (; _14453 <= 1; _14454 = _14465, _14453++)
                                        {
                                            _14465 = _14454;
                                            for (int _14463 = -1; _14463 <= 1; )
                                            {
                                                float4 _10949 = float4(_10857.xy + (float2(float(_14453), float(_14463)) * _10603), _10922, _10856);
                                                _14465 += _1701.sample_compare(_1701Smplr, _10949.xy, uint(rint(_10949.z)), _10856);
                                                _14463++;
                                                continue;
                                            }
                                        }
                                        float _10963 = _14454 * 0.111111111938953399658203125;
                                        float _14455;
                                        if (((_14445 + 2) == _317._m29[_14411]._m3) && _10758)
                                        {
                                            _14455 = mix(1.0, _10963, fast::clamp(_10874 / _317._m29[_14411]._m6, 0.0, 1.0));
                                        }
                                        else
                                        {
                                            _14455 = _10963;
                                        }
                                        _14459 = mix(_14455, _14448, _10628);
                                    }
                                    else
                                    {
                                        float _14460;
                                        if (_10758)
                                        {
                                            _14460 = mix(1.0, _14448, _10628);
                                        }
                                        else
                                        {
                                            _14460 = _14448;
                                        }
                                        _14459 = _14460;
                                    }
                                    _14458 = _14459;
                                }
                                else
                                {
                                    _14458 = _14448;
                                }
                                _14470 = _14458;
                                _14461 = true;
                                break;
                            }
                            else
                            {
                                _14470 = _14474;
                                _14461 = false;
                                break;
                            }
                        }
                        if (_14461)
                        {
                            _14469 = _14470;
                            break;
                        }
                        _14469 = 1.0;
                        break;
                    } while(false);
                    float _10478 = _14492 * _14469;
                    if (_10478 <= 0.0)
                    {
                        _15638 = _14469;
                        _15584 = _14413;
                        _15583 = _14412;
                        continue;
                    }
                    float3 _10983 = (_317._m29[_14411]._m1.xyz * _317._m29[_14411]._m1.w) * _317._m13;
                    float3 _10996 = powr(fast::max(mix(float3(dot(_10983, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _10983, float3(_317._m14)), float3(0.0)), float3(2.2000000476837158203125));
                    _15638 = _14469;
                    _15584 = _14413 + ((_10996 * _14442) * _10478);
                    _15583 = _14412 + (((_10996 * _10478) * _14316.xyz) * powr(fast::max(0.0, dot(fast::normalize(_10432 + _3133), _14317)), _14316.w));
                }
                float4 _3404 = out.m_3122;
                float3 _11044 = powr(fast::max((powr(fast::max(_3404.xyz, float3(0.0)), float3(2.2000000476837158203125)) * mix(float3(1.0), (_14399 * (1.0 - (in.m_3067 * _317._m16))) + _14413, float3(_991._m19))) + (_14412 * _991._m19), float3(0.0)), float3(0.4545454680919647216796875));
                out.m_3122.x = _11044.x;
                out.m_3122.y = _11044.y;
                out.m_3122.z = _11044.z;
            }
            if ((_991._m14 & 262144) == 262144)
            {
                float4 _3430 = out.m_3122;
                float3 _3432 = _3430.xyz + (_14182.xyz * _991._m20);
                out.m_3122.x = _3432.x;
                out.m_3122.y = _3432.y;
                out.m_3122.z = _3432.z;
            }
            float4 _3440 = out.m_3122;
            float4 _14440;
            do
            {
                float _11177 = _317._m6.w * _317._m34;
                float3 _11251 = transpose(float3x3(_317._m2[0].xyz, _317._m2[1].xyz, _317._m2[2].xyz)) * _317._m2[3].xyz;
                float3 _11252 = -_11251;
                float _11204 = _11252.z;
                float _11208 = fast::min(_11204, _3128._m0.z);
                float _11212 = fast::max(_11204, _3128._m0.z);
                float _11215 = _11212 - _11208;
                float _14417;
                if (_11215 > 1.0)
                {
                    _14417 = ((fast::min(_11212, _317._m35) - fast::min(_11208, _317._m35)) + (_317._m37 * (exp((-fast::max(fast::max(_11208, _317._m35) - _317._m35, 0.0)) / _317._m37) - exp((-fast::max(fast::max(_11212, _317._m35) - _317._m35, 0.0)) / _317._m37)))) / _11215;
                }
                else
                {
                    _14417 = exp((-fast::max((0.5 * (_11208 + _11212)) - _317._m35, 0.0)) / _317._m37);
                }
                float _11191 = _11177 * smoothstep(_317._m7.x, fast::max(_317._m7.y, _317._m7.x + 1.0), _3138 * mix(_14417, 1.0, _317._m36));
                float _14422;
                do
                {
                    if (_317._m6.w <= 0.0)
                    {
                        _14422 = 0.0;
                        break;
                    }
                    float _14418;
                    do
                    {
                        if (_317._m28.y <= 0.0)
                        {
                            _14418 = 0.0;
                            break;
                        }
                        _14418 = smoothstep(_317._m28.x, fast::max(_317._m28.y, _317._m28.x + 1.0), distance(_11252, _3128._m0));
                        break;
                    } while(false);
                    float _14421;
                    do
                    {
                        if (_317._m7.w <= 0.0)
                        {
                            _14421 = 0.0;
                            break;
                        }
                        float _14420;
                        _14420 = 0.0;
                        for (int _14419 = 0; _14419 < 16; )
                        {
                            float2 _11419 = mix(_11252.xy, _3128._m0.xy, float2((float(_14419) + 0.5) * 0.0625));
                            float2 _11430 = fast::min(_11419 - _317._m8.xy, _317._m8.zw - _11419);
                            _14420 += (1.0 - smoothstep(0.0, _317._m7.w, fast::min(_11430.x, _11430.y)));
                            _14419++;
                            continue;
                        }
                        _14421 = 1.0 - exp(-(((_14420 * 0.375) * distance(_11252.xy, _3128._m0.xy)) / _317._m7.w));
                        break;
                    } while(false);
                    _14422 = _317._m6.w * fast::max(_14418, _14421);
                    break;
                } while(false);
                float _14429;
                if ((_991._m14 & 16777216) == 16777216)
                {
                    _14429 = 1.0 - smoothstep(_991._m24, _991._m25, _3138);
                }
                else
                {
                    _14429 = 1.0;
                }
                if ((_991._m14 & 67108864) == 67108864)
                {
                    float3 _11086 = mix(_3440.xyz, _317._m6.xyz, float3(_11191));
                    float4 _14133;
                    _14133.x = _11086.x;
                    _14133.y = _11086.y;
                    _14133.z = _11086.z;
                    float3 _11470 = fast::normalize(_3128._m0 + _11251);
                    float4 _11504 = _890.sample(_890Smplr, float3(-_11470.x, _11470.yz));
                    float _11527 = fast::max(dot(_11470, _317._m31.xyz), 0.0);
                    float _11531 = 1.0 - abs(_11470.z);
                    float _14435;
                    do
                    {
                        if (_317._m7.z <= 0.0)
                        {
                            _14435 = 0.0;
                            break;
                        }
                        float3 _11586 = fast::normalize(_11470);
                        float _11588 = _11586.z;
                        float _14434;
                        if (_11588 > 0.0)
                        {
                            _14434 = fast::clamp((fast::max(_317._m35 - _11204, 0.0) + (_317._m37 * exp((-fast::max(fast::max(_11204, _317._m35) - _317._m35, 0.0)) / _317._m37))) / (_11588 * _317._m7.y), 0.0, 1.0);
                        }
                        else
                        {
                            _14434 = 1.0;
                        }
                        _14435 = (_11177 * (1.0 - smoothstep(0.0, _317._m7.z, _11588))) * mix(_14434, 1.0, _317._m36);
                        break;
                    } while(false);
                    _14440 = float4(mix(_14133.xyz, mix((_11504.xyz * _317._m30.xyz) + (_317._m33.xyz * ((((((_11527 * _11527) * _11527) * _11527) * _11531) * _11531) + (0.5 * powr(_11527, 64.0)))), _317._m6.xyz, float3(fast::max(_14435, _317._m6.w * _317._m30.w))), float3(_14422)), _3440.w * _14429);
                    break;
                }
                float4 _14441;
                if (_991._m26 < 0.0)
                {
                    if (_14429 < 0.5)
                    {
                        discard_fragment();
                    }
                    float3 _11127 = mix(_3440.xyz, _317._m6.xyz, float3(_11191));
                    float4 _14155 = _3440;
                    _14155.x = _11127.x;
                    _14155.y = _11127.y;
                    _14155.z = _11127.z;
                    float3 _11671 = fast::normalize(_3128._m0 + _11251);
                    float4 _11705 = _890.sample(_890Smplr, float3(-_11671.x, _11671.yz));
                    float _11728 = fast::max(dot(_11671, _317._m31.xyz), 0.0);
                    float _11732 = 1.0 - abs(_11671.z);
                    float _14431;
                    do
                    {
                        if (_317._m7.z <= 0.0)
                        {
                            _14431 = 0.0;
                            break;
                        }
                        float3 _11787 = fast::normalize(_11671);
                        float _11789 = _11787.z;
                        float _14430;
                        if (_11789 > 0.0)
                        {
                            _14430 = fast::clamp((fast::max(_317._m35 - _11204, 0.0) + (_317._m37 * exp((-fast::max(fast::max(_11204, _317._m35) - _317._m35, 0.0)) / _317._m37))) / (_11789 * _317._m7.y), 0.0, 1.0);
                        }
                        else
                        {
                            _14430 = 1.0;
                        }
                        _14431 = (_11177 * (1.0 - smoothstep(0.0, _317._m7.z, _11789))) * mix(_14430, 1.0, _317._m36);
                        break;
                    } while(false);
                    float3 _11140 = mix(_14155.xyz, mix((_11705.xyz * _317._m30.xyz) + (_317._m33.xyz * ((((((_11728 * _11728) * _11728) * _11728) * _11732) * _11732) + (0.5 * powr(_11728, 64.0)))), _317._m6.xyz, float3(fast::max(_14431, _317._m6.w * _317._m30.w))), float3(_14422));
                    float4 _14168 = _14155;
                    _14168.x = _11140.x;
                    _14168.y = _11140.y;
                    _14168.z = _11140.z;
                    _14441 = _14168;
                }
                else
                {
                    _14441 = mix(float4(_991._m26, _991._m26, _991._m26, _991._m27), _3440, float4(((1.0 - _11191) * (1.0 - _14422)) * _14429));
                }
                _14440 = _14441;
                break;
            } while(false);
            out.m_3122 = _14440;
        }
        if (_317._m26 == 1)
        {
            float3 _15089;
            do
            {
                int3 _11916 = clamp(int3(floor(((_3128._m0 - _317._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_317._m5._m3.xyz) - int3(1));
                int _11943 = (((((_11916.z * int(_317._m5._m3.y)) + _11916.y) * int(_317._m5._m3.x)) + _11916.x) * 2) + 1;
                if (_1319._m0[_11943] < 3)
                {
                    _15089 = float3(0.0, 0.20000000298023223876953125, 1.0);
                    break;
                }
                else
                {
                    if (_1319._m0[_11943] < 6)
                    {
                        _15089 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                        break;
                    }
                    else
                    {
                        if (_1319._m0[_11943] < 9)
                        {
                            _15089 = float3(1.0, 0.60000002384185791015625, 0.0);
                            break;
                        }
                    }
                }
                _15089 = float3(1.0, 0.100000001490116119384765625, 0.0);
                break;
            } while(false);
            out.m_3122.x = _15089.x;
            out.m_3122.y = _15089.y;
            out.m_3122.z = _15089.z;
        }
        break;
    } while(false);
    return out;
}


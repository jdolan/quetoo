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

constant float _14194 = {};
constant float3 _14203 = {};
constant float4 _14228 = {};
constant float4 _15819 = {};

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
            float3 _3556 = float3(_3125._m6, 0.0);
            float4 _3557 = _967.sample(_967Smplr, _3556.xy, uint(rint(_3556.z)));
            float4 _14919;
            do
            {
                if (int3(_967.get_width(), _967.get_height(), _967.get_array_size()).z < 4)
                {
                    _14919 = float4(0.0);
                    break;
                }
                float3 _3574 = float3(_3125._m6, 3.0);
                _14919 = _967.sample(_967Smplr, _3574.xy, uint(rint(_3574.z)));
                break;
            } while(false);
            float3 _3165 = _3557.xyz * (1.0 - _14919.w);
            _3557.x = _3165.x;
            _3557.y = _3165.y;
            _3557.z = _3165.z;
            float3 _3184 = _3557.xyz + ((_991._m31[0] * _14919.x).xyz * _14919.w);
            float4 _13610 = _3557;
            _13610.x = _3184.x;
            _13610.y = _3184.y;
            _13610.z = _3184.z;
            float3 _3203 = _13610.xyz + ((_991._m31[1] * _14919.y).xyz * _14919.w);
            float4 _13618 = _13610;
            _13618.x = _3203.x;
            _13618.y = _3203.y;
            _13618.z = _3203.z;
            float3 _3222 = _13618.xyz + ((_991._m31[2] * _14919.z).xyz * _14919.w);
            float4 _13626 = _13618;
            _13626.x = _3222.x;
            _13626.y = _3222.y;
            _13626.z = _3222.z;
            float4 _14923;
            if (_317._m26 == 2)
            {
                float3 _14921;
                do
                {
                    int3 _3637 = clamp(int3(floor(((_3125._m0 - _317._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_317._m5._m3.xyz) - int3(1));
                    int _3664 = (((((_3637.z * int(_317._m5._m3.y)) + _3637.y) * int(_317._m5._m3.x)) + _3637.x) * 2) + 1;
                    if (_1319._m0[_3664] < 3)
                    {
                        _14921 = float3(0.0, 0.20000000298023223876953125, 1.0);
                        break;
                    }
                    else
                    {
                        if (_1319._m0[_3664] < 6)
                        {
                            _14921 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                            break;
                        }
                        else
                        {
                            if (_1319._m0[_3664] < 9)
                            {
                                _14921 = float3(1.0, 0.60000002384185791015625, 0.0);
                                break;
                            }
                        }
                    }
                    _14921 = float3(1.0, 0.100000001490116119384765625, 0.0);
                    break;
                } while(false);
                float3 _3586 = _14921 * (0.5 + dot(_13626.xyz, float3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625)));
                float4 _13635 = _13626;
                _13635.x = _3586.x;
                _13635.y = _3586.y;
                _13635.z = _3586.z;
                _14923 = _13635;
            }
            else
            {
                _14923 = _13626;
            }
            out.m_3119 = _14923 * _3125._m8;
            float _3700 = fast::clamp((_3135 - _317._m17) * 0.0078125, 0.0, 1.0);
            bool _3705 = _3700 < 1.0;
            float4 _14980;
            float3 _14981;
            if ((_317._m27 > 0) || _3705)
            {
                float4 _14974;
                float3 _14975;
                if ((_991._m14 & 131072) == 131072)
                {
                    _14975 = fast::normalize(_3125._m3);
                    _14974 = float4(_14923.xyz, powr(1.0 + _991._m11, 4.0));
                }
                else
                {
                    float3 _3837 = float3(_3125._m6, 1.0);
                    float3 _3848 = float3(_991._m9, _991._m9, 1.0);
                    float3 _3872 = float3(_3125._m6, 2.0);
                    float4 _3873 = _967.sample(_967Smplr, _3872.xy, uint(rint(_3872.z)));
                    float2 _3905;
                    _3905.x = _967.calculate_clamped_lod(_967Smplr, _3125._m6);
                    _3905.y = _967.calculate_unclamped_lod(_967Smplr, _3125._m6);
                    float _3927 = powr(1.0 + (_991._m11 * _3873.w), 4.0);
                    _14975 = fast::normalize(float3x3(_3125._m4, _3125._m5, _3125._m3) * (((_967.sample(_967Smplr, _3837.xy, uint(rint(_3837.z))).xyz * 2.0) - float3(1.0)) * _3848));
                    _14974 = float4(_3873.xyz * _991._m10, _3927 * fast::min(1.0 / (1.0 + (_3927 * ((1.0 / fast::clamp(length(((_967.sample(_967Smplr, _3837.xy, uint(rint(_3837.z)), level(0.0)).xyz * 2.0) - float3(1.0)) * _3848), 0.0, 1.0)) - 1.0))), 1.0 / (1.0 + (_3927 * ((1.0 / fast::clamp(length(((_967.sample(_967Smplr, _3837.xy, uint(rint(_3837.z)), level(fast::max(1.0, _3905.x))).xyz * 2.0) - float3(1.0)) * _3848), 0.0, 1.0)) - 1.0)))));
                }
                float3 _3979 = powr(fast::max(_14974.xyz, float3(0.0)), float3(2.2000000476837158203125));
                float4 _13650 = _14974;
                _13650.x = _3979.x;
                _13650.y = _3979.y;
                _13650.z = _3979.z;
                _14981 = _14975;
                _14980 = _13650;
            }
            else
            {
                _14981 = _14203;
                _14980 = _14228;
            }
            float3 _15061;
            float3 _15062;
            float3 _15063;
            if (_3705)
            {
                float _3987 = fract(sin(dot(_3125._m0, float3(12.98980045318603515625, 78.233001708984375, 45.16400146484375))) * 43758.546875) * 6.28318500518798828125;
                float _3720 = sin(_3987);
                float _3722 = cos(_3987);
                float3 _4102 = fast::normalize(_3125._m1);
                float _4123 = 0.5 * _4102.z;
                float4 _4161 = _1408.sample(_1408Smplr, _3125._m7);
                float4 _4168 = _1408.sample(_1408Smplr, _3125._m7);
                float _4133 = fast::max(0.25, _4161.y) * (1.0 - (_4168.x * _317._m16));
                float3 _14992;
                _14992 = float3(0.0);
                for (int _14991 = 0; _14991 < _317._m27; )
                {
                    float3 _4221 = (_317._m29[_14991]._m1.xyz * _317._m29[_14991]._m1.w) * _317._m13;
                    _14992 += (powr(fast::max(mix(float3(dot(_4221, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _4221, float3(_317._m14)), float3(0.0)), float3(2.2000000476837158203125)) * fast::max(_317._m29[_14991]._m0.z, 0.0));
                    _14991++;
                    continue;
                }
                float3 _4156 = (powr(fast::max((powr(float3(2.0) + _890.sample(_890Smplr, _4102, level(6.0)).xyz, float3(2.0)) * float3(_317._m12)) * _4133, float3(0.0)), float3(2.2000000476837158203125)) * mix(0.5, 1.0, 0.5 + _4123)) + (((_14992 * float3(0.1500000059604644775390625, 0.1599999964237213134765625, 0.0900000035762786865234375)) * powr(fast::max(float3(_4133), float3(0.0)), float3(2.2000000476837158203125))) * (0.5 - _4123));
                float3 _15004;
                float3 _15007;
                if (_317._m23 == 0)
                {
                    int3 _4262 = clamp(int3(floor(((_3125._m0 - _317._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_317._m5._m3.xyz) - int3(1));
                    int _4283 = ((((_4262.z * int(_317._m5._m3.y)) + _4262.y) * int(_317._m5._m3.x)) + _4262.x) * 2;
                    int _4289 = _4283 + 1;
                    float3 _15005;
                    float3 _15008;
                    _15008 = float3(0.0);
                    _15005 = float3(0.0);
                    float3 _15537;
                    float3 _15538;
                    for (int _14993 = 0; _14993 < _1319._m0[_4289]; _15008 = _15538, _15005 = _15537, _14993++)
                    {
                        int _4032 = _1319._m0[_4283] + _14993;
                        do
                        {
                            float3 _4326 = _2707._m1[_1336._m0[_4032]]._m0.xyz - _3125._m0;
                            float _4335 = fast::clamp(1.0 - (length(_4326) / _2707._m1[_1336._m0[_4032]]._m0.w), 0.0, 1.0);
                            if (_4335 <= 0.0)
                            {
                                _15538 = _15008;
                                _15537 = _15005;
                                break;
                            }
                            float3 _4349 = fast::normalize(_317._m2 * float4(_4326, 0.0)).xyz;
                            float _4364 = dot(_4349, _14981);
                            float _15385;
                            if ((((_991._m7 & 112) != int(0u)) || ((_991._m7 & 8) != int(0u))) || (_991._m14 != 0))
                            {
                                _15385 = abs(_4364);
                            }
                            else
                            {
                                _15385 = fast::max(0.0, _4364);
                            }
                            if ((_4335 * _15385) <= 0.0)
                            {
                                _15538 = _15008;
                                _15537 = _15005;
                                break;
                            }
                            float3 _4436 = (_2707._m1[_1336._m0[_4032]]._m1.xyz * _2707._m1[_1336._m0[_4032]]._m1.w) * _317._m13;
                            float3 _4449 = powr(fast::max(mix(float3(dot(_4436, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _4436, float3(_317._m14)) * _4335, float3(0.0)), float3(2.2000000476837158203125));
                            float _15443;
                            do
                            {
                                if (_2707._m1[_1336._m0[_4032]]._m2.x < 0.0)
                                {
                                    _15443 = 1.0;
                                    break;
                                }
                                float2 _4512 = float2(int2(_2055.get_width(), _2055.get_height()));
                                float2 _4519 = _2707._m1[_1336._m0[_4032]]._m2 / _4512;
                                float3 _4529 = _3125._m0 - _2707._m1[_1336._m0[_4032]]._m0.xyz;
                                float _4541 = ((_2707._m1[_1336._m0[_4032]]._m0.w * 3.0) * (length(_4529) / _2707._m1[_1336._m0[_4032]]._m0.w)) * 0.004999999888241291046142578125;
                                float3 _4563 = (_3125._m0 + ((_3125._m1 * _4541) * (1.0 - fast::max(dot(_3125._m1, fast::normalize(-_4529)), 0.0)))) - _2707._m1[_1336._m0[_4032]]._m0.xyz;
                                float _4569 = length(_4563) / _2707._m1[_1336._m0[_4032]]._m0.w;
                                float3 _4700 = abs(_4563);
                                float _4702 = _4700.x;
                                float _4704 = _4700.y;
                                bool _4705 = _4702 >= _4704;
                                bool _4713;
                                if (_4705)
                                {
                                    _4713 = _4702 >= _4700.z;
                                }
                                else
                                {
                                    _4713 = _4705;
                                }
                                int _15388;
                                if (_4713)
                                {
                                    _15388 = (_4563.x > 0.0) ? 0 : 1;
                                }
                                else
                                {
                                    bool _4739 = _4704 >= _4702;
                                    bool _4747;
                                    if (_4739)
                                    {
                                        _4747 = _4704 >= _4700.z;
                                    }
                                    else
                                    {
                                        _4747 = _4739;
                                    }
                                    int _15390;
                                    if (_4747)
                                    {
                                        _15390 = (_4563.y > 0.0) ? 2 : 3;
                                    }
                                    else
                                    {
                                        _15390 = (_4563.z > 0.0) ? 4 : 5;
                                    }
                                    _15388 = _15390;
                                }
                                float3 _15393;
                                float3 _15398;
                                if (_15388 == 0)
                                {
                                    _15398 = float3(0.0, -1.0, 0.0);
                                    _15393 = float3(0.0, 0.0, -1.0);
                                }
                                else
                                {
                                    float3 _15394;
                                    float3 _15399;
                                    if (_15388 == 1)
                                    {
                                        _15399 = float3(0.0, -1.0, 0.0);
                                        _15394 = float3(0.0, 0.0, 1.0);
                                    }
                                    else
                                    {
                                        float3 _15395;
                                        float3 _15400;
                                        if (_15388 == 2)
                                        {
                                            _15400 = float3(0.0, 0.0, 1.0);
                                            _15395 = float3(1.0, 0.0, 0.0);
                                        }
                                        else
                                        {
                                            bool _4811 = _15388 == 3;
                                            float3 _15396;
                                            if (_4811)
                                            {
                                                _15396 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                _15396 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_15388 == 4));
                                            }
                                            _15400 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_4811));
                                            _15395 = _15396;
                                        }
                                        _15399 = _15400;
                                        _15394 = _15395;
                                    }
                                    _15398 = _15399;
                                    _15393 = _15394;
                                }
                                float2 _4581 = float2(0.5) / _4512;
                                float2 _4584 = _4519 + _4581;
                                float2 _4590 = (_4519 + float2(0.03125)) - _4581;
                                float _4597 = _4335 * fast::clamp(1.0 - (_3135 * 0.00048828125), 0.0, 1.0);
                                int _15403;
                                if (_4597 > 0.300000011920928955078125)
                                {
                                    _15403 = 1;
                                }
                                else
                                {
                                    _15403 = (_4597 > 0.100000001490116119384765625) ? 2 : 4;
                                }
                                int _4610 = max(1, (_317._m18 / _15403));
                                float _15405;
                                _15405 = 0.0;
                                float _4684;
                                for (int _15404 = 0; _15404 < _4610; _15405 = _4684, _15404++)
                                {
                                    float3 _4656 = _4563 + (((_15393 * ((_3722 * _2322[_15404].x) - (_3720 * _2322[_15404].y))) - (_15398 * ((_3720 * _2322[_15404].x) + (_3722 * _2322[_15404].y)))) * _4541);
                                    float3 _4828 = abs(_4656);
                                    float _4830 = _4828.x;
                                    float _4832 = _4828.y;
                                    bool _4833 = _4830 >= _4832;
                                    bool _4841;
                                    if (_4833)
                                    {
                                        _4841 = _4830 >= _4828.z;
                                    }
                                    else
                                    {
                                        _4841 = _4833;
                                    }
                                    float _15406;
                                    float _15411;
                                    float _15416;
                                    int _15421;
                                    if (_4841)
                                    {
                                        bool _4847 = _4656.x > 0.0;
                                        float _15407;
                                        if (_4847)
                                        {
                                            _15407 = -_4656.z;
                                        }
                                        else
                                        {
                                            _15407 = _4656.z;
                                        }
                                        _15421 = _4847 ? 0 : 1;
                                        _15416 = _4830;
                                        _15411 = -_4656.y;
                                        _15406 = _15407;
                                    }
                                    else
                                    {
                                        bool _4867 = _4832 >= _4830;
                                        bool _4875;
                                        if (_4867)
                                        {
                                            _4875 = _4832 >= _4828.z;
                                        }
                                        else
                                        {
                                            _4875 = _4867;
                                        }
                                        float _15408;
                                        float _15413;
                                        float _15418;
                                        int _15423;
                                        if (_4875)
                                        {
                                            bool _4881 = _4656.y > 0.0;
                                            float _15414;
                                            if (_4881)
                                            {
                                                _15414 = _4656.z;
                                            }
                                            else
                                            {
                                                _15414 = -_4656.z;
                                            }
                                            _15423 = _4881 ? 2 : 3;
                                            _15418 = _4832;
                                            _15413 = _15414;
                                            _15408 = _4656.x;
                                        }
                                        else
                                        {
                                            bool _4899 = _4656.z > 0.0;
                                            float _15410;
                                            if (_4899)
                                            {
                                                _15410 = _4656.x;
                                            }
                                            else
                                            {
                                                _15410 = -_4656.x;
                                            }
                                            _15423 = _4899 ? 4 : 5;
                                            _15418 = _4828.z;
                                            _15413 = -_4656.y;
                                            _15408 = _15410;
                                        }
                                        _15421 = _15423;
                                        _15416 = _15418;
                                        _15411 = _15413;
                                        _15406 = _15408;
                                    }
                                    float2 _4924 = (float2(_15406, _15411) / float2(2.0 * _15416)) + float2(0.5);
                                    _4924.y = 1.0 - _4924.y;
                                    float3 _4680 = float3(fast::clamp(_4519 + (_4924 * float2(0.03125)), _4584, _4590), _4569);
                                    float _15426;
                                    do
                                    {
                                        if (_15421 == 0)
                                        {
                                            _15426 = _2055.sample_compare(_2055Smplr, _4680.xy, _4569);
                                            break;
                                        }
                                        else
                                        {
                                            if (_15421 == 1)
                                            {
                                                _15426 = _2066.sample_compare(_2066Smplr, _4680.xy, _4569);
                                                break;
                                            }
                                            else
                                            {
                                                if (_15421 == 2)
                                                {
                                                    _15426 = _2077.sample_compare(_2077Smplr, _4680.xy, _4569);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_15421 == 3)
                                                    {
                                                        _15426 = _2088.sample_compare(_2088Smplr, _4680.xy, _4569);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_15421 == 4)
                                                        {
                                                            _15426 = _2099.sample_compare(_2099Smplr, _4680.xy, _4569);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            _15426 = _2106.sample_compare(_2106Smplr, _4680.xy, _4569);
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
                                    _4684 = _15405 + _15426;
                                }
                                _15443 = _15405 / float(_4610);
                                break;
                            } while(false);
                            if (_15443 <= 0.0)
                            {
                                _15538 = _15008;
                                _15537 = _15005;
                                break;
                            }
                            _15538 = _15008 + ((_4449 * _15385) * _15443);
                            _15537 = _15005 + (((_4449 * _15443) * _14980.xyz) * powr(fast::max(0.0, dot(fast::normalize(_4349 + _3130), _14981)), _14980.w));
                            break;
                        } while(false);
                    }
                    _15007 = _15008;
                    _15004 = _15005;
                }
                else
                {
                    _15007 = float3(0.0);
                    _15004 = float3(0.0);
                }
                float3 _15003;
                float3 _15006;
                _15006 = _15007;
                _15003 = _15004;
                spvUnsafeArray<uint4, 4> _4000;
                float3 _15639;
                float3 _15640;
                for (int _14994 = 0; _14994 < _2737._m0; _15006 = _15640, _15003 = _15639, _14994++)
                {
                    _4000[0] = _2744._m0[0u];
                    _4000[1] = _2744._m0[1u];
                    _4000[2] = _2744._m0[2u];
                    _4000[3] = _2744._m0[3u];
                    if ((_4000[_14994 >> 7][(_14994 >> 5) & 3] & (1u << uint(_14994 & 31))) != 0u)
                    {
                        float3 _15357;
                        float3 _15358;
                        do
                        {
                            float3 _5050 = _2737._m1[_14994]._m0.xyz - _3125._m0;
                            float _5059 = fast::clamp(1.0 - (length(_5050) / _2737._m1[_14994]._m0.w), 0.0, 1.0);
                            if (_5059 <= 0.0)
                            {
                                _15358 = _15006;
                                _15357 = _15003;
                                break;
                            }
                            float3 _5073 = fast::normalize(_317._m2 * float4(_5050, 0.0)).xyz;
                            float _5088 = dot(_5073, _14981);
                            float _15205;
                            if ((((_991._m7 & 112) != int(0u)) || ((_991._m7 & 8) != int(0u))) || (_991._m14 != 0))
                            {
                                _15205 = abs(_5088);
                            }
                            else
                            {
                                _15205 = fast::max(0.0, _5088);
                            }
                            if ((_5059 * _15205) <= 0.0)
                            {
                                _15358 = _15006;
                                _15357 = _15003;
                                break;
                            }
                            float3 _5160 = (_2737._m1[_14994]._m1.xyz * _2737._m1[_14994]._m1.w) * _317._m13;
                            float3 _5173 = powr(fast::max(mix(float3(dot(_5160, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _5160, float3(_317._m14)) * _5059, float3(0.0)), float3(2.2000000476837158203125));
                            float _15263;
                            do
                            {
                                if (_2737._m1[_14994]._m2.x < 0.0)
                                {
                                    _15263 = 1.0;
                                    break;
                                }
                                float2 _5236 = float2(int2(_2055.get_width(), _2055.get_height()));
                                float2 _5243 = _2737._m1[_14994]._m2 / _5236;
                                float3 _5253 = _3125._m0 - _2737._m1[_14994]._m0.xyz;
                                float _5265 = ((_2737._m1[_14994]._m0.w * 3.0) * (length(_5253) / _2737._m1[_14994]._m0.w)) * 0.004999999888241291046142578125;
                                float3 _5287 = (_3125._m0 + ((_3125._m1 * _5265) * (1.0 - fast::max(dot(_3125._m1, fast::normalize(-_5253)), 0.0)))) - _2737._m1[_14994]._m0.xyz;
                                float _5293 = length(_5287) / _2737._m1[_14994]._m0.w;
                                float3 _5424 = abs(_5287);
                                float _5426 = _5424.x;
                                float _5428 = _5424.y;
                                bool _5429 = _5426 >= _5428;
                                bool _5437;
                                if (_5429)
                                {
                                    _5437 = _5426 >= _5424.z;
                                }
                                else
                                {
                                    _5437 = _5429;
                                }
                                int _15208;
                                if (_5437)
                                {
                                    _15208 = (_5287.x > 0.0) ? 0 : 1;
                                }
                                else
                                {
                                    bool _5463 = _5428 >= _5426;
                                    bool _5471;
                                    if (_5463)
                                    {
                                        _5471 = _5428 >= _5424.z;
                                    }
                                    else
                                    {
                                        _5471 = _5463;
                                    }
                                    int _15210;
                                    if (_5471)
                                    {
                                        _15210 = (_5287.y > 0.0) ? 2 : 3;
                                    }
                                    else
                                    {
                                        _15210 = (_5287.z > 0.0) ? 4 : 5;
                                    }
                                    _15208 = _15210;
                                }
                                float3 _15213;
                                float3 _15218;
                                if (_15208 == 0)
                                {
                                    _15218 = float3(0.0, -1.0, 0.0);
                                    _15213 = float3(0.0, 0.0, -1.0);
                                }
                                else
                                {
                                    float3 _15214;
                                    float3 _15219;
                                    if (_15208 == 1)
                                    {
                                        _15219 = float3(0.0, -1.0, 0.0);
                                        _15214 = float3(0.0, 0.0, 1.0);
                                    }
                                    else
                                    {
                                        float3 _15215;
                                        float3 _15220;
                                        if (_15208 == 2)
                                        {
                                            _15220 = float3(0.0, 0.0, 1.0);
                                            _15215 = float3(1.0, 0.0, 0.0);
                                        }
                                        else
                                        {
                                            bool _5535 = _15208 == 3;
                                            float3 _15216;
                                            if (_5535)
                                            {
                                                _15216 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                _15216 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_15208 == 4));
                                            }
                                            _15220 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_5535));
                                            _15215 = _15216;
                                        }
                                        _15219 = _15220;
                                        _15214 = _15215;
                                    }
                                    _15218 = _15219;
                                    _15213 = _15214;
                                }
                                float2 _5305 = float2(0.5) / _5236;
                                float2 _5308 = _5243 + _5305;
                                float2 _5314 = (_5243 + float2(0.03125)) - _5305;
                                float _5321 = _5059 * fast::clamp(1.0 - (_3135 * 0.00048828125), 0.0, 1.0);
                                int _15223;
                                if (_5321 > 0.300000011920928955078125)
                                {
                                    _15223 = 1;
                                }
                                else
                                {
                                    _15223 = (_5321 > 0.100000001490116119384765625) ? 2 : 4;
                                }
                                int _5334 = max(1, (_317._m18 / _15223));
                                float _15225;
                                _15225 = 0.0;
                                float _5408;
                                for (int _15224 = 0; _15224 < _5334; _15225 = _5408, _15224++)
                                {
                                    float3 _5380 = _5287 + (((_15213 * ((_3722 * _2322[_15224].x) - (_3720 * _2322[_15224].y))) - (_15218 * ((_3720 * _2322[_15224].x) + (_3722 * _2322[_15224].y)))) * _5265);
                                    float3 _5552 = abs(_5380);
                                    float _5554 = _5552.x;
                                    float _5556 = _5552.y;
                                    bool _5557 = _5554 >= _5556;
                                    bool _5565;
                                    if (_5557)
                                    {
                                        _5565 = _5554 >= _5552.z;
                                    }
                                    else
                                    {
                                        _5565 = _5557;
                                    }
                                    float _15226;
                                    float _15231;
                                    float _15236;
                                    int _15241;
                                    if (_5565)
                                    {
                                        bool _5571 = _5380.x > 0.0;
                                        float _15227;
                                        if (_5571)
                                        {
                                            _15227 = -_5380.z;
                                        }
                                        else
                                        {
                                            _15227 = _5380.z;
                                        }
                                        _15241 = _5571 ? 0 : 1;
                                        _15236 = _5554;
                                        _15231 = -_5380.y;
                                        _15226 = _15227;
                                    }
                                    else
                                    {
                                        bool _5591 = _5556 >= _5554;
                                        bool _5599;
                                        if (_5591)
                                        {
                                            _5599 = _5556 >= _5552.z;
                                        }
                                        else
                                        {
                                            _5599 = _5591;
                                        }
                                        float _15228;
                                        float _15233;
                                        float _15238;
                                        int _15243;
                                        if (_5599)
                                        {
                                            bool _5605 = _5380.y > 0.0;
                                            float _15234;
                                            if (_5605)
                                            {
                                                _15234 = _5380.z;
                                            }
                                            else
                                            {
                                                _15234 = -_5380.z;
                                            }
                                            _15243 = _5605 ? 2 : 3;
                                            _15238 = _5556;
                                            _15233 = _15234;
                                            _15228 = _5380.x;
                                        }
                                        else
                                        {
                                            bool _5623 = _5380.z > 0.0;
                                            float _15230;
                                            if (_5623)
                                            {
                                                _15230 = _5380.x;
                                            }
                                            else
                                            {
                                                _15230 = -_5380.x;
                                            }
                                            _15243 = _5623 ? 4 : 5;
                                            _15238 = _5552.z;
                                            _15233 = -_5380.y;
                                            _15228 = _15230;
                                        }
                                        _15241 = _15243;
                                        _15236 = _15238;
                                        _15231 = _15233;
                                        _15226 = _15228;
                                    }
                                    float2 _5648 = (float2(_15226, _15231) / float2(2.0 * _15236)) + float2(0.5);
                                    _5648.y = 1.0 - _5648.y;
                                    float3 _5404 = float3(fast::clamp(_5243 + (_5648 * float2(0.03125)), _5308, _5314), _5293);
                                    float _15246;
                                    do
                                    {
                                        if (_15241 == 0)
                                        {
                                            _15246 = _2055.sample_compare(_2055Smplr, _5404.xy, _5293);
                                            break;
                                        }
                                        else
                                        {
                                            if (_15241 == 1)
                                            {
                                                _15246 = _2066.sample_compare(_2066Smplr, _5404.xy, _5293);
                                                break;
                                            }
                                            else
                                            {
                                                if (_15241 == 2)
                                                {
                                                    _15246 = _2077.sample_compare(_2077Smplr, _5404.xy, _5293);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_15241 == 3)
                                                    {
                                                        _15246 = _2088.sample_compare(_2088Smplr, _5404.xy, _5293);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_15241 == 4)
                                                        {
                                                            _15246 = _2099.sample_compare(_2099Smplr, _5404.xy, _5293);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            _15246 = _2106.sample_compare(_2106Smplr, _5404.xy, _5293);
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
                                    _5408 = _15225 + _15246;
                                }
                                _15263 = _15225 / float(_5334);
                                break;
                            } while(false);
                            if (_15263 <= 0.0)
                            {
                                _15358 = _15006;
                                _15357 = _15003;
                                break;
                            }
                            _15358 = _15006 + ((_5173 * _15205) * _15263);
                            _15357 = _15003 + (((_5173 * _15263) * _14980.xyz) * powr(fast::max(0.0, dot(fast::normalize(_5073 + _3130), _14981)), _14980.w));
                            break;
                        } while(false);
                        _15640 = _15358;
                        _15639 = _15357;
                    }
                    else
                    {
                        _15640 = _15006;
                        _15639 = _15003;
                    }
                }
                float3 _15057;
                do
                {
                    float4 _5824 = _1393.sample(_1393Smplr, _3125._m7);
                    float3 _5832 = ((_5824.xyz * 2.0) - float3(1.0)) * _317._m15;
                    float _5750 = length(_5832);
                    if (_5750 == 0.0)
                    {
                        _15057 = _15006;
                        break;
                    }
                    float _5776 = _5750 * ((dot(_3125._m3, fast::normalize(float3x3(_317._m2[0].xyz, _317._m2[1].xyz, _317._m2[2].xyz) * _5832)) < (-0.25)) ? 0.25 : 1.0);
                    if (_5776 == 0.0)
                    {
                        _15057 = _15006;
                        break;
                    }
                    float3 _5792 = (_3125._m0 * 0.0500000007450580596923828125) + float3(float(_317._m11) * 0.0005000000237487256526947021484375);
                    float3 _5847 = floor(_5792);
                    float3 _5850 = _5792 - _5847;
                    float3 _5858 = (_5850 * _5850) * (float3(3.0) - (_5850 * 2.0));
                    float3 _5932 = fract(_5847 * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _5941 = _5932 + float3(dot(_5932, _5932.yxz + float3(19.1900005340576171875)));
                    float _5943 = _5941.x;
                    float _5945 = _5941.y;
                    float _5948 = _5941.z;
                    float3 _5975 = fract((_5847 + float3(1.0, 0.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _5984 = _5975 + float3(dot(_5975, _5975.yxz + float3(19.1900005340576171875)));
                    float _5986 = _5984.x;
                    float _5988 = _5984.y;
                    float _5991 = _5984.z;
                    float _5872 = _5858.x;
                    float3 _6018 = fract((_5847 + float3(0.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6027 = _6018 + float3(dot(_6018, _6018.yxz + float3(19.1900005340576171875)));
                    float _6029 = _6027.x;
                    float _6031 = _6027.y;
                    float _6034 = _6027.z;
                    float3 _6061 = fract((_5847 + float3(1.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6070 = _6061 + float3(dot(_6061, _6061.yxz + float3(19.1900005340576171875)));
                    float _6072 = _6070.x;
                    float _6074 = _6070.y;
                    float _6077 = _6070.z;
                    float _5890 = _5858.z;
                    float3 _6104 = fract((_5847 + float3(0.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6113 = _6104 + float3(dot(_6104, _6104.yxz + float3(19.1900005340576171875)));
                    float _6115 = _6113.x;
                    float _6117 = _6113.y;
                    float _6120 = _6113.z;
                    float3 _6147 = fract((_5847 + float3(1.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6156 = _6147 + float3(dot(_6147, _6147.yxz + float3(19.1900005340576171875)));
                    float _6158 = _6156.x;
                    float _6160 = _6156.y;
                    float _6163 = _6156.z;
                    float3 _6190 = fract((_5847 + float3(0.0, 1.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6199 = _6190 + float3(dot(_6190, _6190.yxz + float3(19.1900005340576171875)));
                    float _6201 = _6199.x;
                    float _6203 = _6199.y;
                    float _6206 = _6199.z;
                    float3 _6233 = fract((_5847 + float3(1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6242 = _6233 + float3(dot(_6233, _6233.yxz + float3(19.1900005340576171875)));
                    float _6244 = _6242.x;
                    float _6246 = _6242.y;
                    float _6249 = _6242.z;
                    float _5927 = mix(mix(mix(dot(_5850, float3(-1.0) + (fract(float3((_5943 + _5945) * _5948, (_5943 + _5948) * _5945, (_5945 + _5948) * _5943)) * 2.0)), dot(_5850 - float3(1.0, 0.0, 0.0), float3(-1.0) + (fract(float3((_5986 + _5988) * _5991, (_5986 + _5991) * _5988, (_5988 + _5991) * _5986)) * 2.0)), _5872), mix(dot(_5850 - float3(0.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_6029 + _6031) * _6034, (_6029 + _6034) * _6031, (_6031 + _6034) * _6029)) * 2.0)), dot(_5850 - float3(1.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_6072 + _6074) * _6077, (_6072 + _6077) * _6074, (_6074 + _6077) * _6072)) * 2.0)), _5872), _5890), mix(mix(dot(_5850 - float3(0.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_6115 + _6117) * _6120, (_6115 + _6120) * _6117, (_6117 + _6120) * _6115)) * 2.0)), dot(_5850 - float3(1.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_6158 + _6160) * _6163, (_6158 + _6163) * _6160, (_6160 + _6163) * _6158)) * 2.0)), _5872), mix(dot(_5850 - float3(0.0, 1.0, 1.0), float3(-1.0) + (fract(float3((_6201 + _6203) * _6206, (_6201 + _6206) * _6203, (_6203 + _6206) * _6201)) * 2.0)), dot(_5850 - float3(1.0), float3(-1.0) + (fract(float3((_6244 + _6246) * _6249, (_6244 + _6249) * _6246, (_6246 + _6249) * _6244)) * 2.0)), _5872), _5890), _5858.y);
                    _15057 = _15006 + fast::max(float3(0.0), ((_4156 + _15006) * _5776) * fast::clamp(powr(1.019999980926513671875 - abs(_5927), 5.0), 0.0, 1.0));
                    break;
                } while(false);
                float3 _3734 = float3(_3700);
                _15063 = mix(_4156, _3125._m9, _3734);
                _15062 = mix(_15057, _3125._m10, _3734);
                _15061 = _15003 * (1.0 - _3700);
            }
            else
            {
                _15063 = _3125._m9;
                _15062 = _3125._m10;
                _15061 = float3(0.0);
            }
            bool _6294 = (_991._m7 & 112) != int(0u);
            bool _6298 = (_991._m7 & 8) != int(0u);
            bool _6301 = _991._m14 != 0;
            float3 _15076;
            float3 _15077;
            _15077 = _15062;
            _15076 = _15061;
            float3 _15653;
            float3 _15654;
            float _15708;
            float _15119;
            for (int _15075 = 0; _15075 < _317._m27; _15119 = _15708, _15077 = _15654, _15076 = _15653, _15075++)
            {
                float3 _6321 = fast::normalize(_317._m2 * float4(_317._m29[_15075]._m0.xyz, 0.0)).xyz;
                float _6325 = dot(_6321, _14981);
                float _15087;
                if ((_6294 || _6298) || _6301)
                {
                    _15087 = abs(_6325);
                }
                else
                {
                    _15087 = fast::max(0.0, _6325);
                }
                if (_15087 <= 0.0)
                {
                    _15708 = _15119;
                    _15654 = _15077;
                    _15653 = _15076;
                    continue;
                }
                float _15134;
                if (_317._m29[_15075]._m5 > 0.0)
                {
                    float _6440 = mix(1.0, _1586.sample(_1586Smplr, (((_3125._m0.xy + (_317._m41.xy * (_317._m41.z - _3125._m0.z))) - _317._m40.xy) * _317._m40.zw), level(0.0)).x, _317._m29[_15075]._m5 * fast::clamp(1.0 - ((_3125._m0.z - _317._m41.z) * _317._m41.w), 0.0, 1.0));
                    if (_6440 <= 0.0)
                    {
                        _15708 = _15119;
                        _15654 = _15077;
                        _15653 = _15076;
                        continue;
                    }
                    _15134 = _6440;
                }
                else
                {
                    _15134 = 1.0;
                }
                float3 _6361 = fast::normalize(_3125._m1);
                float _15114;
                do
                {
                    if (_317._m29[_15075]._m3 == 0)
                    {
                        _15114 = 1.0;
                        break;
                    }
                    float2 _6492 = float2(1.0) / float2(int3(_1701.get_width(), _1701.get_height(), _1701.get_array_size()).xy);
                    bool _15106;
                    float _15115;
                    int _15090 = 0;
                    for (;;)
                    {
                        if (_15090 < _317._m29[_15075]._m3)
                        {
                            int _6575 = _15090 / 4;
                            int _6577 = spvSMod(_15090, 4);
                            float4 _6593 = _317._m29[_15075]._m7[_15090] * float4(_3125._m0 + (_6361 * _317._m29[_15075]._m2[_6575][_6577]), 1.0);
                            float _6596 = _6593.x * 0.5;
                            float _6597 = _6596 + 0.5;
                            float _6600 = _6593.y * 0.5;
                            float _6601 = 0.5 - _6600;
                            float _6603 = _6593.z;
                            float3 _6604 = float3(_6597, _6601, _6603);
                            float _6620 = _6492.x * 2.0;
                            float _6621 = fast::min(fast::min(_6597, _6601), fast::min(0.5 - _6596, _6600 + 0.5)) - _6620;
                            if ((isunordered(_6621, 0.0) || _6621 < 0.0))
                            {
                                _15090++;
                                continue;
                            }
                            float _6669 = float(_317._m29[_15075]._m4 + _15090);
                            int _15091;
                            float _15092;
                            _15092 = 0.0;
                            _15091 = -1;
                            float _15113;
                            for (; _15091 <= 1; _15092 = _15113, _15091++)
                            {
                                _15113 = _15092;
                                for (int _15111 = -1; _15111 <= 1; )
                                {
                                    float4 _6696 = float4(_6604.xy + (float2(float(_15091), float(_15111)) * _6492), _6669, _6603);
                                    _15113 += _1701.sample_compare(_1701Smplr, _6696.xy, uint(rint(_6696.z)), _6603);
                                    _15111++;
                                    continue;
                                }
                            }
                            float _6710 = _15092 * 0.111111111938953399658203125;
                            int _6641 = _15090 + 1;
                            bool _6647 = _317._m29[_15075]._m6 > 0.0;
                            float _15093;
                            if ((_6641 == _317._m29[_15075]._m3) && _6647)
                            {
                                _15093 = mix(1.0, _6710, fast::clamp(_6621 / _317._m29[_15075]._m6, 0.0, 1.0));
                            }
                            else
                            {
                                _15093 = _6710;
                            }
                            float _6517 = _6621 * 10.0;
                            bool _6519 = _6517 < 1.0;
                            bool _6526;
                            if (_6519)
                            {
                                _6526 = _6641 < _317._m29[_15075]._m3;
                            }
                            else
                            {
                                _6526 = _6519;
                            }
                            float _15103;
                            if (_6526)
                            {
                                float4 _6735 = _317._m29[_15075]._m7[_6641] * float4(_3125._m0 + (_6361 * _317._m29[_15075]._m2[_6641 / 4][spvSMod(_6641, 4)]), 1.0);
                                float _6738 = _6735.x * 0.5;
                                float _6739 = _6738 + 0.5;
                                float _6742 = _6735.y * 0.5;
                                float _6743 = 0.5 - _6742;
                                float _6745 = _6735.z;
                                float3 _6746 = float3(_6739, _6743, _6745);
                                float _6763 = fast::min(fast::min(_6739, _6743), fast::min(0.5 - _6738, _6742 + 0.5)) - _6620;
                                float _15104;
                                if (_6763 >= 0.0)
                                {
                                    float _6811 = float(_317._m29[_15075]._m4 + _6641);
                                    int _15098;
                                    float _15099;
                                    _15099 = 0.0;
                                    _15098 = -1;
                                    float _15110;
                                    for (; _15098 <= 1; _15099 = _15110, _15098++)
                                    {
                                        _15110 = _15099;
                                        for (int _15108 = -1; _15108 <= 1; )
                                        {
                                            float4 _6838 = float4(_6746.xy + (float2(float(_15098), float(_15108)) * _6492), _6811, _6745);
                                            _15110 += _1701.sample_compare(_1701Smplr, _6838.xy, uint(rint(_6838.z)), _6745);
                                            _15108++;
                                            continue;
                                        }
                                    }
                                    float _6852 = _15099 * 0.111111111938953399658203125;
                                    float _15100;
                                    if (((_15090 + 2) == _317._m29[_15075]._m3) && _6647)
                                    {
                                        _15100 = mix(1.0, _6852, fast::clamp(_6763 / _317._m29[_15075]._m6, 0.0, 1.0));
                                    }
                                    else
                                    {
                                        _15100 = _6852;
                                    }
                                    _15104 = mix(_15100, _15093, _6517);
                                }
                                else
                                {
                                    float _15105;
                                    if (_6647)
                                    {
                                        _15105 = mix(1.0, _15093, _6517);
                                    }
                                    else
                                    {
                                        _15105 = _15093;
                                    }
                                    _15104 = _15105;
                                }
                                _15103 = _15104;
                            }
                            else
                            {
                                _15103 = _15093;
                            }
                            _15115 = _15103;
                            _15106 = true;
                            break;
                        }
                        else
                        {
                            _15115 = _15119;
                            _15106 = false;
                            break;
                        }
                    }
                    if (_15106)
                    {
                        _15114 = _15115;
                        break;
                    }
                    _15114 = 1.0;
                    break;
                } while(false);
                float _6367 = _15134 * _15114;
                if (_6367 <= 0.0)
                {
                    _15708 = _15114;
                    _15654 = _15077;
                    _15653 = _15076;
                    continue;
                }
                float3 _6872 = (_317._m29[_15075]._m1.xyz * _317._m29[_15075]._m1.w) * _317._m13;
                float3 _6885 = powr(fast::max(mix(float3(dot(_6872, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _6872, float3(_317._m14)), float3(0.0)), float3(2.2000000476837158203125));
                _15708 = _15114;
                _15654 = _15077 + ((_6885 * _15087) * _6367);
                _15653 = _15076 + (((_6885 * _6367) * _14980.xyz) * powr(fast::max(0.0, dot(fast::normalize(_6321 + _3130), _14981)), _14980.w));
            }
            float4 _3265 = out.m_3119;
            float3 _6933 = powr(fast::max((powr(fast::max(_3265.xyz, float3(0.0)), float3(2.2000000476837158203125)) * ((_15063 * (1.0 - (in.m_3067 * _317._m16))) + _15077)) + _15076, float3(0.0)), float3(0.4545454680919647216796875));
            out.m_3119.x = _6933.x;
            out.m_3119.y = _6933.y;
            out.m_3119.z = _6933.z;
            float4 _3278 = out.m_3119;
            float _6941 = _317._m6.w * _317._m34;
            float3 _7015 = transpose(float3x3(_317._m2[0].xyz, _317._m2[1].xyz, _317._m2[2].xyz)) * _317._m2[3].xyz;
            float3 _7016 = -_7015;
            float _6968 = _7016.z;
            float _6972 = fast::min(_6968, _3125._m0.z);
            float _6976 = fast::max(_6968, _3125._m0.z);
            float _6979 = _6976 - _6972;
            float _15078;
            if (_6979 > 1.0)
            {
                _15078 = ((fast::min(_6976, _317._m35) - fast::min(_6972, _317._m35)) + (_317._m37 * (exp((-fast::max(fast::max(_6972, _317._m35) - _317._m35, 0.0)) / _317._m37) - exp((-fast::max(fast::max(_6976, _317._m35) - _317._m35, 0.0)) / _317._m37)))) / _6979;
            }
            else
            {
                _15078 = exp((-fast::max((0.5 * (_6972 + _6976)) - _317._m35, 0.0)) / _317._m37);
            }
            float3 _3291 = mix(_3278.xyz, _317._m6.xyz, float3(_6941 * smoothstep(_317._m7.x, fast::max(_317._m7.y, _317._m7.x + 1.0), _3135 * mix(_15078, 1.0, _317._m36))));
            out.m_3119.x = _3291.x;
            out.m_3119.y = _3291.y;
            out.m_3119.z = _3291.z;
            float _15083;
            do
            {
                if (_317._m6.w <= 0.0)
                {
                    _15083 = 0.0;
                    break;
                }
                float _15079;
                do
                {
                    if (_317._m28.y <= 0.0)
                    {
                        _15079 = 0.0;
                        break;
                    }
                    _15079 = smoothstep(_317._m28.x, fast::max(_317._m28.y, _317._m28.x + 1.0), distance(_7016, _3125._m0));
                    break;
                } while(false);
                float _15082;
                do
                {
                    if (_317._m7.w <= 0.0)
                    {
                        _15082 = 0.0;
                        break;
                    }
                    float _15081;
                    _15081 = 0.0;
                    for (int _15080 = 0; _15080 < 16; )
                    {
                        float2 _7183 = mix(_7016.xy, _3125._m0.xy, float2((float(_15080) + 0.5) * 0.0625));
                        float2 _7194 = fast::min(_7183 - _317._m8.xy, _317._m8.zw - _7183);
                        _15081 += (1.0 - smoothstep(0.0, _317._m7.w, fast::min(_7194.x, _7194.y)));
                        _15080++;
                        continue;
                    }
                    _15082 = 1.0 - exp(-(((_15081 * 0.375) * distance(_7016.xy, _3125._m0.xy)) / _317._m7.w));
                    break;
                } while(false);
                _15083 = _317._m6.w * fast::max(_15079, _15082);
                break;
            } while(false);
            if (_15083 > 0.0)
            {
                float4 _3307 = out.m_3119;
                float3 _7234 = fast::normalize(_3125._m0 + _7015);
                float4 _7268 = _890.sample(_890Smplr, float3(-_7234.x, _7234.yz));
                float _7291 = fast::max(dot(_7234, _317._m31.xyz), 0.0);
                float _7295 = 1.0 - abs(_7234.z);
                float _15085;
                do
                {
                    if (_317._m7.z <= 0.0)
                    {
                        _15085 = 0.0;
                        break;
                    }
                    float3 _7350 = fast::normalize(_7234);
                    float _7352 = _7350.z;
                    float _15084;
                    if (_7352 > 0.0)
                    {
                        _15084 = fast::clamp((fast::max(_317._m35 - _6968, 0.0) + (_317._m37 * exp((-fast::max(fast::max(_6968, _317._m35) - _317._m35, 0.0)) / _317._m37))) / (_7352 * _317._m7.y), 0.0, 1.0);
                    }
                    else
                    {
                        _15084 = 1.0;
                    }
                    _15085 = (_6941 * (1.0 - smoothstep(0.0, _317._m7.z, _7352))) * mix(_15084, 1.0, _317._m36);
                    break;
                } while(false);
                float3 _3315 = mix(_3307.xyz, mix((_7268.xyz * _317._m30.xyz) + (_317._m33.xyz * ((((((_7291 * _7291) * _7291) * _7291) * _7295) * _7295) + (0.5 * powr(_7291, 64.0)))), _317._m6.xyz, float3(fast::max(_15085, _317._m6.w * _317._m30.w))), float3(_15083));
                out.m_3119.x = _3315.x;
                out.m_3119.y = _3315.y;
                out.m_3119.z = _3315.z;
            }
        }
        else
        {
            float4 _14176;
            if ((_991._m14 & 33554432) == 33554432)
            {
                float3 _7482 = transpose(float3x3(_317._m2[0].xyz, _317._m2[1].xyz, _317._m2[2].xyz)) * _317._m2[3].xyz;
                float3 _7483 = -_7482;
                float3 _7438 = fast::normalize(_3125._m0 + _7482);
                float3 _7443 = faceforward(fast::normalize(_3125._m1), _7438, _3125._m1);
                float _7448 = fast::clamp(1.0 + dot(_7443, _7438), 0.0, 1.0);
                float3 _7451 = reflect(_7438, _7443);
                float4 _7499 = _890.sample(_890Smplr, float3(-_7451.x, _7451.yz));
                float _7522 = fast::max(dot(_7451, _317._m31.xyz), 0.0);
                float _7526 = 1.0 - abs(_7451.z);
                float _14175;
                do
                {
                    if (_317._m7.z <= 0.0)
                    {
                        _14175 = 0.0;
                        break;
                    }
                    float3 _7581 = fast::normalize(_7451);
                    float _7583 = _7581.z;
                    float _14174;
                    if (_7583 > 0.0)
                    {
                        float _7587 = _7483.z;
                        _14174 = fast::clamp((fast::max(_317._m35 - _7587, 0.0) + (_317._m37 * exp((-fast::max(fast::max(_7587, _317._m35) - _317._m35, 0.0)) / _317._m37))) / (_7583 * _317._m7.y), 0.0, 1.0);
                    }
                    else
                    {
                        _14174 = 1.0;
                    }
                    _14175 = ((_317._m6.w * _317._m34) * (1.0 - smoothstep(0.0, _317._m7.z, _7583))) * mix(_14174, 1.0, _317._m36);
                    break;
                } while(false);
                float3 _7510 = mix((_7499.xyz * _317._m30.xyz) + (_317._m33.xyz * ((((((_7522 * _7522) * _7522) * _7522) * _7526) * _7526) + (0.5 * powr(_7522, 64.0)))), _317._m6.xyz, float3(fast::max(_14175, _317._m6.w * _317._m30.w)));
                _14176 = float4(_7510, mix(0.07999999821186065673828125, 1.0, (((_7448 * _7448) * _7448) * _7448) * _7448)) * _3125._m8;
            }
            else
            {
                float4 _14173;
                do
                {
                    if ((_991._m14 & 2048) == 2048)
                    {
                        _14173 = mix(_1106.sample(_1106Smplr, _3125._m6), _1110.sample(_1110Smplr, _3125._m6), float4(_991._m21));
                        break;
                    }
                    _14173 = _1106.sample(_1106Smplr, _3125._m6);
                    break;
                } while(false);
                _14176 = _14173 * _3125._m8;
            }
            float4 _14179;
            if (_317._m26 == 2)
            {
                float3 _14177;
                do
                {
                    int3 _7745 = clamp(int3(floor(((_3125._m0 - _317._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_317._m5._m3.xyz) - int3(1));
                    int _7772 = (((((_7745.z * int(_317._m5._m3.y)) + _7745.y) * int(_317._m5._m3.x)) + _7745.x) * 2) + 1;
                    if (_1319._m0[_7772] < 3)
                    {
                        _14177 = float3(0.0, 0.20000000298023223876953125, 1.0);
                        break;
                    }
                    else
                    {
                        if (_1319._m0[_7772] < 6)
                        {
                            _14177 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                            break;
                        }
                        else
                        {
                            if (_1319._m0[_7772] < 9)
                            {
                                _14177 = float3(1.0, 0.60000002384185791015625, 0.0);
                                break;
                            }
                        }
                    }
                    _14177 = float3(1.0, 0.100000001490116119384765625, 0.0);
                    break;
                } while(false);
                float3 _7694 = _14177 * (0.5 + dot(_14176.xyz, float3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625)));
                float4 _13891 = _14176;
                _13891.x = _7694.x;
                _13891.y = _7694.y;
                _13891.z = _7694.z;
                _14179 = _13891;
            }
            else
            {
                _14179 = _14176;
            }
            out.m_3119 = _14179;
            if ((_991._m14 & 65536) == 65536)
            {
                float _7808 = fast::clamp((_3135 - _317._m17) * 0.0078125, 0.0, 1.0);
                bool _7813 = _7808 < 1.0;
                float4 _14313;
                float3 _14314;
                if ((_317._m27 > 0) || _7813)
                {
                    float4 _14307;
                    float3 _14308;
                    if ((_991._m14 & 131072) == 131072)
                    {
                        _14308 = fast::normalize(_3125._m3);
                        _14307 = float4(_14179.xyz, powr(1.0 + _991._m11, 4.0));
                    }
                    else
                    {
                        float3 _7945 = float3(_3125._m6, 1.0);
                        float3 _7956 = float3(_991._m9, _991._m9, 1.0);
                        float3 _7980 = float3(_3125._m6, 2.0);
                        float4 _7981 = _967.sample(_967Smplr, _7980.xy, uint(rint(_7980.z)));
                        float2 _8013;
                        _8013.x = _967.calculate_clamped_lod(_967Smplr, _3125._m6);
                        _8013.y = _967.calculate_unclamped_lod(_967Smplr, _3125._m6);
                        float _8035 = powr(1.0 + (_991._m11 * _7981.w), 4.0);
                        _14308 = fast::normalize(float3x3(_3125._m4, _3125._m5, _3125._m3) * (((_967.sample(_967Smplr, _7945.xy, uint(rint(_7945.z))).xyz * 2.0) - float3(1.0)) * _7956));
                        _14307 = float4(_7981.xyz * _991._m10, _8035 * fast::min(1.0 / (1.0 + (_8035 * ((1.0 / fast::clamp(length(((_967.sample(_967Smplr, _7945.xy, uint(rint(_7945.z)), level(0.0)).xyz * 2.0) - float3(1.0)) * _7956), 0.0, 1.0)) - 1.0))), 1.0 / (1.0 + (_8035 * ((1.0 / fast::clamp(length(((_967.sample(_967Smplr, _7945.xy, uint(rint(_7945.z)), level(fast::max(1.0, _8013.x))).xyz * 2.0) - float3(1.0)) * _7956), 0.0, 1.0)) - 1.0)))));
                    }
                    float3 _8087 = powr(fast::max(_14307.xyz, float3(0.0)), float3(2.2000000476837158203125));
                    float4 _13906 = _14307;
                    _13906.x = _8087.x;
                    _13906.y = _8087.y;
                    _13906.z = _8087.z;
                    _14314 = _14308;
                    _14313 = _13906;
                }
                else
                {
                    _14314 = _14203;
                    _14313 = _14228;
                }
                float3 _14394;
                float3 _14395;
                float3 _14396;
                if (_7813)
                {
                    float _8095 = fract(sin(dot(_3125._m0, float3(12.98980045318603515625, 78.233001708984375, 45.16400146484375))) * 43758.546875) * 6.28318500518798828125;
                    float _7828 = sin(_8095);
                    float _7830 = cos(_8095);
                    float3 _8210 = fast::normalize(_3125._m1);
                    float _8231 = 0.5 * _8210.z;
                    float4 _8269 = _1408.sample(_1408Smplr, _3125._m7);
                    float4 _8276 = _1408.sample(_1408Smplr, _3125._m7);
                    float _8241 = fast::max(0.25, _8269.y) * (1.0 - (_8276.x * _317._m16));
                    float3 _14325;
                    _14325 = float3(0.0);
                    for (int _14324 = 0; _14324 < _317._m27; )
                    {
                        float3 _8329 = (_317._m29[_14324]._m1.xyz * _317._m29[_14324]._m1.w) * _317._m13;
                        _14325 += (powr(fast::max(mix(float3(dot(_8329, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _8329, float3(_317._m14)), float3(0.0)), float3(2.2000000476837158203125)) * fast::max(_317._m29[_14324]._m0.z, 0.0));
                        _14324++;
                        continue;
                    }
                    float3 _8264 = (powr(fast::max((powr(float3(2.0) + _890.sample(_890Smplr, _8210, level(6.0)).xyz, float3(2.0)) * float3(_317._m12)) * _8241, float3(0.0)), float3(2.2000000476837158203125)) * mix(0.5, 1.0, 0.5 + _8231)) + (((_14325 * float3(0.1500000059604644775390625, 0.1599999964237213134765625, 0.0900000035762786865234375)) * powr(fast::max(float3(_8241), float3(0.0)), float3(2.2000000476837158203125))) * (0.5 - _8231));
                    float3 _14337;
                    float3 _14340;
                    if (_317._m23 == 0)
                    {
                        int3 _8370 = clamp(int3(floor(((_3125._m0 - _317._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_317._m5._m3.xyz) - int3(1));
                        int _8391 = ((((_8370.z * int(_317._m5._m3.y)) + _8370.y) * int(_317._m5._m3.x)) + _8370.x) * 2;
                        int _8397 = _8391 + 1;
                        float3 _14338;
                        float3 _14341;
                        _14341 = float3(0.0);
                        _14338 = float3(0.0);
                        float3 _14892;
                        float3 _14893;
                        for (int _14326 = 0; _14326 < _1319._m0[_8397]; _14341 = _14893, _14338 = _14892, _14326++)
                        {
                            int _8140 = _1319._m0[_8391] + _14326;
                            do
                            {
                                float3 _8434 = _2707._m1[_1336._m0[_8140]]._m0.xyz - _3125._m0;
                                float _8443 = fast::clamp(1.0 - (length(_8434) / _2707._m1[_1336._m0[_8140]]._m0.w), 0.0, 1.0);
                                if (_8443 <= 0.0)
                                {
                                    _14893 = _14341;
                                    _14892 = _14338;
                                    break;
                                }
                                float3 _8457 = fast::normalize(_317._m2 * float4(_8434, 0.0)).xyz;
                                float _8472 = dot(_8457, _14314);
                                float _14740;
                                if ((((_991._m7 & 112) != int(0u)) || ((_991._m7 & 8) != int(0u))) || (_991._m14 != 0))
                                {
                                    _14740 = abs(_8472);
                                }
                                else
                                {
                                    _14740 = fast::max(0.0, _8472);
                                }
                                if ((_8443 * _14740) <= 0.0)
                                {
                                    _14893 = _14341;
                                    _14892 = _14338;
                                    break;
                                }
                                float3 _8544 = (_2707._m1[_1336._m0[_8140]]._m1.xyz * _2707._m1[_1336._m0[_8140]]._m1.w) * _317._m13;
                                float3 _8557 = powr(fast::max(mix(float3(dot(_8544, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _8544, float3(_317._m14)) * _8443, float3(0.0)), float3(2.2000000476837158203125));
                                float _14798;
                                do
                                {
                                    if (_2707._m1[_1336._m0[_8140]]._m2.x < 0.0)
                                    {
                                        _14798 = 1.0;
                                        break;
                                    }
                                    float2 _8620 = float2(int2(_2055.get_width(), _2055.get_height()));
                                    float2 _8627 = _2707._m1[_1336._m0[_8140]]._m2 / _8620;
                                    float3 _8637 = _3125._m0 - _2707._m1[_1336._m0[_8140]]._m0.xyz;
                                    float _8649 = ((_2707._m1[_1336._m0[_8140]]._m0.w * 3.0) * (length(_8637) / _2707._m1[_1336._m0[_8140]]._m0.w)) * 0.004999999888241291046142578125;
                                    float3 _8671 = (_3125._m0 + ((_3125._m1 * _8649) * (1.0 - fast::max(dot(_3125._m1, fast::normalize(-_8637)), 0.0)))) - _2707._m1[_1336._m0[_8140]]._m0.xyz;
                                    float _8677 = length(_8671) / _2707._m1[_1336._m0[_8140]]._m0.w;
                                    float3 _8808 = abs(_8671);
                                    float _8810 = _8808.x;
                                    float _8812 = _8808.y;
                                    bool _8813 = _8810 >= _8812;
                                    bool _8821;
                                    if (_8813)
                                    {
                                        _8821 = _8810 >= _8808.z;
                                    }
                                    else
                                    {
                                        _8821 = _8813;
                                    }
                                    int _14743;
                                    if (_8821)
                                    {
                                        _14743 = (_8671.x > 0.0) ? 0 : 1;
                                    }
                                    else
                                    {
                                        bool _8847 = _8812 >= _8810;
                                        bool _8855;
                                        if (_8847)
                                        {
                                            _8855 = _8812 >= _8808.z;
                                        }
                                        else
                                        {
                                            _8855 = _8847;
                                        }
                                        int _14745;
                                        if (_8855)
                                        {
                                            _14745 = (_8671.y > 0.0) ? 2 : 3;
                                        }
                                        else
                                        {
                                            _14745 = (_8671.z > 0.0) ? 4 : 5;
                                        }
                                        _14743 = _14745;
                                    }
                                    float3 _14748;
                                    float3 _14753;
                                    if (_14743 == 0)
                                    {
                                        _14753 = float3(0.0, -1.0, 0.0);
                                        _14748 = float3(0.0, 0.0, -1.0);
                                    }
                                    else
                                    {
                                        float3 _14749;
                                        float3 _14754;
                                        if (_14743 == 1)
                                        {
                                            _14754 = float3(0.0, -1.0, 0.0);
                                            _14749 = float3(0.0, 0.0, 1.0);
                                        }
                                        else
                                        {
                                            float3 _14750;
                                            float3 _14755;
                                            if (_14743 == 2)
                                            {
                                                _14755 = float3(0.0, 0.0, 1.0);
                                                _14750 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                bool _8919 = _14743 == 3;
                                                float3 _14751;
                                                if (_8919)
                                                {
                                                    _14751 = float3(1.0, 0.0, 0.0);
                                                }
                                                else
                                                {
                                                    _14751 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_14743 == 4));
                                                }
                                                _14755 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_8919));
                                                _14750 = _14751;
                                            }
                                            _14754 = _14755;
                                            _14749 = _14750;
                                        }
                                        _14753 = _14754;
                                        _14748 = _14749;
                                    }
                                    float2 _8689 = float2(0.5) / _8620;
                                    float2 _8692 = _8627 + _8689;
                                    float2 _8698 = (_8627 + float2(0.03125)) - _8689;
                                    float _8705 = _8443 * fast::clamp(1.0 - (_3135 * 0.00048828125), 0.0, 1.0);
                                    int _14758;
                                    if (_8705 > 0.300000011920928955078125)
                                    {
                                        _14758 = 1;
                                    }
                                    else
                                    {
                                        _14758 = (_8705 > 0.100000001490116119384765625) ? 2 : 4;
                                    }
                                    int _8718 = max(1, (_317._m18 / _14758));
                                    float _14760;
                                    _14760 = 0.0;
                                    float _8792;
                                    for (int _14759 = 0; _14759 < _8718; _14760 = _8792, _14759++)
                                    {
                                        float3 _8764 = _8671 + (((_14748 * ((_7830 * _2322[_14759].x) - (_7828 * _2322[_14759].y))) - (_14753 * ((_7828 * _2322[_14759].x) + (_7830 * _2322[_14759].y)))) * _8649);
                                        float3 _8936 = abs(_8764);
                                        float _8938 = _8936.x;
                                        float _8940 = _8936.y;
                                        bool _8941 = _8938 >= _8940;
                                        bool _8949;
                                        if (_8941)
                                        {
                                            _8949 = _8938 >= _8936.z;
                                        }
                                        else
                                        {
                                            _8949 = _8941;
                                        }
                                        float _14761;
                                        float _14766;
                                        float _14771;
                                        int _14776;
                                        if (_8949)
                                        {
                                            bool _8955 = _8764.x > 0.0;
                                            float _14762;
                                            if (_8955)
                                            {
                                                _14762 = -_8764.z;
                                            }
                                            else
                                            {
                                                _14762 = _8764.z;
                                            }
                                            _14776 = _8955 ? 0 : 1;
                                            _14771 = _8938;
                                            _14766 = -_8764.y;
                                            _14761 = _14762;
                                        }
                                        else
                                        {
                                            bool _8975 = _8940 >= _8938;
                                            bool _8983;
                                            if (_8975)
                                            {
                                                _8983 = _8940 >= _8936.z;
                                            }
                                            else
                                            {
                                                _8983 = _8975;
                                            }
                                            float _14763;
                                            float _14768;
                                            float _14773;
                                            int _14778;
                                            if (_8983)
                                            {
                                                bool _8989 = _8764.y > 0.0;
                                                float _14769;
                                                if (_8989)
                                                {
                                                    _14769 = _8764.z;
                                                }
                                                else
                                                {
                                                    _14769 = -_8764.z;
                                                }
                                                _14778 = _8989 ? 2 : 3;
                                                _14773 = _8940;
                                                _14768 = _14769;
                                                _14763 = _8764.x;
                                            }
                                            else
                                            {
                                                bool _9007 = _8764.z > 0.0;
                                                float _14765;
                                                if (_9007)
                                                {
                                                    _14765 = _8764.x;
                                                }
                                                else
                                                {
                                                    _14765 = -_8764.x;
                                                }
                                                _14778 = _9007 ? 4 : 5;
                                                _14773 = _8936.z;
                                                _14768 = -_8764.y;
                                                _14763 = _14765;
                                            }
                                            _14776 = _14778;
                                            _14771 = _14773;
                                            _14766 = _14768;
                                            _14761 = _14763;
                                        }
                                        float2 _9032 = (float2(_14761, _14766) / float2(2.0 * _14771)) + float2(0.5);
                                        _9032.y = 1.0 - _9032.y;
                                        float3 _8788 = float3(fast::clamp(_8627 + (_9032 * float2(0.03125)), _8692, _8698), _8677);
                                        float _14781;
                                        do
                                        {
                                            if (_14776 == 0)
                                            {
                                                _14781 = _2055.sample_compare(_2055Smplr, _8788.xy, _8677);
                                                break;
                                            }
                                            else
                                            {
                                                if (_14776 == 1)
                                                {
                                                    _14781 = _2066.sample_compare(_2066Smplr, _8788.xy, _8677);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_14776 == 2)
                                                    {
                                                        _14781 = _2077.sample_compare(_2077Smplr, _8788.xy, _8677);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_14776 == 3)
                                                        {
                                                            _14781 = _2088.sample_compare(_2088Smplr, _8788.xy, _8677);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            if (_14776 == 4)
                                                            {
                                                                _14781 = _2099.sample_compare(_2099Smplr, _8788.xy, _8677);
                                                                break;
                                                            }
                                                            else
                                                            {
                                                                _14781 = _2106.sample_compare(_2106Smplr, _8788.xy, _8677);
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
                                        _8792 = _14760 + _14781;
                                    }
                                    _14798 = _14760 / float(_8718);
                                    break;
                                } while(false);
                                if (_14798 <= 0.0)
                                {
                                    _14893 = _14341;
                                    _14892 = _14338;
                                    break;
                                }
                                _14893 = _14341 + ((_8557 * _14740) * _14798);
                                _14892 = _14338 + (((_8557 * _14798) * _14313.xyz) * powr(fast::max(0.0, dot(fast::normalize(_8457 + _3130), _14314)), _14313.w));
                                break;
                            } while(false);
                        }
                        _14340 = _14341;
                        _14337 = _14338;
                    }
                    else
                    {
                        _14340 = float3(0.0);
                        _14337 = float3(0.0);
                    }
                    float3 _14336;
                    float3 _14339;
                    _14339 = _14340;
                    _14336 = _14337;
                    spvUnsafeArray<uint4, 4> _8108;
                    float3 _15566;
                    float3 _15567;
                    for (int _14327 = 0; _14327 < _2737._m0; _14339 = _15567, _14336 = _15566, _14327++)
                    {
                        _8108[0] = _2744._m0[0u];
                        _8108[1] = _2744._m0[1u];
                        _8108[2] = _2744._m0[2u];
                        _8108[3] = _2744._m0[3u];
                        if ((_8108[_14327 >> 7][(_14327 >> 5) & 3] & (1u << uint(_14327 & 31))) != 0u)
                        {
                            float3 _14712;
                            float3 _14713;
                            do
                            {
                                float3 _9158 = _2737._m1[_14327]._m0.xyz - _3125._m0;
                                float _9167 = fast::clamp(1.0 - (length(_9158) / _2737._m1[_14327]._m0.w), 0.0, 1.0);
                                if (_9167 <= 0.0)
                                {
                                    _14713 = _14339;
                                    _14712 = _14336;
                                    break;
                                }
                                float3 _9181 = fast::normalize(_317._m2 * float4(_9158, 0.0)).xyz;
                                float _9196 = dot(_9181, _14314);
                                float _14560;
                                if ((((_991._m7 & 112) != int(0u)) || ((_991._m7 & 8) != int(0u))) || (_991._m14 != 0))
                                {
                                    _14560 = abs(_9196);
                                }
                                else
                                {
                                    _14560 = fast::max(0.0, _9196);
                                }
                                if ((_9167 * _14560) <= 0.0)
                                {
                                    _14713 = _14339;
                                    _14712 = _14336;
                                    break;
                                }
                                float3 _9268 = (_2737._m1[_14327]._m1.xyz * _2737._m1[_14327]._m1.w) * _317._m13;
                                float3 _9281 = powr(fast::max(mix(float3(dot(_9268, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _9268, float3(_317._m14)) * _9167, float3(0.0)), float3(2.2000000476837158203125));
                                float _14618;
                                do
                                {
                                    if (_2737._m1[_14327]._m2.x < 0.0)
                                    {
                                        _14618 = 1.0;
                                        break;
                                    }
                                    float2 _9344 = float2(int2(_2055.get_width(), _2055.get_height()));
                                    float2 _9351 = _2737._m1[_14327]._m2 / _9344;
                                    float3 _9361 = _3125._m0 - _2737._m1[_14327]._m0.xyz;
                                    float _9373 = ((_2737._m1[_14327]._m0.w * 3.0) * (length(_9361) / _2737._m1[_14327]._m0.w)) * 0.004999999888241291046142578125;
                                    float3 _9395 = (_3125._m0 + ((_3125._m1 * _9373) * (1.0 - fast::max(dot(_3125._m1, fast::normalize(-_9361)), 0.0)))) - _2737._m1[_14327]._m0.xyz;
                                    float _9401 = length(_9395) / _2737._m1[_14327]._m0.w;
                                    float3 _9532 = abs(_9395);
                                    float _9534 = _9532.x;
                                    float _9536 = _9532.y;
                                    bool _9537 = _9534 >= _9536;
                                    bool _9545;
                                    if (_9537)
                                    {
                                        _9545 = _9534 >= _9532.z;
                                    }
                                    else
                                    {
                                        _9545 = _9537;
                                    }
                                    int _14563;
                                    if (_9545)
                                    {
                                        _14563 = (_9395.x > 0.0) ? 0 : 1;
                                    }
                                    else
                                    {
                                        bool _9571 = _9536 >= _9534;
                                        bool _9579;
                                        if (_9571)
                                        {
                                            _9579 = _9536 >= _9532.z;
                                        }
                                        else
                                        {
                                            _9579 = _9571;
                                        }
                                        int _14565;
                                        if (_9579)
                                        {
                                            _14565 = (_9395.y > 0.0) ? 2 : 3;
                                        }
                                        else
                                        {
                                            _14565 = (_9395.z > 0.0) ? 4 : 5;
                                        }
                                        _14563 = _14565;
                                    }
                                    float3 _14568;
                                    float3 _14573;
                                    if (_14563 == 0)
                                    {
                                        _14573 = float3(0.0, -1.0, 0.0);
                                        _14568 = float3(0.0, 0.0, -1.0);
                                    }
                                    else
                                    {
                                        float3 _14569;
                                        float3 _14574;
                                        if (_14563 == 1)
                                        {
                                            _14574 = float3(0.0, -1.0, 0.0);
                                            _14569 = float3(0.0, 0.0, 1.0);
                                        }
                                        else
                                        {
                                            float3 _14570;
                                            float3 _14575;
                                            if (_14563 == 2)
                                            {
                                                _14575 = float3(0.0, 0.0, 1.0);
                                                _14570 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                bool _9643 = _14563 == 3;
                                                float3 _14571;
                                                if (_9643)
                                                {
                                                    _14571 = float3(1.0, 0.0, 0.0);
                                                }
                                                else
                                                {
                                                    _14571 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_14563 == 4));
                                                }
                                                _14575 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_9643));
                                                _14570 = _14571;
                                            }
                                            _14574 = _14575;
                                            _14569 = _14570;
                                        }
                                        _14573 = _14574;
                                        _14568 = _14569;
                                    }
                                    float2 _9413 = float2(0.5) / _9344;
                                    float2 _9416 = _9351 + _9413;
                                    float2 _9422 = (_9351 + float2(0.03125)) - _9413;
                                    float _9429 = _9167 * fast::clamp(1.0 - (_3135 * 0.00048828125), 0.0, 1.0);
                                    int _14578;
                                    if (_9429 > 0.300000011920928955078125)
                                    {
                                        _14578 = 1;
                                    }
                                    else
                                    {
                                        _14578 = (_9429 > 0.100000001490116119384765625) ? 2 : 4;
                                    }
                                    int _9442 = max(1, (_317._m18 / _14578));
                                    float _14580;
                                    _14580 = 0.0;
                                    float _9516;
                                    for (int _14579 = 0; _14579 < _9442; _14580 = _9516, _14579++)
                                    {
                                        float3 _9488 = _9395 + (((_14568 * ((_7830 * _2322[_14579].x) - (_7828 * _2322[_14579].y))) - (_14573 * ((_7828 * _2322[_14579].x) + (_7830 * _2322[_14579].y)))) * _9373);
                                        float3 _9660 = abs(_9488);
                                        float _9662 = _9660.x;
                                        float _9664 = _9660.y;
                                        bool _9665 = _9662 >= _9664;
                                        bool _9673;
                                        if (_9665)
                                        {
                                            _9673 = _9662 >= _9660.z;
                                        }
                                        else
                                        {
                                            _9673 = _9665;
                                        }
                                        float _14581;
                                        float _14586;
                                        float _14591;
                                        int _14596;
                                        if (_9673)
                                        {
                                            bool _9679 = _9488.x > 0.0;
                                            float _14582;
                                            if (_9679)
                                            {
                                                _14582 = -_9488.z;
                                            }
                                            else
                                            {
                                                _14582 = _9488.z;
                                            }
                                            _14596 = _9679 ? 0 : 1;
                                            _14591 = _9662;
                                            _14586 = -_9488.y;
                                            _14581 = _14582;
                                        }
                                        else
                                        {
                                            bool _9699 = _9664 >= _9662;
                                            bool _9707;
                                            if (_9699)
                                            {
                                                _9707 = _9664 >= _9660.z;
                                            }
                                            else
                                            {
                                                _9707 = _9699;
                                            }
                                            float _14583;
                                            float _14588;
                                            float _14593;
                                            int _14598;
                                            if (_9707)
                                            {
                                                bool _9713 = _9488.y > 0.0;
                                                float _14589;
                                                if (_9713)
                                                {
                                                    _14589 = _9488.z;
                                                }
                                                else
                                                {
                                                    _14589 = -_9488.z;
                                                }
                                                _14598 = _9713 ? 2 : 3;
                                                _14593 = _9664;
                                                _14588 = _14589;
                                                _14583 = _9488.x;
                                            }
                                            else
                                            {
                                                bool _9731 = _9488.z > 0.0;
                                                float _14585;
                                                if (_9731)
                                                {
                                                    _14585 = _9488.x;
                                                }
                                                else
                                                {
                                                    _14585 = -_9488.x;
                                                }
                                                _14598 = _9731 ? 4 : 5;
                                                _14593 = _9660.z;
                                                _14588 = -_9488.y;
                                                _14583 = _14585;
                                            }
                                            _14596 = _14598;
                                            _14591 = _14593;
                                            _14586 = _14588;
                                            _14581 = _14583;
                                        }
                                        float2 _9756 = (float2(_14581, _14586) / float2(2.0 * _14591)) + float2(0.5);
                                        _9756.y = 1.0 - _9756.y;
                                        float3 _9512 = float3(fast::clamp(_9351 + (_9756 * float2(0.03125)), _9416, _9422), _9401);
                                        float _14601;
                                        do
                                        {
                                            if (_14596 == 0)
                                            {
                                                _14601 = _2055.sample_compare(_2055Smplr, _9512.xy, _9401);
                                                break;
                                            }
                                            else
                                            {
                                                if (_14596 == 1)
                                                {
                                                    _14601 = _2066.sample_compare(_2066Smplr, _9512.xy, _9401);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_14596 == 2)
                                                    {
                                                        _14601 = _2077.sample_compare(_2077Smplr, _9512.xy, _9401);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_14596 == 3)
                                                        {
                                                            _14601 = _2088.sample_compare(_2088Smplr, _9512.xy, _9401);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            if (_14596 == 4)
                                                            {
                                                                _14601 = _2099.sample_compare(_2099Smplr, _9512.xy, _9401);
                                                                break;
                                                            }
                                                            else
                                                            {
                                                                _14601 = _2106.sample_compare(_2106Smplr, _9512.xy, _9401);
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
                                        _9516 = _14580 + _14601;
                                    }
                                    _14618 = _14580 / float(_9442);
                                    break;
                                } while(false);
                                if (_14618 <= 0.0)
                                {
                                    _14713 = _14339;
                                    _14712 = _14336;
                                    break;
                                }
                                _14713 = _14339 + ((_9281 * _14560) * _14618);
                                _14712 = _14336 + (((_9281 * _14618) * _14313.xyz) * powr(fast::max(0.0, dot(fast::normalize(_9181 + _3130), _14314)), _14313.w));
                                break;
                            } while(false);
                            _15567 = _14713;
                            _15566 = _14712;
                        }
                        else
                        {
                            _15567 = _14339;
                            _15566 = _14336;
                        }
                    }
                    float3 _14390;
                    do
                    {
                        float4 _9932 = _1393.sample(_1393Smplr, _3125._m7);
                        float3 _9940 = ((_9932.xyz * 2.0) - float3(1.0)) * _317._m15;
                        float _9858 = length(_9940);
                        if (_9858 == 0.0)
                        {
                            _14390 = _14339;
                            break;
                        }
                        float _9884 = _9858 * ((dot(_3125._m3, fast::normalize(float3x3(_317._m2[0].xyz, _317._m2[1].xyz, _317._m2[2].xyz) * _9940)) < (-0.25)) ? 0.25 : 1.0);
                        if (_9884 == 0.0)
                        {
                            _14390 = _14339;
                            break;
                        }
                        float3 _9900 = (_3125._m0 * 0.0500000007450580596923828125) + float3(float(_317._m11) * 0.0005000000237487256526947021484375);
                        float3 _9955 = floor(_9900);
                        float3 _9958 = _9900 - _9955;
                        float3 _9966 = (_9958 * _9958) * (float3(3.0) - (_9958 * 2.0));
                        float3 _10040 = fract(_9955 * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _10049 = _10040 + float3(dot(_10040, _10040.yxz + float3(19.1900005340576171875)));
                        float _10051 = _10049.x;
                        float _10053 = _10049.y;
                        float _10056 = _10049.z;
                        float3 _10083 = fract((_9955 + float3(1.0, 0.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _10092 = _10083 + float3(dot(_10083, _10083.yxz + float3(19.1900005340576171875)));
                        float _10094 = _10092.x;
                        float _10096 = _10092.y;
                        float _10099 = _10092.z;
                        float _9980 = _9966.x;
                        float3 _10126 = fract((_9955 + float3(0.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _10135 = _10126 + float3(dot(_10126, _10126.yxz + float3(19.1900005340576171875)));
                        float _10137 = _10135.x;
                        float _10139 = _10135.y;
                        float _10142 = _10135.z;
                        float3 _10169 = fract((_9955 + float3(1.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _10178 = _10169 + float3(dot(_10169, _10169.yxz + float3(19.1900005340576171875)));
                        float _10180 = _10178.x;
                        float _10182 = _10178.y;
                        float _10185 = _10178.z;
                        float _9998 = _9966.z;
                        float3 _10212 = fract((_9955 + float3(0.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _10221 = _10212 + float3(dot(_10212, _10212.yxz + float3(19.1900005340576171875)));
                        float _10223 = _10221.x;
                        float _10225 = _10221.y;
                        float _10228 = _10221.z;
                        float3 _10255 = fract((_9955 + float3(1.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _10264 = _10255 + float3(dot(_10255, _10255.yxz + float3(19.1900005340576171875)));
                        float _10266 = _10264.x;
                        float _10268 = _10264.y;
                        float _10271 = _10264.z;
                        float3 _10298 = fract((_9955 + float3(0.0, 1.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _10307 = _10298 + float3(dot(_10298, _10298.yxz + float3(19.1900005340576171875)));
                        float _10309 = _10307.x;
                        float _10311 = _10307.y;
                        float _10314 = _10307.z;
                        float3 _10341 = fract((_9955 + float3(1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _10350 = _10341 + float3(dot(_10341, _10341.yxz + float3(19.1900005340576171875)));
                        float _10352 = _10350.x;
                        float _10354 = _10350.y;
                        float _10357 = _10350.z;
                        float _10035 = mix(mix(mix(dot(_9958, float3(-1.0) + (fract(float3((_10051 + _10053) * _10056, (_10051 + _10056) * _10053, (_10053 + _10056) * _10051)) * 2.0)), dot(_9958 - float3(1.0, 0.0, 0.0), float3(-1.0) + (fract(float3((_10094 + _10096) * _10099, (_10094 + _10099) * _10096, (_10096 + _10099) * _10094)) * 2.0)), _9980), mix(dot(_9958 - float3(0.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_10137 + _10139) * _10142, (_10137 + _10142) * _10139, (_10139 + _10142) * _10137)) * 2.0)), dot(_9958 - float3(1.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_10180 + _10182) * _10185, (_10180 + _10185) * _10182, (_10182 + _10185) * _10180)) * 2.0)), _9980), _9998), mix(mix(dot(_9958 - float3(0.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_10223 + _10225) * _10228, (_10223 + _10228) * _10225, (_10225 + _10228) * _10223)) * 2.0)), dot(_9958 - float3(1.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_10266 + _10268) * _10271, (_10266 + _10271) * _10268, (_10268 + _10271) * _10266)) * 2.0)), _9980), mix(dot(_9958 - float3(0.0, 1.0, 1.0), float3(-1.0) + (fract(float3((_10309 + _10311) * _10314, (_10309 + _10314) * _10311, (_10311 + _10314) * _10309)) * 2.0)), dot(_9958 - float3(1.0), float3(-1.0) + (fract(float3((_10352 + _10354) * _10357, (_10352 + _10357) * _10354, (_10354 + _10357) * _10352)) * 2.0)), _9980), _9998), _9966.y);
                        _14390 = _14339 + fast::max(float3(0.0), ((_8264 + _14339) * _9884) * fast::clamp(powr(1.019999980926513671875 - abs(_10035), 5.0), 0.0, 1.0));
                        break;
                    } while(false);
                    float3 _7842 = float3(_7808);
                    _14396 = mix(_8264, _3125._m9, _7842);
                    _14395 = mix(_14390, _3125._m10, _7842);
                    _14394 = _14336 * (1.0 - _7808);
                }
                else
                {
                    _14396 = _3125._m9;
                    _14395 = _3125._m10;
                    _14394 = float3(0.0);
                }
                bool _10402 = (_991._m7 & 112) != int(0u);
                bool _10406 = (_991._m7 & 8) != int(0u);
                bool _10409 = _991._m14 != 0;
                float3 _14409;
                float3 _14410;
                _14410 = _14395;
                _14409 = _14394;
                float3 _15580;
                float3 _15581;
                float _15635;
                float _14471;
                for (int _14408 = 0; _14408 < _317._m27; _14471 = _15635, _14410 = _15581, _14409 = _15580, _14408++)
                {
                    float3 _10429 = fast::normalize(_317._m2 * float4(_317._m29[_14408]._m0.xyz, 0.0)).xyz;
                    float _10433 = dot(_10429, _14314);
                    float _14439;
                    if ((_10402 || _10406) || _10409)
                    {
                        _14439 = abs(_10433);
                    }
                    else
                    {
                        _14439 = fast::max(0.0, _10433);
                    }
                    if (_14439 <= 0.0)
                    {
                        _15635 = _14471;
                        _15581 = _14410;
                        _15580 = _14409;
                        continue;
                    }
                    float _14489;
                    if (_317._m29[_14408]._m5 > 0.0)
                    {
                        float _10548 = mix(1.0, _1586.sample(_1586Smplr, (((_3125._m0.xy + (_317._m41.xy * (_317._m41.z - _3125._m0.z))) - _317._m40.xy) * _317._m40.zw), level(0.0)).x, _317._m29[_14408]._m5 * fast::clamp(1.0 - ((_3125._m0.z - _317._m41.z) * _317._m41.w), 0.0, 1.0));
                        if (_10548 <= 0.0)
                        {
                            _15635 = _14471;
                            _15581 = _14410;
                            _15580 = _14409;
                            continue;
                        }
                        _14489 = _10548;
                    }
                    else
                    {
                        _14489 = 1.0;
                    }
                    float3 _10469 = fast::normalize(_3125._m1);
                    float _14466;
                    do
                    {
                        if (_317._m29[_14408]._m3 == 0)
                        {
                            _14466 = 1.0;
                            break;
                        }
                        float2 _10600 = float2(1.0) / float2(int3(_1701.get_width(), _1701.get_height(), _1701.get_array_size()).xy);
                        bool _14458;
                        float _14467;
                        int _14442 = 0;
                        for (;;)
                        {
                            if (_14442 < _317._m29[_14408]._m3)
                            {
                                int _10683 = _14442 / 4;
                                int _10685 = spvSMod(_14442, 4);
                                float4 _10701 = _317._m29[_14408]._m7[_14442] * float4(_3125._m0 + (_10469 * _317._m29[_14408]._m2[_10683][_10685]), 1.0);
                                float _10704 = _10701.x * 0.5;
                                float _10705 = _10704 + 0.5;
                                float _10708 = _10701.y * 0.5;
                                float _10709 = 0.5 - _10708;
                                float _10711 = _10701.z;
                                float3 _10712 = float3(_10705, _10709, _10711);
                                float _10728 = _10600.x * 2.0;
                                float _10729 = fast::min(fast::min(_10705, _10709), fast::min(0.5 - _10704, _10708 + 0.5)) - _10728;
                                if ((isunordered(_10729, 0.0) || _10729 < 0.0))
                                {
                                    _14442++;
                                    continue;
                                }
                                float _10777 = float(_317._m29[_14408]._m4 + _14442);
                                int _14443;
                                float _14444;
                                _14444 = 0.0;
                                _14443 = -1;
                                float _14465;
                                for (; _14443 <= 1; _14444 = _14465, _14443++)
                                {
                                    _14465 = _14444;
                                    for (int _14463 = -1; _14463 <= 1; )
                                    {
                                        float4 _10804 = float4(_10712.xy + (float2(float(_14443), float(_14463)) * _10600), _10777, _10711);
                                        _14465 += _1701.sample_compare(_1701Smplr, _10804.xy, uint(rint(_10804.z)), _10711);
                                        _14463++;
                                        continue;
                                    }
                                }
                                float _10818 = _14444 * 0.111111111938953399658203125;
                                int _10749 = _14442 + 1;
                                bool _10755 = _317._m29[_14408]._m6 > 0.0;
                                float _14445;
                                if ((_10749 == _317._m29[_14408]._m3) && _10755)
                                {
                                    _14445 = mix(1.0, _10818, fast::clamp(_10729 / _317._m29[_14408]._m6, 0.0, 1.0));
                                }
                                else
                                {
                                    _14445 = _10818;
                                }
                                float _10625 = _10729 * 10.0;
                                bool _10627 = _10625 < 1.0;
                                bool _10634;
                                if (_10627)
                                {
                                    _10634 = _10749 < _317._m29[_14408]._m3;
                                }
                                else
                                {
                                    _10634 = _10627;
                                }
                                float _14455;
                                if (_10634)
                                {
                                    float4 _10843 = _317._m29[_14408]._m7[_10749] * float4(_3125._m0 + (_10469 * _317._m29[_14408]._m2[_10749 / 4][spvSMod(_10749, 4)]), 1.0);
                                    float _10846 = _10843.x * 0.5;
                                    float _10847 = _10846 + 0.5;
                                    float _10850 = _10843.y * 0.5;
                                    float _10851 = 0.5 - _10850;
                                    float _10853 = _10843.z;
                                    float3 _10854 = float3(_10847, _10851, _10853);
                                    float _10871 = fast::min(fast::min(_10847, _10851), fast::min(0.5 - _10846, _10850 + 0.5)) - _10728;
                                    float _14456;
                                    if (_10871 >= 0.0)
                                    {
                                        float _10919 = float(_317._m29[_14408]._m4 + _10749);
                                        int _14450;
                                        float _14451;
                                        _14451 = 0.0;
                                        _14450 = -1;
                                        float _14462;
                                        for (; _14450 <= 1; _14451 = _14462, _14450++)
                                        {
                                            _14462 = _14451;
                                            for (int _14460 = -1; _14460 <= 1; )
                                            {
                                                float4 _10946 = float4(_10854.xy + (float2(float(_14450), float(_14460)) * _10600), _10919, _10853);
                                                _14462 += _1701.sample_compare(_1701Smplr, _10946.xy, uint(rint(_10946.z)), _10853);
                                                _14460++;
                                                continue;
                                            }
                                        }
                                        float _10960 = _14451 * 0.111111111938953399658203125;
                                        float _14452;
                                        if (((_14442 + 2) == _317._m29[_14408]._m3) && _10755)
                                        {
                                            _14452 = mix(1.0, _10960, fast::clamp(_10871 / _317._m29[_14408]._m6, 0.0, 1.0));
                                        }
                                        else
                                        {
                                            _14452 = _10960;
                                        }
                                        _14456 = mix(_14452, _14445, _10625);
                                    }
                                    else
                                    {
                                        float _14457;
                                        if (_10755)
                                        {
                                            _14457 = mix(1.0, _14445, _10625);
                                        }
                                        else
                                        {
                                            _14457 = _14445;
                                        }
                                        _14456 = _14457;
                                    }
                                    _14455 = _14456;
                                }
                                else
                                {
                                    _14455 = _14445;
                                }
                                _14467 = _14455;
                                _14458 = true;
                                break;
                            }
                            else
                            {
                                _14467 = _14471;
                                _14458 = false;
                                break;
                            }
                        }
                        if (_14458)
                        {
                            _14466 = _14467;
                            break;
                        }
                        _14466 = 1.0;
                        break;
                    } while(false);
                    float _10475 = _14489 * _14466;
                    if (_10475 <= 0.0)
                    {
                        _15635 = _14466;
                        _15581 = _14410;
                        _15580 = _14409;
                        continue;
                    }
                    float3 _10980 = (_317._m29[_14408]._m1.xyz * _317._m29[_14408]._m1.w) * _317._m13;
                    float3 _10993 = powr(fast::max(mix(float3(dot(_10980, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _10980, float3(_317._m14)), float3(0.0)), float3(2.2000000476837158203125));
                    _15635 = _14466;
                    _15581 = _14410 + ((_10993 * _14439) * _10475);
                    _15580 = _14409 + (((_10993 * _10475) * _14313.xyz) * powr(fast::max(0.0, dot(fast::normalize(_10429 + _3130), _14314)), _14313.w));
                }
                float4 _3401 = out.m_3119;
                float3 _11041 = powr(fast::max((powr(fast::max(_3401.xyz, float3(0.0)), float3(2.2000000476837158203125)) * mix(float3(1.0), (_14396 * (1.0 - (in.m_3067 * _317._m16))) + _14410, float3(_991._m19))) + (_14409 * _991._m19), float3(0.0)), float3(0.4545454680919647216796875));
                out.m_3119.x = _11041.x;
                out.m_3119.y = _11041.y;
                out.m_3119.z = _11041.z;
            }
            if ((_991._m14 & 262144) == 262144)
            {
                float4 _3427 = out.m_3119;
                float3 _3429 = _3427.xyz + (_14179.xyz * _991._m20);
                out.m_3119.x = _3429.x;
                out.m_3119.y = _3429.y;
                out.m_3119.z = _3429.z;
            }
            float4 _3437 = out.m_3119;
            float4 _14437;
            do
            {
                float _11174 = _317._m6.w * _317._m34;
                float3 _11248 = transpose(float3x3(_317._m2[0].xyz, _317._m2[1].xyz, _317._m2[2].xyz)) * _317._m2[3].xyz;
                float3 _11249 = -_11248;
                float _11201 = _11249.z;
                float _11205 = fast::min(_11201, _3125._m0.z);
                float _11209 = fast::max(_11201, _3125._m0.z);
                float _11212 = _11209 - _11205;
                float _14414;
                if (_11212 > 1.0)
                {
                    _14414 = ((fast::min(_11209, _317._m35) - fast::min(_11205, _317._m35)) + (_317._m37 * (exp((-fast::max(fast::max(_11205, _317._m35) - _317._m35, 0.0)) / _317._m37) - exp((-fast::max(fast::max(_11209, _317._m35) - _317._m35, 0.0)) / _317._m37)))) / _11212;
                }
                else
                {
                    _14414 = exp((-fast::max((0.5 * (_11205 + _11209)) - _317._m35, 0.0)) / _317._m37);
                }
                float _11188 = _11174 * smoothstep(_317._m7.x, fast::max(_317._m7.y, _317._m7.x + 1.0), _3135 * mix(_14414, 1.0, _317._m36));
                float _14419;
                do
                {
                    if (_317._m6.w <= 0.0)
                    {
                        _14419 = 0.0;
                        break;
                    }
                    float _14415;
                    do
                    {
                        if (_317._m28.y <= 0.0)
                        {
                            _14415 = 0.0;
                            break;
                        }
                        _14415 = smoothstep(_317._m28.x, fast::max(_317._m28.y, _317._m28.x + 1.0), distance(_11249, _3125._m0));
                        break;
                    } while(false);
                    float _14418;
                    do
                    {
                        if (_317._m7.w <= 0.0)
                        {
                            _14418 = 0.0;
                            break;
                        }
                        float _14417;
                        _14417 = 0.0;
                        for (int _14416 = 0; _14416 < 16; )
                        {
                            float2 _11416 = mix(_11249.xy, _3125._m0.xy, float2((float(_14416) + 0.5) * 0.0625));
                            float2 _11427 = fast::min(_11416 - _317._m8.xy, _317._m8.zw - _11416);
                            _14417 += (1.0 - smoothstep(0.0, _317._m7.w, fast::min(_11427.x, _11427.y)));
                            _14416++;
                            continue;
                        }
                        _14418 = 1.0 - exp(-(((_14417 * 0.375) * distance(_11249.xy, _3125._m0.xy)) / _317._m7.w));
                        break;
                    } while(false);
                    _14419 = _317._m6.w * fast::max(_14415, _14418);
                    break;
                } while(false);
                float _14426;
                if ((_991._m14 & 16777216) == 16777216)
                {
                    _14426 = 1.0 - smoothstep(_991._m24, _991._m25, _3135);
                }
                else
                {
                    _14426 = 1.0;
                }
                if ((_991._m14 & 67108864) == 67108864)
                {
                    float3 _11083 = mix(_3437.xyz, _317._m6.xyz, float3(_11188));
                    float4 _14130;
                    _14130.x = _11083.x;
                    _14130.y = _11083.y;
                    _14130.z = _11083.z;
                    float3 _11467 = fast::normalize(_3125._m0 + _11248);
                    float4 _11501 = _890.sample(_890Smplr, float3(-_11467.x, _11467.yz));
                    float _11524 = fast::max(dot(_11467, _317._m31.xyz), 0.0);
                    float _11528 = 1.0 - abs(_11467.z);
                    float _14432;
                    do
                    {
                        if (_317._m7.z <= 0.0)
                        {
                            _14432 = 0.0;
                            break;
                        }
                        float3 _11583 = fast::normalize(_11467);
                        float _11585 = _11583.z;
                        float _14431;
                        if (_11585 > 0.0)
                        {
                            _14431 = fast::clamp((fast::max(_317._m35 - _11201, 0.0) + (_317._m37 * exp((-fast::max(fast::max(_11201, _317._m35) - _317._m35, 0.0)) / _317._m37))) / (_11585 * _317._m7.y), 0.0, 1.0);
                        }
                        else
                        {
                            _14431 = 1.0;
                        }
                        _14432 = (_11174 * (1.0 - smoothstep(0.0, _317._m7.z, _11585))) * mix(_14431, 1.0, _317._m36);
                        break;
                    } while(false);
                    _14437 = float4(mix(_14130.xyz, mix((_11501.xyz * _317._m30.xyz) + (_317._m33.xyz * ((((((_11524 * _11524) * _11524) * _11524) * _11528) * _11528) + (0.5 * powr(_11524, 64.0)))), _317._m6.xyz, float3(fast::max(_14432, _317._m6.w * _317._m30.w))), float3(_14419)), _3437.w * _14426);
                    break;
                }
                float4 _14438;
                if (_991._m26 < 0.0)
                {
                    if (_14426 < 0.5)
                    {
                        discard_fragment();
                    }
                    float3 _11124 = mix(_3437.xyz, _317._m6.xyz, float3(_11188));
                    float4 _14152 = _3437;
                    _14152.x = _11124.x;
                    _14152.y = _11124.y;
                    _14152.z = _11124.z;
                    float3 _11668 = fast::normalize(_3125._m0 + _11248);
                    float4 _11702 = _890.sample(_890Smplr, float3(-_11668.x, _11668.yz));
                    float _11725 = fast::max(dot(_11668, _317._m31.xyz), 0.0);
                    float _11729 = 1.0 - abs(_11668.z);
                    float _14428;
                    do
                    {
                        if (_317._m7.z <= 0.0)
                        {
                            _14428 = 0.0;
                            break;
                        }
                        float3 _11784 = fast::normalize(_11668);
                        float _11786 = _11784.z;
                        float _14427;
                        if (_11786 > 0.0)
                        {
                            _14427 = fast::clamp((fast::max(_317._m35 - _11201, 0.0) + (_317._m37 * exp((-fast::max(fast::max(_11201, _317._m35) - _317._m35, 0.0)) / _317._m37))) / (_11786 * _317._m7.y), 0.0, 1.0);
                        }
                        else
                        {
                            _14427 = 1.0;
                        }
                        _14428 = (_11174 * (1.0 - smoothstep(0.0, _317._m7.z, _11786))) * mix(_14427, 1.0, _317._m36);
                        break;
                    } while(false);
                    float3 _11137 = mix(_14152.xyz, mix((_11702.xyz * _317._m30.xyz) + (_317._m33.xyz * ((((((_11725 * _11725) * _11725) * _11725) * _11729) * _11729) + (0.5 * powr(_11725, 64.0)))), _317._m6.xyz, float3(fast::max(_14428, _317._m6.w * _317._m30.w))), float3(_14419));
                    float4 _14165 = _14152;
                    _14165.x = _11137.x;
                    _14165.y = _11137.y;
                    _14165.z = _11137.z;
                    _14438 = _14165;
                }
                else
                {
                    _14438 = mix(float4(_991._m26, _991._m26, _991._m26, _991._m27), _3437, float4(((1.0 - _11188) * (1.0 - _14419)) * _14426));
                }
                _14437 = _14438;
                break;
            } while(false);
            out.m_3119 = _14437;
        }
        if (_317._m26 == 1)
        {
            float3 _15086;
            do
            {
                int3 _11913 = clamp(int3(floor(((_3125._m0 - _317._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_317._m5._m3.xyz) - int3(1));
                int _11940 = (((((_11913.z * int(_317._m5._m3.y)) + _11913.y) * int(_317._m5._m3.x)) + _11913.x) * 2) + 1;
                if (_1319._m0[_11940] < 3)
                {
                    _15086 = float3(0.0, 0.20000000298023223876953125, 1.0);
                    break;
                }
                else
                {
                    if (_1319._m0[_11940] < 6)
                    {
                        _15086 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                        break;
                    }
                    else
                    {
                        if (_1319._m0[_11940] < 9)
                        {
                            _15086 = float3(1.0, 0.60000002384185791015625, 0.0);
                            break;
                        }
                    }
                }
                _15086 = float3(1.0, 0.100000001490116119384765625, 0.0);
                break;
            } while(false);
            out.m_3119.x = _15086.x;
            out.m_3119.y = _15086.y;
            out.m_3119.z = _15086.z;
        }
        break;
    } while(false);
    return out;
}


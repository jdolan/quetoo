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

template <typename T>
static inline depth2d<T> spvDepthCast(texture2d<T> t)
{
    return reinterpret_cast<thread const depth2d<T> &>(t);
}

template <typename T>
static inline depth2d_array<T> spvDepthCast(texture2d_array<T> t)
{
    return reinterpret_cast<thread const depth2d_array<T> &>(t);
}

template <typename T>
static inline depthcube<T> spvDepthCast(texturecube<T> t)
{
    return reinterpret_cast<thread const depthcube<T> &>(t);
}

template <typename T>
static inline depthcube_array<T> spvDepthCast(texturecube_array<T> t)
{
    return reinterpret_cast<thread const depthcube_array<T> &>(t);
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
    float4 _m28[3];
};

struct _1276
{
    int _m0[1];
};

struct _1293
{
    int _m0[1];
};

struct _2662
{
    float4 _m0;
    float4 _m1;
    float2 _m2;
};

struct _2664
{
    int _m0;
    _2662 _m1[1];
};

struct _2694
{
    int _m0;
    _2662 _m1[1];
};

struct _2701
{
    uint4 _m0[4];
    float _m1;
};

constant float _13878 = {};
constant float3 _13886 = {};
constant float4 _13908 = {};

constant spvUnsafeArray<float2, 16> _2281 = spvUnsafeArray<float2, 16>({ float2(0.2770744860172271728515625, 0.69514548778533935546875), float2(-0.59327852725982666015625, -0.1203283965587615966796875), float2(0.449474990367889404296875, 0.246909797191619873046875), float2(-0.1460638940334320068359375, -0.5679666996002197265625), float2(0.64004981517791748046875, -0.407194793224334716796875), float2(-0.3631913959980010986328125, 0.79357779026031494140625), float2(0.124885700643062591552734375, -0.897523820400238037109375), float2(-0.7720317840576171875, 0.443845808506011962890625), float2(0.88518059253692626953125, 0.1653372943401336669921875), float2(-0.52380120754241943359375, -0.726029574871063232421875), float2(0.3642682135105133056640625, 0.596805393695831298828125), float2(-0.833170115947723388671875, -0.33283460140228271484375), float2(0.552725970745086669921875, -0.698580920696258544921875), float2(-0.24071229994297027587890625, 0.3153156936168670654296875), float2(0.72694051265716552734375, -0.14306400716304779052734375), float2(-0.64446747303009033203125, 0.64446747303009033203125) });

struct main0_out
{
    float4 m_3063 [[color(0)]];
    float m_3037 [[color(1)]];
};

struct main0_in
{
    float3 m_3069_m0 [[user(locn0)]];
    float3 m_3069_m1 [[user(locn1)]];
    float3 m_3069_m2 [[user(locn2)]];
    float3 m_3069_m3 [[user(locn3)]];
    float3 m_3069_m4 [[user(locn4)]];
    float3 m_3069_m5 [[user(locn5)]];
    float2 m_3069_m6 [[user(locn6)]];
    float3 m_3069_m7 [[user(locn7)]];
    float4 m_3069_m8 [[user(locn8)]];
    float3 m_3069_m9 [[user(locn9)]];
    float3 m_3069_m10 [[user(locn10)]];
    float m_3069_m11 [[user(locn11)]];
    float m_3042 [[user(locn12), flat]];
    float m_3026 [[user(locn13)]];
};

fragment main0_out main0(main0_in in [[stage_in]], constant _315& _317 [[buffer(0)]], constant _2701& _2703 [[buffer(1)]], constant _989& _991 [[buffer(2)]], const device _2664& _2666 [[buffer(3)]], const device _2694& _2696 [[buffer(4)]], const device _1276& _1278 [[buffer(5)]], const device _1293& _1295 [[buffer(6)]], texture2d_array<float> _967 [[texture(0)]], texture2d<float> _2014 [[texture(1)]], texture2d<float> _2025 [[texture(2)]], texture2d<float> _2036 [[texture(3)]], texture2d<float> _2047 [[texture(4)]], texture2d<float> _2058 [[texture(5)]], texture2d<float> _2065 [[texture(6)]], texture3d<float> _1352 [[texture(7)]], texture3d<float> _1367 [[texture(8)]], texturecube<float> _890 [[texture(9)]], texture2d<float> _1106 [[texture(10)]], texture2d<float> _1110 [[texture(11)]], texture2d_array<float> _1660 [[texture(12)]], texture2d<float> _1545 [[texture(13)]], sampler _967Smplr [[sampler(0)]], sampler _2014Smplr [[sampler(1)]], sampler _2025Smplr [[sampler(2)]], sampler _2036Smplr [[sampler(3)]], sampler _2047Smplr [[sampler(4)]], sampler _2058Smplr [[sampler(5)]], sampler _2065Smplr [[sampler(6)]], sampler _1352Smplr [[sampler(7)]], sampler _1367Smplr [[sampler(8)]], sampler _890Smplr [[sampler(9)]], sampler _1106Smplr [[sampler(10)]], sampler _1110Smplr [[sampler(11)]], sampler _1660Smplr [[sampler(12)]], sampler _1545Smplr [[sampler(13)]], float4 gl_FragCoord [[position]])
{
    main0_out out = {};
    _249 _3069 = {};
    _3069._m0 = in.m_3069_m0;
    _3069._m1 = in.m_3069_m1;
    _3069._m2 = in.m_3069_m2;
    _3069._m3 = in.m_3069_m3;
    _3069._m4 = in.m_3069_m4;
    _3069._m5 = in.m_3069_m5;
    _3069._m6 = in.m_3069_m6;
    _3069._m7 = in.m_3069_m7;
    _3069._m8 = in.m_3069_m8;
    _3069._m9 = in.m_3069_m9;
    _3069._m10 = in.m_3069_m10;
    _3069._m11 = in.m_3069_m11;
    do
    {
        out.m_3037 = gl_FragCoord.z;
        bool _3044 = in.m_3042 > 0.0;
        bool _3053;
        if (_3044)
        {
            _3053 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy, float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) < in.m_3042;
        }
        else
        {
            _3053 = _3044;
        }
        if (_3053)
        {
            discard_fragment();
        }
        if (_317._m25 != 0)
        {
            out.m_3063 = float4(1.0);
            break;
        }
        float3 _3074 = fast::normalize(-_3069._m2);
        float _3079 = length(_3069._m2);
        if (_991._m14 == 0)
        {
            float3 _3505 = float3(_3069._m6, 0.0);
            float4 _3506 = _967.sample(_967Smplr, _3505.xy, uint(rint(_3505.z)));
            if ((_991._m7 & 1024) == 1024)
            {
                if (_3506.w < _991._m8)
                {
                    discard_fragment();
                }
            }
            float4 _14585;
            do
            {
                if (int3(_967.get_width(), _967.get_height(), _967.get_array_size()).z < 4)
                {
                    _14585 = float4(0.0);
                    break;
                }
                float3 _3523 = float3(_3069._m6, 3.0);
                _14585 = _967.sample(_967Smplr, _3523.xy, uint(rint(_3523.z)));
                break;
            } while(false);
            float3 _3124 = _3506.xyz * (1.0 - _14585.w);
            _3506.x = _3124.x;
            _3506.y = _3124.y;
            _3506.z = _3124.z;
            float3 _3143 = _3506.xyz + ((_991._m28[0] * _14585.x).xyz * _14585.w);
            float4 _13318 = _3506;
            _13318.x = _3143.x;
            _13318.y = _3143.y;
            _13318.z = _3143.z;
            float3 _3162 = _13318.xyz + ((_991._m28[1] * _14585.y).xyz * _14585.w);
            float4 _13326 = _13318;
            _13326.x = _3162.x;
            _13326.y = _3162.y;
            _13326.z = _3162.z;
            float3 _3181 = _13326.xyz + ((_991._m28[2] * _14585.z).xyz * _14585.w);
            float4 _13334 = _13326;
            _13334.x = _3181.x;
            _13334.y = _3181.y;
            _13334.z = _3181.z;
            float4 _14590;
            if (_317._m26 == 2)
            {
                float3 _14588;
                do
                {
                    int3 _3586 = clamp(int3(floor(fma(_3069._m0 - _317._m5._m0.xyz, float3(0.03125), float3(0.001000000047497451305389404296875)))), int3(0), int3(_317._m5._m3.xyz) - int3(1));
                    int _3613 = (((((_3586.z * int(_317._m5._m3.y)) + _3586.y) * int(_317._m5._m3.x)) + _3586.x) * 2) + 1;
                    if (_1278._m0[_3613] < 3)
                    {
                        _14588 = float3(0.0, 0.20000000298023223876953125, 1.0);
                        break;
                    }
                    else
                    {
                        if (_1278._m0[_3613] < 6)
                        {
                            _14588 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                            break;
                        }
                        else
                        {
                            if (_1278._m0[_3613] < 9)
                            {
                                _14588 = float3(1.0, 0.60000002384185791015625, 0.0);
                                break;
                            }
                        }
                    }
                    _14588 = float3(1.0, 0.100000001490116119384765625, 0.0);
                    break;
                } while(false);
                float3 _3535 = _14588 * (0.5 + dot(_13334.xyz, float3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625)));
                float4 _13343 = _13334;
                _13343.x = _3535.x;
                _13343.y = _3535.y;
                _13343.z = _3535.z;
                _14590 = _13343;
            }
            else
            {
                _14590 = _13334;
            }
            out.m_3063 = _14590 * _3069._m8;
            float _3649 = fast::clamp((_3079 - _317._m17) * 0.0078125, 0.0, 1.0);
            bool _3654 = _3649 < 1.0;
            float4 _14661;
            float3 _14662;
            if ((_317._m27 > 0) || _3654)
            {
                float4 _14655;
                float3 _14656;
                if ((_991._m14 & 131072) == 131072)
                {
                    _14656 = fast::normalize(_3069._m3);
                    _14655 = float4(_14590.xyz, powr(1.0 + _991._m11, 4.0));
                }
                else
                {
                    float3 _3786 = float3(_3069._m6, 1.0);
                    float3 _3797 = float3(_991._m9, _991._m9, 1.0);
                    float3 _3821 = float3(_3069._m6, 2.0);
                    float4 _3822 = _967.sample(_967Smplr, _3821.xy, uint(rint(_3821.z)));
                    float2 _3854;
                    _3854.x = _967.calculate_clamped_lod(_967Smplr, _3069._m6);
                    _3854.y = _967.calculate_unclamped_lod(_967Smplr, _3069._m6);
                    float _3876 = powr(fma(_991._m11, _3822.w, 1.0), 4.0);
                    _14656 = fast::normalize(float3x3(_3069._m4, _3069._m5, _3069._m3) * (((_967.sample(_967Smplr, _3786.xy, uint(rint(_3786.z))).xyz * 2.0) - float3(1.0)) * _3797));
                    _14655 = float4(_3822.xyz * _991._m10, _3876 * fast::min(1.0 / fma(_3876, (1.0 / fast::clamp(length(((_967.sample(_967Smplr, _3786.xy, uint(rint(_3786.z)), level(0.0)).xyz * 2.0) - float3(1.0)) * _3797), 0.0, 1.0)) - 1.0, 1.0), 1.0 / fma(_3876, (1.0 / fast::clamp(length(((_967.sample(_967Smplr, _3786.xy, uint(rint(_3786.z)), level(fast::max(1.0, _3854.x))).xyz * 2.0) - float3(1.0)) * _3797), 0.0, 1.0)) - 1.0, 1.0)));
                }
                float3 _3928 = powr(fast::max(_14655.xyz, float3(0.0)), float3(2.2000000476837158203125));
                float4 _13358 = _14655;
                _13358.x = _3928.x;
                _13358.y = _3928.y;
                _13358.z = _3928.z;
                _14662 = _14656;
                _14661 = _13358;
            }
            else
            {
                _14662 = _13886;
                _14661 = _13908;
            }
            float3 _14742;
            float3 _14743;
            float3 _14744;
            if (_3654)
            {
                float _3936 = fract(sin(dot(_3069._m0, float3(12.98980045318603515625, 78.233001708984375, 45.16400146484375))) * 43758.546875) * 6.28318500518798828125;
                float _3669 = sin(_3936);
                float _3671 = cos(_3936);
                float3 _4051 = fast::normalize(_3069._m1);
                float _4073 = fma(0.5, _4051.z, 0.5);
                float4 _4110 = _1367.sample(_1367Smplr, _3069._m7);
                float _4082 = fast::max(0.25, _4110.y) * fma(-_4110.x, _317._m16, 1.0);
                float3 _14673;
                _14673 = float3(0.0);
                for (int _14672 = 0; _14672 < _317._m27; )
                {
                    float3 _4170 = (_317._m29[_14672]._m1.xyz * _317._m29[_14672]._m1.w) * _317._m13;
                    _14673 += (powr(fast::max(mix(float3(dot(_4170, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _4170, float3(_317._m14)), float3(0.0)), float3(2.2000000476837158203125)) * fast::max(_317._m29[_14672]._m0.z, 0.0));
                    _14672++;
                    continue;
                }
                float3 _4105 = (powr(fast::max((powr(float3(2.0) + _890.sample(_890Smplr, _4051, level(6.0)).xyz, float3(2.0)) * float3(_317._m12)) * _4082, float3(0.0)), float3(2.2000000476837158203125)) * mix(0.5, 1.0, _4073)) + (((_14673 * float3(0.1500000059604644775390625, 0.1599999964237213134765625, 0.0900000035762786865234375)) * powr(fast::max(float3(_4082), float3(0.0)), float3(2.2000000476837158203125))) * (1.0 - _4073));
                float3 _14685;
                float3 _14688;
                if (_317._m23 == 0)
                {
                    int3 _4211 = clamp(int3(floor(fma(_3069._m0 - _317._m5._m0.xyz, float3(0.03125), float3(0.001000000047497451305389404296875)))), int3(0), int3(_317._m5._m3.xyz) - int3(1));
                    int _4232 = ((((_4211.z * int(_317._m5._m3.y)) + _4211.y) * int(_317._m5._m3.x)) + _4211.x) * 2;
                    int _4238 = _4232 + 1;
                    float3 _14686;
                    float3 _14689;
                    _14689 = float3(0.0);
                    _14686 = float3(0.0);
                    float3 _15218;
                    float3 _15219;
                    for (int _14674 = 0; _14674 < _1278._m0[_4238]; _14689 = _15219, _14686 = _15218, _14674++)
                    {
                        int _3981 = _1278._m0[_4232] + _14674;
                        do
                        {
                            float3 _4275 = _2666._m1[_1295._m0[_3981]]._m0.xyz - _3069._m0;
                            float _4284 = fast::clamp(1.0 - (length(_4275) / _2666._m1[_1295._m0[_3981]]._m0.w), 0.0, 1.0);
                            if (_4284 <= 0.0)
                            {
                                _15219 = _14689;
                                _15218 = _14686;
                                break;
                            }
                            float3 _4298 = fast::normalize(_317._m2 * float4(_4275, 0.0)).xyz;
                            float _4313 = dot(_4298, _14662);
                            float _15066;
                            if ((((_991._m7 & 112) != int(0u)) || ((_991._m7 & 8) != int(0u))) || (_991._m14 != 0))
                            {
                                _15066 = abs(_4313);
                            }
                            else
                            {
                                _15066 = fast::max(0.0, _4313);
                            }
                            if ((_4284 * _15066) <= 0.0)
                            {
                                _15219 = _14689;
                                _15218 = _14686;
                                break;
                            }
                            float3 _4385 = (_2666._m1[_1295._m0[_3981]]._m1.xyz * _2666._m1[_1295._m0[_3981]]._m1.w) * _317._m13;
                            float3 _4398 = powr(fast::max(mix(float3(dot(_4385, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _4385, float3(_317._m14)) * _4284, float3(0.0)), float3(2.2000000476837158203125));
                            float _15124;
                            do
                            {
                                if (_2666._m1[_1295._m0[_3981]]._m2.x < 0.0)
                                {
                                    _15124 = 1.0;
                                    break;
                                }
                                float2 _4461 = float2(int2(_2014.get_width(), _2014.get_height()));
                                float2 _4468 = _2666._m1[_1295._m0[_3981]]._m2 / _4461;
                                float3 _4478 = _3069._m0 - _2666._m1[_1295._m0[_3981]]._m0.xyz;
                                float _4490 = ((_2666._m1[_1295._m0[_3981]]._m0.w * 3.0) * (length(_4478) / _2666._m1[_1295._m0[_3981]]._m0.w)) * 0.004999999888241291046142578125;
                                float3 _4512 = (_3069._m0 + ((_3069._m1 * _4490) * (1.0 - fast::max(dot(_3069._m1, fast::normalize(-_4478)), 0.0)))) - _2666._m1[_1295._m0[_3981]]._m0.xyz;
                                float _4518 = length(_4512) / _2666._m1[_1295._m0[_3981]]._m0.w;
                                float3 _4649 = abs(_4512);
                                float _4651 = _4649.x;
                                float _4653 = _4649.y;
                                bool _4654 = _4651 >= _4653;
                                bool _4662;
                                if (_4654)
                                {
                                    _4662 = _4651 >= _4649.z;
                                }
                                else
                                {
                                    _4662 = _4654;
                                }
                                int _15069;
                                if (_4662)
                                {
                                    _15069 = (_4512.x > 0.0) ? 0 : 1;
                                }
                                else
                                {
                                    bool _4688 = _4653 >= _4651;
                                    bool _4696;
                                    if (_4688)
                                    {
                                        _4696 = _4653 >= _4649.z;
                                    }
                                    else
                                    {
                                        _4696 = _4688;
                                    }
                                    int _15071;
                                    if (_4696)
                                    {
                                        _15071 = (_4512.y > 0.0) ? 2 : 3;
                                    }
                                    else
                                    {
                                        _15071 = (_4512.z > 0.0) ? 4 : 5;
                                    }
                                    _15069 = _15071;
                                }
                                float3 _15074;
                                float3 _15079;
                                if (_15069 == 0)
                                {
                                    _15079 = float3(0.0, -1.0, 0.0);
                                    _15074 = float3(0.0, 0.0, -1.0);
                                }
                                else
                                {
                                    float3 _15075;
                                    float3 _15080;
                                    if (_15069 == 1)
                                    {
                                        _15080 = float3(0.0, -1.0, 0.0);
                                        _15075 = float3(0.0, 0.0, 1.0);
                                    }
                                    else
                                    {
                                        float3 _15076;
                                        float3 _15081;
                                        if (_15069 == 2)
                                        {
                                            _15081 = float3(0.0, 0.0, 1.0);
                                            _15076 = float3(1.0, 0.0, 0.0);
                                        }
                                        else
                                        {
                                            bool _4760 = _15069 == 3;
                                            float3 _15077;
                                            if (_4760)
                                            {
                                                _15077 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                _15077 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_15069 == 4));
                                            }
                                            _15081 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_4760));
                                            _15076 = _15077;
                                        }
                                        _15080 = _15081;
                                        _15075 = _15076;
                                    }
                                    _15079 = _15080;
                                    _15074 = _15075;
                                }
                                float2 _4530 = float2(0.5) / _4461;
                                float2 _4533 = _4468 + _4530;
                                float2 _4539 = (_4468 + float2(0.03125)) - _4530;
                                float _4546 = _4284 * fast::clamp(fma(-_3079, 0.00048828125, 1.0), 0.0, 1.0);
                                int _15084;
                                if (_4546 > 0.300000011920928955078125)
                                {
                                    _15084 = 1;
                                }
                                else
                                {
                                    _15084 = (_4546 > 0.100000001490116119384765625) ? 2 : 4;
                                }
                                int _4559 = max(1, (_317._m18 / _15084));
                                float _15086;
                                _15086 = 0.0;
                                float _4633;
                                for (int _15085 = 0; _15085 < _4559; _15086 = _4633, _15085++)
                                {
                                    float3 _4605 = _4512 + (((_15074 * fma(_3671, _2281[_15085].x, -(_3669 * _2281[_15085].y))) - (_15079 * fma(_3669, _2281[_15085].x, _3671 * _2281[_15085].y))) * _4490);
                                    float3 _4777 = abs(_4605);
                                    float _4779 = _4777.x;
                                    float _4781 = _4777.y;
                                    bool _4782 = _4779 >= _4781;
                                    bool _4790;
                                    if (_4782)
                                    {
                                        _4790 = _4779 >= _4777.z;
                                    }
                                    else
                                    {
                                        _4790 = _4782;
                                    }
                                    float _15087;
                                    float _15092;
                                    float _15097;
                                    int _15102;
                                    if (_4790)
                                    {
                                        bool _4796 = _4605.x > 0.0;
                                        float _15088;
                                        if (_4796)
                                        {
                                            _15088 = -_4605.z;
                                        }
                                        else
                                        {
                                            _15088 = _4605.z;
                                        }
                                        _15102 = _4796 ? 0 : 1;
                                        _15097 = _4779;
                                        _15092 = -_4605.y;
                                        _15087 = _15088;
                                    }
                                    else
                                    {
                                        bool _4816 = _4781 >= _4779;
                                        bool _4824;
                                        if (_4816)
                                        {
                                            _4824 = _4781 >= _4777.z;
                                        }
                                        else
                                        {
                                            _4824 = _4816;
                                        }
                                        float _15089;
                                        float _15094;
                                        float _15099;
                                        int _15104;
                                        if (_4824)
                                        {
                                            bool _4830 = _4605.y > 0.0;
                                            float _15095;
                                            if (_4830)
                                            {
                                                _15095 = _4605.z;
                                            }
                                            else
                                            {
                                                _15095 = -_4605.z;
                                            }
                                            _15104 = _4830 ? 2 : 3;
                                            _15099 = _4781;
                                            _15094 = _15095;
                                            _15089 = _4605.x;
                                        }
                                        else
                                        {
                                            bool _4848 = _4605.z > 0.0;
                                            float _15091;
                                            if (_4848)
                                            {
                                                _15091 = _4605.x;
                                            }
                                            else
                                            {
                                                _15091 = -_4605.x;
                                            }
                                            _15104 = _4848 ? 4 : 5;
                                            _15099 = _4777.z;
                                            _15094 = -_4605.y;
                                            _15089 = _15091;
                                        }
                                        _15102 = _15104;
                                        _15097 = _15099;
                                        _15092 = _15094;
                                        _15087 = _15089;
                                    }
                                    float2 _4873 = (float2(_15087, _15092) / float2(2.0 * _15097)) + float2(0.5);
                                    _4873.y = 1.0 - _4873.y;
                                    float3 _4629 = float3(fast::clamp(fma(_4873, float2(0.03125), _4468), _4533, _4539), _4518);
                                    float _15107;
                                    do
                                    {
                                        if (_15102 == 0)
                                        {
                                            _15107 = spvDepthCast(_2014).sample_compare(_2014Smplr, _4629.xy, _4518);
                                            break;
                                        }
                                        else
                                        {
                                            if (_15102 == 1)
                                            {
                                                _15107 = spvDepthCast(_2025).sample_compare(_2025Smplr, _4629.xy, _4518);
                                                break;
                                            }
                                            else
                                            {
                                                if (_15102 == 2)
                                                {
                                                    _15107 = spvDepthCast(_2036).sample_compare(_2036Smplr, _4629.xy, _4518);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_15102 == 3)
                                                    {
                                                        _15107 = spvDepthCast(_2047).sample_compare(_2047Smplr, _4629.xy, _4518);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_15102 == 4)
                                                        {
                                                            _15107 = spvDepthCast(_2058).sample_compare(_2058Smplr, _4629.xy, _4518);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            _15107 = spvDepthCast(_2065).sample_compare(_2065Smplr, _4629.xy, _4518);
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
                                    _4633 = _15086 + _15107;
                                }
                                _15124 = _15086 / float(_4559);
                                break;
                            } while(false);
                            if (_15124 <= 0.0)
                            {
                                _15219 = _14689;
                                _15218 = _14686;
                                break;
                            }
                            _15219 = _14689 + ((_4398 * _15066) * _15124);
                            _15218 = _14686 + (((_4398 * _15124) * _14661.xyz) * powr(fast::max(0.0, dot(fast::normalize(_4298 + _3074), _14662)), _14661.w));
                            break;
                        } while(false);
                    }
                    _14688 = _14689;
                    _14685 = _14686;
                }
                else
                {
                    _14688 = float3(0.0);
                    _14685 = float3(0.0);
                }
                float3 _14684;
                float3 _14687;
                _14687 = _14688;
                _14684 = _14685;
                spvUnsafeArray<uint4, 4> _3949;
                float3 _15320;
                float3 _15321;
                for (int _14675 = 0; _14675 < _2696._m0; _14687 = _15321, _14684 = _15320, _14675++)
                {
                    _3949[0] = _2703._m0[0];
                    _3949[1] = _2703._m0[1];
                    _3949[2] = _2703._m0[2];
                    _3949[3] = _2703._m0[3];
                    if ((_3949[_14675 >> 7][(_14675 >> 5) & 3] & (1u << uint(_14675 & 31))) != 0u)
                    {
                        float3 _15038;
                        float3 _15039;
                        do
                        {
                            float3 _4999 = _2696._m1[_14675]._m0.xyz - _3069._m0;
                            float _5008 = fast::clamp(1.0 - (length(_4999) / _2696._m1[_14675]._m0.w), 0.0, 1.0);
                            if (_5008 <= 0.0)
                            {
                                _15039 = _14687;
                                _15038 = _14684;
                                break;
                            }
                            float3 _5022 = fast::normalize(_317._m2 * float4(_4999, 0.0)).xyz;
                            float _5037 = dot(_5022, _14662);
                            float _14886;
                            if ((((_991._m7 & 112) != int(0u)) || ((_991._m7 & 8) != int(0u))) || (_991._m14 != 0))
                            {
                                _14886 = abs(_5037);
                            }
                            else
                            {
                                _14886 = fast::max(0.0, _5037);
                            }
                            if ((_5008 * _14886) <= 0.0)
                            {
                                _15039 = _14687;
                                _15038 = _14684;
                                break;
                            }
                            float3 _5109 = (_2696._m1[_14675]._m1.xyz * _2696._m1[_14675]._m1.w) * _317._m13;
                            float3 _5122 = powr(fast::max(mix(float3(dot(_5109, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _5109, float3(_317._m14)) * _5008, float3(0.0)), float3(2.2000000476837158203125));
                            float _14944;
                            do
                            {
                                if (_2696._m1[_14675]._m2.x < 0.0)
                                {
                                    _14944 = 1.0;
                                    break;
                                }
                                float2 _5185 = float2(int2(_2014.get_width(), _2014.get_height()));
                                float2 _5192 = _2696._m1[_14675]._m2 / _5185;
                                float3 _5202 = _3069._m0 - _2696._m1[_14675]._m0.xyz;
                                float _5214 = ((_2696._m1[_14675]._m0.w * 3.0) * (length(_5202) / _2696._m1[_14675]._m0.w)) * 0.004999999888241291046142578125;
                                float3 _5236 = (_3069._m0 + ((_3069._m1 * _5214) * (1.0 - fast::max(dot(_3069._m1, fast::normalize(-_5202)), 0.0)))) - _2696._m1[_14675]._m0.xyz;
                                float _5242 = length(_5236) / _2696._m1[_14675]._m0.w;
                                float3 _5373 = abs(_5236);
                                float _5375 = _5373.x;
                                float _5377 = _5373.y;
                                bool _5378 = _5375 >= _5377;
                                bool _5386;
                                if (_5378)
                                {
                                    _5386 = _5375 >= _5373.z;
                                }
                                else
                                {
                                    _5386 = _5378;
                                }
                                int _14889;
                                if (_5386)
                                {
                                    _14889 = (_5236.x > 0.0) ? 0 : 1;
                                }
                                else
                                {
                                    bool _5412 = _5377 >= _5375;
                                    bool _5420;
                                    if (_5412)
                                    {
                                        _5420 = _5377 >= _5373.z;
                                    }
                                    else
                                    {
                                        _5420 = _5412;
                                    }
                                    int _14891;
                                    if (_5420)
                                    {
                                        _14891 = (_5236.y > 0.0) ? 2 : 3;
                                    }
                                    else
                                    {
                                        _14891 = (_5236.z > 0.0) ? 4 : 5;
                                    }
                                    _14889 = _14891;
                                }
                                float3 _14894;
                                float3 _14899;
                                if (_14889 == 0)
                                {
                                    _14899 = float3(0.0, -1.0, 0.0);
                                    _14894 = float3(0.0, 0.0, -1.0);
                                }
                                else
                                {
                                    float3 _14895;
                                    float3 _14900;
                                    if (_14889 == 1)
                                    {
                                        _14900 = float3(0.0, -1.0, 0.0);
                                        _14895 = float3(0.0, 0.0, 1.0);
                                    }
                                    else
                                    {
                                        float3 _14896;
                                        float3 _14901;
                                        if (_14889 == 2)
                                        {
                                            _14901 = float3(0.0, 0.0, 1.0);
                                            _14896 = float3(1.0, 0.0, 0.0);
                                        }
                                        else
                                        {
                                            bool _5484 = _14889 == 3;
                                            float3 _14897;
                                            if (_5484)
                                            {
                                                _14897 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                _14897 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_14889 == 4));
                                            }
                                            _14901 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_5484));
                                            _14896 = _14897;
                                        }
                                        _14900 = _14901;
                                        _14895 = _14896;
                                    }
                                    _14899 = _14900;
                                    _14894 = _14895;
                                }
                                float2 _5254 = float2(0.5) / _5185;
                                float2 _5257 = _5192 + _5254;
                                float2 _5263 = (_5192 + float2(0.03125)) - _5254;
                                float _5270 = _5008 * fast::clamp(fma(-_3079, 0.00048828125, 1.0), 0.0, 1.0);
                                int _14904;
                                if (_5270 > 0.300000011920928955078125)
                                {
                                    _14904 = 1;
                                }
                                else
                                {
                                    _14904 = (_5270 > 0.100000001490116119384765625) ? 2 : 4;
                                }
                                int _5283 = max(1, (_317._m18 / _14904));
                                float _14906;
                                _14906 = 0.0;
                                float _5357;
                                for (int _14905 = 0; _14905 < _5283; _14906 = _5357, _14905++)
                                {
                                    float3 _5329 = _5236 + (((_14894 * fma(_3671, _2281[_14905].x, -(_3669 * _2281[_14905].y))) - (_14899 * fma(_3669, _2281[_14905].x, _3671 * _2281[_14905].y))) * _5214);
                                    float3 _5501 = abs(_5329);
                                    float _5503 = _5501.x;
                                    float _5505 = _5501.y;
                                    bool _5506 = _5503 >= _5505;
                                    bool _5514;
                                    if (_5506)
                                    {
                                        _5514 = _5503 >= _5501.z;
                                    }
                                    else
                                    {
                                        _5514 = _5506;
                                    }
                                    float _14907;
                                    float _14912;
                                    float _14917;
                                    int _14922;
                                    if (_5514)
                                    {
                                        bool _5520 = _5329.x > 0.0;
                                        float _14908;
                                        if (_5520)
                                        {
                                            _14908 = -_5329.z;
                                        }
                                        else
                                        {
                                            _14908 = _5329.z;
                                        }
                                        _14922 = _5520 ? 0 : 1;
                                        _14917 = _5503;
                                        _14912 = -_5329.y;
                                        _14907 = _14908;
                                    }
                                    else
                                    {
                                        bool _5540 = _5505 >= _5503;
                                        bool _5548;
                                        if (_5540)
                                        {
                                            _5548 = _5505 >= _5501.z;
                                        }
                                        else
                                        {
                                            _5548 = _5540;
                                        }
                                        float _14909;
                                        float _14914;
                                        float _14919;
                                        int _14924;
                                        if (_5548)
                                        {
                                            bool _5554 = _5329.y > 0.0;
                                            float _14915;
                                            if (_5554)
                                            {
                                                _14915 = _5329.z;
                                            }
                                            else
                                            {
                                                _14915 = -_5329.z;
                                            }
                                            _14924 = _5554 ? 2 : 3;
                                            _14919 = _5505;
                                            _14914 = _14915;
                                            _14909 = _5329.x;
                                        }
                                        else
                                        {
                                            bool _5572 = _5329.z > 0.0;
                                            float _14911;
                                            if (_5572)
                                            {
                                                _14911 = _5329.x;
                                            }
                                            else
                                            {
                                                _14911 = -_5329.x;
                                            }
                                            _14924 = _5572 ? 4 : 5;
                                            _14919 = _5501.z;
                                            _14914 = -_5329.y;
                                            _14909 = _14911;
                                        }
                                        _14922 = _14924;
                                        _14917 = _14919;
                                        _14912 = _14914;
                                        _14907 = _14909;
                                    }
                                    float2 _5597 = (float2(_14907, _14912) / float2(2.0 * _14917)) + float2(0.5);
                                    _5597.y = 1.0 - _5597.y;
                                    float3 _5353 = float3(fast::clamp(fma(_5597, float2(0.03125), _5192), _5257, _5263), _5242);
                                    float _14927;
                                    do
                                    {
                                        if (_14922 == 0)
                                        {
                                            _14927 = spvDepthCast(_2014).sample_compare(_2014Smplr, _5353.xy, _5242);
                                            break;
                                        }
                                        else
                                        {
                                            if (_14922 == 1)
                                            {
                                                _14927 = spvDepthCast(_2025).sample_compare(_2025Smplr, _5353.xy, _5242);
                                                break;
                                            }
                                            else
                                            {
                                                if (_14922 == 2)
                                                {
                                                    _14927 = spvDepthCast(_2036).sample_compare(_2036Smplr, _5353.xy, _5242);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_14922 == 3)
                                                    {
                                                        _14927 = spvDepthCast(_2047).sample_compare(_2047Smplr, _5353.xy, _5242);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_14922 == 4)
                                                        {
                                                            _14927 = spvDepthCast(_2058).sample_compare(_2058Smplr, _5353.xy, _5242);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            _14927 = spvDepthCast(_2065).sample_compare(_2065Smplr, _5353.xy, _5242);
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
                                    _5357 = _14906 + _14927;
                                }
                                _14944 = _14906 / float(_5283);
                                break;
                            } while(false);
                            if (_14944 <= 0.0)
                            {
                                _15039 = _14687;
                                _15038 = _14684;
                                break;
                            }
                            _15039 = _14687 + ((_5122 * _14886) * _14944);
                            _15038 = _14684 + (((_5122 * _14944) * _14661.xyz) * powr(fast::max(0.0, dot(fast::normalize(_5022 + _3074), _14662)), _14661.w));
                            break;
                        } while(false);
                        _15321 = _15039;
                        _15320 = _15038;
                    }
                    else
                    {
                        _15321 = _14687;
                        _15320 = _14684;
                    }
                }
                float3 _14738;
                do
                {
                    float4 _5773 = _1352.sample(_1352Smplr, _3069._m7);
                    float3 _5781 = ((_5773.xyz * 2.0) - float3(1.0)) * _317._m15;
                    float _5699 = length(_5781);
                    if (_5699 == 0.0)
                    {
                        _14738 = _14687;
                        break;
                    }
                    float _5725 = _5699 * ((dot(_3069._m3, fast::normalize(float3x3(_317._m2[0].xyz, _317._m2[1].xyz, _317._m2[2].xyz) * _5781)) < (-0.25)) ? 0.25 : 1.0);
                    if (_5725 == 0.0)
                    {
                        _14738 = _14687;
                        break;
                    }
                    float3 _5741 = (_3069._m0 * 0.0500000007450580596923828125) + float3(float(_317._m11) * 0.0005000000237487256526947021484375);
                    float3 _5796 = floor(_5741);
                    float3 _5799 = _5741 - _5796;
                    float3 _5807 = (_5799 * _5799) * (float3(3.0) - (_5799 * 2.0));
                    float3 _5881 = fract(_5796 * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _5890 = _5881 + float3(dot(_5881, _5881.yxz + float3(19.1900005340576171875)));
                    float _5892 = _5890.x;
                    float _5894 = _5890.y;
                    float _5897 = _5890.z;
                    float3 _5924 = fract((_5796 + float3(1.0, 0.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _5933 = _5924 + float3(dot(_5924, _5924.yxz + float3(19.1900005340576171875)));
                    float _5935 = _5933.x;
                    float _5937 = _5933.y;
                    float _5940 = _5933.z;
                    float _5821 = _5807.x;
                    float3 _5967 = fract((_5796 + float3(0.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _5976 = _5967 + float3(dot(_5967, _5967.yxz + float3(19.1900005340576171875)));
                    float _5978 = _5976.x;
                    float _5980 = _5976.y;
                    float _5983 = _5976.z;
                    float3 _6010 = fract((_5796 + float3(1.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6019 = _6010 + float3(dot(_6010, _6010.yxz + float3(19.1900005340576171875)));
                    float _6021 = _6019.x;
                    float _6023 = _6019.y;
                    float _6026 = _6019.z;
                    float _5839 = _5807.z;
                    float3 _6053 = fract((_5796 + float3(0.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6062 = _6053 + float3(dot(_6053, _6053.yxz + float3(19.1900005340576171875)));
                    float _6064 = _6062.x;
                    float _6066 = _6062.y;
                    float _6069 = _6062.z;
                    float3 _6096 = fract((_5796 + float3(1.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6105 = _6096 + float3(dot(_6096, _6096.yxz + float3(19.1900005340576171875)));
                    float _6107 = _6105.x;
                    float _6109 = _6105.y;
                    float _6112 = _6105.z;
                    float3 _6139 = fract((_5796 + float3(0.0, 1.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6148 = _6139 + float3(dot(_6139, _6139.yxz + float3(19.1900005340576171875)));
                    float _6150 = _6148.x;
                    float _6152 = _6148.y;
                    float _6155 = _6148.z;
                    float3 _6182 = fract((_5796 + float3(1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6191 = _6182 + float3(dot(_6182, _6182.yxz + float3(19.1900005340576171875)));
                    float _6193 = _6191.x;
                    float _6195 = _6191.y;
                    float _6198 = _6191.z;
                    float _5876 = mix(mix(mix(dot(_5799, float3(-1.0) + (fract(float3((_5892 + _5894) * _5897, (_5892 + _5897) * _5894, (_5894 + _5897) * _5892)) * 2.0)), dot(_5799 - float3(1.0, 0.0, 0.0), float3(-1.0) + (fract(float3((_5935 + _5937) * _5940, (_5935 + _5940) * _5937, (_5937 + _5940) * _5935)) * 2.0)), _5821), mix(dot(_5799 - float3(0.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_5978 + _5980) * _5983, (_5978 + _5983) * _5980, (_5980 + _5983) * _5978)) * 2.0)), dot(_5799 - float3(1.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_6021 + _6023) * _6026, (_6021 + _6026) * _6023, (_6023 + _6026) * _6021)) * 2.0)), _5821), _5839), mix(mix(dot(_5799 - float3(0.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_6064 + _6066) * _6069, (_6064 + _6069) * _6066, (_6066 + _6069) * _6064)) * 2.0)), dot(_5799 - float3(1.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_6107 + _6109) * _6112, (_6107 + _6112) * _6109, (_6109 + _6112) * _6107)) * 2.0)), _5821), mix(dot(_5799 - float3(0.0, 1.0, 1.0), float3(-1.0) + (fract(float3((_6150 + _6152) * _6155, (_6150 + _6155) * _6152, (_6152 + _6155) * _6150)) * 2.0)), dot(_5799 - float3(1.0), float3(-1.0) + (fract(float3((_6193 + _6195) * _6198, (_6193 + _6198) * _6195, (_6195 + _6198) * _6193)) * 2.0)), _5821), _5839), _5807.y);
                    _14738 = _14687 + fast::max(float3(0.0), ((_4105 + _14687) * _5725) * fast::clamp(powr(1.019999980926513671875 - abs(_5876), 5.0), 0.0, 1.0));
                    break;
                } while(false);
                float3 _3683 = float3(_3649);
                _14744 = mix(_4105, _3069._m9, _3683);
                _14743 = mix(_14738, _3069._m10, _3683);
                _14742 = _14684 * (1.0 - _3649);
            }
            else
            {
                _14744 = _3069._m9;
                _14743 = _3069._m10;
                _14742 = float3(0.0);
            }
            bool _6243 = (_991._m7 & 112) != int(0u);
            bool _6247 = (_991._m7 & 8) != int(0u);
            bool _6250 = _991._m14 != 0;
            float3 _14757;
            float3 _14758;
            _14758 = _14743;
            _14757 = _14742;
            float3 _15334;
            float3 _15335;
            float _15389;
            float _14800;
            for (int _14756 = 0; _14756 < _317._m27; _14800 = _15389, _14758 = _15335, _14757 = _15334, _14756++)
            {
                float3 _6270 = fast::normalize(_317._m2 * float4(_317._m29[_14756]._m0.xyz, 0.0)).xyz;
                float _6274 = dot(_6270, _14662);
                float _14768;
                if ((_6243 || _6247) || _6250)
                {
                    _14768 = abs(_6274);
                }
                else
                {
                    _14768 = fast::max(0.0, _6274);
                }
                if (_14768 <= 0.0)
                {
                    _15389 = _14800;
                    _15335 = _14758;
                    _15334 = _14757;
                    continue;
                }
                float _14815;
                if (_317._m29[_14756]._m5 > 0.0)
                {
                    float _6389 = mix(1.0, _1545.sample(_1545Smplr, (((_3069._m0.xy + (_317._m41.xy * (_317._m41.z - _3069._m0.z))) - _317._m40.xy) * _317._m40.zw), level(0.0)).x, _317._m29[_14756]._m5 * fast::clamp(fma(-(_3069._m0.z - _317._m41.z), _317._m41.w, 1.0), 0.0, 1.0));
                    if (_6389 <= 0.0)
                    {
                        _15389 = _14800;
                        _15335 = _14758;
                        _15334 = _14757;
                        continue;
                    }
                    _14815 = _6389;
                }
                else
                {
                    _14815 = 1.0;
                }
                float3 _6310 = fast::normalize(_3069._m1);
                float _14795;
                do
                {
                    if (_317._m29[_14756]._m3 == 0)
                    {
                        _14795 = 1.0;
                        break;
                    }
                    float2 _6441 = float2(1.0) / float2(int3(_1660.get_width(), _1660.get_height(), _1660.get_array_size()).xy);
                    bool _14787;
                    float _14796;
                    int _14771 = 0;
                    for (;;)
                    {
                        if (_14771 < _317._m29[_14756]._m3)
                        {
                            int _6524 = _14771 / 4;
                            int _6526 = spvSMod(_14771, 4);
                            float4 _6542 = _317._m29[_14756]._m7[_14771] * float4(_3069._m0 + (_6310 * _317._m29[_14756]._m2[_6524][_6526]), 1.0);
                            float _6546 = fma(_6542.x, 0.5, 0.5);
                            float _6550 = fma(-_6542.y, 0.5, 0.5);
                            float _6552 = _6542.z;
                            float3 _6553 = float3(_6546, _6550, _6552);
                            float _15431 = -_6441.x;
                            float _6570 = fma(_15431, 2.0, fast::min(fast::min(_6546, _6550), fast::min(1.0 - _6546, 1.0 - _6550)));
                            if (!(_6570 >= 0.0))
                            {
                                _14771++;
                                continue;
                            }
                            float _6618 = float(_317._m29[_14756]._m4 + _14771);
                            int _14772;
                            float _14773;
                            _14773 = 0.0;
                            _14772 = -1;
                            float _14794;
                            for (; _14772 <= 1; _14773 = _14794, _14772++)
                            {
                                _14794 = _14773;
                                for (int _14792 = -1; _14792 <= 1; )
                                {
                                    float4 _6645 = float4(fma(float2(float(_14772), float(_14792)), _6441, _6553.xy), _6618, _6552);
                                    _14794 += spvDepthCast(_1660).sample_compare(_1660Smplr, _6645.xy, uint(rint(_6645.z)), _6552);
                                    _14792++;
                                    continue;
                                }
                            }
                            float _6659 = _14773 * 0.111111111938953399658203125;
                            int _6590 = _14771 + 1;
                            bool _6596 = _317._m29[_14756]._m6 > 0.0;
                            float _14774;
                            if ((_6590 == _317._m29[_14756]._m3) && _6596)
                            {
                                _14774 = mix(1.0, _6659, fast::clamp(_6570 / _317._m29[_14756]._m6, 0.0, 1.0));
                            }
                            else
                            {
                                _14774 = _6659;
                            }
                            float _6466 = _6570 * 10.0;
                            bool _6468 = _6466 < 1.0;
                            bool _6475;
                            if (_6468)
                            {
                                _6475 = _6590 < _317._m29[_14756]._m3;
                            }
                            else
                            {
                                _6475 = _6468;
                            }
                            float _14784;
                            if (_6475)
                            {
                                float4 _6684 = _317._m29[_14756]._m7[_6590] * float4(_3069._m0 + (_6310 * _317._m29[_14756]._m2[_6590 / 4][spvSMod(_6590, 4)]), 1.0);
                                float _6688 = fma(_6684.x, 0.5, 0.5);
                                float _6692 = fma(-_6684.y, 0.5, 0.5);
                                float _6694 = _6684.z;
                                float3 _6695 = float3(_6688, _6692, _6694);
                                float _6712 = fma(_15431, 2.0, fast::min(fast::min(_6688, _6692), fast::min(1.0 - _6688, 1.0 - _6692)));
                                float _14785;
                                if (_6712 >= 0.0)
                                {
                                    float _6760 = float(_317._m29[_14756]._m4 + _6590);
                                    int _14779;
                                    float _14780;
                                    _14780 = 0.0;
                                    _14779 = -1;
                                    float _14791;
                                    for (; _14779 <= 1; _14780 = _14791, _14779++)
                                    {
                                        _14791 = _14780;
                                        for (int _14789 = -1; _14789 <= 1; )
                                        {
                                            float4 _6787 = float4(fma(float2(float(_14779), float(_14789)), _6441, _6695.xy), _6760, _6694);
                                            _14791 += spvDepthCast(_1660).sample_compare(_1660Smplr, _6787.xy, uint(rint(_6787.z)), _6694);
                                            _14789++;
                                            continue;
                                        }
                                    }
                                    float _6801 = _14780 * 0.111111111938953399658203125;
                                    float _14781;
                                    if (((_14771 + 2) == _317._m29[_14756]._m3) && _6596)
                                    {
                                        _14781 = mix(1.0, _6801, fast::clamp(_6712 / _317._m29[_14756]._m6, 0.0, 1.0));
                                    }
                                    else
                                    {
                                        _14781 = _6801;
                                    }
                                    _14785 = mix(_14781, _14774, _6466);
                                }
                                else
                                {
                                    float _14786;
                                    if (_6596)
                                    {
                                        _14786 = mix(1.0, _14774, _6466);
                                    }
                                    else
                                    {
                                        _14786 = _14774;
                                    }
                                    _14785 = _14786;
                                }
                                _14784 = _14785;
                            }
                            else
                            {
                                _14784 = _14774;
                            }
                            _14796 = _14784;
                            _14787 = true;
                            break;
                        }
                        else
                        {
                            _14796 = _14800;
                            _14787 = false;
                            break;
                        }
                    }
                    if (_14787)
                    {
                        _14795 = _14796;
                        break;
                    }
                    _14795 = 1.0;
                    break;
                } while(false);
                float _6316 = _14815 * _14795;
                if (_6316 <= 0.0)
                {
                    _15389 = _14795;
                    _15335 = _14758;
                    _15334 = _14757;
                    continue;
                }
                float3 _6821 = (_317._m29[_14756]._m1.xyz * _317._m29[_14756]._m1.w) * _317._m13;
                float3 _6834 = powr(fast::max(mix(float3(dot(_6821, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _6821, float3(_317._m14)), float3(0.0)), float3(2.2000000476837158203125));
                _15389 = _14795;
                _15335 = _14758 + ((_6834 * _14768) * _6316);
                _15334 = _14757 + (((_6834 * _6316) * _14661.xyz) * powr(fast::max(0.0, dot(fast::normalize(_6270 + _3074), _14662)), _14661.w));
            }
            float4 _3224 = out.m_3063;
            float3 _6882 = powr(fast::max(fma(powr(fast::max(_3224.xyz, float3(0.0)), float3(2.2000000476837158203125)), (_14744 * fma(-in.m_3026, _317._m16, 1.0)) + _14758, _14757), float3(0.0)), float3(0.4545454680919647216796875));
            out.m_3063.x = _6882.x;
            out.m_3063.y = _6882.y;
            out.m_3063.z = _6882.z;
            float4 _3237 = out.m_3063;
            float _6890 = _317._m6.w * _317._m34;
            float3 _6965 = -(transpose(float3x3(_317._m2[0].xyz, _317._m2[1].xyz, _317._m2[2].xyz)) * _317._m2[3].xyz);
            float _6917 = _6965.z;
            float _6921 = fast::min(_6917, _3069._m0.z);
            float _6925 = fast::max(_6917, _3069._m0.z);
            float _6928 = _6925 - _6921;
            float _14759;
            if (_6928 > 1.0)
            {
                _14759 = fma(_317._m37, exp((-fast::max(fast::max(_6921, _317._m35) - _317._m35, 0.0)) / _317._m37) - exp((-fast::max(fast::max(_6925, _317._m35) - _317._m35, 0.0)) / _317._m37), fast::min(_6925, _317._m35) - fast::min(_6921, _317._m35)) / _6928;
            }
            else
            {
                _14759 = exp((-fast::max(fma(0.5, _6921 + _6925, -_317._m35), 0.0)) / _317._m37);
            }
            float3 _3250 = mix(_3237.xyz, _317._m6.xyz, float3(_6890 * smoothstep(_317._m7.x, fast::max(_317._m7.y, _317._m7.x + 1.0), _3079 * mix(_14759, 1.0, _317._m36))));
            out.m_3063.x = _3250.x;
            out.m_3063.y = _3250.y;
            out.m_3063.z = _3250.z;
            float _14764;
            do
            {
                if (_317._m6.w <= 0.0)
                {
                    _14764 = 0.0;
                    break;
                }
                float _14760;
                do
                {
                    if (_317._m28.y <= 0.0)
                    {
                        _14760 = 0.0;
                        break;
                    }
                    _14760 = smoothstep(_317._m28.x, fast::max(_317._m28.y, _317._m28.x + 1.0), distance(_6965, _3069._m0));
                    break;
                } while(false);
                float _14763;
                do
                {
                    if (_317._m7.w <= 0.0)
                    {
                        _14763 = 0.0;
                        break;
                    }
                    float _14762;
                    _14762 = 0.0;
                    for (int _14761 = 0; _14761 < 16; )
                    {
                        float2 _7132 = mix(_6965.xy, _3069._m0.xy, float2((float(_14761) + 0.5) * 0.0625));
                        float2 _7143 = fast::min(_7132 - _317._m8.xy, _317._m8.zw - _7132);
                        _14762 += (1.0 - smoothstep(0.0, _317._m7.w, fast::min(_7143.x, _7143.y)));
                        _14761++;
                        continue;
                    }
                    _14763 = 1.0 - exp(-(((_14762 * 0.375) * distance(_6965.xy, _3069._m0.xy)) / _317._m7.w));
                    break;
                } while(false);
                _14764 = _317._m6.w * fast::max(_14760, _14763);
                break;
            } while(false);
            if (_14764 > 0.0)
            {
                float4 _3266 = out.m_3063;
                float3 _7183 = fast::normalize(_3069._m0 - _6965);
                float4 _7217 = _890.sample(_890Smplr, float3(-_7183.x, _7183.yz));
                float _7240 = fast::max(dot(_7183, _317._m31.xyz), 0.0);
                float _7244 = 1.0 - abs(_7183.z);
                float _14766;
                do
                {
                    if (_317._m7.z <= 0.0)
                    {
                        _14766 = 0.0;
                        break;
                    }
                    float3 _7299 = fast::normalize(_7183);
                    float _7301 = _7299.z;
                    float _14765;
                    if (_7301 > 0.0)
                    {
                        _14765 = fast::clamp(fma(_317._m37, exp((-fast::max(fast::max(_6917, _317._m35) - _317._m35, 0.0)) / _317._m37), fast::max(_317._m35 - _6917, 0.0)) / (_7301 * _317._m7.y), 0.0, 1.0);
                    }
                    else
                    {
                        _14765 = 1.0;
                    }
                    _14766 = (_6890 * (1.0 - smoothstep(0.0, _317._m7.z, _7301))) * mix(_14765, 1.0, _317._m36);
                    break;
                } while(false);
                float3 _3274 = mix(_3266.xyz, mix(fma(_7217.xyz, _317._m30.xyz, _317._m33.xyz * fma((((_7240 * _7240) * _7240) * _7240) * _7244, _7244, 0.5 * powr(_7240, 64.0))), _317._m6.xyz, float3(fast::max(_14766, _317._m6.w * _317._m30.w))), float3(_14764));
                out.m_3063.x = _3274.x;
                out.m_3063.y = _3274.y;
                out.m_3063.z = _3274.z;
            }
        }
        else
        {
            float4 _13862;
            if ((_991._m14 & 33554432) == 33554432)
            {
                float3 _7432 = -(transpose(float3x3(_317._m2[0].xyz, _317._m2[1].xyz, _317._m2[2].xyz)) * _317._m2[3].xyz);
                float3 _7387 = fast::normalize(_3069._m0 - _7432);
                float3 _7392 = faceforward(fast::normalize(_3069._m1), _7387, _3069._m1);
                float _7397 = fast::clamp(1.0 + dot(_7392, _7387), 0.0, 1.0);
                float3 _7400 = reflect(_7387, _7392);
                float4 _7448 = _890.sample(_890Smplr, float3(-_7400.x, _7400.yz));
                float _7471 = fast::max(dot(_7400, _317._m31.xyz), 0.0);
                float _7475 = 1.0 - abs(_7400.z);
                float _13861;
                do
                {
                    if (_317._m7.z <= 0.0)
                    {
                        _13861 = 0.0;
                        break;
                    }
                    float3 _7530 = fast::normalize(_7400);
                    float _7532 = _7530.z;
                    float _13860;
                    if (_7532 > 0.0)
                    {
                        float _7536 = _7432.z;
                        _13860 = fast::clamp(fma(_317._m37, exp((-fast::max(fast::max(_7536, _317._m35) - _317._m35, 0.0)) / _317._m37), fast::max(_317._m35 - _7536, 0.0)) / (_7532 * _317._m7.y), 0.0, 1.0);
                    }
                    else
                    {
                        _13860 = 1.0;
                    }
                    _13861 = ((_317._m6.w * _317._m34) * (1.0 - smoothstep(0.0, _317._m7.z, _7532))) * mix(_13860, 1.0, _317._m36);
                    break;
                } while(false);
                _13862 = float4(mix(fma(_7448.xyz, _317._m30.xyz, _317._m33.xyz * fma((((_7471 * _7471) * _7471) * _7471) * _7475, _7475, 0.5 * powr(_7471, 64.0))), _317._m6.xyz, float3(fast::max(_13861, _317._m6.w * _317._m30.w))), mix(0.07999999821186065673828125, 1.0, (((_7397 * _7397) * _7397) * _7397) * _7397)) * _3069._m8;
            }
            else
            {
                float4 _13859;
                do
                {
                    if ((_991._m14 & 2048) == 2048)
                    {
                        _13859 = mix(_1106.sample(_1106Smplr, _3069._m6), _1110.sample(_1110Smplr, _3069._m6), float4(_991._m21));
                        break;
                    }
                    _13859 = _1106.sample(_1106Smplr, _3069._m6);
                    break;
                } while(false);
                _13862 = _13859 * _3069._m8;
            }
            float4 _13865;
            if (_317._m26 == 2)
            {
                float3 _13863;
                do
                {
                    int3 _7694 = clamp(int3(floor(fma(_3069._m0 - _317._m5._m0.xyz, float3(0.03125), float3(0.001000000047497451305389404296875)))), int3(0), int3(_317._m5._m3.xyz) - int3(1));
                    int _7721 = (((((_7694.z * int(_317._m5._m3.y)) + _7694.y) * int(_317._m5._m3.x)) + _7694.x) * 2) + 1;
                    if (_1278._m0[_7721] < 3)
                    {
                        _13863 = float3(0.0, 0.20000000298023223876953125, 1.0);
                        break;
                    }
                    else
                    {
                        if (_1278._m0[_7721] < 6)
                        {
                            _13863 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                            break;
                        }
                        else
                        {
                            if (_1278._m0[_7721] < 9)
                            {
                                _13863 = float3(1.0, 0.60000002384185791015625, 0.0);
                                break;
                            }
                        }
                    }
                    _13863 = float3(1.0, 0.100000001490116119384765625, 0.0);
                    break;
                } while(false);
                float3 _7643 = _13863 * (0.5 + dot(_13862.xyz, float3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625)));
                float4 _13599 = _13862;
                _13599.x = _7643.x;
                _13599.y = _7643.y;
                _13599.z = _7643.z;
                _13865 = _13599;
            }
            else
            {
                _13865 = _13862;
            }
            out.m_3063 = _13865;
            if ((_991._m14 & 65536) == 65536)
            {
                float _7757 = fast::clamp((_3079 - _317._m17) * 0.0078125, 0.0, 1.0);
                bool _7762 = _7757 < 1.0;
                float4 _13986;
                float3 _13987;
                if ((_317._m27 > 0) || _7762)
                {
                    float4 _13980;
                    float3 _13981;
                    if ((_991._m14 & 131072) == 131072)
                    {
                        _13981 = fast::normalize(_3069._m3);
                        _13980 = float4(_13865.xyz, powr(1.0 + _991._m11, 4.0));
                    }
                    else
                    {
                        float3 _7894 = float3(_3069._m6, 1.0);
                        float3 _7905 = float3(_991._m9, _991._m9, 1.0);
                        float3 _7929 = float3(_3069._m6, 2.0);
                        float4 _7930 = _967.sample(_967Smplr, _7929.xy, uint(rint(_7929.z)));
                        float2 _7962;
                        _7962.x = _967.calculate_clamped_lod(_967Smplr, _3069._m6);
                        _7962.y = _967.calculate_unclamped_lod(_967Smplr, _3069._m6);
                        float _7984 = powr(fma(_991._m11, _7930.w, 1.0), 4.0);
                        _13981 = fast::normalize(float3x3(_3069._m4, _3069._m5, _3069._m3) * (((_967.sample(_967Smplr, _7894.xy, uint(rint(_7894.z))).xyz * 2.0) - float3(1.0)) * _7905));
                        _13980 = float4(_7930.xyz * _991._m10, _7984 * fast::min(1.0 / fma(_7984, (1.0 / fast::clamp(length(((_967.sample(_967Smplr, _7894.xy, uint(rint(_7894.z)), level(0.0)).xyz * 2.0) - float3(1.0)) * _7905), 0.0, 1.0)) - 1.0, 1.0), 1.0 / fma(_7984, (1.0 / fast::clamp(length(((_967.sample(_967Smplr, _7894.xy, uint(rint(_7894.z)), level(fast::max(1.0, _7962.x))).xyz * 2.0) - float3(1.0)) * _7905), 0.0, 1.0)) - 1.0, 1.0)));
                    }
                    float3 _8036 = powr(fast::max(_13980.xyz, float3(0.0)), float3(2.2000000476837158203125));
                    float4 _13614 = _13980;
                    _13614.x = _8036.x;
                    _13614.y = _8036.y;
                    _13614.z = _8036.z;
                    _13987 = _13981;
                    _13986 = _13614;
                }
                else
                {
                    _13987 = _13886;
                    _13986 = _13908;
                }
                float3 _14067;
                float3 _14068;
                float3 _14069;
                if (_7762)
                {
                    float _8044 = fract(sin(dot(_3069._m0, float3(12.98980045318603515625, 78.233001708984375, 45.16400146484375))) * 43758.546875) * 6.28318500518798828125;
                    float _7777 = sin(_8044);
                    float _7779 = cos(_8044);
                    float3 _8159 = fast::normalize(_3069._m1);
                    float _8181 = fma(0.5, _8159.z, 0.5);
                    float4 _8218 = _1367.sample(_1367Smplr, _3069._m7);
                    float _8190 = fast::max(0.25, _8218.y) * fma(-_8218.x, _317._m16, 1.0);
                    float3 _13998;
                    _13998 = float3(0.0);
                    for (int _13997 = 0; _13997 < _317._m27; )
                    {
                        float3 _8278 = (_317._m29[_13997]._m1.xyz * _317._m29[_13997]._m1.w) * _317._m13;
                        _13998 += (powr(fast::max(mix(float3(dot(_8278, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _8278, float3(_317._m14)), float3(0.0)), float3(2.2000000476837158203125)) * fast::max(_317._m29[_13997]._m0.z, 0.0));
                        _13997++;
                        continue;
                    }
                    float3 _8213 = (powr(fast::max((powr(float3(2.0) + _890.sample(_890Smplr, _8159, level(6.0)).xyz, float3(2.0)) * float3(_317._m12)) * _8190, float3(0.0)), float3(2.2000000476837158203125)) * mix(0.5, 1.0, _8181)) + (((_13998 * float3(0.1500000059604644775390625, 0.1599999964237213134765625, 0.0900000035762786865234375)) * powr(fast::max(float3(_8190), float3(0.0)), float3(2.2000000476837158203125))) * (1.0 - _8181));
                    float3 _14010;
                    float3 _14013;
                    if (_317._m23 == 0)
                    {
                        int3 _8319 = clamp(int3(floor(fma(_3069._m0 - _317._m5._m0.xyz, float3(0.03125), float3(0.001000000047497451305389404296875)))), int3(0), int3(_317._m5._m3.xyz) - int3(1));
                        int _8340 = ((((_8319.z * int(_317._m5._m3.y)) + _8319.y) * int(_317._m5._m3.x)) + _8319.x) * 2;
                        int _8346 = _8340 + 1;
                        float3 _14011;
                        float3 _14014;
                        _14014 = float3(0.0);
                        _14011 = float3(0.0);
                        float3 _14557;
                        float3 _14558;
                        for (int _13999 = 0; _13999 < _1278._m0[_8346]; _14014 = _14558, _14011 = _14557, _13999++)
                        {
                            int _8089 = _1278._m0[_8340] + _13999;
                            do
                            {
                                float3 _8383 = _2666._m1[_1295._m0[_8089]]._m0.xyz - _3069._m0;
                                float _8392 = fast::clamp(1.0 - (length(_8383) / _2666._m1[_1295._m0[_8089]]._m0.w), 0.0, 1.0);
                                if (_8392 <= 0.0)
                                {
                                    _14558 = _14014;
                                    _14557 = _14011;
                                    break;
                                }
                                float3 _8406 = fast::normalize(_317._m2 * float4(_8383, 0.0)).xyz;
                                float _8421 = dot(_8406, _13987);
                                float _14405;
                                if ((((_991._m7 & 112) != int(0u)) || ((_991._m7 & 8) != int(0u))) || (_991._m14 != 0))
                                {
                                    _14405 = abs(_8421);
                                }
                                else
                                {
                                    _14405 = fast::max(0.0, _8421);
                                }
                                if ((_8392 * _14405) <= 0.0)
                                {
                                    _14558 = _14014;
                                    _14557 = _14011;
                                    break;
                                }
                                float3 _8493 = (_2666._m1[_1295._m0[_8089]]._m1.xyz * _2666._m1[_1295._m0[_8089]]._m1.w) * _317._m13;
                                float3 _8506 = powr(fast::max(mix(float3(dot(_8493, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _8493, float3(_317._m14)) * _8392, float3(0.0)), float3(2.2000000476837158203125));
                                float _14463;
                                do
                                {
                                    if (_2666._m1[_1295._m0[_8089]]._m2.x < 0.0)
                                    {
                                        _14463 = 1.0;
                                        break;
                                    }
                                    float2 _8569 = float2(int2(_2014.get_width(), _2014.get_height()));
                                    float2 _8576 = _2666._m1[_1295._m0[_8089]]._m2 / _8569;
                                    float3 _8586 = _3069._m0 - _2666._m1[_1295._m0[_8089]]._m0.xyz;
                                    float _8598 = ((_2666._m1[_1295._m0[_8089]]._m0.w * 3.0) * (length(_8586) / _2666._m1[_1295._m0[_8089]]._m0.w)) * 0.004999999888241291046142578125;
                                    float3 _8620 = (_3069._m0 + ((_3069._m1 * _8598) * (1.0 - fast::max(dot(_3069._m1, fast::normalize(-_8586)), 0.0)))) - _2666._m1[_1295._m0[_8089]]._m0.xyz;
                                    float _8626 = length(_8620) / _2666._m1[_1295._m0[_8089]]._m0.w;
                                    float3 _8757 = abs(_8620);
                                    float _8759 = _8757.x;
                                    float _8761 = _8757.y;
                                    bool _8762 = _8759 >= _8761;
                                    bool _8770;
                                    if (_8762)
                                    {
                                        _8770 = _8759 >= _8757.z;
                                    }
                                    else
                                    {
                                        _8770 = _8762;
                                    }
                                    int _14408;
                                    if (_8770)
                                    {
                                        _14408 = (_8620.x > 0.0) ? 0 : 1;
                                    }
                                    else
                                    {
                                        bool _8796 = _8761 >= _8759;
                                        bool _8804;
                                        if (_8796)
                                        {
                                            _8804 = _8761 >= _8757.z;
                                        }
                                        else
                                        {
                                            _8804 = _8796;
                                        }
                                        int _14410;
                                        if (_8804)
                                        {
                                            _14410 = (_8620.y > 0.0) ? 2 : 3;
                                        }
                                        else
                                        {
                                            _14410 = (_8620.z > 0.0) ? 4 : 5;
                                        }
                                        _14408 = _14410;
                                    }
                                    float3 _14413;
                                    float3 _14418;
                                    if (_14408 == 0)
                                    {
                                        _14418 = float3(0.0, -1.0, 0.0);
                                        _14413 = float3(0.0, 0.0, -1.0);
                                    }
                                    else
                                    {
                                        float3 _14414;
                                        float3 _14419;
                                        if (_14408 == 1)
                                        {
                                            _14419 = float3(0.0, -1.0, 0.0);
                                            _14414 = float3(0.0, 0.0, 1.0);
                                        }
                                        else
                                        {
                                            float3 _14415;
                                            float3 _14420;
                                            if (_14408 == 2)
                                            {
                                                _14420 = float3(0.0, 0.0, 1.0);
                                                _14415 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                bool _8868 = _14408 == 3;
                                                float3 _14416;
                                                if (_8868)
                                                {
                                                    _14416 = float3(1.0, 0.0, 0.0);
                                                }
                                                else
                                                {
                                                    _14416 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_14408 == 4));
                                                }
                                                _14420 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_8868));
                                                _14415 = _14416;
                                            }
                                            _14419 = _14420;
                                            _14414 = _14415;
                                        }
                                        _14418 = _14419;
                                        _14413 = _14414;
                                    }
                                    float2 _8638 = float2(0.5) / _8569;
                                    float2 _8641 = _8576 + _8638;
                                    float2 _8647 = (_8576 + float2(0.03125)) - _8638;
                                    float _8654 = _8392 * fast::clamp(fma(-_3079, 0.00048828125, 1.0), 0.0, 1.0);
                                    int _14423;
                                    if (_8654 > 0.300000011920928955078125)
                                    {
                                        _14423 = 1;
                                    }
                                    else
                                    {
                                        _14423 = (_8654 > 0.100000001490116119384765625) ? 2 : 4;
                                    }
                                    int _8667 = max(1, (_317._m18 / _14423));
                                    float _14425;
                                    _14425 = 0.0;
                                    float _8741;
                                    for (int _14424 = 0; _14424 < _8667; _14425 = _8741, _14424++)
                                    {
                                        float3 _8713 = _8620 + (((_14413 * fma(_7779, _2281[_14424].x, -(_7777 * _2281[_14424].y))) - (_14418 * fma(_7777, _2281[_14424].x, _7779 * _2281[_14424].y))) * _8598);
                                        float3 _8885 = abs(_8713);
                                        float _8887 = _8885.x;
                                        float _8889 = _8885.y;
                                        bool _8890 = _8887 >= _8889;
                                        bool _8898;
                                        if (_8890)
                                        {
                                            _8898 = _8887 >= _8885.z;
                                        }
                                        else
                                        {
                                            _8898 = _8890;
                                        }
                                        float _14426;
                                        float _14431;
                                        float _14436;
                                        int _14441;
                                        if (_8898)
                                        {
                                            bool _8904 = _8713.x > 0.0;
                                            float _14427;
                                            if (_8904)
                                            {
                                                _14427 = -_8713.z;
                                            }
                                            else
                                            {
                                                _14427 = _8713.z;
                                            }
                                            _14441 = _8904 ? 0 : 1;
                                            _14436 = _8887;
                                            _14431 = -_8713.y;
                                            _14426 = _14427;
                                        }
                                        else
                                        {
                                            bool _8924 = _8889 >= _8887;
                                            bool _8932;
                                            if (_8924)
                                            {
                                                _8932 = _8889 >= _8885.z;
                                            }
                                            else
                                            {
                                                _8932 = _8924;
                                            }
                                            float _14428;
                                            float _14433;
                                            float _14438;
                                            int _14443;
                                            if (_8932)
                                            {
                                                bool _8938 = _8713.y > 0.0;
                                                float _14434;
                                                if (_8938)
                                                {
                                                    _14434 = _8713.z;
                                                }
                                                else
                                                {
                                                    _14434 = -_8713.z;
                                                }
                                                _14443 = _8938 ? 2 : 3;
                                                _14438 = _8889;
                                                _14433 = _14434;
                                                _14428 = _8713.x;
                                            }
                                            else
                                            {
                                                bool _8956 = _8713.z > 0.0;
                                                float _14430;
                                                if (_8956)
                                                {
                                                    _14430 = _8713.x;
                                                }
                                                else
                                                {
                                                    _14430 = -_8713.x;
                                                }
                                                _14443 = _8956 ? 4 : 5;
                                                _14438 = _8885.z;
                                                _14433 = -_8713.y;
                                                _14428 = _14430;
                                            }
                                            _14441 = _14443;
                                            _14436 = _14438;
                                            _14431 = _14433;
                                            _14426 = _14428;
                                        }
                                        float2 _8981 = (float2(_14426, _14431) / float2(2.0 * _14436)) + float2(0.5);
                                        _8981.y = 1.0 - _8981.y;
                                        float3 _8737 = float3(fast::clamp(fma(_8981, float2(0.03125), _8576), _8641, _8647), _8626);
                                        float _14446;
                                        do
                                        {
                                            if (_14441 == 0)
                                            {
                                                _14446 = spvDepthCast(_2014).sample_compare(_2014Smplr, _8737.xy, _8626);
                                                break;
                                            }
                                            else
                                            {
                                                if (_14441 == 1)
                                                {
                                                    _14446 = spvDepthCast(_2025).sample_compare(_2025Smplr, _8737.xy, _8626);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_14441 == 2)
                                                    {
                                                        _14446 = spvDepthCast(_2036).sample_compare(_2036Smplr, _8737.xy, _8626);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_14441 == 3)
                                                        {
                                                            _14446 = spvDepthCast(_2047).sample_compare(_2047Smplr, _8737.xy, _8626);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            if (_14441 == 4)
                                                            {
                                                                _14446 = spvDepthCast(_2058).sample_compare(_2058Smplr, _8737.xy, _8626);
                                                                break;
                                                            }
                                                            else
                                                            {
                                                                _14446 = spvDepthCast(_2065).sample_compare(_2065Smplr, _8737.xy, _8626);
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
                                        _8741 = _14425 + _14446;
                                    }
                                    _14463 = _14425 / float(_8667);
                                    break;
                                } while(false);
                                if (_14463 <= 0.0)
                                {
                                    _14558 = _14014;
                                    _14557 = _14011;
                                    break;
                                }
                                _14558 = _14014 + ((_8506 * _14405) * _14463);
                                _14557 = _14011 + (((_8506 * _14463) * _13986.xyz) * powr(fast::max(0.0, dot(fast::normalize(_8406 + _3074), _13987)), _13986.w));
                                break;
                            } while(false);
                        }
                        _14013 = _14014;
                        _14010 = _14011;
                    }
                    else
                    {
                        _14013 = float3(0.0);
                        _14010 = float3(0.0);
                    }
                    float3 _14009;
                    float3 _14012;
                    _14012 = _14013;
                    _14009 = _14010;
                    spvUnsafeArray<uint4, 4> _8057;
                    float3 _15247;
                    float3 _15248;
                    for (int _14000 = 0; _14000 < _2696._m0; _14012 = _15248, _14009 = _15247, _14000++)
                    {
                        _8057[0] = _2703._m0[0];
                        _8057[1] = _2703._m0[1];
                        _8057[2] = _2703._m0[2];
                        _8057[3] = _2703._m0[3];
                        if ((_8057[_14000 >> 7][(_14000 >> 5) & 3] & (1u << uint(_14000 & 31))) != 0u)
                        {
                            float3 _14377;
                            float3 _14378;
                            do
                            {
                                float3 _9107 = _2696._m1[_14000]._m0.xyz - _3069._m0;
                                float _9116 = fast::clamp(1.0 - (length(_9107) / _2696._m1[_14000]._m0.w), 0.0, 1.0);
                                if (_9116 <= 0.0)
                                {
                                    _14378 = _14012;
                                    _14377 = _14009;
                                    break;
                                }
                                float3 _9130 = fast::normalize(_317._m2 * float4(_9107, 0.0)).xyz;
                                float _9145 = dot(_9130, _13987);
                                float _14225;
                                if ((((_991._m7 & 112) != int(0u)) || ((_991._m7 & 8) != int(0u))) || (_991._m14 != 0))
                                {
                                    _14225 = abs(_9145);
                                }
                                else
                                {
                                    _14225 = fast::max(0.0, _9145);
                                }
                                if ((_9116 * _14225) <= 0.0)
                                {
                                    _14378 = _14012;
                                    _14377 = _14009;
                                    break;
                                }
                                float3 _9217 = (_2696._m1[_14000]._m1.xyz * _2696._m1[_14000]._m1.w) * _317._m13;
                                float3 _9230 = powr(fast::max(mix(float3(dot(_9217, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _9217, float3(_317._m14)) * _9116, float3(0.0)), float3(2.2000000476837158203125));
                                float _14283;
                                do
                                {
                                    if (_2696._m1[_14000]._m2.x < 0.0)
                                    {
                                        _14283 = 1.0;
                                        break;
                                    }
                                    float2 _9293 = float2(int2(_2014.get_width(), _2014.get_height()));
                                    float2 _9300 = _2696._m1[_14000]._m2 / _9293;
                                    float3 _9310 = _3069._m0 - _2696._m1[_14000]._m0.xyz;
                                    float _9322 = ((_2696._m1[_14000]._m0.w * 3.0) * (length(_9310) / _2696._m1[_14000]._m0.w)) * 0.004999999888241291046142578125;
                                    float3 _9344 = (_3069._m0 + ((_3069._m1 * _9322) * (1.0 - fast::max(dot(_3069._m1, fast::normalize(-_9310)), 0.0)))) - _2696._m1[_14000]._m0.xyz;
                                    float _9350 = length(_9344) / _2696._m1[_14000]._m0.w;
                                    float3 _9481 = abs(_9344);
                                    float _9483 = _9481.x;
                                    float _9485 = _9481.y;
                                    bool _9486 = _9483 >= _9485;
                                    bool _9494;
                                    if (_9486)
                                    {
                                        _9494 = _9483 >= _9481.z;
                                    }
                                    else
                                    {
                                        _9494 = _9486;
                                    }
                                    int _14228;
                                    if (_9494)
                                    {
                                        _14228 = (_9344.x > 0.0) ? 0 : 1;
                                    }
                                    else
                                    {
                                        bool _9520 = _9485 >= _9483;
                                        bool _9528;
                                        if (_9520)
                                        {
                                            _9528 = _9485 >= _9481.z;
                                        }
                                        else
                                        {
                                            _9528 = _9520;
                                        }
                                        int _14230;
                                        if (_9528)
                                        {
                                            _14230 = (_9344.y > 0.0) ? 2 : 3;
                                        }
                                        else
                                        {
                                            _14230 = (_9344.z > 0.0) ? 4 : 5;
                                        }
                                        _14228 = _14230;
                                    }
                                    float3 _14233;
                                    float3 _14238;
                                    if (_14228 == 0)
                                    {
                                        _14238 = float3(0.0, -1.0, 0.0);
                                        _14233 = float3(0.0, 0.0, -1.0);
                                    }
                                    else
                                    {
                                        float3 _14234;
                                        float3 _14239;
                                        if (_14228 == 1)
                                        {
                                            _14239 = float3(0.0, -1.0, 0.0);
                                            _14234 = float3(0.0, 0.0, 1.0);
                                        }
                                        else
                                        {
                                            float3 _14235;
                                            float3 _14240;
                                            if (_14228 == 2)
                                            {
                                                _14240 = float3(0.0, 0.0, 1.0);
                                                _14235 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                bool _9592 = _14228 == 3;
                                                float3 _14236;
                                                if (_9592)
                                                {
                                                    _14236 = float3(1.0, 0.0, 0.0);
                                                }
                                                else
                                                {
                                                    _14236 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_14228 == 4));
                                                }
                                                _14240 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_9592));
                                                _14235 = _14236;
                                            }
                                            _14239 = _14240;
                                            _14234 = _14235;
                                        }
                                        _14238 = _14239;
                                        _14233 = _14234;
                                    }
                                    float2 _9362 = float2(0.5) / _9293;
                                    float2 _9365 = _9300 + _9362;
                                    float2 _9371 = (_9300 + float2(0.03125)) - _9362;
                                    float _9378 = _9116 * fast::clamp(fma(-_3079, 0.00048828125, 1.0), 0.0, 1.0);
                                    int _14243;
                                    if (_9378 > 0.300000011920928955078125)
                                    {
                                        _14243 = 1;
                                    }
                                    else
                                    {
                                        _14243 = (_9378 > 0.100000001490116119384765625) ? 2 : 4;
                                    }
                                    int _9391 = max(1, (_317._m18 / _14243));
                                    float _14245;
                                    _14245 = 0.0;
                                    float _9465;
                                    for (int _14244 = 0; _14244 < _9391; _14245 = _9465, _14244++)
                                    {
                                        float3 _9437 = _9344 + (((_14233 * fma(_7779, _2281[_14244].x, -(_7777 * _2281[_14244].y))) - (_14238 * fma(_7777, _2281[_14244].x, _7779 * _2281[_14244].y))) * _9322);
                                        float3 _9609 = abs(_9437);
                                        float _9611 = _9609.x;
                                        float _9613 = _9609.y;
                                        bool _9614 = _9611 >= _9613;
                                        bool _9622;
                                        if (_9614)
                                        {
                                            _9622 = _9611 >= _9609.z;
                                        }
                                        else
                                        {
                                            _9622 = _9614;
                                        }
                                        float _14246;
                                        float _14251;
                                        float _14256;
                                        int _14261;
                                        if (_9622)
                                        {
                                            bool _9628 = _9437.x > 0.0;
                                            float _14247;
                                            if (_9628)
                                            {
                                                _14247 = -_9437.z;
                                            }
                                            else
                                            {
                                                _14247 = _9437.z;
                                            }
                                            _14261 = _9628 ? 0 : 1;
                                            _14256 = _9611;
                                            _14251 = -_9437.y;
                                            _14246 = _14247;
                                        }
                                        else
                                        {
                                            bool _9648 = _9613 >= _9611;
                                            bool _9656;
                                            if (_9648)
                                            {
                                                _9656 = _9613 >= _9609.z;
                                            }
                                            else
                                            {
                                                _9656 = _9648;
                                            }
                                            float _14248;
                                            float _14253;
                                            float _14258;
                                            int _14263;
                                            if (_9656)
                                            {
                                                bool _9662 = _9437.y > 0.0;
                                                float _14254;
                                                if (_9662)
                                                {
                                                    _14254 = _9437.z;
                                                }
                                                else
                                                {
                                                    _14254 = -_9437.z;
                                                }
                                                _14263 = _9662 ? 2 : 3;
                                                _14258 = _9613;
                                                _14253 = _14254;
                                                _14248 = _9437.x;
                                            }
                                            else
                                            {
                                                bool _9680 = _9437.z > 0.0;
                                                float _14250;
                                                if (_9680)
                                                {
                                                    _14250 = _9437.x;
                                                }
                                                else
                                                {
                                                    _14250 = -_9437.x;
                                                }
                                                _14263 = _9680 ? 4 : 5;
                                                _14258 = _9609.z;
                                                _14253 = -_9437.y;
                                                _14248 = _14250;
                                            }
                                            _14261 = _14263;
                                            _14256 = _14258;
                                            _14251 = _14253;
                                            _14246 = _14248;
                                        }
                                        float2 _9705 = (float2(_14246, _14251) / float2(2.0 * _14256)) + float2(0.5);
                                        _9705.y = 1.0 - _9705.y;
                                        float3 _9461 = float3(fast::clamp(fma(_9705, float2(0.03125), _9300), _9365, _9371), _9350);
                                        float _14266;
                                        do
                                        {
                                            if (_14261 == 0)
                                            {
                                                _14266 = spvDepthCast(_2014).sample_compare(_2014Smplr, _9461.xy, _9350);
                                                break;
                                            }
                                            else
                                            {
                                                if (_14261 == 1)
                                                {
                                                    _14266 = spvDepthCast(_2025).sample_compare(_2025Smplr, _9461.xy, _9350);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_14261 == 2)
                                                    {
                                                        _14266 = spvDepthCast(_2036).sample_compare(_2036Smplr, _9461.xy, _9350);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_14261 == 3)
                                                        {
                                                            _14266 = spvDepthCast(_2047).sample_compare(_2047Smplr, _9461.xy, _9350);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            if (_14261 == 4)
                                                            {
                                                                _14266 = spvDepthCast(_2058).sample_compare(_2058Smplr, _9461.xy, _9350);
                                                                break;
                                                            }
                                                            else
                                                            {
                                                                _14266 = spvDepthCast(_2065).sample_compare(_2065Smplr, _9461.xy, _9350);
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
                                        _9465 = _14245 + _14266;
                                    }
                                    _14283 = _14245 / float(_9391);
                                    break;
                                } while(false);
                                if (_14283 <= 0.0)
                                {
                                    _14378 = _14012;
                                    _14377 = _14009;
                                    break;
                                }
                                _14378 = _14012 + ((_9230 * _14225) * _14283);
                                _14377 = _14009 + (((_9230 * _14283) * _13986.xyz) * powr(fast::max(0.0, dot(fast::normalize(_9130 + _3074), _13987)), _13986.w));
                                break;
                            } while(false);
                            _15248 = _14378;
                            _15247 = _14377;
                        }
                        else
                        {
                            _15248 = _14012;
                            _15247 = _14009;
                        }
                    }
                    float3 _14063;
                    do
                    {
                        float4 _9881 = _1352.sample(_1352Smplr, _3069._m7);
                        float3 _9889 = ((_9881.xyz * 2.0) - float3(1.0)) * _317._m15;
                        float _9807 = length(_9889);
                        if (_9807 == 0.0)
                        {
                            _14063 = _14012;
                            break;
                        }
                        float _9833 = _9807 * ((dot(_3069._m3, fast::normalize(float3x3(_317._m2[0].xyz, _317._m2[1].xyz, _317._m2[2].xyz) * _9889)) < (-0.25)) ? 0.25 : 1.0);
                        if (_9833 == 0.0)
                        {
                            _14063 = _14012;
                            break;
                        }
                        float3 _9849 = (_3069._m0 * 0.0500000007450580596923828125) + float3(float(_317._m11) * 0.0005000000237487256526947021484375);
                        float3 _9904 = floor(_9849);
                        float3 _9907 = _9849 - _9904;
                        float3 _9915 = (_9907 * _9907) * (float3(3.0) - (_9907 * 2.0));
                        float3 _9989 = fract(_9904 * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _9998 = _9989 + float3(dot(_9989, _9989.yxz + float3(19.1900005340576171875)));
                        float _10000 = _9998.x;
                        float _10002 = _9998.y;
                        float _10005 = _9998.z;
                        float3 _10032 = fract((_9904 + float3(1.0, 0.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _10041 = _10032 + float3(dot(_10032, _10032.yxz + float3(19.1900005340576171875)));
                        float _10043 = _10041.x;
                        float _10045 = _10041.y;
                        float _10048 = _10041.z;
                        float _9929 = _9915.x;
                        float3 _10075 = fract((_9904 + float3(0.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _10084 = _10075 + float3(dot(_10075, _10075.yxz + float3(19.1900005340576171875)));
                        float _10086 = _10084.x;
                        float _10088 = _10084.y;
                        float _10091 = _10084.z;
                        float3 _10118 = fract((_9904 + float3(1.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _10127 = _10118 + float3(dot(_10118, _10118.yxz + float3(19.1900005340576171875)));
                        float _10129 = _10127.x;
                        float _10131 = _10127.y;
                        float _10134 = _10127.z;
                        float _9947 = _9915.z;
                        float3 _10161 = fract((_9904 + float3(0.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _10170 = _10161 + float3(dot(_10161, _10161.yxz + float3(19.1900005340576171875)));
                        float _10172 = _10170.x;
                        float _10174 = _10170.y;
                        float _10177 = _10170.z;
                        float3 _10204 = fract((_9904 + float3(1.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _10213 = _10204 + float3(dot(_10204, _10204.yxz + float3(19.1900005340576171875)));
                        float _10215 = _10213.x;
                        float _10217 = _10213.y;
                        float _10220 = _10213.z;
                        float3 _10247 = fract((_9904 + float3(0.0, 1.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _10256 = _10247 + float3(dot(_10247, _10247.yxz + float3(19.1900005340576171875)));
                        float _10258 = _10256.x;
                        float _10260 = _10256.y;
                        float _10263 = _10256.z;
                        float3 _10290 = fract((_9904 + float3(1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _10299 = _10290 + float3(dot(_10290, _10290.yxz + float3(19.1900005340576171875)));
                        float _10301 = _10299.x;
                        float _10303 = _10299.y;
                        float _10306 = _10299.z;
                        float _9984 = mix(mix(mix(dot(_9907, float3(-1.0) + (fract(float3((_10000 + _10002) * _10005, (_10000 + _10005) * _10002, (_10002 + _10005) * _10000)) * 2.0)), dot(_9907 - float3(1.0, 0.0, 0.0), float3(-1.0) + (fract(float3((_10043 + _10045) * _10048, (_10043 + _10048) * _10045, (_10045 + _10048) * _10043)) * 2.0)), _9929), mix(dot(_9907 - float3(0.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_10086 + _10088) * _10091, (_10086 + _10091) * _10088, (_10088 + _10091) * _10086)) * 2.0)), dot(_9907 - float3(1.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_10129 + _10131) * _10134, (_10129 + _10134) * _10131, (_10131 + _10134) * _10129)) * 2.0)), _9929), _9947), mix(mix(dot(_9907 - float3(0.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_10172 + _10174) * _10177, (_10172 + _10177) * _10174, (_10174 + _10177) * _10172)) * 2.0)), dot(_9907 - float3(1.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_10215 + _10217) * _10220, (_10215 + _10220) * _10217, (_10217 + _10220) * _10215)) * 2.0)), _9929), mix(dot(_9907 - float3(0.0, 1.0, 1.0), float3(-1.0) + (fract(float3((_10258 + _10260) * _10263, (_10258 + _10263) * _10260, (_10260 + _10263) * _10258)) * 2.0)), dot(_9907 - float3(1.0), float3(-1.0) + (fract(float3((_10301 + _10303) * _10306, (_10301 + _10306) * _10303, (_10303 + _10306) * _10301)) * 2.0)), _9929), _9947), _9915.y);
                        _14063 = _14012 + fast::max(float3(0.0), ((_8213 + _14012) * _9833) * fast::clamp(powr(1.019999980926513671875 - abs(_9984), 5.0), 0.0, 1.0));
                        break;
                    } while(false);
                    float3 _7791 = float3(_7757);
                    _14069 = mix(_8213, _3069._m9, _7791);
                    _14068 = mix(_14063, _3069._m10, _7791);
                    _14067 = _14009 * (1.0 - _7757);
                }
                else
                {
                    _14069 = _3069._m9;
                    _14068 = _3069._m10;
                    _14067 = float3(0.0);
                }
                bool _10351 = (_991._m7 & 112) != int(0u);
                bool _10355 = (_991._m7 & 8) != int(0u);
                bool _10358 = _991._m14 != 0;
                float3 _14082;
                float3 _14083;
                _14083 = _14068;
                _14082 = _14067;
                float3 _15261;
                float3 _15262;
                float _15316;
                float _14137;
                for (int _14081 = 0; _14081 < _317._m27; _14137 = _15316, _14083 = _15262, _14082 = _15261, _14081++)
                {
                    float3 _10378 = fast::normalize(_317._m2 * float4(_317._m29[_14081]._m0.xyz, 0.0)).xyz;
                    float _10382 = dot(_10378, _13987);
                    float _14105;
                    if ((_10351 || _10355) || _10358)
                    {
                        _14105 = abs(_10382);
                    }
                    else
                    {
                        _14105 = fast::max(0.0, _10382);
                    }
                    if (_14105 <= 0.0)
                    {
                        _15316 = _14137;
                        _15262 = _14083;
                        _15261 = _14082;
                        continue;
                    }
                    float _14154;
                    if (_317._m29[_14081]._m5 > 0.0)
                    {
                        float _10497 = mix(1.0, _1545.sample(_1545Smplr, (((_3069._m0.xy + (_317._m41.xy * (_317._m41.z - _3069._m0.z))) - _317._m40.xy) * _317._m40.zw), level(0.0)).x, _317._m29[_14081]._m5 * fast::clamp(fma(-(_3069._m0.z - _317._m41.z), _317._m41.w, 1.0), 0.0, 1.0));
                        if (_10497 <= 0.0)
                        {
                            _15316 = _14137;
                            _15262 = _14083;
                            _15261 = _14082;
                            continue;
                        }
                        _14154 = _10497;
                    }
                    else
                    {
                        _14154 = 1.0;
                    }
                    float3 _10418 = fast::normalize(_3069._m1);
                    float _14132;
                    do
                    {
                        if (_317._m29[_14081]._m3 == 0)
                        {
                            _14132 = 1.0;
                            break;
                        }
                        float2 _10549 = float2(1.0) / float2(int3(_1660.get_width(), _1660.get_height(), _1660.get_array_size()).xy);
                        bool _14124;
                        float _14133;
                        int _14108 = 0;
                        for (;;)
                        {
                            if (_14108 < _317._m29[_14081]._m3)
                            {
                                int _10632 = _14108 / 4;
                                int _10634 = spvSMod(_14108, 4);
                                float4 _10650 = _317._m29[_14081]._m7[_14108] * float4(_3069._m0 + (_10418 * _317._m29[_14081]._m2[_10632][_10634]), 1.0);
                                float _10654 = fma(_10650.x, 0.5, 0.5);
                                float _10658 = fma(-_10650.y, 0.5, 0.5);
                                float _10660 = _10650.z;
                                float3 _10661 = float3(_10654, _10658, _10660);
                                float _15414 = -_10549.x;
                                float _10678 = fma(_15414, 2.0, fast::min(fast::min(_10654, _10658), fast::min(1.0 - _10654, 1.0 - _10658)));
                                if (!(_10678 >= 0.0))
                                {
                                    _14108++;
                                    continue;
                                }
                                float _10726 = float(_317._m29[_14081]._m4 + _14108);
                                int _14109;
                                float _14110;
                                _14110 = 0.0;
                                _14109 = -1;
                                float _14131;
                                for (; _14109 <= 1; _14110 = _14131, _14109++)
                                {
                                    _14131 = _14110;
                                    for (int _14129 = -1; _14129 <= 1; )
                                    {
                                        float4 _10753 = float4(fma(float2(float(_14109), float(_14129)), _10549, _10661.xy), _10726, _10660);
                                        _14131 += spvDepthCast(_1660).sample_compare(_1660Smplr, _10753.xy, uint(rint(_10753.z)), _10660);
                                        _14129++;
                                        continue;
                                    }
                                }
                                float _10767 = _14110 * 0.111111111938953399658203125;
                                int _10698 = _14108 + 1;
                                bool _10704 = _317._m29[_14081]._m6 > 0.0;
                                float _14111;
                                if ((_10698 == _317._m29[_14081]._m3) && _10704)
                                {
                                    _14111 = mix(1.0, _10767, fast::clamp(_10678 / _317._m29[_14081]._m6, 0.0, 1.0));
                                }
                                else
                                {
                                    _14111 = _10767;
                                }
                                float _10574 = _10678 * 10.0;
                                bool _10576 = _10574 < 1.0;
                                bool _10583;
                                if (_10576)
                                {
                                    _10583 = _10698 < _317._m29[_14081]._m3;
                                }
                                else
                                {
                                    _10583 = _10576;
                                }
                                float _14121;
                                if (_10583)
                                {
                                    float4 _10792 = _317._m29[_14081]._m7[_10698] * float4(_3069._m0 + (_10418 * _317._m29[_14081]._m2[_10698 / 4][spvSMod(_10698, 4)]), 1.0);
                                    float _10796 = fma(_10792.x, 0.5, 0.5);
                                    float _10800 = fma(-_10792.y, 0.5, 0.5);
                                    float _10802 = _10792.z;
                                    float3 _10803 = float3(_10796, _10800, _10802);
                                    float _10820 = fma(_15414, 2.0, fast::min(fast::min(_10796, _10800), fast::min(1.0 - _10796, 1.0 - _10800)));
                                    float _14122;
                                    if (_10820 >= 0.0)
                                    {
                                        float _10868 = float(_317._m29[_14081]._m4 + _10698);
                                        int _14116;
                                        float _14117;
                                        _14117 = 0.0;
                                        _14116 = -1;
                                        float _14128;
                                        for (; _14116 <= 1; _14117 = _14128, _14116++)
                                        {
                                            _14128 = _14117;
                                            for (int _14126 = -1; _14126 <= 1; )
                                            {
                                                float4 _10895 = float4(fma(float2(float(_14116), float(_14126)), _10549, _10803.xy), _10868, _10802);
                                                _14128 += spvDepthCast(_1660).sample_compare(_1660Smplr, _10895.xy, uint(rint(_10895.z)), _10802);
                                                _14126++;
                                                continue;
                                            }
                                        }
                                        float _10909 = _14117 * 0.111111111938953399658203125;
                                        float _14118;
                                        if (((_14108 + 2) == _317._m29[_14081]._m3) && _10704)
                                        {
                                            _14118 = mix(1.0, _10909, fast::clamp(_10820 / _317._m29[_14081]._m6, 0.0, 1.0));
                                        }
                                        else
                                        {
                                            _14118 = _10909;
                                        }
                                        _14122 = mix(_14118, _14111, _10574);
                                    }
                                    else
                                    {
                                        float _14123;
                                        if (_10704)
                                        {
                                            _14123 = mix(1.0, _14111, _10574);
                                        }
                                        else
                                        {
                                            _14123 = _14111;
                                        }
                                        _14122 = _14123;
                                    }
                                    _14121 = _14122;
                                }
                                else
                                {
                                    _14121 = _14111;
                                }
                                _14133 = _14121;
                                _14124 = true;
                                break;
                            }
                            else
                            {
                                _14133 = _14137;
                                _14124 = false;
                                break;
                            }
                        }
                        if (_14124)
                        {
                            _14132 = _14133;
                            break;
                        }
                        _14132 = 1.0;
                        break;
                    } while(false);
                    float _10424 = _14154 * _14132;
                    if (_10424 <= 0.0)
                    {
                        _15316 = _14132;
                        _15262 = _14083;
                        _15261 = _14082;
                        continue;
                    }
                    float3 _10929 = (_317._m29[_14081]._m1.xyz * _317._m29[_14081]._m1.w) * _317._m13;
                    float3 _10942 = powr(fast::max(mix(float3(dot(_10929, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _10929, float3(_317._m14)), float3(0.0)), float3(2.2000000476837158203125));
                    _15316 = _14132;
                    _15262 = _14083 + ((_10942 * _14105) * _10424);
                    _15261 = _14082 + (((_10942 * _10424) * _13986.xyz) * powr(fast::max(0.0, dot(fast::normalize(_10378 + _3074), _13987)), _13986.w));
                }
                float4 _3360 = out.m_3063;
                float3 _10990 = powr(fast::max(fma(powr(fast::max(_3360.xyz, float3(0.0)), float3(2.2000000476837158203125)), mix(float3(1.0), (_14069 * fma(-in.m_3026, _317._m16, 1.0)) + _14083, float3(_991._m19)), _14082 * _991._m19), float3(0.0)), float3(0.4545454680919647216796875));
                out.m_3063.x = _10990.x;
                out.m_3063.y = _10990.y;
                out.m_3063.z = _10990.z;
            }
            if ((_991._m14 & 262144) == 262144)
            {
                float4 _3386 = out.m_3063;
                float3 _3388 = _3386.xyz + (_13865.xyz * _991._m20);
                out.m_3063.x = _3388.x;
                out.m_3063.y = _3388.y;
                out.m_3063.z = _3388.z;
            }
            float4 _3396 = out.m_3063;
            float _11081 = _317._m6.w * _317._m34;
            float3 _11156 = -(transpose(float3x3(_317._m2[0].xyz, _317._m2[1].xyz, _317._m2[2].xyz)) * _317._m2[3].xyz);
            float _11108 = _11156.z;
            float _11112 = fast::min(_11108, _3069._m0.z);
            float _11116 = fast::max(_11108, _3069._m0.z);
            float _11119 = _11116 - _11112;
            float _14087;
            if (_11119 > 1.0)
            {
                _14087 = fma(_317._m37, exp((-fast::max(fast::max(_11112, _317._m35) - _317._m35, 0.0)) / _317._m37) - exp((-fast::max(fast::max(_11116, _317._m35) - _317._m35, 0.0)) / _317._m37), fast::min(_11116, _317._m35) - fast::min(_11112, _317._m35)) / _11119;
            }
            else
            {
                _14087 = exp((-fast::max(fma(0.5, _11112 + _11116, -_317._m35), 0.0)) / _317._m37);
            }
            float _11094 = smoothstep(_317._m7.x, fast::max(_317._m7.y, _317._m7.x + 1.0), _3079 * mix(_14087, 1.0, _317._m36));
            float _14092;
            do
            {
                if (_317._m6.w <= 0.0)
                {
                    _14092 = 0.0;
                    break;
                }
                float _14088;
                do
                {
                    if (_317._m28.y <= 0.0)
                    {
                        _14088 = 0.0;
                        break;
                    }
                    _14088 = smoothstep(_317._m28.x, fast::max(_317._m28.y, _317._m28.x + 1.0), distance(_11156, _3069._m0));
                    break;
                } while(false);
                float _14091;
                do
                {
                    if (_317._m7.w <= 0.0)
                    {
                        _14091 = 0.0;
                        break;
                    }
                    float _14090;
                    _14090 = 0.0;
                    for (int _14089 = 0; _14089 < 16; )
                    {
                        float2 _11323 = mix(_11156.xy, _3069._m0.xy, float2((float(_14089) + 0.5) * 0.0625));
                        float2 _11334 = fast::min(_11323 - _317._m8.xy, _317._m8.zw - _11323);
                        _14090 += (1.0 - smoothstep(0.0, _317._m7.w, fast::min(_11334.x, _11334.y)));
                        _14089++;
                        continue;
                    }
                    _14091 = 1.0 - exp(-(((_14090 * 0.375) * distance(_11156.xy, _3069._m0.xy)) / _317._m7.w));
                    break;
                } while(false);
                _14092 = _317._m6.w * fast::max(_14088, _14091);
                break;
            } while(false);
            float _14099;
            if ((_991._m14 & 16777216) == 16777216)
            {
                _14099 = 1.0 - smoothstep(_991._m24, _991._m25, _3079);
            }
            else
            {
                _14099 = 1.0;
            }
            float4 _14104;
            if (_991._m26 < 0.0)
            {
                if (_14099 < 0.5)
                {
                    discard_fragment();
                }
                float3 _11032 = mix(_3396.xyz, _317._m6.xyz, float3(_11081 * _11094));
                float4 _13838 = _3396;
                _13838.x = _11032.x;
                _13838.y = _11032.y;
                _13838.z = _11032.z;
                float3 _11374 = fast::normalize(_3069._m0 - _11156);
                float4 _11408 = _890.sample(_890Smplr, float3(-_11374.x, _11374.yz));
                float _11431 = fast::max(dot(_11374, _317._m31.xyz), 0.0);
                float _11435 = 1.0 - abs(_11374.z);
                float _14101;
                do
                {
                    if (_317._m7.z <= 0.0)
                    {
                        _14101 = 0.0;
                        break;
                    }
                    float3 _11490 = fast::normalize(_11374);
                    float _11492 = _11490.z;
                    float _14100;
                    if (_11492 > 0.0)
                    {
                        _14100 = fast::clamp(fma(_317._m37, exp((-fast::max(fast::max(_11108, _317._m35) - _317._m35, 0.0)) / _317._m37), fast::max(_317._m35 - _11108, 0.0)) / (_11492 * _317._m7.y), 0.0, 1.0);
                    }
                    else
                    {
                        _14100 = 1.0;
                    }
                    _14101 = (_11081 * (1.0 - smoothstep(0.0, _317._m7.z, _11492))) * mix(_14100, 1.0, _317._m36);
                    break;
                } while(false);
                float3 _11045 = mix(_13838.xyz, mix(fma(_11408.xyz, _317._m30.xyz, _317._m33.xyz * fma((((_11431 * _11431) * _11431) * _11431) * _11435, _11435, 0.5 * powr(_11431, 64.0))), _317._m6.xyz, float3(fast::max(_14101, _317._m6.w * _317._m30.w))), float3(_14092));
                float4 _13851 = _13838;
                _13851.x = _11045.x;
                _13851.y = _11045.y;
                _13851.z = _11045.z;
                _14104 = _13851;
            }
            else
            {
                _14104 = mix(float4(_991._m26, _991._m26, _991._m26, _991._m27), _3396, float4((fma(-_11081, _11094, 1.0) * (1.0 - _14092)) * _14099));
            }
            out.m_3063 = _14104;
        }
        if (_317._m26 == 1)
        {
            float3 _14767;
            do
            {
                int3 _11619 = clamp(int3(floor(fma(_3069._m0 - _317._m5._m0.xyz, float3(0.03125), float3(0.001000000047497451305389404296875)))), int3(0), int3(_317._m5._m3.xyz) - int3(1));
                int _11646 = (((((_11619.z * int(_317._m5._m3.y)) + _11619.y) * int(_317._m5._m3.x)) + _11619.x) * 2) + 1;
                if (_1278._m0[_11646] < 3)
                {
                    _14767 = float3(0.0, 0.20000000298023223876953125, 1.0);
                    break;
                }
                else
                {
                    if (_1278._m0[_11646] < 6)
                    {
                        _14767 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                        break;
                    }
                    else
                    {
                        if (_1278._m0[_11646] < 9)
                        {
                            _14767 = float3(1.0, 0.60000002384185791015625, 0.0);
                            break;
                        }
                    }
                }
                _14767 = float3(1.0, 0.100000001490116119384765625, 0.0);
                break;
            } while(false);
            out.m_3063.x = _14767.x;
            out.m_3063.y = _14767.y;
            out.m_3063.z = _14767.z;
        }
        break;
    } while(false);
    return out;
}


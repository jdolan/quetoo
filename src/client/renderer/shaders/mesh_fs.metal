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

constant float _13862 = {};
constant float3 _13870 = {};
constant float4 _13892 = {};

constant spvUnsafeArray<float2, 16> _2281 = spvUnsafeArray<float2, 16>({ float2(0.2770744860172271728515625, 0.69514548778533935546875), float2(-0.59327852725982666015625, -0.1203283965587615966796875), float2(0.449474990367889404296875, 0.246909797191619873046875), float2(-0.1460638940334320068359375, -0.5679666996002197265625), float2(0.64004981517791748046875, -0.407194793224334716796875), float2(-0.3631913959980010986328125, 0.79357779026031494140625), float2(0.124885700643062591552734375, -0.897523820400238037109375), float2(-0.7720317840576171875, 0.443845808506011962890625), float2(0.88518059253692626953125, 0.1653372943401336669921875), float2(-0.52380120754241943359375, -0.726029574871063232421875), float2(0.3642682135105133056640625, 0.596805393695831298828125), float2(-0.833170115947723388671875, -0.33283460140228271484375), float2(0.552725970745086669921875, -0.698580920696258544921875), float2(-0.24071229994297027587890625, 0.3153156936168670654296875), float2(0.72694051265716552734375, -0.14306400716304779052734375), float2(-0.64446747303009033203125, 0.64446747303009033203125) });

struct main0_out
{
    float4 m_3064 [[color(0)]];
    float m_3037 [[color(1)]];
};

struct main0_in
{
    float3 m_3070_m0 [[user(locn0)]];
    float3 m_3070_m1 [[user(locn1)]];
    float3 m_3070_m2 [[user(locn2)]];
    float3 m_3070_m3 [[user(locn3)]];
    float3 m_3070_m4 [[user(locn4)]];
    float3 m_3070_m5 [[user(locn5)]];
    float2 m_3070_m6 [[user(locn6)]];
    float3 m_3070_m7 [[user(locn7)]];
    float4 m_3070_m8 [[user(locn8)]];
    float3 m_3070_m9 [[user(locn9)]];
    float3 m_3070_m10 [[user(locn10)]];
    float m_3070_m11 [[user(locn11)]];
    float m_3026 [[user(locn13)]];
};

fragment main0_out main0(main0_in in [[stage_in]], constant _315& _317 [[buffer(0)]], constant _2701& _2703 [[buffer(1)]], constant _989& _991 [[buffer(2)]], const device _2664& _2666 [[buffer(3)]], const device _2694& _2696 [[buffer(4)]], const device _1276& _1278 [[buffer(5)]], const device _1293& _1295 [[buffer(6)]], texture2d_array<float> _967 [[texture(0)]], texture2d<float> _2014 [[texture(1)]], texture2d<float> _2025 [[texture(2)]], texture2d<float> _2036 [[texture(3)]], texture2d<float> _2047 [[texture(4)]], texture2d<float> _2058 [[texture(5)]], texture2d<float> _2065 [[texture(6)]], texture3d<float> _1352 [[texture(7)]], texture3d<float> _1367 [[texture(8)]], texturecube<float> _890 [[texture(9)]], texture2d<float> _1106 [[texture(10)]], texture2d<float> _1110 [[texture(11)]], texture2d_array<float> _1660 [[texture(12)]], texture2d<float> _1545 [[texture(13)]], sampler _967Smplr [[sampler(0)]], sampler _2014Smplr [[sampler(1)]], sampler _2025Smplr [[sampler(2)]], sampler _2036Smplr [[sampler(3)]], sampler _2047Smplr [[sampler(4)]], sampler _2058Smplr [[sampler(5)]], sampler _2065Smplr [[sampler(6)]], sampler _1352Smplr [[sampler(7)]], sampler _1367Smplr [[sampler(8)]], sampler _890Smplr [[sampler(9)]], sampler _1106Smplr [[sampler(10)]], sampler _1110Smplr [[sampler(11)]], sampler _1660Smplr [[sampler(12)]], sampler _1545Smplr [[sampler(13)]], float4 gl_FragCoord [[position]])
{
    main0_out out = {};
    _249 _3070 = {};
    _3070._m0 = in.m_3070_m0;
    _3070._m1 = in.m_3070_m1;
    _3070._m2 = in.m_3070_m2;
    _3070._m3 = in.m_3070_m3;
    _3070._m4 = in.m_3070_m4;
    _3070._m5 = in.m_3070_m5;
    _3070._m6 = in.m_3070_m6;
    _3070._m7 = in.m_3070_m7;
    _3070._m8 = in.m_3070_m8;
    _3070._m9 = in.m_3070_m9;
    _3070._m10 = in.m_3070_m10;
    _3070._m11 = in.m_3070_m11;
    do
    {
        out.m_3037 = gl_FragCoord.z;
        bool _3044 = _2703._m1 > 0.0;
        bool _3054;
        if (_3044)
        {
            _3054 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy, float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) < _2703._m1;
        }
        else
        {
            _3054 = _3044;
        }
        if (_3054)
        {
            discard_fragment();
        }
        if (_317._m25 != 0)
        {
            out.m_3064 = float4(1.0);
            break;
        }
        float3 _3075 = fast::normalize(-_3070._m2);
        float _3080 = length(_3070._m2);
        if (_991._m14 == 0)
        {
            float3 _3491 = float3(_3070._m6, 0.0);
            float4 _3492 = _967.sample(_967Smplr, _3491.xy, uint(rint(_3491.z)));
            float4 _14568;
            do
            {
                if (int3(_967.get_width(), _967.get_height(), _967.get_array_size()).z < 4)
                {
                    _14568 = float4(0.0);
                    break;
                }
                float3 _3509 = float3(_3070._m6, 3.0);
                _14568 = _967.sample(_967Smplr, _3509.xy, uint(rint(_3509.z)));
                break;
            } while(false);
            float3 _3110 = _3492.xyz * (1.0 - _14568.w);
            _3492.x = _3110.x;
            _3492.y = _3110.y;
            _3492.z = _3110.z;
            float3 _3129 = _3492.xyz + ((_991._m28[0] * _14568.x).xyz * _14568.w);
            float4 _13302 = _3492;
            _13302.x = _3129.x;
            _13302.y = _3129.y;
            _13302.z = _3129.z;
            float3 _3148 = _13302.xyz + ((_991._m28[1] * _14568.y).xyz * _14568.w);
            float4 _13310 = _13302;
            _13310.x = _3148.x;
            _13310.y = _3148.y;
            _13310.z = _3148.z;
            float3 _3167 = _13310.xyz + ((_991._m28[2] * _14568.z).xyz * _14568.w);
            float4 _13318 = _13310;
            _13318.x = _3167.x;
            _13318.y = _3167.y;
            _13318.z = _3167.z;
            float4 _14572;
            if (_317._m26 == 2)
            {
                float3 _14570;
                do
                {
                    int3 _3572 = clamp(int3(floor(fma(_3070._m0 - _317._m5._m0.xyz, float3(0.03125), float3(0.001000000047497451305389404296875)))), int3(0), int3(_317._m5._m3.xyz) - int3(1));
                    int _3599 = (((((_3572.z * int(_317._m5._m3.y)) + _3572.y) * int(_317._m5._m3.x)) + _3572.x) * 2) + 1;
                    if (_1278._m0[_3599] < 3)
                    {
                        _14570 = float3(0.0, 0.20000000298023223876953125, 1.0);
                        break;
                    }
                    else
                    {
                        if (_1278._m0[_3599] < 6)
                        {
                            _14570 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                            break;
                        }
                        else
                        {
                            if (_1278._m0[_3599] < 9)
                            {
                                _14570 = float3(1.0, 0.60000002384185791015625, 0.0);
                                break;
                            }
                        }
                    }
                    _14570 = float3(1.0, 0.100000001490116119384765625, 0.0);
                    break;
                } while(false);
                float3 _3521 = _14570 * (0.5 + dot(_13318.xyz, float3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625)));
                float4 _13327 = _13318;
                _13327.x = _3521.x;
                _13327.y = _3521.y;
                _13327.z = _3521.z;
                _14572 = _13327;
            }
            else
            {
                _14572 = _13318;
            }
            out.m_3064 = _14572 * _3070._m8;
            float _3635 = fast::clamp((_3080 - _317._m17) * 0.0078125, 0.0, 1.0);
            bool _3640 = _3635 < 1.0;
            float4 _14628;
            float3 _14629;
            if ((_317._m27 > 0) || _3640)
            {
                float4 _14622;
                float3 _14623;
                if ((_991._m14 & 131072) == 131072)
                {
                    _14623 = fast::normalize(_3070._m3);
                    _14622 = float4(_14572.xyz, powr(1.0 + _991._m11, 4.0));
                }
                else
                {
                    float3 _3772 = float3(_3070._m6, 1.0);
                    float3 _3783 = float3(_991._m9, _991._m9, 1.0);
                    float3 _3807 = float3(_3070._m6, 2.0);
                    float4 _3808 = _967.sample(_967Smplr, _3807.xy, uint(rint(_3807.z)));
                    float2 _3840;
                    _3840.x = _967.calculate_clamped_lod(_967Smplr, _3070._m6);
                    _3840.y = _967.calculate_unclamped_lod(_967Smplr, _3070._m6);
                    float _3862 = powr(fma(_991._m11, _3808.w, 1.0), 4.0);
                    _14623 = fast::normalize(float3x3(_3070._m4, _3070._m5, _3070._m3) * (((_967.sample(_967Smplr, _3772.xy, uint(rint(_3772.z))).xyz * 2.0) - float3(1.0)) * _3783));
                    _14622 = float4(_3808.xyz * _991._m10, _3862 * fast::min(1.0 / fma(_3862, (1.0 / fast::clamp(length(((_967.sample(_967Smplr, _3772.xy, uint(rint(_3772.z)), level(0.0)).xyz * 2.0) - float3(1.0)) * _3783), 0.0, 1.0)) - 1.0, 1.0), 1.0 / fma(_3862, (1.0 / fast::clamp(length(((_967.sample(_967Smplr, _3772.xy, uint(rint(_3772.z)), level(fast::max(1.0, _3840.x))).xyz * 2.0) - float3(1.0)) * _3783), 0.0, 1.0)) - 1.0, 1.0)));
                }
                float3 _3914 = powr(fast::max(_14622.xyz, float3(0.0)), float3(2.2000000476837158203125));
                float4 _13342 = _14622;
                _13342.x = _3914.x;
                _13342.y = _3914.y;
                _13342.z = _3914.z;
                _14629 = _14623;
                _14628 = _13342;
            }
            else
            {
                _14629 = _13870;
                _14628 = _13892;
            }
            float3 _14709;
            float3 _14710;
            float3 _14711;
            if (_3640)
            {
                float _3922 = fract(sin(dot(_3070._m0, float3(12.98980045318603515625, 78.233001708984375, 45.16400146484375))) * 43758.546875) * 6.28318500518798828125;
                float _3655 = sin(_3922);
                float _3657 = cos(_3922);
                float3 _4037 = fast::normalize(_3070._m1);
                float _4059 = fma(0.5, _4037.z, 0.5);
                float4 _4096 = _1367.sample(_1367Smplr, _3070._m7);
                float _4068 = fast::max(0.25, _4096.y) * fma(-_4096.x, _317._m16, 1.0);
                float3 _14640;
                _14640 = float3(0.0);
                for (int _14639 = 0; _14639 < _317._m27; )
                {
                    float3 _4156 = (_317._m29[_14639]._m1.xyz * _317._m29[_14639]._m1.w) * _317._m13;
                    _14640 += (powr(fast::max(mix(float3(dot(_4156, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _4156, float3(_317._m14)), float3(0.0)), float3(2.2000000476837158203125)) * fast::max(_317._m29[_14639]._m0.z, 0.0));
                    _14639++;
                    continue;
                }
                float3 _4091 = (powr(fast::max((powr(float3(2.0) + _890.sample(_890Smplr, _4037, level(6.0)).xyz, float3(2.0)) * float3(_317._m12)) * _4068, float3(0.0)), float3(2.2000000476837158203125)) * mix(0.5, 1.0, _4059)) + (((_14640 * float3(0.1500000059604644775390625, 0.1599999964237213134765625, 0.0900000035762786865234375)) * powr(fast::max(float3(_4068), float3(0.0)), float3(2.2000000476837158203125))) * (1.0 - _4059));
                float3 _14652;
                float3 _14655;
                if (_317._m23 == 0)
                {
                    int3 _4197 = clamp(int3(floor(fma(_3070._m0 - _317._m5._m0.xyz, float3(0.03125), float3(0.001000000047497451305389404296875)))), int3(0), int3(_317._m5._m3.xyz) - int3(1));
                    int _4218 = ((((_4197.z * int(_317._m5._m3.y)) + _4197.y) * int(_317._m5._m3.x)) + _4197.x) * 2;
                    int _4224 = _4218 + 1;
                    float3 _14653;
                    float3 _14656;
                    _14656 = float3(0.0);
                    _14653 = float3(0.0);
                    float3 _15184;
                    float3 _15185;
                    for (int _14641 = 0; _14641 < _1278._m0[_4224]; _14656 = _15185, _14653 = _15184, _14641++)
                    {
                        int _3967 = _1278._m0[_4218] + _14641;
                        do
                        {
                            float3 _4261 = _2666._m1[_1295._m0[_3967]]._m0.xyz - _3070._m0;
                            float _4270 = fast::clamp(1.0 - (length(_4261) / _2666._m1[_1295._m0[_3967]]._m0.w), 0.0, 1.0);
                            if (_4270 <= 0.0)
                            {
                                _15185 = _14656;
                                _15184 = _14653;
                                break;
                            }
                            float3 _4284 = fast::normalize(_317._m2 * float4(_4261, 0.0)).xyz;
                            float _4299 = dot(_4284, _14629);
                            float _15032;
                            if ((((_991._m7 & 112) != int(0u)) || ((_991._m7 & 8) != int(0u))) || (_991._m14 != 0))
                            {
                                _15032 = abs(_4299);
                            }
                            else
                            {
                                _15032 = fast::max(0.0, _4299);
                            }
                            if ((_4270 * _15032) <= 0.0)
                            {
                                _15185 = _14656;
                                _15184 = _14653;
                                break;
                            }
                            float3 _4371 = (_2666._m1[_1295._m0[_3967]]._m1.xyz * _2666._m1[_1295._m0[_3967]]._m1.w) * _317._m13;
                            float3 _4384 = powr(fast::max(mix(float3(dot(_4371, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _4371, float3(_317._m14)) * _4270, float3(0.0)), float3(2.2000000476837158203125));
                            float _15090;
                            do
                            {
                                if (_2666._m1[_1295._m0[_3967]]._m2.x < 0.0)
                                {
                                    _15090 = 1.0;
                                    break;
                                }
                                float2 _4447 = float2(int2(_2014.get_width(), _2014.get_height()));
                                float2 _4454 = _2666._m1[_1295._m0[_3967]]._m2 / _4447;
                                float3 _4464 = _3070._m0 - _2666._m1[_1295._m0[_3967]]._m0.xyz;
                                float _4476 = ((_2666._m1[_1295._m0[_3967]]._m0.w * 3.0) * (length(_4464) / _2666._m1[_1295._m0[_3967]]._m0.w)) * 0.004999999888241291046142578125;
                                float3 _4498 = (_3070._m0 + ((_3070._m1 * _4476) * (1.0 - fast::max(dot(_3070._m1, fast::normalize(-_4464)), 0.0)))) - _2666._m1[_1295._m0[_3967]]._m0.xyz;
                                float _4504 = length(_4498) / _2666._m1[_1295._m0[_3967]]._m0.w;
                                float3 _4635 = abs(_4498);
                                float _4637 = _4635.x;
                                float _4639 = _4635.y;
                                bool _4640 = _4637 >= _4639;
                                bool _4648;
                                if (_4640)
                                {
                                    _4648 = _4637 >= _4635.z;
                                }
                                else
                                {
                                    _4648 = _4640;
                                }
                                int _15035;
                                if (_4648)
                                {
                                    _15035 = (_4498.x > 0.0) ? 0 : 1;
                                }
                                else
                                {
                                    bool _4674 = _4639 >= _4637;
                                    bool _4682;
                                    if (_4674)
                                    {
                                        _4682 = _4639 >= _4635.z;
                                    }
                                    else
                                    {
                                        _4682 = _4674;
                                    }
                                    int _15037;
                                    if (_4682)
                                    {
                                        _15037 = (_4498.y > 0.0) ? 2 : 3;
                                    }
                                    else
                                    {
                                        _15037 = (_4498.z > 0.0) ? 4 : 5;
                                    }
                                    _15035 = _15037;
                                }
                                float3 _15040;
                                float3 _15045;
                                if (_15035 == 0)
                                {
                                    _15045 = float3(0.0, -1.0, 0.0);
                                    _15040 = float3(0.0, 0.0, -1.0);
                                }
                                else
                                {
                                    float3 _15041;
                                    float3 _15046;
                                    if (_15035 == 1)
                                    {
                                        _15046 = float3(0.0, -1.0, 0.0);
                                        _15041 = float3(0.0, 0.0, 1.0);
                                    }
                                    else
                                    {
                                        float3 _15042;
                                        float3 _15047;
                                        if (_15035 == 2)
                                        {
                                            _15047 = float3(0.0, 0.0, 1.0);
                                            _15042 = float3(1.0, 0.0, 0.0);
                                        }
                                        else
                                        {
                                            bool _4746 = _15035 == 3;
                                            float3 _15043;
                                            if (_4746)
                                            {
                                                _15043 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                _15043 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_15035 == 4));
                                            }
                                            _15047 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_4746));
                                            _15042 = _15043;
                                        }
                                        _15046 = _15047;
                                        _15041 = _15042;
                                    }
                                    _15045 = _15046;
                                    _15040 = _15041;
                                }
                                float2 _4516 = float2(0.5) / _4447;
                                float2 _4519 = _4454 + _4516;
                                float2 _4525 = (_4454 + float2(0.03125)) - _4516;
                                float _4532 = _4270 * fast::clamp(fma(-_3080, 0.00048828125, 1.0), 0.0, 1.0);
                                int _15050;
                                if (_4532 > 0.300000011920928955078125)
                                {
                                    _15050 = 1;
                                }
                                else
                                {
                                    _15050 = (_4532 > 0.100000001490116119384765625) ? 2 : 4;
                                }
                                int _4545 = max(1, (_317._m18 / _15050));
                                float _15052;
                                _15052 = 0.0;
                                float _4619;
                                for (int _15051 = 0; _15051 < _4545; _15052 = _4619, _15051++)
                                {
                                    float3 _4591 = _4498 + (((_15040 * fma(_3657, _2281[_15051].x, -(_3655 * _2281[_15051].y))) - (_15045 * fma(_3655, _2281[_15051].x, _3657 * _2281[_15051].y))) * _4476);
                                    float3 _4763 = abs(_4591);
                                    float _4765 = _4763.x;
                                    float _4767 = _4763.y;
                                    bool _4768 = _4765 >= _4767;
                                    bool _4776;
                                    if (_4768)
                                    {
                                        _4776 = _4765 >= _4763.z;
                                    }
                                    else
                                    {
                                        _4776 = _4768;
                                    }
                                    float _15053;
                                    float _15058;
                                    float _15063;
                                    int _15068;
                                    if (_4776)
                                    {
                                        bool _4782 = _4591.x > 0.0;
                                        float _15054;
                                        if (_4782)
                                        {
                                            _15054 = -_4591.z;
                                        }
                                        else
                                        {
                                            _15054 = _4591.z;
                                        }
                                        _15068 = _4782 ? 0 : 1;
                                        _15063 = _4765;
                                        _15058 = -_4591.y;
                                        _15053 = _15054;
                                    }
                                    else
                                    {
                                        bool _4802 = _4767 >= _4765;
                                        bool _4810;
                                        if (_4802)
                                        {
                                            _4810 = _4767 >= _4763.z;
                                        }
                                        else
                                        {
                                            _4810 = _4802;
                                        }
                                        float _15055;
                                        float _15060;
                                        float _15065;
                                        int _15070;
                                        if (_4810)
                                        {
                                            bool _4816 = _4591.y > 0.0;
                                            float _15061;
                                            if (_4816)
                                            {
                                                _15061 = _4591.z;
                                            }
                                            else
                                            {
                                                _15061 = -_4591.z;
                                            }
                                            _15070 = _4816 ? 2 : 3;
                                            _15065 = _4767;
                                            _15060 = _15061;
                                            _15055 = _4591.x;
                                        }
                                        else
                                        {
                                            bool _4834 = _4591.z > 0.0;
                                            float _15057;
                                            if (_4834)
                                            {
                                                _15057 = _4591.x;
                                            }
                                            else
                                            {
                                                _15057 = -_4591.x;
                                            }
                                            _15070 = _4834 ? 4 : 5;
                                            _15065 = _4763.z;
                                            _15060 = -_4591.y;
                                            _15055 = _15057;
                                        }
                                        _15068 = _15070;
                                        _15063 = _15065;
                                        _15058 = _15060;
                                        _15053 = _15055;
                                    }
                                    float2 _4859 = (float2(_15053, _15058) / float2(2.0 * _15063)) + float2(0.5);
                                    _4859.y = 1.0 - _4859.y;
                                    float3 _4615 = float3(fast::clamp(fma(_4859, float2(0.03125), _4454), _4519, _4525), _4504);
                                    float _15073;
                                    do
                                    {
                                        if (_15068 == 0)
                                        {
                                            _15073 = spvDepthCast(_2014).sample_compare(_2014Smplr, _4615.xy, _4504);
                                            break;
                                        }
                                        else
                                        {
                                            if (_15068 == 1)
                                            {
                                                _15073 = spvDepthCast(_2025).sample_compare(_2025Smplr, _4615.xy, _4504);
                                                break;
                                            }
                                            else
                                            {
                                                if (_15068 == 2)
                                                {
                                                    _15073 = spvDepthCast(_2036).sample_compare(_2036Smplr, _4615.xy, _4504);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_15068 == 3)
                                                    {
                                                        _15073 = spvDepthCast(_2047).sample_compare(_2047Smplr, _4615.xy, _4504);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_15068 == 4)
                                                        {
                                                            _15073 = spvDepthCast(_2058).sample_compare(_2058Smplr, _4615.xy, _4504);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            _15073 = spvDepthCast(_2065).sample_compare(_2065Smplr, _4615.xy, _4504);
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
                                    _4619 = _15052 + _15073;
                                }
                                _15090 = _15052 / float(_4545);
                                break;
                            } while(false);
                            if (_15090 <= 0.0)
                            {
                                _15185 = _14656;
                                _15184 = _14653;
                                break;
                            }
                            _15185 = _14656 + ((_4384 * _15032) * _15090);
                            _15184 = _14653 + (((_4384 * _15090) * _14628.xyz) * powr(fast::max(0.0, dot(fast::normalize(_4284 + _3075), _14629)), _14628.w));
                            break;
                        } while(false);
                    }
                    _14655 = _14656;
                    _14652 = _14653;
                }
                else
                {
                    _14655 = float3(0.0);
                    _14652 = float3(0.0);
                }
                float3 _14651;
                float3 _14654;
                _14654 = _14655;
                _14651 = _14652;
                spvUnsafeArray<uint4, 4> _3935;
                float3 _15286;
                float3 _15287;
                for (int _14642 = 0; _14642 < _2696._m0; _14654 = _15287, _14651 = _15286, _14642++)
                {
                    _3935[0] = _2703._m0[0];
                    _3935[1] = _2703._m0[1];
                    _3935[2] = _2703._m0[2];
                    _3935[3] = _2703._m0[3];
                    if ((_3935[_14642 >> 7][(_14642 >> 5) & 3] & (1u << uint(_14642 & 31))) != 0u)
                    {
                        float3 _15004;
                        float3 _15005;
                        do
                        {
                            float3 _4985 = _2696._m1[_14642]._m0.xyz - _3070._m0;
                            float _4994 = fast::clamp(1.0 - (length(_4985) / _2696._m1[_14642]._m0.w), 0.0, 1.0);
                            if (_4994 <= 0.0)
                            {
                                _15005 = _14654;
                                _15004 = _14651;
                                break;
                            }
                            float3 _5008 = fast::normalize(_317._m2 * float4(_4985, 0.0)).xyz;
                            float _5023 = dot(_5008, _14629);
                            float _14852;
                            if ((((_991._m7 & 112) != int(0u)) || ((_991._m7 & 8) != int(0u))) || (_991._m14 != 0))
                            {
                                _14852 = abs(_5023);
                            }
                            else
                            {
                                _14852 = fast::max(0.0, _5023);
                            }
                            if ((_4994 * _14852) <= 0.0)
                            {
                                _15005 = _14654;
                                _15004 = _14651;
                                break;
                            }
                            float3 _5095 = (_2696._m1[_14642]._m1.xyz * _2696._m1[_14642]._m1.w) * _317._m13;
                            float3 _5108 = powr(fast::max(mix(float3(dot(_5095, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _5095, float3(_317._m14)) * _4994, float3(0.0)), float3(2.2000000476837158203125));
                            float _14910;
                            do
                            {
                                if (_2696._m1[_14642]._m2.x < 0.0)
                                {
                                    _14910 = 1.0;
                                    break;
                                }
                                float2 _5171 = float2(int2(_2014.get_width(), _2014.get_height()));
                                float2 _5178 = _2696._m1[_14642]._m2 / _5171;
                                float3 _5188 = _3070._m0 - _2696._m1[_14642]._m0.xyz;
                                float _5200 = ((_2696._m1[_14642]._m0.w * 3.0) * (length(_5188) / _2696._m1[_14642]._m0.w)) * 0.004999999888241291046142578125;
                                float3 _5222 = (_3070._m0 + ((_3070._m1 * _5200) * (1.0 - fast::max(dot(_3070._m1, fast::normalize(-_5188)), 0.0)))) - _2696._m1[_14642]._m0.xyz;
                                float _5228 = length(_5222) / _2696._m1[_14642]._m0.w;
                                float3 _5359 = abs(_5222);
                                float _5361 = _5359.x;
                                float _5363 = _5359.y;
                                bool _5364 = _5361 >= _5363;
                                bool _5372;
                                if (_5364)
                                {
                                    _5372 = _5361 >= _5359.z;
                                }
                                else
                                {
                                    _5372 = _5364;
                                }
                                int _14855;
                                if (_5372)
                                {
                                    _14855 = (_5222.x > 0.0) ? 0 : 1;
                                }
                                else
                                {
                                    bool _5398 = _5363 >= _5361;
                                    bool _5406;
                                    if (_5398)
                                    {
                                        _5406 = _5363 >= _5359.z;
                                    }
                                    else
                                    {
                                        _5406 = _5398;
                                    }
                                    int _14857;
                                    if (_5406)
                                    {
                                        _14857 = (_5222.y > 0.0) ? 2 : 3;
                                    }
                                    else
                                    {
                                        _14857 = (_5222.z > 0.0) ? 4 : 5;
                                    }
                                    _14855 = _14857;
                                }
                                float3 _14860;
                                float3 _14865;
                                if (_14855 == 0)
                                {
                                    _14865 = float3(0.0, -1.0, 0.0);
                                    _14860 = float3(0.0, 0.0, -1.0);
                                }
                                else
                                {
                                    float3 _14861;
                                    float3 _14866;
                                    if (_14855 == 1)
                                    {
                                        _14866 = float3(0.0, -1.0, 0.0);
                                        _14861 = float3(0.0, 0.0, 1.0);
                                    }
                                    else
                                    {
                                        float3 _14862;
                                        float3 _14867;
                                        if (_14855 == 2)
                                        {
                                            _14867 = float3(0.0, 0.0, 1.0);
                                            _14862 = float3(1.0, 0.0, 0.0);
                                        }
                                        else
                                        {
                                            bool _5470 = _14855 == 3;
                                            float3 _14863;
                                            if (_5470)
                                            {
                                                _14863 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                _14863 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_14855 == 4));
                                            }
                                            _14867 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_5470));
                                            _14862 = _14863;
                                        }
                                        _14866 = _14867;
                                        _14861 = _14862;
                                    }
                                    _14865 = _14866;
                                    _14860 = _14861;
                                }
                                float2 _5240 = float2(0.5) / _5171;
                                float2 _5243 = _5178 + _5240;
                                float2 _5249 = (_5178 + float2(0.03125)) - _5240;
                                float _5256 = _4994 * fast::clamp(fma(-_3080, 0.00048828125, 1.0), 0.0, 1.0);
                                int _14870;
                                if (_5256 > 0.300000011920928955078125)
                                {
                                    _14870 = 1;
                                }
                                else
                                {
                                    _14870 = (_5256 > 0.100000001490116119384765625) ? 2 : 4;
                                }
                                int _5269 = max(1, (_317._m18 / _14870));
                                float _14872;
                                _14872 = 0.0;
                                float _5343;
                                for (int _14871 = 0; _14871 < _5269; _14872 = _5343, _14871++)
                                {
                                    float3 _5315 = _5222 + (((_14860 * fma(_3657, _2281[_14871].x, -(_3655 * _2281[_14871].y))) - (_14865 * fma(_3655, _2281[_14871].x, _3657 * _2281[_14871].y))) * _5200);
                                    float3 _5487 = abs(_5315);
                                    float _5489 = _5487.x;
                                    float _5491 = _5487.y;
                                    bool _5492 = _5489 >= _5491;
                                    bool _5500;
                                    if (_5492)
                                    {
                                        _5500 = _5489 >= _5487.z;
                                    }
                                    else
                                    {
                                        _5500 = _5492;
                                    }
                                    float _14873;
                                    float _14878;
                                    float _14883;
                                    int _14888;
                                    if (_5500)
                                    {
                                        bool _5506 = _5315.x > 0.0;
                                        float _14874;
                                        if (_5506)
                                        {
                                            _14874 = -_5315.z;
                                        }
                                        else
                                        {
                                            _14874 = _5315.z;
                                        }
                                        _14888 = _5506 ? 0 : 1;
                                        _14883 = _5489;
                                        _14878 = -_5315.y;
                                        _14873 = _14874;
                                    }
                                    else
                                    {
                                        bool _5526 = _5491 >= _5489;
                                        bool _5534;
                                        if (_5526)
                                        {
                                            _5534 = _5491 >= _5487.z;
                                        }
                                        else
                                        {
                                            _5534 = _5526;
                                        }
                                        float _14875;
                                        float _14880;
                                        float _14885;
                                        int _14890;
                                        if (_5534)
                                        {
                                            bool _5540 = _5315.y > 0.0;
                                            float _14881;
                                            if (_5540)
                                            {
                                                _14881 = _5315.z;
                                            }
                                            else
                                            {
                                                _14881 = -_5315.z;
                                            }
                                            _14890 = _5540 ? 2 : 3;
                                            _14885 = _5491;
                                            _14880 = _14881;
                                            _14875 = _5315.x;
                                        }
                                        else
                                        {
                                            bool _5558 = _5315.z > 0.0;
                                            float _14877;
                                            if (_5558)
                                            {
                                                _14877 = _5315.x;
                                            }
                                            else
                                            {
                                                _14877 = -_5315.x;
                                            }
                                            _14890 = _5558 ? 4 : 5;
                                            _14885 = _5487.z;
                                            _14880 = -_5315.y;
                                            _14875 = _14877;
                                        }
                                        _14888 = _14890;
                                        _14883 = _14885;
                                        _14878 = _14880;
                                        _14873 = _14875;
                                    }
                                    float2 _5583 = (float2(_14873, _14878) / float2(2.0 * _14883)) + float2(0.5);
                                    _5583.y = 1.0 - _5583.y;
                                    float3 _5339 = float3(fast::clamp(fma(_5583, float2(0.03125), _5178), _5243, _5249), _5228);
                                    float _14893;
                                    do
                                    {
                                        if (_14888 == 0)
                                        {
                                            _14893 = spvDepthCast(_2014).sample_compare(_2014Smplr, _5339.xy, _5228);
                                            break;
                                        }
                                        else
                                        {
                                            if (_14888 == 1)
                                            {
                                                _14893 = spvDepthCast(_2025).sample_compare(_2025Smplr, _5339.xy, _5228);
                                                break;
                                            }
                                            else
                                            {
                                                if (_14888 == 2)
                                                {
                                                    _14893 = spvDepthCast(_2036).sample_compare(_2036Smplr, _5339.xy, _5228);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_14888 == 3)
                                                    {
                                                        _14893 = spvDepthCast(_2047).sample_compare(_2047Smplr, _5339.xy, _5228);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_14888 == 4)
                                                        {
                                                            _14893 = spvDepthCast(_2058).sample_compare(_2058Smplr, _5339.xy, _5228);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            _14893 = spvDepthCast(_2065).sample_compare(_2065Smplr, _5339.xy, _5228);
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
                                    _5343 = _14872 + _14893;
                                }
                                _14910 = _14872 / float(_5269);
                                break;
                            } while(false);
                            if (_14910 <= 0.0)
                            {
                                _15005 = _14654;
                                _15004 = _14651;
                                break;
                            }
                            _15005 = _14654 + ((_5108 * _14852) * _14910);
                            _15004 = _14651 + (((_5108 * _14910) * _14628.xyz) * powr(fast::max(0.0, dot(fast::normalize(_5008 + _3075), _14629)), _14628.w));
                            break;
                        } while(false);
                        _15287 = _15005;
                        _15286 = _15004;
                    }
                    else
                    {
                        _15287 = _14654;
                        _15286 = _14651;
                    }
                }
                float3 _14705;
                do
                {
                    float4 _5759 = _1352.sample(_1352Smplr, _3070._m7);
                    float3 _5767 = ((_5759.xyz * 2.0) - float3(1.0)) * _317._m15;
                    float _5685 = length(_5767);
                    if (_5685 == 0.0)
                    {
                        _14705 = _14654;
                        break;
                    }
                    float _5711 = _5685 * ((dot(_3070._m3, fast::normalize(float3x3(_317._m2[0].xyz, _317._m2[1].xyz, _317._m2[2].xyz) * _5767)) < (-0.25)) ? 0.25 : 1.0);
                    if (_5711 == 0.0)
                    {
                        _14705 = _14654;
                        break;
                    }
                    float3 _5727 = (_3070._m0 * 0.0500000007450580596923828125) + float3(float(_317._m11) * 0.0005000000237487256526947021484375);
                    float3 _5782 = floor(_5727);
                    float3 _5785 = _5727 - _5782;
                    float3 _5793 = (_5785 * _5785) * (float3(3.0) - (_5785 * 2.0));
                    float3 _5867 = fract(_5782 * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _5876 = _5867 + float3(dot(_5867, _5867.yxz + float3(19.1900005340576171875)));
                    float _5878 = _5876.x;
                    float _5880 = _5876.y;
                    float _5883 = _5876.z;
                    float3 _5910 = fract((_5782 + float3(1.0, 0.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _5919 = _5910 + float3(dot(_5910, _5910.yxz + float3(19.1900005340576171875)));
                    float _5921 = _5919.x;
                    float _5923 = _5919.y;
                    float _5926 = _5919.z;
                    float _5807 = _5793.x;
                    float3 _5953 = fract((_5782 + float3(0.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _5962 = _5953 + float3(dot(_5953, _5953.yxz + float3(19.1900005340576171875)));
                    float _5964 = _5962.x;
                    float _5966 = _5962.y;
                    float _5969 = _5962.z;
                    float3 _5996 = fract((_5782 + float3(1.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6005 = _5996 + float3(dot(_5996, _5996.yxz + float3(19.1900005340576171875)));
                    float _6007 = _6005.x;
                    float _6009 = _6005.y;
                    float _6012 = _6005.z;
                    float _5825 = _5793.z;
                    float3 _6039 = fract((_5782 + float3(0.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6048 = _6039 + float3(dot(_6039, _6039.yxz + float3(19.1900005340576171875)));
                    float _6050 = _6048.x;
                    float _6052 = _6048.y;
                    float _6055 = _6048.z;
                    float3 _6082 = fract((_5782 + float3(1.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6091 = _6082 + float3(dot(_6082, _6082.yxz + float3(19.1900005340576171875)));
                    float _6093 = _6091.x;
                    float _6095 = _6091.y;
                    float _6098 = _6091.z;
                    float3 _6125 = fract((_5782 + float3(0.0, 1.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6134 = _6125 + float3(dot(_6125, _6125.yxz + float3(19.1900005340576171875)));
                    float _6136 = _6134.x;
                    float _6138 = _6134.y;
                    float _6141 = _6134.z;
                    float3 _6168 = fract((_5782 + float3(1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6177 = _6168 + float3(dot(_6168, _6168.yxz + float3(19.1900005340576171875)));
                    float _6179 = _6177.x;
                    float _6181 = _6177.y;
                    float _6184 = _6177.z;
                    float _5862 = mix(mix(mix(dot(_5785, float3(-1.0) + (fract(float3((_5878 + _5880) * _5883, (_5878 + _5883) * _5880, (_5880 + _5883) * _5878)) * 2.0)), dot(_5785 - float3(1.0, 0.0, 0.0), float3(-1.0) + (fract(float3((_5921 + _5923) * _5926, (_5921 + _5926) * _5923, (_5923 + _5926) * _5921)) * 2.0)), _5807), mix(dot(_5785 - float3(0.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_5964 + _5966) * _5969, (_5964 + _5969) * _5966, (_5966 + _5969) * _5964)) * 2.0)), dot(_5785 - float3(1.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_6007 + _6009) * _6012, (_6007 + _6012) * _6009, (_6009 + _6012) * _6007)) * 2.0)), _5807), _5825), mix(mix(dot(_5785 - float3(0.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_6050 + _6052) * _6055, (_6050 + _6055) * _6052, (_6052 + _6055) * _6050)) * 2.0)), dot(_5785 - float3(1.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_6093 + _6095) * _6098, (_6093 + _6098) * _6095, (_6095 + _6098) * _6093)) * 2.0)), _5807), mix(dot(_5785 - float3(0.0, 1.0, 1.0), float3(-1.0) + (fract(float3((_6136 + _6138) * _6141, (_6136 + _6141) * _6138, (_6138 + _6141) * _6136)) * 2.0)), dot(_5785 - float3(1.0), float3(-1.0) + (fract(float3((_6179 + _6181) * _6184, (_6179 + _6184) * _6181, (_6181 + _6184) * _6179)) * 2.0)), _5807), _5825), _5793.y);
                    _14705 = _14654 + fast::max(float3(0.0), ((_4091 + _14654) * _5711) * fast::clamp(powr(1.019999980926513671875 - abs(_5862), 5.0), 0.0, 1.0));
                    break;
                } while(false);
                float3 _3669 = float3(_3635);
                _14711 = mix(_4091, _3070._m9, _3669);
                _14710 = mix(_14705, _3070._m10, _3669);
                _14709 = _14651 * (1.0 - _3635);
            }
            else
            {
                _14711 = _3070._m9;
                _14710 = _3070._m10;
                _14709 = float3(0.0);
            }
            bool _6229 = (_991._m7 & 112) != int(0u);
            bool _6233 = (_991._m7 & 8) != int(0u);
            bool _6236 = _991._m14 != 0;
            float3 _14724;
            float3 _14725;
            _14725 = _14710;
            _14724 = _14709;
            float3 _15300;
            float3 _15301;
            float _15355;
            float _14767;
            for (int _14723 = 0; _14723 < _317._m27; _14767 = _15355, _14725 = _15301, _14724 = _15300, _14723++)
            {
                float3 _6256 = fast::normalize(_317._m2 * float4(_317._m29[_14723]._m0.xyz, 0.0)).xyz;
                float _6260 = dot(_6256, _14629);
                float _14735;
                if ((_6229 || _6233) || _6236)
                {
                    _14735 = abs(_6260);
                }
                else
                {
                    _14735 = fast::max(0.0, _6260);
                }
                if (_14735 <= 0.0)
                {
                    _15355 = _14767;
                    _15301 = _14725;
                    _15300 = _14724;
                    continue;
                }
                float _14781;
                if (_317._m29[_14723]._m5 > 0.0)
                {
                    float _6375 = mix(1.0, _1545.sample(_1545Smplr, (((_3070._m0.xy + (_317._m41.xy * (_317._m41.z - _3070._m0.z))) - _317._m40.xy) * _317._m40.zw), level(0.0)).x, _317._m29[_14723]._m5 * fast::clamp(fma(-(_3070._m0.z - _317._m41.z), _317._m41.w, 1.0), 0.0, 1.0));
                    if (_6375 <= 0.0)
                    {
                        _15355 = _14767;
                        _15301 = _14725;
                        _15300 = _14724;
                        continue;
                    }
                    _14781 = _6375;
                }
                else
                {
                    _14781 = 1.0;
                }
                float3 _6296 = fast::normalize(_3070._m1);
                float _14762;
                do
                {
                    if (_317._m29[_14723]._m3 == 0)
                    {
                        _14762 = 1.0;
                        break;
                    }
                    float2 _6427 = float2(1.0) / float2(int3(_1660.get_width(), _1660.get_height(), _1660.get_array_size()).xy);
                    bool _14754;
                    float _14763;
                    int _14738 = 0;
                    for (;;)
                    {
                        if (_14738 < _317._m29[_14723]._m3)
                        {
                            int _6510 = _14738 / 4;
                            int _6512 = spvSMod(_14738, 4);
                            float4 _6528 = _317._m29[_14723]._m7[_14738] * float4(_3070._m0 + (_6296 * _317._m29[_14723]._m2[_6510][_6512]), 1.0);
                            float _6532 = fma(_6528.x, 0.5, 0.5);
                            float _6536 = fma(-_6528.y, 0.5, 0.5);
                            float _6538 = _6528.z;
                            float3 _6539 = float3(_6532, _6536, _6538);
                            float _15397 = -_6427.x;
                            float _6556 = fma(_15397, 2.0, fast::min(fast::min(_6532, _6536), fast::min(1.0 - _6532, 1.0 - _6536)));
                            if (!(_6556 >= 0.0))
                            {
                                _14738++;
                                continue;
                            }
                            float _6604 = float(_317._m29[_14723]._m4 + _14738);
                            int _14739;
                            float _14740;
                            _14740 = 0.0;
                            _14739 = -1;
                            float _14761;
                            for (; _14739 <= 1; _14740 = _14761, _14739++)
                            {
                                _14761 = _14740;
                                for (int _14759 = -1; _14759 <= 1; )
                                {
                                    float4 _6631 = float4(fma(float2(float(_14739), float(_14759)), _6427, _6539.xy), _6604, _6538);
                                    _14761 += spvDepthCast(_1660).sample_compare(_1660Smplr, _6631.xy, uint(rint(_6631.z)), _6538);
                                    _14759++;
                                    continue;
                                }
                            }
                            float _6645 = _14740 * 0.111111111938953399658203125;
                            int _6576 = _14738 + 1;
                            bool _6582 = _317._m29[_14723]._m6 > 0.0;
                            float _14741;
                            if ((_6576 == _317._m29[_14723]._m3) && _6582)
                            {
                                _14741 = mix(1.0, _6645, fast::clamp(_6556 / _317._m29[_14723]._m6, 0.0, 1.0));
                            }
                            else
                            {
                                _14741 = _6645;
                            }
                            float _6452 = _6556 * 10.0;
                            bool _6454 = _6452 < 1.0;
                            bool _6461;
                            if (_6454)
                            {
                                _6461 = _6576 < _317._m29[_14723]._m3;
                            }
                            else
                            {
                                _6461 = _6454;
                            }
                            float _14751;
                            if (_6461)
                            {
                                float4 _6670 = _317._m29[_14723]._m7[_6576] * float4(_3070._m0 + (_6296 * _317._m29[_14723]._m2[_6576 / 4][spvSMod(_6576, 4)]), 1.0);
                                float _6674 = fma(_6670.x, 0.5, 0.5);
                                float _6678 = fma(-_6670.y, 0.5, 0.5);
                                float _6680 = _6670.z;
                                float3 _6681 = float3(_6674, _6678, _6680);
                                float _6698 = fma(_15397, 2.0, fast::min(fast::min(_6674, _6678), fast::min(1.0 - _6674, 1.0 - _6678)));
                                float _14752;
                                if (_6698 >= 0.0)
                                {
                                    float _6746 = float(_317._m29[_14723]._m4 + _6576);
                                    int _14746;
                                    float _14747;
                                    _14747 = 0.0;
                                    _14746 = -1;
                                    float _14758;
                                    for (; _14746 <= 1; _14747 = _14758, _14746++)
                                    {
                                        _14758 = _14747;
                                        for (int _14756 = -1; _14756 <= 1; )
                                        {
                                            float4 _6773 = float4(fma(float2(float(_14746), float(_14756)), _6427, _6681.xy), _6746, _6680);
                                            _14758 += spvDepthCast(_1660).sample_compare(_1660Smplr, _6773.xy, uint(rint(_6773.z)), _6680);
                                            _14756++;
                                            continue;
                                        }
                                    }
                                    float _6787 = _14747 * 0.111111111938953399658203125;
                                    float _14748;
                                    if (((_14738 + 2) == _317._m29[_14723]._m3) && _6582)
                                    {
                                        _14748 = mix(1.0, _6787, fast::clamp(_6698 / _317._m29[_14723]._m6, 0.0, 1.0));
                                    }
                                    else
                                    {
                                        _14748 = _6787;
                                    }
                                    _14752 = mix(_14748, _14741, _6452);
                                }
                                else
                                {
                                    float _14753;
                                    if (_6582)
                                    {
                                        _14753 = mix(1.0, _14741, _6452);
                                    }
                                    else
                                    {
                                        _14753 = _14741;
                                    }
                                    _14752 = _14753;
                                }
                                _14751 = _14752;
                            }
                            else
                            {
                                _14751 = _14741;
                            }
                            _14763 = _14751;
                            _14754 = true;
                            break;
                        }
                        else
                        {
                            _14763 = _14767;
                            _14754 = false;
                            break;
                        }
                    }
                    if (_14754)
                    {
                        _14762 = _14763;
                        break;
                    }
                    _14762 = 1.0;
                    break;
                } while(false);
                float _6302 = _14781 * _14762;
                if (_6302 <= 0.0)
                {
                    _15355 = _14762;
                    _15301 = _14725;
                    _15300 = _14724;
                    continue;
                }
                float3 _6807 = (_317._m29[_14723]._m1.xyz * _317._m29[_14723]._m1.w) * _317._m13;
                float3 _6820 = powr(fast::max(mix(float3(dot(_6807, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _6807, float3(_317._m14)), float3(0.0)), float3(2.2000000476837158203125));
                _15355 = _14762;
                _15301 = _14725 + ((_6820 * _14735) * _6302);
                _15300 = _14724 + (((_6820 * _6302) * _14628.xyz) * powr(fast::max(0.0, dot(fast::normalize(_6256 + _3075), _14629)), _14628.w));
            }
            float4 _3210 = out.m_3064;
            float3 _6868 = powr(fast::max(fma(powr(fast::max(_3210.xyz, float3(0.0)), float3(2.2000000476837158203125)), (_14711 * fma(-in.m_3026, _317._m16, 1.0)) + _14725, _14724), float3(0.0)), float3(0.4545454680919647216796875));
            out.m_3064.x = _6868.x;
            out.m_3064.y = _6868.y;
            out.m_3064.z = _6868.z;
            float4 _3223 = out.m_3064;
            float _6876 = _317._m6.w * _317._m34;
            float3 _6951 = -(transpose(float3x3(_317._m2[0].xyz, _317._m2[1].xyz, _317._m2[2].xyz)) * _317._m2[3].xyz);
            float _6903 = _6951.z;
            float _6907 = fast::min(_6903, _3070._m0.z);
            float _6911 = fast::max(_6903, _3070._m0.z);
            float _6914 = _6911 - _6907;
            float _14726;
            if (_6914 > 1.0)
            {
                _14726 = fma(_317._m37, exp((-fast::max(fast::max(_6907, _317._m35) - _317._m35, 0.0)) / _317._m37) - exp((-fast::max(fast::max(_6911, _317._m35) - _317._m35, 0.0)) / _317._m37), fast::min(_6911, _317._m35) - fast::min(_6907, _317._m35)) / _6914;
            }
            else
            {
                _14726 = exp((-fast::max(fma(0.5, _6907 + _6911, -_317._m35), 0.0)) / _317._m37);
            }
            float3 _3236 = mix(_3223.xyz, _317._m6.xyz, float3(_6876 * smoothstep(_317._m7.x, fast::max(_317._m7.y, _317._m7.x + 1.0), _3080 * mix(_14726, 1.0, _317._m36))));
            out.m_3064.x = _3236.x;
            out.m_3064.y = _3236.y;
            out.m_3064.z = _3236.z;
            float _14731;
            do
            {
                if (_317._m6.w <= 0.0)
                {
                    _14731 = 0.0;
                    break;
                }
                float _14727;
                do
                {
                    if (_317._m28.y <= 0.0)
                    {
                        _14727 = 0.0;
                        break;
                    }
                    _14727 = smoothstep(_317._m28.x, fast::max(_317._m28.y, _317._m28.x + 1.0), distance(_6951, _3070._m0));
                    break;
                } while(false);
                float _14730;
                do
                {
                    if (_317._m7.w <= 0.0)
                    {
                        _14730 = 0.0;
                        break;
                    }
                    float _14729;
                    _14729 = 0.0;
                    for (int _14728 = 0; _14728 < 16; )
                    {
                        float2 _7118 = mix(_6951.xy, _3070._m0.xy, float2((float(_14728) + 0.5) * 0.0625));
                        float2 _7129 = fast::min(_7118 - _317._m8.xy, _317._m8.zw - _7118);
                        _14729 += (1.0 - smoothstep(0.0, _317._m7.w, fast::min(_7129.x, _7129.y)));
                        _14728++;
                        continue;
                    }
                    _14730 = 1.0 - exp(-(((_14729 * 0.375) * distance(_6951.xy, _3070._m0.xy)) / _317._m7.w));
                    break;
                } while(false);
                _14731 = _317._m6.w * fast::max(_14727, _14730);
                break;
            } while(false);
            if (_14731 > 0.0)
            {
                float4 _3252 = out.m_3064;
                float3 _7169 = fast::normalize(_3070._m0 - _6951);
                float4 _7203 = _890.sample(_890Smplr, float3(-_7169.x, _7169.yz));
                float _7226 = fast::max(dot(_7169, _317._m31.xyz), 0.0);
                float _7230 = 1.0 - abs(_7169.z);
                float _14733;
                do
                {
                    if (_317._m7.z <= 0.0)
                    {
                        _14733 = 0.0;
                        break;
                    }
                    float3 _7285 = fast::normalize(_7169);
                    float _7287 = _7285.z;
                    float _14732;
                    if (_7287 > 0.0)
                    {
                        _14732 = fast::clamp(fma(_317._m37, exp((-fast::max(fast::max(_6903, _317._m35) - _317._m35, 0.0)) / _317._m37), fast::max(_317._m35 - _6903, 0.0)) / (_7287 * _317._m7.y), 0.0, 1.0);
                    }
                    else
                    {
                        _14732 = 1.0;
                    }
                    _14733 = (_6876 * (1.0 - smoothstep(0.0, _317._m7.z, _7287))) * mix(_14732, 1.0, _317._m36);
                    break;
                } while(false);
                float3 _3260 = mix(_3252.xyz, mix(fma(_7203.xyz, _317._m30.xyz, _317._m33.xyz * fma((((_7226 * _7226) * _7226) * _7226) * _7230, _7230, 0.5 * powr(_7226, 64.0))), _317._m6.xyz, float3(fast::max(_14733, _317._m6.w * _317._m30.w))), float3(_14731));
                out.m_3064.x = _3260.x;
                out.m_3064.y = _3260.y;
                out.m_3064.z = _3260.z;
            }
        }
        else
        {
            float4 _13846;
            if ((_991._m14 & 33554432) == 33554432)
            {
                float3 _7418 = -(transpose(float3x3(_317._m2[0].xyz, _317._m2[1].xyz, _317._m2[2].xyz)) * _317._m2[3].xyz);
                float3 _7373 = fast::normalize(_3070._m0 - _7418);
                float3 _7378 = faceforward(fast::normalize(_3070._m1), _7373, _3070._m1);
                float _7383 = fast::clamp(1.0 + dot(_7378, _7373), 0.0, 1.0);
                float3 _7386 = reflect(_7373, _7378);
                float4 _7434 = _890.sample(_890Smplr, float3(-_7386.x, _7386.yz));
                float _7457 = fast::max(dot(_7386, _317._m31.xyz), 0.0);
                float _7461 = 1.0 - abs(_7386.z);
                float _13845;
                do
                {
                    if (_317._m7.z <= 0.0)
                    {
                        _13845 = 0.0;
                        break;
                    }
                    float3 _7516 = fast::normalize(_7386);
                    float _7518 = _7516.z;
                    float _13844;
                    if (_7518 > 0.0)
                    {
                        float _7522 = _7418.z;
                        _13844 = fast::clamp(fma(_317._m37, exp((-fast::max(fast::max(_7522, _317._m35) - _317._m35, 0.0)) / _317._m37), fast::max(_317._m35 - _7522, 0.0)) / (_7518 * _317._m7.y), 0.0, 1.0);
                    }
                    else
                    {
                        _13844 = 1.0;
                    }
                    _13845 = ((_317._m6.w * _317._m34) * (1.0 - smoothstep(0.0, _317._m7.z, _7518))) * mix(_13844, 1.0, _317._m36);
                    break;
                } while(false);
                _13846 = float4(mix(fma(_7434.xyz, _317._m30.xyz, _317._m33.xyz * fma((((_7457 * _7457) * _7457) * _7457) * _7461, _7461, 0.5 * powr(_7457, 64.0))), _317._m6.xyz, float3(fast::max(_13845, _317._m6.w * _317._m30.w))), mix(0.07999999821186065673828125, 1.0, (((_7383 * _7383) * _7383) * _7383) * _7383)) * _3070._m8;
            }
            else
            {
                float4 _13843;
                do
                {
                    if ((_991._m14 & 2048) == 2048)
                    {
                        _13843 = mix(_1106.sample(_1106Smplr, _3070._m6), _1110.sample(_1110Smplr, _3070._m6), float4(_991._m21));
                        break;
                    }
                    _13843 = _1106.sample(_1106Smplr, _3070._m6);
                    break;
                } while(false);
                _13846 = _13843 * _3070._m8;
            }
            float4 _13849;
            if (_317._m26 == 2)
            {
                float3 _13847;
                do
                {
                    int3 _7680 = clamp(int3(floor(fma(_3070._m0 - _317._m5._m0.xyz, float3(0.03125), float3(0.001000000047497451305389404296875)))), int3(0), int3(_317._m5._m3.xyz) - int3(1));
                    int _7707 = (((((_7680.z * int(_317._m5._m3.y)) + _7680.y) * int(_317._m5._m3.x)) + _7680.x) * 2) + 1;
                    if (_1278._m0[_7707] < 3)
                    {
                        _13847 = float3(0.0, 0.20000000298023223876953125, 1.0);
                        break;
                    }
                    else
                    {
                        if (_1278._m0[_7707] < 6)
                        {
                            _13847 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                            break;
                        }
                        else
                        {
                            if (_1278._m0[_7707] < 9)
                            {
                                _13847 = float3(1.0, 0.60000002384185791015625, 0.0);
                                break;
                            }
                        }
                    }
                    _13847 = float3(1.0, 0.100000001490116119384765625, 0.0);
                    break;
                } while(false);
                float3 _7629 = _13847 * (0.5 + dot(_13846.xyz, float3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625)));
                float4 _13583 = _13846;
                _13583.x = _7629.x;
                _13583.y = _7629.y;
                _13583.z = _7629.z;
                _13849 = _13583;
            }
            else
            {
                _13849 = _13846;
            }
            out.m_3064 = _13849;
            if ((_991._m14 & 65536) == 65536)
            {
                float _7743 = fast::clamp((_3080 - _317._m17) * 0.0078125, 0.0, 1.0);
                bool _7748 = _7743 < 1.0;
                float4 _13970;
                float3 _13971;
                if ((_317._m27 > 0) || _7748)
                {
                    float4 _13964;
                    float3 _13965;
                    if ((_991._m14 & 131072) == 131072)
                    {
                        _13965 = fast::normalize(_3070._m3);
                        _13964 = float4(_13849.xyz, powr(1.0 + _991._m11, 4.0));
                    }
                    else
                    {
                        float3 _7880 = float3(_3070._m6, 1.0);
                        float3 _7891 = float3(_991._m9, _991._m9, 1.0);
                        float3 _7915 = float3(_3070._m6, 2.0);
                        float4 _7916 = _967.sample(_967Smplr, _7915.xy, uint(rint(_7915.z)));
                        float2 _7948;
                        _7948.x = _967.calculate_clamped_lod(_967Smplr, _3070._m6);
                        _7948.y = _967.calculate_unclamped_lod(_967Smplr, _3070._m6);
                        float _7970 = powr(fma(_991._m11, _7916.w, 1.0), 4.0);
                        _13965 = fast::normalize(float3x3(_3070._m4, _3070._m5, _3070._m3) * (((_967.sample(_967Smplr, _7880.xy, uint(rint(_7880.z))).xyz * 2.0) - float3(1.0)) * _7891));
                        _13964 = float4(_7916.xyz * _991._m10, _7970 * fast::min(1.0 / fma(_7970, (1.0 / fast::clamp(length(((_967.sample(_967Smplr, _7880.xy, uint(rint(_7880.z)), level(0.0)).xyz * 2.0) - float3(1.0)) * _7891), 0.0, 1.0)) - 1.0, 1.0), 1.0 / fma(_7970, (1.0 / fast::clamp(length(((_967.sample(_967Smplr, _7880.xy, uint(rint(_7880.z)), level(fast::max(1.0, _7948.x))).xyz * 2.0) - float3(1.0)) * _7891), 0.0, 1.0)) - 1.0, 1.0)));
                    }
                    float3 _8022 = powr(fast::max(_13964.xyz, float3(0.0)), float3(2.2000000476837158203125));
                    float4 _13598 = _13964;
                    _13598.x = _8022.x;
                    _13598.y = _8022.y;
                    _13598.z = _8022.z;
                    _13971 = _13965;
                    _13970 = _13598;
                }
                else
                {
                    _13971 = _13870;
                    _13970 = _13892;
                }
                float3 _14051;
                float3 _14052;
                float3 _14053;
                if (_7748)
                {
                    float _8030 = fract(sin(dot(_3070._m0, float3(12.98980045318603515625, 78.233001708984375, 45.16400146484375))) * 43758.546875) * 6.28318500518798828125;
                    float _7763 = sin(_8030);
                    float _7765 = cos(_8030);
                    float3 _8145 = fast::normalize(_3070._m1);
                    float _8167 = fma(0.5, _8145.z, 0.5);
                    float4 _8204 = _1367.sample(_1367Smplr, _3070._m7);
                    float _8176 = fast::max(0.25, _8204.y) * fma(-_8204.x, _317._m16, 1.0);
                    float3 _13982;
                    _13982 = float3(0.0);
                    for (int _13981 = 0; _13981 < _317._m27; )
                    {
                        float3 _8264 = (_317._m29[_13981]._m1.xyz * _317._m29[_13981]._m1.w) * _317._m13;
                        _13982 += (powr(fast::max(mix(float3(dot(_8264, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _8264, float3(_317._m14)), float3(0.0)), float3(2.2000000476837158203125)) * fast::max(_317._m29[_13981]._m0.z, 0.0));
                        _13981++;
                        continue;
                    }
                    float3 _8199 = (powr(fast::max((powr(float3(2.0) + _890.sample(_890Smplr, _8145, level(6.0)).xyz, float3(2.0)) * float3(_317._m12)) * _8176, float3(0.0)), float3(2.2000000476837158203125)) * mix(0.5, 1.0, _8167)) + (((_13982 * float3(0.1500000059604644775390625, 0.1599999964237213134765625, 0.0900000035762786865234375)) * powr(fast::max(float3(_8176), float3(0.0)), float3(2.2000000476837158203125))) * (1.0 - _8167));
                    float3 _13994;
                    float3 _13997;
                    if (_317._m23 == 0)
                    {
                        int3 _8305 = clamp(int3(floor(fma(_3070._m0 - _317._m5._m0.xyz, float3(0.03125), float3(0.001000000047497451305389404296875)))), int3(0), int3(_317._m5._m3.xyz) - int3(1));
                        int _8326 = ((((_8305.z * int(_317._m5._m3.y)) + _8305.y) * int(_317._m5._m3.x)) + _8305.x) * 2;
                        int _8332 = _8326 + 1;
                        float3 _13995;
                        float3 _13998;
                        _13998 = float3(0.0);
                        _13995 = float3(0.0);
                        float3 _14541;
                        float3 _14542;
                        for (int _13983 = 0; _13983 < _1278._m0[_8332]; _13998 = _14542, _13995 = _14541, _13983++)
                        {
                            int _8075 = _1278._m0[_8326] + _13983;
                            do
                            {
                                float3 _8369 = _2666._m1[_1295._m0[_8075]]._m0.xyz - _3070._m0;
                                float _8378 = fast::clamp(1.0 - (length(_8369) / _2666._m1[_1295._m0[_8075]]._m0.w), 0.0, 1.0);
                                if (_8378 <= 0.0)
                                {
                                    _14542 = _13998;
                                    _14541 = _13995;
                                    break;
                                }
                                float3 _8392 = fast::normalize(_317._m2 * float4(_8369, 0.0)).xyz;
                                float _8407 = dot(_8392, _13971);
                                float _14389;
                                if ((((_991._m7 & 112) != int(0u)) || ((_991._m7 & 8) != int(0u))) || (_991._m14 != 0))
                                {
                                    _14389 = abs(_8407);
                                }
                                else
                                {
                                    _14389 = fast::max(0.0, _8407);
                                }
                                if ((_8378 * _14389) <= 0.0)
                                {
                                    _14542 = _13998;
                                    _14541 = _13995;
                                    break;
                                }
                                float3 _8479 = (_2666._m1[_1295._m0[_8075]]._m1.xyz * _2666._m1[_1295._m0[_8075]]._m1.w) * _317._m13;
                                float3 _8492 = powr(fast::max(mix(float3(dot(_8479, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _8479, float3(_317._m14)) * _8378, float3(0.0)), float3(2.2000000476837158203125));
                                float _14447;
                                do
                                {
                                    if (_2666._m1[_1295._m0[_8075]]._m2.x < 0.0)
                                    {
                                        _14447 = 1.0;
                                        break;
                                    }
                                    float2 _8555 = float2(int2(_2014.get_width(), _2014.get_height()));
                                    float2 _8562 = _2666._m1[_1295._m0[_8075]]._m2 / _8555;
                                    float3 _8572 = _3070._m0 - _2666._m1[_1295._m0[_8075]]._m0.xyz;
                                    float _8584 = ((_2666._m1[_1295._m0[_8075]]._m0.w * 3.0) * (length(_8572) / _2666._m1[_1295._m0[_8075]]._m0.w)) * 0.004999999888241291046142578125;
                                    float3 _8606 = (_3070._m0 + ((_3070._m1 * _8584) * (1.0 - fast::max(dot(_3070._m1, fast::normalize(-_8572)), 0.0)))) - _2666._m1[_1295._m0[_8075]]._m0.xyz;
                                    float _8612 = length(_8606) / _2666._m1[_1295._m0[_8075]]._m0.w;
                                    float3 _8743 = abs(_8606);
                                    float _8745 = _8743.x;
                                    float _8747 = _8743.y;
                                    bool _8748 = _8745 >= _8747;
                                    bool _8756;
                                    if (_8748)
                                    {
                                        _8756 = _8745 >= _8743.z;
                                    }
                                    else
                                    {
                                        _8756 = _8748;
                                    }
                                    int _14392;
                                    if (_8756)
                                    {
                                        _14392 = (_8606.x > 0.0) ? 0 : 1;
                                    }
                                    else
                                    {
                                        bool _8782 = _8747 >= _8745;
                                        bool _8790;
                                        if (_8782)
                                        {
                                            _8790 = _8747 >= _8743.z;
                                        }
                                        else
                                        {
                                            _8790 = _8782;
                                        }
                                        int _14394;
                                        if (_8790)
                                        {
                                            _14394 = (_8606.y > 0.0) ? 2 : 3;
                                        }
                                        else
                                        {
                                            _14394 = (_8606.z > 0.0) ? 4 : 5;
                                        }
                                        _14392 = _14394;
                                    }
                                    float3 _14397;
                                    float3 _14402;
                                    if (_14392 == 0)
                                    {
                                        _14402 = float3(0.0, -1.0, 0.0);
                                        _14397 = float3(0.0, 0.0, -1.0);
                                    }
                                    else
                                    {
                                        float3 _14398;
                                        float3 _14403;
                                        if (_14392 == 1)
                                        {
                                            _14403 = float3(0.0, -1.0, 0.0);
                                            _14398 = float3(0.0, 0.0, 1.0);
                                        }
                                        else
                                        {
                                            float3 _14399;
                                            float3 _14404;
                                            if (_14392 == 2)
                                            {
                                                _14404 = float3(0.0, 0.0, 1.0);
                                                _14399 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                bool _8854 = _14392 == 3;
                                                float3 _14400;
                                                if (_8854)
                                                {
                                                    _14400 = float3(1.0, 0.0, 0.0);
                                                }
                                                else
                                                {
                                                    _14400 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_14392 == 4));
                                                }
                                                _14404 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_8854));
                                                _14399 = _14400;
                                            }
                                            _14403 = _14404;
                                            _14398 = _14399;
                                        }
                                        _14402 = _14403;
                                        _14397 = _14398;
                                    }
                                    float2 _8624 = float2(0.5) / _8555;
                                    float2 _8627 = _8562 + _8624;
                                    float2 _8633 = (_8562 + float2(0.03125)) - _8624;
                                    float _8640 = _8378 * fast::clamp(fma(-_3080, 0.00048828125, 1.0), 0.0, 1.0);
                                    int _14407;
                                    if (_8640 > 0.300000011920928955078125)
                                    {
                                        _14407 = 1;
                                    }
                                    else
                                    {
                                        _14407 = (_8640 > 0.100000001490116119384765625) ? 2 : 4;
                                    }
                                    int _8653 = max(1, (_317._m18 / _14407));
                                    float _14409;
                                    _14409 = 0.0;
                                    float _8727;
                                    for (int _14408 = 0; _14408 < _8653; _14409 = _8727, _14408++)
                                    {
                                        float3 _8699 = _8606 + (((_14397 * fma(_7765, _2281[_14408].x, -(_7763 * _2281[_14408].y))) - (_14402 * fma(_7763, _2281[_14408].x, _7765 * _2281[_14408].y))) * _8584);
                                        float3 _8871 = abs(_8699);
                                        float _8873 = _8871.x;
                                        float _8875 = _8871.y;
                                        bool _8876 = _8873 >= _8875;
                                        bool _8884;
                                        if (_8876)
                                        {
                                            _8884 = _8873 >= _8871.z;
                                        }
                                        else
                                        {
                                            _8884 = _8876;
                                        }
                                        float _14410;
                                        float _14415;
                                        float _14420;
                                        int _14425;
                                        if (_8884)
                                        {
                                            bool _8890 = _8699.x > 0.0;
                                            float _14411;
                                            if (_8890)
                                            {
                                                _14411 = -_8699.z;
                                            }
                                            else
                                            {
                                                _14411 = _8699.z;
                                            }
                                            _14425 = _8890 ? 0 : 1;
                                            _14420 = _8873;
                                            _14415 = -_8699.y;
                                            _14410 = _14411;
                                        }
                                        else
                                        {
                                            bool _8910 = _8875 >= _8873;
                                            bool _8918;
                                            if (_8910)
                                            {
                                                _8918 = _8875 >= _8871.z;
                                            }
                                            else
                                            {
                                                _8918 = _8910;
                                            }
                                            float _14412;
                                            float _14417;
                                            float _14422;
                                            int _14427;
                                            if (_8918)
                                            {
                                                bool _8924 = _8699.y > 0.0;
                                                float _14418;
                                                if (_8924)
                                                {
                                                    _14418 = _8699.z;
                                                }
                                                else
                                                {
                                                    _14418 = -_8699.z;
                                                }
                                                _14427 = _8924 ? 2 : 3;
                                                _14422 = _8875;
                                                _14417 = _14418;
                                                _14412 = _8699.x;
                                            }
                                            else
                                            {
                                                bool _8942 = _8699.z > 0.0;
                                                float _14414;
                                                if (_8942)
                                                {
                                                    _14414 = _8699.x;
                                                }
                                                else
                                                {
                                                    _14414 = -_8699.x;
                                                }
                                                _14427 = _8942 ? 4 : 5;
                                                _14422 = _8871.z;
                                                _14417 = -_8699.y;
                                                _14412 = _14414;
                                            }
                                            _14425 = _14427;
                                            _14420 = _14422;
                                            _14415 = _14417;
                                            _14410 = _14412;
                                        }
                                        float2 _8967 = (float2(_14410, _14415) / float2(2.0 * _14420)) + float2(0.5);
                                        _8967.y = 1.0 - _8967.y;
                                        float3 _8723 = float3(fast::clamp(fma(_8967, float2(0.03125), _8562), _8627, _8633), _8612);
                                        float _14430;
                                        do
                                        {
                                            if (_14425 == 0)
                                            {
                                                _14430 = spvDepthCast(_2014).sample_compare(_2014Smplr, _8723.xy, _8612);
                                                break;
                                            }
                                            else
                                            {
                                                if (_14425 == 1)
                                                {
                                                    _14430 = spvDepthCast(_2025).sample_compare(_2025Smplr, _8723.xy, _8612);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_14425 == 2)
                                                    {
                                                        _14430 = spvDepthCast(_2036).sample_compare(_2036Smplr, _8723.xy, _8612);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_14425 == 3)
                                                        {
                                                            _14430 = spvDepthCast(_2047).sample_compare(_2047Smplr, _8723.xy, _8612);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            if (_14425 == 4)
                                                            {
                                                                _14430 = spvDepthCast(_2058).sample_compare(_2058Smplr, _8723.xy, _8612);
                                                                break;
                                                            }
                                                            else
                                                            {
                                                                _14430 = spvDepthCast(_2065).sample_compare(_2065Smplr, _8723.xy, _8612);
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
                                        _8727 = _14409 + _14430;
                                    }
                                    _14447 = _14409 / float(_8653);
                                    break;
                                } while(false);
                                if (_14447 <= 0.0)
                                {
                                    _14542 = _13998;
                                    _14541 = _13995;
                                    break;
                                }
                                _14542 = _13998 + ((_8492 * _14389) * _14447);
                                _14541 = _13995 + (((_8492 * _14447) * _13970.xyz) * powr(fast::max(0.0, dot(fast::normalize(_8392 + _3075), _13971)), _13970.w));
                                break;
                            } while(false);
                        }
                        _13997 = _13998;
                        _13994 = _13995;
                    }
                    else
                    {
                        _13997 = float3(0.0);
                        _13994 = float3(0.0);
                    }
                    float3 _13993;
                    float3 _13996;
                    _13996 = _13997;
                    _13993 = _13994;
                    spvUnsafeArray<uint4, 4> _8043;
                    float3 _15213;
                    float3 _15214;
                    for (int _13984 = 0; _13984 < _2696._m0; _13996 = _15214, _13993 = _15213, _13984++)
                    {
                        _8043[0] = _2703._m0[0];
                        _8043[1] = _2703._m0[1];
                        _8043[2] = _2703._m0[2];
                        _8043[3] = _2703._m0[3];
                        if ((_8043[_13984 >> 7][(_13984 >> 5) & 3] & (1u << uint(_13984 & 31))) != 0u)
                        {
                            float3 _14361;
                            float3 _14362;
                            do
                            {
                                float3 _9093 = _2696._m1[_13984]._m0.xyz - _3070._m0;
                                float _9102 = fast::clamp(1.0 - (length(_9093) / _2696._m1[_13984]._m0.w), 0.0, 1.0);
                                if (_9102 <= 0.0)
                                {
                                    _14362 = _13996;
                                    _14361 = _13993;
                                    break;
                                }
                                float3 _9116 = fast::normalize(_317._m2 * float4(_9093, 0.0)).xyz;
                                float _9131 = dot(_9116, _13971);
                                float _14209;
                                if ((((_991._m7 & 112) != int(0u)) || ((_991._m7 & 8) != int(0u))) || (_991._m14 != 0))
                                {
                                    _14209 = abs(_9131);
                                }
                                else
                                {
                                    _14209 = fast::max(0.0, _9131);
                                }
                                if ((_9102 * _14209) <= 0.0)
                                {
                                    _14362 = _13996;
                                    _14361 = _13993;
                                    break;
                                }
                                float3 _9203 = (_2696._m1[_13984]._m1.xyz * _2696._m1[_13984]._m1.w) * _317._m13;
                                float3 _9216 = powr(fast::max(mix(float3(dot(_9203, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _9203, float3(_317._m14)) * _9102, float3(0.0)), float3(2.2000000476837158203125));
                                float _14267;
                                do
                                {
                                    if (_2696._m1[_13984]._m2.x < 0.0)
                                    {
                                        _14267 = 1.0;
                                        break;
                                    }
                                    float2 _9279 = float2(int2(_2014.get_width(), _2014.get_height()));
                                    float2 _9286 = _2696._m1[_13984]._m2 / _9279;
                                    float3 _9296 = _3070._m0 - _2696._m1[_13984]._m0.xyz;
                                    float _9308 = ((_2696._m1[_13984]._m0.w * 3.0) * (length(_9296) / _2696._m1[_13984]._m0.w)) * 0.004999999888241291046142578125;
                                    float3 _9330 = (_3070._m0 + ((_3070._m1 * _9308) * (1.0 - fast::max(dot(_3070._m1, fast::normalize(-_9296)), 0.0)))) - _2696._m1[_13984]._m0.xyz;
                                    float _9336 = length(_9330) / _2696._m1[_13984]._m0.w;
                                    float3 _9467 = abs(_9330);
                                    float _9469 = _9467.x;
                                    float _9471 = _9467.y;
                                    bool _9472 = _9469 >= _9471;
                                    bool _9480;
                                    if (_9472)
                                    {
                                        _9480 = _9469 >= _9467.z;
                                    }
                                    else
                                    {
                                        _9480 = _9472;
                                    }
                                    int _14212;
                                    if (_9480)
                                    {
                                        _14212 = (_9330.x > 0.0) ? 0 : 1;
                                    }
                                    else
                                    {
                                        bool _9506 = _9471 >= _9469;
                                        bool _9514;
                                        if (_9506)
                                        {
                                            _9514 = _9471 >= _9467.z;
                                        }
                                        else
                                        {
                                            _9514 = _9506;
                                        }
                                        int _14214;
                                        if (_9514)
                                        {
                                            _14214 = (_9330.y > 0.0) ? 2 : 3;
                                        }
                                        else
                                        {
                                            _14214 = (_9330.z > 0.0) ? 4 : 5;
                                        }
                                        _14212 = _14214;
                                    }
                                    float3 _14217;
                                    float3 _14222;
                                    if (_14212 == 0)
                                    {
                                        _14222 = float3(0.0, -1.0, 0.0);
                                        _14217 = float3(0.0, 0.0, -1.0);
                                    }
                                    else
                                    {
                                        float3 _14218;
                                        float3 _14223;
                                        if (_14212 == 1)
                                        {
                                            _14223 = float3(0.0, -1.0, 0.0);
                                            _14218 = float3(0.0, 0.0, 1.0);
                                        }
                                        else
                                        {
                                            float3 _14219;
                                            float3 _14224;
                                            if (_14212 == 2)
                                            {
                                                _14224 = float3(0.0, 0.0, 1.0);
                                                _14219 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                bool _9578 = _14212 == 3;
                                                float3 _14220;
                                                if (_9578)
                                                {
                                                    _14220 = float3(1.0, 0.0, 0.0);
                                                }
                                                else
                                                {
                                                    _14220 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_14212 == 4));
                                                }
                                                _14224 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_9578));
                                                _14219 = _14220;
                                            }
                                            _14223 = _14224;
                                            _14218 = _14219;
                                        }
                                        _14222 = _14223;
                                        _14217 = _14218;
                                    }
                                    float2 _9348 = float2(0.5) / _9279;
                                    float2 _9351 = _9286 + _9348;
                                    float2 _9357 = (_9286 + float2(0.03125)) - _9348;
                                    float _9364 = _9102 * fast::clamp(fma(-_3080, 0.00048828125, 1.0), 0.0, 1.0);
                                    int _14227;
                                    if (_9364 > 0.300000011920928955078125)
                                    {
                                        _14227 = 1;
                                    }
                                    else
                                    {
                                        _14227 = (_9364 > 0.100000001490116119384765625) ? 2 : 4;
                                    }
                                    int _9377 = max(1, (_317._m18 / _14227));
                                    float _14229;
                                    _14229 = 0.0;
                                    float _9451;
                                    for (int _14228 = 0; _14228 < _9377; _14229 = _9451, _14228++)
                                    {
                                        float3 _9423 = _9330 + (((_14217 * fma(_7765, _2281[_14228].x, -(_7763 * _2281[_14228].y))) - (_14222 * fma(_7763, _2281[_14228].x, _7765 * _2281[_14228].y))) * _9308);
                                        float3 _9595 = abs(_9423);
                                        float _9597 = _9595.x;
                                        float _9599 = _9595.y;
                                        bool _9600 = _9597 >= _9599;
                                        bool _9608;
                                        if (_9600)
                                        {
                                            _9608 = _9597 >= _9595.z;
                                        }
                                        else
                                        {
                                            _9608 = _9600;
                                        }
                                        float _14230;
                                        float _14235;
                                        float _14240;
                                        int _14245;
                                        if (_9608)
                                        {
                                            bool _9614 = _9423.x > 0.0;
                                            float _14231;
                                            if (_9614)
                                            {
                                                _14231 = -_9423.z;
                                            }
                                            else
                                            {
                                                _14231 = _9423.z;
                                            }
                                            _14245 = _9614 ? 0 : 1;
                                            _14240 = _9597;
                                            _14235 = -_9423.y;
                                            _14230 = _14231;
                                        }
                                        else
                                        {
                                            bool _9634 = _9599 >= _9597;
                                            bool _9642;
                                            if (_9634)
                                            {
                                                _9642 = _9599 >= _9595.z;
                                            }
                                            else
                                            {
                                                _9642 = _9634;
                                            }
                                            float _14232;
                                            float _14237;
                                            float _14242;
                                            int _14247;
                                            if (_9642)
                                            {
                                                bool _9648 = _9423.y > 0.0;
                                                float _14238;
                                                if (_9648)
                                                {
                                                    _14238 = _9423.z;
                                                }
                                                else
                                                {
                                                    _14238 = -_9423.z;
                                                }
                                                _14247 = _9648 ? 2 : 3;
                                                _14242 = _9599;
                                                _14237 = _14238;
                                                _14232 = _9423.x;
                                            }
                                            else
                                            {
                                                bool _9666 = _9423.z > 0.0;
                                                float _14234;
                                                if (_9666)
                                                {
                                                    _14234 = _9423.x;
                                                }
                                                else
                                                {
                                                    _14234 = -_9423.x;
                                                }
                                                _14247 = _9666 ? 4 : 5;
                                                _14242 = _9595.z;
                                                _14237 = -_9423.y;
                                                _14232 = _14234;
                                            }
                                            _14245 = _14247;
                                            _14240 = _14242;
                                            _14235 = _14237;
                                            _14230 = _14232;
                                        }
                                        float2 _9691 = (float2(_14230, _14235) / float2(2.0 * _14240)) + float2(0.5);
                                        _9691.y = 1.0 - _9691.y;
                                        float3 _9447 = float3(fast::clamp(fma(_9691, float2(0.03125), _9286), _9351, _9357), _9336);
                                        float _14250;
                                        do
                                        {
                                            if (_14245 == 0)
                                            {
                                                _14250 = spvDepthCast(_2014).sample_compare(_2014Smplr, _9447.xy, _9336);
                                                break;
                                            }
                                            else
                                            {
                                                if (_14245 == 1)
                                                {
                                                    _14250 = spvDepthCast(_2025).sample_compare(_2025Smplr, _9447.xy, _9336);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_14245 == 2)
                                                    {
                                                        _14250 = spvDepthCast(_2036).sample_compare(_2036Smplr, _9447.xy, _9336);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_14245 == 3)
                                                        {
                                                            _14250 = spvDepthCast(_2047).sample_compare(_2047Smplr, _9447.xy, _9336);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            if (_14245 == 4)
                                                            {
                                                                _14250 = spvDepthCast(_2058).sample_compare(_2058Smplr, _9447.xy, _9336);
                                                                break;
                                                            }
                                                            else
                                                            {
                                                                _14250 = spvDepthCast(_2065).sample_compare(_2065Smplr, _9447.xy, _9336);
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
                                        _9451 = _14229 + _14250;
                                    }
                                    _14267 = _14229 / float(_9377);
                                    break;
                                } while(false);
                                if (_14267 <= 0.0)
                                {
                                    _14362 = _13996;
                                    _14361 = _13993;
                                    break;
                                }
                                _14362 = _13996 + ((_9216 * _14209) * _14267);
                                _14361 = _13993 + (((_9216 * _14267) * _13970.xyz) * powr(fast::max(0.0, dot(fast::normalize(_9116 + _3075), _13971)), _13970.w));
                                break;
                            } while(false);
                            _15214 = _14362;
                            _15213 = _14361;
                        }
                        else
                        {
                            _15214 = _13996;
                            _15213 = _13993;
                        }
                    }
                    float3 _14047;
                    do
                    {
                        float4 _9867 = _1352.sample(_1352Smplr, _3070._m7);
                        float3 _9875 = ((_9867.xyz * 2.0) - float3(1.0)) * _317._m15;
                        float _9793 = length(_9875);
                        if (_9793 == 0.0)
                        {
                            _14047 = _13996;
                            break;
                        }
                        float _9819 = _9793 * ((dot(_3070._m3, fast::normalize(float3x3(_317._m2[0].xyz, _317._m2[1].xyz, _317._m2[2].xyz) * _9875)) < (-0.25)) ? 0.25 : 1.0);
                        if (_9819 == 0.0)
                        {
                            _14047 = _13996;
                            break;
                        }
                        float3 _9835 = (_3070._m0 * 0.0500000007450580596923828125) + float3(float(_317._m11) * 0.0005000000237487256526947021484375);
                        float3 _9890 = floor(_9835);
                        float3 _9893 = _9835 - _9890;
                        float3 _9901 = (_9893 * _9893) * (float3(3.0) - (_9893 * 2.0));
                        float3 _9975 = fract(_9890 * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _9984 = _9975 + float3(dot(_9975, _9975.yxz + float3(19.1900005340576171875)));
                        float _9986 = _9984.x;
                        float _9988 = _9984.y;
                        float _9991 = _9984.z;
                        float3 _10018 = fract((_9890 + float3(1.0, 0.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _10027 = _10018 + float3(dot(_10018, _10018.yxz + float3(19.1900005340576171875)));
                        float _10029 = _10027.x;
                        float _10031 = _10027.y;
                        float _10034 = _10027.z;
                        float _9915 = _9901.x;
                        float3 _10061 = fract((_9890 + float3(0.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _10070 = _10061 + float3(dot(_10061, _10061.yxz + float3(19.1900005340576171875)));
                        float _10072 = _10070.x;
                        float _10074 = _10070.y;
                        float _10077 = _10070.z;
                        float3 _10104 = fract((_9890 + float3(1.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _10113 = _10104 + float3(dot(_10104, _10104.yxz + float3(19.1900005340576171875)));
                        float _10115 = _10113.x;
                        float _10117 = _10113.y;
                        float _10120 = _10113.z;
                        float _9933 = _9901.z;
                        float3 _10147 = fract((_9890 + float3(0.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _10156 = _10147 + float3(dot(_10147, _10147.yxz + float3(19.1900005340576171875)));
                        float _10158 = _10156.x;
                        float _10160 = _10156.y;
                        float _10163 = _10156.z;
                        float3 _10190 = fract((_9890 + float3(1.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _10199 = _10190 + float3(dot(_10190, _10190.yxz + float3(19.1900005340576171875)));
                        float _10201 = _10199.x;
                        float _10203 = _10199.y;
                        float _10206 = _10199.z;
                        float3 _10233 = fract((_9890 + float3(0.0, 1.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _10242 = _10233 + float3(dot(_10233, _10233.yxz + float3(19.1900005340576171875)));
                        float _10244 = _10242.x;
                        float _10246 = _10242.y;
                        float _10249 = _10242.z;
                        float3 _10276 = fract((_9890 + float3(1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _10285 = _10276 + float3(dot(_10276, _10276.yxz + float3(19.1900005340576171875)));
                        float _10287 = _10285.x;
                        float _10289 = _10285.y;
                        float _10292 = _10285.z;
                        float _9970 = mix(mix(mix(dot(_9893, float3(-1.0) + (fract(float3((_9986 + _9988) * _9991, (_9986 + _9991) * _9988, (_9988 + _9991) * _9986)) * 2.0)), dot(_9893 - float3(1.0, 0.0, 0.0), float3(-1.0) + (fract(float3((_10029 + _10031) * _10034, (_10029 + _10034) * _10031, (_10031 + _10034) * _10029)) * 2.0)), _9915), mix(dot(_9893 - float3(0.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_10072 + _10074) * _10077, (_10072 + _10077) * _10074, (_10074 + _10077) * _10072)) * 2.0)), dot(_9893 - float3(1.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_10115 + _10117) * _10120, (_10115 + _10120) * _10117, (_10117 + _10120) * _10115)) * 2.0)), _9915), _9933), mix(mix(dot(_9893 - float3(0.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_10158 + _10160) * _10163, (_10158 + _10163) * _10160, (_10160 + _10163) * _10158)) * 2.0)), dot(_9893 - float3(1.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_10201 + _10203) * _10206, (_10201 + _10206) * _10203, (_10203 + _10206) * _10201)) * 2.0)), _9915), mix(dot(_9893 - float3(0.0, 1.0, 1.0), float3(-1.0) + (fract(float3((_10244 + _10246) * _10249, (_10244 + _10249) * _10246, (_10246 + _10249) * _10244)) * 2.0)), dot(_9893 - float3(1.0), float3(-1.0) + (fract(float3((_10287 + _10289) * _10292, (_10287 + _10292) * _10289, (_10289 + _10292) * _10287)) * 2.0)), _9915), _9933), _9901.y);
                        _14047 = _13996 + fast::max(float3(0.0), ((_8199 + _13996) * _9819) * fast::clamp(powr(1.019999980926513671875 - abs(_9970), 5.0), 0.0, 1.0));
                        break;
                    } while(false);
                    float3 _7777 = float3(_7743);
                    _14053 = mix(_8199, _3070._m9, _7777);
                    _14052 = mix(_14047, _3070._m10, _7777);
                    _14051 = _13993 * (1.0 - _7743);
                }
                else
                {
                    _14053 = _3070._m9;
                    _14052 = _3070._m10;
                    _14051 = float3(0.0);
                }
                bool _10337 = (_991._m7 & 112) != int(0u);
                bool _10341 = (_991._m7 & 8) != int(0u);
                bool _10344 = _991._m14 != 0;
                float3 _14066;
                float3 _14067;
                _14067 = _14052;
                _14066 = _14051;
                float3 _15227;
                float3 _15228;
                float _15282;
                float _14121;
                for (int _14065 = 0; _14065 < _317._m27; _14121 = _15282, _14067 = _15228, _14066 = _15227, _14065++)
                {
                    float3 _10364 = fast::normalize(_317._m2 * float4(_317._m29[_14065]._m0.xyz, 0.0)).xyz;
                    float _10368 = dot(_10364, _13971);
                    float _14089;
                    if ((_10337 || _10341) || _10344)
                    {
                        _14089 = abs(_10368);
                    }
                    else
                    {
                        _14089 = fast::max(0.0, _10368);
                    }
                    if (_14089 <= 0.0)
                    {
                        _15282 = _14121;
                        _15228 = _14067;
                        _15227 = _14066;
                        continue;
                    }
                    float _14138;
                    if (_317._m29[_14065]._m5 > 0.0)
                    {
                        float _10483 = mix(1.0, _1545.sample(_1545Smplr, (((_3070._m0.xy + (_317._m41.xy * (_317._m41.z - _3070._m0.z))) - _317._m40.xy) * _317._m40.zw), level(0.0)).x, _317._m29[_14065]._m5 * fast::clamp(fma(-(_3070._m0.z - _317._m41.z), _317._m41.w, 1.0), 0.0, 1.0));
                        if (_10483 <= 0.0)
                        {
                            _15282 = _14121;
                            _15228 = _14067;
                            _15227 = _14066;
                            continue;
                        }
                        _14138 = _10483;
                    }
                    else
                    {
                        _14138 = 1.0;
                    }
                    float3 _10404 = fast::normalize(_3070._m1);
                    float _14116;
                    do
                    {
                        if (_317._m29[_14065]._m3 == 0)
                        {
                            _14116 = 1.0;
                            break;
                        }
                        float2 _10535 = float2(1.0) / float2(int3(_1660.get_width(), _1660.get_height(), _1660.get_array_size()).xy);
                        bool _14108;
                        float _14117;
                        int _14092 = 0;
                        for (;;)
                        {
                            if (_14092 < _317._m29[_14065]._m3)
                            {
                                int _10618 = _14092 / 4;
                                int _10620 = spvSMod(_14092, 4);
                                float4 _10636 = _317._m29[_14065]._m7[_14092] * float4(_3070._m0 + (_10404 * _317._m29[_14065]._m2[_10618][_10620]), 1.0);
                                float _10640 = fma(_10636.x, 0.5, 0.5);
                                float _10644 = fma(-_10636.y, 0.5, 0.5);
                                float _10646 = _10636.z;
                                float3 _10647 = float3(_10640, _10644, _10646);
                                float _15380 = -_10535.x;
                                float _10664 = fma(_15380, 2.0, fast::min(fast::min(_10640, _10644), fast::min(1.0 - _10640, 1.0 - _10644)));
                                if (!(_10664 >= 0.0))
                                {
                                    _14092++;
                                    continue;
                                }
                                float _10712 = float(_317._m29[_14065]._m4 + _14092);
                                int _14093;
                                float _14094;
                                _14094 = 0.0;
                                _14093 = -1;
                                float _14115;
                                for (; _14093 <= 1; _14094 = _14115, _14093++)
                                {
                                    _14115 = _14094;
                                    for (int _14113 = -1; _14113 <= 1; )
                                    {
                                        float4 _10739 = float4(fma(float2(float(_14093), float(_14113)), _10535, _10647.xy), _10712, _10646);
                                        _14115 += spvDepthCast(_1660).sample_compare(_1660Smplr, _10739.xy, uint(rint(_10739.z)), _10646);
                                        _14113++;
                                        continue;
                                    }
                                }
                                float _10753 = _14094 * 0.111111111938953399658203125;
                                int _10684 = _14092 + 1;
                                bool _10690 = _317._m29[_14065]._m6 > 0.0;
                                float _14095;
                                if ((_10684 == _317._m29[_14065]._m3) && _10690)
                                {
                                    _14095 = mix(1.0, _10753, fast::clamp(_10664 / _317._m29[_14065]._m6, 0.0, 1.0));
                                }
                                else
                                {
                                    _14095 = _10753;
                                }
                                float _10560 = _10664 * 10.0;
                                bool _10562 = _10560 < 1.0;
                                bool _10569;
                                if (_10562)
                                {
                                    _10569 = _10684 < _317._m29[_14065]._m3;
                                }
                                else
                                {
                                    _10569 = _10562;
                                }
                                float _14105;
                                if (_10569)
                                {
                                    float4 _10778 = _317._m29[_14065]._m7[_10684] * float4(_3070._m0 + (_10404 * _317._m29[_14065]._m2[_10684 / 4][spvSMod(_10684, 4)]), 1.0);
                                    float _10782 = fma(_10778.x, 0.5, 0.5);
                                    float _10786 = fma(-_10778.y, 0.5, 0.5);
                                    float _10788 = _10778.z;
                                    float3 _10789 = float3(_10782, _10786, _10788);
                                    float _10806 = fma(_15380, 2.0, fast::min(fast::min(_10782, _10786), fast::min(1.0 - _10782, 1.0 - _10786)));
                                    float _14106;
                                    if (_10806 >= 0.0)
                                    {
                                        float _10854 = float(_317._m29[_14065]._m4 + _10684);
                                        int _14100;
                                        float _14101;
                                        _14101 = 0.0;
                                        _14100 = -1;
                                        float _14112;
                                        for (; _14100 <= 1; _14101 = _14112, _14100++)
                                        {
                                            _14112 = _14101;
                                            for (int _14110 = -1; _14110 <= 1; )
                                            {
                                                float4 _10881 = float4(fma(float2(float(_14100), float(_14110)), _10535, _10789.xy), _10854, _10788);
                                                _14112 += spvDepthCast(_1660).sample_compare(_1660Smplr, _10881.xy, uint(rint(_10881.z)), _10788);
                                                _14110++;
                                                continue;
                                            }
                                        }
                                        float _10895 = _14101 * 0.111111111938953399658203125;
                                        float _14102;
                                        if (((_14092 + 2) == _317._m29[_14065]._m3) && _10690)
                                        {
                                            _14102 = mix(1.0, _10895, fast::clamp(_10806 / _317._m29[_14065]._m6, 0.0, 1.0));
                                        }
                                        else
                                        {
                                            _14102 = _10895;
                                        }
                                        _14106 = mix(_14102, _14095, _10560);
                                    }
                                    else
                                    {
                                        float _14107;
                                        if (_10690)
                                        {
                                            _14107 = mix(1.0, _14095, _10560);
                                        }
                                        else
                                        {
                                            _14107 = _14095;
                                        }
                                        _14106 = _14107;
                                    }
                                    _14105 = _14106;
                                }
                                else
                                {
                                    _14105 = _14095;
                                }
                                _14117 = _14105;
                                _14108 = true;
                                break;
                            }
                            else
                            {
                                _14117 = _14121;
                                _14108 = false;
                                break;
                            }
                        }
                        if (_14108)
                        {
                            _14116 = _14117;
                            break;
                        }
                        _14116 = 1.0;
                        break;
                    } while(false);
                    float _10410 = _14138 * _14116;
                    if (_10410 <= 0.0)
                    {
                        _15282 = _14116;
                        _15228 = _14067;
                        _15227 = _14066;
                        continue;
                    }
                    float3 _10915 = (_317._m29[_14065]._m1.xyz * _317._m29[_14065]._m1.w) * _317._m13;
                    float3 _10928 = powr(fast::max(mix(float3(dot(_10915, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _10915, float3(_317._m14)), float3(0.0)), float3(2.2000000476837158203125));
                    _15282 = _14116;
                    _15228 = _14067 + ((_10928 * _14089) * _10410);
                    _15227 = _14066 + (((_10928 * _10410) * _13970.xyz) * powr(fast::max(0.0, dot(fast::normalize(_10364 + _3075), _13971)), _13970.w));
                }
                float4 _3346 = out.m_3064;
                float3 _10976 = powr(fast::max(fma(powr(fast::max(_3346.xyz, float3(0.0)), float3(2.2000000476837158203125)), mix(float3(1.0), (_14053 * fma(-in.m_3026, _317._m16, 1.0)) + _14067, float3(_991._m19)), _14066 * _991._m19), float3(0.0)), float3(0.4545454680919647216796875));
                out.m_3064.x = _10976.x;
                out.m_3064.y = _10976.y;
                out.m_3064.z = _10976.z;
            }
            if ((_991._m14 & 262144) == 262144)
            {
                float4 _3372 = out.m_3064;
                float3 _3374 = _3372.xyz + (_13849.xyz * _991._m20);
                out.m_3064.x = _3374.x;
                out.m_3064.y = _3374.y;
                out.m_3064.z = _3374.z;
            }
            float4 _3382 = out.m_3064;
            float _11067 = _317._m6.w * _317._m34;
            float3 _11142 = -(transpose(float3x3(_317._m2[0].xyz, _317._m2[1].xyz, _317._m2[2].xyz)) * _317._m2[3].xyz);
            float _11094 = _11142.z;
            float _11098 = fast::min(_11094, _3070._m0.z);
            float _11102 = fast::max(_11094, _3070._m0.z);
            float _11105 = _11102 - _11098;
            float _14071;
            if (_11105 > 1.0)
            {
                _14071 = fma(_317._m37, exp((-fast::max(fast::max(_11098, _317._m35) - _317._m35, 0.0)) / _317._m37) - exp((-fast::max(fast::max(_11102, _317._m35) - _317._m35, 0.0)) / _317._m37), fast::min(_11102, _317._m35) - fast::min(_11098, _317._m35)) / _11105;
            }
            else
            {
                _14071 = exp((-fast::max(fma(0.5, _11098 + _11102, -_317._m35), 0.0)) / _317._m37);
            }
            float _11080 = smoothstep(_317._m7.x, fast::max(_317._m7.y, _317._m7.x + 1.0), _3080 * mix(_14071, 1.0, _317._m36));
            float _14076;
            do
            {
                if (_317._m6.w <= 0.0)
                {
                    _14076 = 0.0;
                    break;
                }
                float _14072;
                do
                {
                    if (_317._m28.y <= 0.0)
                    {
                        _14072 = 0.0;
                        break;
                    }
                    _14072 = smoothstep(_317._m28.x, fast::max(_317._m28.y, _317._m28.x + 1.0), distance(_11142, _3070._m0));
                    break;
                } while(false);
                float _14075;
                do
                {
                    if (_317._m7.w <= 0.0)
                    {
                        _14075 = 0.0;
                        break;
                    }
                    float _14074;
                    _14074 = 0.0;
                    for (int _14073 = 0; _14073 < 16; )
                    {
                        float2 _11309 = mix(_11142.xy, _3070._m0.xy, float2((float(_14073) + 0.5) * 0.0625));
                        float2 _11320 = fast::min(_11309 - _317._m8.xy, _317._m8.zw - _11309);
                        _14074 += (1.0 - smoothstep(0.0, _317._m7.w, fast::min(_11320.x, _11320.y)));
                        _14073++;
                        continue;
                    }
                    _14075 = 1.0 - exp(-(((_14074 * 0.375) * distance(_11142.xy, _3070._m0.xy)) / _317._m7.w));
                    break;
                } while(false);
                _14076 = _317._m6.w * fast::max(_14072, _14075);
                break;
            } while(false);
            float _14083;
            if ((_991._m14 & 16777216) == 16777216)
            {
                _14083 = 1.0 - smoothstep(_991._m24, _991._m25, _3080);
            }
            else
            {
                _14083 = 1.0;
            }
            float4 _14088;
            if (_991._m26 < 0.0)
            {
                if (_14083 < 0.5)
                {
                    discard_fragment();
                }
                float3 _11018 = mix(_3382.xyz, _317._m6.xyz, float3(_11067 * _11080));
                float4 _13822 = _3382;
                _13822.x = _11018.x;
                _13822.y = _11018.y;
                _13822.z = _11018.z;
                float3 _11360 = fast::normalize(_3070._m0 - _11142);
                float4 _11394 = _890.sample(_890Smplr, float3(-_11360.x, _11360.yz));
                float _11417 = fast::max(dot(_11360, _317._m31.xyz), 0.0);
                float _11421 = 1.0 - abs(_11360.z);
                float _14085;
                do
                {
                    if (_317._m7.z <= 0.0)
                    {
                        _14085 = 0.0;
                        break;
                    }
                    float3 _11476 = fast::normalize(_11360);
                    float _11478 = _11476.z;
                    float _14084;
                    if (_11478 > 0.0)
                    {
                        _14084 = fast::clamp(fma(_317._m37, exp((-fast::max(fast::max(_11094, _317._m35) - _317._m35, 0.0)) / _317._m37), fast::max(_317._m35 - _11094, 0.0)) / (_11478 * _317._m7.y), 0.0, 1.0);
                    }
                    else
                    {
                        _14084 = 1.0;
                    }
                    _14085 = (_11067 * (1.0 - smoothstep(0.0, _317._m7.z, _11478))) * mix(_14084, 1.0, _317._m36);
                    break;
                } while(false);
                float3 _11031 = mix(_13822.xyz, mix(fma(_11394.xyz, _317._m30.xyz, _317._m33.xyz * fma((((_11417 * _11417) * _11417) * _11417) * _11421, _11421, 0.5 * powr(_11417, 64.0))), _317._m6.xyz, float3(fast::max(_14085, _317._m6.w * _317._m30.w))), float3(_14076));
                float4 _13835 = _13822;
                _13835.x = _11031.x;
                _13835.y = _11031.y;
                _13835.z = _11031.z;
                _14088 = _13835;
            }
            else
            {
                _14088 = mix(float4(_991._m26, _991._m26, _991._m26, _991._m27), _3382, float4((fma(-_11067, _11080, 1.0) * (1.0 - _14076)) * _14083));
            }
            out.m_3064 = _14088;
        }
        if (_317._m26 == 1)
        {
            float3 _14734;
            do
            {
                int3 _11605 = clamp(int3(floor(fma(_3070._m0 - _317._m5._m0.xyz, float3(0.03125), float3(0.001000000047497451305389404296875)))), int3(0), int3(_317._m5._m3.xyz) - int3(1));
                int _11632 = (((((_11605.z * int(_317._m5._m3.y)) + _11605.y) * int(_317._m5._m3.x)) + _11605.x) * 2) + 1;
                if (_1278._m0[_11632] < 3)
                {
                    _14734 = float3(0.0, 0.20000000298023223876953125, 1.0);
                    break;
                }
                else
                {
                    if (_1278._m0[_11632] < 6)
                    {
                        _14734 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                        break;
                    }
                    else
                    {
                        if (_1278._m0[_11632] < 9)
                        {
                            _14734 = float3(1.0, 0.60000002384185791015625, 0.0);
                            break;
                        }
                    }
                }
                _14734 = float3(1.0, 0.100000001490116119384765625, 0.0);
                break;
            } while(false);
            out.m_3064.x = _14734.x;
            out.m_3064.y = _14734.y;
            out.m_3064.z = _14734.z;
        }
        break;
    } while(false);
    return out;
}


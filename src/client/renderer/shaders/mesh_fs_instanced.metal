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

constant float _13861 = {};
constant float3 _13869 = {};
constant float4 _13891 = {};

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
            float3 _3490 = float3(_3069._m6, 0.0);
            float4 _3491 = _967.sample(_967Smplr, _3490.xy, uint(rint(_3490.z)));
            float4 _14567;
            do
            {
                if (int3(_967.get_width(), _967.get_height(), _967.get_array_size()).z < 4)
                {
                    _14567 = float4(0.0);
                    break;
                }
                float3 _3508 = float3(_3069._m6, 3.0);
                _14567 = _967.sample(_967Smplr, _3508.xy, uint(rint(_3508.z)));
                break;
            } while(false);
            float3 _3109 = _3491.xyz * (1.0 - _14567.w);
            _3491.x = _3109.x;
            _3491.y = _3109.y;
            _3491.z = _3109.z;
            float3 _3128 = _3491.xyz + ((_991._m28[0] * _14567.x).xyz * _14567.w);
            float4 _13301 = _3491;
            _13301.x = _3128.x;
            _13301.y = _3128.y;
            _13301.z = _3128.z;
            float3 _3147 = _13301.xyz + ((_991._m28[1] * _14567.y).xyz * _14567.w);
            float4 _13309 = _13301;
            _13309.x = _3147.x;
            _13309.y = _3147.y;
            _13309.z = _3147.z;
            float3 _3166 = _13309.xyz + ((_991._m28[2] * _14567.z).xyz * _14567.w);
            float4 _13317 = _13309;
            _13317.x = _3166.x;
            _13317.y = _3166.y;
            _13317.z = _3166.z;
            float4 _14571;
            if (_317._m26 == 2)
            {
                float3 _14569;
                do
                {
                    int3 _3571 = clamp(int3(floor(fma(_3069._m0 - _317._m5._m0.xyz, float3(0.03125), float3(0.001000000047497451305389404296875)))), int3(0), int3(_317._m5._m3.xyz) - int3(1));
                    int _3598 = (((((_3571.z * int(_317._m5._m3.y)) + _3571.y) * int(_317._m5._m3.x)) + _3571.x) * 2) + 1;
                    if (_1278._m0[_3598] < 3)
                    {
                        _14569 = float3(0.0, 0.20000000298023223876953125, 1.0);
                        break;
                    }
                    else
                    {
                        if (_1278._m0[_3598] < 6)
                        {
                            _14569 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                            break;
                        }
                        else
                        {
                            if (_1278._m0[_3598] < 9)
                            {
                                _14569 = float3(1.0, 0.60000002384185791015625, 0.0);
                                break;
                            }
                        }
                    }
                    _14569 = float3(1.0, 0.100000001490116119384765625, 0.0);
                    break;
                } while(false);
                float3 _3520 = _14569 * (0.5 + dot(_13317.xyz, float3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625)));
                float4 _13326 = _13317;
                _13326.x = _3520.x;
                _13326.y = _3520.y;
                _13326.z = _3520.z;
                _14571 = _13326;
            }
            else
            {
                _14571 = _13317;
            }
            out.m_3063 = _14571 * _3069._m8;
            float _3634 = fast::clamp((_3079 - _317._m17) * 0.0078125, 0.0, 1.0);
            bool _3639 = _3634 < 1.0;
            float4 _14627;
            float3 _14628;
            if ((_317._m27 > 0) || _3639)
            {
                float4 _14621;
                float3 _14622;
                if ((_991._m14 & 131072) == 131072)
                {
                    _14622 = fast::normalize(_3069._m3);
                    _14621 = float4(_14571.xyz, powr(1.0 + _991._m11, 4.0));
                }
                else
                {
                    float3 _3771 = float3(_3069._m6, 1.0);
                    float3 _3782 = float3(_991._m9, _991._m9, 1.0);
                    float3 _3806 = float3(_3069._m6, 2.0);
                    float4 _3807 = _967.sample(_967Smplr, _3806.xy, uint(rint(_3806.z)));
                    float2 _3839;
                    _3839.x = _967.calculate_clamped_lod(_967Smplr, _3069._m6);
                    _3839.y = _967.calculate_unclamped_lod(_967Smplr, _3069._m6);
                    float _3861 = powr(fma(_991._m11, _3807.w, 1.0), 4.0);
                    _14622 = fast::normalize(float3x3(_3069._m4, _3069._m5, _3069._m3) * (((_967.sample(_967Smplr, _3771.xy, uint(rint(_3771.z))).xyz * 2.0) - float3(1.0)) * _3782));
                    _14621 = float4(_3807.xyz * _991._m10, _3861 * fast::min(1.0 / fma(_3861, (1.0 / fast::clamp(length(((_967.sample(_967Smplr, _3771.xy, uint(rint(_3771.z)), level(0.0)).xyz * 2.0) - float3(1.0)) * _3782), 0.0, 1.0)) - 1.0, 1.0), 1.0 / fma(_3861, (1.0 / fast::clamp(length(((_967.sample(_967Smplr, _3771.xy, uint(rint(_3771.z)), level(fast::max(1.0, _3839.x))).xyz * 2.0) - float3(1.0)) * _3782), 0.0, 1.0)) - 1.0, 1.0)));
                }
                float3 _3913 = powr(fast::max(_14621.xyz, float3(0.0)), float3(2.2000000476837158203125));
                float4 _13341 = _14621;
                _13341.x = _3913.x;
                _13341.y = _3913.y;
                _13341.z = _3913.z;
                _14628 = _14622;
                _14627 = _13341;
            }
            else
            {
                _14628 = _13869;
                _14627 = _13891;
            }
            float3 _14708;
            float3 _14709;
            float3 _14710;
            if (_3639)
            {
                float _3921 = fract(sin(dot(_3069._m0, float3(12.98980045318603515625, 78.233001708984375, 45.16400146484375))) * 43758.546875) * 6.28318500518798828125;
                float _3654 = sin(_3921);
                float _3656 = cos(_3921);
                float3 _4036 = fast::normalize(_3069._m1);
                float _4058 = fma(0.5, _4036.z, 0.5);
                float4 _4095 = _1367.sample(_1367Smplr, _3069._m7);
                float _4067 = fast::max(0.25, _4095.y) * fma(-_4095.x, _317._m16, 1.0);
                float3 _14639;
                _14639 = float3(0.0);
                for (int _14638 = 0; _14638 < _317._m27; )
                {
                    float3 _4155 = (_317._m29[_14638]._m1.xyz * _317._m29[_14638]._m1.w) * _317._m13;
                    _14639 += (powr(fast::max(mix(float3(dot(_4155, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _4155, float3(_317._m14)), float3(0.0)), float3(2.2000000476837158203125)) * fast::max(_317._m29[_14638]._m0.z, 0.0));
                    _14638++;
                    continue;
                }
                float3 _4090 = (powr(fast::max((powr(float3(2.0) + _890.sample(_890Smplr, _4036, level(6.0)).xyz, float3(2.0)) * float3(_317._m12)) * _4067, float3(0.0)), float3(2.2000000476837158203125)) * mix(0.5, 1.0, _4058)) + (((_14639 * float3(0.1500000059604644775390625, 0.1599999964237213134765625, 0.0900000035762786865234375)) * powr(fast::max(float3(_4067), float3(0.0)), float3(2.2000000476837158203125))) * (1.0 - _4058));
                float3 _14651;
                float3 _14654;
                if (_317._m23 == 0)
                {
                    int3 _4196 = clamp(int3(floor(fma(_3069._m0 - _317._m5._m0.xyz, float3(0.03125), float3(0.001000000047497451305389404296875)))), int3(0), int3(_317._m5._m3.xyz) - int3(1));
                    int _4217 = ((((_4196.z * int(_317._m5._m3.y)) + _4196.y) * int(_317._m5._m3.x)) + _4196.x) * 2;
                    int _4223 = _4217 + 1;
                    float3 _14652;
                    float3 _14655;
                    _14655 = float3(0.0);
                    _14652 = float3(0.0);
                    float3 _15183;
                    float3 _15184;
                    for (int _14640 = 0; _14640 < _1278._m0[_4223]; _14655 = _15184, _14652 = _15183, _14640++)
                    {
                        int _3966 = _1278._m0[_4217] + _14640;
                        do
                        {
                            float3 _4260 = _2666._m1[_1295._m0[_3966]]._m0.xyz - _3069._m0;
                            float _4269 = fast::clamp(1.0 - (length(_4260) / _2666._m1[_1295._m0[_3966]]._m0.w), 0.0, 1.0);
                            if (_4269 <= 0.0)
                            {
                                _15184 = _14655;
                                _15183 = _14652;
                                break;
                            }
                            float3 _4283 = fast::normalize(_317._m2 * float4(_4260, 0.0)).xyz;
                            float _4298 = dot(_4283, _14628);
                            float _15031;
                            if ((((_991._m7 & 112) != int(0u)) || ((_991._m7 & 8) != int(0u))) || (_991._m14 != 0))
                            {
                                _15031 = abs(_4298);
                            }
                            else
                            {
                                _15031 = fast::max(0.0, _4298);
                            }
                            if ((_4269 * _15031) <= 0.0)
                            {
                                _15184 = _14655;
                                _15183 = _14652;
                                break;
                            }
                            float3 _4370 = (_2666._m1[_1295._m0[_3966]]._m1.xyz * _2666._m1[_1295._m0[_3966]]._m1.w) * _317._m13;
                            float3 _4383 = powr(fast::max(mix(float3(dot(_4370, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _4370, float3(_317._m14)) * _4269, float3(0.0)), float3(2.2000000476837158203125));
                            float _15089;
                            do
                            {
                                if (_2666._m1[_1295._m0[_3966]]._m2.x < 0.0)
                                {
                                    _15089 = 1.0;
                                    break;
                                }
                                float2 _4446 = float2(int2(_2014.get_width(), _2014.get_height()));
                                float2 _4453 = _2666._m1[_1295._m0[_3966]]._m2 / _4446;
                                float3 _4463 = _3069._m0 - _2666._m1[_1295._m0[_3966]]._m0.xyz;
                                float _4475 = ((_2666._m1[_1295._m0[_3966]]._m0.w * 3.0) * (length(_4463) / _2666._m1[_1295._m0[_3966]]._m0.w)) * 0.004999999888241291046142578125;
                                float3 _4497 = (_3069._m0 + ((_3069._m1 * _4475) * (1.0 - fast::max(dot(_3069._m1, fast::normalize(-_4463)), 0.0)))) - _2666._m1[_1295._m0[_3966]]._m0.xyz;
                                float _4503 = length(_4497) / _2666._m1[_1295._m0[_3966]]._m0.w;
                                float3 _4634 = abs(_4497);
                                float _4636 = _4634.x;
                                float _4638 = _4634.y;
                                bool _4639 = _4636 >= _4638;
                                bool _4647;
                                if (_4639)
                                {
                                    _4647 = _4636 >= _4634.z;
                                }
                                else
                                {
                                    _4647 = _4639;
                                }
                                int _15034;
                                if (_4647)
                                {
                                    _15034 = (_4497.x > 0.0) ? 0 : 1;
                                }
                                else
                                {
                                    bool _4673 = _4638 >= _4636;
                                    bool _4681;
                                    if (_4673)
                                    {
                                        _4681 = _4638 >= _4634.z;
                                    }
                                    else
                                    {
                                        _4681 = _4673;
                                    }
                                    int _15036;
                                    if (_4681)
                                    {
                                        _15036 = (_4497.y > 0.0) ? 2 : 3;
                                    }
                                    else
                                    {
                                        _15036 = (_4497.z > 0.0) ? 4 : 5;
                                    }
                                    _15034 = _15036;
                                }
                                float3 _15039;
                                float3 _15044;
                                if (_15034 == 0)
                                {
                                    _15044 = float3(0.0, -1.0, 0.0);
                                    _15039 = float3(0.0, 0.0, -1.0);
                                }
                                else
                                {
                                    float3 _15040;
                                    float3 _15045;
                                    if (_15034 == 1)
                                    {
                                        _15045 = float3(0.0, -1.0, 0.0);
                                        _15040 = float3(0.0, 0.0, 1.0);
                                    }
                                    else
                                    {
                                        float3 _15041;
                                        float3 _15046;
                                        if (_15034 == 2)
                                        {
                                            _15046 = float3(0.0, 0.0, 1.0);
                                            _15041 = float3(1.0, 0.0, 0.0);
                                        }
                                        else
                                        {
                                            bool _4745 = _15034 == 3;
                                            float3 _15042;
                                            if (_4745)
                                            {
                                                _15042 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                _15042 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_15034 == 4));
                                            }
                                            _15046 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_4745));
                                            _15041 = _15042;
                                        }
                                        _15045 = _15046;
                                        _15040 = _15041;
                                    }
                                    _15044 = _15045;
                                    _15039 = _15040;
                                }
                                float2 _4515 = float2(0.5) / _4446;
                                float2 _4518 = _4453 + _4515;
                                float2 _4524 = (_4453 + float2(0.03125)) - _4515;
                                float _4531 = _4269 * fast::clamp(fma(-_3079, 0.00048828125, 1.0), 0.0, 1.0);
                                int _15049;
                                if (_4531 > 0.300000011920928955078125)
                                {
                                    _15049 = 1;
                                }
                                else
                                {
                                    _15049 = (_4531 > 0.100000001490116119384765625) ? 2 : 4;
                                }
                                int _4544 = max(1, (_317._m18 / _15049));
                                float _15051;
                                _15051 = 0.0;
                                float _4618;
                                for (int _15050 = 0; _15050 < _4544; _15051 = _4618, _15050++)
                                {
                                    float3 _4590 = _4497 + (((_15039 * fma(_3656, _2281[_15050].x, -(_3654 * _2281[_15050].y))) - (_15044 * fma(_3654, _2281[_15050].x, _3656 * _2281[_15050].y))) * _4475);
                                    float3 _4762 = abs(_4590);
                                    float _4764 = _4762.x;
                                    float _4766 = _4762.y;
                                    bool _4767 = _4764 >= _4766;
                                    bool _4775;
                                    if (_4767)
                                    {
                                        _4775 = _4764 >= _4762.z;
                                    }
                                    else
                                    {
                                        _4775 = _4767;
                                    }
                                    float _15052;
                                    float _15057;
                                    float _15062;
                                    int _15067;
                                    if (_4775)
                                    {
                                        bool _4781 = _4590.x > 0.0;
                                        float _15053;
                                        if (_4781)
                                        {
                                            _15053 = -_4590.z;
                                        }
                                        else
                                        {
                                            _15053 = _4590.z;
                                        }
                                        _15067 = _4781 ? 0 : 1;
                                        _15062 = _4764;
                                        _15057 = -_4590.y;
                                        _15052 = _15053;
                                    }
                                    else
                                    {
                                        bool _4801 = _4766 >= _4764;
                                        bool _4809;
                                        if (_4801)
                                        {
                                            _4809 = _4766 >= _4762.z;
                                        }
                                        else
                                        {
                                            _4809 = _4801;
                                        }
                                        float _15054;
                                        float _15059;
                                        float _15064;
                                        int _15069;
                                        if (_4809)
                                        {
                                            bool _4815 = _4590.y > 0.0;
                                            float _15060;
                                            if (_4815)
                                            {
                                                _15060 = _4590.z;
                                            }
                                            else
                                            {
                                                _15060 = -_4590.z;
                                            }
                                            _15069 = _4815 ? 2 : 3;
                                            _15064 = _4766;
                                            _15059 = _15060;
                                            _15054 = _4590.x;
                                        }
                                        else
                                        {
                                            bool _4833 = _4590.z > 0.0;
                                            float _15056;
                                            if (_4833)
                                            {
                                                _15056 = _4590.x;
                                            }
                                            else
                                            {
                                                _15056 = -_4590.x;
                                            }
                                            _15069 = _4833 ? 4 : 5;
                                            _15064 = _4762.z;
                                            _15059 = -_4590.y;
                                            _15054 = _15056;
                                        }
                                        _15067 = _15069;
                                        _15062 = _15064;
                                        _15057 = _15059;
                                        _15052 = _15054;
                                    }
                                    float2 _4858 = (float2(_15052, _15057) / float2(2.0 * _15062)) + float2(0.5);
                                    _4858.y = 1.0 - _4858.y;
                                    float3 _4614 = float3(fast::clamp(fma(_4858, float2(0.03125), _4453), _4518, _4524), _4503);
                                    float _15072;
                                    do
                                    {
                                        if (_15067 == 0)
                                        {
                                            _15072 = spvDepthCast(_2014).sample_compare(_2014Smplr, _4614.xy, _4503);
                                            break;
                                        }
                                        else
                                        {
                                            if (_15067 == 1)
                                            {
                                                _15072 = spvDepthCast(_2025).sample_compare(_2025Smplr, _4614.xy, _4503);
                                                break;
                                            }
                                            else
                                            {
                                                if (_15067 == 2)
                                                {
                                                    _15072 = spvDepthCast(_2036).sample_compare(_2036Smplr, _4614.xy, _4503);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_15067 == 3)
                                                    {
                                                        _15072 = spvDepthCast(_2047).sample_compare(_2047Smplr, _4614.xy, _4503);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_15067 == 4)
                                                        {
                                                            _15072 = spvDepthCast(_2058).sample_compare(_2058Smplr, _4614.xy, _4503);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            _15072 = spvDepthCast(_2065).sample_compare(_2065Smplr, _4614.xy, _4503);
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
                                    _4618 = _15051 + _15072;
                                }
                                _15089 = _15051 / float(_4544);
                                break;
                            } while(false);
                            if (_15089 <= 0.0)
                            {
                                _15184 = _14655;
                                _15183 = _14652;
                                break;
                            }
                            _15184 = _14655 + ((_4383 * _15031) * _15089);
                            _15183 = _14652 + (((_4383 * _15089) * _14627.xyz) * powr(fast::max(0.0, dot(fast::normalize(_4283 + _3074), _14628)), _14627.w));
                            break;
                        } while(false);
                    }
                    _14654 = _14655;
                    _14651 = _14652;
                }
                else
                {
                    _14654 = float3(0.0);
                    _14651 = float3(0.0);
                }
                float3 _14650;
                float3 _14653;
                _14653 = _14654;
                _14650 = _14651;
                spvUnsafeArray<uint4, 4> _3934;
                float3 _15285;
                float3 _15286;
                for (int _14641 = 0; _14641 < _2696._m0; _14653 = _15286, _14650 = _15285, _14641++)
                {
                    _3934[0] = _2703._m0[0];
                    _3934[1] = _2703._m0[1];
                    _3934[2] = _2703._m0[2];
                    _3934[3] = _2703._m0[3];
                    if ((_3934[_14641 >> 7][(_14641 >> 5) & 3] & (1u << uint(_14641 & 31))) != 0u)
                    {
                        float3 _15003;
                        float3 _15004;
                        do
                        {
                            float3 _4984 = _2696._m1[_14641]._m0.xyz - _3069._m0;
                            float _4993 = fast::clamp(1.0 - (length(_4984) / _2696._m1[_14641]._m0.w), 0.0, 1.0);
                            if (_4993 <= 0.0)
                            {
                                _15004 = _14653;
                                _15003 = _14650;
                                break;
                            }
                            float3 _5007 = fast::normalize(_317._m2 * float4(_4984, 0.0)).xyz;
                            float _5022 = dot(_5007, _14628);
                            float _14851;
                            if ((((_991._m7 & 112) != int(0u)) || ((_991._m7 & 8) != int(0u))) || (_991._m14 != 0))
                            {
                                _14851 = abs(_5022);
                            }
                            else
                            {
                                _14851 = fast::max(0.0, _5022);
                            }
                            if ((_4993 * _14851) <= 0.0)
                            {
                                _15004 = _14653;
                                _15003 = _14650;
                                break;
                            }
                            float3 _5094 = (_2696._m1[_14641]._m1.xyz * _2696._m1[_14641]._m1.w) * _317._m13;
                            float3 _5107 = powr(fast::max(mix(float3(dot(_5094, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _5094, float3(_317._m14)) * _4993, float3(0.0)), float3(2.2000000476837158203125));
                            float _14909;
                            do
                            {
                                if (_2696._m1[_14641]._m2.x < 0.0)
                                {
                                    _14909 = 1.0;
                                    break;
                                }
                                float2 _5170 = float2(int2(_2014.get_width(), _2014.get_height()));
                                float2 _5177 = _2696._m1[_14641]._m2 / _5170;
                                float3 _5187 = _3069._m0 - _2696._m1[_14641]._m0.xyz;
                                float _5199 = ((_2696._m1[_14641]._m0.w * 3.0) * (length(_5187) / _2696._m1[_14641]._m0.w)) * 0.004999999888241291046142578125;
                                float3 _5221 = (_3069._m0 + ((_3069._m1 * _5199) * (1.0 - fast::max(dot(_3069._m1, fast::normalize(-_5187)), 0.0)))) - _2696._m1[_14641]._m0.xyz;
                                float _5227 = length(_5221) / _2696._m1[_14641]._m0.w;
                                float3 _5358 = abs(_5221);
                                float _5360 = _5358.x;
                                float _5362 = _5358.y;
                                bool _5363 = _5360 >= _5362;
                                bool _5371;
                                if (_5363)
                                {
                                    _5371 = _5360 >= _5358.z;
                                }
                                else
                                {
                                    _5371 = _5363;
                                }
                                int _14854;
                                if (_5371)
                                {
                                    _14854 = (_5221.x > 0.0) ? 0 : 1;
                                }
                                else
                                {
                                    bool _5397 = _5362 >= _5360;
                                    bool _5405;
                                    if (_5397)
                                    {
                                        _5405 = _5362 >= _5358.z;
                                    }
                                    else
                                    {
                                        _5405 = _5397;
                                    }
                                    int _14856;
                                    if (_5405)
                                    {
                                        _14856 = (_5221.y > 0.0) ? 2 : 3;
                                    }
                                    else
                                    {
                                        _14856 = (_5221.z > 0.0) ? 4 : 5;
                                    }
                                    _14854 = _14856;
                                }
                                float3 _14859;
                                float3 _14864;
                                if (_14854 == 0)
                                {
                                    _14864 = float3(0.0, -1.0, 0.0);
                                    _14859 = float3(0.0, 0.0, -1.0);
                                }
                                else
                                {
                                    float3 _14860;
                                    float3 _14865;
                                    if (_14854 == 1)
                                    {
                                        _14865 = float3(0.0, -1.0, 0.0);
                                        _14860 = float3(0.0, 0.0, 1.0);
                                    }
                                    else
                                    {
                                        float3 _14861;
                                        float3 _14866;
                                        if (_14854 == 2)
                                        {
                                            _14866 = float3(0.0, 0.0, 1.0);
                                            _14861 = float3(1.0, 0.0, 0.0);
                                        }
                                        else
                                        {
                                            bool _5469 = _14854 == 3;
                                            float3 _14862;
                                            if (_5469)
                                            {
                                                _14862 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                _14862 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_14854 == 4));
                                            }
                                            _14866 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_5469));
                                            _14861 = _14862;
                                        }
                                        _14865 = _14866;
                                        _14860 = _14861;
                                    }
                                    _14864 = _14865;
                                    _14859 = _14860;
                                }
                                float2 _5239 = float2(0.5) / _5170;
                                float2 _5242 = _5177 + _5239;
                                float2 _5248 = (_5177 + float2(0.03125)) - _5239;
                                float _5255 = _4993 * fast::clamp(fma(-_3079, 0.00048828125, 1.0), 0.0, 1.0);
                                int _14869;
                                if (_5255 > 0.300000011920928955078125)
                                {
                                    _14869 = 1;
                                }
                                else
                                {
                                    _14869 = (_5255 > 0.100000001490116119384765625) ? 2 : 4;
                                }
                                int _5268 = max(1, (_317._m18 / _14869));
                                float _14871;
                                _14871 = 0.0;
                                float _5342;
                                for (int _14870 = 0; _14870 < _5268; _14871 = _5342, _14870++)
                                {
                                    float3 _5314 = _5221 + (((_14859 * fma(_3656, _2281[_14870].x, -(_3654 * _2281[_14870].y))) - (_14864 * fma(_3654, _2281[_14870].x, _3656 * _2281[_14870].y))) * _5199);
                                    float3 _5486 = abs(_5314);
                                    float _5488 = _5486.x;
                                    float _5490 = _5486.y;
                                    bool _5491 = _5488 >= _5490;
                                    bool _5499;
                                    if (_5491)
                                    {
                                        _5499 = _5488 >= _5486.z;
                                    }
                                    else
                                    {
                                        _5499 = _5491;
                                    }
                                    float _14872;
                                    float _14877;
                                    float _14882;
                                    int _14887;
                                    if (_5499)
                                    {
                                        bool _5505 = _5314.x > 0.0;
                                        float _14873;
                                        if (_5505)
                                        {
                                            _14873 = -_5314.z;
                                        }
                                        else
                                        {
                                            _14873 = _5314.z;
                                        }
                                        _14887 = _5505 ? 0 : 1;
                                        _14882 = _5488;
                                        _14877 = -_5314.y;
                                        _14872 = _14873;
                                    }
                                    else
                                    {
                                        bool _5525 = _5490 >= _5488;
                                        bool _5533;
                                        if (_5525)
                                        {
                                            _5533 = _5490 >= _5486.z;
                                        }
                                        else
                                        {
                                            _5533 = _5525;
                                        }
                                        float _14874;
                                        float _14879;
                                        float _14884;
                                        int _14889;
                                        if (_5533)
                                        {
                                            bool _5539 = _5314.y > 0.0;
                                            float _14880;
                                            if (_5539)
                                            {
                                                _14880 = _5314.z;
                                            }
                                            else
                                            {
                                                _14880 = -_5314.z;
                                            }
                                            _14889 = _5539 ? 2 : 3;
                                            _14884 = _5490;
                                            _14879 = _14880;
                                            _14874 = _5314.x;
                                        }
                                        else
                                        {
                                            bool _5557 = _5314.z > 0.0;
                                            float _14876;
                                            if (_5557)
                                            {
                                                _14876 = _5314.x;
                                            }
                                            else
                                            {
                                                _14876 = -_5314.x;
                                            }
                                            _14889 = _5557 ? 4 : 5;
                                            _14884 = _5486.z;
                                            _14879 = -_5314.y;
                                            _14874 = _14876;
                                        }
                                        _14887 = _14889;
                                        _14882 = _14884;
                                        _14877 = _14879;
                                        _14872 = _14874;
                                    }
                                    float2 _5582 = (float2(_14872, _14877) / float2(2.0 * _14882)) + float2(0.5);
                                    _5582.y = 1.0 - _5582.y;
                                    float3 _5338 = float3(fast::clamp(fma(_5582, float2(0.03125), _5177), _5242, _5248), _5227);
                                    float _14892;
                                    do
                                    {
                                        if (_14887 == 0)
                                        {
                                            _14892 = spvDepthCast(_2014).sample_compare(_2014Smplr, _5338.xy, _5227);
                                            break;
                                        }
                                        else
                                        {
                                            if (_14887 == 1)
                                            {
                                                _14892 = spvDepthCast(_2025).sample_compare(_2025Smplr, _5338.xy, _5227);
                                                break;
                                            }
                                            else
                                            {
                                                if (_14887 == 2)
                                                {
                                                    _14892 = spvDepthCast(_2036).sample_compare(_2036Smplr, _5338.xy, _5227);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_14887 == 3)
                                                    {
                                                        _14892 = spvDepthCast(_2047).sample_compare(_2047Smplr, _5338.xy, _5227);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_14887 == 4)
                                                        {
                                                            _14892 = spvDepthCast(_2058).sample_compare(_2058Smplr, _5338.xy, _5227);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            _14892 = spvDepthCast(_2065).sample_compare(_2065Smplr, _5338.xy, _5227);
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
                                    _5342 = _14871 + _14892;
                                }
                                _14909 = _14871 / float(_5268);
                                break;
                            } while(false);
                            if (_14909 <= 0.0)
                            {
                                _15004 = _14653;
                                _15003 = _14650;
                                break;
                            }
                            _15004 = _14653 + ((_5107 * _14851) * _14909);
                            _15003 = _14650 + (((_5107 * _14909) * _14627.xyz) * powr(fast::max(0.0, dot(fast::normalize(_5007 + _3074), _14628)), _14627.w));
                            break;
                        } while(false);
                        _15286 = _15004;
                        _15285 = _15003;
                    }
                    else
                    {
                        _15286 = _14653;
                        _15285 = _14650;
                    }
                }
                float3 _14704;
                do
                {
                    float4 _5758 = _1352.sample(_1352Smplr, _3069._m7);
                    float3 _5766 = ((_5758.xyz * 2.0) - float3(1.0)) * _317._m15;
                    float _5684 = length(_5766);
                    if (_5684 == 0.0)
                    {
                        _14704 = _14653;
                        break;
                    }
                    float _5710 = _5684 * ((dot(_3069._m3, fast::normalize(float3x3(_317._m2[0].xyz, _317._m2[1].xyz, _317._m2[2].xyz) * _5766)) < (-0.25)) ? 0.25 : 1.0);
                    if (_5710 == 0.0)
                    {
                        _14704 = _14653;
                        break;
                    }
                    float3 _5726 = (_3069._m0 * 0.0500000007450580596923828125) + float3(float(_317._m11) * 0.0005000000237487256526947021484375);
                    float3 _5781 = floor(_5726);
                    float3 _5784 = _5726 - _5781;
                    float3 _5792 = (_5784 * _5784) * (float3(3.0) - (_5784 * 2.0));
                    float3 _5866 = fract(_5781 * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _5875 = _5866 + float3(dot(_5866, _5866.yxz + float3(19.1900005340576171875)));
                    float _5877 = _5875.x;
                    float _5879 = _5875.y;
                    float _5882 = _5875.z;
                    float3 _5909 = fract((_5781 + float3(1.0, 0.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _5918 = _5909 + float3(dot(_5909, _5909.yxz + float3(19.1900005340576171875)));
                    float _5920 = _5918.x;
                    float _5922 = _5918.y;
                    float _5925 = _5918.z;
                    float _5806 = _5792.x;
                    float3 _5952 = fract((_5781 + float3(0.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _5961 = _5952 + float3(dot(_5952, _5952.yxz + float3(19.1900005340576171875)));
                    float _5963 = _5961.x;
                    float _5965 = _5961.y;
                    float _5968 = _5961.z;
                    float3 _5995 = fract((_5781 + float3(1.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6004 = _5995 + float3(dot(_5995, _5995.yxz + float3(19.1900005340576171875)));
                    float _6006 = _6004.x;
                    float _6008 = _6004.y;
                    float _6011 = _6004.z;
                    float _5824 = _5792.z;
                    float3 _6038 = fract((_5781 + float3(0.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6047 = _6038 + float3(dot(_6038, _6038.yxz + float3(19.1900005340576171875)));
                    float _6049 = _6047.x;
                    float _6051 = _6047.y;
                    float _6054 = _6047.z;
                    float3 _6081 = fract((_5781 + float3(1.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6090 = _6081 + float3(dot(_6081, _6081.yxz + float3(19.1900005340576171875)));
                    float _6092 = _6090.x;
                    float _6094 = _6090.y;
                    float _6097 = _6090.z;
                    float3 _6124 = fract((_5781 + float3(0.0, 1.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6133 = _6124 + float3(dot(_6124, _6124.yxz + float3(19.1900005340576171875)));
                    float _6135 = _6133.x;
                    float _6137 = _6133.y;
                    float _6140 = _6133.z;
                    float3 _6167 = fract((_5781 + float3(1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6176 = _6167 + float3(dot(_6167, _6167.yxz + float3(19.1900005340576171875)));
                    float _6178 = _6176.x;
                    float _6180 = _6176.y;
                    float _6183 = _6176.z;
                    float _5861 = mix(mix(mix(dot(_5784, float3(-1.0) + (fract(float3((_5877 + _5879) * _5882, (_5877 + _5882) * _5879, (_5879 + _5882) * _5877)) * 2.0)), dot(_5784 - float3(1.0, 0.0, 0.0), float3(-1.0) + (fract(float3((_5920 + _5922) * _5925, (_5920 + _5925) * _5922, (_5922 + _5925) * _5920)) * 2.0)), _5806), mix(dot(_5784 - float3(0.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_5963 + _5965) * _5968, (_5963 + _5968) * _5965, (_5965 + _5968) * _5963)) * 2.0)), dot(_5784 - float3(1.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_6006 + _6008) * _6011, (_6006 + _6011) * _6008, (_6008 + _6011) * _6006)) * 2.0)), _5806), _5824), mix(mix(dot(_5784 - float3(0.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_6049 + _6051) * _6054, (_6049 + _6054) * _6051, (_6051 + _6054) * _6049)) * 2.0)), dot(_5784 - float3(1.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_6092 + _6094) * _6097, (_6092 + _6097) * _6094, (_6094 + _6097) * _6092)) * 2.0)), _5806), mix(dot(_5784 - float3(0.0, 1.0, 1.0), float3(-1.0) + (fract(float3((_6135 + _6137) * _6140, (_6135 + _6140) * _6137, (_6137 + _6140) * _6135)) * 2.0)), dot(_5784 - float3(1.0), float3(-1.0) + (fract(float3((_6178 + _6180) * _6183, (_6178 + _6183) * _6180, (_6180 + _6183) * _6178)) * 2.0)), _5806), _5824), _5792.y);
                    _14704 = _14653 + fast::max(float3(0.0), ((_4090 + _14653) * _5710) * fast::clamp(powr(1.019999980926513671875 - abs(_5861), 5.0), 0.0, 1.0));
                    break;
                } while(false);
                float3 _3668 = float3(_3634);
                _14710 = mix(_4090, _3069._m9, _3668);
                _14709 = mix(_14704, _3069._m10, _3668);
                _14708 = _14650 * (1.0 - _3634);
            }
            else
            {
                _14710 = _3069._m9;
                _14709 = _3069._m10;
                _14708 = float3(0.0);
            }
            bool _6228 = (_991._m7 & 112) != int(0u);
            bool _6232 = (_991._m7 & 8) != int(0u);
            bool _6235 = _991._m14 != 0;
            float3 _14723;
            float3 _14724;
            _14724 = _14709;
            _14723 = _14708;
            float3 _15299;
            float3 _15300;
            float _15354;
            float _14766;
            for (int _14722 = 0; _14722 < _317._m27; _14766 = _15354, _14724 = _15300, _14723 = _15299, _14722++)
            {
                float3 _6255 = fast::normalize(_317._m2 * float4(_317._m29[_14722]._m0.xyz, 0.0)).xyz;
                float _6259 = dot(_6255, _14628);
                float _14734;
                if ((_6228 || _6232) || _6235)
                {
                    _14734 = abs(_6259);
                }
                else
                {
                    _14734 = fast::max(0.0, _6259);
                }
                if (_14734 <= 0.0)
                {
                    _15354 = _14766;
                    _15300 = _14724;
                    _15299 = _14723;
                    continue;
                }
                float _14780;
                if (_317._m29[_14722]._m5 > 0.0)
                {
                    float _6374 = mix(1.0, _1545.sample(_1545Smplr, (((_3069._m0.xy + (_317._m41.xy * (_317._m41.z - _3069._m0.z))) - _317._m40.xy) * _317._m40.zw), level(0.0)).x, _317._m29[_14722]._m5 * fast::clamp(fma(-(_3069._m0.z - _317._m41.z), _317._m41.w, 1.0), 0.0, 1.0));
                    if (_6374 <= 0.0)
                    {
                        _15354 = _14766;
                        _15300 = _14724;
                        _15299 = _14723;
                        continue;
                    }
                    _14780 = _6374;
                }
                else
                {
                    _14780 = 1.0;
                }
                float3 _6295 = fast::normalize(_3069._m1);
                float _14761;
                do
                {
                    if (_317._m29[_14722]._m3 == 0)
                    {
                        _14761 = 1.0;
                        break;
                    }
                    float2 _6426 = float2(1.0) / float2(int3(_1660.get_width(), _1660.get_height(), _1660.get_array_size()).xy);
                    bool _14753;
                    float _14762;
                    int _14737 = 0;
                    for (;;)
                    {
                        if (_14737 < _317._m29[_14722]._m3)
                        {
                            int _6509 = _14737 / 4;
                            int _6511 = spvSMod(_14737, 4);
                            float4 _6527 = _317._m29[_14722]._m7[_14737] * float4(_3069._m0 + (_6295 * _317._m29[_14722]._m2[_6509][_6511]), 1.0);
                            float _6531 = fma(_6527.x, 0.5, 0.5);
                            float _6535 = fma(-_6527.y, 0.5, 0.5);
                            float _6537 = _6527.z;
                            float3 _6538 = float3(_6531, _6535, _6537);
                            float _15396 = -_6426.x;
                            float _6555 = fma(_15396, 2.0, fast::min(fast::min(_6531, _6535), fast::min(1.0 - _6531, 1.0 - _6535)));
                            if (!(_6555 >= 0.0))
                            {
                                _14737++;
                                continue;
                            }
                            float _6603 = float(_317._m29[_14722]._m4 + _14737);
                            int _14738;
                            float _14739;
                            _14739 = 0.0;
                            _14738 = -1;
                            float _14760;
                            for (; _14738 <= 1; _14739 = _14760, _14738++)
                            {
                                _14760 = _14739;
                                for (int _14758 = -1; _14758 <= 1; )
                                {
                                    float4 _6630 = float4(fma(float2(float(_14738), float(_14758)), _6426, _6538.xy), _6603, _6537);
                                    _14760 += spvDepthCast(_1660).sample_compare(_1660Smplr, _6630.xy, uint(rint(_6630.z)), _6537);
                                    _14758++;
                                    continue;
                                }
                            }
                            float _6644 = _14739 * 0.111111111938953399658203125;
                            int _6575 = _14737 + 1;
                            bool _6581 = _317._m29[_14722]._m6 > 0.0;
                            float _14740;
                            if ((_6575 == _317._m29[_14722]._m3) && _6581)
                            {
                                _14740 = mix(1.0, _6644, fast::clamp(_6555 / _317._m29[_14722]._m6, 0.0, 1.0));
                            }
                            else
                            {
                                _14740 = _6644;
                            }
                            float _6451 = _6555 * 10.0;
                            bool _6453 = _6451 < 1.0;
                            bool _6460;
                            if (_6453)
                            {
                                _6460 = _6575 < _317._m29[_14722]._m3;
                            }
                            else
                            {
                                _6460 = _6453;
                            }
                            float _14750;
                            if (_6460)
                            {
                                float4 _6669 = _317._m29[_14722]._m7[_6575] * float4(_3069._m0 + (_6295 * _317._m29[_14722]._m2[_6575 / 4][spvSMod(_6575, 4)]), 1.0);
                                float _6673 = fma(_6669.x, 0.5, 0.5);
                                float _6677 = fma(-_6669.y, 0.5, 0.5);
                                float _6679 = _6669.z;
                                float3 _6680 = float3(_6673, _6677, _6679);
                                float _6697 = fma(_15396, 2.0, fast::min(fast::min(_6673, _6677), fast::min(1.0 - _6673, 1.0 - _6677)));
                                float _14751;
                                if (_6697 >= 0.0)
                                {
                                    float _6745 = float(_317._m29[_14722]._m4 + _6575);
                                    int _14745;
                                    float _14746;
                                    _14746 = 0.0;
                                    _14745 = -1;
                                    float _14757;
                                    for (; _14745 <= 1; _14746 = _14757, _14745++)
                                    {
                                        _14757 = _14746;
                                        for (int _14755 = -1; _14755 <= 1; )
                                        {
                                            float4 _6772 = float4(fma(float2(float(_14745), float(_14755)), _6426, _6680.xy), _6745, _6679);
                                            _14757 += spvDepthCast(_1660).sample_compare(_1660Smplr, _6772.xy, uint(rint(_6772.z)), _6679);
                                            _14755++;
                                            continue;
                                        }
                                    }
                                    float _6786 = _14746 * 0.111111111938953399658203125;
                                    float _14747;
                                    if (((_14737 + 2) == _317._m29[_14722]._m3) && _6581)
                                    {
                                        _14747 = mix(1.0, _6786, fast::clamp(_6697 / _317._m29[_14722]._m6, 0.0, 1.0));
                                    }
                                    else
                                    {
                                        _14747 = _6786;
                                    }
                                    _14751 = mix(_14747, _14740, _6451);
                                }
                                else
                                {
                                    float _14752;
                                    if (_6581)
                                    {
                                        _14752 = mix(1.0, _14740, _6451);
                                    }
                                    else
                                    {
                                        _14752 = _14740;
                                    }
                                    _14751 = _14752;
                                }
                                _14750 = _14751;
                            }
                            else
                            {
                                _14750 = _14740;
                            }
                            _14762 = _14750;
                            _14753 = true;
                            break;
                        }
                        else
                        {
                            _14762 = _14766;
                            _14753 = false;
                            break;
                        }
                    }
                    if (_14753)
                    {
                        _14761 = _14762;
                        break;
                    }
                    _14761 = 1.0;
                    break;
                } while(false);
                float _6301 = _14780 * _14761;
                if (_6301 <= 0.0)
                {
                    _15354 = _14761;
                    _15300 = _14724;
                    _15299 = _14723;
                    continue;
                }
                float3 _6806 = (_317._m29[_14722]._m1.xyz * _317._m29[_14722]._m1.w) * _317._m13;
                float3 _6819 = powr(fast::max(mix(float3(dot(_6806, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _6806, float3(_317._m14)), float3(0.0)), float3(2.2000000476837158203125));
                _15354 = _14761;
                _15300 = _14724 + ((_6819 * _14734) * _6301);
                _15299 = _14723 + (((_6819 * _6301) * _14627.xyz) * powr(fast::max(0.0, dot(fast::normalize(_6255 + _3074), _14628)), _14627.w));
            }
            float4 _3209 = out.m_3063;
            float3 _6867 = powr(fast::max(fma(powr(fast::max(_3209.xyz, float3(0.0)), float3(2.2000000476837158203125)), (_14710 * fma(-in.m_3026, _317._m16, 1.0)) + _14724, _14723), float3(0.0)), float3(0.4545454680919647216796875));
            out.m_3063.x = _6867.x;
            out.m_3063.y = _6867.y;
            out.m_3063.z = _6867.z;
            float4 _3222 = out.m_3063;
            float _6875 = _317._m6.w * _317._m34;
            float3 _6950 = -(transpose(float3x3(_317._m2[0].xyz, _317._m2[1].xyz, _317._m2[2].xyz)) * _317._m2[3].xyz);
            float _6902 = _6950.z;
            float _6906 = fast::min(_6902, _3069._m0.z);
            float _6910 = fast::max(_6902, _3069._m0.z);
            float _6913 = _6910 - _6906;
            float _14725;
            if (_6913 > 1.0)
            {
                _14725 = fma(_317._m37, exp((-fast::max(fast::max(_6906, _317._m35) - _317._m35, 0.0)) / _317._m37) - exp((-fast::max(fast::max(_6910, _317._m35) - _317._m35, 0.0)) / _317._m37), fast::min(_6910, _317._m35) - fast::min(_6906, _317._m35)) / _6913;
            }
            else
            {
                _14725 = exp((-fast::max(fma(0.5, _6906 + _6910, -_317._m35), 0.0)) / _317._m37);
            }
            float3 _3235 = mix(_3222.xyz, _317._m6.xyz, float3(_6875 * smoothstep(_317._m7.x, fast::max(_317._m7.y, _317._m7.x + 1.0), _3079 * mix(_14725, 1.0, _317._m36))));
            out.m_3063.x = _3235.x;
            out.m_3063.y = _3235.y;
            out.m_3063.z = _3235.z;
            float _14730;
            do
            {
                if (_317._m6.w <= 0.0)
                {
                    _14730 = 0.0;
                    break;
                }
                float _14726;
                do
                {
                    if (_317._m28.y <= 0.0)
                    {
                        _14726 = 0.0;
                        break;
                    }
                    _14726 = smoothstep(_317._m28.x, fast::max(_317._m28.y, _317._m28.x + 1.0), distance(_6950, _3069._m0));
                    break;
                } while(false);
                float _14729;
                do
                {
                    if (_317._m7.w <= 0.0)
                    {
                        _14729 = 0.0;
                        break;
                    }
                    float _14728;
                    _14728 = 0.0;
                    for (int _14727 = 0; _14727 < 16; )
                    {
                        float2 _7117 = mix(_6950.xy, _3069._m0.xy, float2((float(_14727) + 0.5) * 0.0625));
                        float2 _7128 = fast::min(_7117 - _317._m8.xy, _317._m8.zw - _7117);
                        _14728 += (1.0 - smoothstep(0.0, _317._m7.w, fast::min(_7128.x, _7128.y)));
                        _14727++;
                        continue;
                    }
                    _14729 = 1.0 - exp(-(((_14728 * 0.375) * distance(_6950.xy, _3069._m0.xy)) / _317._m7.w));
                    break;
                } while(false);
                _14730 = _317._m6.w * fast::max(_14726, _14729);
                break;
            } while(false);
            if (_14730 > 0.0)
            {
                float4 _3251 = out.m_3063;
                float3 _7168 = fast::normalize(_3069._m0 - _6950);
                float4 _7202 = _890.sample(_890Smplr, float3(-_7168.x, _7168.yz));
                float _7225 = fast::max(dot(_7168, _317._m31.xyz), 0.0);
                float _7229 = 1.0 - abs(_7168.z);
                float _14732;
                do
                {
                    if (_317._m7.z <= 0.0)
                    {
                        _14732 = 0.0;
                        break;
                    }
                    float3 _7284 = fast::normalize(_7168);
                    float _7286 = _7284.z;
                    float _14731;
                    if (_7286 > 0.0)
                    {
                        _14731 = fast::clamp(fma(_317._m37, exp((-fast::max(fast::max(_6902, _317._m35) - _317._m35, 0.0)) / _317._m37), fast::max(_317._m35 - _6902, 0.0)) / (_7286 * _317._m7.y), 0.0, 1.0);
                    }
                    else
                    {
                        _14731 = 1.0;
                    }
                    _14732 = (_6875 * (1.0 - smoothstep(0.0, _317._m7.z, _7286))) * mix(_14731, 1.0, _317._m36);
                    break;
                } while(false);
                float3 _3259 = mix(_3251.xyz, mix(fma(_7202.xyz, _317._m30.xyz, _317._m33.xyz * fma((((_7225 * _7225) * _7225) * _7225) * _7229, _7229, 0.5 * powr(_7225, 64.0))), _317._m6.xyz, float3(fast::max(_14732, _317._m6.w * _317._m30.w))), float3(_14730));
                out.m_3063.x = _3259.x;
                out.m_3063.y = _3259.y;
                out.m_3063.z = _3259.z;
            }
        }
        else
        {
            float4 _13845;
            if ((_991._m14 & 33554432) == 33554432)
            {
                float3 _7417 = -(transpose(float3x3(_317._m2[0].xyz, _317._m2[1].xyz, _317._m2[2].xyz)) * _317._m2[3].xyz);
                float3 _7372 = fast::normalize(_3069._m0 - _7417);
                float3 _7377 = faceforward(fast::normalize(_3069._m1), _7372, _3069._m1);
                float _7382 = fast::clamp(1.0 + dot(_7377, _7372), 0.0, 1.0);
                float3 _7385 = reflect(_7372, _7377);
                float4 _7433 = _890.sample(_890Smplr, float3(-_7385.x, _7385.yz));
                float _7456 = fast::max(dot(_7385, _317._m31.xyz), 0.0);
                float _7460 = 1.0 - abs(_7385.z);
                float _13844;
                do
                {
                    if (_317._m7.z <= 0.0)
                    {
                        _13844 = 0.0;
                        break;
                    }
                    float3 _7515 = fast::normalize(_7385);
                    float _7517 = _7515.z;
                    float _13843;
                    if (_7517 > 0.0)
                    {
                        float _7521 = _7417.z;
                        _13843 = fast::clamp(fma(_317._m37, exp((-fast::max(fast::max(_7521, _317._m35) - _317._m35, 0.0)) / _317._m37), fast::max(_317._m35 - _7521, 0.0)) / (_7517 * _317._m7.y), 0.0, 1.0);
                    }
                    else
                    {
                        _13843 = 1.0;
                    }
                    _13844 = ((_317._m6.w * _317._m34) * (1.0 - smoothstep(0.0, _317._m7.z, _7517))) * mix(_13843, 1.0, _317._m36);
                    break;
                } while(false);
                _13845 = float4(mix(fma(_7433.xyz, _317._m30.xyz, _317._m33.xyz * fma((((_7456 * _7456) * _7456) * _7456) * _7460, _7460, 0.5 * powr(_7456, 64.0))), _317._m6.xyz, float3(fast::max(_13844, _317._m6.w * _317._m30.w))), mix(0.07999999821186065673828125, 1.0, (((_7382 * _7382) * _7382) * _7382) * _7382)) * _3069._m8;
            }
            else
            {
                float4 _13842;
                do
                {
                    if ((_991._m14 & 2048) == 2048)
                    {
                        _13842 = mix(_1106.sample(_1106Smplr, _3069._m6), _1110.sample(_1110Smplr, _3069._m6), float4(_991._m21));
                        break;
                    }
                    _13842 = _1106.sample(_1106Smplr, _3069._m6);
                    break;
                } while(false);
                _13845 = _13842 * _3069._m8;
            }
            float4 _13848;
            if (_317._m26 == 2)
            {
                float3 _13846;
                do
                {
                    int3 _7679 = clamp(int3(floor(fma(_3069._m0 - _317._m5._m0.xyz, float3(0.03125), float3(0.001000000047497451305389404296875)))), int3(0), int3(_317._m5._m3.xyz) - int3(1));
                    int _7706 = (((((_7679.z * int(_317._m5._m3.y)) + _7679.y) * int(_317._m5._m3.x)) + _7679.x) * 2) + 1;
                    if (_1278._m0[_7706] < 3)
                    {
                        _13846 = float3(0.0, 0.20000000298023223876953125, 1.0);
                        break;
                    }
                    else
                    {
                        if (_1278._m0[_7706] < 6)
                        {
                            _13846 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                            break;
                        }
                        else
                        {
                            if (_1278._m0[_7706] < 9)
                            {
                                _13846 = float3(1.0, 0.60000002384185791015625, 0.0);
                                break;
                            }
                        }
                    }
                    _13846 = float3(1.0, 0.100000001490116119384765625, 0.0);
                    break;
                } while(false);
                float3 _7628 = _13846 * (0.5 + dot(_13845.xyz, float3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625)));
                float4 _13582 = _13845;
                _13582.x = _7628.x;
                _13582.y = _7628.y;
                _13582.z = _7628.z;
                _13848 = _13582;
            }
            else
            {
                _13848 = _13845;
            }
            out.m_3063 = _13848;
            if ((_991._m14 & 65536) == 65536)
            {
                float _7742 = fast::clamp((_3079 - _317._m17) * 0.0078125, 0.0, 1.0);
                bool _7747 = _7742 < 1.0;
                float4 _13969;
                float3 _13970;
                if ((_317._m27 > 0) || _7747)
                {
                    float4 _13963;
                    float3 _13964;
                    if ((_991._m14 & 131072) == 131072)
                    {
                        _13964 = fast::normalize(_3069._m3);
                        _13963 = float4(_13848.xyz, powr(1.0 + _991._m11, 4.0));
                    }
                    else
                    {
                        float3 _7879 = float3(_3069._m6, 1.0);
                        float3 _7890 = float3(_991._m9, _991._m9, 1.0);
                        float3 _7914 = float3(_3069._m6, 2.0);
                        float4 _7915 = _967.sample(_967Smplr, _7914.xy, uint(rint(_7914.z)));
                        float2 _7947;
                        _7947.x = _967.calculate_clamped_lod(_967Smplr, _3069._m6);
                        _7947.y = _967.calculate_unclamped_lod(_967Smplr, _3069._m6);
                        float _7969 = powr(fma(_991._m11, _7915.w, 1.0), 4.0);
                        _13964 = fast::normalize(float3x3(_3069._m4, _3069._m5, _3069._m3) * (((_967.sample(_967Smplr, _7879.xy, uint(rint(_7879.z))).xyz * 2.0) - float3(1.0)) * _7890));
                        _13963 = float4(_7915.xyz * _991._m10, _7969 * fast::min(1.0 / fma(_7969, (1.0 / fast::clamp(length(((_967.sample(_967Smplr, _7879.xy, uint(rint(_7879.z)), level(0.0)).xyz * 2.0) - float3(1.0)) * _7890), 0.0, 1.0)) - 1.0, 1.0), 1.0 / fma(_7969, (1.0 / fast::clamp(length(((_967.sample(_967Smplr, _7879.xy, uint(rint(_7879.z)), level(fast::max(1.0, _7947.x))).xyz * 2.0) - float3(1.0)) * _7890), 0.0, 1.0)) - 1.0, 1.0)));
                    }
                    float3 _8021 = powr(fast::max(_13963.xyz, float3(0.0)), float3(2.2000000476837158203125));
                    float4 _13597 = _13963;
                    _13597.x = _8021.x;
                    _13597.y = _8021.y;
                    _13597.z = _8021.z;
                    _13970 = _13964;
                    _13969 = _13597;
                }
                else
                {
                    _13970 = _13869;
                    _13969 = _13891;
                }
                float3 _14050;
                float3 _14051;
                float3 _14052;
                if (_7747)
                {
                    float _8029 = fract(sin(dot(_3069._m0, float3(12.98980045318603515625, 78.233001708984375, 45.16400146484375))) * 43758.546875) * 6.28318500518798828125;
                    float _7762 = sin(_8029);
                    float _7764 = cos(_8029);
                    float3 _8144 = fast::normalize(_3069._m1);
                    float _8166 = fma(0.5, _8144.z, 0.5);
                    float4 _8203 = _1367.sample(_1367Smplr, _3069._m7);
                    float _8175 = fast::max(0.25, _8203.y) * fma(-_8203.x, _317._m16, 1.0);
                    float3 _13981;
                    _13981 = float3(0.0);
                    for (int _13980 = 0; _13980 < _317._m27; )
                    {
                        float3 _8263 = (_317._m29[_13980]._m1.xyz * _317._m29[_13980]._m1.w) * _317._m13;
                        _13981 += (powr(fast::max(mix(float3(dot(_8263, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _8263, float3(_317._m14)), float3(0.0)), float3(2.2000000476837158203125)) * fast::max(_317._m29[_13980]._m0.z, 0.0));
                        _13980++;
                        continue;
                    }
                    float3 _8198 = (powr(fast::max((powr(float3(2.0) + _890.sample(_890Smplr, _8144, level(6.0)).xyz, float3(2.0)) * float3(_317._m12)) * _8175, float3(0.0)), float3(2.2000000476837158203125)) * mix(0.5, 1.0, _8166)) + (((_13981 * float3(0.1500000059604644775390625, 0.1599999964237213134765625, 0.0900000035762786865234375)) * powr(fast::max(float3(_8175), float3(0.0)), float3(2.2000000476837158203125))) * (1.0 - _8166));
                    float3 _13993;
                    float3 _13996;
                    if (_317._m23 == 0)
                    {
                        int3 _8304 = clamp(int3(floor(fma(_3069._m0 - _317._m5._m0.xyz, float3(0.03125), float3(0.001000000047497451305389404296875)))), int3(0), int3(_317._m5._m3.xyz) - int3(1));
                        int _8325 = ((((_8304.z * int(_317._m5._m3.y)) + _8304.y) * int(_317._m5._m3.x)) + _8304.x) * 2;
                        int _8331 = _8325 + 1;
                        float3 _13994;
                        float3 _13997;
                        _13997 = float3(0.0);
                        _13994 = float3(0.0);
                        float3 _14540;
                        float3 _14541;
                        for (int _13982 = 0; _13982 < _1278._m0[_8331]; _13997 = _14541, _13994 = _14540, _13982++)
                        {
                            int _8074 = _1278._m0[_8325] + _13982;
                            do
                            {
                                float3 _8368 = _2666._m1[_1295._m0[_8074]]._m0.xyz - _3069._m0;
                                float _8377 = fast::clamp(1.0 - (length(_8368) / _2666._m1[_1295._m0[_8074]]._m0.w), 0.0, 1.0);
                                if (_8377 <= 0.0)
                                {
                                    _14541 = _13997;
                                    _14540 = _13994;
                                    break;
                                }
                                float3 _8391 = fast::normalize(_317._m2 * float4(_8368, 0.0)).xyz;
                                float _8406 = dot(_8391, _13970);
                                float _14388;
                                if ((((_991._m7 & 112) != int(0u)) || ((_991._m7 & 8) != int(0u))) || (_991._m14 != 0))
                                {
                                    _14388 = abs(_8406);
                                }
                                else
                                {
                                    _14388 = fast::max(0.0, _8406);
                                }
                                if ((_8377 * _14388) <= 0.0)
                                {
                                    _14541 = _13997;
                                    _14540 = _13994;
                                    break;
                                }
                                float3 _8478 = (_2666._m1[_1295._m0[_8074]]._m1.xyz * _2666._m1[_1295._m0[_8074]]._m1.w) * _317._m13;
                                float3 _8491 = powr(fast::max(mix(float3(dot(_8478, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _8478, float3(_317._m14)) * _8377, float3(0.0)), float3(2.2000000476837158203125));
                                float _14446;
                                do
                                {
                                    if (_2666._m1[_1295._m0[_8074]]._m2.x < 0.0)
                                    {
                                        _14446 = 1.0;
                                        break;
                                    }
                                    float2 _8554 = float2(int2(_2014.get_width(), _2014.get_height()));
                                    float2 _8561 = _2666._m1[_1295._m0[_8074]]._m2 / _8554;
                                    float3 _8571 = _3069._m0 - _2666._m1[_1295._m0[_8074]]._m0.xyz;
                                    float _8583 = ((_2666._m1[_1295._m0[_8074]]._m0.w * 3.0) * (length(_8571) / _2666._m1[_1295._m0[_8074]]._m0.w)) * 0.004999999888241291046142578125;
                                    float3 _8605 = (_3069._m0 + ((_3069._m1 * _8583) * (1.0 - fast::max(dot(_3069._m1, fast::normalize(-_8571)), 0.0)))) - _2666._m1[_1295._m0[_8074]]._m0.xyz;
                                    float _8611 = length(_8605) / _2666._m1[_1295._m0[_8074]]._m0.w;
                                    float3 _8742 = abs(_8605);
                                    float _8744 = _8742.x;
                                    float _8746 = _8742.y;
                                    bool _8747 = _8744 >= _8746;
                                    bool _8755;
                                    if (_8747)
                                    {
                                        _8755 = _8744 >= _8742.z;
                                    }
                                    else
                                    {
                                        _8755 = _8747;
                                    }
                                    int _14391;
                                    if (_8755)
                                    {
                                        _14391 = (_8605.x > 0.0) ? 0 : 1;
                                    }
                                    else
                                    {
                                        bool _8781 = _8746 >= _8744;
                                        bool _8789;
                                        if (_8781)
                                        {
                                            _8789 = _8746 >= _8742.z;
                                        }
                                        else
                                        {
                                            _8789 = _8781;
                                        }
                                        int _14393;
                                        if (_8789)
                                        {
                                            _14393 = (_8605.y > 0.0) ? 2 : 3;
                                        }
                                        else
                                        {
                                            _14393 = (_8605.z > 0.0) ? 4 : 5;
                                        }
                                        _14391 = _14393;
                                    }
                                    float3 _14396;
                                    float3 _14401;
                                    if (_14391 == 0)
                                    {
                                        _14401 = float3(0.0, -1.0, 0.0);
                                        _14396 = float3(0.0, 0.0, -1.0);
                                    }
                                    else
                                    {
                                        float3 _14397;
                                        float3 _14402;
                                        if (_14391 == 1)
                                        {
                                            _14402 = float3(0.0, -1.0, 0.0);
                                            _14397 = float3(0.0, 0.0, 1.0);
                                        }
                                        else
                                        {
                                            float3 _14398;
                                            float3 _14403;
                                            if (_14391 == 2)
                                            {
                                                _14403 = float3(0.0, 0.0, 1.0);
                                                _14398 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                bool _8853 = _14391 == 3;
                                                float3 _14399;
                                                if (_8853)
                                                {
                                                    _14399 = float3(1.0, 0.0, 0.0);
                                                }
                                                else
                                                {
                                                    _14399 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_14391 == 4));
                                                }
                                                _14403 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_8853));
                                                _14398 = _14399;
                                            }
                                            _14402 = _14403;
                                            _14397 = _14398;
                                        }
                                        _14401 = _14402;
                                        _14396 = _14397;
                                    }
                                    float2 _8623 = float2(0.5) / _8554;
                                    float2 _8626 = _8561 + _8623;
                                    float2 _8632 = (_8561 + float2(0.03125)) - _8623;
                                    float _8639 = _8377 * fast::clamp(fma(-_3079, 0.00048828125, 1.0), 0.0, 1.0);
                                    int _14406;
                                    if (_8639 > 0.300000011920928955078125)
                                    {
                                        _14406 = 1;
                                    }
                                    else
                                    {
                                        _14406 = (_8639 > 0.100000001490116119384765625) ? 2 : 4;
                                    }
                                    int _8652 = max(1, (_317._m18 / _14406));
                                    float _14408;
                                    _14408 = 0.0;
                                    float _8726;
                                    for (int _14407 = 0; _14407 < _8652; _14408 = _8726, _14407++)
                                    {
                                        float3 _8698 = _8605 + (((_14396 * fma(_7764, _2281[_14407].x, -(_7762 * _2281[_14407].y))) - (_14401 * fma(_7762, _2281[_14407].x, _7764 * _2281[_14407].y))) * _8583);
                                        float3 _8870 = abs(_8698);
                                        float _8872 = _8870.x;
                                        float _8874 = _8870.y;
                                        bool _8875 = _8872 >= _8874;
                                        bool _8883;
                                        if (_8875)
                                        {
                                            _8883 = _8872 >= _8870.z;
                                        }
                                        else
                                        {
                                            _8883 = _8875;
                                        }
                                        float _14409;
                                        float _14414;
                                        float _14419;
                                        int _14424;
                                        if (_8883)
                                        {
                                            bool _8889 = _8698.x > 0.0;
                                            float _14410;
                                            if (_8889)
                                            {
                                                _14410 = -_8698.z;
                                            }
                                            else
                                            {
                                                _14410 = _8698.z;
                                            }
                                            _14424 = _8889 ? 0 : 1;
                                            _14419 = _8872;
                                            _14414 = -_8698.y;
                                            _14409 = _14410;
                                        }
                                        else
                                        {
                                            bool _8909 = _8874 >= _8872;
                                            bool _8917;
                                            if (_8909)
                                            {
                                                _8917 = _8874 >= _8870.z;
                                            }
                                            else
                                            {
                                                _8917 = _8909;
                                            }
                                            float _14411;
                                            float _14416;
                                            float _14421;
                                            int _14426;
                                            if (_8917)
                                            {
                                                bool _8923 = _8698.y > 0.0;
                                                float _14417;
                                                if (_8923)
                                                {
                                                    _14417 = _8698.z;
                                                }
                                                else
                                                {
                                                    _14417 = -_8698.z;
                                                }
                                                _14426 = _8923 ? 2 : 3;
                                                _14421 = _8874;
                                                _14416 = _14417;
                                                _14411 = _8698.x;
                                            }
                                            else
                                            {
                                                bool _8941 = _8698.z > 0.0;
                                                float _14413;
                                                if (_8941)
                                                {
                                                    _14413 = _8698.x;
                                                }
                                                else
                                                {
                                                    _14413 = -_8698.x;
                                                }
                                                _14426 = _8941 ? 4 : 5;
                                                _14421 = _8870.z;
                                                _14416 = -_8698.y;
                                                _14411 = _14413;
                                            }
                                            _14424 = _14426;
                                            _14419 = _14421;
                                            _14414 = _14416;
                                            _14409 = _14411;
                                        }
                                        float2 _8966 = (float2(_14409, _14414) / float2(2.0 * _14419)) + float2(0.5);
                                        _8966.y = 1.0 - _8966.y;
                                        float3 _8722 = float3(fast::clamp(fma(_8966, float2(0.03125), _8561), _8626, _8632), _8611);
                                        float _14429;
                                        do
                                        {
                                            if (_14424 == 0)
                                            {
                                                _14429 = spvDepthCast(_2014).sample_compare(_2014Smplr, _8722.xy, _8611);
                                                break;
                                            }
                                            else
                                            {
                                                if (_14424 == 1)
                                                {
                                                    _14429 = spvDepthCast(_2025).sample_compare(_2025Smplr, _8722.xy, _8611);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_14424 == 2)
                                                    {
                                                        _14429 = spvDepthCast(_2036).sample_compare(_2036Smplr, _8722.xy, _8611);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_14424 == 3)
                                                        {
                                                            _14429 = spvDepthCast(_2047).sample_compare(_2047Smplr, _8722.xy, _8611);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            if (_14424 == 4)
                                                            {
                                                                _14429 = spvDepthCast(_2058).sample_compare(_2058Smplr, _8722.xy, _8611);
                                                                break;
                                                            }
                                                            else
                                                            {
                                                                _14429 = spvDepthCast(_2065).sample_compare(_2065Smplr, _8722.xy, _8611);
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
                                        _8726 = _14408 + _14429;
                                    }
                                    _14446 = _14408 / float(_8652);
                                    break;
                                } while(false);
                                if (_14446 <= 0.0)
                                {
                                    _14541 = _13997;
                                    _14540 = _13994;
                                    break;
                                }
                                _14541 = _13997 + ((_8491 * _14388) * _14446);
                                _14540 = _13994 + (((_8491 * _14446) * _13969.xyz) * powr(fast::max(0.0, dot(fast::normalize(_8391 + _3074), _13970)), _13969.w));
                                break;
                            } while(false);
                        }
                        _13996 = _13997;
                        _13993 = _13994;
                    }
                    else
                    {
                        _13996 = float3(0.0);
                        _13993 = float3(0.0);
                    }
                    float3 _13992;
                    float3 _13995;
                    _13995 = _13996;
                    _13992 = _13993;
                    spvUnsafeArray<uint4, 4> _8042;
                    float3 _15212;
                    float3 _15213;
                    for (int _13983 = 0; _13983 < _2696._m0; _13995 = _15213, _13992 = _15212, _13983++)
                    {
                        _8042[0] = _2703._m0[0];
                        _8042[1] = _2703._m0[1];
                        _8042[2] = _2703._m0[2];
                        _8042[3] = _2703._m0[3];
                        if ((_8042[_13983 >> 7][(_13983 >> 5) & 3] & (1u << uint(_13983 & 31))) != 0u)
                        {
                            float3 _14360;
                            float3 _14361;
                            do
                            {
                                float3 _9092 = _2696._m1[_13983]._m0.xyz - _3069._m0;
                                float _9101 = fast::clamp(1.0 - (length(_9092) / _2696._m1[_13983]._m0.w), 0.0, 1.0);
                                if (_9101 <= 0.0)
                                {
                                    _14361 = _13995;
                                    _14360 = _13992;
                                    break;
                                }
                                float3 _9115 = fast::normalize(_317._m2 * float4(_9092, 0.0)).xyz;
                                float _9130 = dot(_9115, _13970);
                                float _14208;
                                if ((((_991._m7 & 112) != int(0u)) || ((_991._m7 & 8) != int(0u))) || (_991._m14 != 0))
                                {
                                    _14208 = abs(_9130);
                                }
                                else
                                {
                                    _14208 = fast::max(0.0, _9130);
                                }
                                if ((_9101 * _14208) <= 0.0)
                                {
                                    _14361 = _13995;
                                    _14360 = _13992;
                                    break;
                                }
                                float3 _9202 = (_2696._m1[_13983]._m1.xyz * _2696._m1[_13983]._m1.w) * _317._m13;
                                float3 _9215 = powr(fast::max(mix(float3(dot(_9202, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _9202, float3(_317._m14)) * _9101, float3(0.0)), float3(2.2000000476837158203125));
                                float _14266;
                                do
                                {
                                    if (_2696._m1[_13983]._m2.x < 0.0)
                                    {
                                        _14266 = 1.0;
                                        break;
                                    }
                                    float2 _9278 = float2(int2(_2014.get_width(), _2014.get_height()));
                                    float2 _9285 = _2696._m1[_13983]._m2 / _9278;
                                    float3 _9295 = _3069._m0 - _2696._m1[_13983]._m0.xyz;
                                    float _9307 = ((_2696._m1[_13983]._m0.w * 3.0) * (length(_9295) / _2696._m1[_13983]._m0.w)) * 0.004999999888241291046142578125;
                                    float3 _9329 = (_3069._m0 + ((_3069._m1 * _9307) * (1.0 - fast::max(dot(_3069._m1, fast::normalize(-_9295)), 0.0)))) - _2696._m1[_13983]._m0.xyz;
                                    float _9335 = length(_9329) / _2696._m1[_13983]._m0.w;
                                    float3 _9466 = abs(_9329);
                                    float _9468 = _9466.x;
                                    float _9470 = _9466.y;
                                    bool _9471 = _9468 >= _9470;
                                    bool _9479;
                                    if (_9471)
                                    {
                                        _9479 = _9468 >= _9466.z;
                                    }
                                    else
                                    {
                                        _9479 = _9471;
                                    }
                                    int _14211;
                                    if (_9479)
                                    {
                                        _14211 = (_9329.x > 0.0) ? 0 : 1;
                                    }
                                    else
                                    {
                                        bool _9505 = _9470 >= _9468;
                                        bool _9513;
                                        if (_9505)
                                        {
                                            _9513 = _9470 >= _9466.z;
                                        }
                                        else
                                        {
                                            _9513 = _9505;
                                        }
                                        int _14213;
                                        if (_9513)
                                        {
                                            _14213 = (_9329.y > 0.0) ? 2 : 3;
                                        }
                                        else
                                        {
                                            _14213 = (_9329.z > 0.0) ? 4 : 5;
                                        }
                                        _14211 = _14213;
                                    }
                                    float3 _14216;
                                    float3 _14221;
                                    if (_14211 == 0)
                                    {
                                        _14221 = float3(0.0, -1.0, 0.0);
                                        _14216 = float3(0.0, 0.0, -1.0);
                                    }
                                    else
                                    {
                                        float3 _14217;
                                        float3 _14222;
                                        if (_14211 == 1)
                                        {
                                            _14222 = float3(0.0, -1.0, 0.0);
                                            _14217 = float3(0.0, 0.0, 1.0);
                                        }
                                        else
                                        {
                                            float3 _14218;
                                            float3 _14223;
                                            if (_14211 == 2)
                                            {
                                                _14223 = float3(0.0, 0.0, 1.0);
                                                _14218 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                bool _9577 = _14211 == 3;
                                                float3 _14219;
                                                if (_9577)
                                                {
                                                    _14219 = float3(1.0, 0.0, 0.0);
                                                }
                                                else
                                                {
                                                    _14219 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_14211 == 4));
                                                }
                                                _14223 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_9577));
                                                _14218 = _14219;
                                            }
                                            _14222 = _14223;
                                            _14217 = _14218;
                                        }
                                        _14221 = _14222;
                                        _14216 = _14217;
                                    }
                                    float2 _9347 = float2(0.5) / _9278;
                                    float2 _9350 = _9285 + _9347;
                                    float2 _9356 = (_9285 + float2(0.03125)) - _9347;
                                    float _9363 = _9101 * fast::clamp(fma(-_3079, 0.00048828125, 1.0), 0.0, 1.0);
                                    int _14226;
                                    if (_9363 > 0.300000011920928955078125)
                                    {
                                        _14226 = 1;
                                    }
                                    else
                                    {
                                        _14226 = (_9363 > 0.100000001490116119384765625) ? 2 : 4;
                                    }
                                    int _9376 = max(1, (_317._m18 / _14226));
                                    float _14228;
                                    _14228 = 0.0;
                                    float _9450;
                                    for (int _14227 = 0; _14227 < _9376; _14228 = _9450, _14227++)
                                    {
                                        float3 _9422 = _9329 + (((_14216 * fma(_7764, _2281[_14227].x, -(_7762 * _2281[_14227].y))) - (_14221 * fma(_7762, _2281[_14227].x, _7764 * _2281[_14227].y))) * _9307);
                                        float3 _9594 = abs(_9422);
                                        float _9596 = _9594.x;
                                        float _9598 = _9594.y;
                                        bool _9599 = _9596 >= _9598;
                                        bool _9607;
                                        if (_9599)
                                        {
                                            _9607 = _9596 >= _9594.z;
                                        }
                                        else
                                        {
                                            _9607 = _9599;
                                        }
                                        float _14229;
                                        float _14234;
                                        float _14239;
                                        int _14244;
                                        if (_9607)
                                        {
                                            bool _9613 = _9422.x > 0.0;
                                            float _14230;
                                            if (_9613)
                                            {
                                                _14230 = -_9422.z;
                                            }
                                            else
                                            {
                                                _14230 = _9422.z;
                                            }
                                            _14244 = _9613 ? 0 : 1;
                                            _14239 = _9596;
                                            _14234 = -_9422.y;
                                            _14229 = _14230;
                                        }
                                        else
                                        {
                                            bool _9633 = _9598 >= _9596;
                                            bool _9641;
                                            if (_9633)
                                            {
                                                _9641 = _9598 >= _9594.z;
                                            }
                                            else
                                            {
                                                _9641 = _9633;
                                            }
                                            float _14231;
                                            float _14236;
                                            float _14241;
                                            int _14246;
                                            if (_9641)
                                            {
                                                bool _9647 = _9422.y > 0.0;
                                                float _14237;
                                                if (_9647)
                                                {
                                                    _14237 = _9422.z;
                                                }
                                                else
                                                {
                                                    _14237 = -_9422.z;
                                                }
                                                _14246 = _9647 ? 2 : 3;
                                                _14241 = _9598;
                                                _14236 = _14237;
                                                _14231 = _9422.x;
                                            }
                                            else
                                            {
                                                bool _9665 = _9422.z > 0.0;
                                                float _14233;
                                                if (_9665)
                                                {
                                                    _14233 = _9422.x;
                                                }
                                                else
                                                {
                                                    _14233 = -_9422.x;
                                                }
                                                _14246 = _9665 ? 4 : 5;
                                                _14241 = _9594.z;
                                                _14236 = -_9422.y;
                                                _14231 = _14233;
                                            }
                                            _14244 = _14246;
                                            _14239 = _14241;
                                            _14234 = _14236;
                                            _14229 = _14231;
                                        }
                                        float2 _9690 = (float2(_14229, _14234) / float2(2.0 * _14239)) + float2(0.5);
                                        _9690.y = 1.0 - _9690.y;
                                        float3 _9446 = float3(fast::clamp(fma(_9690, float2(0.03125), _9285), _9350, _9356), _9335);
                                        float _14249;
                                        do
                                        {
                                            if (_14244 == 0)
                                            {
                                                _14249 = spvDepthCast(_2014).sample_compare(_2014Smplr, _9446.xy, _9335);
                                                break;
                                            }
                                            else
                                            {
                                                if (_14244 == 1)
                                                {
                                                    _14249 = spvDepthCast(_2025).sample_compare(_2025Smplr, _9446.xy, _9335);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_14244 == 2)
                                                    {
                                                        _14249 = spvDepthCast(_2036).sample_compare(_2036Smplr, _9446.xy, _9335);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_14244 == 3)
                                                        {
                                                            _14249 = spvDepthCast(_2047).sample_compare(_2047Smplr, _9446.xy, _9335);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            if (_14244 == 4)
                                                            {
                                                                _14249 = spvDepthCast(_2058).sample_compare(_2058Smplr, _9446.xy, _9335);
                                                                break;
                                                            }
                                                            else
                                                            {
                                                                _14249 = spvDepthCast(_2065).sample_compare(_2065Smplr, _9446.xy, _9335);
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
                                        _9450 = _14228 + _14249;
                                    }
                                    _14266 = _14228 / float(_9376);
                                    break;
                                } while(false);
                                if (_14266 <= 0.0)
                                {
                                    _14361 = _13995;
                                    _14360 = _13992;
                                    break;
                                }
                                _14361 = _13995 + ((_9215 * _14208) * _14266);
                                _14360 = _13992 + (((_9215 * _14266) * _13969.xyz) * powr(fast::max(0.0, dot(fast::normalize(_9115 + _3074), _13970)), _13969.w));
                                break;
                            } while(false);
                            _15213 = _14361;
                            _15212 = _14360;
                        }
                        else
                        {
                            _15213 = _13995;
                            _15212 = _13992;
                        }
                    }
                    float3 _14046;
                    do
                    {
                        float4 _9866 = _1352.sample(_1352Smplr, _3069._m7);
                        float3 _9874 = ((_9866.xyz * 2.0) - float3(1.0)) * _317._m15;
                        float _9792 = length(_9874);
                        if (_9792 == 0.0)
                        {
                            _14046 = _13995;
                            break;
                        }
                        float _9818 = _9792 * ((dot(_3069._m3, fast::normalize(float3x3(_317._m2[0].xyz, _317._m2[1].xyz, _317._m2[2].xyz) * _9874)) < (-0.25)) ? 0.25 : 1.0);
                        if (_9818 == 0.0)
                        {
                            _14046 = _13995;
                            break;
                        }
                        float3 _9834 = (_3069._m0 * 0.0500000007450580596923828125) + float3(float(_317._m11) * 0.0005000000237487256526947021484375);
                        float3 _9889 = floor(_9834);
                        float3 _9892 = _9834 - _9889;
                        float3 _9900 = (_9892 * _9892) * (float3(3.0) - (_9892 * 2.0));
                        float3 _9974 = fract(_9889 * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _9983 = _9974 + float3(dot(_9974, _9974.yxz + float3(19.1900005340576171875)));
                        float _9985 = _9983.x;
                        float _9987 = _9983.y;
                        float _9990 = _9983.z;
                        float3 _10017 = fract((_9889 + float3(1.0, 0.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _10026 = _10017 + float3(dot(_10017, _10017.yxz + float3(19.1900005340576171875)));
                        float _10028 = _10026.x;
                        float _10030 = _10026.y;
                        float _10033 = _10026.z;
                        float _9914 = _9900.x;
                        float3 _10060 = fract((_9889 + float3(0.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _10069 = _10060 + float3(dot(_10060, _10060.yxz + float3(19.1900005340576171875)));
                        float _10071 = _10069.x;
                        float _10073 = _10069.y;
                        float _10076 = _10069.z;
                        float3 _10103 = fract((_9889 + float3(1.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _10112 = _10103 + float3(dot(_10103, _10103.yxz + float3(19.1900005340576171875)));
                        float _10114 = _10112.x;
                        float _10116 = _10112.y;
                        float _10119 = _10112.z;
                        float _9932 = _9900.z;
                        float3 _10146 = fract((_9889 + float3(0.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _10155 = _10146 + float3(dot(_10146, _10146.yxz + float3(19.1900005340576171875)));
                        float _10157 = _10155.x;
                        float _10159 = _10155.y;
                        float _10162 = _10155.z;
                        float3 _10189 = fract((_9889 + float3(1.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _10198 = _10189 + float3(dot(_10189, _10189.yxz + float3(19.1900005340576171875)));
                        float _10200 = _10198.x;
                        float _10202 = _10198.y;
                        float _10205 = _10198.z;
                        float3 _10232 = fract((_9889 + float3(0.0, 1.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _10241 = _10232 + float3(dot(_10232, _10232.yxz + float3(19.1900005340576171875)));
                        float _10243 = _10241.x;
                        float _10245 = _10241.y;
                        float _10248 = _10241.z;
                        float3 _10275 = fract((_9889 + float3(1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _10284 = _10275 + float3(dot(_10275, _10275.yxz + float3(19.1900005340576171875)));
                        float _10286 = _10284.x;
                        float _10288 = _10284.y;
                        float _10291 = _10284.z;
                        float _9969 = mix(mix(mix(dot(_9892, float3(-1.0) + (fract(float3((_9985 + _9987) * _9990, (_9985 + _9990) * _9987, (_9987 + _9990) * _9985)) * 2.0)), dot(_9892 - float3(1.0, 0.0, 0.0), float3(-1.0) + (fract(float3((_10028 + _10030) * _10033, (_10028 + _10033) * _10030, (_10030 + _10033) * _10028)) * 2.0)), _9914), mix(dot(_9892 - float3(0.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_10071 + _10073) * _10076, (_10071 + _10076) * _10073, (_10073 + _10076) * _10071)) * 2.0)), dot(_9892 - float3(1.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_10114 + _10116) * _10119, (_10114 + _10119) * _10116, (_10116 + _10119) * _10114)) * 2.0)), _9914), _9932), mix(mix(dot(_9892 - float3(0.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_10157 + _10159) * _10162, (_10157 + _10162) * _10159, (_10159 + _10162) * _10157)) * 2.0)), dot(_9892 - float3(1.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_10200 + _10202) * _10205, (_10200 + _10205) * _10202, (_10202 + _10205) * _10200)) * 2.0)), _9914), mix(dot(_9892 - float3(0.0, 1.0, 1.0), float3(-1.0) + (fract(float3((_10243 + _10245) * _10248, (_10243 + _10248) * _10245, (_10245 + _10248) * _10243)) * 2.0)), dot(_9892 - float3(1.0), float3(-1.0) + (fract(float3((_10286 + _10288) * _10291, (_10286 + _10291) * _10288, (_10288 + _10291) * _10286)) * 2.0)), _9914), _9932), _9900.y);
                        _14046 = _13995 + fast::max(float3(0.0), ((_8198 + _13995) * _9818) * fast::clamp(powr(1.019999980926513671875 - abs(_9969), 5.0), 0.0, 1.0));
                        break;
                    } while(false);
                    float3 _7776 = float3(_7742);
                    _14052 = mix(_8198, _3069._m9, _7776);
                    _14051 = mix(_14046, _3069._m10, _7776);
                    _14050 = _13992 * (1.0 - _7742);
                }
                else
                {
                    _14052 = _3069._m9;
                    _14051 = _3069._m10;
                    _14050 = float3(0.0);
                }
                bool _10336 = (_991._m7 & 112) != int(0u);
                bool _10340 = (_991._m7 & 8) != int(0u);
                bool _10343 = _991._m14 != 0;
                float3 _14065;
                float3 _14066;
                _14066 = _14051;
                _14065 = _14050;
                float3 _15226;
                float3 _15227;
                float _15281;
                float _14120;
                for (int _14064 = 0; _14064 < _317._m27; _14120 = _15281, _14066 = _15227, _14065 = _15226, _14064++)
                {
                    float3 _10363 = fast::normalize(_317._m2 * float4(_317._m29[_14064]._m0.xyz, 0.0)).xyz;
                    float _10367 = dot(_10363, _13970);
                    float _14088;
                    if ((_10336 || _10340) || _10343)
                    {
                        _14088 = abs(_10367);
                    }
                    else
                    {
                        _14088 = fast::max(0.0, _10367);
                    }
                    if (_14088 <= 0.0)
                    {
                        _15281 = _14120;
                        _15227 = _14066;
                        _15226 = _14065;
                        continue;
                    }
                    float _14137;
                    if (_317._m29[_14064]._m5 > 0.0)
                    {
                        float _10482 = mix(1.0, _1545.sample(_1545Smplr, (((_3069._m0.xy + (_317._m41.xy * (_317._m41.z - _3069._m0.z))) - _317._m40.xy) * _317._m40.zw), level(0.0)).x, _317._m29[_14064]._m5 * fast::clamp(fma(-(_3069._m0.z - _317._m41.z), _317._m41.w, 1.0), 0.0, 1.0));
                        if (_10482 <= 0.0)
                        {
                            _15281 = _14120;
                            _15227 = _14066;
                            _15226 = _14065;
                            continue;
                        }
                        _14137 = _10482;
                    }
                    else
                    {
                        _14137 = 1.0;
                    }
                    float3 _10403 = fast::normalize(_3069._m1);
                    float _14115;
                    do
                    {
                        if (_317._m29[_14064]._m3 == 0)
                        {
                            _14115 = 1.0;
                            break;
                        }
                        float2 _10534 = float2(1.0) / float2(int3(_1660.get_width(), _1660.get_height(), _1660.get_array_size()).xy);
                        bool _14107;
                        float _14116;
                        int _14091 = 0;
                        for (;;)
                        {
                            if (_14091 < _317._m29[_14064]._m3)
                            {
                                int _10617 = _14091 / 4;
                                int _10619 = spvSMod(_14091, 4);
                                float4 _10635 = _317._m29[_14064]._m7[_14091] * float4(_3069._m0 + (_10403 * _317._m29[_14064]._m2[_10617][_10619]), 1.0);
                                float _10639 = fma(_10635.x, 0.5, 0.5);
                                float _10643 = fma(-_10635.y, 0.5, 0.5);
                                float _10645 = _10635.z;
                                float3 _10646 = float3(_10639, _10643, _10645);
                                float _15379 = -_10534.x;
                                float _10663 = fma(_15379, 2.0, fast::min(fast::min(_10639, _10643), fast::min(1.0 - _10639, 1.0 - _10643)));
                                if (!(_10663 >= 0.0))
                                {
                                    _14091++;
                                    continue;
                                }
                                float _10711 = float(_317._m29[_14064]._m4 + _14091);
                                int _14092;
                                float _14093;
                                _14093 = 0.0;
                                _14092 = -1;
                                float _14114;
                                for (; _14092 <= 1; _14093 = _14114, _14092++)
                                {
                                    _14114 = _14093;
                                    for (int _14112 = -1; _14112 <= 1; )
                                    {
                                        float4 _10738 = float4(fma(float2(float(_14092), float(_14112)), _10534, _10646.xy), _10711, _10645);
                                        _14114 += spvDepthCast(_1660).sample_compare(_1660Smplr, _10738.xy, uint(rint(_10738.z)), _10645);
                                        _14112++;
                                        continue;
                                    }
                                }
                                float _10752 = _14093 * 0.111111111938953399658203125;
                                int _10683 = _14091 + 1;
                                bool _10689 = _317._m29[_14064]._m6 > 0.0;
                                float _14094;
                                if ((_10683 == _317._m29[_14064]._m3) && _10689)
                                {
                                    _14094 = mix(1.0, _10752, fast::clamp(_10663 / _317._m29[_14064]._m6, 0.0, 1.0));
                                }
                                else
                                {
                                    _14094 = _10752;
                                }
                                float _10559 = _10663 * 10.0;
                                bool _10561 = _10559 < 1.0;
                                bool _10568;
                                if (_10561)
                                {
                                    _10568 = _10683 < _317._m29[_14064]._m3;
                                }
                                else
                                {
                                    _10568 = _10561;
                                }
                                float _14104;
                                if (_10568)
                                {
                                    float4 _10777 = _317._m29[_14064]._m7[_10683] * float4(_3069._m0 + (_10403 * _317._m29[_14064]._m2[_10683 / 4][spvSMod(_10683, 4)]), 1.0);
                                    float _10781 = fma(_10777.x, 0.5, 0.5);
                                    float _10785 = fma(-_10777.y, 0.5, 0.5);
                                    float _10787 = _10777.z;
                                    float3 _10788 = float3(_10781, _10785, _10787);
                                    float _10805 = fma(_15379, 2.0, fast::min(fast::min(_10781, _10785), fast::min(1.0 - _10781, 1.0 - _10785)));
                                    float _14105;
                                    if (_10805 >= 0.0)
                                    {
                                        float _10853 = float(_317._m29[_14064]._m4 + _10683);
                                        int _14099;
                                        float _14100;
                                        _14100 = 0.0;
                                        _14099 = -1;
                                        float _14111;
                                        for (; _14099 <= 1; _14100 = _14111, _14099++)
                                        {
                                            _14111 = _14100;
                                            for (int _14109 = -1; _14109 <= 1; )
                                            {
                                                float4 _10880 = float4(fma(float2(float(_14099), float(_14109)), _10534, _10788.xy), _10853, _10787);
                                                _14111 += spvDepthCast(_1660).sample_compare(_1660Smplr, _10880.xy, uint(rint(_10880.z)), _10787);
                                                _14109++;
                                                continue;
                                            }
                                        }
                                        float _10894 = _14100 * 0.111111111938953399658203125;
                                        float _14101;
                                        if (((_14091 + 2) == _317._m29[_14064]._m3) && _10689)
                                        {
                                            _14101 = mix(1.0, _10894, fast::clamp(_10805 / _317._m29[_14064]._m6, 0.0, 1.0));
                                        }
                                        else
                                        {
                                            _14101 = _10894;
                                        }
                                        _14105 = mix(_14101, _14094, _10559);
                                    }
                                    else
                                    {
                                        float _14106;
                                        if (_10689)
                                        {
                                            _14106 = mix(1.0, _14094, _10559);
                                        }
                                        else
                                        {
                                            _14106 = _14094;
                                        }
                                        _14105 = _14106;
                                    }
                                    _14104 = _14105;
                                }
                                else
                                {
                                    _14104 = _14094;
                                }
                                _14116 = _14104;
                                _14107 = true;
                                break;
                            }
                            else
                            {
                                _14116 = _14120;
                                _14107 = false;
                                break;
                            }
                        }
                        if (_14107)
                        {
                            _14115 = _14116;
                            break;
                        }
                        _14115 = 1.0;
                        break;
                    } while(false);
                    float _10409 = _14137 * _14115;
                    if (_10409 <= 0.0)
                    {
                        _15281 = _14115;
                        _15227 = _14066;
                        _15226 = _14065;
                        continue;
                    }
                    float3 _10914 = (_317._m29[_14064]._m1.xyz * _317._m29[_14064]._m1.w) * _317._m13;
                    float3 _10927 = powr(fast::max(mix(float3(dot(_10914, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _10914, float3(_317._m14)), float3(0.0)), float3(2.2000000476837158203125));
                    _15281 = _14115;
                    _15227 = _14066 + ((_10927 * _14088) * _10409);
                    _15226 = _14065 + (((_10927 * _10409) * _13969.xyz) * powr(fast::max(0.0, dot(fast::normalize(_10363 + _3074), _13970)), _13969.w));
                }
                float4 _3345 = out.m_3063;
                float3 _10975 = powr(fast::max(fma(powr(fast::max(_3345.xyz, float3(0.0)), float3(2.2000000476837158203125)), mix(float3(1.0), (_14052 * fma(-in.m_3026, _317._m16, 1.0)) + _14066, float3(_991._m19)), _14065 * _991._m19), float3(0.0)), float3(0.4545454680919647216796875));
                out.m_3063.x = _10975.x;
                out.m_3063.y = _10975.y;
                out.m_3063.z = _10975.z;
            }
            if ((_991._m14 & 262144) == 262144)
            {
                float4 _3371 = out.m_3063;
                float3 _3373 = _3371.xyz + (_13848.xyz * _991._m20);
                out.m_3063.x = _3373.x;
                out.m_3063.y = _3373.y;
                out.m_3063.z = _3373.z;
            }
            float4 _3381 = out.m_3063;
            float _11066 = _317._m6.w * _317._m34;
            float3 _11141 = -(transpose(float3x3(_317._m2[0].xyz, _317._m2[1].xyz, _317._m2[2].xyz)) * _317._m2[3].xyz);
            float _11093 = _11141.z;
            float _11097 = fast::min(_11093, _3069._m0.z);
            float _11101 = fast::max(_11093, _3069._m0.z);
            float _11104 = _11101 - _11097;
            float _14070;
            if (_11104 > 1.0)
            {
                _14070 = fma(_317._m37, exp((-fast::max(fast::max(_11097, _317._m35) - _317._m35, 0.0)) / _317._m37) - exp((-fast::max(fast::max(_11101, _317._m35) - _317._m35, 0.0)) / _317._m37), fast::min(_11101, _317._m35) - fast::min(_11097, _317._m35)) / _11104;
            }
            else
            {
                _14070 = exp((-fast::max(fma(0.5, _11097 + _11101, -_317._m35), 0.0)) / _317._m37);
            }
            float _11079 = smoothstep(_317._m7.x, fast::max(_317._m7.y, _317._m7.x + 1.0), _3079 * mix(_14070, 1.0, _317._m36));
            float _14075;
            do
            {
                if (_317._m6.w <= 0.0)
                {
                    _14075 = 0.0;
                    break;
                }
                float _14071;
                do
                {
                    if (_317._m28.y <= 0.0)
                    {
                        _14071 = 0.0;
                        break;
                    }
                    _14071 = smoothstep(_317._m28.x, fast::max(_317._m28.y, _317._m28.x + 1.0), distance(_11141, _3069._m0));
                    break;
                } while(false);
                float _14074;
                do
                {
                    if (_317._m7.w <= 0.0)
                    {
                        _14074 = 0.0;
                        break;
                    }
                    float _14073;
                    _14073 = 0.0;
                    for (int _14072 = 0; _14072 < 16; )
                    {
                        float2 _11308 = mix(_11141.xy, _3069._m0.xy, float2((float(_14072) + 0.5) * 0.0625));
                        float2 _11319 = fast::min(_11308 - _317._m8.xy, _317._m8.zw - _11308);
                        _14073 += (1.0 - smoothstep(0.0, _317._m7.w, fast::min(_11319.x, _11319.y)));
                        _14072++;
                        continue;
                    }
                    _14074 = 1.0 - exp(-(((_14073 * 0.375) * distance(_11141.xy, _3069._m0.xy)) / _317._m7.w));
                    break;
                } while(false);
                _14075 = _317._m6.w * fast::max(_14071, _14074);
                break;
            } while(false);
            float _14082;
            if ((_991._m14 & 16777216) == 16777216)
            {
                _14082 = 1.0 - smoothstep(_991._m24, _991._m25, _3079);
            }
            else
            {
                _14082 = 1.0;
            }
            float4 _14087;
            if (_991._m26 < 0.0)
            {
                if (_14082 < 0.5)
                {
                    discard_fragment();
                }
                float3 _11017 = mix(_3381.xyz, _317._m6.xyz, float3(_11066 * _11079));
                float4 _13821 = _3381;
                _13821.x = _11017.x;
                _13821.y = _11017.y;
                _13821.z = _11017.z;
                float3 _11359 = fast::normalize(_3069._m0 - _11141);
                float4 _11393 = _890.sample(_890Smplr, float3(-_11359.x, _11359.yz));
                float _11416 = fast::max(dot(_11359, _317._m31.xyz), 0.0);
                float _11420 = 1.0 - abs(_11359.z);
                float _14084;
                do
                {
                    if (_317._m7.z <= 0.0)
                    {
                        _14084 = 0.0;
                        break;
                    }
                    float3 _11475 = fast::normalize(_11359);
                    float _11477 = _11475.z;
                    float _14083;
                    if (_11477 > 0.0)
                    {
                        _14083 = fast::clamp(fma(_317._m37, exp((-fast::max(fast::max(_11093, _317._m35) - _317._m35, 0.0)) / _317._m37), fast::max(_317._m35 - _11093, 0.0)) / (_11477 * _317._m7.y), 0.0, 1.0);
                    }
                    else
                    {
                        _14083 = 1.0;
                    }
                    _14084 = (_11066 * (1.0 - smoothstep(0.0, _317._m7.z, _11477))) * mix(_14083, 1.0, _317._m36);
                    break;
                } while(false);
                float3 _11030 = mix(_13821.xyz, mix(fma(_11393.xyz, _317._m30.xyz, _317._m33.xyz * fma((((_11416 * _11416) * _11416) * _11416) * _11420, _11420, 0.5 * powr(_11416, 64.0))), _317._m6.xyz, float3(fast::max(_14084, _317._m6.w * _317._m30.w))), float3(_14075));
                float4 _13834 = _13821;
                _13834.x = _11030.x;
                _13834.y = _11030.y;
                _13834.z = _11030.z;
                _14087 = _13834;
            }
            else
            {
                _14087 = mix(float4(_991._m26, _991._m26, _991._m26, _991._m27), _3381, float4((fma(-_11066, _11079, 1.0) * (1.0 - _14075)) * _14082));
            }
            out.m_3063 = _14087;
        }
        if (_317._m26 == 1)
        {
            float3 _14733;
            do
            {
                int3 _11604 = clamp(int3(floor(fma(_3069._m0 - _317._m5._m0.xyz, float3(0.03125), float3(0.001000000047497451305389404296875)))), int3(0), int3(_317._m5._m3.xyz) - int3(1));
                int _11631 = (((((_11604.z * int(_317._m5._m3.y)) + _11604.y) * int(_317._m5._m3.x)) + _11604.x) * 2) + 1;
                if (_1278._m0[_11631] < 3)
                {
                    _14733 = float3(0.0, 0.20000000298023223876953125, 1.0);
                    break;
                }
                else
                {
                    if (_1278._m0[_11631] < 6)
                    {
                        _14733 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                        break;
                    }
                    else
                    {
                        if (_1278._m0[_11631] < 9)
                        {
                            _14733 = float3(1.0, 0.60000002384185791015625, 0.0);
                            break;
                        }
                    }
                }
                _14733 = float3(1.0, 0.100000001490116119384765625, 0.0);
                break;
            } while(false);
            out.m_3063.x = _14733.x;
            out.m_3063.y = _14733.y;
            out.m_3063.z = _14733.z;
        }
        break;
    } while(false);
    return out;
}


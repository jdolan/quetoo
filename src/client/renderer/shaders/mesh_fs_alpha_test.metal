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

constant float _13879 = {};
constant float3 _13887 = {};
constant float4 _13909 = {};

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
            float3 _3506 = float3(_3070._m6, 0.0);
            float4 _3507 = _967.sample(_967Smplr, _3506.xy, uint(rint(_3506.z)));
            if ((_991._m7 & 1024) == 1024)
            {
                if (_3507.w < _991._m8)
                {
                    discard_fragment();
                }
            }
            float4 _14586;
            do
            {
                if (int3(_967.get_width(), _967.get_height(), _967.get_array_size()).z < 4)
                {
                    _14586 = float4(0.0);
                    break;
                }
                float3 _3524 = float3(_3070._m6, 3.0);
                _14586 = _967.sample(_967Smplr, _3524.xy, uint(rint(_3524.z)));
                break;
            } while(false);
            float3 _3125 = _3507.xyz * (1.0 - _14586.w);
            _3507.x = _3125.x;
            _3507.y = _3125.y;
            _3507.z = _3125.z;
            float3 _3144 = _3507.xyz + ((_991._m28[0] * _14586.x).xyz * _14586.w);
            float4 _13319 = _3507;
            _13319.x = _3144.x;
            _13319.y = _3144.y;
            _13319.z = _3144.z;
            float3 _3163 = _13319.xyz + ((_991._m28[1] * _14586.y).xyz * _14586.w);
            float4 _13327 = _13319;
            _13327.x = _3163.x;
            _13327.y = _3163.y;
            _13327.z = _3163.z;
            float3 _3182 = _13327.xyz + ((_991._m28[2] * _14586.z).xyz * _14586.w);
            float4 _13335 = _13327;
            _13335.x = _3182.x;
            _13335.y = _3182.y;
            _13335.z = _3182.z;
            float4 _14591;
            if (_317._m26 == 2)
            {
                float3 _14589;
                do
                {
                    int3 _3587 = clamp(int3(floor(fma(_3070._m0 - _317._m5._m0.xyz, float3(0.03125), float3(0.001000000047497451305389404296875)))), int3(0), int3(_317._m5._m3.xyz) - int3(1));
                    int _3614 = (((((_3587.z * int(_317._m5._m3.y)) + _3587.y) * int(_317._m5._m3.x)) + _3587.x) * 2) + 1;
                    if (_1278._m0[_3614] < 3)
                    {
                        _14589 = float3(0.0, 0.20000000298023223876953125, 1.0);
                        break;
                    }
                    else
                    {
                        if (_1278._m0[_3614] < 6)
                        {
                            _14589 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                            break;
                        }
                        else
                        {
                            if (_1278._m0[_3614] < 9)
                            {
                                _14589 = float3(1.0, 0.60000002384185791015625, 0.0);
                                break;
                            }
                        }
                    }
                    _14589 = float3(1.0, 0.100000001490116119384765625, 0.0);
                    break;
                } while(false);
                float3 _3536 = _14589 * (0.5 + dot(_13335.xyz, float3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625)));
                float4 _13344 = _13335;
                _13344.x = _3536.x;
                _13344.y = _3536.y;
                _13344.z = _3536.z;
                _14591 = _13344;
            }
            else
            {
                _14591 = _13335;
            }
            out.m_3064 = _14591 * _3070._m8;
            float _3650 = fast::clamp((_3080 - _317._m17) * 0.0078125, 0.0, 1.0);
            bool _3655 = _3650 < 1.0;
            float4 _14662;
            float3 _14663;
            if ((_317._m27 > 0) || _3655)
            {
                float4 _14656;
                float3 _14657;
                if ((_991._m14 & 131072) == 131072)
                {
                    _14657 = fast::normalize(_3070._m3);
                    _14656 = float4(_14591.xyz, powr(1.0 + _991._m11, 4.0));
                }
                else
                {
                    float3 _3787 = float3(_3070._m6, 1.0);
                    float3 _3798 = float3(_991._m9, _991._m9, 1.0);
                    float3 _3822 = float3(_3070._m6, 2.0);
                    float4 _3823 = _967.sample(_967Smplr, _3822.xy, uint(rint(_3822.z)));
                    float2 _3855;
                    _3855.x = _967.calculate_clamped_lod(_967Smplr, _3070._m6);
                    _3855.y = _967.calculate_unclamped_lod(_967Smplr, _3070._m6);
                    float _3877 = powr(fma(_991._m11, _3823.w, 1.0), 4.0);
                    _14657 = fast::normalize(float3x3(_3070._m4, _3070._m5, _3070._m3) * (((_967.sample(_967Smplr, _3787.xy, uint(rint(_3787.z))).xyz * 2.0) - float3(1.0)) * _3798));
                    _14656 = float4(_3823.xyz * _991._m10, _3877 * fast::min(1.0 / fma(_3877, (1.0 / fast::clamp(length(((_967.sample(_967Smplr, _3787.xy, uint(rint(_3787.z)), level(0.0)).xyz * 2.0) - float3(1.0)) * _3798), 0.0, 1.0)) - 1.0, 1.0), 1.0 / fma(_3877, (1.0 / fast::clamp(length(((_967.sample(_967Smplr, _3787.xy, uint(rint(_3787.z)), level(fast::max(1.0, _3855.x))).xyz * 2.0) - float3(1.0)) * _3798), 0.0, 1.0)) - 1.0, 1.0)));
                }
                float3 _3929 = powr(fast::max(_14656.xyz, float3(0.0)), float3(2.2000000476837158203125));
                float4 _13359 = _14656;
                _13359.x = _3929.x;
                _13359.y = _3929.y;
                _13359.z = _3929.z;
                _14663 = _14657;
                _14662 = _13359;
            }
            else
            {
                _14663 = _13887;
                _14662 = _13909;
            }
            float3 _14743;
            float3 _14744;
            float3 _14745;
            if (_3655)
            {
                float _3937 = fract(sin(dot(_3070._m0, float3(12.98980045318603515625, 78.233001708984375, 45.16400146484375))) * 43758.546875) * 6.28318500518798828125;
                float _3670 = sin(_3937);
                float _3672 = cos(_3937);
                float3 _4052 = fast::normalize(_3070._m1);
                float _4074 = fma(0.5, _4052.z, 0.5);
                float4 _4111 = _1367.sample(_1367Smplr, _3070._m7);
                float _4083 = fast::max(0.25, _4111.y) * fma(-_4111.x, _317._m16, 1.0);
                float3 _14674;
                _14674 = float3(0.0);
                for (int _14673 = 0; _14673 < _317._m27; )
                {
                    float3 _4171 = (_317._m29[_14673]._m1.xyz * _317._m29[_14673]._m1.w) * _317._m13;
                    _14674 += (powr(fast::max(mix(float3(dot(_4171, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _4171, float3(_317._m14)), float3(0.0)), float3(2.2000000476837158203125)) * fast::max(_317._m29[_14673]._m0.z, 0.0));
                    _14673++;
                    continue;
                }
                float3 _4106 = (powr(fast::max((powr(float3(2.0) + _890.sample(_890Smplr, _4052, level(6.0)).xyz, float3(2.0)) * float3(_317._m12)) * _4083, float3(0.0)), float3(2.2000000476837158203125)) * mix(0.5, 1.0, _4074)) + (((_14674 * float3(0.1500000059604644775390625, 0.1599999964237213134765625, 0.0900000035762786865234375)) * powr(fast::max(float3(_4083), float3(0.0)), float3(2.2000000476837158203125))) * (1.0 - _4074));
                float3 _14686;
                float3 _14689;
                if (_317._m23 == 0)
                {
                    int3 _4212 = clamp(int3(floor(fma(_3070._m0 - _317._m5._m0.xyz, float3(0.03125), float3(0.001000000047497451305389404296875)))), int3(0), int3(_317._m5._m3.xyz) - int3(1));
                    int _4233 = ((((_4212.z * int(_317._m5._m3.y)) + _4212.y) * int(_317._m5._m3.x)) + _4212.x) * 2;
                    int _4239 = _4233 + 1;
                    float3 _14687;
                    float3 _14690;
                    _14690 = float3(0.0);
                    _14687 = float3(0.0);
                    float3 _15219;
                    float3 _15220;
                    for (int _14675 = 0; _14675 < _1278._m0[_4239]; _14690 = _15220, _14687 = _15219, _14675++)
                    {
                        int _3982 = _1278._m0[_4233] + _14675;
                        do
                        {
                            float3 _4276 = _2666._m1[_1295._m0[_3982]]._m0.xyz - _3070._m0;
                            float _4285 = fast::clamp(1.0 - (length(_4276) / _2666._m1[_1295._m0[_3982]]._m0.w), 0.0, 1.0);
                            if (_4285 <= 0.0)
                            {
                                _15220 = _14690;
                                _15219 = _14687;
                                break;
                            }
                            float3 _4299 = fast::normalize(_317._m2 * float4(_4276, 0.0)).xyz;
                            float _4314 = dot(_4299, _14663);
                            float _15067;
                            if ((((_991._m7 & 112) != int(0u)) || ((_991._m7 & 8) != int(0u))) || (_991._m14 != 0))
                            {
                                _15067 = abs(_4314);
                            }
                            else
                            {
                                _15067 = fast::max(0.0, _4314);
                            }
                            if ((_4285 * _15067) <= 0.0)
                            {
                                _15220 = _14690;
                                _15219 = _14687;
                                break;
                            }
                            float3 _4386 = (_2666._m1[_1295._m0[_3982]]._m1.xyz * _2666._m1[_1295._m0[_3982]]._m1.w) * _317._m13;
                            float3 _4399 = powr(fast::max(mix(float3(dot(_4386, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _4386, float3(_317._m14)) * _4285, float3(0.0)), float3(2.2000000476837158203125));
                            float _15125;
                            do
                            {
                                if (_2666._m1[_1295._m0[_3982]]._m2.x < 0.0)
                                {
                                    _15125 = 1.0;
                                    break;
                                }
                                float2 _4462 = float2(int2(_2014.get_width(), _2014.get_height()));
                                float2 _4469 = _2666._m1[_1295._m0[_3982]]._m2 / _4462;
                                float3 _4479 = _3070._m0 - _2666._m1[_1295._m0[_3982]]._m0.xyz;
                                float _4491 = ((_2666._m1[_1295._m0[_3982]]._m0.w * 3.0) * (length(_4479) / _2666._m1[_1295._m0[_3982]]._m0.w)) * 0.004999999888241291046142578125;
                                float3 _4513 = (_3070._m0 + ((_3070._m1 * _4491) * (1.0 - fast::max(dot(_3070._m1, fast::normalize(-_4479)), 0.0)))) - _2666._m1[_1295._m0[_3982]]._m0.xyz;
                                float _4519 = length(_4513) / _2666._m1[_1295._m0[_3982]]._m0.w;
                                float3 _4650 = abs(_4513);
                                float _4652 = _4650.x;
                                float _4654 = _4650.y;
                                bool _4655 = _4652 >= _4654;
                                bool _4663;
                                if (_4655)
                                {
                                    _4663 = _4652 >= _4650.z;
                                }
                                else
                                {
                                    _4663 = _4655;
                                }
                                int _15070;
                                if (_4663)
                                {
                                    _15070 = (_4513.x > 0.0) ? 0 : 1;
                                }
                                else
                                {
                                    bool _4689 = _4654 >= _4652;
                                    bool _4697;
                                    if (_4689)
                                    {
                                        _4697 = _4654 >= _4650.z;
                                    }
                                    else
                                    {
                                        _4697 = _4689;
                                    }
                                    int _15072;
                                    if (_4697)
                                    {
                                        _15072 = (_4513.y > 0.0) ? 2 : 3;
                                    }
                                    else
                                    {
                                        _15072 = (_4513.z > 0.0) ? 4 : 5;
                                    }
                                    _15070 = _15072;
                                }
                                float3 _15075;
                                float3 _15080;
                                if (_15070 == 0)
                                {
                                    _15080 = float3(0.0, -1.0, 0.0);
                                    _15075 = float3(0.0, 0.0, -1.0);
                                }
                                else
                                {
                                    float3 _15076;
                                    float3 _15081;
                                    if (_15070 == 1)
                                    {
                                        _15081 = float3(0.0, -1.0, 0.0);
                                        _15076 = float3(0.0, 0.0, 1.0);
                                    }
                                    else
                                    {
                                        float3 _15077;
                                        float3 _15082;
                                        if (_15070 == 2)
                                        {
                                            _15082 = float3(0.0, 0.0, 1.0);
                                            _15077 = float3(1.0, 0.0, 0.0);
                                        }
                                        else
                                        {
                                            bool _4761 = _15070 == 3;
                                            float3 _15078;
                                            if (_4761)
                                            {
                                                _15078 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                _15078 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_15070 == 4));
                                            }
                                            _15082 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_4761));
                                            _15077 = _15078;
                                        }
                                        _15081 = _15082;
                                        _15076 = _15077;
                                    }
                                    _15080 = _15081;
                                    _15075 = _15076;
                                }
                                float2 _4531 = float2(0.5) / _4462;
                                float2 _4534 = _4469 + _4531;
                                float2 _4540 = (_4469 + float2(0.03125)) - _4531;
                                float _4547 = _4285 * fast::clamp(fma(-_3080, 0.00048828125, 1.0), 0.0, 1.0);
                                int _15085;
                                if (_4547 > 0.300000011920928955078125)
                                {
                                    _15085 = 1;
                                }
                                else
                                {
                                    _15085 = (_4547 > 0.100000001490116119384765625) ? 2 : 4;
                                }
                                int _4560 = max(1, (_317._m18 / _15085));
                                float _15087;
                                _15087 = 0.0;
                                float _4634;
                                for (int _15086 = 0; _15086 < _4560; _15087 = _4634, _15086++)
                                {
                                    float3 _4606 = _4513 + (((_15075 * fma(_3672, _2281[_15086].x, -(_3670 * _2281[_15086].y))) - (_15080 * fma(_3670, _2281[_15086].x, _3672 * _2281[_15086].y))) * _4491);
                                    float3 _4778 = abs(_4606);
                                    float _4780 = _4778.x;
                                    float _4782 = _4778.y;
                                    bool _4783 = _4780 >= _4782;
                                    bool _4791;
                                    if (_4783)
                                    {
                                        _4791 = _4780 >= _4778.z;
                                    }
                                    else
                                    {
                                        _4791 = _4783;
                                    }
                                    float _15088;
                                    float _15093;
                                    float _15098;
                                    int _15103;
                                    if (_4791)
                                    {
                                        bool _4797 = _4606.x > 0.0;
                                        float _15089;
                                        if (_4797)
                                        {
                                            _15089 = -_4606.z;
                                        }
                                        else
                                        {
                                            _15089 = _4606.z;
                                        }
                                        _15103 = _4797 ? 0 : 1;
                                        _15098 = _4780;
                                        _15093 = -_4606.y;
                                        _15088 = _15089;
                                    }
                                    else
                                    {
                                        bool _4817 = _4782 >= _4780;
                                        bool _4825;
                                        if (_4817)
                                        {
                                            _4825 = _4782 >= _4778.z;
                                        }
                                        else
                                        {
                                            _4825 = _4817;
                                        }
                                        float _15090;
                                        float _15095;
                                        float _15100;
                                        int _15105;
                                        if (_4825)
                                        {
                                            bool _4831 = _4606.y > 0.0;
                                            float _15096;
                                            if (_4831)
                                            {
                                                _15096 = _4606.z;
                                            }
                                            else
                                            {
                                                _15096 = -_4606.z;
                                            }
                                            _15105 = _4831 ? 2 : 3;
                                            _15100 = _4782;
                                            _15095 = _15096;
                                            _15090 = _4606.x;
                                        }
                                        else
                                        {
                                            bool _4849 = _4606.z > 0.0;
                                            float _15092;
                                            if (_4849)
                                            {
                                                _15092 = _4606.x;
                                            }
                                            else
                                            {
                                                _15092 = -_4606.x;
                                            }
                                            _15105 = _4849 ? 4 : 5;
                                            _15100 = _4778.z;
                                            _15095 = -_4606.y;
                                            _15090 = _15092;
                                        }
                                        _15103 = _15105;
                                        _15098 = _15100;
                                        _15093 = _15095;
                                        _15088 = _15090;
                                    }
                                    float2 _4874 = (float2(_15088, _15093) / float2(2.0 * _15098)) + float2(0.5);
                                    _4874.y = 1.0 - _4874.y;
                                    float3 _4630 = float3(fast::clamp(fma(_4874, float2(0.03125), _4469), _4534, _4540), _4519);
                                    float _15108;
                                    do
                                    {
                                        if (_15103 == 0)
                                        {
                                            _15108 = spvDepthCast(_2014).sample_compare(_2014Smplr, _4630.xy, _4519);
                                            break;
                                        }
                                        else
                                        {
                                            if (_15103 == 1)
                                            {
                                                _15108 = spvDepthCast(_2025).sample_compare(_2025Smplr, _4630.xy, _4519);
                                                break;
                                            }
                                            else
                                            {
                                                if (_15103 == 2)
                                                {
                                                    _15108 = spvDepthCast(_2036).sample_compare(_2036Smplr, _4630.xy, _4519);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_15103 == 3)
                                                    {
                                                        _15108 = spvDepthCast(_2047).sample_compare(_2047Smplr, _4630.xy, _4519);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_15103 == 4)
                                                        {
                                                            _15108 = spvDepthCast(_2058).sample_compare(_2058Smplr, _4630.xy, _4519);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            _15108 = spvDepthCast(_2065).sample_compare(_2065Smplr, _4630.xy, _4519);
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
                                    _4634 = _15087 + _15108;
                                }
                                _15125 = _15087 / float(_4560);
                                break;
                            } while(false);
                            if (_15125 <= 0.0)
                            {
                                _15220 = _14690;
                                _15219 = _14687;
                                break;
                            }
                            _15220 = _14690 + ((_4399 * _15067) * _15125);
                            _15219 = _14687 + (((_4399 * _15125) * _14662.xyz) * powr(fast::max(0.0, dot(fast::normalize(_4299 + _3075), _14663)), _14662.w));
                            break;
                        } while(false);
                    }
                    _14689 = _14690;
                    _14686 = _14687;
                }
                else
                {
                    _14689 = float3(0.0);
                    _14686 = float3(0.0);
                }
                float3 _14685;
                float3 _14688;
                _14688 = _14689;
                _14685 = _14686;
                spvUnsafeArray<uint4, 4> _3950;
                float3 _15321;
                float3 _15322;
                for (int _14676 = 0; _14676 < _2696._m0; _14688 = _15322, _14685 = _15321, _14676++)
                {
                    _3950[0] = _2703._m0[0];
                    _3950[1] = _2703._m0[1];
                    _3950[2] = _2703._m0[2];
                    _3950[3] = _2703._m0[3];
                    if ((_3950[_14676 >> 7][(_14676 >> 5) & 3] & (1u << uint(_14676 & 31))) != 0u)
                    {
                        float3 _15039;
                        float3 _15040;
                        do
                        {
                            float3 _5000 = _2696._m1[_14676]._m0.xyz - _3070._m0;
                            float _5009 = fast::clamp(1.0 - (length(_5000) / _2696._m1[_14676]._m0.w), 0.0, 1.0);
                            if (_5009 <= 0.0)
                            {
                                _15040 = _14688;
                                _15039 = _14685;
                                break;
                            }
                            float3 _5023 = fast::normalize(_317._m2 * float4(_5000, 0.0)).xyz;
                            float _5038 = dot(_5023, _14663);
                            float _14887;
                            if ((((_991._m7 & 112) != int(0u)) || ((_991._m7 & 8) != int(0u))) || (_991._m14 != 0))
                            {
                                _14887 = abs(_5038);
                            }
                            else
                            {
                                _14887 = fast::max(0.0, _5038);
                            }
                            if ((_5009 * _14887) <= 0.0)
                            {
                                _15040 = _14688;
                                _15039 = _14685;
                                break;
                            }
                            float3 _5110 = (_2696._m1[_14676]._m1.xyz * _2696._m1[_14676]._m1.w) * _317._m13;
                            float3 _5123 = powr(fast::max(mix(float3(dot(_5110, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _5110, float3(_317._m14)) * _5009, float3(0.0)), float3(2.2000000476837158203125));
                            float _14945;
                            do
                            {
                                if (_2696._m1[_14676]._m2.x < 0.0)
                                {
                                    _14945 = 1.0;
                                    break;
                                }
                                float2 _5186 = float2(int2(_2014.get_width(), _2014.get_height()));
                                float2 _5193 = _2696._m1[_14676]._m2 / _5186;
                                float3 _5203 = _3070._m0 - _2696._m1[_14676]._m0.xyz;
                                float _5215 = ((_2696._m1[_14676]._m0.w * 3.0) * (length(_5203) / _2696._m1[_14676]._m0.w)) * 0.004999999888241291046142578125;
                                float3 _5237 = (_3070._m0 + ((_3070._m1 * _5215) * (1.0 - fast::max(dot(_3070._m1, fast::normalize(-_5203)), 0.0)))) - _2696._m1[_14676]._m0.xyz;
                                float _5243 = length(_5237) / _2696._m1[_14676]._m0.w;
                                float3 _5374 = abs(_5237);
                                float _5376 = _5374.x;
                                float _5378 = _5374.y;
                                bool _5379 = _5376 >= _5378;
                                bool _5387;
                                if (_5379)
                                {
                                    _5387 = _5376 >= _5374.z;
                                }
                                else
                                {
                                    _5387 = _5379;
                                }
                                int _14890;
                                if (_5387)
                                {
                                    _14890 = (_5237.x > 0.0) ? 0 : 1;
                                }
                                else
                                {
                                    bool _5413 = _5378 >= _5376;
                                    bool _5421;
                                    if (_5413)
                                    {
                                        _5421 = _5378 >= _5374.z;
                                    }
                                    else
                                    {
                                        _5421 = _5413;
                                    }
                                    int _14892;
                                    if (_5421)
                                    {
                                        _14892 = (_5237.y > 0.0) ? 2 : 3;
                                    }
                                    else
                                    {
                                        _14892 = (_5237.z > 0.0) ? 4 : 5;
                                    }
                                    _14890 = _14892;
                                }
                                float3 _14895;
                                float3 _14900;
                                if (_14890 == 0)
                                {
                                    _14900 = float3(0.0, -1.0, 0.0);
                                    _14895 = float3(0.0, 0.0, -1.0);
                                }
                                else
                                {
                                    float3 _14896;
                                    float3 _14901;
                                    if (_14890 == 1)
                                    {
                                        _14901 = float3(0.0, -1.0, 0.0);
                                        _14896 = float3(0.0, 0.0, 1.0);
                                    }
                                    else
                                    {
                                        float3 _14897;
                                        float3 _14902;
                                        if (_14890 == 2)
                                        {
                                            _14902 = float3(0.0, 0.0, 1.0);
                                            _14897 = float3(1.0, 0.0, 0.0);
                                        }
                                        else
                                        {
                                            bool _5485 = _14890 == 3;
                                            float3 _14898;
                                            if (_5485)
                                            {
                                                _14898 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                _14898 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_14890 == 4));
                                            }
                                            _14902 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_5485));
                                            _14897 = _14898;
                                        }
                                        _14901 = _14902;
                                        _14896 = _14897;
                                    }
                                    _14900 = _14901;
                                    _14895 = _14896;
                                }
                                float2 _5255 = float2(0.5) / _5186;
                                float2 _5258 = _5193 + _5255;
                                float2 _5264 = (_5193 + float2(0.03125)) - _5255;
                                float _5271 = _5009 * fast::clamp(fma(-_3080, 0.00048828125, 1.0), 0.0, 1.0);
                                int _14905;
                                if (_5271 > 0.300000011920928955078125)
                                {
                                    _14905 = 1;
                                }
                                else
                                {
                                    _14905 = (_5271 > 0.100000001490116119384765625) ? 2 : 4;
                                }
                                int _5284 = max(1, (_317._m18 / _14905));
                                float _14907;
                                _14907 = 0.0;
                                float _5358;
                                for (int _14906 = 0; _14906 < _5284; _14907 = _5358, _14906++)
                                {
                                    float3 _5330 = _5237 + (((_14895 * fma(_3672, _2281[_14906].x, -(_3670 * _2281[_14906].y))) - (_14900 * fma(_3670, _2281[_14906].x, _3672 * _2281[_14906].y))) * _5215);
                                    float3 _5502 = abs(_5330);
                                    float _5504 = _5502.x;
                                    float _5506 = _5502.y;
                                    bool _5507 = _5504 >= _5506;
                                    bool _5515;
                                    if (_5507)
                                    {
                                        _5515 = _5504 >= _5502.z;
                                    }
                                    else
                                    {
                                        _5515 = _5507;
                                    }
                                    float _14908;
                                    float _14913;
                                    float _14918;
                                    int _14923;
                                    if (_5515)
                                    {
                                        bool _5521 = _5330.x > 0.0;
                                        float _14909;
                                        if (_5521)
                                        {
                                            _14909 = -_5330.z;
                                        }
                                        else
                                        {
                                            _14909 = _5330.z;
                                        }
                                        _14923 = _5521 ? 0 : 1;
                                        _14918 = _5504;
                                        _14913 = -_5330.y;
                                        _14908 = _14909;
                                    }
                                    else
                                    {
                                        bool _5541 = _5506 >= _5504;
                                        bool _5549;
                                        if (_5541)
                                        {
                                            _5549 = _5506 >= _5502.z;
                                        }
                                        else
                                        {
                                            _5549 = _5541;
                                        }
                                        float _14910;
                                        float _14915;
                                        float _14920;
                                        int _14925;
                                        if (_5549)
                                        {
                                            bool _5555 = _5330.y > 0.0;
                                            float _14916;
                                            if (_5555)
                                            {
                                                _14916 = _5330.z;
                                            }
                                            else
                                            {
                                                _14916 = -_5330.z;
                                            }
                                            _14925 = _5555 ? 2 : 3;
                                            _14920 = _5506;
                                            _14915 = _14916;
                                            _14910 = _5330.x;
                                        }
                                        else
                                        {
                                            bool _5573 = _5330.z > 0.0;
                                            float _14912;
                                            if (_5573)
                                            {
                                                _14912 = _5330.x;
                                            }
                                            else
                                            {
                                                _14912 = -_5330.x;
                                            }
                                            _14925 = _5573 ? 4 : 5;
                                            _14920 = _5502.z;
                                            _14915 = -_5330.y;
                                            _14910 = _14912;
                                        }
                                        _14923 = _14925;
                                        _14918 = _14920;
                                        _14913 = _14915;
                                        _14908 = _14910;
                                    }
                                    float2 _5598 = (float2(_14908, _14913) / float2(2.0 * _14918)) + float2(0.5);
                                    _5598.y = 1.0 - _5598.y;
                                    float3 _5354 = float3(fast::clamp(fma(_5598, float2(0.03125), _5193), _5258, _5264), _5243);
                                    float _14928;
                                    do
                                    {
                                        if (_14923 == 0)
                                        {
                                            _14928 = spvDepthCast(_2014).sample_compare(_2014Smplr, _5354.xy, _5243);
                                            break;
                                        }
                                        else
                                        {
                                            if (_14923 == 1)
                                            {
                                                _14928 = spvDepthCast(_2025).sample_compare(_2025Smplr, _5354.xy, _5243);
                                                break;
                                            }
                                            else
                                            {
                                                if (_14923 == 2)
                                                {
                                                    _14928 = spvDepthCast(_2036).sample_compare(_2036Smplr, _5354.xy, _5243);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_14923 == 3)
                                                    {
                                                        _14928 = spvDepthCast(_2047).sample_compare(_2047Smplr, _5354.xy, _5243);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_14923 == 4)
                                                        {
                                                            _14928 = spvDepthCast(_2058).sample_compare(_2058Smplr, _5354.xy, _5243);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            _14928 = spvDepthCast(_2065).sample_compare(_2065Smplr, _5354.xy, _5243);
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
                                    _5358 = _14907 + _14928;
                                }
                                _14945 = _14907 / float(_5284);
                                break;
                            } while(false);
                            if (_14945 <= 0.0)
                            {
                                _15040 = _14688;
                                _15039 = _14685;
                                break;
                            }
                            _15040 = _14688 + ((_5123 * _14887) * _14945);
                            _15039 = _14685 + (((_5123 * _14945) * _14662.xyz) * powr(fast::max(0.0, dot(fast::normalize(_5023 + _3075), _14663)), _14662.w));
                            break;
                        } while(false);
                        _15322 = _15040;
                        _15321 = _15039;
                    }
                    else
                    {
                        _15322 = _14688;
                        _15321 = _14685;
                    }
                }
                float3 _14739;
                do
                {
                    float4 _5774 = _1352.sample(_1352Smplr, _3070._m7);
                    float3 _5782 = ((_5774.xyz * 2.0) - float3(1.0)) * _317._m15;
                    float _5700 = length(_5782);
                    if (_5700 == 0.0)
                    {
                        _14739 = _14688;
                        break;
                    }
                    float _5726 = _5700 * ((dot(_3070._m3, fast::normalize(float3x3(_317._m2[0].xyz, _317._m2[1].xyz, _317._m2[2].xyz) * _5782)) < (-0.25)) ? 0.25 : 1.0);
                    if (_5726 == 0.0)
                    {
                        _14739 = _14688;
                        break;
                    }
                    float3 _5742 = (_3070._m0 * 0.0500000007450580596923828125) + float3(float(_317._m11) * 0.0005000000237487256526947021484375);
                    float3 _5797 = floor(_5742);
                    float3 _5800 = _5742 - _5797;
                    float3 _5808 = (_5800 * _5800) * (float3(3.0) - (_5800 * 2.0));
                    float3 _5882 = fract(_5797 * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _5891 = _5882 + float3(dot(_5882, _5882.yxz + float3(19.1900005340576171875)));
                    float _5893 = _5891.x;
                    float _5895 = _5891.y;
                    float _5898 = _5891.z;
                    float3 _5925 = fract((_5797 + float3(1.0, 0.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _5934 = _5925 + float3(dot(_5925, _5925.yxz + float3(19.1900005340576171875)));
                    float _5936 = _5934.x;
                    float _5938 = _5934.y;
                    float _5941 = _5934.z;
                    float _5822 = _5808.x;
                    float3 _5968 = fract((_5797 + float3(0.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _5977 = _5968 + float3(dot(_5968, _5968.yxz + float3(19.1900005340576171875)));
                    float _5979 = _5977.x;
                    float _5981 = _5977.y;
                    float _5984 = _5977.z;
                    float3 _6011 = fract((_5797 + float3(1.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6020 = _6011 + float3(dot(_6011, _6011.yxz + float3(19.1900005340576171875)));
                    float _6022 = _6020.x;
                    float _6024 = _6020.y;
                    float _6027 = _6020.z;
                    float _5840 = _5808.z;
                    float3 _6054 = fract((_5797 + float3(0.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6063 = _6054 + float3(dot(_6054, _6054.yxz + float3(19.1900005340576171875)));
                    float _6065 = _6063.x;
                    float _6067 = _6063.y;
                    float _6070 = _6063.z;
                    float3 _6097 = fract((_5797 + float3(1.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6106 = _6097 + float3(dot(_6097, _6097.yxz + float3(19.1900005340576171875)));
                    float _6108 = _6106.x;
                    float _6110 = _6106.y;
                    float _6113 = _6106.z;
                    float3 _6140 = fract((_5797 + float3(0.0, 1.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6149 = _6140 + float3(dot(_6140, _6140.yxz + float3(19.1900005340576171875)));
                    float _6151 = _6149.x;
                    float _6153 = _6149.y;
                    float _6156 = _6149.z;
                    float3 _6183 = fract((_5797 + float3(1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6192 = _6183 + float3(dot(_6183, _6183.yxz + float3(19.1900005340576171875)));
                    float _6194 = _6192.x;
                    float _6196 = _6192.y;
                    float _6199 = _6192.z;
                    float _5877 = mix(mix(mix(dot(_5800, float3(-1.0) + (fract(float3((_5893 + _5895) * _5898, (_5893 + _5898) * _5895, (_5895 + _5898) * _5893)) * 2.0)), dot(_5800 - float3(1.0, 0.0, 0.0), float3(-1.0) + (fract(float3((_5936 + _5938) * _5941, (_5936 + _5941) * _5938, (_5938 + _5941) * _5936)) * 2.0)), _5822), mix(dot(_5800 - float3(0.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_5979 + _5981) * _5984, (_5979 + _5984) * _5981, (_5981 + _5984) * _5979)) * 2.0)), dot(_5800 - float3(1.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_6022 + _6024) * _6027, (_6022 + _6027) * _6024, (_6024 + _6027) * _6022)) * 2.0)), _5822), _5840), mix(mix(dot(_5800 - float3(0.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_6065 + _6067) * _6070, (_6065 + _6070) * _6067, (_6067 + _6070) * _6065)) * 2.0)), dot(_5800 - float3(1.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_6108 + _6110) * _6113, (_6108 + _6113) * _6110, (_6110 + _6113) * _6108)) * 2.0)), _5822), mix(dot(_5800 - float3(0.0, 1.0, 1.0), float3(-1.0) + (fract(float3((_6151 + _6153) * _6156, (_6151 + _6156) * _6153, (_6153 + _6156) * _6151)) * 2.0)), dot(_5800 - float3(1.0), float3(-1.0) + (fract(float3((_6194 + _6196) * _6199, (_6194 + _6199) * _6196, (_6196 + _6199) * _6194)) * 2.0)), _5822), _5840), _5808.y);
                    _14739 = _14688 + fast::max(float3(0.0), ((_4106 + _14688) * _5726) * fast::clamp(powr(1.019999980926513671875 - abs(_5877), 5.0), 0.0, 1.0));
                    break;
                } while(false);
                float3 _3684 = float3(_3650);
                _14745 = mix(_4106, _3070._m9, _3684);
                _14744 = mix(_14739, _3070._m10, _3684);
                _14743 = _14685 * (1.0 - _3650);
            }
            else
            {
                _14745 = _3070._m9;
                _14744 = _3070._m10;
                _14743 = float3(0.0);
            }
            bool _6244 = (_991._m7 & 112) != int(0u);
            bool _6248 = (_991._m7 & 8) != int(0u);
            bool _6251 = _991._m14 != 0;
            float3 _14758;
            float3 _14759;
            _14759 = _14744;
            _14758 = _14743;
            float3 _15335;
            float3 _15336;
            float _15390;
            float _14801;
            for (int _14757 = 0; _14757 < _317._m27; _14801 = _15390, _14759 = _15336, _14758 = _15335, _14757++)
            {
                float3 _6271 = fast::normalize(_317._m2 * float4(_317._m29[_14757]._m0.xyz, 0.0)).xyz;
                float _6275 = dot(_6271, _14663);
                float _14769;
                if ((_6244 || _6248) || _6251)
                {
                    _14769 = abs(_6275);
                }
                else
                {
                    _14769 = fast::max(0.0, _6275);
                }
                if (_14769 <= 0.0)
                {
                    _15390 = _14801;
                    _15336 = _14759;
                    _15335 = _14758;
                    continue;
                }
                float _14816;
                if (_317._m29[_14757]._m5 > 0.0)
                {
                    float _6390 = mix(1.0, _1545.sample(_1545Smplr, (((_3070._m0.xy + (_317._m41.xy * (_317._m41.z - _3070._m0.z))) - _317._m40.xy) * _317._m40.zw), level(0.0)).x, _317._m29[_14757]._m5 * fast::clamp(fma(-(_3070._m0.z - _317._m41.z), _317._m41.w, 1.0), 0.0, 1.0));
                    if (_6390 <= 0.0)
                    {
                        _15390 = _14801;
                        _15336 = _14759;
                        _15335 = _14758;
                        continue;
                    }
                    _14816 = _6390;
                }
                else
                {
                    _14816 = 1.0;
                }
                float3 _6311 = fast::normalize(_3070._m1);
                float _14796;
                do
                {
                    if (_317._m29[_14757]._m3 == 0)
                    {
                        _14796 = 1.0;
                        break;
                    }
                    float2 _6442 = float2(1.0) / float2(int3(_1660.get_width(), _1660.get_height(), _1660.get_array_size()).xy);
                    bool _14788;
                    float _14797;
                    int _14772 = 0;
                    for (;;)
                    {
                        if (_14772 < _317._m29[_14757]._m3)
                        {
                            int _6525 = _14772 / 4;
                            int _6527 = spvSMod(_14772, 4);
                            float4 _6543 = _317._m29[_14757]._m7[_14772] * float4(_3070._m0 + (_6311 * _317._m29[_14757]._m2[_6525][_6527]), 1.0);
                            float _6547 = fma(_6543.x, 0.5, 0.5);
                            float _6551 = fma(-_6543.y, 0.5, 0.5);
                            float _6553 = _6543.z;
                            float3 _6554 = float3(_6547, _6551, _6553);
                            float _15432 = -_6442.x;
                            float _6571 = fma(_15432, 2.0, fast::min(fast::min(_6547, _6551), fast::min(1.0 - _6547, 1.0 - _6551)));
                            if (!(_6571 >= 0.0))
                            {
                                _14772++;
                                continue;
                            }
                            float _6619 = float(_317._m29[_14757]._m4 + _14772);
                            int _14773;
                            float _14774;
                            _14774 = 0.0;
                            _14773 = -1;
                            float _14795;
                            for (; _14773 <= 1; _14774 = _14795, _14773++)
                            {
                                _14795 = _14774;
                                for (int _14793 = -1; _14793 <= 1; )
                                {
                                    float4 _6646 = float4(fma(float2(float(_14773), float(_14793)), _6442, _6554.xy), _6619, _6553);
                                    _14795 += spvDepthCast(_1660).sample_compare(_1660Smplr, _6646.xy, uint(rint(_6646.z)), _6553);
                                    _14793++;
                                    continue;
                                }
                            }
                            float _6660 = _14774 * 0.111111111938953399658203125;
                            int _6591 = _14772 + 1;
                            bool _6597 = _317._m29[_14757]._m6 > 0.0;
                            float _14775;
                            if ((_6591 == _317._m29[_14757]._m3) && _6597)
                            {
                                _14775 = mix(1.0, _6660, fast::clamp(_6571 / _317._m29[_14757]._m6, 0.0, 1.0));
                            }
                            else
                            {
                                _14775 = _6660;
                            }
                            float _6467 = _6571 * 10.0;
                            bool _6469 = _6467 < 1.0;
                            bool _6476;
                            if (_6469)
                            {
                                _6476 = _6591 < _317._m29[_14757]._m3;
                            }
                            else
                            {
                                _6476 = _6469;
                            }
                            float _14785;
                            if (_6476)
                            {
                                float4 _6685 = _317._m29[_14757]._m7[_6591] * float4(_3070._m0 + (_6311 * _317._m29[_14757]._m2[_6591 / 4][spvSMod(_6591, 4)]), 1.0);
                                float _6689 = fma(_6685.x, 0.5, 0.5);
                                float _6693 = fma(-_6685.y, 0.5, 0.5);
                                float _6695 = _6685.z;
                                float3 _6696 = float3(_6689, _6693, _6695);
                                float _6713 = fma(_15432, 2.0, fast::min(fast::min(_6689, _6693), fast::min(1.0 - _6689, 1.0 - _6693)));
                                float _14786;
                                if (_6713 >= 0.0)
                                {
                                    float _6761 = float(_317._m29[_14757]._m4 + _6591);
                                    int _14780;
                                    float _14781;
                                    _14781 = 0.0;
                                    _14780 = -1;
                                    float _14792;
                                    for (; _14780 <= 1; _14781 = _14792, _14780++)
                                    {
                                        _14792 = _14781;
                                        for (int _14790 = -1; _14790 <= 1; )
                                        {
                                            float4 _6788 = float4(fma(float2(float(_14780), float(_14790)), _6442, _6696.xy), _6761, _6695);
                                            _14792 += spvDepthCast(_1660).sample_compare(_1660Smplr, _6788.xy, uint(rint(_6788.z)), _6695);
                                            _14790++;
                                            continue;
                                        }
                                    }
                                    float _6802 = _14781 * 0.111111111938953399658203125;
                                    float _14782;
                                    if (((_14772 + 2) == _317._m29[_14757]._m3) && _6597)
                                    {
                                        _14782 = mix(1.0, _6802, fast::clamp(_6713 / _317._m29[_14757]._m6, 0.0, 1.0));
                                    }
                                    else
                                    {
                                        _14782 = _6802;
                                    }
                                    _14786 = mix(_14782, _14775, _6467);
                                }
                                else
                                {
                                    float _14787;
                                    if (_6597)
                                    {
                                        _14787 = mix(1.0, _14775, _6467);
                                    }
                                    else
                                    {
                                        _14787 = _14775;
                                    }
                                    _14786 = _14787;
                                }
                                _14785 = _14786;
                            }
                            else
                            {
                                _14785 = _14775;
                            }
                            _14797 = _14785;
                            _14788 = true;
                            break;
                        }
                        else
                        {
                            _14797 = _14801;
                            _14788 = false;
                            break;
                        }
                    }
                    if (_14788)
                    {
                        _14796 = _14797;
                        break;
                    }
                    _14796 = 1.0;
                    break;
                } while(false);
                float _6317 = _14816 * _14796;
                if (_6317 <= 0.0)
                {
                    _15390 = _14796;
                    _15336 = _14759;
                    _15335 = _14758;
                    continue;
                }
                float3 _6822 = (_317._m29[_14757]._m1.xyz * _317._m29[_14757]._m1.w) * _317._m13;
                float3 _6835 = powr(fast::max(mix(float3(dot(_6822, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _6822, float3(_317._m14)), float3(0.0)), float3(2.2000000476837158203125));
                _15390 = _14796;
                _15336 = _14759 + ((_6835 * _14769) * _6317);
                _15335 = _14758 + (((_6835 * _6317) * _14662.xyz) * powr(fast::max(0.0, dot(fast::normalize(_6271 + _3075), _14663)), _14662.w));
            }
            float4 _3225 = out.m_3064;
            float3 _6883 = powr(fast::max(fma(powr(fast::max(_3225.xyz, float3(0.0)), float3(2.2000000476837158203125)), (_14745 * fma(-in.m_3026, _317._m16, 1.0)) + _14759, _14758), float3(0.0)), float3(0.4545454680919647216796875));
            out.m_3064.x = _6883.x;
            out.m_3064.y = _6883.y;
            out.m_3064.z = _6883.z;
            float4 _3238 = out.m_3064;
            float _6891 = _317._m6.w * _317._m34;
            float3 _6966 = -(transpose(float3x3(_317._m2[0].xyz, _317._m2[1].xyz, _317._m2[2].xyz)) * _317._m2[3].xyz);
            float _6918 = _6966.z;
            float _6922 = fast::min(_6918, _3070._m0.z);
            float _6926 = fast::max(_6918, _3070._m0.z);
            float _6929 = _6926 - _6922;
            float _14760;
            if (_6929 > 1.0)
            {
                _14760 = fma(_317._m37, exp((-fast::max(fast::max(_6922, _317._m35) - _317._m35, 0.0)) / _317._m37) - exp((-fast::max(fast::max(_6926, _317._m35) - _317._m35, 0.0)) / _317._m37), fast::min(_6926, _317._m35) - fast::min(_6922, _317._m35)) / _6929;
            }
            else
            {
                _14760 = exp((-fast::max(fma(0.5, _6922 + _6926, -_317._m35), 0.0)) / _317._m37);
            }
            float3 _3251 = mix(_3238.xyz, _317._m6.xyz, float3(_6891 * smoothstep(_317._m7.x, fast::max(_317._m7.y, _317._m7.x + 1.0), _3080 * mix(_14760, 1.0, _317._m36))));
            out.m_3064.x = _3251.x;
            out.m_3064.y = _3251.y;
            out.m_3064.z = _3251.z;
            float _14765;
            do
            {
                if (_317._m6.w <= 0.0)
                {
                    _14765 = 0.0;
                    break;
                }
                float _14761;
                do
                {
                    if (_317._m28.y <= 0.0)
                    {
                        _14761 = 0.0;
                        break;
                    }
                    _14761 = smoothstep(_317._m28.x, fast::max(_317._m28.y, _317._m28.x + 1.0), distance(_6966, _3070._m0));
                    break;
                } while(false);
                float _14764;
                do
                {
                    if (_317._m7.w <= 0.0)
                    {
                        _14764 = 0.0;
                        break;
                    }
                    float _14763;
                    _14763 = 0.0;
                    for (int _14762 = 0; _14762 < 16; )
                    {
                        float2 _7133 = mix(_6966.xy, _3070._m0.xy, float2((float(_14762) + 0.5) * 0.0625));
                        float2 _7144 = fast::min(_7133 - _317._m8.xy, _317._m8.zw - _7133);
                        _14763 += (1.0 - smoothstep(0.0, _317._m7.w, fast::min(_7144.x, _7144.y)));
                        _14762++;
                        continue;
                    }
                    _14764 = 1.0 - exp(-(((_14763 * 0.375) * distance(_6966.xy, _3070._m0.xy)) / _317._m7.w));
                    break;
                } while(false);
                _14765 = _317._m6.w * fast::max(_14761, _14764);
                break;
            } while(false);
            if (_14765 > 0.0)
            {
                float4 _3267 = out.m_3064;
                float3 _7184 = fast::normalize(_3070._m0 - _6966);
                float4 _7218 = _890.sample(_890Smplr, float3(-_7184.x, _7184.yz));
                float _7241 = fast::max(dot(_7184, _317._m31.xyz), 0.0);
                float _7245 = 1.0 - abs(_7184.z);
                float _14767;
                do
                {
                    if (_317._m7.z <= 0.0)
                    {
                        _14767 = 0.0;
                        break;
                    }
                    float3 _7300 = fast::normalize(_7184);
                    float _7302 = _7300.z;
                    float _14766;
                    if (_7302 > 0.0)
                    {
                        _14766 = fast::clamp(fma(_317._m37, exp((-fast::max(fast::max(_6918, _317._m35) - _317._m35, 0.0)) / _317._m37), fast::max(_317._m35 - _6918, 0.0)) / (_7302 * _317._m7.y), 0.0, 1.0);
                    }
                    else
                    {
                        _14766 = 1.0;
                    }
                    _14767 = (_6891 * (1.0 - smoothstep(0.0, _317._m7.z, _7302))) * mix(_14766, 1.0, _317._m36);
                    break;
                } while(false);
                float3 _3275 = mix(_3267.xyz, mix(fma(_7218.xyz, _317._m30.xyz, _317._m33.xyz * fma((((_7241 * _7241) * _7241) * _7241) * _7245, _7245, 0.5 * powr(_7241, 64.0))), _317._m6.xyz, float3(fast::max(_14767, _317._m6.w * _317._m30.w))), float3(_14765));
                out.m_3064.x = _3275.x;
                out.m_3064.y = _3275.y;
                out.m_3064.z = _3275.z;
            }
        }
        else
        {
            float4 _13863;
            if ((_991._m14 & 33554432) == 33554432)
            {
                float3 _7433 = -(transpose(float3x3(_317._m2[0].xyz, _317._m2[1].xyz, _317._m2[2].xyz)) * _317._m2[3].xyz);
                float3 _7388 = fast::normalize(_3070._m0 - _7433);
                float3 _7393 = faceforward(fast::normalize(_3070._m1), _7388, _3070._m1);
                float _7398 = fast::clamp(1.0 + dot(_7393, _7388), 0.0, 1.0);
                float3 _7401 = reflect(_7388, _7393);
                float4 _7449 = _890.sample(_890Smplr, float3(-_7401.x, _7401.yz));
                float _7472 = fast::max(dot(_7401, _317._m31.xyz), 0.0);
                float _7476 = 1.0 - abs(_7401.z);
                float _13862;
                do
                {
                    if (_317._m7.z <= 0.0)
                    {
                        _13862 = 0.0;
                        break;
                    }
                    float3 _7531 = fast::normalize(_7401);
                    float _7533 = _7531.z;
                    float _13861;
                    if (_7533 > 0.0)
                    {
                        float _7537 = _7433.z;
                        _13861 = fast::clamp(fma(_317._m37, exp((-fast::max(fast::max(_7537, _317._m35) - _317._m35, 0.0)) / _317._m37), fast::max(_317._m35 - _7537, 0.0)) / (_7533 * _317._m7.y), 0.0, 1.0);
                    }
                    else
                    {
                        _13861 = 1.0;
                    }
                    _13862 = ((_317._m6.w * _317._m34) * (1.0 - smoothstep(0.0, _317._m7.z, _7533))) * mix(_13861, 1.0, _317._m36);
                    break;
                } while(false);
                _13863 = float4(mix(fma(_7449.xyz, _317._m30.xyz, _317._m33.xyz * fma((((_7472 * _7472) * _7472) * _7472) * _7476, _7476, 0.5 * powr(_7472, 64.0))), _317._m6.xyz, float3(fast::max(_13862, _317._m6.w * _317._m30.w))), mix(0.07999999821186065673828125, 1.0, (((_7398 * _7398) * _7398) * _7398) * _7398)) * _3070._m8;
            }
            else
            {
                float4 _13860;
                do
                {
                    if ((_991._m14 & 2048) == 2048)
                    {
                        _13860 = mix(_1106.sample(_1106Smplr, _3070._m6), _1110.sample(_1110Smplr, _3070._m6), float4(_991._m21));
                        break;
                    }
                    _13860 = _1106.sample(_1106Smplr, _3070._m6);
                    break;
                } while(false);
                _13863 = _13860 * _3070._m8;
            }
            float4 _13866;
            if (_317._m26 == 2)
            {
                float3 _13864;
                do
                {
                    int3 _7695 = clamp(int3(floor(fma(_3070._m0 - _317._m5._m0.xyz, float3(0.03125), float3(0.001000000047497451305389404296875)))), int3(0), int3(_317._m5._m3.xyz) - int3(1));
                    int _7722 = (((((_7695.z * int(_317._m5._m3.y)) + _7695.y) * int(_317._m5._m3.x)) + _7695.x) * 2) + 1;
                    if (_1278._m0[_7722] < 3)
                    {
                        _13864 = float3(0.0, 0.20000000298023223876953125, 1.0);
                        break;
                    }
                    else
                    {
                        if (_1278._m0[_7722] < 6)
                        {
                            _13864 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                            break;
                        }
                        else
                        {
                            if (_1278._m0[_7722] < 9)
                            {
                                _13864 = float3(1.0, 0.60000002384185791015625, 0.0);
                                break;
                            }
                        }
                    }
                    _13864 = float3(1.0, 0.100000001490116119384765625, 0.0);
                    break;
                } while(false);
                float3 _7644 = _13864 * (0.5 + dot(_13863.xyz, float3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625)));
                float4 _13600 = _13863;
                _13600.x = _7644.x;
                _13600.y = _7644.y;
                _13600.z = _7644.z;
                _13866 = _13600;
            }
            else
            {
                _13866 = _13863;
            }
            out.m_3064 = _13866;
            if ((_991._m14 & 65536) == 65536)
            {
                float _7758 = fast::clamp((_3080 - _317._m17) * 0.0078125, 0.0, 1.0);
                bool _7763 = _7758 < 1.0;
                float4 _13987;
                float3 _13988;
                if ((_317._m27 > 0) || _7763)
                {
                    float4 _13981;
                    float3 _13982;
                    if ((_991._m14 & 131072) == 131072)
                    {
                        _13982 = fast::normalize(_3070._m3);
                        _13981 = float4(_13866.xyz, powr(1.0 + _991._m11, 4.0));
                    }
                    else
                    {
                        float3 _7895 = float3(_3070._m6, 1.0);
                        float3 _7906 = float3(_991._m9, _991._m9, 1.0);
                        float3 _7930 = float3(_3070._m6, 2.0);
                        float4 _7931 = _967.sample(_967Smplr, _7930.xy, uint(rint(_7930.z)));
                        float2 _7963;
                        _7963.x = _967.calculate_clamped_lod(_967Smplr, _3070._m6);
                        _7963.y = _967.calculate_unclamped_lod(_967Smplr, _3070._m6);
                        float _7985 = powr(fma(_991._m11, _7931.w, 1.0), 4.0);
                        _13982 = fast::normalize(float3x3(_3070._m4, _3070._m5, _3070._m3) * (((_967.sample(_967Smplr, _7895.xy, uint(rint(_7895.z))).xyz * 2.0) - float3(1.0)) * _7906));
                        _13981 = float4(_7931.xyz * _991._m10, _7985 * fast::min(1.0 / fma(_7985, (1.0 / fast::clamp(length(((_967.sample(_967Smplr, _7895.xy, uint(rint(_7895.z)), level(0.0)).xyz * 2.0) - float3(1.0)) * _7906), 0.0, 1.0)) - 1.0, 1.0), 1.0 / fma(_7985, (1.0 / fast::clamp(length(((_967.sample(_967Smplr, _7895.xy, uint(rint(_7895.z)), level(fast::max(1.0, _7963.x))).xyz * 2.0) - float3(1.0)) * _7906), 0.0, 1.0)) - 1.0, 1.0)));
                    }
                    float3 _8037 = powr(fast::max(_13981.xyz, float3(0.0)), float3(2.2000000476837158203125));
                    float4 _13615 = _13981;
                    _13615.x = _8037.x;
                    _13615.y = _8037.y;
                    _13615.z = _8037.z;
                    _13988 = _13982;
                    _13987 = _13615;
                }
                else
                {
                    _13988 = _13887;
                    _13987 = _13909;
                }
                float3 _14068;
                float3 _14069;
                float3 _14070;
                if (_7763)
                {
                    float _8045 = fract(sin(dot(_3070._m0, float3(12.98980045318603515625, 78.233001708984375, 45.16400146484375))) * 43758.546875) * 6.28318500518798828125;
                    float _7778 = sin(_8045);
                    float _7780 = cos(_8045);
                    float3 _8160 = fast::normalize(_3070._m1);
                    float _8182 = fma(0.5, _8160.z, 0.5);
                    float4 _8219 = _1367.sample(_1367Smplr, _3070._m7);
                    float _8191 = fast::max(0.25, _8219.y) * fma(-_8219.x, _317._m16, 1.0);
                    float3 _13999;
                    _13999 = float3(0.0);
                    for (int _13998 = 0; _13998 < _317._m27; )
                    {
                        float3 _8279 = (_317._m29[_13998]._m1.xyz * _317._m29[_13998]._m1.w) * _317._m13;
                        _13999 += (powr(fast::max(mix(float3(dot(_8279, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _8279, float3(_317._m14)), float3(0.0)), float3(2.2000000476837158203125)) * fast::max(_317._m29[_13998]._m0.z, 0.0));
                        _13998++;
                        continue;
                    }
                    float3 _8214 = (powr(fast::max((powr(float3(2.0) + _890.sample(_890Smplr, _8160, level(6.0)).xyz, float3(2.0)) * float3(_317._m12)) * _8191, float3(0.0)), float3(2.2000000476837158203125)) * mix(0.5, 1.0, _8182)) + (((_13999 * float3(0.1500000059604644775390625, 0.1599999964237213134765625, 0.0900000035762786865234375)) * powr(fast::max(float3(_8191), float3(0.0)), float3(2.2000000476837158203125))) * (1.0 - _8182));
                    float3 _14011;
                    float3 _14014;
                    if (_317._m23 == 0)
                    {
                        int3 _8320 = clamp(int3(floor(fma(_3070._m0 - _317._m5._m0.xyz, float3(0.03125), float3(0.001000000047497451305389404296875)))), int3(0), int3(_317._m5._m3.xyz) - int3(1));
                        int _8341 = ((((_8320.z * int(_317._m5._m3.y)) + _8320.y) * int(_317._m5._m3.x)) + _8320.x) * 2;
                        int _8347 = _8341 + 1;
                        float3 _14012;
                        float3 _14015;
                        _14015 = float3(0.0);
                        _14012 = float3(0.0);
                        float3 _14558;
                        float3 _14559;
                        for (int _14000 = 0; _14000 < _1278._m0[_8347]; _14015 = _14559, _14012 = _14558, _14000++)
                        {
                            int _8090 = _1278._m0[_8341] + _14000;
                            do
                            {
                                float3 _8384 = _2666._m1[_1295._m0[_8090]]._m0.xyz - _3070._m0;
                                float _8393 = fast::clamp(1.0 - (length(_8384) / _2666._m1[_1295._m0[_8090]]._m0.w), 0.0, 1.0);
                                if (_8393 <= 0.0)
                                {
                                    _14559 = _14015;
                                    _14558 = _14012;
                                    break;
                                }
                                float3 _8407 = fast::normalize(_317._m2 * float4(_8384, 0.0)).xyz;
                                float _8422 = dot(_8407, _13988);
                                float _14406;
                                if ((((_991._m7 & 112) != int(0u)) || ((_991._m7 & 8) != int(0u))) || (_991._m14 != 0))
                                {
                                    _14406 = abs(_8422);
                                }
                                else
                                {
                                    _14406 = fast::max(0.0, _8422);
                                }
                                if ((_8393 * _14406) <= 0.0)
                                {
                                    _14559 = _14015;
                                    _14558 = _14012;
                                    break;
                                }
                                float3 _8494 = (_2666._m1[_1295._m0[_8090]]._m1.xyz * _2666._m1[_1295._m0[_8090]]._m1.w) * _317._m13;
                                float3 _8507 = powr(fast::max(mix(float3(dot(_8494, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _8494, float3(_317._m14)) * _8393, float3(0.0)), float3(2.2000000476837158203125));
                                float _14464;
                                do
                                {
                                    if (_2666._m1[_1295._m0[_8090]]._m2.x < 0.0)
                                    {
                                        _14464 = 1.0;
                                        break;
                                    }
                                    float2 _8570 = float2(int2(_2014.get_width(), _2014.get_height()));
                                    float2 _8577 = _2666._m1[_1295._m0[_8090]]._m2 / _8570;
                                    float3 _8587 = _3070._m0 - _2666._m1[_1295._m0[_8090]]._m0.xyz;
                                    float _8599 = ((_2666._m1[_1295._m0[_8090]]._m0.w * 3.0) * (length(_8587) / _2666._m1[_1295._m0[_8090]]._m0.w)) * 0.004999999888241291046142578125;
                                    float3 _8621 = (_3070._m0 + ((_3070._m1 * _8599) * (1.0 - fast::max(dot(_3070._m1, fast::normalize(-_8587)), 0.0)))) - _2666._m1[_1295._m0[_8090]]._m0.xyz;
                                    float _8627 = length(_8621) / _2666._m1[_1295._m0[_8090]]._m0.w;
                                    float3 _8758 = abs(_8621);
                                    float _8760 = _8758.x;
                                    float _8762 = _8758.y;
                                    bool _8763 = _8760 >= _8762;
                                    bool _8771;
                                    if (_8763)
                                    {
                                        _8771 = _8760 >= _8758.z;
                                    }
                                    else
                                    {
                                        _8771 = _8763;
                                    }
                                    int _14409;
                                    if (_8771)
                                    {
                                        _14409 = (_8621.x > 0.0) ? 0 : 1;
                                    }
                                    else
                                    {
                                        bool _8797 = _8762 >= _8760;
                                        bool _8805;
                                        if (_8797)
                                        {
                                            _8805 = _8762 >= _8758.z;
                                        }
                                        else
                                        {
                                            _8805 = _8797;
                                        }
                                        int _14411;
                                        if (_8805)
                                        {
                                            _14411 = (_8621.y > 0.0) ? 2 : 3;
                                        }
                                        else
                                        {
                                            _14411 = (_8621.z > 0.0) ? 4 : 5;
                                        }
                                        _14409 = _14411;
                                    }
                                    float3 _14414;
                                    float3 _14419;
                                    if (_14409 == 0)
                                    {
                                        _14419 = float3(0.0, -1.0, 0.0);
                                        _14414 = float3(0.0, 0.0, -1.0);
                                    }
                                    else
                                    {
                                        float3 _14415;
                                        float3 _14420;
                                        if (_14409 == 1)
                                        {
                                            _14420 = float3(0.0, -1.0, 0.0);
                                            _14415 = float3(0.0, 0.0, 1.0);
                                        }
                                        else
                                        {
                                            float3 _14416;
                                            float3 _14421;
                                            if (_14409 == 2)
                                            {
                                                _14421 = float3(0.0, 0.0, 1.0);
                                                _14416 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                bool _8869 = _14409 == 3;
                                                float3 _14417;
                                                if (_8869)
                                                {
                                                    _14417 = float3(1.0, 0.0, 0.0);
                                                }
                                                else
                                                {
                                                    _14417 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_14409 == 4));
                                                }
                                                _14421 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_8869));
                                                _14416 = _14417;
                                            }
                                            _14420 = _14421;
                                            _14415 = _14416;
                                        }
                                        _14419 = _14420;
                                        _14414 = _14415;
                                    }
                                    float2 _8639 = float2(0.5) / _8570;
                                    float2 _8642 = _8577 + _8639;
                                    float2 _8648 = (_8577 + float2(0.03125)) - _8639;
                                    float _8655 = _8393 * fast::clamp(fma(-_3080, 0.00048828125, 1.0), 0.0, 1.0);
                                    int _14424;
                                    if (_8655 > 0.300000011920928955078125)
                                    {
                                        _14424 = 1;
                                    }
                                    else
                                    {
                                        _14424 = (_8655 > 0.100000001490116119384765625) ? 2 : 4;
                                    }
                                    int _8668 = max(1, (_317._m18 / _14424));
                                    float _14426;
                                    _14426 = 0.0;
                                    float _8742;
                                    for (int _14425 = 0; _14425 < _8668; _14426 = _8742, _14425++)
                                    {
                                        float3 _8714 = _8621 + (((_14414 * fma(_7780, _2281[_14425].x, -(_7778 * _2281[_14425].y))) - (_14419 * fma(_7778, _2281[_14425].x, _7780 * _2281[_14425].y))) * _8599);
                                        float3 _8886 = abs(_8714);
                                        float _8888 = _8886.x;
                                        float _8890 = _8886.y;
                                        bool _8891 = _8888 >= _8890;
                                        bool _8899;
                                        if (_8891)
                                        {
                                            _8899 = _8888 >= _8886.z;
                                        }
                                        else
                                        {
                                            _8899 = _8891;
                                        }
                                        float _14427;
                                        float _14432;
                                        float _14437;
                                        int _14442;
                                        if (_8899)
                                        {
                                            bool _8905 = _8714.x > 0.0;
                                            float _14428;
                                            if (_8905)
                                            {
                                                _14428 = -_8714.z;
                                            }
                                            else
                                            {
                                                _14428 = _8714.z;
                                            }
                                            _14442 = _8905 ? 0 : 1;
                                            _14437 = _8888;
                                            _14432 = -_8714.y;
                                            _14427 = _14428;
                                        }
                                        else
                                        {
                                            bool _8925 = _8890 >= _8888;
                                            bool _8933;
                                            if (_8925)
                                            {
                                                _8933 = _8890 >= _8886.z;
                                            }
                                            else
                                            {
                                                _8933 = _8925;
                                            }
                                            float _14429;
                                            float _14434;
                                            float _14439;
                                            int _14444;
                                            if (_8933)
                                            {
                                                bool _8939 = _8714.y > 0.0;
                                                float _14435;
                                                if (_8939)
                                                {
                                                    _14435 = _8714.z;
                                                }
                                                else
                                                {
                                                    _14435 = -_8714.z;
                                                }
                                                _14444 = _8939 ? 2 : 3;
                                                _14439 = _8890;
                                                _14434 = _14435;
                                                _14429 = _8714.x;
                                            }
                                            else
                                            {
                                                bool _8957 = _8714.z > 0.0;
                                                float _14431;
                                                if (_8957)
                                                {
                                                    _14431 = _8714.x;
                                                }
                                                else
                                                {
                                                    _14431 = -_8714.x;
                                                }
                                                _14444 = _8957 ? 4 : 5;
                                                _14439 = _8886.z;
                                                _14434 = -_8714.y;
                                                _14429 = _14431;
                                            }
                                            _14442 = _14444;
                                            _14437 = _14439;
                                            _14432 = _14434;
                                            _14427 = _14429;
                                        }
                                        float2 _8982 = (float2(_14427, _14432) / float2(2.0 * _14437)) + float2(0.5);
                                        _8982.y = 1.0 - _8982.y;
                                        float3 _8738 = float3(fast::clamp(fma(_8982, float2(0.03125), _8577), _8642, _8648), _8627);
                                        float _14447;
                                        do
                                        {
                                            if (_14442 == 0)
                                            {
                                                _14447 = spvDepthCast(_2014).sample_compare(_2014Smplr, _8738.xy, _8627);
                                                break;
                                            }
                                            else
                                            {
                                                if (_14442 == 1)
                                                {
                                                    _14447 = spvDepthCast(_2025).sample_compare(_2025Smplr, _8738.xy, _8627);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_14442 == 2)
                                                    {
                                                        _14447 = spvDepthCast(_2036).sample_compare(_2036Smplr, _8738.xy, _8627);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_14442 == 3)
                                                        {
                                                            _14447 = spvDepthCast(_2047).sample_compare(_2047Smplr, _8738.xy, _8627);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            if (_14442 == 4)
                                                            {
                                                                _14447 = spvDepthCast(_2058).sample_compare(_2058Smplr, _8738.xy, _8627);
                                                                break;
                                                            }
                                                            else
                                                            {
                                                                _14447 = spvDepthCast(_2065).sample_compare(_2065Smplr, _8738.xy, _8627);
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
                                        _8742 = _14426 + _14447;
                                    }
                                    _14464 = _14426 / float(_8668);
                                    break;
                                } while(false);
                                if (_14464 <= 0.0)
                                {
                                    _14559 = _14015;
                                    _14558 = _14012;
                                    break;
                                }
                                _14559 = _14015 + ((_8507 * _14406) * _14464);
                                _14558 = _14012 + (((_8507 * _14464) * _13987.xyz) * powr(fast::max(0.0, dot(fast::normalize(_8407 + _3075), _13988)), _13987.w));
                                break;
                            } while(false);
                        }
                        _14014 = _14015;
                        _14011 = _14012;
                    }
                    else
                    {
                        _14014 = float3(0.0);
                        _14011 = float3(0.0);
                    }
                    float3 _14010;
                    float3 _14013;
                    _14013 = _14014;
                    _14010 = _14011;
                    spvUnsafeArray<uint4, 4> _8058;
                    float3 _15248;
                    float3 _15249;
                    for (int _14001 = 0; _14001 < _2696._m0; _14013 = _15249, _14010 = _15248, _14001++)
                    {
                        _8058[0] = _2703._m0[0];
                        _8058[1] = _2703._m0[1];
                        _8058[2] = _2703._m0[2];
                        _8058[3] = _2703._m0[3];
                        if ((_8058[_14001 >> 7][(_14001 >> 5) & 3] & (1u << uint(_14001 & 31))) != 0u)
                        {
                            float3 _14378;
                            float3 _14379;
                            do
                            {
                                float3 _9108 = _2696._m1[_14001]._m0.xyz - _3070._m0;
                                float _9117 = fast::clamp(1.0 - (length(_9108) / _2696._m1[_14001]._m0.w), 0.0, 1.0);
                                if (_9117 <= 0.0)
                                {
                                    _14379 = _14013;
                                    _14378 = _14010;
                                    break;
                                }
                                float3 _9131 = fast::normalize(_317._m2 * float4(_9108, 0.0)).xyz;
                                float _9146 = dot(_9131, _13988);
                                float _14226;
                                if ((((_991._m7 & 112) != int(0u)) || ((_991._m7 & 8) != int(0u))) || (_991._m14 != 0))
                                {
                                    _14226 = abs(_9146);
                                }
                                else
                                {
                                    _14226 = fast::max(0.0, _9146);
                                }
                                if ((_9117 * _14226) <= 0.0)
                                {
                                    _14379 = _14013;
                                    _14378 = _14010;
                                    break;
                                }
                                float3 _9218 = (_2696._m1[_14001]._m1.xyz * _2696._m1[_14001]._m1.w) * _317._m13;
                                float3 _9231 = powr(fast::max(mix(float3(dot(_9218, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _9218, float3(_317._m14)) * _9117, float3(0.0)), float3(2.2000000476837158203125));
                                float _14284;
                                do
                                {
                                    if (_2696._m1[_14001]._m2.x < 0.0)
                                    {
                                        _14284 = 1.0;
                                        break;
                                    }
                                    float2 _9294 = float2(int2(_2014.get_width(), _2014.get_height()));
                                    float2 _9301 = _2696._m1[_14001]._m2 / _9294;
                                    float3 _9311 = _3070._m0 - _2696._m1[_14001]._m0.xyz;
                                    float _9323 = ((_2696._m1[_14001]._m0.w * 3.0) * (length(_9311) / _2696._m1[_14001]._m0.w)) * 0.004999999888241291046142578125;
                                    float3 _9345 = (_3070._m0 + ((_3070._m1 * _9323) * (1.0 - fast::max(dot(_3070._m1, fast::normalize(-_9311)), 0.0)))) - _2696._m1[_14001]._m0.xyz;
                                    float _9351 = length(_9345) / _2696._m1[_14001]._m0.w;
                                    float3 _9482 = abs(_9345);
                                    float _9484 = _9482.x;
                                    float _9486 = _9482.y;
                                    bool _9487 = _9484 >= _9486;
                                    bool _9495;
                                    if (_9487)
                                    {
                                        _9495 = _9484 >= _9482.z;
                                    }
                                    else
                                    {
                                        _9495 = _9487;
                                    }
                                    int _14229;
                                    if (_9495)
                                    {
                                        _14229 = (_9345.x > 0.0) ? 0 : 1;
                                    }
                                    else
                                    {
                                        bool _9521 = _9486 >= _9484;
                                        bool _9529;
                                        if (_9521)
                                        {
                                            _9529 = _9486 >= _9482.z;
                                        }
                                        else
                                        {
                                            _9529 = _9521;
                                        }
                                        int _14231;
                                        if (_9529)
                                        {
                                            _14231 = (_9345.y > 0.0) ? 2 : 3;
                                        }
                                        else
                                        {
                                            _14231 = (_9345.z > 0.0) ? 4 : 5;
                                        }
                                        _14229 = _14231;
                                    }
                                    float3 _14234;
                                    float3 _14239;
                                    if (_14229 == 0)
                                    {
                                        _14239 = float3(0.0, -1.0, 0.0);
                                        _14234 = float3(0.0, 0.0, -1.0);
                                    }
                                    else
                                    {
                                        float3 _14235;
                                        float3 _14240;
                                        if (_14229 == 1)
                                        {
                                            _14240 = float3(0.0, -1.0, 0.0);
                                            _14235 = float3(0.0, 0.0, 1.0);
                                        }
                                        else
                                        {
                                            float3 _14236;
                                            float3 _14241;
                                            if (_14229 == 2)
                                            {
                                                _14241 = float3(0.0, 0.0, 1.0);
                                                _14236 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                bool _9593 = _14229 == 3;
                                                float3 _14237;
                                                if (_9593)
                                                {
                                                    _14237 = float3(1.0, 0.0, 0.0);
                                                }
                                                else
                                                {
                                                    _14237 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_14229 == 4));
                                                }
                                                _14241 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_9593));
                                                _14236 = _14237;
                                            }
                                            _14240 = _14241;
                                            _14235 = _14236;
                                        }
                                        _14239 = _14240;
                                        _14234 = _14235;
                                    }
                                    float2 _9363 = float2(0.5) / _9294;
                                    float2 _9366 = _9301 + _9363;
                                    float2 _9372 = (_9301 + float2(0.03125)) - _9363;
                                    float _9379 = _9117 * fast::clamp(fma(-_3080, 0.00048828125, 1.0), 0.0, 1.0);
                                    int _14244;
                                    if (_9379 > 0.300000011920928955078125)
                                    {
                                        _14244 = 1;
                                    }
                                    else
                                    {
                                        _14244 = (_9379 > 0.100000001490116119384765625) ? 2 : 4;
                                    }
                                    int _9392 = max(1, (_317._m18 / _14244));
                                    float _14246;
                                    _14246 = 0.0;
                                    float _9466;
                                    for (int _14245 = 0; _14245 < _9392; _14246 = _9466, _14245++)
                                    {
                                        float3 _9438 = _9345 + (((_14234 * fma(_7780, _2281[_14245].x, -(_7778 * _2281[_14245].y))) - (_14239 * fma(_7778, _2281[_14245].x, _7780 * _2281[_14245].y))) * _9323);
                                        float3 _9610 = abs(_9438);
                                        float _9612 = _9610.x;
                                        float _9614 = _9610.y;
                                        bool _9615 = _9612 >= _9614;
                                        bool _9623;
                                        if (_9615)
                                        {
                                            _9623 = _9612 >= _9610.z;
                                        }
                                        else
                                        {
                                            _9623 = _9615;
                                        }
                                        float _14247;
                                        float _14252;
                                        float _14257;
                                        int _14262;
                                        if (_9623)
                                        {
                                            bool _9629 = _9438.x > 0.0;
                                            float _14248;
                                            if (_9629)
                                            {
                                                _14248 = -_9438.z;
                                            }
                                            else
                                            {
                                                _14248 = _9438.z;
                                            }
                                            _14262 = _9629 ? 0 : 1;
                                            _14257 = _9612;
                                            _14252 = -_9438.y;
                                            _14247 = _14248;
                                        }
                                        else
                                        {
                                            bool _9649 = _9614 >= _9612;
                                            bool _9657;
                                            if (_9649)
                                            {
                                                _9657 = _9614 >= _9610.z;
                                            }
                                            else
                                            {
                                                _9657 = _9649;
                                            }
                                            float _14249;
                                            float _14254;
                                            float _14259;
                                            int _14264;
                                            if (_9657)
                                            {
                                                bool _9663 = _9438.y > 0.0;
                                                float _14255;
                                                if (_9663)
                                                {
                                                    _14255 = _9438.z;
                                                }
                                                else
                                                {
                                                    _14255 = -_9438.z;
                                                }
                                                _14264 = _9663 ? 2 : 3;
                                                _14259 = _9614;
                                                _14254 = _14255;
                                                _14249 = _9438.x;
                                            }
                                            else
                                            {
                                                bool _9681 = _9438.z > 0.0;
                                                float _14251;
                                                if (_9681)
                                                {
                                                    _14251 = _9438.x;
                                                }
                                                else
                                                {
                                                    _14251 = -_9438.x;
                                                }
                                                _14264 = _9681 ? 4 : 5;
                                                _14259 = _9610.z;
                                                _14254 = -_9438.y;
                                                _14249 = _14251;
                                            }
                                            _14262 = _14264;
                                            _14257 = _14259;
                                            _14252 = _14254;
                                            _14247 = _14249;
                                        }
                                        float2 _9706 = (float2(_14247, _14252) / float2(2.0 * _14257)) + float2(0.5);
                                        _9706.y = 1.0 - _9706.y;
                                        float3 _9462 = float3(fast::clamp(fma(_9706, float2(0.03125), _9301), _9366, _9372), _9351);
                                        float _14267;
                                        do
                                        {
                                            if (_14262 == 0)
                                            {
                                                _14267 = spvDepthCast(_2014).sample_compare(_2014Smplr, _9462.xy, _9351);
                                                break;
                                            }
                                            else
                                            {
                                                if (_14262 == 1)
                                                {
                                                    _14267 = spvDepthCast(_2025).sample_compare(_2025Smplr, _9462.xy, _9351);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_14262 == 2)
                                                    {
                                                        _14267 = spvDepthCast(_2036).sample_compare(_2036Smplr, _9462.xy, _9351);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_14262 == 3)
                                                        {
                                                            _14267 = spvDepthCast(_2047).sample_compare(_2047Smplr, _9462.xy, _9351);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            if (_14262 == 4)
                                                            {
                                                                _14267 = spvDepthCast(_2058).sample_compare(_2058Smplr, _9462.xy, _9351);
                                                                break;
                                                            }
                                                            else
                                                            {
                                                                _14267 = spvDepthCast(_2065).sample_compare(_2065Smplr, _9462.xy, _9351);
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
                                        _9466 = _14246 + _14267;
                                    }
                                    _14284 = _14246 / float(_9392);
                                    break;
                                } while(false);
                                if (_14284 <= 0.0)
                                {
                                    _14379 = _14013;
                                    _14378 = _14010;
                                    break;
                                }
                                _14379 = _14013 + ((_9231 * _14226) * _14284);
                                _14378 = _14010 + (((_9231 * _14284) * _13987.xyz) * powr(fast::max(0.0, dot(fast::normalize(_9131 + _3075), _13988)), _13987.w));
                                break;
                            } while(false);
                            _15249 = _14379;
                            _15248 = _14378;
                        }
                        else
                        {
                            _15249 = _14013;
                            _15248 = _14010;
                        }
                    }
                    float3 _14064;
                    do
                    {
                        float4 _9882 = _1352.sample(_1352Smplr, _3070._m7);
                        float3 _9890 = ((_9882.xyz * 2.0) - float3(1.0)) * _317._m15;
                        float _9808 = length(_9890);
                        if (_9808 == 0.0)
                        {
                            _14064 = _14013;
                            break;
                        }
                        float _9834 = _9808 * ((dot(_3070._m3, fast::normalize(float3x3(_317._m2[0].xyz, _317._m2[1].xyz, _317._m2[2].xyz) * _9890)) < (-0.25)) ? 0.25 : 1.0);
                        if (_9834 == 0.0)
                        {
                            _14064 = _14013;
                            break;
                        }
                        float3 _9850 = (_3070._m0 * 0.0500000007450580596923828125) + float3(float(_317._m11) * 0.0005000000237487256526947021484375);
                        float3 _9905 = floor(_9850);
                        float3 _9908 = _9850 - _9905;
                        float3 _9916 = (_9908 * _9908) * (float3(3.0) - (_9908 * 2.0));
                        float3 _9990 = fract(_9905 * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _9999 = _9990 + float3(dot(_9990, _9990.yxz + float3(19.1900005340576171875)));
                        float _10001 = _9999.x;
                        float _10003 = _9999.y;
                        float _10006 = _9999.z;
                        float3 _10033 = fract((_9905 + float3(1.0, 0.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _10042 = _10033 + float3(dot(_10033, _10033.yxz + float3(19.1900005340576171875)));
                        float _10044 = _10042.x;
                        float _10046 = _10042.y;
                        float _10049 = _10042.z;
                        float _9930 = _9916.x;
                        float3 _10076 = fract((_9905 + float3(0.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _10085 = _10076 + float3(dot(_10076, _10076.yxz + float3(19.1900005340576171875)));
                        float _10087 = _10085.x;
                        float _10089 = _10085.y;
                        float _10092 = _10085.z;
                        float3 _10119 = fract((_9905 + float3(1.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _10128 = _10119 + float3(dot(_10119, _10119.yxz + float3(19.1900005340576171875)));
                        float _10130 = _10128.x;
                        float _10132 = _10128.y;
                        float _10135 = _10128.z;
                        float _9948 = _9916.z;
                        float3 _10162 = fract((_9905 + float3(0.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _10171 = _10162 + float3(dot(_10162, _10162.yxz + float3(19.1900005340576171875)));
                        float _10173 = _10171.x;
                        float _10175 = _10171.y;
                        float _10178 = _10171.z;
                        float3 _10205 = fract((_9905 + float3(1.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _10214 = _10205 + float3(dot(_10205, _10205.yxz + float3(19.1900005340576171875)));
                        float _10216 = _10214.x;
                        float _10218 = _10214.y;
                        float _10221 = _10214.z;
                        float3 _10248 = fract((_9905 + float3(0.0, 1.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _10257 = _10248 + float3(dot(_10248, _10248.yxz + float3(19.1900005340576171875)));
                        float _10259 = _10257.x;
                        float _10261 = _10257.y;
                        float _10264 = _10257.z;
                        float3 _10291 = fract((_9905 + float3(1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _10300 = _10291 + float3(dot(_10291, _10291.yxz + float3(19.1900005340576171875)));
                        float _10302 = _10300.x;
                        float _10304 = _10300.y;
                        float _10307 = _10300.z;
                        float _9985 = mix(mix(mix(dot(_9908, float3(-1.0) + (fract(float3((_10001 + _10003) * _10006, (_10001 + _10006) * _10003, (_10003 + _10006) * _10001)) * 2.0)), dot(_9908 - float3(1.0, 0.0, 0.0), float3(-1.0) + (fract(float3((_10044 + _10046) * _10049, (_10044 + _10049) * _10046, (_10046 + _10049) * _10044)) * 2.0)), _9930), mix(dot(_9908 - float3(0.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_10087 + _10089) * _10092, (_10087 + _10092) * _10089, (_10089 + _10092) * _10087)) * 2.0)), dot(_9908 - float3(1.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_10130 + _10132) * _10135, (_10130 + _10135) * _10132, (_10132 + _10135) * _10130)) * 2.0)), _9930), _9948), mix(mix(dot(_9908 - float3(0.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_10173 + _10175) * _10178, (_10173 + _10178) * _10175, (_10175 + _10178) * _10173)) * 2.0)), dot(_9908 - float3(1.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_10216 + _10218) * _10221, (_10216 + _10221) * _10218, (_10218 + _10221) * _10216)) * 2.0)), _9930), mix(dot(_9908 - float3(0.0, 1.0, 1.0), float3(-1.0) + (fract(float3((_10259 + _10261) * _10264, (_10259 + _10264) * _10261, (_10261 + _10264) * _10259)) * 2.0)), dot(_9908 - float3(1.0), float3(-1.0) + (fract(float3((_10302 + _10304) * _10307, (_10302 + _10307) * _10304, (_10304 + _10307) * _10302)) * 2.0)), _9930), _9948), _9916.y);
                        _14064 = _14013 + fast::max(float3(0.0), ((_8214 + _14013) * _9834) * fast::clamp(powr(1.019999980926513671875 - abs(_9985), 5.0), 0.0, 1.0));
                        break;
                    } while(false);
                    float3 _7792 = float3(_7758);
                    _14070 = mix(_8214, _3070._m9, _7792);
                    _14069 = mix(_14064, _3070._m10, _7792);
                    _14068 = _14010 * (1.0 - _7758);
                }
                else
                {
                    _14070 = _3070._m9;
                    _14069 = _3070._m10;
                    _14068 = float3(0.0);
                }
                bool _10352 = (_991._m7 & 112) != int(0u);
                bool _10356 = (_991._m7 & 8) != int(0u);
                bool _10359 = _991._m14 != 0;
                float3 _14083;
                float3 _14084;
                _14084 = _14069;
                _14083 = _14068;
                float3 _15262;
                float3 _15263;
                float _15317;
                float _14138;
                for (int _14082 = 0; _14082 < _317._m27; _14138 = _15317, _14084 = _15263, _14083 = _15262, _14082++)
                {
                    float3 _10379 = fast::normalize(_317._m2 * float4(_317._m29[_14082]._m0.xyz, 0.0)).xyz;
                    float _10383 = dot(_10379, _13988);
                    float _14106;
                    if ((_10352 || _10356) || _10359)
                    {
                        _14106 = abs(_10383);
                    }
                    else
                    {
                        _14106 = fast::max(0.0, _10383);
                    }
                    if (_14106 <= 0.0)
                    {
                        _15317 = _14138;
                        _15263 = _14084;
                        _15262 = _14083;
                        continue;
                    }
                    float _14155;
                    if (_317._m29[_14082]._m5 > 0.0)
                    {
                        float _10498 = mix(1.0, _1545.sample(_1545Smplr, (((_3070._m0.xy + (_317._m41.xy * (_317._m41.z - _3070._m0.z))) - _317._m40.xy) * _317._m40.zw), level(0.0)).x, _317._m29[_14082]._m5 * fast::clamp(fma(-(_3070._m0.z - _317._m41.z), _317._m41.w, 1.0), 0.0, 1.0));
                        if (_10498 <= 0.0)
                        {
                            _15317 = _14138;
                            _15263 = _14084;
                            _15262 = _14083;
                            continue;
                        }
                        _14155 = _10498;
                    }
                    else
                    {
                        _14155 = 1.0;
                    }
                    float3 _10419 = fast::normalize(_3070._m1);
                    float _14133;
                    do
                    {
                        if (_317._m29[_14082]._m3 == 0)
                        {
                            _14133 = 1.0;
                            break;
                        }
                        float2 _10550 = float2(1.0) / float2(int3(_1660.get_width(), _1660.get_height(), _1660.get_array_size()).xy);
                        bool _14125;
                        float _14134;
                        int _14109 = 0;
                        for (;;)
                        {
                            if (_14109 < _317._m29[_14082]._m3)
                            {
                                int _10633 = _14109 / 4;
                                int _10635 = spvSMod(_14109, 4);
                                float4 _10651 = _317._m29[_14082]._m7[_14109] * float4(_3070._m0 + (_10419 * _317._m29[_14082]._m2[_10633][_10635]), 1.0);
                                float _10655 = fma(_10651.x, 0.5, 0.5);
                                float _10659 = fma(-_10651.y, 0.5, 0.5);
                                float _10661 = _10651.z;
                                float3 _10662 = float3(_10655, _10659, _10661);
                                float _15415 = -_10550.x;
                                float _10679 = fma(_15415, 2.0, fast::min(fast::min(_10655, _10659), fast::min(1.0 - _10655, 1.0 - _10659)));
                                if (!(_10679 >= 0.0))
                                {
                                    _14109++;
                                    continue;
                                }
                                float _10727 = float(_317._m29[_14082]._m4 + _14109);
                                int _14110;
                                float _14111;
                                _14111 = 0.0;
                                _14110 = -1;
                                float _14132;
                                for (; _14110 <= 1; _14111 = _14132, _14110++)
                                {
                                    _14132 = _14111;
                                    for (int _14130 = -1; _14130 <= 1; )
                                    {
                                        float4 _10754 = float4(fma(float2(float(_14110), float(_14130)), _10550, _10662.xy), _10727, _10661);
                                        _14132 += spvDepthCast(_1660).sample_compare(_1660Smplr, _10754.xy, uint(rint(_10754.z)), _10661);
                                        _14130++;
                                        continue;
                                    }
                                }
                                float _10768 = _14111 * 0.111111111938953399658203125;
                                int _10699 = _14109 + 1;
                                bool _10705 = _317._m29[_14082]._m6 > 0.0;
                                float _14112;
                                if ((_10699 == _317._m29[_14082]._m3) && _10705)
                                {
                                    _14112 = mix(1.0, _10768, fast::clamp(_10679 / _317._m29[_14082]._m6, 0.0, 1.0));
                                }
                                else
                                {
                                    _14112 = _10768;
                                }
                                float _10575 = _10679 * 10.0;
                                bool _10577 = _10575 < 1.0;
                                bool _10584;
                                if (_10577)
                                {
                                    _10584 = _10699 < _317._m29[_14082]._m3;
                                }
                                else
                                {
                                    _10584 = _10577;
                                }
                                float _14122;
                                if (_10584)
                                {
                                    float4 _10793 = _317._m29[_14082]._m7[_10699] * float4(_3070._m0 + (_10419 * _317._m29[_14082]._m2[_10699 / 4][spvSMod(_10699, 4)]), 1.0);
                                    float _10797 = fma(_10793.x, 0.5, 0.5);
                                    float _10801 = fma(-_10793.y, 0.5, 0.5);
                                    float _10803 = _10793.z;
                                    float3 _10804 = float3(_10797, _10801, _10803);
                                    float _10821 = fma(_15415, 2.0, fast::min(fast::min(_10797, _10801), fast::min(1.0 - _10797, 1.0 - _10801)));
                                    float _14123;
                                    if (_10821 >= 0.0)
                                    {
                                        float _10869 = float(_317._m29[_14082]._m4 + _10699);
                                        int _14117;
                                        float _14118;
                                        _14118 = 0.0;
                                        _14117 = -1;
                                        float _14129;
                                        for (; _14117 <= 1; _14118 = _14129, _14117++)
                                        {
                                            _14129 = _14118;
                                            for (int _14127 = -1; _14127 <= 1; )
                                            {
                                                float4 _10896 = float4(fma(float2(float(_14117), float(_14127)), _10550, _10804.xy), _10869, _10803);
                                                _14129 += spvDepthCast(_1660).sample_compare(_1660Smplr, _10896.xy, uint(rint(_10896.z)), _10803);
                                                _14127++;
                                                continue;
                                            }
                                        }
                                        float _10910 = _14118 * 0.111111111938953399658203125;
                                        float _14119;
                                        if (((_14109 + 2) == _317._m29[_14082]._m3) && _10705)
                                        {
                                            _14119 = mix(1.0, _10910, fast::clamp(_10821 / _317._m29[_14082]._m6, 0.0, 1.0));
                                        }
                                        else
                                        {
                                            _14119 = _10910;
                                        }
                                        _14123 = mix(_14119, _14112, _10575);
                                    }
                                    else
                                    {
                                        float _14124;
                                        if (_10705)
                                        {
                                            _14124 = mix(1.0, _14112, _10575);
                                        }
                                        else
                                        {
                                            _14124 = _14112;
                                        }
                                        _14123 = _14124;
                                    }
                                    _14122 = _14123;
                                }
                                else
                                {
                                    _14122 = _14112;
                                }
                                _14134 = _14122;
                                _14125 = true;
                                break;
                            }
                            else
                            {
                                _14134 = _14138;
                                _14125 = false;
                                break;
                            }
                        }
                        if (_14125)
                        {
                            _14133 = _14134;
                            break;
                        }
                        _14133 = 1.0;
                        break;
                    } while(false);
                    float _10425 = _14155 * _14133;
                    if (_10425 <= 0.0)
                    {
                        _15317 = _14133;
                        _15263 = _14084;
                        _15262 = _14083;
                        continue;
                    }
                    float3 _10930 = (_317._m29[_14082]._m1.xyz * _317._m29[_14082]._m1.w) * _317._m13;
                    float3 _10943 = powr(fast::max(mix(float3(dot(_10930, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _10930, float3(_317._m14)), float3(0.0)), float3(2.2000000476837158203125));
                    _15317 = _14133;
                    _15263 = _14084 + ((_10943 * _14106) * _10425);
                    _15262 = _14083 + (((_10943 * _10425) * _13987.xyz) * powr(fast::max(0.0, dot(fast::normalize(_10379 + _3075), _13988)), _13987.w));
                }
                float4 _3361 = out.m_3064;
                float3 _10991 = powr(fast::max(fma(powr(fast::max(_3361.xyz, float3(0.0)), float3(2.2000000476837158203125)), mix(float3(1.0), (_14070 * fma(-in.m_3026, _317._m16, 1.0)) + _14084, float3(_991._m19)), _14083 * _991._m19), float3(0.0)), float3(0.4545454680919647216796875));
                out.m_3064.x = _10991.x;
                out.m_3064.y = _10991.y;
                out.m_3064.z = _10991.z;
            }
            if ((_991._m14 & 262144) == 262144)
            {
                float4 _3387 = out.m_3064;
                float3 _3389 = _3387.xyz + (_13866.xyz * _991._m20);
                out.m_3064.x = _3389.x;
                out.m_3064.y = _3389.y;
                out.m_3064.z = _3389.z;
            }
            float4 _3397 = out.m_3064;
            float _11082 = _317._m6.w * _317._m34;
            float3 _11157 = -(transpose(float3x3(_317._m2[0].xyz, _317._m2[1].xyz, _317._m2[2].xyz)) * _317._m2[3].xyz);
            float _11109 = _11157.z;
            float _11113 = fast::min(_11109, _3070._m0.z);
            float _11117 = fast::max(_11109, _3070._m0.z);
            float _11120 = _11117 - _11113;
            float _14088;
            if (_11120 > 1.0)
            {
                _14088 = fma(_317._m37, exp((-fast::max(fast::max(_11113, _317._m35) - _317._m35, 0.0)) / _317._m37) - exp((-fast::max(fast::max(_11117, _317._m35) - _317._m35, 0.0)) / _317._m37), fast::min(_11117, _317._m35) - fast::min(_11113, _317._m35)) / _11120;
            }
            else
            {
                _14088 = exp((-fast::max(fma(0.5, _11113 + _11117, -_317._m35), 0.0)) / _317._m37);
            }
            float _11095 = smoothstep(_317._m7.x, fast::max(_317._m7.y, _317._m7.x + 1.0), _3080 * mix(_14088, 1.0, _317._m36));
            float _14093;
            do
            {
                if (_317._m6.w <= 0.0)
                {
                    _14093 = 0.0;
                    break;
                }
                float _14089;
                do
                {
                    if (_317._m28.y <= 0.0)
                    {
                        _14089 = 0.0;
                        break;
                    }
                    _14089 = smoothstep(_317._m28.x, fast::max(_317._m28.y, _317._m28.x + 1.0), distance(_11157, _3070._m0));
                    break;
                } while(false);
                float _14092;
                do
                {
                    if (_317._m7.w <= 0.0)
                    {
                        _14092 = 0.0;
                        break;
                    }
                    float _14091;
                    _14091 = 0.0;
                    for (int _14090 = 0; _14090 < 16; )
                    {
                        float2 _11324 = mix(_11157.xy, _3070._m0.xy, float2((float(_14090) + 0.5) * 0.0625));
                        float2 _11335 = fast::min(_11324 - _317._m8.xy, _317._m8.zw - _11324);
                        _14091 += (1.0 - smoothstep(0.0, _317._m7.w, fast::min(_11335.x, _11335.y)));
                        _14090++;
                        continue;
                    }
                    _14092 = 1.0 - exp(-(((_14091 * 0.375) * distance(_11157.xy, _3070._m0.xy)) / _317._m7.w));
                    break;
                } while(false);
                _14093 = _317._m6.w * fast::max(_14089, _14092);
                break;
            } while(false);
            float _14100;
            if ((_991._m14 & 16777216) == 16777216)
            {
                _14100 = 1.0 - smoothstep(_991._m24, _991._m25, _3080);
            }
            else
            {
                _14100 = 1.0;
            }
            float4 _14105;
            if (_991._m26 < 0.0)
            {
                if (_14100 < 0.5)
                {
                    discard_fragment();
                }
                float3 _11033 = mix(_3397.xyz, _317._m6.xyz, float3(_11082 * _11095));
                float4 _13839 = _3397;
                _13839.x = _11033.x;
                _13839.y = _11033.y;
                _13839.z = _11033.z;
                float3 _11375 = fast::normalize(_3070._m0 - _11157);
                float4 _11409 = _890.sample(_890Smplr, float3(-_11375.x, _11375.yz));
                float _11432 = fast::max(dot(_11375, _317._m31.xyz), 0.0);
                float _11436 = 1.0 - abs(_11375.z);
                float _14102;
                do
                {
                    if (_317._m7.z <= 0.0)
                    {
                        _14102 = 0.0;
                        break;
                    }
                    float3 _11491 = fast::normalize(_11375);
                    float _11493 = _11491.z;
                    float _14101;
                    if (_11493 > 0.0)
                    {
                        _14101 = fast::clamp(fma(_317._m37, exp((-fast::max(fast::max(_11109, _317._m35) - _317._m35, 0.0)) / _317._m37), fast::max(_317._m35 - _11109, 0.0)) / (_11493 * _317._m7.y), 0.0, 1.0);
                    }
                    else
                    {
                        _14101 = 1.0;
                    }
                    _14102 = (_11082 * (1.0 - smoothstep(0.0, _317._m7.z, _11493))) * mix(_14101, 1.0, _317._m36);
                    break;
                } while(false);
                float3 _11046 = mix(_13839.xyz, mix(fma(_11409.xyz, _317._m30.xyz, _317._m33.xyz * fma((((_11432 * _11432) * _11432) * _11432) * _11436, _11436, 0.5 * powr(_11432, 64.0))), _317._m6.xyz, float3(fast::max(_14102, _317._m6.w * _317._m30.w))), float3(_14093));
                float4 _13852 = _13839;
                _13852.x = _11046.x;
                _13852.y = _11046.y;
                _13852.z = _11046.z;
                _14105 = _13852;
            }
            else
            {
                _14105 = mix(float4(_991._m26, _991._m26, _991._m26, _991._m27), _3397, float4((fma(-_11082, _11095, 1.0) * (1.0 - _14093)) * _14100));
            }
            out.m_3064 = _14105;
        }
        if (_317._m26 == 1)
        {
            float3 _14768;
            do
            {
                int3 _11620 = clamp(int3(floor(fma(_3070._m0 - _317._m5._m0.xyz, float3(0.03125), float3(0.001000000047497451305389404296875)))), int3(0), int3(_317._m5._m3.xyz) - int3(1));
                int _11647 = (((((_11620.z * int(_317._m5._m3.y)) + _11620.y) * int(_317._m5._m3.x)) + _11620.x) * 2) + 1;
                if (_1278._m0[_11647] < 3)
                {
                    _14768 = float3(0.0, 0.20000000298023223876953125, 1.0);
                    break;
                }
                else
                {
                    if (_1278._m0[_11647] < 6)
                    {
                        _14768 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                        break;
                    }
                    else
                    {
                        if (_1278._m0[_11647] < 9)
                        {
                            _14768 = float3(1.0, 0.60000002384185791015625, 0.0);
                            break;
                        }
                    }
                }
                _14768 = float3(1.0, 0.100000001490116119384765625, 0.0);
                break;
            } while(false);
            out.m_3064.x = _14768.x;
            out.m_3064.y = _14768.y;
            out.m_3064.z = _14768.z;
        }
        break;
    } while(false);
    return out;
}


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

struct _257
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

struct _319
{
    float4 _m0;
    float4 _m1;
    float4 _m2;
    float4 _m3;
};

struct _324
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

struct _326
{
    int4 _m0;
    float4x4 _m1;
    float4x4 _m2;
    float4x4 _m3;
    float4x4 _m4;
    _319 _m5;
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
    _324 _m29[2];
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
    float4x4 _m42;
    float4 _m43;
};

struct _1000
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

struct _1328
{
    int _m0[1];
};

struct _1345
{
    int _m0[1];
};

struct _2931
{
    float4 _m0;
    float4 _m1;
    float2 _m2;
};

struct _2933
{
    int _m0;
    _2931 _m1[1];
};

struct _2963
{
    int _m0;
    _2931 _m1[1];
};

struct _2970
{
    uint4 _m0[4];
    float _m1;
};

constant float _15456 = {};
constant float4 _17525 = {};

constant spvUnsafeArray<float2, 16> _2551 = spvUnsafeArray<float2, 16>({ float2(0.2770744860172271728515625, 0.69514548778533935546875), float2(-0.59327852725982666015625, -0.1203283965587615966796875), float2(0.449474990367889404296875, 0.246909797191619873046875), float2(-0.1460638940334320068359375, -0.5679666996002197265625), float2(0.64004981517791748046875, -0.407194793224334716796875), float2(-0.3631913959980010986328125, 0.79357779026031494140625), float2(0.124885700643062591552734375, -0.897523820400238037109375), float2(-0.7720317840576171875, 0.443845808506011962890625), float2(0.88518059253692626953125, 0.1653372943401336669921875), float2(-0.52380120754241943359375, -0.726029574871063232421875), float2(0.3642682135105133056640625, 0.596805393695831298828125), float2(-0.833170115947723388671875, -0.33283460140228271484375), float2(0.552725970745086669921875, -0.698580920696258544921875), float2(-0.24071229994297027587890625, 0.3153156936168670654296875), float2(0.72694051265716552734375, -0.14306400716304779052734375), float2(-0.64446747303009033203125, 0.64446747303009033203125) });

struct main0_out
{
    float4 m_3443 [[color(0)]];
    float m_3401 [[color(1)]];
};

struct main0_in
{
    float3 m_3449_m0 [[user(locn0)]];
    float3 m_3449_m1 [[user(locn1)]];
    float3 m_3449_m2 [[user(locn2)]];
    float3 m_3449_m3 [[user(locn3)]];
    float3 m_3449_m4 [[user(locn4)]];
    float3 m_3449_m5 [[user(locn5)]];
    float2 m_3449_m6 [[user(locn6)]];
    float3 m_3449_m7 [[user(locn7)]];
    float4 m_3449_m8 [[user(locn8)]];
    float3 m_3449_m9 [[user(locn9)]];
    float3 m_3449_m10 [[user(locn10)]];
    float m_3449_m11 [[user(locn11)]];
    float m_3382 [[user(locn13)]];
};

fragment main0_out main0(main0_in in [[stage_in]], constant _326& _328 [[buffer(0)]], constant _2970& _2972 [[buffer(1)]], constant _1000& _1002 [[buffer(2)]], const device _2933& _2935 [[buffer(3)]], const device _2963& _2965 [[buffer(4)]], const device _1328& _1330 [[buffer(5)]], const device _1345& _1347 [[buffer(6)]], texture2d_array<float> _978 [[texture(0)]], depth2d<float> _2284 [[texture(1)]], depth2d<float> _2295 [[texture(2)]], depth2d<float> _2306 [[texture(3)]], depth2d<float> _2317 [[texture(4)]], depth2d<float> _2328 [[texture(5)]], depth2d<float> _2335 [[texture(6)]], texture3d<float> _1404 [[texture(7)]], texture3d<float> _1419 [[texture(8)]], texturecube<float> _901 [[texture(9)]], texture2d<float> _1117 [[texture(10)]], texture2d<float> _1121 [[texture(11)]], depth2d_array<float> _1854 [[texture(12)]], texture2d<float> _1739 [[texture(13)]], texture2d<float> _1487 [[texture(14)]], sampler _978Smplr [[sampler(0)]], sampler _2284Smplr [[sampler(1)]], sampler _2295Smplr [[sampler(2)]], sampler _2306Smplr [[sampler(3)]], sampler _2317Smplr [[sampler(4)]], sampler _2328Smplr [[sampler(5)]], sampler _2335Smplr [[sampler(6)]], sampler _1404Smplr [[sampler(7)]], sampler _1419Smplr [[sampler(8)]], sampler _901Smplr [[sampler(9)]], sampler _1117Smplr [[sampler(10)]], sampler _1121Smplr [[sampler(11)]], sampler _1854Smplr [[sampler(12)]], sampler _1739Smplr [[sampler(13)]], sampler _1487Smplr [[sampler(14)]], float4 gl_FragCoord [[position]])
{
    main0_out out = {};
    _257 _3449 = {};
    _3449._m0 = in.m_3449_m0;
    _3449._m1 = in.m_3449_m1;
    _3449._m2 = in.m_3449_m2;
    _3449._m3 = in.m_3449_m3;
    _3449._m4 = in.m_3449_m4;
    _3449._m5 = in.m_3449_m5;
    _3449._m6 = in.m_3449_m6;
    _3449._m7 = in.m_3449_m7;
    _3449._m8 = in.m_3449_m8;
    _3449._m9 = in.m_3449_m9;
    _3449._m10 = in.m_3449_m10;
    _3449._m11 = in.m_3449_m11;
    do
    {
        out.m_3401 = gl_FragCoord.z;
        bool _3406 = _2972._m1 > 0.0;
        bool _3416;
        if (_3406)
        {
            _3416 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy, float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) < _2972._m1;
        }
        else
        {
            _3416 = _3406;
        }
        if (_3416)
        {
            discard_fragment();
        }
        bool _3422 = _2972._m1 < 0.0;
        bool _3433;
        if (_3422)
        {
            _3433 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy, float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) >= (1.0 + _2972._m1);
        }
        else
        {
            _3433 = _3422;
        }
        if (_3433)
        {
            discard_fragment();
        }
        if (_328._m25 != 0)
        {
            out.m_3443 = float4(1.0);
            break;
        }
        float3 _3454 = fast::normalize(-_3449._m2);
        float _3459 = length(_3449._m2);
        bool _3469 = _1002._m14 == 0;
        if (_3469)
        {
            float3 _3890 = float3(_3449._m6, 0.0);
            float4 _3891 = _978.sample(_978Smplr, _3890.xy, uint(rint(_3890.z)));
            float4 _16315;
            do
            {
                if (int3(_978.get_width(), _978.get_height(), _978.get_array_size()).z < 4)
                {
                    _16315 = float4(0.0);
                    break;
                }
                float3 _3908 = float3(_3449._m6, 3.0);
                _16315 = _978.sample(_978Smplr, _3908.xy, uint(rint(_3908.z)));
                break;
            } while(false);
            float3 _3489 = _3891.xyz * (1.0 - _16315.w);
            _3891.x = _3489.x;
            _3891.y = _3489.y;
            _3891.z = _3489.z;
            float3 _3508 = _3891.xyz + ((_1002._m31[0] * _16315.x).xyz * _16315.w);
            float4 _14826 = _3891;
            _14826.x = _3508.x;
            _14826.y = _3508.y;
            _14826.z = _3508.z;
            float3 _3527 = _14826.xyz + ((_1002._m31[1] * _16315.y).xyz * _16315.w);
            float4 _14834 = _14826;
            _14834.x = _3527.x;
            _14834.y = _3527.y;
            _14834.z = _3527.z;
            float3 _3546 = _14834.xyz + ((_1002._m31[2] * _16315.z).xyz * _16315.w);
            float4 _14842 = _14834;
            _14842.x = _3546.x;
            _14842.y = _3546.y;
            _14842.z = _3546.z;
            float4 _16319;
            if (_328._m26 == 2)
            {
                float3 _16317;
                do
                {
                    int3 _3971 = clamp(int3(floor(((_3449._m0 - _328._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_328._m5._m3.xyz) - int3(1));
                    int _3998 = (((((_3971.z * int(_328._m5._m3.y)) + _3971.y) * int(_328._m5._m3.x)) + _3971.x) * 2) + 1;
                    if (_1330._m0[_3998] < 3)
                    {
                        _16317 = float3(0.0, 0.20000000298023223876953125, 1.0);
                        break;
                    }
                    else
                    {
                        if (_1330._m0[_3998] < 6)
                        {
                            _16317 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                            break;
                        }
                        else
                        {
                            if (_1330._m0[_3998] < 9)
                            {
                                _16317 = float3(1.0, 0.60000002384185791015625, 0.0);
                                break;
                            }
                        }
                    }
                    _16317 = float3(1.0, 0.100000001490116119384765625, 0.0);
                    break;
                } while(false);
                float3 _3920 = _16317 * (0.5 + dot(_14842.xyz, float3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625)));
                float4 _14851 = _14842;
                _14851.x = _3920.x;
                _14851.y = _3920.y;
                _14851.z = _3920.z;
                _16319 = _14851;
            }
            else
            {
                _16319 = _14842;
            }
            out.m_3443 = _16319 * _3449._m8;
            float _4043 = fast::clamp((_3459 - _328._m17) * 0.0078125, 0.0, 1.0);
            float3 _16442;
            float3 _16443;
            float3 _16448;
            if (_4043 < 1.0)
            {
                float4 _16370;
                float3 _16371;
                if ((_1002._m14 & 131072) == 131072)
                {
                    _16371 = fast::normalize(_3449._m3);
                    _16370 = float4(_16319.xyz, powr(1.0 + _1002._m11, 4.0));
                }
                else
                {
                    float3 _4175 = float3(_3449._m6, 1.0);
                    float3 _4186 = float3(_1002._m9, _1002._m9, 1.0);
                    float3 _4210 = float3(_3449._m6, 2.0);
                    float4 _4211 = _978.sample(_978Smplr, _4210.xy, uint(rint(_4210.z)));
                    float2 _4243;
                    _4243.x = _978.calculate_clamped_lod(_978Smplr, _3449._m6);
                    _4243.y = _978.calculate_unclamped_lod(_978Smplr, _3449._m6);
                    float _4265 = powr(1.0 + (_1002._m11 * _4211.w), 4.0);
                    _16371 = fast::normalize(float3x3(_3449._m4, _3449._m5, _3449._m3) * (((_978.sample(_978Smplr, _4175.xy, uint(rint(_4175.z))).xyz * 2.0) - float3(1.0)) * _4186));
                    _16370 = float4(_4211.xyz * _1002._m10, _4265 * fast::min(1.0 / (1.0 + (_4265 * ((1.0 / fast::clamp(length(((_978.sample(_978Smplr, _4175.xy, uint(rint(_4175.z)), level(0.0)).xyz * 2.0) - float3(1.0)) * _4186), 0.0, 1.0)) - 1.0))), 1.0 / (1.0 + (_4265 * ((1.0 / fast::clamp(length(((_978.sample(_978Smplr, _4175.xy, uint(rint(_4175.z)), level(fast::max(1.0, _4243.x))).xyz * 2.0) - float3(1.0)) * _4186), 0.0, 1.0)) - 1.0)))));
                }
                float3 _4317 = powr(fast::max(_16370.xyz, float3(0.0)), float3(2.2000000476837158203125));
                float4 _14866;
                _14866.x = _4317.x;
                _14866.y = _4317.y;
                _14866.z = _4317.z;
                float _4325 = fract(sin(dot(_3449._m0, float3(12.98980045318603515625, 78.233001708984375, 45.16400146484375))) * 43758.546875) * 6.28318500518798828125;
                float _4055 = sin(_4325);
                float _4057 = cos(_4325);
                float3 _4440 = fast::normalize(_3449._m1);
                float _4461 = 0.5 * _4440.z;
                float4 _4499 = _1419.sample(_1419Smplr, _3449._m7);
                float4 _4506 = _1419.sample(_1419Smplr, _3449._m7);
                float _4471 = fast::max(0.25, _4499.y) * (1.0 - (_4506.x * _328._m16));
                float3 _16373;
                _16373 = float3(0.0);
                for (int _16372 = 0; _16372 < _328._m27; )
                {
                    float3 _4559 = (_328._m29[_16372]._m1.xyz * _328._m29[_16372]._m1.w) * _328._m13;
                    _16373 += (powr(fast::max(mix(float3(dot(_4559, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _4559, float3(_328._m14)), float3(0.0)), float3(2.2000000476837158203125)) * fast::max(_328._m29[_16372]._m0.z, 0.0));
                    _16372++;
                    continue;
                }
                float3 _4494 = (powr(fast::max((powr(float3(2.0) + _901.sample(_901Smplr, _4440, level(6.0)).xyz, float3(2.0)) * float3(_328._m12)) * _4471, float3(0.0)), float3(2.2000000476837158203125)) * mix(0.5, 1.0, 0.5 + _4461)) + (((_16373 * float3(0.1500000059604644775390625, 0.1599999964237213134765625, 0.0900000035762786865234375)) * powr(fast::max(float3(_4471), float3(0.0)), float3(2.2000000476837158203125))) * (0.5 - _4461));
                float3 _16385;
                float3 _16388;
                if (_328._m23 == 0)
                {
                    int3 _4600 = clamp(int3(floor(((_3449._m0 - _328._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_328._m5._m3.xyz) - int3(1));
                    int _4621 = ((((_4600.z * int(_328._m5._m3.y)) + _4600.y) * int(_328._m5._m3.x)) + _4600.x) * 2;
                    int _4627 = _4621 + 1;
                    float3 _16386;
                    float3 _16389;
                    _16389 = float3(0.0);
                    _16386 = float3(0.0);
                    float3 _17067;
                    float3 _17068;
                    for (int _16374 = 0; _16374 < _1330._m0[_4627]; _16389 = _17068, _16386 = _17067, _16374++)
                    {
                        int _4370 = _1330._m0[_4621] + _16374;
                        do
                        {
                            float3 _4664 = _2935._m1[_1347._m0[_4370]]._m0.xyz - _3449._m0;
                            float _4673 = fast::clamp(1.0 - (length(_4664) / _2935._m1[_1347._m0[_4370]]._m0.w), 0.0, 1.0);
                            if (_4673 <= 0.0)
                            {
                                _17068 = _16389;
                                _17067 = _16386;
                                break;
                            }
                            float3 _4687 = fast::normalize(_328._m2 * float4(_4664, 0.0)).xyz;
                            float _4702 = dot(_4687, _16371);
                            float _16915;
                            if ((((_1002._m7 & 112) != int(0u)) || ((_1002._m7 & 8) != int(0u))) || (_1002._m14 != 0))
                            {
                                _16915 = abs(_4702);
                            }
                            else
                            {
                                _16915 = fast::max(0.0, _4702);
                            }
                            if ((_4673 * _16915) <= 0.0)
                            {
                                _17068 = _16389;
                                _17067 = _16386;
                                break;
                            }
                            float3 _4774 = (_2935._m1[_1347._m0[_4370]]._m1.xyz * _2935._m1[_1347._m0[_4370]]._m1.w) * _328._m13;
                            float3 _4787 = powr(fast::max(mix(float3(dot(_4774, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _4774, float3(_328._m14)) * _4673, float3(0.0)), float3(2.2000000476837158203125));
                            float _16973;
                            do
                            {
                                if (_2935._m1[_1347._m0[_4370]]._m2.x < 0.0)
                                {
                                    _16973 = 1.0;
                                    break;
                                }
                                float2 _4850 = float2(int2(_2284.get_width(), _2284.get_height()));
                                float2 _4857 = _2935._m1[_1347._m0[_4370]]._m2 / _4850;
                                float3 _4867 = _3449._m0 - _2935._m1[_1347._m0[_4370]]._m0.xyz;
                                float _4879 = ((_2935._m1[_1347._m0[_4370]]._m0.w * 3.0) * (length(_4867) / _2935._m1[_1347._m0[_4370]]._m0.w)) * 0.004999999888241291046142578125;
                                float3 _4901 = (_3449._m0 + ((_3449._m1 * _4879) * (1.0 - fast::max(dot(_3449._m1, fast::normalize(-_4867)), 0.0)))) - _2935._m1[_1347._m0[_4370]]._m0.xyz;
                                float _4907 = length(_4901) / _2935._m1[_1347._m0[_4370]]._m0.w;
                                float3 _5038 = abs(_4901);
                                float _5040 = _5038.x;
                                float _5042 = _5038.y;
                                bool _5043 = _5040 >= _5042;
                                bool _5051;
                                if (_5043)
                                {
                                    _5051 = _5040 >= _5038.z;
                                }
                                else
                                {
                                    _5051 = _5043;
                                }
                                int _16918;
                                if (_5051)
                                {
                                    _16918 = (_4901.x > 0.0) ? 0 : 1;
                                }
                                else
                                {
                                    bool _5077 = _5042 >= _5040;
                                    bool _5085;
                                    if (_5077)
                                    {
                                        _5085 = _5042 >= _5038.z;
                                    }
                                    else
                                    {
                                        _5085 = _5077;
                                    }
                                    int _16920;
                                    if (_5085)
                                    {
                                        _16920 = (_4901.y > 0.0) ? 2 : 3;
                                    }
                                    else
                                    {
                                        _16920 = (_4901.z > 0.0) ? 4 : 5;
                                    }
                                    _16918 = _16920;
                                }
                                float3 _16923;
                                float3 _16928;
                                if (_16918 == 0)
                                {
                                    _16928 = float3(0.0, -1.0, 0.0);
                                    _16923 = float3(0.0, 0.0, -1.0);
                                }
                                else
                                {
                                    float3 _16924;
                                    float3 _16929;
                                    if (_16918 == 1)
                                    {
                                        _16929 = float3(0.0, -1.0, 0.0);
                                        _16924 = float3(0.0, 0.0, 1.0);
                                    }
                                    else
                                    {
                                        float3 _16925;
                                        float3 _16930;
                                        if (_16918 == 2)
                                        {
                                            _16930 = float3(0.0, 0.0, 1.0);
                                            _16925 = float3(1.0, 0.0, 0.0);
                                        }
                                        else
                                        {
                                            bool _5149 = _16918 == 3;
                                            float3 _16926;
                                            if (_5149)
                                            {
                                                _16926 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                _16926 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_16918 == 4));
                                            }
                                            _16930 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_5149));
                                            _16925 = _16926;
                                        }
                                        _16929 = _16930;
                                        _16924 = _16925;
                                    }
                                    _16928 = _16929;
                                    _16923 = _16924;
                                }
                                float2 _4919 = float2(0.5) / _4850;
                                float2 _4922 = _4857 + _4919;
                                float2 _4928 = (_4857 + float2(0.03125)) - _4919;
                                float _4935 = _4673 * fast::clamp(1.0 - (_3459 * 0.00048828125), 0.0, 1.0);
                                int _16933;
                                if (_4935 > 0.300000011920928955078125)
                                {
                                    _16933 = 1;
                                }
                                else
                                {
                                    _16933 = (_4935 > 0.100000001490116119384765625) ? 2 : 4;
                                }
                                int _4948 = max(1, (_328._m18 / _16933));
                                float _16935;
                                _16935 = 0.0;
                                float _5022;
                                for (int _16934 = 0; _16934 < _4948; _16935 = _5022, _16934++)
                                {
                                    float3 _4994 = _4901 + (((_16923 * ((_4057 * _2551[_16934].x) - (_4055 * _2551[_16934].y))) - (_16928 * ((_4055 * _2551[_16934].x) + (_4057 * _2551[_16934].y)))) * _4879);
                                    float3 _5166 = abs(_4994);
                                    float _5168 = _5166.x;
                                    float _5170 = _5166.y;
                                    bool _5171 = _5168 >= _5170;
                                    bool _5179;
                                    if (_5171)
                                    {
                                        _5179 = _5168 >= _5166.z;
                                    }
                                    else
                                    {
                                        _5179 = _5171;
                                    }
                                    float _16936;
                                    float _16941;
                                    float _16946;
                                    int _16951;
                                    if (_5179)
                                    {
                                        bool _5185 = _4994.x > 0.0;
                                        float _16937;
                                        if (_5185)
                                        {
                                            _16937 = -_4994.z;
                                        }
                                        else
                                        {
                                            _16937 = _4994.z;
                                        }
                                        _16951 = _5185 ? 0 : 1;
                                        _16946 = _5168;
                                        _16941 = -_4994.y;
                                        _16936 = _16937;
                                    }
                                    else
                                    {
                                        bool _5205 = _5170 >= _5168;
                                        bool _5213;
                                        if (_5205)
                                        {
                                            _5213 = _5170 >= _5166.z;
                                        }
                                        else
                                        {
                                            _5213 = _5205;
                                        }
                                        float _16938;
                                        float _16943;
                                        float _16948;
                                        int _16953;
                                        if (_5213)
                                        {
                                            bool _5219 = _4994.y > 0.0;
                                            float _16944;
                                            if (_5219)
                                            {
                                                _16944 = _4994.z;
                                            }
                                            else
                                            {
                                                _16944 = -_4994.z;
                                            }
                                            _16953 = _5219 ? 2 : 3;
                                            _16948 = _5170;
                                            _16943 = _16944;
                                            _16938 = _4994.x;
                                        }
                                        else
                                        {
                                            bool _5237 = _4994.z > 0.0;
                                            float _16940;
                                            if (_5237)
                                            {
                                                _16940 = _4994.x;
                                            }
                                            else
                                            {
                                                _16940 = -_4994.x;
                                            }
                                            _16953 = _5237 ? 4 : 5;
                                            _16948 = _5166.z;
                                            _16943 = -_4994.y;
                                            _16938 = _16940;
                                        }
                                        _16951 = _16953;
                                        _16946 = _16948;
                                        _16941 = _16943;
                                        _16936 = _16938;
                                    }
                                    float2 _5262 = (float2(_16936, _16941) / float2(2.0 * _16946)) + float2(0.5);
                                    _5262.y = 1.0 - _5262.y;
                                    float3 _5018 = float3(fast::clamp(_4857 + (_5262 * float2(0.03125)), _4922, _4928), _4907);
                                    float _16956;
                                    do
                                    {
                                        if (_16951 == 0)
                                        {
                                            _16956 = _2284.sample_compare(_2284Smplr, _5018.xy, _4907);
                                            break;
                                        }
                                        else
                                        {
                                            if (_16951 == 1)
                                            {
                                                _16956 = _2295.sample_compare(_2295Smplr, _5018.xy, _4907);
                                                break;
                                            }
                                            else
                                            {
                                                if (_16951 == 2)
                                                {
                                                    _16956 = _2306.sample_compare(_2306Smplr, _5018.xy, _4907);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_16951 == 3)
                                                    {
                                                        _16956 = _2317.sample_compare(_2317Smplr, _5018.xy, _4907);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_16951 == 4)
                                                        {
                                                            _16956 = _2328.sample_compare(_2328Smplr, _5018.xy, _4907);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            _16956 = _2335.sample_compare(_2335Smplr, _5018.xy, _4907);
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
                                    _5022 = _16935 + _16956;
                                }
                                _16973 = _16935 / float(_4948);
                                break;
                            } while(false);
                            if (_16973 <= 0.0)
                            {
                                _17068 = _16389;
                                _17067 = _16386;
                                break;
                            }
                            _17068 = _16389 + ((_4787 * _16915) * _16973);
                            _17067 = _16386 + (((_4787 * _16973) * _14866.xyz) * powr(fast::max(0.0, dot(fast::normalize(_4687 + _3454), _16371)), _16370.w));
                            break;
                        } while(false);
                    }
                    _16388 = _16389;
                    _16385 = _16386;
                }
                else
                {
                    _16388 = float3(0.0);
                    _16385 = float3(0.0);
                }
                float3 _16384;
                float3 _16387;
                _16387 = _16388;
                _16384 = _16385;
                spvUnsafeArray<uint4, 4> _4338;
                float3 _17260;
                float3 _17261;
                for (int _16375 = 0; _16375 < _2965._m0; _16387 = _17261, _16384 = _17260, _16375++)
                {
                    _4338[0] = _2972._m0[0u];
                    _4338[1] = _2972._m0[1u];
                    _4338[2] = _2972._m0[2u];
                    _4338[3] = _2972._m0[3u];
                    if ((_4338[_16375 >> 7][(_16375 >> 5) & 3] & (1u << uint(_16375 & 31))) != 0u)
                    {
                        float3 _16887;
                        float3 _16888;
                        do
                        {
                            float3 _5388 = _2965._m1[_16375]._m0.xyz - _3449._m0;
                            float _5397 = fast::clamp(1.0 - (length(_5388) / _2965._m1[_16375]._m0.w), 0.0, 1.0);
                            if (_5397 <= 0.0)
                            {
                                _16888 = _16387;
                                _16887 = _16384;
                                break;
                            }
                            float3 _5411 = fast::normalize(_328._m2 * float4(_5388, 0.0)).xyz;
                            float _5426 = dot(_5411, _16371);
                            float _16735;
                            if ((((_1002._m7 & 112) != int(0u)) || ((_1002._m7 & 8) != int(0u))) || (_1002._m14 != 0))
                            {
                                _16735 = abs(_5426);
                            }
                            else
                            {
                                _16735 = fast::max(0.0, _5426);
                            }
                            if ((_5397 * _16735) <= 0.0)
                            {
                                _16888 = _16387;
                                _16887 = _16384;
                                break;
                            }
                            float3 _5498 = (_2965._m1[_16375]._m1.xyz * _2965._m1[_16375]._m1.w) * _328._m13;
                            float3 _5511 = powr(fast::max(mix(float3(dot(_5498, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _5498, float3(_328._m14)) * _5397, float3(0.0)), float3(2.2000000476837158203125));
                            float _16793;
                            do
                            {
                                if (_2965._m1[_16375]._m2.x < 0.0)
                                {
                                    _16793 = 1.0;
                                    break;
                                }
                                float2 _5574 = float2(int2(_2284.get_width(), _2284.get_height()));
                                float2 _5581 = _2965._m1[_16375]._m2 / _5574;
                                float3 _5591 = _3449._m0 - _2965._m1[_16375]._m0.xyz;
                                float _5603 = ((_2965._m1[_16375]._m0.w * 3.0) * (length(_5591) / _2965._m1[_16375]._m0.w)) * 0.004999999888241291046142578125;
                                float3 _5625 = (_3449._m0 + ((_3449._m1 * _5603) * (1.0 - fast::max(dot(_3449._m1, fast::normalize(-_5591)), 0.0)))) - _2965._m1[_16375]._m0.xyz;
                                float _5631 = length(_5625) / _2965._m1[_16375]._m0.w;
                                float3 _5762 = abs(_5625);
                                float _5764 = _5762.x;
                                float _5766 = _5762.y;
                                bool _5767 = _5764 >= _5766;
                                bool _5775;
                                if (_5767)
                                {
                                    _5775 = _5764 >= _5762.z;
                                }
                                else
                                {
                                    _5775 = _5767;
                                }
                                int _16738;
                                if (_5775)
                                {
                                    _16738 = (_5625.x > 0.0) ? 0 : 1;
                                }
                                else
                                {
                                    bool _5801 = _5766 >= _5764;
                                    bool _5809;
                                    if (_5801)
                                    {
                                        _5809 = _5766 >= _5762.z;
                                    }
                                    else
                                    {
                                        _5809 = _5801;
                                    }
                                    int _16740;
                                    if (_5809)
                                    {
                                        _16740 = (_5625.y > 0.0) ? 2 : 3;
                                    }
                                    else
                                    {
                                        _16740 = (_5625.z > 0.0) ? 4 : 5;
                                    }
                                    _16738 = _16740;
                                }
                                float3 _16743;
                                float3 _16748;
                                if (_16738 == 0)
                                {
                                    _16748 = float3(0.0, -1.0, 0.0);
                                    _16743 = float3(0.0, 0.0, -1.0);
                                }
                                else
                                {
                                    float3 _16744;
                                    float3 _16749;
                                    if (_16738 == 1)
                                    {
                                        _16749 = float3(0.0, -1.0, 0.0);
                                        _16744 = float3(0.0, 0.0, 1.0);
                                    }
                                    else
                                    {
                                        float3 _16745;
                                        float3 _16750;
                                        if (_16738 == 2)
                                        {
                                            _16750 = float3(0.0, 0.0, 1.0);
                                            _16745 = float3(1.0, 0.0, 0.0);
                                        }
                                        else
                                        {
                                            bool _5873 = _16738 == 3;
                                            float3 _16746;
                                            if (_5873)
                                            {
                                                _16746 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                _16746 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_16738 == 4));
                                            }
                                            _16750 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_5873));
                                            _16745 = _16746;
                                        }
                                        _16749 = _16750;
                                        _16744 = _16745;
                                    }
                                    _16748 = _16749;
                                    _16743 = _16744;
                                }
                                float2 _5643 = float2(0.5) / _5574;
                                float2 _5646 = _5581 + _5643;
                                float2 _5652 = (_5581 + float2(0.03125)) - _5643;
                                float _5659 = _5397 * fast::clamp(1.0 - (_3459 * 0.00048828125), 0.0, 1.0);
                                int _16753;
                                if (_5659 > 0.300000011920928955078125)
                                {
                                    _16753 = 1;
                                }
                                else
                                {
                                    _16753 = (_5659 > 0.100000001490116119384765625) ? 2 : 4;
                                }
                                int _5672 = max(1, (_328._m18 / _16753));
                                float _16755;
                                _16755 = 0.0;
                                float _5746;
                                for (int _16754 = 0; _16754 < _5672; _16755 = _5746, _16754++)
                                {
                                    float3 _5718 = _5625 + (((_16743 * ((_4057 * _2551[_16754].x) - (_4055 * _2551[_16754].y))) - (_16748 * ((_4055 * _2551[_16754].x) + (_4057 * _2551[_16754].y)))) * _5603);
                                    float3 _5890 = abs(_5718);
                                    float _5892 = _5890.x;
                                    float _5894 = _5890.y;
                                    bool _5895 = _5892 >= _5894;
                                    bool _5903;
                                    if (_5895)
                                    {
                                        _5903 = _5892 >= _5890.z;
                                    }
                                    else
                                    {
                                        _5903 = _5895;
                                    }
                                    float _16756;
                                    float _16761;
                                    float _16766;
                                    int _16771;
                                    if (_5903)
                                    {
                                        bool _5909 = _5718.x > 0.0;
                                        float _16757;
                                        if (_5909)
                                        {
                                            _16757 = -_5718.z;
                                        }
                                        else
                                        {
                                            _16757 = _5718.z;
                                        }
                                        _16771 = _5909 ? 0 : 1;
                                        _16766 = _5892;
                                        _16761 = -_5718.y;
                                        _16756 = _16757;
                                    }
                                    else
                                    {
                                        bool _5929 = _5894 >= _5892;
                                        bool _5937;
                                        if (_5929)
                                        {
                                            _5937 = _5894 >= _5890.z;
                                        }
                                        else
                                        {
                                            _5937 = _5929;
                                        }
                                        float _16758;
                                        float _16763;
                                        float _16768;
                                        int _16773;
                                        if (_5937)
                                        {
                                            bool _5943 = _5718.y > 0.0;
                                            float _16764;
                                            if (_5943)
                                            {
                                                _16764 = _5718.z;
                                            }
                                            else
                                            {
                                                _16764 = -_5718.z;
                                            }
                                            _16773 = _5943 ? 2 : 3;
                                            _16768 = _5894;
                                            _16763 = _16764;
                                            _16758 = _5718.x;
                                        }
                                        else
                                        {
                                            bool _5961 = _5718.z > 0.0;
                                            float _16760;
                                            if (_5961)
                                            {
                                                _16760 = _5718.x;
                                            }
                                            else
                                            {
                                                _16760 = -_5718.x;
                                            }
                                            _16773 = _5961 ? 4 : 5;
                                            _16768 = _5890.z;
                                            _16763 = -_5718.y;
                                            _16758 = _16760;
                                        }
                                        _16771 = _16773;
                                        _16766 = _16768;
                                        _16761 = _16763;
                                        _16756 = _16758;
                                    }
                                    float2 _5986 = (float2(_16756, _16761) / float2(2.0 * _16766)) + float2(0.5);
                                    _5986.y = 1.0 - _5986.y;
                                    float3 _5742 = float3(fast::clamp(_5581 + (_5986 * float2(0.03125)), _5646, _5652), _5631);
                                    float _16776;
                                    do
                                    {
                                        if (_16771 == 0)
                                        {
                                            _16776 = _2284.sample_compare(_2284Smplr, _5742.xy, _5631);
                                            break;
                                        }
                                        else
                                        {
                                            if (_16771 == 1)
                                            {
                                                _16776 = _2295.sample_compare(_2295Smplr, _5742.xy, _5631);
                                                break;
                                            }
                                            else
                                            {
                                                if (_16771 == 2)
                                                {
                                                    _16776 = _2306.sample_compare(_2306Smplr, _5742.xy, _5631);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_16771 == 3)
                                                    {
                                                        _16776 = _2317.sample_compare(_2317Smplr, _5742.xy, _5631);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_16771 == 4)
                                                        {
                                                            _16776 = _2328.sample_compare(_2328Smplr, _5742.xy, _5631);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            _16776 = _2335.sample_compare(_2335Smplr, _5742.xy, _5631);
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
                                    _5746 = _16755 + _16776;
                                }
                                _16793 = _16755 / float(_5672);
                                break;
                            } while(false);
                            if (_16793 <= 0.0)
                            {
                                _16888 = _16387;
                                _16887 = _16384;
                                break;
                            }
                            _16888 = _16387 + ((_5511 * _16735) * _16793);
                            _16887 = _16384 + (((_5511 * _16793) * _14866.xyz) * powr(fast::max(0.0, dot(fast::normalize(_5411 + _3454), _16371)), _16370.w));
                            break;
                        } while(false);
                        _17261 = _16888;
                        _17260 = _16887;
                    }
                    else
                    {
                        _17261 = _16387;
                        _17260 = _16384;
                    }
                }
                float3 _16438;
                do
                {
                    float4 _6162 = _1404.sample(_1404Smplr, _3449._m7);
                    float3 _6170 = ((_6162.xyz * 2.0) - float3(1.0)) * _328._m15;
                    float _6088 = length(_6170);
                    if (_6088 == 0.0)
                    {
                        _16438 = _16387;
                        break;
                    }
                    float _6114 = _6088 * ((dot(_3449._m3, fast::normalize(float3x3(_328._m2[0].xyz, _328._m2[1].xyz, _328._m2[2].xyz) * _6170)) < (-0.25)) ? 0.25 : 1.0);
                    if (_6114 == 0.0)
                    {
                        _16438 = _16387;
                        break;
                    }
                    float3 _6130 = (_3449._m0 * 0.0500000007450580596923828125) + float3(float(_328._m11) * 0.0005000000237487256526947021484375);
                    float3 _6185 = floor(_6130);
                    float3 _6188 = _6130 - _6185;
                    float3 _6196 = (_6188 * _6188) * (float3(3.0) - (_6188 * 2.0));
                    float3 _6270 = fract(_6185 * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6279 = _6270 + float3(dot(_6270, _6270.yxz + float3(19.1900005340576171875)));
                    float _6281 = _6279.x;
                    float _6283 = _6279.y;
                    float _6286 = _6279.z;
                    float3 _6313 = fract((_6185 + float3(1.0, 0.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6322 = _6313 + float3(dot(_6313, _6313.yxz + float3(19.1900005340576171875)));
                    float _6324 = _6322.x;
                    float _6326 = _6322.y;
                    float _6329 = _6322.z;
                    float _6210 = _6196.x;
                    float3 _6356 = fract((_6185 + float3(0.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6365 = _6356 + float3(dot(_6356, _6356.yxz + float3(19.1900005340576171875)));
                    float _6367 = _6365.x;
                    float _6369 = _6365.y;
                    float _6372 = _6365.z;
                    float3 _6399 = fract((_6185 + float3(1.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6408 = _6399 + float3(dot(_6399, _6399.yxz + float3(19.1900005340576171875)));
                    float _6410 = _6408.x;
                    float _6412 = _6408.y;
                    float _6415 = _6408.z;
                    float _6228 = _6196.z;
                    float3 _6442 = fract((_6185 + float3(0.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6451 = _6442 + float3(dot(_6442, _6442.yxz + float3(19.1900005340576171875)));
                    float _6453 = _6451.x;
                    float _6455 = _6451.y;
                    float _6458 = _6451.z;
                    float3 _6485 = fract((_6185 + float3(1.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6494 = _6485 + float3(dot(_6485, _6485.yxz + float3(19.1900005340576171875)));
                    float _6496 = _6494.x;
                    float _6498 = _6494.y;
                    float _6501 = _6494.z;
                    float3 _6528 = fract((_6185 + float3(0.0, 1.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6537 = _6528 + float3(dot(_6528, _6528.yxz + float3(19.1900005340576171875)));
                    float _6539 = _6537.x;
                    float _6541 = _6537.y;
                    float _6544 = _6537.z;
                    float3 _6571 = fract((_6185 + float3(1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6580 = _6571 + float3(dot(_6571, _6571.yxz + float3(19.1900005340576171875)));
                    float _6582 = _6580.x;
                    float _6584 = _6580.y;
                    float _6587 = _6580.z;
                    float _6265 = mix(mix(mix(dot(_6188, float3(-1.0) + (fract(float3((_6281 + _6283) * _6286, (_6281 + _6286) * _6283, (_6283 + _6286) * _6281)) * 2.0)), dot(_6188 - float3(1.0, 0.0, 0.0), float3(-1.0) + (fract(float3((_6324 + _6326) * _6329, (_6324 + _6329) * _6326, (_6326 + _6329) * _6324)) * 2.0)), _6210), mix(dot(_6188 - float3(0.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_6367 + _6369) * _6372, (_6367 + _6372) * _6369, (_6369 + _6372) * _6367)) * 2.0)), dot(_6188 - float3(1.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_6410 + _6412) * _6415, (_6410 + _6415) * _6412, (_6412 + _6415) * _6410)) * 2.0)), _6210), _6228), mix(mix(dot(_6188 - float3(0.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_6453 + _6455) * _6458, (_6453 + _6458) * _6455, (_6455 + _6458) * _6453)) * 2.0)), dot(_6188 - float3(1.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_6496 + _6498) * _6501, (_6496 + _6501) * _6498, (_6498 + _6501) * _6496)) * 2.0)), _6210), mix(dot(_6188 - float3(0.0, 1.0, 1.0), float3(-1.0) + (fract(float3((_6539 + _6541) * _6544, (_6539 + _6544) * _6541, (_6541 + _6544) * _6539)) * 2.0)), dot(_6188 - float3(1.0), float3(-1.0) + (fract(float3((_6582 + _6584) * _6587, (_6582 + _6587) * _6584, (_6584 + _6587) * _6582)) * 2.0)), _6210), _6228), _6196.y);
                    _16438 = _16387 + fast::max(float3(0.0), ((_4494 + _16387) * _6114) * fast::clamp(powr(1.019999980926513671875 - abs(_6265), 5.0), 0.0, 1.0));
                    break;
                } while(false);
                bool _6632 = (_1002._m7 & 112) != int(0u);
                bool _6636 = (_1002._m7 & 8) != int(0u);
                bool _6639 = _1002._m14 != 0;
                float3 _16440;
                float3 _16441;
                _16441 = _16438;
                _16440 = _16384;
                float3 _17274;
                float3 _17275;
                float _17420;
                float _16651;
                for (int _16439 = 0; _16439 < _328._m27; _16651 = _17420, _16441 = _17275, _16440 = _17274, _16439++)
                {
                    float3 _6659 = fast::normalize(_328._m2 * float4(_328._m29[_16439]._m0.xyz, 0.0)).xyz;
                    float _6663 = dot(_6659, _16371);
                    float _16619;
                    if ((_6632 || _6636) || _6639)
                    {
                        _16619 = abs(_6663);
                    }
                    else
                    {
                        _16619 = fast::max(0.0, _6663);
                    }
                    if (_16619 <= 0.0)
                    {
                        _17420 = _16651;
                        _17275 = _16441;
                        _17274 = _16440;
                        continue;
                    }
                    float _16664;
                    if (_328._m29[_16439]._m5 > 0.0)
                    {
                        float _6778 = mix(1.0, _1739.sample(_1739Smplr, (((_3449._m0.xy + (_328._m41.xy * (_328._m41.z - _3449._m0.z))) - _328._m40.xy) * _328._m40.zw), level(0.0)).x, _328._m29[_16439]._m5 * fast::clamp(1.0 - ((_3449._m0.z - _328._m41.z) * _328._m41.w), 0.0, 1.0));
                        if (_6778 <= 0.0)
                        {
                            _17420 = _16651;
                            _17275 = _16441;
                            _17274 = _16440;
                            continue;
                        }
                        _16664 = _6778;
                    }
                    else
                    {
                        _16664 = 1.0;
                    }
                    float _16646;
                    do
                    {
                        if (_328._m29[_16439]._m3 == 0)
                        {
                            _16646 = 1.0;
                            break;
                        }
                        float2 _6830 = float2(1.0) / float2(int3(_1854.get_width(), _1854.get_height(), _1854.get_array_size()).xy);
                        bool _16638;
                        float _16647;
                        int _16622 = 0;
                        for (;;)
                        {
                            if (_16622 < _328._m29[_16439]._m3)
                            {
                                int _6913 = _16622 / 4;
                                int _6915 = spvSMod(_16622, 4);
                                float4 _6931 = _328._m29[_16439]._m7[_16622] * float4(_3449._m0 + (_4440 * _328._m29[_16439]._m2[_6913][_6915]), 1.0);
                                float _6934 = _6931.x * 0.5;
                                float _6935 = _6934 + 0.5;
                                float _6938 = _6931.y * 0.5;
                                float _6939 = 0.5 - _6938;
                                float _6941 = _6931.z;
                                float3 _6942 = float3(_6935, _6939, _6941);
                                float _6958 = _6830.x * 2.0;
                                float _6959 = fast::min(fast::min(_6935, _6939), fast::min(0.5 - _6934, _6938 + 0.5)) - _6958;
                                if ((isunordered(_6959, 0.0) || _6959 < 0.0))
                                {
                                    _16622++;
                                    continue;
                                }
                                float _7007 = float(_328._m29[_16439]._m4 + _16622);
                                int _16623;
                                float _16624;
                                _16624 = 0.0;
                                _16623 = -1;
                                float _16645;
                                for (; _16623 <= 1; _16624 = _16645, _16623++)
                                {
                                    _16645 = _16624;
                                    for (int _16643 = -1; _16643 <= 1; )
                                    {
                                        float4 _7034 = float4(_6942.xy + (float2(float(_16623), float(_16643)) * _6830), _7007, _6941);
                                        _16645 += _1854.sample_compare(_1854Smplr, _7034.xy, uint(rint(_7034.z)), _6941);
                                        _16643++;
                                        continue;
                                    }
                                }
                                float _7048 = _16624 * 0.111111111938953399658203125;
                                int _6979 = _16622 + 1;
                                bool _6985 = _328._m29[_16439]._m6 > 0.0;
                                float _16625;
                                if ((_6979 == _328._m29[_16439]._m3) && _6985)
                                {
                                    _16625 = mix(1.0, _7048, fast::clamp(_6959 / _328._m29[_16439]._m6, 0.0, 1.0));
                                }
                                else
                                {
                                    _16625 = _7048;
                                }
                                float _6855 = _6959 * 10.0;
                                bool _6857 = _6855 < 1.0;
                                bool _6864;
                                if (_6857)
                                {
                                    _6864 = _6979 < _328._m29[_16439]._m3;
                                }
                                else
                                {
                                    _6864 = _6857;
                                }
                                float _16635;
                                if (_6864)
                                {
                                    float4 _7073 = _328._m29[_16439]._m7[_6979] * float4(_3449._m0 + (_4440 * _328._m29[_16439]._m2[_6979 / 4][spvSMod(_6979, 4)]), 1.0);
                                    float _7076 = _7073.x * 0.5;
                                    float _7077 = _7076 + 0.5;
                                    float _7080 = _7073.y * 0.5;
                                    float _7081 = 0.5 - _7080;
                                    float _7083 = _7073.z;
                                    float3 _7084 = float3(_7077, _7081, _7083);
                                    float _7101 = fast::min(fast::min(_7077, _7081), fast::min(0.5 - _7076, _7080 + 0.5)) - _6958;
                                    float _16636;
                                    if (_7101 >= 0.0)
                                    {
                                        float _7149 = float(_328._m29[_16439]._m4 + _6979);
                                        int _16630;
                                        float _16631;
                                        _16631 = 0.0;
                                        _16630 = -1;
                                        float _16642;
                                        for (; _16630 <= 1; _16631 = _16642, _16630++)
                                        {
                                            _16642 = _16631;
                                            for (int _16640 = -1; _16640 <= 1; )
                                            {
                                                float4 _7176 = float4(_7084.xy + (float2(float(_16630), float(_16640)) * _6830), _7149, _7083);
                                                _16642 += _1854.sample_compare(_1854Smplr, _7176.xy, uint(rint(_7176.z)), _7083);
                                                _16640++;
                                                continue;
                                            }
                                        }
                                        float _7190 = _16631 * 0.111111111938953399658203125;
                                        float _16632;
                                        if (((_16622 + 2) == _328._m29[_16439]._m3) && _6985)
                                        {
                                            _16632 = mix(1.0, _7190, fast::clamp(_7101 / _328._m29[_16439]._m6, 0.0, 1.0));
                                        }
                                        else
                                        {
                                            _16632 = _7190;
                                        }
                                        _16636 = mix(_16632, _16625, _6855);
                                    }
                                    else
                                    {
                                        float _16637;
                                        if (_6985)
                                        {
                                            _16637 = mix(1.0, _16625, _6855);
                                        }
                                        else
                                        {
                                            _16637 = _16625;
                                        }
                                        _16636 = _16637;
                                    }
                                    _16635 = _16636;
                                }
                                else
                                {
                                    _16635 = _16625;
                                }
                                _16647 = _16635;
                                _16638 = true;
                                break;
                            }
                            else
                            {
                                _16647 = _16651;
                                _16638 = false;
                                break;
                            }
                        }
                        if (_16638)
                        {
                            _16646 = _16647;
                            break;
                        }
                        _16646 = 1.0;
                        break;
                    } while(false);
                    float _6705 = _16664 * _16646;
                    if (_6705 <= 0.0)
                    {
                        _17420 = _16646;
                        _17275 = _16441;
                        _17274 = _16440;
                        continue;
                    }
                    float3 _7210 = (_328._m29[_16439]._m1.xyz * _328._m29[_16439]._m1.w) * _328._m13;
                    float3 _7223 = powr(fast::max(mix(float3(dot(_7210, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _7210, float3(_328._m14)), float3(0.0)), float3(2.2000000476837158203125));
                    _17420 = _16646;
                    _17275 = _16441 + ((_7223 * _16619) * _6705);
                    _17274 = _16440 + (((_7223 * _6705) * _14866.xyz) * powr(fast::max(0.0, dot(fast::normalize(_6659 + _3454), _16371)), _16370.w));
                }
                _16448 = _16440;
                _16443 = _16441;
                _16442 = _4494;
            }
            else
            {
                _16448 = float3(0.0);
                _16443 = float3(0.0);
                _16442 = float3(0.0);
            }
            float3 _16457;
            float3 _16458;
            float3 _16459;
            if (_4043 > 0.0)
            {
                float3 _4081 = float3(_4043);
                bool _7275;
                if (_3469)
                {
                    _7275 = (_1002._m7 & 120) == 0;
                }
                else
                {
                    _7275 = _3469;
                }
                float3 _7278 = fast::normalize(_3449._m1);
                float3 _16445;
                _16445 = float3(0.0);
                float3 _17276;
                for (int _16444 = 0; _16444 < _328._m27; _16445 = _17276, _16444++)
                {
                    float _7291 = dot(_328._m29[_16444]._m0.xyz, _7278);
                    float _16597;
                    if (_7275)
                    {
                        _16597 = fast::max(0.0, _7291);
                    }
                    else
                    {
                        _16597 = abs(_7291);
                    }
                    if (_16597 <= 0.0)
                    {
                        _17276 = _16445;
                        continue;
                    }
                    float _16599;
                    if (_328._m29[_16444]._m5 > 0.0)
                    {
                        _16599 = mix(1.0, _1739.sample(_1739Smplr, (((_3449._m0.xy + (_328._m41.xy * (_328._m41.z - _3449._m0.z))) - _328._m40.xy) * _328._m40.zw), level(0.0)).x, _328._m29[_16444]._m5 * fast::clamp(1.0 - ((_3449._m0.z - _328._m41.z) * _328._m41.w), 0.0, 1.0));
                    }
                    else
                    {
                        _16599 = 1.0;
                    }
                    float _16612;
                    if (_16599 > 0.0)
                    {
                        float _16602;
                        do
                        {
                            int _7407 = _328._m29[_16444]._m3 - 1;
                            if (_7407 < 0)
                            {
                                _16602 = 1.0;
                                break;
                            }
                            float4 _7488 = _328._m29[_16444]._m7[_7407] * float4(_3449._m0 + (_7278 * _328._m29[_16444]._m2[_7407 / 4][spvSMod(_7407, 4)]), 1.0);
                            float _7491 = _7488.x * 0.5;
                            float _7492 = _7491 + 0.5;
                            float _7495 = _7488.y * 0.5;
                            float _7496 = 0.5 - _7495;
                            float _7498 = _7488.z;
                            float _7516 = fast::min(fast::min(_7492, _7496), fast::min(0.5 - _7491, _7495 + 0.5)) - ((float2(1.0) / float2(int3(_1854.get_width(), _1854.get_height(), _1854.get_array_size()).xy)).x * 2.0);
                            if ((isunordered(_7516, 0.0) || _7516 < 0.0))
                            {
                                _16602 = 1.0;
                                break;
                            }
                            float4 _7443 = float4(_7492, _7496, float(_328._m29[_16444]._m4 + _7407), _7498);
                            float _7445 = _1854.sample_compare(_1854Smplr, _7443.xy, uint(rint(_7443.z)), _7498);
                            float _16601;
                            if (_328._m29[_16444]._m6 > 0.0)
                            {
                                _16601 = mix(1.0, _7445, fast::clamp(_7516 / _328._m29[_16444]._m6, 0.0, 1.0));
                            }
                            else
                            {
                                _16601 = _7445;
                            }
                            _16602 = _16601;
                            break;
                        } while(false);
                        _16612 = _16599 * _16602;
                    }
                    else
                    {
                        _16612 = _16599;
                    }
                    float3 _7538 = (_328._m29[_16444]._m1.xyz * _328._m29[_16444]._m1.w) * _328._m13;
                    _17276 = _16445 + ((powr(fast::max(mix(float3(dot(_7538, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _7538, float3(_328._m14)), float3(0.0)), float3(2.2000000476837158203125)) * _16597) * _16612);
                }
                _16459 = mix(_16442, _3449._m9, _4081);
                _16458 = mix(_16443, _3449._m10 + _16445, _4081);
                _16457 = _16448 * (1.0 - _4043);
            }
            else
            {
                _16459 = _16442;
                _16458 = _16443;
                _16457 = _16448;
            }
            float _16507;
            do
            {
                if (_328._m43.x <= 0.0)
                {
                    _16507 = 1.0;
                    break;
                }
                float4 _7578 = _328._m42 * float4(_3449._m0, 1.0);
                float _7580 = _7578.w;
                if (_7580 > 0.0)
                {
                    float2 _7597 = float2(((_7578.x / _7580) * 0.5) + 0.5, 0.5 - ((_7578.y / _7580) * 0.5));
                    bool _7600 = all(_7597 >= float2(0.0));
                    bool _7606;
                    if (_7600)
                    {
                        _7606 = all(_7597 <= float2(1.0));
                    }
                    else
                    {
                        _7606 = _7600;
                    }
                    if (_7606)
                    {
                        float4 _7610 = _1487.sample(_1487Smplr, _7597, level(0.0));
                        if (abs(_7610.y - _7580) < ((0.02999999932944774627685546875 * _7580) + 0.0500000007450580596923828125))
                        {
                            _16507 = _7610.x;
                            break;
                        }
                    }
                }
                float _16506;
                if (gl_FragCoord.z >= 0.89999997615814208984375)
                {
                    _16506 = (gl_FragCoord.z - 0.89999997615814208984375) * 10.0;
                }
                else
                {
                    _16506 = gl_FragCoord.z;
                }
                float _7656 = (_328._m9.x * _328._m9.y) / ((_16506 * (_328._m9.y - _328._m9.x)) + _328._m9.x);
                float4 _7665 = _1487.sample(_1487Smplr, (gl_FragCoord.xy / float2(_328._m0.zw)), level(0.0));
                if (abs(_7665.y - _7656) < ((0.02999999932944774627685546875 * _7656) + 0.0500000007450580596923828125))
                {
                    _16507 = _7665.x;
                    break;
                }
                _16507 = 1.0;
                break;
            } while(false);
            float4 _3589 = out.m_3443;
            float3 _7702 = powr(fast::max((powr(fast::max(_3589.xyz, float3(0.0)), float3(2.2000000476837158203125)) * (((_16459 * (1.0 - (in.m_3382 * _328._m16))) * _16507) + _16458)) + _16457, float3(0.0)), float3(0.4545454680919647216796875));
            out.m_3443.x = _7702.x;
            out.m_3443.y = _7702.y;
            out.m_3443.z = _7702.z;
            float4 _3602 = out.m_3443;
            float _7710 = _328._m6.w * _328._m34;
            float3 _7784 = transpose(float3x3(_328._m2[0].xyz, _328._m2[1].xyz, _328._m2[2].xyz)) * _328._m2[3].xyz;
            float3 _7785 = -_7784;
            float _7737 = _7785.z;
            float _7741 = fast::min(_7737, _3449._m0.z);
            float _7745 = fast::max(_7737, _3449._m0.z);
            float _7748 = _7745 - _7741;
            float _16588;
            if (_7748 > 1.0)
            {
                _16588 = ((fast::min(_7745, _328._m35) - fast::min(_7741, _328._m35)) + (_328._m37 * (exp((-fast::max(fast::max(_7741, _328._m35) - _328._m35, 0.0)) / _328._m37) - exp((-fast::max(fast::max(_7745, _328._m35) - _328._m35, 0.0)) / _328._m37)))) / _7748;
            }
            else
            {
                _16588 = exp((-fast::max((0.5 * (_7741 + _7745)) - _328._m35, 0.0)) / _328._m37);
            }
            float3 _3615 = mix(_3602.xyz, _328._m6.xyz, float3(_7710 * smoothstep(_328._m7.x, fast::max(_328._m7.y, _328._m7.x + 1.0), _3459 * mix(_16588, 1.0, _328._m36))));
            out.m_3443.x = _3615.x;
            out.m_3443.y = _3615.y;
            out.m_3443.z = _3615.z;
            float _16593;
            do
            {
                if (_328._m6.w <= 0.0)
                {
                    _16593 = 0.0;
                    break;
                }
                float _16589;
                do
                {
                    if (_328._m28.y <= 0.0)
                    {
                        _16589 = 0.0;
                        break;
                    }
                    _16589 = smoothstep(_328._m28.x, fast::max(_328._m28.y, _328._m28.x + 1.0), distance(_7785, _3449._m0));
                    break;
                } while(false);
                float _16592;
                do
                {
                    if (_328._m7.w <= 0.0)
                    {
                        _16592 = 0.0;
                        break;
                    }
                    float _16591;
                    _16591 = 0.0;
                    for (int _16590 = 0; _16590 < 16; )
                    {
                        float2 _7952 = mix(_7785.xy, _3449._m0.xy, float2((float(_16590) + 0.5) * 0.0625));
                        float2 _7963 = fast::min(_7952 - _328._m8.xy, _328._m8.zw - _7952);
                        _16591 += (1.0 - smoothstep(0.0, _328._m7.w, fast::min(_7963.x, _7963.y)));
                        _16590++;
                        continue;
                    }
                    _16592 = 1.0 - exp(-(((_16591 * 0.375) * distance(_7785.xy, _3449._m0.xy)) / _328._m7.w));
                    break;
                } while(false);
                _16593 = _328._m6.w * fast::max(_16589, _16592);
                break;
            } while(false);
            if (_16593 > 0.0)
            {
                float4 _3631 = out.m_3443;
                float3 _8003 = fast::normalize(_3449._m0 + _7784);
                float4 _8037 = _901.sample(_901Smplr, float3(-_8003.x, _8003.yz));
                float _8060 = fast::max(dot(_8003, _328._m31.xyz), 0.0);
                float _8064 = 1.0 - abs(_8003.z);
                float _16595;
                do
                {
                    if (_328._m7.z <= 0.0)
                    {
                        _16595 = 0.0;
                        break;
                    }
                    float3 _8119 = fast::normalize(_8003);
                    float _8121 = _8119.z;
                    float _16594;
                    if (_8121 > 0.0)
                    {
                        _16594 = fast::clamp((fast::max(_328._m35 - _7737, 0.0) + (_328._m37 * exp((-fast::max(fast::max(_7737, _328._m35) - _328._m35, 0.0)) / _328._m37))) / (_8121 * _328._m7.y), 0.0, 1.0);
                    }
                    else
                    {
                        _16594 = 1.0;
                    }
                    _16595 = (_7710 * (1.0 - smoothstep(0.0, _328._m7.z, _8121))) * mix(_16594, 1.0, _328._m36);
                    break;
                } while(false);
                float3 _3639 = mix(_3631.xyz, mix((_8037.xyz * _328._m30.xyz) + (_328._m33.xyz * ((((((_8060 * _8060) * _8060) * _8060) * _8064) * _8064) + (0.5 * powr(_8060, 64.0)))), _328._m6.xyz, float3(fast::max(_16595, _328._m6.w * _328._m30.w))), float3(_16593));
                out.m_3443.x = _3639.x;
                out.m_3443.y = _3639.y;
                out.m_3443.z = _3639.z;
            }
        }
        else
        {
            float4 _15438;
            if ((_1002._m14 & 33554432) == 33554432)
            {
                float3 _8251 = transpose(float3x3(_328._m2[0].xyz, _328._m2[1].xyz, _328._m2[2].xyz)) * _328._m2[3].xyz;
                float3 _8252 = -_8251;
                float3 _8207 = fast::normalize(_3449._m0 + _8251);
                float3 _8212 = faceforward(fast::normalize(_3449._m1), _8207, _3449._m1);
                float _8217 = fast::clamp(1.0 + dot(_8212, _8207), 0.0, 1.0);
                float3 _8220 = reflect(_8207, _8212);
                float4 _8268 = _901.sample(_901Smplr, float3(-_8220.x, _8220.yz));
                float _8291 = fast::max(dot(_8220, _328._m31.xyz), 0.0);
                float _8295 = 1.0 - abs(_8220.z);
                float _15437;
                do
                {
                    if (_328._m7.z <= 0.0)
                    {
                        _15437 = 0.0;
                        break;
                    }
                    float3 _8350 = fast::normalize(_8220);
                    float _8352 = _8350.z;
                    float _15436;
                    if (_8352 > 0.0)
                    {
                        float _8356 = _8252.z;
                        _15436 = fast::clamp((fast::max(_328._m35 - _8356, 0.0) + (_328._m37 * exp((-fast::max(fast::max(_8356, _328._m35) - _328._m35, 0.0)) / _328._m37))) / (_8352 * _328._m7.y), 0.0, 1.0);
                    }
                    else
                    {
                        _15436 = 1.0;
                    }
                    _15437 = ((_328._m6.w * _328._m34) * (1.0 - smoothstep(0.0, _328._m7.z, _8352))) * mix(_15436, 1.0, _328._m36);
                    break;
                } while(false);
                float3 _8279 = mix((_8268.xyz * _328._m30.xyz) + (_328._m33.xyz * ((((((_8291 * _8291) * _8291) * _8291) * _8295) * _8295) + (0.5 * powr(_8291, 64.0)))), _328._m6.xyz, float3(fast::max(_15437, _328._m6.w * _328._m30.w)));
                _15438 = float4(_8279, mix(0.07999999821186065673828125, 1.0, (((_8217 * _8217) * _8217) * _8217) * _8217)) * _3449._m8;
            }
            else
            {
                float4 _15435;
                do
                {
                    if ((_1002._m14 & 2048) == 2048)
                    {
                        _15435 = mix(_1117.sample(_1117Smplr, _3449._m6), _1121.sample(_1121Smplr, _3449._m6), float4(_1002._m21));
                        break;
                    }
                    _15435 = _1117.sample(_1117Smplr, _3449._m6);
                    break;
                } while(false);
                _15438 = _15435 * _3449._m8;
            }
            float4 _15441;
            if (_328._m26 == 2)
            {
                float3 _15439;
                do
                {
                    int3 _8514 = clamp(int3(floor(((_3449._m0 - _328._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_328._m5._m3.xyz) - int3(1));
                    int _8541 = (((((_8514.z * int(_328._m5._m3.y)) + _8514.y) * int(_328._m5._m3.x)) + _8514.x) * 2) + 1;
                    if (_1330._m0[_8541] < 3)
                    {
                        _15439 = float3(0.0, 0.20000000298023223876953125, 1.0);
                        break;
                    }
                    else
                    {
                        if (_1330._m0[_8541] < 6)
                        {
                            _15439 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                            break;
                        }
                        else
                        {
                            if (_1330._m0[_8541] < 9)
                            {
                                _15439 = float3(1.0, 0.60000002384185791015625, 0.0);
                                break;
                            }
                        }
                    }
                    _15439 = float3(1.0, 0.100000001490116119384765625, 0.0);
                    break;
                } while(false);
                float3 _8463 = _15439 * (0.5 + dot(_15438.xyz, float3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625)));
                float4 _15130 = _15438;
                _15130.x = _8463.x;
                _15130.y = _8463.y;
                _15130.z = _8463.z;
                _15441 = _15130;
            }
            else
            {
                _15441 = _15438;
            }
            out.m_3443 = _15441;
            if ((_1002._m14 & 65536) == 65536)
            {
                float _8586 = fast::clamp((_3459 - _328._m17) * 0.0078125, 0.0, 1.0);
                float3 _15641;
                float3 _15642;
                float3 _15647;
                if (_8586 < 1.0)
                {
                    float4 _15569;
                    float3 _15570;
                    if ((_1002._m14 & 131072) == 131072)
                    {
                        _15570 = fast::normalize(_3449._m3);
                        _15569 = float4(_15441.xyz, powr(1.0 + _1002._m11, 4.0));
                    }
                    else
                    {
                        float3 _8718 = float3(_3449._m6, 1.0);
                        float3 _8729 = float3(_1002._m9, _1002._m9, 1.0);
                        float3 _8753 = float3(_3449._m6, 2.0);
                        float4 _8754 = _978.sample(_978Smplr, _8753.xy, uint(rint(_8753.z)));
                        float2 _8786;
                        _8786.x = _978.calculate_clamped_lod(_978Smplr, _3449._m6);
                        _8786.y = _978.calculate_unclamped_lod(_978Smplr, _3449._m6);
                        float _8808 = powr(1.0 + (_1002._m11 * _8754.w), 4.0);
                        _15570 = fast::normalize(float3x3(_3449._m4, _3449._m5, _3449._m3) * (((_978.sample(_978Smplr, _8718.xy, uint(rint(_8718.z))).xyz * 2.0) - float3(1.0)) * _8729));
                        _15569 = float4(_8754.xyz * _1002._m10, _8808 * fast::min(1.0 / (1.0 + (_8808 * ((1.0 / fast::clamp(length(((_978.sample(_978Smplr, _8718.xy, uint(rint(_8718.z)), level(0.0)).xyz * 2.0) - float3(1.0)) * _8729), 0.0, 1.0)) - 1.0))), 1.0 / (1.0 + (_8808 * ((1.0 / fast::clamp(length(((_978.sample(_978Smplr, _8718.xy, uint(rint(_8718.z)), level(fast::max(1.0, _8786.x))).xyz * 2.0) - float3(1.0)) * _8729), 0.0, 1.0)) - 1.0)))));
                    }
                    float3 _8860 = powr(fast::max(_15569.xyz, float3(0.0)), float3(2.2000000476837158203125));
                    float4 _15145;
                    _15145.x = _8860.x;
                    _15145.y = _8860.y;
                    _15145.z = _8860.z;
                    float _8868 = fract(sin(dot(_3449._m0, float3(12.98980045318603515625, 78.233001708984375, 45.16400146484375))) * 43758.546875) * 6.28318500518798828125;
                    float _8598 = sin(_8868);
                    float _8600 = cos(_8868);
                    float3 _8983 = fast::normalize(_3449._m1);
                    float _9004 = 0.5 * _8983.z;
                    float4 _9042 = _1419.sample(_1419Smplr, _3449._m7);
                    float4 _9049 = _1419.sample(_1419Smplr, _3449._m7);
                    float _9014 = fast::max(0.25, _9042.y) * (1.0 - (_9049.x * _328._m16));
                    float3 _15572;
                    _15572 = float3(0.0);
                    for (int _15571 = 0; _15571 < _328._m27; )
                    {
                        float3 _9102 = (_328._m29[_15571]._m1.xyz * _328._m29[_15571]._m1.w) * _328._m13;
                        _15572 += (powr(fast::max(mix(float3(dot(_9102, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _9102, float3(_328._m14)), float3(0.0)), float3(2.2000000476837158203125)) * fast::max(_328._m29[_15571]._m0.z, 0.0));
                        _15571++;
                        continue;
                    }
                    float3 _9037 = (powr(fast::max((powr(float3(2.0) + _901.sample(_901Smplr, _8983, level(6.0)).xyz, float3(2.0)) * float3(_328._m12)) * _9014, float3(0.0)), float3(2.2000000476837158203125)) * mix(0.5, 1.0, 0.5 + _9004)) + (((_15572 * float3(0.1500000059604644775390625, 0.1599999964237213134765625, 0.0900000035762786865234375)) * powr(fast::max(float3(_9014), float3(0.0)), float3(2.2000000476837158203125))) * (0.5 - _9004));
                    float3 _15584;
                    float3 _15587;
                    if (_328._m23 == 0)
                    {
                        int3 _9143 = clamp(int3(floor(((_3449._m0 - _328._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_328._m5._m3.xyz) - int3(1));
                        int _9164 = ((((_9143.z * int(_328._m5._m3.y)) + _9143.y) * int(_328._m5._m3.x)) + _9143.x) * 2;
                        int _9170 = _9164 + 1;
                        float3 _15585;
                        float3 _15588;
                        _15588 = float3(0.0);
                        _15585 = float3(0.0);
                        float3 _16288;
                        float3 _16289;
                        for (int _15573 = 0; _15573 < _1330._m0[_9170]; _15588 = _16289, _15585 = _16288, _15573++)
                        {
                            int _8913 = _1330._m0[_9164] + _15573;
                            do
                            {
                                float3 _9207 = _2935._m1[_1347._m0[_8913]]._m0.xyz - _3449._m0;
                                float _9216 = fast::clamp(1.0 - (length(_9207) / _2935._m1[_1347._m0[_8913]]._m0.w), 0.0, 1.0);
                                if (_9216 <= 0.0)
                                {
                                    _16289 = _15588;
                                    _16288 = _15585;
                                    break;
                                }
                                float3 _9230 = fast::normalize(_328._m2 * float4(_9207, 0.0)).xyz;
                                float _9245 = dot(_9230, _15570);
                                float _16136;
                                if ((((_1002._m7 & 112) != int(0u)) || ((_1002._m7 & 8) != int(0u))) || (_1002._m14 != 0))
                                {
                                    _16136 = abs(_9245);
                                }
                                else
                                {
                                    _16136 = fast::max(0.0, _9245);
                                }
                                if ((_9216 * _16136) <= 0.0)
                                {
                                    _16289 = _15588;
                                    _16288 = _15585;
                                    break;
                                }
                                float3 _9317 = (_2935._m1[_1347._m0[_8913]]._m1.xyz * _2935._m1[_1347._m0[_8913]]._m1.w) * _328._m13;
                                float3 _9330 = powr(fast::max(mix(float3(dot(_9317, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _9317, float3(_328._m14)) * _9216, float3(0.0)), float3(2.2000000476837158203125));
                                float _16194;
                                do
                                {
                                    if (_2935._m1[_1347._m0[_8913]]._m2.x < 0.0)
                                    {
                                        _16194 = 1.0;
                                        break;
                                    }
                                    float2 _9393 = float2(int2(_2284.get_width(), _2284.get_height()));
                                    float2 _9400 = _2935._m1[_1347._m0[_8913]]._m2 / _9393;
                                    float3 _9410 = _3449._m0 - _2935._m1[_1347._m0[_8913]]._m0.xyz;
                                    float _9422 = ((_2935._m1[_1347._m0[_8913]]._m0.w * 3.0) * (length(_9410) / _2935._m1[_1347._m0[_8913]]._m0.w)) * 0.004999999888241291046142578125;
                                    float3 _9444 = (_3449._m0 + ((_3449._m1 * _9422) * (1.0 - fast::max(dot(_3449._m1, fast::normalize(-_9410)), 0.0)))) - _2935._m1[_1347._m0[_8913]]._m0.xyz;
                                    float _9450 = length(_9444) / _2935._m1[_1347._m0[_8913]]._m0.w;
                                    float3 _9581 = abs(_9444);
                                    float _9583 = _9581.x;
                                    float _9585 = _9581.y;
                                    bool _9586 = _9583 >= _9585;
                                    bool _9594;
                                    if (_9586)
                                    {
                                        _9594 = _9583 >= _9581.z;
                                    }
                                    else
                                    {
                                        _9594 = _9586;
                                    }
                                    int _16139;
                                    if (_9594)
                                    {
                                        _16139 = (_9444.x > 0.0) ? 0 : 1;
                                    }
                                    else
                                    {
                                        bool _9620 = _9585 >= _9583;
                                        bool _9628;
                                        if (_9620)
                                        {
                                            _9628 = _9585 >= _9581.z;
                                        }
                                        else
                                        {
                                            _9628 = _9620;
                                        }
                                        int _16141;
                                        if (_9628)
                                        {
                                            _16141 = (_9444.y > 0.0) ? 2 : 3;
                                        }
                                        else
                                        {
                                            _16141 = (_9444.z > 0.0) ? 4 : 5;
                                        }
                                        _16139 = _16141;
                                    }
                                    float3 _16144;
                                    float3 _16149;
                                    if (_16139 == 0)
                                    {
                                        _16149 = float3(0.0, -1.0, 0.0);
                                        _16144 = float3(0.0, 0.0, -1.0);
                                    }
                                    else
                                    {
                                        float3 _16145;
                                        float3 _16150;
                                        if (_16139 == 1)
                                        {
                                            _16150 = float3(0.0, -1.0, 0.0);
                                            _16145 = float3(0.0, 0.0, 1.0);
                                        }
                                        else
                                        {
                                            float3 _16146;
                                            float3 _16151;
                                            if (_16139 == 2)
                                            {
                                                _16151 = float3(0.0, 0.0, 1.0);
                                                _16146 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                bool _9692 = _16139 == 3;
                                                float3 _16147;
                                                if (_9692)
                                                {
                                                    _16147 = float3(1.0, 0.0, 0.0);
                                                }
                                                else
                                                {
                                                    _16147 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_16139 == 4));
                                                }
                                                _16151 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_9692));
                                                _16146 = _16147;
                                            }
                                            _16150 = _16151;
                                            _16145 = _16146;
                                        }
                                        _16149 = _16150;
                                        _16144 = _16145;
                                    }
                                    float2 _9462 = float2(0.5) / _9393;
                                    float2 _9465 = _9400 + _9462;
                                    float2 _9471 = (_9400 + float2(0.03125)) - _9462;
                                    float _9478 = _9216 * fast::clamp(1.0 - (_3459 * 0.00048828125), 0.0, 1.0);
                                    int _16154;
                                    if (_9478 > 0.300000011920928955078125)
                                    {
                                        _16154 = 1;
                                    }
                                    else
                                    {
                                        _16154 = (_9478 > 0.100000001490116119384765625) ? 2 : 4;
                                    }
                                    int _9491 = max(1, (_328._m18 / _16154));
                                    float _16156;
                                    _16156 = 0.0;
                                    float _9565;
                                    for (int _16155 = 0; _16155 < _9491; _16156 = _9565, _16155++)
                                    {
                                        float3 _9537 = _9444 + (((_16144 * ((_8600 * _2551[_16155].x) - (_8598 * _2551[_16155].y))) - (_16149 * ((_8598 * _2551[_16155].x) + (_8600 * _2551[_16155].y)))) * _9422);
                                        float3 _9709 = abs(_9537);
                                        float _9711 = _9709.x;
                                        float _9713 = _9709.y;
                                        bool _9714 = _9711 >= _9713;
                                        bool _9722;
                                        if (_9714)
                                        {
                                            _9722 = _9711 >= _9709.z;
                                        }
                                        else
                                        {
                                            _9722 = _9714;
                                        }
                                        float _16157;
                                        float _16162;
                                        float _16167;
                                        int _16172;
                                        if (_9722)
                                        {
                                            bool _9728 = _9537.x > 0.0;
                                            float _16158;
                                            if (_9728)
                                            {
                                                _16158 = -_9537.z;
                                            }
                                            else
                                            {
                                                _16158 = _9537.z;
                                            }
                                            _16172 = _9728 ? 0 : 1;
                                            _16167 = _9711;
                                            _16162 = -_9537.y;
                                            _16157 = _16158;
                                        }
                                        else
                                        {
                                            bool _9748 = _9713 >= _9711;
                                            bool _9756;
                                            if (_9748)
                                            {
                                                _9756 = _9713 >= _9709.z;
                                            }
                                            else
                                            {
                                                _9756 = _9748;
                                            }
                                            float _16159;
                                            float _16164;
                                            float _16169;
                                            int _16174;
                                            if (_9756)
                                            {
                                                bool _9762 = _9537.y > 0.0;
                                                float _16165;
                                                if (_9762)
                                                {
                                                    _16165 = _9537.z;
                                                }
                                                else
                                                {
                                                    _16165 = -_9537.z;
                                                }
                                                _16174 = _9762 ? 2 : 3;
                                                _16169 = _9713;
                                                _16164 = _16165;
                                                _16159 = _9537.x;
                                            }
                                            else
                                            {
                                                bool _9780 = _9537.z > 0.0;
                                                float _16161;
                                                if (_9780)
                                                {
                                                    _16161 = _9537.x;
                                                }
                                                else
                                                {
                                                    _16161 = -_9537.x;
                                                }
                                                _16174 = _9780 ? 4 : 5;
                                                _16169 = _9709.z;
                                                _16164 = -_9537.y;
                                                _16159 = _16161;
                                            }
                                            _16172 = _16174;
                                            _16167 = _16169;
                                            _16162 = _16164;
                                            _16157 = _16159;
                                        }
                                        float2 _9805 = (float2(_16157, _16162) / float2(2.0 * _16167)) + float2(0.5);
                                        _9805.y = 1.0 - _9805.y;
                                        float3 _9561 = float3(fast::clamp(_9400 + (_9805 * float2(0.03125)), _9465, _9471), _9450);
                                        float _16177;
                                        do
                                        {
                                            if (_16172 == 0)
                                            {
                                                _16177 = _2284.sample_compare(_2284Smplr, _9561.xy, _9450);
                                                break;
                                            }
                                            else
                                            {
                                                if (_16172 == 1)
                                                {
                                                    _16177 = _2295.sample_compare(_2295Smplr, _9561.xy, _9450);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_16172 == 2)
                                                    {
                                                        _16177 = _2306.sample_compare(_2306Smplr, _9561.xy, _9450);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_16172 == 3)
                                                        {
                                                            _16177 = _2317.sample_compare(_2317Smplr, _9561.xy, _9450);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            if (_16172 == 4)
                                                            {
                                                                _16177 = _2328.sample_compare(_2328Smplr, _9561.xy, _9450);
                                                                break;
                                                            }
                                                            else
                                                            {
                                                                _16177 = _2335.sample_compare(_2335Smplr, _9561.xy, _9450);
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
                                        _9565 = _16156 + _16177;
                                    }
                                    _16194 = _16156 / float(_9491);
                                    break;
                                } while(false);
                                if (_16194 <= 0.0)
                                {
                                    _16289 = _15588;
                                    _16288 = _15585;
                                    break;
                                }
                                _16289 = _15588 + ((_9330 * _16136) * _16194);
                                _16288 = _15585 + (((_9330 * _16194) * _15145.xyz) * powr(fast::max(0.0, dot(fast::normalize(_9230 + _3454), _15570)), _15569.w));
                                break;
                            } while(false);
                        }
                        _15587 = _15588;
                        _15584 = _15585;
                    }
                    else
                    {
                        _15587 = float3(0.0);
                        _15584 = float3(0.0);
                    }
                    float3 _15583;
                    float3 _15586;
                    _15586 = _15587;
                    _15583 = _15584;
                    spvUnsafeArray<uint4, 4> _8881;
                    float3 _17096;
                    float3 _17097;
                    for (int _15574 = 0; _15574 < _2965._m0; _15586 = _17097, _15583 = _17096, _15574++)
                    {
                        _8881[0] = _2972._m0[0u];
                        _8881[1] = _2972._m0[1u];
                        _8881[2] = _2972._m0[2u];
                        _8881[3] = _2972._m0[3u];
                        if ((_8881[_15574 >> 7][(_15574 >> 5) & 3] & (1u << uint(_15574 & 31))) != 0u)
                        {
                            float3 _16108;
                            float3 _16109;
                            do
                            {
                                float3 _9931 = _2965._m1[_15574]._m0.xyz - _3449._m0;
                                float _9940 = fast::clamp(1.0 - (length(_9931) / _2965._m1[_15574]._m0.w), 0.0, 1.0);
                                if (_9940 <= 0.0)
                                {
                                    _16109 = _15586;
                                    _16108 = _15583;
                                    break;
                                }
                                float3 _9954 = fast::normalize(_328._m2 * float4(_9931, 0.0)).xyz;
                                float _9969 = dot(_9954, _15570);
                                float _15956;
                                if ((((_1002._m7 & 112) != int(0u)) || ((_1002._m7 & 8) != int(0u))) || (_1002._m14 != 0))
                                {
                                    _15956 = abs(_9969);
                                }
                                else
                                {
                                    _15956 = fast::max(0.0, _9969);
                                }
                                if ((_9940 * _15956) <= 0.0)
                                {
                                    _16109 = _15586;
                                    _16108 = _15583;
                                    break;
                                }
                                float3 _10041 = (_2965._m1[_15574]._m1.xyz * _2965._m1[_15574]._m1.w) * _328._m13;
                                float3 _10054 = powr(fast::max(mix(float3(dot(_10041, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _10041, float3(_328._m14)) * _9940, float3(0.0)), float3(2.2000000476837158203125));
                                float _16014;
                                do
                                {
                                    if (_2965._m1[_15574]._m2.x < 0.0)
                                    {
                                        _16014 = 1.0;
                                        break;
                                    }
                                    float2 _10117 = float2(int2(_2284.get_width(), _2284.get_height()));
                                    float2 _10124 = _2965._m1[_15574]._m2 / _10117;
                                    float3 _10134 = _3449._m0 - _2965._m1[_15574]._m0.xyz;
                                    float _10146 = ((_2965._m1[_15574]._m0.w * 3.0) * (length(_10134) / _2965._m1[_15574]._m0.w)) * 0.004999999888241291046142578125;
                                    float3 _10168 = (_3449._m0 + ((_3449._m1 * _10146) * (1.0 - fast::max(dot(_3449._m1, fast::normalize(-_10134)), 0.0)))) - _2965._m1[_15574]._m0.xyz;
                                    float _10174 = length(_10168) / _2965._m1[_15574]._m0.w;
                                    float3 _10305 = abs(_10168);
                                    float _10307 = _10305.x;
                                    float _10309 = _10305.y;
                                    bool _10310 = _10307 >= _10309;
                                    bool _10318;
                                    if (_10310)
                                    {
                                        _10318 = _10307 >= _10305.z;
                                    }
                                    else
                                    {
                                        _10318 = _10310;
                                    }
                                    int _15959;
                                    if (_10318)
                                    {
                                        _15959 = (_10168.x > 0.0) ? 0 : 1;
                                    }
                                    else
                                    {
                                        bool _10344 = _10309 >= _10307;
                                        bool _10352;
                                        if (_10344)
                                        {
                                            _10352 = _10309 >= _10305.z;
                                        }
                                        else
                                        {
                                            _10352 = _10344;
                                        }
                                        int _15961;
                                        if (_10352)
                                        {
                                            _15961 = (_10168.y > 0.0) ? 2 : 3;
                                        }
                                        else
                                        {
                                            _15961 = (_10168.z > 0.0) ? 4 : 5;
                                        }
                                        _15959 = _15961;
                                    }
                                    float3 _15964;
                                    float3 _15969;
                                    if (_15959 == 0)
                                    {
                                        _15969 = float3(0.0, -1.0, 0.0);
                                        _15964 = float3(0.0, 0.0, -1.0);
                                    }
                                    else
                                    {
                                        float3 _15965;
                                        float3 _15970;
                                        if (_15959 == 1)
                                        {
                                            _15970 = float3(0.0, -1.0, 0.0);
                                            _15965 = float3(0.0, 0.0, 1.0);
                                        }
                                        else
                                        {
                                            float3 _15966;
                                            float3 _15971;
                                            if (_15959 == 2)
                                            {
                                                _15971 = float3(0.0, 0.0, 1.0);
                                                _15966 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                bool _10416 = _15959 == 3;
                                                float3 _15967;
                                                if (_10416)
                                                {
                                                    _15967 = float3(1.0, 0.0, 0.0);
                                                }
                                                else
                                                {
                                                    _15967 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_15959 == 4));
                                                }
                                                _15971 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_10416));
                                                _15966 = _15967;
                                            }
                                            _15970 = _15971;
                                            _15965 = _15966;
                                        }
                                        _15969 = _15970;
                                        _15964 = _15965;
                                    }
                                    float2 _10186 = float2(0.5) / _10117;
                                    float2 _10189 = _10124 + _10186;
                                    float2 _10195 = (_10124 + float2(0.03125)) - _10186;
                                    float _10202 = _9940 * fast::clamp(1.0 - (_3459 * 0.00048828125), 0.0, 1.0);
                                    int _15974;
                                    if (_10202 > 0.300000011920928955078125)
                                    {
                                        _15974 = 1;
                                    }
                                    else
                                    {
                                        _15974 = (_10202 > 0.100000001490116119384765625) ? 2 : 4;
                                    }
                                    int _10215 = max(1, (_328._m18 / _15974));
                                    float _15976;
                                    _15976 = 0.0;
                                    float _10289;
                                    for (int _15975 = 0; _15975 < _10215; _15976 = _10289, _15975++)
                                    {
                                        float3 _10261 = _10168 + (((_15964 * ((_8600 * _2551[_15975].x) - (_8598 * _2551[_15975].y))) - (_15969 * ((_8598 * _2551[_15975].x) + (_8600 * _2551[_15975].y)))) * _10146);
                                        float3 _10433 = abs(_10261);
                                        float _10435 = _10433.x;
                                        float _10437 = _10433.y;
                                        bool _10438 = _10435 >= _10437;
                                        bool _10446;
                                        if (_10438)
                                        {
                                            _10446 = _10435 >= _10433.z;
                                        }
                                        else
                                        {
                                            _10446 = _10438;
                                        }
                                        float _15977;
                                        float _15982;
                                        float _15987;
                                        int _15992;
                                        if (_10446)
                                        {
                                            bool _10452 = _10261.x > 0.0;
                                            float _15978;
                                            if (_10452)
                                            {
                                                _15978 = -_10261.z;
                                            }
                                            else
                                            {
                                                _15978 = _10261.z;
                                            }
                                            _15992 = _10452 ? 0 : 1;
                                            _15987 = _10435;
                                            _15982 = -_10261.y;
                                            _15977 = _15978;
                                        }
                                        else
                                        {
                                            bool _10472 = _10437 >= _10435;
                                            bool _10480;
                                            if (_10472)
                                            {
                                                _10480 = _10437 >= _10433.z;
                                            }
                                            else
                                            {
                                                _10480 = _10472;
                                            }
                                            float _15979;
                                            float _15984;
                                            float _15989;
                                            int _15994;
                                            if (_10480)
                                            {
                                                bool _10486 = _10261.y > 0.0;
                                                float _15985;
                                                if (_10486)
                                                {
                                                    _15985 = _10261.z;
                                                }
                                                else
                                                {
                                                    _15985 = -_10261.z;
                                                }
                                                _15994 = _10486 ? 2 : 3;
                                                _15989 = _10437;
                                                _15984 = _15985;
                                                _15979 = _10261.x;
                                            }
                                            else
                                            {
                                                bool _10504 = _10261.z > 0.0;
                                                float _15981;
                                                if (_10504)
                                                {
                                                    _15981 = _10261.x;
                                                }
                                                else
                                                {
                                                    _15981 = -_10261.x;
                                                }
                                                _15994 = _10504 ? 4 : 5;
                                                _15989 = _10433.z;
                                                _15984 = -_10261.y;
                                                _15979 = _15981;
                                            }
                                            _15992 = _15994;
                                            _15987 = _15989;
                                            _15982 = _15984;
                                            _15977 = _15979;
                                        }
                                        float2 _10529 = (float2(_15977, _15982) / float2(2.0 * _15987)) + float2(0.5);
                                        _10529.y = 1.0 - _10529.y;
                                        float3 _10285 = float3(fast::clamp(_10124 + (_10529 * float2(0.03125)), _10189, _10195), _10174);
                                        float _15997;
                                        do
                                        {
                                            if (_15992 == 0)
                                            {
                                                _15997 = _2284.sample_compare(_2284Smplr, _10285.xy, _10174);
                                                break;
                                            }
                                            else
                                            {
                                                if (_15992 == 1)
                                                {
                                                    _15997 = _2295.sample_compare(_2295Smplr, _10285.xy, _10174);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_15992 == 2)
                                                    {
                                                        _15997 = _2306.sample_compare(_2306Smplr, _10285.xy, _10174);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_15992 == 3)
                                                        {
                                                            _15997 = _2317.sample_compare(_2317Smplr, _10285.xy, _10174);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            if (_15992 == 4)
                                                            {
                                                                _15997 = _2328.sample_compare(_2328Smplr, _10285.xy, _10174);
                                                                break;
                                                            }
                                                            else
                                                            {
                                                                _15997 = _2335.sample_compare(_2335Smplr, _10285.xy, _10174);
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
                                        _10289 = _15976 + _15997;
                                    }
                                    _16014 = _15976 / float(_10215);
                                    break;
                                } while(false);
                                if (_16014 <= 0.0)
                                {
                                    _16109 = _15586;
                                    _16108 = _15583;
                                    break;
                                }
                                _16109 = _15586 + ((_10054 * _15956) * _16014);
                                _16108 = _15583 + (((_10054 * _16014) * _15145.xyz) * powr(fast::max(0.0, dot(fast::normalize(_9954 + _3454), _15570)), _15569.w));
                                break;
                            } while(false);
                            _17097 = _16109;
                            _17096 = _16108;
                        }
                        else
                        {
                            _17097 = _15586;
                            _17096 = _15583;
                        }
                    }
                    float3 _15637;
                    do
                    {
                        float4 _10705 = _1404.sample(_1404Smplr, _3449._m7);
                        float3 _10713 = ((_10705.xyz * 2.0) - float3(1.0)) * _328._m15;
                        float _10631 = length(_10713);
                        if (_10631 == 0.0)
                        {
                            _15637 = _15586;
                            break;
                        }
                        float _10657 = _10631 * ((dot(_3449._m3, fast::normalize(float3x3(_328._m2[0].xyz, _328._m2[1].xyz, _328._m2[2].xyz) * _10713)) < (-0.25)) ? 0.25 : 1.0);
                        if (_10657 == 0.0)
                        {
                            _15637 = _15586;
                            break;
                        }
                        float3 _10673 = (_3449._m0 * 0.0500000007450580596923828125) + float3(float(_328._m11) * 0.0005000000237487256526947021484375);
                        float3 _10728 = floor(_10673);
                        float3 _10731 = _10673 - _10728;
                        float3 _10739 = (_10731 * _10731) * (float3(3.0) - (_10731 * 2.0));
                        float3 _10813 = fract(_10728 * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _10822 = _10813 + float3(dot(_10813, _10813.yxz + float3(19.1900005340576171875)));
                        float _10824 = _10822.x;
                        float _10826 = _10822.y;
                        float _10829 = _10822.z;
                        float3 _10856 = fract((_10728 + float3(1.0, 0.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _10865 = _10856 + float3(dot(_10856, _10856.yxz + float3(19.1900005340576171875)));
                        float _10867 = _10865.x;
                        float _10869 = _10865.y;
                        float _10872 = _10865.z;
                        float _10753 = _10739.x;
                        float3 _10899 = fract((_10728 + float3(0.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _10908 = _10899 + float3(dot(_10899, _10899.yxz + float3(19.1900005340576171875)));
                        float _10910 = _10908.x;
                        float _10912 = _10908.y;
                        float _10915 = _10908.z;
                        float3 _10942 = fract((_10728 + float3(1.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _10951 = _10942 + float3(dot(_10942, _10942.yxz + float3(19.1900005340576171875)));
                        float _10953 = _10951.x;
                        float _10955 = _10951.y;
                        float _10958 = _10951.z;
                        float _10771 = _10739.z;
                        float3 _10985 = fract((_10728 + float3(0.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _10994 = _10985 + float3(dot(_10985, _10985.yxz + float3(19.1900005340576171875)));
                        float _10996 = _10994.x;
                        float _10998 = _10994.y;
                        float _11001 = _10994.z;
                        float3 _11028 = fract((_10728 + float3(1.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11037 = _11028 + float3(dot(_11028, _11028.yxz + float3(19.1900005340576171875)));
                        float _11039 = _11037.x;
                        float _11041 = _11037.y;
                        float _11044 = _11037.z;
                        float3 _11071 = fract((_10728 + float3(0.0, 1.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11080 = _11071 + float3(dot(_11071, _11071.yxz + float3(19.1900005340576171875)));
                        float _11082 = _11080.x;
                        float _11084 = _11080.y;
                        float _11087 = _11080.z;
                        float3 _11114 = fract((_10728 + float3(1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11123 = _11114 + float3(dot(_11114, _11114.yxz + float3(19.1900005340576171875)));
                        float _11125 = _11123.x;
                        float _11127 = _11123.y;
                        float _11130 = _11123.z;
                        float _10808 = mix(mix(mix(dot(_10731, float3(-1.0) + (fract(float3((_10824 + _10826) * _10829, (_10824 + _10829) * _10826, (_10826 + _10829) * _10824)) * 2.0)), dot(_10731 - float3(1.0, 0.0, 0.0), float3(-1.0) + (fract(float3((_10867 + _10869) * _10872, (_10867 + _10872) * _10869, (_10869 + _10872) * _10867)) * 2.0)), _10753), mix(dot(_10731 - float3(0.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_10910 + _10912) * _10915, (_10910 + _10915) * _10912, (_10912 + _10915) * _10910)) * 2.0)), dot(_10731 - float3(1.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_10953 + _10955) * _10958, (_10953 + _10958) * _10955, (_10955 + _10958) * _10953)) * 2.0)), _10753), _10771), mix(mix(dot(_10731 - float3(0.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_10996 + _10998) * _11001, (_10996 + _11001) * _10998, (_10998 + _11001) * _10996)) * 2.0)), dot(_10731 - float3(1.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_11039 + _11041) * _11044, (_11039 + _11044) * _11041, (_11041 + _11044) * _11039)) * 2.0)), _10753), mix(dot(_10731 - float3(0.0, 1.0, 1.0), float3(-1.0) + (fract(float3((_11082 + _11084) * _11087, (_11082 + _11087) * _11084, (_11084 + _11087) * _11082)) * 2.0)), dot(_10731 - float3(1.0), float3(-1.0) + (fract(float3((_11125 + _11127) * _11130, (_11125 + _11130) * _11127, (_11127 + _11130) * _11125)) * 2.0)), _10753), _10771), _10739.y);
                        _15637 = _15586 + fast::max(float3(0.0), ((_9037 + _15586) * _10657) * fast::clamp(powr(1.019999980926513671875 - abs(_10808), 5.0), 0.0, 1.0));
                        break;
                    } while(false);
                    bool _11175 = (_1002._m7 & 112) != int(0u);
                    bool _11179 = (_1002._m7 & 8) != int(0u);
                    bool _11182 = _1002._m14 != 0;
                    float3 _15639;
                    float3 _15640;
                    _15640 = _15637;
                    _15639 = _15583;
                    float3 _17110;
                    float3 _17111;
                    float _17256;
                    float _15869;
                    for (int _15638 = 0; _15638 < _328._m27; _15869 = _17256, _15640 = _17111, _15639 = _17110, _15638++)
                    {
                        float3 _11202 = fast::normalize(_328._m2 * float4(_328._m29[_15638]._m0.xyz, 0.0)).xyz;
                        float _11206 = dot(_11202, _15570);
                        float _15837;
                        if ((_11175 || _11179) || _11182)
                        {
                            _15837 = abs(_11206);
                        }
                        else
                        {
                            _15837 = fast::max(0.0, _11206);
                        }
                        if (_15837 <= 0.0)
                        {
                            _17256 = _15869;
                            _17111 = _15640;
                            _17110 = _15639;
                            continue;
                        }
                        float _15885;
                        if (_328._m29[_15638]._m5 > 0.0)
                        {
                            float _11321 = mix(1.0, _1739.sample(_1739Smplr, (((_3449._m0.xy + (_328._m41.xy * (_328._m41.z - _3449._m0.z))) - _328._m40.xy) * _328._m40.zw), level(0.0)).x, _328._m29[_15638]._m5 * fast::clamp(1.0 - ((_3449._m0.z - _328._m41.z) * _328._m41.w), 0.0, 1.0));
                            if (_11321 <= 0.0)
                            {
                                _17256 = _15869;
                                _17111 = _15640;
                                _17110 = _15639;
                                continue;
                            }
                            _15885 = _11321;
                        }
                        else
                        {
                            _15885 = 1.0;
                        }
                        float _15864;
                        do
                        {
                            if (_328._m29[_15638]._m3 == 0)
                            {
                                _15864 = 1.0;
                                break;
                            }
                            float2 _11373 = float2(1.0) / float2(int3(_1854.get_width(), _1854.get_height(), _1854.get_array_size()).xy);
                            bool _15856;
                            float _15865;
                            int _15840 = 0;
                            for (;;)
                            {
                                if (_15840 < _328._m29[_15638]._m3)
                                {
                                    int _11456 = _15840 / 4;
                                    int _11458 = spvSMod(_15840, 4);
                                    float4 _11474 = _328._m29[_15638]._m7[_15840] * float4(_3449._m0 + (_8983 * _328._m29[_15638]._m2[_11456][_11458]), 1.0);
                                    float _11477 = _11474.x * 0.5;
                                    float _11478 = _11477 + 0.5;
                                    float _11481 = _11474.y * 0.5;
                                    float _11482 = 0.5 - _11481;
                                    float _11484 = _11474.z;
                                    float3 _11485 = float3(_11478, _11482, _11484);
                                    float _11501 = _11373.x * 2.0;
                                    float _11502 = fast::min(fast::min(_11478, _11482), fast::min(0.5 - _11477, _11481 + 0.5)) - _11501;
                                    if ((isunordered(_11502, 0.0) || _11502 < 0.0))
                                    {
                                        _15840++;
                                        continue;
                                    }
                                    float _11550 = float(_328._m29[_15638]._m4 + _15840);
                                    int _15841;
                                    float _15842;
                                    _15842 = 0.0;
                                    _15841 = -1;
                                    float _15863;
                                    for (; _15841 <= 1; _15842 = _15863, _15841++)
                                    {
                                        _15863 = _15842;
                                        for (int _15861 = -1; _15861 <= 1; )
                                        {
                                            float4 _11577 = float4(_11485.xy + (float2(float(_15841), float(_15861)) * _11373), _11550, _11484);
                                            _15863 += _1854.sample_compare(_1854Smplr, _11577.xy, uint(rint(_11577.z)), _11484);
                                            _15861++;
                                            continue;
                                        }
                                    }
                                    float _11591 = _15842 * 0.111111111938953399658203125;
                                    int _11522 = _15840 + 1;
                                    bool _11528 = _328._m29[_15638]._m6 > 0.0;
                                    float _15843;
                                    if ((_11522 == _328._m29[_15638]._m3) && _11528)
                                    {
                                        _15843 = mix(1.0, _11591, fast::clamp(_11502 / _328._m29[_15638]._m6, 0.0, 1.0));
                                    }
                                    else
                                    {
                                        _15843 = _11591;
                                    }
                                    float _11398 = _11502 * 10.0;
                                    bool _11400 = _11398 < 1.0;
                                    bool _11407;
                                    if (_11400)
                                    {
                                        _11407 = _11522 < _328._m29[_15638]._m3;
                                    }
                                    else
                                    {
                                        _11407 = _11400;
                                    }
                                    float _15853;
                                    if (_11407)
                                    {
                                        float4 _11616 = _328._m29[_15638]._m7[_11522] * float4(_3449._m0 + (_8983 * _328._m29[_15638]._m2[_11522 / 4][spvSMod(_11522, 4)]), 1.0);
                                        float _11619 = _11616.x * 0.5;
                                        float _11620 = _11619 + 0.5;
                                        float _11623 = _11616.y * 0.5;
                                        float _11624 = 0.5 - _11623;
                                        float _11626 = _11616.z;
                                        float3 _11627 = float3(_11620, _11624, _11626);
                                        float _11644 = fast::min(fast::min(_11620, _11624), fast::min(0.5 - _11619, _11623 + 0.5)) - _11501;
                                        float _15854;
                                        if (_11644 >= 0.0)
                                        {
                                            float _11692 = float(_328._m29[_15638]._m4 + _11522);
                                            int _15848;
                                            float _15849;
                                            _15849 = 0.0;
                                            _15848 = -1;
                                            float _15860;
                                            for (; _15848 <= 1; _15849 = _15860, _15848++)
                                            {
                                                _15860 = _15849;
                                                for (int _15858 = -1; _15858 <= 1; )
                                                {
                                                    float4 _11719 = float4(_11627.xy + (float2(float(_15848), float(_15858)) * _11373), _11692, _11626);
                                                    _15860 += _1854.sample_compare(_1854Smplr, _11719.xy, uint(rint(_11719.z)), _11626);
                                                    _15858++;
                                                    continue;
                                                }
                                            }
                                            float _11733 = _15849 * 0.111111111938953399658203125;
                                            float _15850;
                                            if (((_15840 + 2) == _328._m29[_15638]._m3) && _11528)
                                            {
                                                _15850 = mix(1.0, _11733, fast::clamp(_11644 / _328._m29[_15638]._m6, 0.0, 1.0));
                                            }
                                            else
                                            {
                                                _15850 = _11733;
                                            }
                                            _15854 = mix(_15850, _15843, _11398);
                                        }
                                        else
                                        {
                                            float _15855;
                                            if (_11528)
                                            {
                                                _15855 = mix(1.0, _15843, _11398);
                                            }
                                            else
                                            {
                                                _15855 = _15843;
                                            }
                                            _15854 = _15855;
                                        }
                                        _15853 = _15854;
                                    }
                                    else
                                    {
                                        _15853 = _15843;
                                    }
                                    _15865 = _15853;
                                    _15856 = true;
                                    break;
                                }
                                else
                                {
                                    _15865 = _15869;
                                    _15856 = false;
                                    break;
                                }
                            }
                            if (_15856)
                            {
                                _15864 = _15865;
                                break;
                            }
                            _15864 = 1.0;
                            break;
                        } while(false);
                        float _11248 = _15885 * _15864;
                        if (_11248 <= 0.0)
                        {
                            _17256 = _15864;
                            _17111 = _15640;
                            _17110 = _15639;
                            continue;
                        }
                        float3 _11753 = (_328._m29[_15638]._m1.xyz * _328._m29[_15638]._m1.w) * _328._m13;
                        float3 _11766 = powr(fast::max(mix(float3(dot(_11753, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _11753, float3(_328._m14)), float3(0.0)), float3(2.2000000476837158203125));
                        _17256 = _15864;
                        _17111 = _15640 + ((_11766 * _15837) * _11248);
                        _17110 = _15639 + (((_11766 * _11248) * _15145.xyz) * powr(fast::max(0.0, dot(fast::normalize(_11202 + _3454), _15570)), _15569.w));
                    }
                    _15647 = _15639;
                    _15642 = _15640;
                    _15641 = _9037;
                }
                else
                {
                    _15647 = float3(0.0);
                    _15642 = float3(0.0);
                    _15641 = float3(0.0);
                }
                float3 _15656;
                float3 _15657;
                float3 _15658;
                if (_8586 > 0.0)
                {
                    float3 _8624 = float3(_8586);
                    bool _11818;
                    if (_3469)
                    {
                        _11818 = (_1002._m7 & 120) == 0;
                    }
                    else
                    {
                        _11818 = _3469;
                    }
                    float3 _11821 = fast::normalize(_3449._m1);
                    float3 _15644;
                    _15644 = float3(0.0);
                    float3 _17112;
                    for (int _15643 = 0; _15643 < _328._m27; _15644 = _17112, _15643++)
                    {
                        float _11834 = dot(_328._m29[_15643]._m0.xyz, _11821);
                        float _15815;
                        if (_11818)
                        {
                            _15815 = fast::max(0.0, _11834);
                        }
                        else
                        {
                            _15815 = abs(_11834);
                        }
                        if (_15815 <= 0.0)
                        {
                            _17112 = _15644;
                            continue;
                        }
                        float _15817;
                        if (_328._m29[_15643]._m5 > 0.0)
                        {
                            _15817 = mix(1.0, _1739.sample(_1739Smplr, (((_3449._m0.xy + (_328._m41.xy * (_328._m41.z - _3449._m0.z))) - _328._m40.xy) * _328._m40.zw), level(0.0)).x, _328._m29[_15643]._m5 * fast::clamp(1.0 - ((_3449._m0.z - _328._m41.z) * _328._m41.w), 0.0, 1.0));
                        }
                        else
                        {
                            _15817 = 1.0;
                        }
                        float _15830;
                        if (_15817 > 0.0)
                        {
                            float _15820;
                            do
                            {
                                int _11950 = _328._m29[_15643]._m3 - 1;
                                if (_11950 < 0)
                                {
                                    _15820 = 1.0;
                                    break;
                                }
                                float4 _12031 = _328._m29[_15643]._m7[_11950] * float4(_3449._m0 + (_11821 * _328._m29[_15643]._m2[_11950 / 4][spvSMod(_11950, 4)]), 1.0);
                                float _12034 = _12031.x * 0.5;
                                float _12035 = _12034 + 0.5;
                                float _12038 = _12031.y * 0.5;
                                float _12039 = 0.5 - _12038;
                                float _12041 = _12031.z;
                                float _12059 = fast::min(fast::min(_12035, _12039), fast::min(0.5 - _12034, _12038 + 0.5)) - ((float2(1.0) / float2(int3(_1854.get_width(), _1854.get_height(), _1854.get_array_size()).xy)).x * 2.0);
                                if ((isunordered(_12059, 0.0) || _12059 < 0.0))
                                {
                                    _15820 = 1.0;
                                    break;
                                }
                                float4 _11986 = float4(_12035, _12039, float(_328._m29[_15643]._m4 + _11950), _12041);
                                float _11988 = _1854.sample_compare(_1854Smplr, _11986.xy, uint(rint(_11986.z)), _12041);
                                float _15819;
                                if (_328._m29[_15643]._m6 > 0.0)
                                {
                                    _15819 = mix(1.0, _11988, fast::clamp(_12059 / _328._m29[_15643]._m6, 0.0, 1.0));
                                }
                                else
                                {
                                    _15819 = _11988;
                                }
                                _15820 = _15819;
                                break;
                            } while(false);
                            _15830 = _15817 * _15820;
                        }
                        else
                        {
                            _15830 = _15817;
                        }
                        float3 _12081 = (_328._m29[_15643]._m1.xyz * _328._m29[_15643]._m1.w) * _328._m13;
                        _17112 = _15644 + ((powr(fast::max(mix(float3(dot(_12081, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _12081, float3(_328._m14)), float3(0.0)), float3(2.2000000476837158203125)) * _15815) * _15830);
                    }
                    _15658 = mix(_15641, _3449._m9, _8624);
                    _15657 = mix(_15642, _3449._m10 + _15644, _8624);
                    _15656 = _15647 * (1.0 - _8586);
                }
                else
                {
                    _15658 = _15641;
                    _15657 = _15642;
                    _15656 = _15647;
                }
                float _15706;
                do
                {
                    if (_328._m43.x <= 0.0)
                    {
                        _15706 = 1.0;
                        break;
                    }
                    float4 _12121 = _328._m42 * float4(_3449._m0, 1.0);
                    float _12123 = _12121.w;
                    if (_12123 > 0.0)
                    {
                        float2 _12140 = float2(((_12121.x / _12123) * 0.5) + 0.5, 0.5 - ((_12121.y / _12123) * 0.5));
                        bool _12143 = all(_12140 >= float2(0.0));
                        bool _12149;
                        if (_12143)
                        {
                            _12149 = all(_12140 <= float2(1.0));
                        }
                        else
                        {
                            _12149 = _12143;
                        }
                        if (_12149)
                        {
                            float4 _12153 = _1487.sample(_1487Smplr, _12140, level(0.0));
                            if (abs(_12153.y - _12123) < ((0.02999999932944774627685546875 * _12123) + 0.0500000007450580596923828125))
                            {
                                _15706 = _12153.x;
                                break;
                            }
                        }
                    }
                    float _15705;
                    if (gl_FragCoord.z >= 0.89999997615814208984375)
                    {
                        _15705 = (gl_FragCoord.z - 0.89999997615814208984375) * 10.0;
                    }
                    else
                    {
                        _15705 = gl_FragCoord.z;
                    }
                    float _12199 = (_328._m9.x * _328._m9.y) / ((_15705 * (_328._m9.y - _328._m9.x)) + _328._m9.x);
                    float4 _12208 = _1487.sample(_1487Smplr, (gl_FragCoord.xy / float2(_328._m0.zw)), level(0.0));
                    if (abs(_12208.y - _12199) < ((0.02999999932944774627685546875 * _12199) + 0.0500000007450580596923828125))
                    {
                        _15706 = _12208.x;
                        break;
                    }
                    _15706 = 1.0;
                    break;
                } while(false);
                float4 _3725 = out.m_3443;
                float3 _12245 = powr(fast::max((powr(fast::max(_3725.xyz, float3(0.0)), float3(2.2000000476837158203125)) * mix(float3(1.0), ((_15658 * (1.0 - (in.m_3382 * _328._m16))) * _15706) + _15657, float3(_1002._m19))) + (_15656 * _1002._m19), float3(0.0)), float3(0.4545454680919647216796875));
                out.m_3443.x = _12245.x;
                out.m_3443.y = _12245.y;
                out.m_3443.z = _12245.z;
            }
            if ((_1002._m14 & 262144) == 262144)
            {
                float4 _3751 = out.m_3443;
                float3 _3753 = _3751.xyz + (_15441.xyz * _1002._m20);
                out.m_3443.x = _3753.x;
                out.m_3443.y = _3753.y;
                out.m_3443.z = _3753.z;
            }
            float4 _3761 = out.m_3443;
            float4 _15813;
            do
            {
                float _12378 = _328._m6.w * _328._m34;
                float3 _12452 = transpose(float3x3(_328._m2[0].xyz, _328._m2[1].xyz, _328._m2[2].xyz)) * _328._m2[3].xyz;
                float3 _12453 = -_12452;
                float _12405 = _12453.z;
                float _12409 = fast::min(_12405, _3449._m0.z);
                float _12413 = fast::max(_12405, _3449._m0.z);
                float _12416 = _12413 - _12409;
                float _15790;
                if (_12416 > 1.0)
                {
                    _15790 = ((fast::min(_12413, _328._m35) - fast::min(_12409, _328._m35)) + (_328._m37 * (exp((-fast::max(fast::max(_12409, _328._m35) - _328._m35, 0.0)) / _328._m37) - exp((-fast::max(fast::max(_12413, _328._m35) - _328._m35, 0.0)) / _328._m37)))) / _12416;
                }
                else
                {
                    _15790 = exp((-fast::max((0.5 * (_12409 + _12413)) - _328._m35, 0.0)) / _328._m37);
                }
                float _12392 = _12378 * smoothstep(_328._m7.x, fast::max(_328._m7.y, _328._m7.x + 1.0), _3459 * mix(_15790, 1.0, _328._m36));
                float _15795;
                do
                {
                    if (_328._m6.w <= 0.0)
                    {
                        _15795 = 0.0;
                        break;
                    }
                    float _15791;
                    do
                    {
                        if (_328._m28.y <= 0.0)
                        {
                            _15791 = 0.0;
                            break;
                        }
                        _15791 = smoothstep(_328._m28.x, fast::max(_328._m28.y, _328._m28.x + 1.0), distance(_12453, _3449._m0));
                        break;
                    } while(false);
                    float _15794;
                    do
                    {
                        if (_328._m7.w <= 0.0)
                        {
                            _15794 = 0.0;
                            break;
                        }
                        float _15793;
                        _15793 = 0.0;
                        for (int _15792 = 0; _15792 < 16; )
                        {
                            float2 _12620 = mix(_12453.xy, _3449._m0.xy, float2((float(_15792) + 0.5) * 0.0625));
                            float2 _12631 = fast::min(_12620 - _328._m8.xy, _328._m8.zw - _12620);
                            _15793 += (1.0 - smoothstep(0.0, _328._m7.w, fast::min(_12631.x, _12631.y)));
                            _15792++;
                            continue;
                        }
                        _15794 = 1.0 - exp(-(((_15793 * 0.375) * distance(_12453.xy, _3449._m0.xy)) / _328._m7.w));
                        break;
                    } while(false);
                    _15795 = _328._m6.w * fast::max(_15791, _15794);
                    break;
                } while(false);
                float _15802;
                if ((_1002._m14 & 16777216) == 16777216)
                {
                    _15802 = 1.0 - smoothstep(_1002._m24, _1002._m25, _3459);
                }
                else
                {
                    _15802 = 1.0;
                }
                if ((_1002._m14 & 67108864) == 67108864)
                {
                    float3 _12287 = mix(_3761.xyz, _328._m6.xyz, float3(_12392));
                    float4 _15392;
                    _15392.x = _12287.x;
                    _15392.y = _12287.y;
                    _15392.z = _12287.z;
                    float3 _12671 = fast::normalize(_3449._m0 + _12452);
                    float4 _12705 = _901.sample(_901Smplr, float3(-_12671.x, _12671.yz));
                    float _12728 = fast::max(dot(_12671, _328._m31.xyz), 0.0);
                    float _12732 = 1.0 - abs(_12671.z);
                    float _15808;
                    do
                    {
                        if (_328._m7.z <= 0.0)
                        {
                            _15808 = 0.0;
                            break;
                        }
                        float3 _12787 = fast::normalize(_12671);
                        float _12789 = _12787.z;
                        float _15807;
                        if (_12789 > 0.0)
                        {
                            _15807 = fast::clamp((fast::max(_328._m35 - _12405, 0.0) + (_328._m37 * exp((-fast::max(fast::max(_12405, _328._m35) - _328._m35, 0.0)) / _328._m37))) / (_12789 * _328._m7.y), 0.0, 1.0);
                        }
                        else
                        {
                            _15807 = 1.0;
                        }
                        _15808 = (_12378 * (1.0 - smoothstep(0.0, _328._m7.z, _12789))) * mix(_15807, 1.0, _328._m36);
                        break;
                    } while(false);
                    _15813 = float4(mix(_15392.xyz, mix((_12705.xyz * _328._m30.xyz) + (_328._m33.xyz * ((((((_12728 * _12728) * _12728) * _12728) * _12732) * _12732) + (0.5 * powr(_12728, 64.0)))), _328._m6.xyz, float3(fast::max(_15808, _328._m6.w * _328._m30.w))), float3(_15795)), _3761.w * _15802);
                    break;
                }
                float4 _15814;
                if (_1002._m26 < 0.0)
                {
                    if (_15802 < 0.5)
                    {
                        discard_fragment();
                    }
                    float3 _12328 = mix(_3761.xyz, _328._m6.xyz, float3(_12392));
                    float4 _15414 = _3761;
                    _15414.x = _12328.x;
                    _15414.y = _12328.y;
                    _15414.z = _12328.z;
                    float3 _12872 = fast::normalize(_3449._m0 + _12452);
                    float4 _12906 = _901.sample(_901Smplr, float3(-_12872.x, _12872.yz));
                    float _12929 = fast::max(dot(_12872, _328._m31.xyz), 0.0);
                    float _12933 = 1.0 - abs(_12872.z);
                    float _15804;
                    do
                    {
                        if (_328._m7.z <= 0.0)
                        {
                            _15804 = 0.0;
                            break;
                        }
                        float3 _12988 = fast::normalize(_12872);
                        float _12990 = _12988.z;
                        float _15803;
                        if (_12990 > 0.0)
                        {
                            _15803 = fast::clamp((fast::max(_328._m35 - _12405, 0.0) + (_328._m37 * exp((-fast::max(fast::max(_12405, _328._m35) - _328._m35, 0.0)) / _328._m37))) / (_12990 * _328._m7.y), 0.0, 1.0);
                        }
                        else
                        {
                            _15803 = 1.0;
                        }
                        _15804 = (_12378 * (1.0 - smoothstep(0.0, _328._m7.z, _12990))) * mix(_15803, 1.0, _328._m36);
                        break;
                    } while(false);
                    float3 _12341 = mix(_15414.xyz, mix((_12906.xyz * _328._m30.xyz) + (_328._m33.xyz * ((((((_12929 * _12929) * _12929) * _12929) * _12933) * _12933) + (0.5 * powr(_12929, 64.0)))), _328._m6.xyz, float3(fast::max(_15804, _328._m6.w * _328._m30.w))), float3(_15795));
                    float4 _15427 = _15414;
                    _15427.x = _12341.x;
                    _15427.y = _12341.y;
                    _15427.z = _12341.z;
                    _15814 = _15427;
                }
                else
                {
                    _15814 = mix(float4(_1002._m26, _1002._m26, _1002._m26, _1002._m27), _3761, float4(((1.0 - _12392) * (1.0 - _15795)) * _15802));
                }
                _15813 = _15814;
                break;
            } while(false);
            out.m_3443 = _15813;
        }
        if (_328._m26 == 1)
        {
            float3 _16596;
            do
            {
                int3 _13117 = clamp(int3(floor(((_3449._m0 - _328._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_328._m5._m3.xyz) - int3(1));
                int _13144 = (((((_13117.z * int(_328._m5._m3.y)) + _13117.y) * int(_328._m5._m3.x)) + _13117.x) * 2) + 1;
                if (_1330._m0[_13144] < 3)
                {
                    _16596 = float3(0.0, 0.20000000298023223876953125, 1.0);
                    break;
                }
                else
                {
                    if (_1330._m0[_13144] < 6)
                    {
                        _16596 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                        break;
                    }
                    else
                    {
                        if (_1330._m0[_13144] < 9)
                        {
                            _16596 = float3(1.0, 0.60000002384185791015625, 0.0);
                            break;
                        }
                    }
                }
                _16596 = float3(1.0, 0.100000001490116119384765625, 0.0);
                break;
            } while(false);
            out.m_3443.x = _16596.x;
            out.m_3443.y = _16596.y;
            out.m_3443.z = _16596.z;
        }
        break;
    } while(false);
    return out;
}


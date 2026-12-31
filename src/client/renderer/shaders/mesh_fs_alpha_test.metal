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

constant float _15473 = {};
constant float4 _17560 = {};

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
            float3 _3905 = float3(_3449._m6, 0.0);
            float4 _3906 = _978.sample(_978Smplr, _3905.xy, uint(rint(_3905.z)));
            if ((_1002._m7 & 1024) == 1024)
            {
                if (_3906.w < _1002._m8)
                {
                    discard_fragment();
                }
            }
            float4 _16333;
            do
            {
                if (int3(_978.get_width(), _978.get_height(), _978.get_array_size()).z < 4)
                {
                    _16333 = float4(0.0);
                    break;
                }
                float3 _3923 = float3(_3449._m6, 3.0);
                _16333 = _978.sample(_978Smplr, _3923.xy, uint(rint(_3923.z)));
                break;
            } while(false);
            float3 _3504 = _3906.xyz * (1.0 - _16333.w);
            _3906.x = _3504.x;
            _3906.y = _3504.y;
            _3906.z = _3504.z;
            float3 _3523 = _3906.xyz + ((_1002._m31[0] * _16333.x).xyz * _16333.w);
            float4 _14843 = _3906;
            _14843.x = _3523.x;
            _14843.y = _3523.y;
            _14843.z = _3523.z;
            float3 _3542 = _14843.xyz + ((_1002._m31[1] * _16333.y).xyz * _16333.w);
            float4 _14851 = _14843;
            _14851.x = _3542.x;
            _14851.y = _3542.y;
            _14851.z = _3542.z;
            float3 _3561 = _14851.xyz + ((_1002._m31[2] * _16333.z).xyz * _16333.w);
            float4 _14859 = _14851;
            _14859.x = _3561.x;
            _14859.y = _3561.y;
            _14859.z = _3561.z;
            float4 _16338;
            if (_328._m26 == 2)
            {
                float3 _16336;
                do
                {
                    int3 _3986 = clamp(int3(floor(((_3449._m0 - _328._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_328._m5._m3.xyz) - int3(1));
                    int _4013 = (((((_3986.z * int(_328._m5._m3.y)) + _3986.y) * int(_328._m5._m3.x)) + _3986.x) * 2) + 1;
                    if (_1330._m0[_4013] < 3)
                    {
                        _16336 = float3(0.0, 0.20000000298023223876953125, 1.0);
                        break;
                    }
                    else
                    {
                        if (_1330._m0[_4013] < 6)
                        {
                            _16336 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                            break;
                        }
                        else
                        {
                            if (_1330._m0[_4013] < 9)
                            {
                                _16336 = float3(1.0, 0.60000002384185791015625, 0.0);
                                break;
                            }
                        }
                    }
                    _16336 = float3(1.0, 0.100000001490116119384765625, 0.0);
                    break;
                } while(false);
                float3 _3935 = _16336 * (0.5 + dot(_14859.xyz, float3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625)));
                float4 _14868 = _14859;
                _14868.x = _3935.x;
                _14868.y = _3935.y;
                _14868.z = _3935.z;
                _16338 = _14868;
            }
            else
            {
                _16338 = _14859;
            }
            out.m_3443 = _16338 * _3449._m8;
            float _4058 = fast::clamp((_3459 - _328._m17) * 0.0078125, 0.0, 1.0);
            float3 _16476;
            float3 _16477;
            float3 _16482;
            if (_4058 < 1.0)
            {
                float4 _16404;
                float3 _16405;
                if ((_1002._m14 & 131072) == 131072)
                {
                    _16405 = fast::normalize(_3449._m3);
                    _16404 = float4(_16338.xyz, powr(1.0 + _1002._m11, 4.0));
                }
                else
                {
                    float3 _4190 = float3(_3449._m6, 1.0);
                    float3 _4201 = float3(_1002._m9, _1002._m9, 1.0);
                    float3 _4225 = float3(_3449._m6, 2.0);
                    float4 _4226 = _978.sample(_978Smplr, _4225.xy, uint(rint(_4225.z)));
                    float2 _4258;
                    _4258.x = _978.calculate_clamped_lod(_978Smplr, _3449._m6);
                    _4258.y = _978.calculate_unclamped_lod(_978Smplr, _3449._m6);
                    float _4280 = powr(1.0 + (_1002._m11 * _4226.w), 4.0);
                    _16405 = fast::normalize(float3x3(_3449._m4, _3449._m5, _3449._m3) * (((_978.sample(_978Smplr, _4190.xy, uint(rint(_4190.z))).xyz * 2.0) - float3(1.0)) * _4201));
                    _16404 = float4(_4226.xyz * _1002._m10, _4280 * fast::min(1.0 / (1.0 + (_4280 * ((1.0 / fast::clamp(length(((_978.sample(_978Smplr, _4190.xy, uint(rint(_4190.z)), level(0.0)).xyz * 2.0) - float3(1.0)) * _4201), 0.0, 1.0)) - 1.0))), 1.0 / (1.0 + (_4280 * ((1.0 / fast::clamp(length(((_978.sample(_978Smplr, _4190.xy, uint(rint(_4190.z)), level(fast::max(1.0, _4258.x))).xyz * 2.0) - float3(1.0)) * _4201), 0.0, 1.0)) - 1.0)))));
                }
                float3 _4332 = powr(fast::max(_16404.xyz, float3(0.0)), float3(2.2000000476837158203125));
                float4 _14883;
                _14883.x = _4332.x;
                _14883.y = _4332.y;
                _14883.z = _4332.z;
                float _4340 = fract(sin(dot(_3449._m0, float3(12.98980045318603515625, 78.233001708984375, 45.16400146484375))) * 43758.546875) * 6.28318500518798828125;
                float _4070 = sin(_4340);
                float _4072 = cos(_4340);
                float3 _4455 = fast::normalize(_3449._m1);
                float _4476 = 0.5 * _4455.z;
                float4 _4514 = _1419.sample(_1419Smplr, _3449._m7);
                float4 _4521 = _1419.sample(_1419Smplr, _3449._m7);
                float _4486 = fast::max(0.25, _4514.y) * (1.0 - (_4521.x * _328._m16));
                float3 _16407;
                _16407 = float3(0.0);
                for (int _16406 = 0; _16406 < _328._m27; )
                {
                    float3 _4574 = (_328._m29[_16406]._m1.xyz * _328._m29[_16406]._m1.w) * _328._m13;
                    _16407 += (powr(fast::max(mix(float3(dot(_4574, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _4574, float3(_328._m14)), float3(0.0)), float3(2.2000000476837158203125)) * fast::max(_328._m29[_16406]._m0.z, 0.0));
                    _16406++;
                    continue;
                }
                float3 _4509 = (powr(fast::max((powr(float3(2.0) + _901.sample(_901Smplr, _4455, level(6.0)).xyz, float3(2.0)) * float3(_328._m12)) * _4486, float3(0.0)), float3(2.2000000476837158203125)) * mix(0.5, 1.0, 0.5 + _4476)) + (((_16407 * float3(0.1500000059604644775390625, 0.1599999964237213134765625, 0.0900000035762786865234375)) * powr(fast::max(float3(_4486), float3(0.0)), float3(2.2000000476837158203125))) * (0.5 - _4476));
                float3 _16419;
                float3 _16422;
                if (_328._m23 == 0)
                {
                    int3 _4615 = clamp(int3(floor(((_3449._m0 - _328._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_328._m5._m3.xyz) - int3(1));
                    int _4636 = ((((_4615.z * int(_328._m5._m3.y)) + _4615.y) * int(_328._m5._m3.x)) + _4615.x) * 2;
                    int _4642 = _4636 + 1;
                    float3 _16420;
                    float3 _16423;
                    _16423 = float3(0.0);
                    _16420 = float3(0.0);
                    float3 _17102;
                    float3 _17103;
                    for (int _16408 = 0; _16408 < _1330._m0[_4642]; _16423 = _17103, _16420 = _17102, _16408++)
                    {
                        int _4385 = _1330._m0[_4636] + _16408;
                        do
                        {
                            float3 _4679 = _2935._m1[_1347._m0[_4385]]._m0.xyz - _3449._m0;
                            float _4688 = fast::clamp(1.0 - (length(_4679) / _2935._m1[_1347._m0[_4385]]._m0.w), 0.0, 1.0);
                            if (_4688 <= 0.0)
                            {
                                _17103 = _16423;
                                _17102 = _16420;
                                break;
                            }
                            float3 _4702 = fast::normalize(_328._m2 * float4(_4679, 0.0)).xyz;
                            float _4717 = dot(_4702, _16405);
                            float _16950;
                            if ((((_1002._m7 & 112) != int(0u)) || ((_1002._m7 & 8) != int(0u))) || (_1002._m14 != 0))
                            {
                                _16950 = abs(_4717);
                            }
                            else
                            {
                                _16950 = fast::max(0.0, _4717);
                            }
                            if ((_4688 * _16950) <= 0.0)
                            {
                                _17103 = _16423;
                                _17102 = _16420;
                                break;
                            }
                            float3 _4789 = (_2935._m1[_1347._m0[_4385]]._m1.xyz * _2935._m1[_1347._m0[_4385]]._m1.w) * _328._m13;
                            float3 _4802 = powr(fast::max(mix(float3(dot(_4789, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _4789, float3(_328._m14)) * _4688, float3(0.0)), float3(2.2000000476837158203125));
                            float _17008;
                            do
                            {
                                if (_2935._m1[_1347._m0[_4385]]._m2.x < 0.0)
                                {
                                    _17008 = 1.0;
                                    break;
                                }
                                float2 _4865 = float2(int2(_2284.get_width(), _2284.get_height()));
                                float2 _4872 = _2935._m1[_1347._m0[_4385]]._m2 / _4865;
                                float3 _4882 = _3449._m0 - _2935._m1[_1347._m0[_4385]]._m0.xyz;
                                float _4894 = ((_2935._m1[_1347._m0[_4385]]._m0.w * 3.0) * (length(_4882) / _2935._m1[_1347._m0[_4385]]._m0.w)) * 0.004999999888241291046142578125;
                                float3 _4916 = (_3449._m0 + ((_3449._m1 * _4894) * (1.0 - fast::max(dot(_3449._m1, fast::normalize(-_4882)), 0.0)))) - _2935._m1[_1347._m0[_4385]]._m0.xyz;
                                float _4922 = length(_4916) / _2935._m1[_1347._m0[_4385]]._m0.w;
                                float3 _5053 = abs(_4916);
                                float _5055 = _5053.x;
                                float _5057 = _5053.y;
                                bool _5058 = _5055 >= _5057;
                                bool _5066;
                                if (_5058)
                                {
                                    _5066 = _5055 >= _5053.z;
                                }
                                else
                                {
                                    _5066 = _5058;
                                }
                                int _16953;
                                if (_5066)
                                {
                                    _16953 = (_4916.x > 0.0) ? 0 : 1;
                                }
                                else
                                {
                                    bool _5092 = _5057 >= _5055;
                                    bool _5100;
                                    if (_5092)
                                    {
                                        _5100 = _5057 >= _5053.z;
                                    }
                                    else
                                    {
                                        _5100 = _5092;
                                    }
                                    int _16955;
                                    if (_5100)
                                    {
                                        _16955 = (_4916.y > 0.0) ? 2 : 3;
                                    }
                                    else
                                    {
                                        _16955 = (_4916.z > 0.0) ? 4 : 5;
                                    }
                                    _16953 = _16955;
                                }
                                float3 _16958;
                                float3 _16963;
                                if (_16953 == 0)
                                {
                                    _16963 = float3(0.0, -1.0, 0.0);
                                    _16958 = float3(0.0, 0.0, -1.0);
                                }
                                else
                                {
                                    float3 _16959;
                                    float3 _16964;
                                    if (_16953 == 1)
                                    {
                                        _16964 = float3(0.0, -1.0, 0.0);
                                        _16959 = float3(0.0, 0.0, 1.0);
                                    }
                                    else
                                    {
                                        float3 _16960;
                                        float3 _16965;
                                        if (_16953 == 2)
                                        {
                                            _16965 = float3(0.0, 0.0, 1.0);
                                            _16960 = float3(1.0, 0.0, 0.0);
                                        }
                                        else
                                        {
                                            bool _5164 = _16953 == 3;
                                            float3 _16961;
                                            if (_5164)
                                            {
                                                _16961 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                _16961 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_16953 == 4));
                                            }
                                            _16965 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_5164));
                                            _16960 = _16961;
                                        }
                                        _16964 = _16965;
                                        _16959 = _16960;
                                    }
                                    _16963 = _16964;
                                    _16958 = _16959;
                                }
                                float2 _4934 = float2(0.5) / _4865;
                                float2 _4937 = _4872 + _4934;
                                float2 _4943 = (_4872 + float2(0.03125)) - _4934;
                                float _4950 = _4688 * fast::clamp(1.0 - (_3459 * 0.00048828125), 0.0, 1.0);
                                int _16968;
                                if (_4950 > 0.300000011920928955078125)
                                {
                                    _16968 = 1;
                                }
                                else
                                {
                                    _16968 = (_4950 > 0.100000001490116119384765625) ? 2 : 4;
                                }
                                int _4963 = max(1, (_328._m18 / _16968));
                                float _16970;
                                _16970 = 0.0;
                                float _5037;
                                for (int _16969 = 0; _16969 < _4963; _16970 = _5037, _16969++)
                                {
                                    float3 _5009 = _4916 + (((_16958 * ((_4072 * _2551[_16969].x) - (_4070 * _2551[_16969].y))) - (_16963 * ((_4070 * _2551[_16969].x) + (_4072 * _2551[_16969].y)))) * _4894);
                                    float3 _5181 = abs(_5009);
                                    float _5183 = _5181.x;
                                    float _5185 = _5181.y;
                                    bool _5186 = _5183 >= _5185;
                                    bool _5194;
                                    if (_5186)
                                    {
                                        _5194 = _5183 >= _5181.z;
                                    }
                                    else
                                    {
                                        _5194 = _5186;
                                    }
                                    float _16971;
                                    float _16976;
                                    float _16981;
                                    int _16986;
                                    if (_5194)
                                    {
                                        bool _5200 = _5009.x > 0.0;
                                        float _16972;
                                        if (_5200)
                                        {
                                            _16972 = -_5009.z;
                                        }
                                        else
                                        {
                                            _16972 = _5009.z;
                                        }
                                        _16986 = _5200 ? 0 : 1;
                                        _16981 = _5183;
                                        _16976 = -_5009.y;
                                        _16971 = _16972;
                                    }
                                    else
                                    {
                                        bool _5220 = _5185 >= _5183;
                                        bool _5228;
                                        if (_5220)
                                        {
                                            _5228 = _5185 >= _5181.z;
                                        }
                                        else
                                        {
                                            _5228 = _5220;
                                        }
                                        float _16973;
                                        float _16978;
                                        float _16983;
                                        int _16988;
                                        if (_5228)
                                        {
                                            bool _5234 = _5009.y > 0.0;
                                            float _16979;
                                            if (_5234)
                                            {
                                                _16979 = _5009.z;
                                            }
                                            else
                                            {
                                                _16979 = -_5009.z;
                                            }
                                            _16988 = _5234 ? 2 : 3;
                                            _16983 = _5185;
                                            _16978 = _16979;
                                            _16973 = _5009.x;
                                        }
                                        else
                                        {
                                            bool _5252 = _5009.z > 0.0;
                                            float _16975;
                                            if (_5252)
                                            {
                                                _16975 = _5009.x;
                                            }
                                            else
                                            {
                                                _16975 = -_5009.x;
                                            }
                                            _16988 = _5252 ? 4 : 5;
                                            _16983 = _5181.z;
                                            _16978 = -_5009.y;
                                            _16973 = _16975;
                                        }
                                        _16986 = _16988;
                                        _16981 = _16983;
                                        _16976 = _16978;
                                        _16971 = _16973;
                                    }
                                    float2 _5277 = (float2(_16971, _16976) / float2(2.0 * _16981)) + float2(0.5);
                                    _5277.y = 1.0 - _5277.y;
                                    float3 _5033 = float3(fast::clamp(_4872 + (_5277 * float2(0.03125)), _4937, _4943), _4922);
                                    float _16991;
                                    do
                                    {
                                        if (_16986 == 0)
                                        {
                                            _16991 = _2284.sample_compare(_2284Smplr, _5033.xy, _4922);
                                            break;
                                        }
                                        else
                                        {
                                            if (_16986 == 1)
                                            {
                                                _16991 = _2295.sample_compare(_2295Smplr, _5033.xy, _4922);
                                                break;
                                            }
                                            else
                                            {
                                                if (_16986 == 2)
                                                {
                                                    _16991 = _2306.sample_compare(_2306Smplr, _5033.xy, _4922);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_16986 == 3)
                                                    {
                                                        _16991 = _2317.sample_compare(_2317Smplr, _5033.xy, _4922);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_16986 == 4)
                                                        {
                                                            _16991 = _2328.sample_compare(_2328Smplr, _5033.xy, _4922);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            _16991 = _2335.sample_compare(_2335Smplr, _5033.xy, _4922);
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
                                    _5037 = _16970 + _16991;
                                }
                                _17008 = _16970 / float(_4963);
                                break;
                            } while(false);
                            if (_17008 <= 0.0)
                            {
                                _17103 = _16423;
                                _17102 = _16420;
                                break;
                            }
                            _17103 = _16423 + ((_4802 * _16950) * _17008);
                            _17102 = _16420 + (((_4802 * _17008) * _14883.xyz) * powr(fast::max(0.0, dot(fast::normalize(_4702 + _3454), _16405)), _16404.w));
                            break;
                        } while(false);
                    }
                    _16422 = _16423;
                    _16419 = _16420;
                }
                else
                {
                    _16422 = float3(0.0);
                    _16419 = float3(0.0);
                }
                float3 _16418;
                float3 _16421;
                _16421 = _16422;
                _16418 = _16419;
                spvUnsafeArray<uint4, 4> _4353;
                float3 _17295;
                float3 _17296;
                for (int _16409 = 0; _16409 < _2965._m0; _16421 = _17296, _16418 = _17295, _16409++)
                {
                    _4353[0] = _2972._m0[0u];
                    _4353[1] = _2972._m0[1u];
                    _4353[2] = _2972._m0[2u];
                    _4353[3] = _2972._m0[3u];
                    if ((_4353[_16409 >> 7][(_16409 >> 5) & 3] & (1u << uint(_16409 & 31))) != 0u)
                    {
                        float3 _16922;
                        float3 _16923;
                        do
                        {
                            float3 _5403 = _2965._m1[_16409]._m0.xyz - _3449._m0;
                            float _5412 = fast::clamp(1.0 - (length(_5403) / _2965._m1[_16409]._m0.w), 0.0, 1.0);
                            if (_5412 <= 0.0)
                            {
                                _16923 = _16421;
                                _16922 = _16418;
                                break;
                            }
                            float3 _5426 = fast::normalize(_328._m2 * float4(_5403, 0.0)).xyz;
                            float _5441 = dot(_5426, _16405);
                            float _16770;
                            if ((((_1002._m7 & 112) != int(0u)) || ((_1002._m7 & 8) != int(0u))) || (_1002._m14 != 0))
                            {
                                _16770 = abs(_5441);
                            }
                            else
                            {
                                _16770 = fast::max(0.0, _5441);
                            }
                            if ((_5412 * _16770) <= 0.0)
                            {
                                _16923 = _16421;
                                _16922 = _16418;
                                break;
                            }
                            float3 _5513 = (_2965._m1[_16409]._m1.xyz * _2965._m1[_16409]._m1.w) * _328._m13;
                            float3 _5526 = powr(fast::max(mix(float3(dot(_5513, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _5513, float3(_328._m14)) * _5412, float3(0.0)), float3(2.2000000476837158203125));
                            float _16828;
                            do
                            {
                                if (_2965._m1[_16409]._m2.x < 0.0)
                                {
                                    _16828 = 1.0;
                                    break;
                                }
                                float2 _5589 = float2(int2(_2284.get_width(), _2284.get_height()));
                                float2 _5596 = _2965._m1[_16409]._m2 / _5589;
                                float3 _5606 = _3449._m0 - _2965._m1[_16409]._m0.xyz;
                                float _5618 = ((_2965._m1[_16409]._m0.w * 3.0) * (length(_5606) / _2965._m1[_16409]._m0.w)) * 0.004999999888241291046142578125;
                                float3 _5640 = (_3449._m0 + ((_3449._m1 * _5618) * (1.0 - fast::max(dot(_3449._m1, fast::normalize(-_5606)), 0.0)))) - _2965._m1[_16409]._m0.xyz;
                                float _5646 = length(_5640) / _2965._m1[_16409]._m0.w;
                                float3 _5777 = abs(_5640);
                                float _5779 = _5777.x;
                                float _5781 = _5777.y;
                                bool _5782 = _5779 >= _5781;
                                bool _5790;
                                if (_5782)
                                {
                                    _5790 = _5779 >= _5777.z;
                                }
                                else
                                {
                                    _5790 = _5782;
                                }
                                int _16773;
                                if (_5790)
                                {
                                    _16773 = (_5640.x > 0.0) ? 0 : 1;
                                }
                                else
                                {
                                    bool _5816 = _5781 >= _5779;
                                    bool _5824;
                                    if (_5816)
                                    {
                                        _5824 = _5781 >= _5777.z;
                                    }
                                    else
                                    {
                                        _5824 = _5816;
                                    }
                                    int _16775;
                                    if (_5824)
                                    {
                                        _16775 = (_5640.y > 0.0) ? 2 : 3;
                                    }
                                    else
                                    {
                                        _16775 = (_5640.z > 0.0) ? 4 : 5;
                                    }
                                    _16773 = _16775;
                                }
                                float3 _16778;
                                float3 _16783;
                                if (_16773 == 0)
                                {
                                    _16783 = float3(0.0, -1.0, 0.0);
                                    _16778 = float3(0.0, 0.0, -1.0);
                                }
                                else
                                {
                                    float3 _16779;
                                    float3 _16784;
                                    if (_16773 == 1)
                                    {
                                        _16784 = float3(0.0, -1.0, 0.0);
                                        _16779 = float3(0.0, 0.0, 1.0);
                                    }
                                    else
                                    {
                                        float3 _16780;
                                        float3 _16785;
                                        if (_16773 == 2)
                                        {
                                            _16785 = float3(0.0, 0.0, 1.0);
                                            _16780 = float3(1.0, 0.0, 0.0);
                                        }
                                        else
                                        {
                                            bool _5888 = _16773 == 3;
                                            float3 _16781;
                                            if (_5888)
                                            {
                                                _16781 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                _16781 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_16773 == 4));
                                            }
                                            _16785 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_5888));
                                            _16780 = _16781;
                                        }
                                        _16784 = _16785;
                                        _16779 = _16780;
                                    }
                                    _16783 = _16784;
                                    _16778 = _16779;
                                }
                                float2 _5658 = float2(0.5) / _5589;
                                float2 _5661 = _5596 + _5658;
                                float2 _5667 = (_5596 + float2(0.03125)) - _5658;
                                float _5674 = _5412 * fast::clamp(1.0 - (_3459 * 0.00048828125), 0.0, 1.0);
                                int _16788;
                                if (_5674 > 0.300000011920928955078125)
                                {
                                    _16788 = 1;
                                }
                                else
                                {
                                    _16788 = (_5674 > 0.100000001490116119384765625) ? 2 : 4;
                                }
                                int _5687 = max(1, (_328._m18 / _16788));
                                float _16790;
                                _16790 = 0.0;
                                float _5761;
                                for (int _16789 = 0; _16789 < _5687; _16790 = _5761, _16789++)
                                {
                                    float3 _5733 = _5640 + (((_16778 * ((_4072 * _2551[_16789].x) - (_4070 * _2551[_16789].y))) - (_16783 * ((_4070 * _2551[_16789].x) + (_4072 * _2551[_16789].y)))) * _5618);
                                    float3 _5905 = abs(_5733);
                                    float _5907 = _5905.x;
                                    float _5909 = _5905.y;
                                    bool _5910 = _5907 >= _5909;
                                    bool _5918;
                                    if (_5910)
                                    {
                                        _5918 = _5907 >= _5905.z;
                                    }
                                    else
                                    {
                                        _5918 = _5910;
                                    }
                                    float _16791;
                                    float _16796;
                                    float _16801;
                                    int _16806;
                                    if (_5918)
                                    {
                                        bool _5924 = _5733.x > 0.0;
                                        float _16792;
                                        if (_5924)
                                        {
                                            _16792 = -_5733.z;
                                        }
                                        else
                                        {
                                            _16792 = _5733.z;
                                        }
                                        _16806 = _5924 ? 0 : 1;
                                        _16801 = _5907;
                                        _16796 = -_5733.y;
                                        _16791 = _16792;
                                    }
                                    else
                                    {
                                        bool _5944 = _5909 >= _5907;
                                        bool _5952;
                                        if (_5944)
                                        {
                                            _5952 = _5909 >= _5905.z;
                                        }
                                        else
                                        {
                                            _5952 = _5944;
                                        }
                                        float _16793;
                                        float _16798;
                                        float _16803;
                                        int _16808;
                                        if (_5952)
                                        {
                                            bool _5958 = _5733.y > 0.0;
                                            float _16799;
                                            if (_5958)
                                            {
                                                _16799 = _5733.z;
                                            }
                                            else
                                            {
                                                _16799 = -_5733.z;
                                            }
                                            _16808 = _5958 ? 2 : 3;
                                            _16803 = _5909;
                                            _16798 = _16799;
                                            _16793 = _5733.x;
                                        }
                                        else
                                        {
                                            bool _5976 = _5733.z > 0.0;
                                            float _16795;
                                            if (_5976)
                                            {
                                                _16795 = _5733.x;
                                            }
                                            else
                                            {
                                                _16795 = -_5733.x;
                                            }
                                            _16808 = _5976 ? 4 : 5;
                                            _16803 = _5905.z;
                                            _16798 = -_5733.y;
                                            _16793 = _16795;
                                        }
                                        _16806 = _16808;
                                        _16801 = _16803;
                                        _16796 = _16798;
                                        _16791 = _16793;
                                    }
                                    float2 _6001 = (float2(_16791, _16796) / float2(2.0 * _16801)) + float2(0.5);
                                    _6001.y = 1.0 - _6001.y;
                                    float3 _5757 = float3(fast::clamp(_5596 + (_6001 * float2(0.03125)), _5661, _5667), _5646);
                                    float _16811;
                                    do
                                    {
                                        if (_16806 == 0)
                                        {
                                            _16811 = _2284.sample_compare(_2284Smplr, _5757.xy, _5646);
                                            break;
                                        }
                                        else
                                        {
                                            if (_16806 == 1)
                                            {
                                                _16811 = _2295.sample_compare(_2295Smplr, _5757.xy, _5646);
                                                break;
                                            }
                                            else
                                            {
                                                if (_16806 == 2)
                                                {
                                                    _16811 = _2306.sample_compare(_2306Smplr, _5757.xy, _5646);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_16806 == 3)
                                                    {
                                                        _16811 = _2317.sample_compare(_2317Smplr, _5757.xy, _5646);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_16806 == 4)
                                                        {
                                                            _16811 = _2328.sample_compare(_2328Smplr, _5757.xy, _5646);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            _16811 = _2335.sample_compare(_2335Smplr, _5757.xy, _5646);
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
                                    _5761 = _16790 + _16811;
                                }
                                _16828 = _16790 / float(_5687);
                                break;
                            } while(false);
                            if (_16828 <= 0.0)
                            {
                                _16923 = _16421;
                                _16922 = _16418;
                                break;
                            }
                            _16923 = _16421 + ((_5526 * _16770) * _16828);
                            _16922 = _16418 + (((_5526 * _16828) * _14883.xyz) * powr(fast::max(0.0, dot(fast::normalize(_5426 + _3454), _16405)), _16404.w));
                            break;
                        } while(false);
                        _17296 = _16923;
                        _17295 = _16922;
                    }
                    else
                    {
                        _17296 = _16421;
                        _17295 = _16418;
                    }
                }
                float3 _16472;
                do
                {
                    float4 _6177 = _1404.sample(_1404Smplr, _3449._m7);
                    float3 _6185 = ((_6177.xyz * 2.0) - float3(1.0)) * _328._m15;
                    float _6103 = length(_6185);
                    if (_6103 == 0.0)
                    {
                        _16472 = _16421;
                        break;
                    }
                    float _6129 = _6103 * ((dot(_3449._m3, fast::normalize(float3x3(_328._m2[0].xyz, _328._m2[1].xyz, _328._m2[2].xyz) * _6185)) < (-0.25)) ? 0.25 : 1.0);
                    if (_6129 == 0.0)
                    {
                        _16472 = _16421;
                        break;
                    }
                    float3 _6145 = (_3449._m0 * 0.0500000007450580596923828125) + float3(float(_328._m11) * 0.0005000000237487256526947021484375);
                    float3 _6200 = floor(_6145);
                    float3 _6203 = _6145 - _6200;
                    float3 _6211 = (_6203 * _6203) * (float3(3.0) - (_6203 * 2.0));
                    float3 _6285 = fract(_6200 * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6294 = _6285 + float3(dot(_6285, _6285.yxz + float3(19.1900005340576171875)));
                    float _6296 = _6294.x;
                    float _6298 = _6294.y;
                    float _6301 = _6294.z;
                    float3 _6328 = fract((_6200 + float3(1.0, 0.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6337 = _6328 + float3(dot(_6328, _6328.yxz + float3(19.1900005340576171875)));
                    float _6339 = _6337.x;
                    float _6341 = _6337.y;
                    float _6344 = _6337.z;
                    float _6225 = _6211.x;
                    float3 _6371 = fract((_6200 + float3(0.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6380 = _6371 + float3(dot(_6371, _6371.yxz + float3(19.1900005340576171875)));
                    float _6382 = _6380.x;
                    float _6384 = _6380.y;
                    float _6387 = _6380.z;
                    float3 _6414 = fract((_6200 + float3(1.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6423 = _6414 + float3(dot(_6414, _6414.yxz + float3(19.1900005340576171875)));
                    float _6425 = _6423.x;
                    float _6427 = _6423.y;
                    float _6430 = _6423.z;
                    float _6243 = _6211.z;
                    float3 _6457 = fract((_6200 + float3(0.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6466 = _6457 + float3(dot(_6457, _6457.yxz + float3(19.1900005340576171875)));
                    float _6468 = _6466.x;
                    float _6470 = _6466.y;
                    float _6473 = _6466.z;
                    float3 _6500 = fract((_6200 + float3(1.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6509 = _6500 + float3(dot(_6500, _6500.yxz + float3(19.1900005340576171875)));
                    float _6511 = _6509.x;
                    float _6513 = _6509.y;
                    float _6516 = _6509.z;
                    float3 _6543 = fract((_6200 + float3(0.0, 1.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6552 = _6543 + float3(dot(_6543, _6543.yxz + float3(19.1900005340576171875)));
                    float _6554 = _6552.x;
                    float _6556 = _6552.y;
                    float _6559 = _6552.z;
                    float3 _6586 = fract((_6200 + float3(1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6595 = _6586 + float3(dot(_6586, _6586.yxz + float3(19.1900005340576171875)));
                    float _6597 = _6595.x;
                    float _6599 = _6595.y;
                    float _6602 = _6595.z;
                    float _6280 = mix(mix(mix(dot(_6203, float3(-1.0) + (fract(float3((_6296 + _6298) * _6301, (_6296 + _6301) * _6298, (_6298 + _6301) * _6296)) * 2.0)), dot(_6203 - float3(1.0, 0.0, 0.0), float3(-1.0) + (fract(float3((_6339 + _6341) * _6344, (_6339 + _6344) * _6341, (_6341 + _6344) * _6339)) * 2.0)), _6225), mix(dot(_6203 - float3(0.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_6382 + _6384) * _6387, (_6382 + _6387) * _6384, (_6384 + _6387) * _6382)) * 2.0)), dot(_6203 - float3(1.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_6425 + _6427) * _6430, (_6425 + _6430) * _6427, (_6427 + _6430) * _6425)) * 2.0)), _6225), _6243), mix(mix(dot(_6203 - float3(0.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_6468 + _6470) * _6473, (_6468 + _6473) * _6470, (_6470 + _6473) * _6468)) * 2.0)), dot(_6203 - float3(1.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_6511 + _6513) * _6516, (_6511 + _6516) * _6513, (_6513 + _6516) * _6511)) * 2.0)), _6225), mix(dot(_6203 - float3(0.0, 1.0, 1.0), float3(-1.0) + (fract(float3((_6554 + _6556) * _6559, (_6554 + _6559) * _6556, (_6556 + _6559) * _6554)) * 2.0)), dot(_6203 - float3(1.0), float3(-1.0) + (fract(float3((_6597 + _6599) * _6602, (_6597 + _6602) * _6599, (_6599 + _6602) * _6597)) * 2.0)), _6225), _6243), _6211.y);
                    _16472 = _16421 + fast::max(float3(0.0), ((_4509 + _16421) * _6129) * fast::clamp(powr(1.019999980926513671875 - abs(_6280), 5.0), 0.0, 1.0));
                    break;
                } while(false);
                bool _6647 = (_1002._m7 & 112) != int(0u);
                bool _6651 = (_1002._m7 & 8) != int(0u);
                bool _6654 = _1002._m14 != 0;
                float3 _16474;
                float3 _16475;
                _16475 = _16472;
                _16474 = _16418;
                float3 _17309;
                float3 _17310;
                float _17455;
                float _16685;
                for (int _16473 = 0; _16473 < _328._m27; _16685 = _17455, _16475 = _17310, _16474 = _17309, _16473++)
                {
                    float3 _6674 = fast::normalize(_328._m2 * float4(_328._m29[_16473]._m0.xyz, 0.0)).xyz;
                    float _6678 = dot(_6674, _16405);
                    float _16653;
                    if ((_6647 || _6651) || _6654)
                    {
                        _16653 = abs(_6678);
                    }
                    else
                    {
                        _16653 = fast::max(0.0, _6678);
                    }
                    if (_16653 <= 0.0)
                    {
                        _17455 = _16685;
                        _17310 = _16475;
                        _17309 = _16474;
                        continue;
                    }
                    float _16699;
                    if (_328._m29[_16473]._m5 > 0.0)
                    {
                        float _6793 = mix(1.0, _1739.sample(_1739Smplr, (((_3449._m0.xy + (_328._m41.xy * (_328._m41.z - _3449._m0.z))) - _328._m40.xy) * _328._m40.zw), level(0.0)).x, _328._m29[_16473]._m5 * fast::clamp(1.0 - ((_3449._m0.z - _328._m41.z) * _328._m41.w), 0.0, 1.0));
                        if (_6793 <= 0.0)
                        {
                            _17455 = _16685;
                            _17310 = _16475;
                            _17309 = _16474;
                            continue;
                        }
                        _16699 = _6793;
                    }
                    else
                    {
                        _16699 = 1.0;
                    }
                    float _16680;
                    do
                    {
                        if (_328._m29[_16473]._m3 == 0)
                        {
                            _16680 = 1.0;
                            break;
                        }
                        float2 _6845 = float2(1.0) / float2(int3(_1854.get_width(), _1854.get_height(), _1854.get_array_size()).xy);
                        bool _16672;
                        float _16681;
                        int _16656 = 0;
                        for (;;)
                        {
                            if (_16656 < _328._m29[_16473]._m3)
                            {
                                int _6928 = _16656 / 4;
                                int _6930 = spvSMod(_16656, 4);
                                float4 _6946 = _328._m29[_16473]._m7[_16656] * float4(_3449._m0 + (_4455 * _328._m29[_16473]._m2[_6928][_6930]), 1.0);
                                float _6949 = _6946.x * 0.5;
                                float _6950 = _6949 + 0.5;
                                float _6953 = _6946.y * 0.5;
                                float _6954 = 0.5 - _6953;
                                float _6956 = _6946.z;
                                float3 _6957 = float3(_6950, _6954, _6956);
                                float _6973 = _6845.x * 2.0;
                                float _6974 = fast::min(fast::min(_6950, _6954), fast::min(0.5 - _6949, _6953 + 0.5)) - _6973;
                                if ((isunordered(_6974, 0.0) || _6974 < 0.0))
                                {
                                    _16656++;
                                    continue;
                                }
                                float _7022 = float(_328._m29[_16473]._m4 + _16656);
                                int _16657;
                                float _16658;
                                _16658 = 0.0;
                                _16657 = -1;
                                float _16679;
                                for (; _16657 <= 1; _16658 = _16679, _16657++)
                                {
                                    _16679 = _16658;
                                    for (int _16677 = -1; _16677 <= 1; )
                                    {
                                        float4 _7049 = float4(_6957.xy + (float2(float(_16657), float(_16677)) * _6845), _7022, _6956);
                                        _16679 += _1854.sample_compare(_1854Smplr, _7049.xy, uint(rint(_7049.z)), _6956);
                                        _16677++;
                                        continue;
                                    }
                                }
                                float _7063 = _16658 * 0.111111111938953399658203125;
                                int _6994 = _16656 + 1;
                                bool _7000 = _328._m29[_16473]._m6 > 0.0;
                                float _16659;
                                if ((_6994 == _328._m29[_16473]._m3) && _7000)
                                {
                                    _16659 = mix(1.0, _7063, fast::clamp(_6974 / _328._m29[_16473]._m6, 0.0, 1.0));
                                }
                                else
                                {
                                    _16659 = _7063;
                                }
                                float _6870 = _6974 * 10.0;
                                bool _6872 = _6870 < 1.0;
                                bool _6879;
                                if (_6872)
                                {
                                    _6879 = _6994 < _328._m29[_16473]._m3;
                                }
                                else
                                {
                                    _6879 = _6872;
                                }
                                float _16669;
                                if (_6879)
                                {
                                    float4 _7088 = _328._m29[_16473]._m7[_6994] * float4(_3449._m0 + (_4455 * _328._m29[_16473]._m2[_6994 / 4][spvSMod(_6994, 4)]), 1.0);
                                    float _7091 = _7088.x * 0.5;
                                    float _7092 = _7091 + 0.5;
                                    float _7095 = _7088.y * 0.5;
                                    float _7096 = 0.5 - _7095;
                                    float _7098 = _7088.z;
                                    float3 _7099 = float3(_7092, _7096, _7098);
                                    float _7116 = fast::min(fast::min(_7092, _7096), fast::min(0.5 - _7091, _7095 + 0.5)) - _6973;
                                    float _16670;
                                    if (_7116 >= 0.0)
                                    {
                                        float _7164 = float(_328._m29[_16473]._m4 + _6994);
                                        int _16664;
                                        float _16665;
                                        _16665 = 0.0;
                                        _16664 = -1;
                                        float _16676;
                                        for (; _16664 <= 1; _16665 = _16676, _16664++)
                                        {
                                            _16676 = _16665;
                                            for (int _16674 = -1; _16674 <= 1; )
                                            {
                                                float4 _7191 = float4(_7099.xy + (float2(float(_16664), float(_16674)) * _6845), _7164, _7098);
                                                _16676 += _1854.sample_compare(_1854Smplr, _7191.xy, uint(rint(_7191.z)), _7098);
                                                _16674++;
                                                continue;
                                            }
                                        }
                                        float _7205 = _16665 * 0.111111111938953399658203125;
                                        float _16666;
                                        if (((_16656 + 2) == _328._m29[_16473]._m3) && _7000)
                                        {
                                            _16666 = mix(1.0, _7205, fast::clamp(_7116 / _328._m29[_16473]._m6, 0.0, 1.0));
                                        }
                                        else
                                        {
                                            _16666 = _7205;
                                        }
                                        _16670 = mix(_16666, _16659, _6870);
                                    }
                                    else
                                    {
                                        float _16671;
                                        if (_7000)
                                        {
                                            _16671 = mix(1.0, _16659, _6870);
                                        }
                                        else
                                        {
                                            _16671 = _16659;
                                        }
                                        _16670 = _16671;
                                    }
                                    _16669 = _16670;
                                }
                                else
                                {
                                    _16669 = _16659;
                                }
                                _16681 = _16669;
                                _16672 = true;
                                break;
                            }
                            else
                            {
                                _16681 = _16685;
                                _16672 = false;
                                break;
                            }
                        }
                        if (_16672)
                        {
                            _16680 = _16681;
                            break;
                        }
                        _16680 = 1.0;
                        break;
                    } while(false);
                    float _6720 = _16699 * _16680;
                    if (_6720 <= 0.0)
                    {
                        _17455 = _16680;
                        _17310 = _16475;
                        _17309 = _16474;
                        continue;
                    }
                    float3 _7225 = (_328._m29[_16473]._m1.xyz * _328._m29[_16473]._m1.w) * _328._m13;
                    float3 _7238 = powr(fast::max(mix(float3(dot(_7225, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _7225, float3(_328._m14)), float3(0.0)), float3(2.2000000476837158203125));
                    _17455 = _16680;
                    _17310 = _16475 + ((_7238 * _16653) * _6720);
                    _17309 = _16474 + (((_7238 * _6720) * _14883.xyz) * powr(fast::max(0.0, dot(fast::normalize(_6674 + _3454), _16405)), _16404.w));
                }
                _16482 = _16474;
                _16477 = _16475;
                _16476 = _4509;
            }
            else
            {
                _16482 = float3(0.0);
                _16477 = float3(0.0);
                _16476 = float3(0.0);
            }
            float3 _16491;
            float3 _16492;
            float3 _16493;
            if (_4058 > 0.0)
            {
                float3 _4096 = float3(_4058);
                bool _7290;
                if (_3469)
                {
                    _7290 = (_1002._m7 & 120) == 0;
                }
                else
                {
                    _7290 = _3469;
                }
                float3 _7293 = fast::normalize(_3449._m1);
                float3 _16479;
                _16479 = float3(0.0);
                float3 _17311;
                for (int _16478 = 0; _16478 < _328._m27; _16479 = _17311, _16478++)
                {
                    float _7306 = dot(_328._m29[_16478]._m0.xyz, _7293);
                    float _16631;
                    if (_7290)
                    {
                        _16631 = fast::max(0.0, _7306);
                    }
                    else
                    {
                        _16631 = abs(_7306);
                    }
                    if (_16631 <= 0.0)
                    {
                        _17311 = _16479;
                        continue;
                    }
                    float _16633;
                    if (_328._m29[_16478]._m5 > 0.0)
                    {
                        _16633 = mix(1.0, _1739.sample(_1739Smplr, (((_3449._m0.xy + (_328._m41.xy * (_328._m41.z - _3449._m0.z))) - _328._m40.xy) * _328._m40.zw), level(0.0)).x, _328._m29[_16478]._m5 * fast::clamp(1.0 - ((_3449._m0.z - _328._m41.z) * _328._m41.w), 0.0, 1.0));
                    }
                    else
                    {
                        _16633 = 1.0;
                    }
                    float _16646;
                    if (_16633 > 0.0)
                    {
                        float _16636;
                        do
                        {
                            int _7422 = _328._m29[_16478]._m3 - 1;
                            if (_7422 < 0)
                            {
                                _16636 = 1.0;
                                break;
                            }
                            float4 _7503 = _328._m29[_16478]._m7[_7422] * float4(_3449._m0 + (_7293 * _328._m29[_16478]._m2[_7422 / 4][spvSMod(_7422, 4)]), 1.0);
                            float _7506 = _7503.x * 0.5;
                            float _7507 = _7506 + 0.5;
                            float _7510 = _7503.y * 0.5;
                            float _7511 = 0.5 - _7510;
                            float _7513 = _7503.z;
                            float _7531 = fast::min(fast::min(_7507, _7511), fast::min(0.5 - _7506, _7510 + 0.5)) - ((float2(1.0) / float2(int3(_1854.get_width(), _1854.get_height(), _1854.get_array_size()).xy)).x * 2.0);
                            if ((isunordered(_7531, 0.0) || _7531 < 0.0))
                            {
                                _16636 = 1.0;
                                break;
                            }
                            float4 _7458 = float4(_7507, _7511, float(_328._m29[_16478]._m4 + _7422), _7513);
                            float _7460 = _1854.sample_compare(_1854Smplr, _7458.xy, uint(rint(_7458.z)), _7513);
                            float _16635;
                            if (_328._m29[_16478]._m6 > 0.0)
                            {
                                _16635 = mix(1.0, _7460, fast::clamp(_7531 / _328._m29[_16478]._m6, 0.0, 1.0));
                            }
                            else
                            {
                                _16635 = _7460;
                            }
                            _16636 = _16635;
                            break;
                        } while(false);
                        _16646 = _16633 * _16636;
                    }
                    else
                    {
                        _16646 = _16633;
                    }
                    float3 _7553 = (_328._m29[_16478]._m1.xyz * _328._m29[_16478]._m1.w) * _328._m13;
                    _17311 = _16479 + ((powr(fast::max(mix(float3(dot(_7553, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _7553, float3(_328._m14)), float3(0.0)), float3(2.2000000476837158203125)) * _16631) * _16646);
                }
                _16493 = mix(_16476, _3449._m9, _4096);
                _16492 = mix(_16477, _3449._m10 + _16479, _4096);
                _16491 = _16482 * (1.0 - _4058);
            }
            else
            {
                _16493 = _16476;
                _16492 = _16477;
                _16491 = _16482;
            }
            float _16541;
            do
            {
                if (_328._m43.x <= 0.0)
                {
                    _16541 = 1.0;
                    break;
                }
                float4 _7593 = _328._m42 * float4(_3449._m0, 1.0);
                float _7595 = _7593.w;
                if (_7595 > 0.0)
                {
                    float2 _7612 = float2(((_7593.x / _7595) * 0.5) + 0.5, 0.5 - ((_7593.y / _7595) * 0.5));
                    bool _7615 = all(_7612 >= float2(0.0));
                    bool _7621;
                    if (_7615)
                    {
                        _7621 = all(_7612 <= float2(1.0));
                    }
                    else
                    {
                        _7621 = _7615;
                    }
                    if (_7621)
                    {
                        float4 _7625 = _1487.sample(_1487Smplr, _7612, level(0.0));
                        if (abs(_7625.y - _7595) < ((0.02999999932944774627685546875 * _7595) + 0.0500000007450580596923828125))
                        {
                            _16541 = _7625.x;
                            break;
                        }
                    }
                }
                float _16540;
                if (gl_FragCoord.z >= 0.89999997615814208984375)
                {
                    _16540 = (gl_FragCoord.z - 0.89999997615814208984375) * 10.0;
                }
                else
                {
                    _16540 = gl_FragCoord.z;
                }
                float _7671 = (_328._m9.x * _328._m9.y) / ((_16540 * (_328._m9.y - _328._m9.x)) + _328._m9.x);
                float4 _7680 = _1487.sample(_1487Smplr, (gl_FragCoord.xy / float2(_328._m0.zw)), level(0.0));
                if (abs(_7680.y - _7671) < ((0.02999999932944774627685546875 * _7671) + 0.0500000007450580596923828125))
                {
                    _16541 = _7680.x;
                    break;
                }
                _16541 = 1.0;
                break;
            } while(false);
            float4 _3604 = out.m_3443;
            float3 _7717 = powr(fast::max((powr(fast::max(_3604.xyz, float3(0.0)), float3(2.2000000476837158203125)) * (((_16493 * (1.0 - (in.m_3382 * _328._m16))) * _16541) + _16492)) + _16491, float3(0.0)), float3(0.4545454680919647216796875));
            out.m_3443.x = _7717.x;
            out.m_3443.y = _7717.y;
            out.m_3443.z = _7717.z;
            float4 _3617 = out.m_3443;
            float _7725 = _328._m6.w * _328._m34;
            float3 _7799 = transpose(float3x3(_328._m2[0].xyz, _328._m2[1].xyz, _328._m2[2].xyz)) * _328._m2[3].xyz;
            float3 _7800 = -_7799;
            float _7752 = _7800.z;
            float _7756 = fast::min(_7752, _3449._m0.z);
            float _7760 = fast::max(_7752, _3449._m0.z);
            float _7763 = _7760 - _7756;
            float _16622;
            if (_7763 > 1.0)
            {
                _16622 = ((fast::min(_7760, _328._m35) - fast::min(_7756, _328._m35)) + (_328._m37 * (exp((-fast::max(fast::max(_7756, _328._m35) - _328._m35, 0.0)) / _328._m37) - exp((-fast::max(fast::max(_7760, _328._m35) - _328._m35, 0.0)) / _328._m37)))) / _7763;
            }
            else
            {
                _16622 = exp((-fast::max((0.5 * (_7756 + _7760)) - _328._m35, 0.0)) / _328._m37);
            }
            float3 _3630 = mix(_3617.xyz, _328._m6.xyz, float3(_7725 * smoothstep(_328._m7.x, fast::max(_328._m7.y, _328._m7.x + 1.0), _3459 * mix(_16622, 1.0, _328._m36))));
            out.m_3443.x = _3630.x;
            out.m_3443.y = _3630.y;
            out.m_3443.z = _3630.z;
            float _16627;
            do
            {
                if (_328._m6.w <= 0.0)
                {
                    _16627 = 0.0;
                    break;
                }
                float _16623;
                do
                {
                    if (_328._m28.y <= 0.0)
                    {
                        _16623 = 0.0;
                        break;
                    }
                    _16623 = smoothstep(_328._m28.x, fast::max(_328._m28.y, _328._m28.x + 1.0), distance(_7800, _3449._m0));
                    break;
                } while(false);
                float _16626;
                do
                {
                    if (_328._m7.w <= 0.0)
                    {
                        _16626 = 0.0;
                        break;
                    }
                    float _16625;
                    _16625 = 0.0;
                    for (int _16624 = 0; _16624 < 16; )
                    {
                        float2 _7967 = mix(_7800.xy, _3449._m0.xy, float2((float(_16624) + 0.5) * 0.0625));
                        float2 _7978 = fast::min(_7967 - _328._m8.xy, _328._m8.zw - _7967);
                        _16625 += (1.0 - smoothstep(0.0, _328._m7.w, fast::min(_7978.x, _7978.y)));
                        _16624++;
                        continue;
                    }
                    _16626 = 1.0 - exp(-(((_16625 * 0.375) * distance(_7800.xy, _3449._m0.xy)) / _328._m7.w));
                    break;
                } while(false);
                _16627 = _328._m6.w * fast::max(_16623, _16626);
                break;
            } while(false);
            if (_16627 > 0.0)
            {
                float4 _3646 = out.m_3443;
                float3 _8018 = fast::normalize(_3449._m0 + _7799);
                float4 _8052 = _901.sample(_901Smplr, float3(-_8018.x, _8018.yz));
                float _8075 = fast::max(dot(_8018, _328._m31.xyz), 0.0);
                float _8079 = 1.0 - abs(_8018.z);
                float _16629;
                do
                {
                    if (_328._m7.z <= 0.0)
                    {
                        _16629 = 0.0;
                        break;
                    }
                    float3 _8134 = fast::normalize(_8018);
                    float _8136 = _8134.z;
                    float _16628;
                    if (_8136 > 0.0)
                    {
                        _16628 = fast::clamp((fast::max(_328._m35 - _7752, 0.0) + (_328._m37 * exp((-fast::max(fast::max(_7752, _328._m35) - _328._m35, 0.0)) / _328._m37))) / (_8136 * _328._m7.y), 0.0, 1.0);
                    }
                    else
                    {
                        _16628 = 1.0;
                    }
                    _16629 = (_7725 * (1.0 - smoothstep(0.0, _328._m7.z, _8136))) * mix(_16628, 1.0, _328._m36);
                    break;
                } while(false);
                float3 _3654 = mix(_3646.xyz, mix((_8052.xyz * _328._m30.xyz) + (_328._m33.xyz * ((((((_8075 * _8075) * _8075) * _8075) * _8079) * _8079) + (0.5 * powr(_8075, 64.0)))), _328._m6.xyz, float3(fast::max(_16629, _328._m6.w * _328._m30.w))), float3(_16627));
                out.m_3443.x = _3654.x;
                out.m_3443.y = _3654.y;
                out.m_3443.z = _3654.z;
            }
        }
        else
        {
            float4 _15455;
            if ((_1002._m14 & 33554432) == 33554432)
            {
                float3 _8266 = transpose(float3x3(_328._m2[0].xyz, _328._m2[1].xyz, _328._m2[2].xyz)) * _328._m2[3].xyz;
                float3 _8267 = -_8266;
                float3 _8222 = fast::normalize(_3449._m0 + _8266);
                float3 _8227 = faceforward(fast::normalize(_3449._m1), _8222, _3449._m1);
                float _8232 = fast::clamp(1.0 + dot(_8227, _8222), 0.0, 1.0);
                float3 _8235 = reflect(_8222, _8227);
                float4 _8283 = _901.sample(_901Smplr, float3(-_8235.x, _8235.yz));
                float _8306 = fast::max(dot(_8235, _328._m31.xyz), 0.0);
                float _8310 = 1.0 - abs(_8235.z);
                float _15454;
                do
                {
                    if (_328._m7.z <= 0.0)
                    {
                        _15454 = 0.0;
                        break;
                    }
                    float3 _8365 = fast::normalize(_8235);
                    float _8367 = _8365.z;
                    float _15453;
                    if (_8367 > 0.0)
                    {
                        float _8371 = _8267.z;
                        _15453 = fast::clamp((fast::max(_328._m35 - _8371, 0.0) + (_328._m37 * exp((-fast::max(fast::max(_8371, _328._m35) - _328._m35, 0.0)) / _328._m37))) / (_8367 * _328._m7.y), 0.0, 1.0);
                    }
                    else
                    {
                        _15453 = 1.0;
                    }
                    _15454 = ((_328._m6.w * _328._m34) * (1.0 - smoothstep(0.0, _328._m7.z, _8367))) * mix(_15453, 1.0, _328._m36);
                    break;
                } while(false);
                float3 _8294 = mix((_8283.xyz * _328._m30.xyz) + (_328._m33.xyz * ((((((_8306 * _8306) * _8306) * _8306) * _8310) * _8310) + (0.5 * powr(_8306, 64.0)))), _328._m6.xyz, float3(fast::max(_15454, _328._m6.w * _328._m30.w)));
                _15455 = float4(_8294, mix(0.07999999821186065673828125, 1.0, (((_8232 * _8232) * _8232) * _8232) * _8232)) * _3449._m8;
            }
            else
            {
                float4 _15452;
                do
                {
                    if ((_1002._m14 & 2048) == 2048)
                    {
                        _15452 = mix(_1117.sample(_1117Smplr, _3449._m6), _1121.sample(_1121Smplr, _3449._m6), float4(_1002._m21));
                        break;
                    }
                    _15452 = _1117.sample(_1117Smplr, _3449._m6);
                    break;
                } while(false);
                _15455 = _15452 * _3449._m8;
            }
            float4 _15458;
            if (_328._m26 == 2)
            {
                float3 _15456;
                do
                {
                    int3 _8529 = clamp(int3(floor(((_3449._m0 - _328._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_328._m5._m3.xyz) - int3(1));
                    int _8556 = (((((_8529.z * int(_328._m5._m3.y)) + _8529.y) * int(_328._m5._m3.x)) + _8529.x) * 2) + 1;
                    if (_1330._m0[_8556] < 3)
                    {
                        _15456 = float3(0.0, 0.20000000298023223876953125, 1.0);
                        break;
                    }
                    else
                    {
                        if (_1330._m0[_8556] < 6)
                        {
                            _15456 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                            break;
                        }
                        else
                        {
                            if (_1330._m0[_8556] < 9)
                            {
                                _15456 = float3(1.0, 0.60000002384185791015625, 0.0);
                                break;
                            }
                        }
                    }
                    _15456 = float3(1.0, 0.100000001490116119384765625, 0.0);
                    break;
                } while(false);
                float3 _8478 = _15456 * (0.5 + dot(_15455.xyz, float3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625)));
                float4 _15147 = _15455;
                _15147.x = _8478.x;
                _15147.y = _8478.y;
                _15147.z = _8478.z;
                _15458 = _15147;
            }
            else
            {
                _15458 = _15455;
            }
            out.m_3443 = _15458;
            if ((_1002._m14 & 65536) == 65536)
            {
                float _8601 = fast::clamp((_3459 - _328._m17) * 0.0078125, 0.0, 1.0);
                float3 _15658;
                float3 _15659;
                float3 _15664;
                if (_8601 < 1.0)
                {
                    float4 _15586;
                    float3 _15587;
                    if ((_1002._m14 & 131072) == 131072)
                    {
                        _15587 = fast::normalize(_3449._m3);
                        _15586 = float4(_15458.xyz, powr(1.0 + _1002._m11, 4.0));
                    }
                    else
                    {
                        float3 _8733 = float3(_3449._m6, 1.0);
                        float3 _8744 = float3(_1002._m9, _1002._m9, 1.0);
                        float3 _8768 = float3(_3449._m6, 2.0);
                        float4 _8769 = _978.sample(_978Smplr, _8768.xy, uint(rint(_8768.z)));
                        float2 _8801;
                        _8801.x = _978.calculate_clamped_lod(_978Smplr, _3449._m6);
                        _8801.y = _978.calculate_unclamped_lod(_978Smplr, _3449._m6);
                        float _8823 = powr(1.0 + (_1002._m11 * _8769.w), 4.0);
                        _15587 = fast::normalize(float3x3(_3449._m4, _3449._m5, _3449._m3) * (((_978.sample(_978Smplr, _8733.xy, uint(rint(_8733.z))).xyz * 2.0) - float3(1.0)) * _8744));
                        _15586 = float4(_8769.xyz * _1002._m10, _8823 * fast::min(1.0 / (1.0 + (_8823 * ((1.0 / fast::clamp(length(((_978.sample(_978Smplr, _8733.xy, uint(rint(_8733.z)), level(0.0)).xyz * 2.0) - float3(1.0)) * _8744), 0.0, 1.0)) - 1.0))), 1.0 / (1.0 + (_8823 * ((1.0 / fast::clamp(length(((_978.sample(_978Smplr, _8733.xy, uint(rint(_8733.z)), level(fast::max(1.0, _8801.x))).xyz * 2.0) - float3(1.0)) * _8744), 0.0, 1.0)) - 1.0)))));
                    }
                    float3 _8875 = powr(fast::max(_15586.xyz, float3(0.0)), float3(2.2000000476837158203125));
                    float4 _15162;
                    _15162.x = _8875.x;
                    _15162.y = _8875.y;
                    _15162.z = _8875.z;
                    float _8883 = fract(sin(dot(_3449._m0, float3(12.98980045318603515625, 78.233001708984375, 45.16400146484375))) * 43758.546875) * 6.28318500518798828125;
                    float _8613 = sin(_8883);
                    float _8615 = cos(_8883);
                    float3 _8998 = fast::normalize(_3449._m1);
                    float _9019 = 0.5 * _8998.z;
                    float4 _9057 = _1419.sample(_1419Smplr, _3449._m7);
                    float4 _9064 = _1419.sample(_1419Smplr, _3449._m7);
                    float _9029 = fast::max(0.25, _9057.y) * (1.0 - (_9064.x * _328._m16));
                    float3 _15589;
                    _15589 = float3(0.0);
                    for (int _15588 = 0; _15588 < _328._m27; )
                    {
                        float3 _9117 = (_328._m29[_15588]._m1.xyz * _328._m29[_15588]._m1.w) * _328._m13;
                        _15589 += (powr(fast::max(mix(float3(dot(_9117, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _9117, float3(_328._m14)), float3(0.0)), float3(2.2000000476837158203125)) * fast::max(_328._m29[_15588]._m0.z, 0.0));
                        _15588++;
                        continue;
                    }
                    float3 _9052 = (powr(fast::max((powr(float3(2.0) + _901.sample(_901Smplr, _8998, level(6.0)).xyz, float3(2.0)) * float3(_328._m12)) * _9029, float3(0.0)), float3(2.2000000476837158203125)) * mix(0.5, 1.0, 0.5 + _9019)) + (((_15589 * float3(0.1500000059604644775390625, 0.1599999964237213134765625, 0.0900000035762786865234375)) * powr(fast::max(float3(_9029), float3(0.0)), float3(2.2000000476837158203125))) * (0.5 - _9019));
                    float3 _15601;
                    float3 _15604;
                    if (_328._m23 == 0)
                    {
                        int3 _9158 = clamp(int3(floor(((_3449._m0 - _328._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_328._m5._m3.xyz) - int3(1));
                        int _9179 = ((((_9158.z * int(_328._m5._m3.y)) + _9158.y) * int(_328._m5._m3.x)) + _9158.x) * 2;
                        int _9185 = _9179 + 1;
                        float3 _15602;
                        float3 _15605;
                        _15605 = float3(0.0);
                        _15602 = float3(0.0);
                        float3 _16305;
                        float3 _16306;
                        for (int _15590 = 0; _15590 < _1330._m0[_9185]; _15605 = _16306, _15602 = _16305, _15590++)
                        {
                            int _8928 = _1330._m0[_9179] + _15590;
                            do
                            {
                                float3 _9222 = _2935._m1[_1347._m0[_8928]]._m0.xyz - _3449._m0;
                                float _9231 = fast::clamp(1.0 - (length(_9222) / _2935._m1[_1347._m0[_8928]]._m0.w), 0.0, 1.0);
                                if (_9231 <= 0.0)
                                {
                                    _16306 = _15605;
                                    _16305 = _15602;
                                    break;
                                }
                                float3 _9245 = fast::normalize(_328._m2 * float4(_9222, 0.0)).xyz;
                                float _9260 = dot(_9245, _15587);
                                float _16153;
                                if ((((_1002._m7 & 112) != int(0u)) || ((_1002._m7 & 8) != int(0u))) || (_1002._m14 != 0))
                                {
                                    _16153 = abs(_9260);
                                }
                                else
                                {
                                    _16153 = fast::max(0.0, _9260);
                                }
                                if ((_9231 * _16153) <= 0.0)
                                {
                                    _16306 = _15605;
                                    _16305 = _15602;
                                    break;
                                }
                                float3 _9332 = (_2935._m1[_1347._m0[_8928]]._m1.xyz * _2935._m1[_1347._m0[_8928]]._m1.w) * _328._m13;
                                float3 _9345 = powr(fast::max(mix(float3(dot(_9332, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _9332, float3(_328._m14)) * _9231, float3(0.0)), float3(2.2000000476837158203125));
                                float _16211;
                                do
                                {
                                    if (_2935._m1[_1347._m0[_8928]]._m2.x < 0.0)
                                    {
                                        _16211 = 1.0;
                                        break;
                                    }
                                    float2 _9408 = float2(int2(_2284.get_width(), _2284.get_height()));
                                    float2 _9415 = _2935._m1[_1347._m0[_8928]]._m2 / _9408;
                                    float3 _9425 = _3449._m0 - _2935._m1[_1347._m0[_8928]]._m0.xyz;
                                    float _9437 = ((_2935._m1[_1347._m0[_8928]]._m0.w * 3.0) * (length(_9425) / _2935._m1[_1347._m0[_8928]]._m0.w)) * 0.004999999888241291046142578125;
                                    float3 _9459 = (_3449._m0 + ((_3449._m1 * _9437) * (1.0 - fast::max(dot(_3449._m1, fast::normalize(-_9425)), 0.0)))) - _2935._m1[_1347._m0[_8928]]._m0.xyz;
                                    float _9465 = length(_9459) / _2935._m1[_1347._m0[_8928]]._m0.w;
                                    float3 _9596 = abs(_9459);
                                    float _9598 = _9596.x;
                                    float _9600 = _9596.y;
                                    bool _9601 = _9598 >= _9600;
                                    bool _9609;
                                    if (_9601)
                                    {
                                        _9609 = _9598 >= _9596.z;
                                    }
                                    else
                                    {
                                        _9609 = _9601;
                                    }
                                    int _16156;
                                    if (_9609)
                                    {
                                        _16156 = (_9459.x > 0.0) ? 0 : 1;
                                    }
                                    else
                                    {
                                        bool _9635 = _9600 >= _9598;
                                        bool _9643;
                                        if (_9635)
                                        {
                                            _9643 = _9600 >= _9596.z;
                                        }
                                        else
                                        {
                                            _9643 = _9635;
                                        }
                                        int _16158;
                                        if (_9643)
                                        {
                                            _16158 = (_9459.y > 0.0) ? 2 : 3;
                                        }
                                        else
                                        {
                                            _16158 = (_9459.z > 0.0) ? 4 : 5;
                                        }
                                        _16156 = _16158;
                                    }
                                    float3 _16161;
                                    float3 _16166;
                                    if (_16156 == 0)
                                    {
                                        _16166 = float3(0.0, -1.0, 0.0);
                                        _16161 = float3(0.0, 0.0, -1.0);
                                    }
                                    else
                                    {
                                        float3 _16162;
                                        float3 _16167;
                                        if (_16156 == 1)
                                        {
                                            _16167 = float3(0.0, -1.0, 0.0);
                                            _16162 = float3(0.0, 0.0, 1.0);
                                        }
                                        else
                                        {
                                            float3 _16163;
                                            float3 _16168;
                                            if (_16156 == 2)
                                            {
                                                _16168 = float3(0.0, 0.0, 1.0);
                                                _16163 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                bool _9707 = _16156 == 3;
                                                float3 _16164;
                                                if (_9707)
                                                {
                                                    _16164 = float3(1.0, 0.0, 0.0);
                                                }
                                                else
                                                {
                                                    _16164 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_16156 == 4));
                                                }
                                                _16168 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_9707));
                                                _16163 = _16164;
                                            }
                                            _16167 = _16168;
                                            _16162 = _16163;
                                        }
                                        _16166 = _16167;
                                        _16161 = _16162;
                                    }
                                    float2 _9477 = float2(0.5) / _9408;
                                    float2 _9480 = _9415 + _9477;
                                    float2 _9486 = (_9415 + float2(0.03125)) - _9477;
                                    float _9493 = _9231 * fast::clamp(1.0 - (_3459 * 0.00048828125), 0.0, 1.0);
                                    int _16171;
                                    if (_9493 > 0.300000011920928955078125)
                                    {
                                        _16171 = 1;
                                    }
                                    else
                                    {
                                        _16171 = (_9493 > 0.100000001490116119384765625) ? 2 : 4;
                                    }
                                    int _9506 = max(1, (_328._m18 / _16171));
                                    float _16173;
                                    _16173 = 0.0;
                                    float _9580;
                                    for (int _16172 = 0; _16172 < _9506; _16173 = _9580, _16172++)
                                    {
                                        float3 _9552 = _9459 + (((_16161 * ((_8615 * _2551[_16172].x) - (_8613 * _2551[_16172].y))) - (_16166 * ((_8613 * _2551[_16172].x) + (_8615 * _2551[_16172].y)))) * _9437);
                                        float3 _9724 = abs(_9552);
                                        float _9726 = _9724.x;
                                        float _9728 = _9724.y;
                                        bool _9729 = _9726 >= _9728;
                                        bool _9737;
                                        if (_9729)
                                        {
                                            _9737 = _9726 >= _9724.z;
                                        }
                                        else
                                        {
                                            _9737 = _9729;
                                        }
                                        float _16174;
                                        float _16179;
                                        float _16184;
                                        int _16189;
                                        if (_9737)
                                        {
                                            bool _9743 = _9552.x > 0.0;
                                            float _16175;
                                            if (_9743)
                                            {
                                                _16175 = -_9552.z;
                                            }
                                            else
                                            {
                                                _16175 = _9552.z;
                                            }
                                            _16189 = _9743 ? 0 : 1;
                                            _16184 = _9726;
                                            _16179 = -_9552.y;
                                            _16174 = _16175;
                                        }
                                        else
                                        {
                                            bool _9763 = _9728 >= _9726;
                                            bool _9771;
                                            if (_9763)
                                            {
                                                _9771 = _9728 >= _9724.z;
                                            }
                                            else
                                            {
                                                _9771 = _9763;
                                            }
                                            float _16176;
                                            float _16181;
                                            float _16186;
                                            int _16191;
                                            if (_9771)
                                            {
                                                bool _9777 = _9552.y > 0.0;
                                                float _16182;
                                                if (_9777)
                                                {
                                                    _16182 = _9552.z;
                                                }
                                                else
                                                {
                                                    _16182 = -_9552.z;
                                                }
                                                _16191 = _9777 ? 2 : 3;
                                                _16186 = _9728;
                                                _16181 = _16182;
                                                _16176 = _9552.x;
                                            }
                                            else
                                            {
                                                bool _9795 = _9552.z > 0.0;
                                                float _16178;
                                                if (_9795)
                                                {
                                                    _16178 = _9552.x;
                                                }
                                                else
                                                {
                                                    _16178 = -_9552.x;
                                                }
                                                _16191 = _9795 ? 4 : 5;
                                                _16186 = _9724.z;
                                                _16181 = -_9552.y;
                                                _16176 = _16178;
                                            }
                                            _16189 = _16191;
                                            _16184 = _16186;
                                            _16179 = _16181;
                                            _16174 = _16176;
                                        }
                                        float2 _9820 = (float2(_16174, _16179) / float2(2.0 * _16184)) + float2(0.5);
                                        _9820.y = 1.0 - _9820.y;
                                        float3 _9576 = float3(fast::clamp(_9415 + (_9820 * float2(0.03125)), _9480, _9486), _9465);
                                        float _16194;
                                        do
                                        {
                                            if (_16189 == 0)
                                            {
                                                _16194 = _2284.sample_compare(_2284Smplr, _9576.xy, _9465);
                                                break;
                                            }
                                            else
                                            {
                                                if (_16189 == 1)
                                                {
                                                    _16194 = _2295.sample_compare(_2295Smplr, _9576.xy, _9465);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_16189 == 2)
                                                    {
                                                        _16194 = _2306.sample_compare(_2306Smplr, _9576.xy, _9465);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_16189 == 3)
                                                        {
                                                            _16194 = _2317.sample_compare(_2317Smplr, _9576.xy, _9465);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            if (_16189 == 4)
                                                            {
                                                                _16194 = _2328.sample_compare(_2328Smplr, _9576.xy, _9465);
                                                                break;
                                                            }
                                                            else
                                                            {
                                                                _16194 = _2335.sample_compare(_2335Smplr, _9576.xy, _9465);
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
                                        _9580 = _16173 + _16194;
                                    }
                                    _16211 = _16173 / float(_9506);
                                    break;
                                } while(false);
                                if (_16211 <= 0.0)
                                {
                                    _16306 = _15605;
                                    _16305 = _15602;
                                    break;
                                }
                                _16306 = _15605 + ((_9345 * _16153) * _16211);
                                _16305 = _15602 + (((_9345 * _16211) * _15162.xyz) * powr(fast::max(0.0, dot(fast::normalize(_9245 + _3454), _15587)), _15586.w));
                                break;
                            } while(false);
                        }
                        _15604 = _15605;
                        _15601 = _15602;
                    }
                    else
                    {
                        _15604 = float3(0.0);
                        _15601 = float3(0.0);
                    }
                    float3 _15600;
                    float3 _15603;
                    _15603 = _15604;
                    _15600 = _15601;
                    spvUnsafeArray<uint4, 4> _8896;
                    float3 _17131;
                    float3 _17132;
                    for (int _15591 = 0; _15591 < _2965._m0; _15603 = _17132, _15600 = _17131, _15591++)
                    {
                        _8896[0] = _2972._m0[0u];
                        _8896[1] = _2972._m0[1u];
                        _8896[2] = _2972._m0[2u];
                        _8896[3] = _2972._m0[3u];
                        if ((_8896[_15591 >> 7][(_15591 >> 5) & 3] & (1u << uint(_15591 & 31))) != 0u)
                        {
                            float3 _16125;
                            float3 _16126;
                            do
                            {
                                float3 _9946 = _2965._m1[_15591]._m0.xyz - _3449._m0;
                                float _9955 = fast::clamp(1.0 - (length(_9946) / _2965._m1[_15591]._m0.w), 0.0, 1.0);
                                if (_9955 <= 0.0)
                                {
                                    _16126 = _15603;
                                    _16125 = _15600;
                                    break;
                                }
                                float3 _9969 = fast::normalize(_328._m2 * float4(_9946, 0.0)).xyz;
                                float _9984 = dot(_9969, _15587);
                                float _15973;
                                if ((((_1002._m7 & 112) != int(0u)) || ((_1002._m7 & 8) != int(0u))) || (_1002._m14 != 0))
                                {
                                    _15973 = abs(_9984);
                                }
                                else
                                {
                                    _15973 = fast::max(0.0, _9984);
                                }
                                if ((_9955 * _15973) <= 0.0)
                                {
                                    _16126 = _15603;
                                    _16125 = _15600;
                                    break;
                                }
                                float3 _10056 = (_2965._m1[_15591]._m1.xyz * _2965._m1[_15591]._m1.w) * _328._m13;
                                float3 _10069 = powr(fast::max(mix(float3(dot(_10056, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _10056, float3(_328._m14)) * _9955, float3(0.0)), float3(2.2000000476837158203125));
                                float _16031;
                                do
                                {
                                    if (_2965._m1[_15591]._m2.x < 0.0)
                                    {
                                        _16031 = 1.0;
                                        break;
                                    }
                                    float2 _10132 = float2(int2(_2284.get_width(), _2284.get_height()));
                                    float2 _10139 = _2965._m1[_15591]._m2 / _10132;
                                    float3 _10149 = _3449._m0 - _2965._m1[_15591]._m0.xyz;
                                    float _10161 = ((_2965._m1[_15591]._m0.w * 3.0) * (length(_10149) / _2965._m1[_15591]._m0.w)) * 0.004999999888241291046142578125;
                                    float3 _10183 = (_3449._m0 + ((_3449._m1 * _10161) * (1.0 - fast::max(dot(_3449._m1, fast::normalize(-_10149)), 0.0)))) - _2965._m1[_15591]._m0.xyz;
                                    float _10189 = length(_10183) / _2965._m1[_15591]._m0.w;
                                    float3 _10320 = abs(_10183);
                                    float _10322 = _10320.x;
                                    float _10324 = _10320.y;
                                    bool _10325 = _10322 >= _10324;
                                    bool _10333;
                                    if (_10325)
                                    {
                                        _10333 = _10322 >= _10320.z;
                                    }
                                    else
                                    {
                                        _10333 = _10325;
                                    }
                                    int _15976;
                                    if (_10333)
                                    {
                                        _15976 = (_10183.x > 0.0) ? 0 : 1;
                                    }
                                    else
                                    {
                                        bool _10359 = _10324 >= _10322;
                                        bool _10367;
                                        if (_10359)
                                        {
                                            _10367 = _10324 >= _10320.z;
                                        }
                                        else
                                        {
                                            _10367 = _10359;
                                        }
                                        int _15978;
                                        if (_10367)
                                        {
                                            _15978 = (_10183.y > 0.0) ? 2 : 3;
                                        }
                                        else
                                        {
                                            _15978 = (_10183.z > 0.0) ? 4 : 5;
                                        }
                                        _15976 = _15978;
                                    }
                                    float3 _15981;
                                    float3 _15986;
                                    if (_15976 == 0)
                                    {
                                        _15986 = float3(0.0, -1.0, 0.0);
                                        _15981 = float3(0.0, 0.0, -1.0);
                                    }
                                    else
                                    {
                                        float3 _15982;
                                        float3 _15987;
                                        if (_15976 == 1)
                                        {
                                            _15987 = float3(0.0, -1.0, 0.0);
                                            _15982 = float3(0.0, 0.0, 1.0);
                                        }
                                        else
                                        {
                                            float3 _15983;
                                            float3 _15988;
                                            if (_15976 == 2)
                                            {
                                                _15988 = float3(0.0, 0.0, 1.0);
                                                _15983 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                bool _10431 = _15976 == 3;
                                                float3 _15984;
                                                if (_10431)
                                                {
                                                    _15984 = float3(1.0, 0.0, 0.0);
                                                }
                                                else
                                                {
                                                    _15984 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_15976 == 4));
                                                }
                                                _15988 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_10431));
                                                _15983 = _15984;
                                            }
                                            _15987 = _15988;
                                            _15982 = _15983;
                                        }
                                        _15986 = _15987;
                                        _15981 = _15982;
                                    }
                                    float2 _10201 = float2(0.5) / _10132;
                                    float2 _10204 = _10139 + _10201;
                                    float2 _10210 = (_10139 + float2(0.03125)) - _10201;
                                    float _10217 = _9955 * fast::clamp(1.0 - (_3459 * 0.00048828125), 0.0, 1.0);
                                    int _15991;
                                    if (_10217 > 0.300000011920928955078125)
                                    {
                                        _15991 = 1;
                                    }
                                    else
                                    {
                                        _15991 = (_10217 > 0.100000001490116119384765625) ? 2 : 4;
                                    }
                                    int _10230 = max(1, (_328._m18 / _15991));
                                    float _15993;
                                    _15993 = 0.0;
                                    float _10304;
                                    for (int _15992 = 0; _15992 < _10230; _15993 = _10304, _15992++)
                                    {
                                        float3 _10276 = _10183 + (((_15981 * ((_8615 * _2551[_15992].x) - (_8613 * _2551[_15992].y))) - (_15986 * ((_8613 * _2551[_15992].x) + (_8615 * _2551[_15992].y)))) * _10161);
                                        float3 _10448 = abs(_10276);
                                        float _10450 = _10448.x;
                                        float _10452 = _10448.y;
                                        bool _10453 = _10450 >= _10452;
                                        bool _10461;
                                        if (_10453)
                                        {
                                            _10461 = _10450 >= _10448.z;
                                        }
                                        else
                                        {
                                            _10461 = _10453;
                                        }
                                        float _15994;
                                        float _15999;
                                        float _16004;
                                        int _16009;
                                        if (_10461)
                                        {
                                            bool _10467 = _10276.x > 0.0;
                                            float _15995;
                                            if (_10467)
                                            {
                                                _15995 = -_10276.z;
                                            }
                                            else
                                            {
                                                _15995 = _10276.z;
                                            }
                                            _16009 = _10467 ? 0 : 1;
                                            _16004 = _10450;
                                            _15999 = -_10276.y;
                                            _15994 = _15995;
                                        }
                                        else
                                        {
                                            bool _10487 = _10452 >= _10450;
                                            bool _10495;
                                            if (_10487)
                                            {
                                                _10495 = _10452 >= _10448.z;
                                            }
                                            else
                                            {
                                                _10495 = _10487;
                                            }
                                            float _15996;
                                            float _16001;
                                            float _16006;
                                            int _16011;
                                            if (_10495)
                                            {
                                                bool _10501 = _10276.y > 0.0;
                                                float _16002;
                                                if (_10501)
                                                {
                                                    _16002 = _10276.z;
                                                }
                                                else
                                                {
                                                    _16002 = -_10276.z;
                                                }
                                                _16011 = _10501 ? 2 : 3;
                                                _16006 = _10452;
                                                _16001 = _16002;
                                                _15996 = _10276.x;
                                            }
                                            else
                                            {
                                                bool _10519 = _10276.z > 0.0;
                                                float _15998;
                                                if (_10519)
                                                {
                                                    _15998 = _10276.x;
                                                }
                                                else
                                                {
                                                    _15998 = -_10276.x;
                                                }
                                                _16011 = _10519 ? 4 : 5;
                                                _16006 = _10448.z;
                                                _16001 = -_10276.y;
                                                _15996 = _15998;
                                            }
                                            _16009 = _16011;
                                            _16004 = _16006;
                                            _15999 = _16001;
                                            _15994 = _15996;
                                        }
                                        float2 _10544 = (float2(_15994, _15999) / float2(2.0 * _16004)) + float2(0.5);
                                        _10544.y = 1.0 - _10544.y;
                                        float3 _10300 = float3(fast::clamp(_10139 + (_10544 * float2(0.03125)), _10204, _10210), _10189);
                                        float _16014;
                                        do
                                        {
                                            if (_16009 == 0)
                                            {
                                                _16014 = _2284.sample_compare(_2284Smplr, _10300.xy, _10189);
                                                break;
                                            }
                                            else
                                            {
                                                if (_16009 == 1)
                                                {
                                                    _16014 = _2295.sample_compare(_2295Smplr, _10300.xy, _10189);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_16009 == 2)
                                                    {
                                                        _16014 = _2306.sample_compare(_2306Smplr, _10300.xy, _10189);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_16009 == 3)
                                                        {
                                                            _16014 = _2317.sample_compare(_2317Smplr, _10300.xy, _10189);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            if (_16009 == 4)
                                                            {
                                                                _16014 = _2328.sample_compare(_2328Smplr, _10300.xy, _10189);
                                                                break;
                                                            }
                                                            else
                                                            {
                                                                _16014 = _2335.sample_compare(_2335Smplr, _10300.xy, _10189);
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
                                        _10304 = _15993 + _16014;
                                    }
                                    _16031 = _15993 / float(_10230);
                                    break;
                                } while(false);
                                if (_16031 <= 0.0)
                                {
                                    _16126 = _15603;
                                    _16125 = _15600;
                                    break;
                                }
                                _16126 = _15603 + ((_10069 * _15973) * _16031);
                                _16125 = _15600 + (((_10069 * _16031) * _15162.xyz) * powr(fast::max(0.0, dot(fast::normalize(_9969 + _3454), _15587)), _15586.w));
                                break;
                            } while(false);
                            _17132 = _16126;
                            _17131 = _16125;
                        }
                        else
                        {
                            _17132 = _15603;
                            _17131 = _15600;
                        }
                    }
                    float3 _15654;
                    do
                    {
                        float4 _10720 = _1404.sample(_1404Smplr, _3449._m7);
                        float3 _10728 = ((_10720.xyz * 2.0) - float3(1.0)) * _328._m15;
                        float _10646 = length(_10728);
                        if (_10646 == 0.0)
                        {
                            _15654 = _15603;
                            break;
                        }
                        float _10672 = _10646 * ((dot(_3449._m3, fast::normalize(float3x3(_328._m2[0].xyz, _328._m2[1].xyz, _328._m2[2].xyz) * _10728)) < (-0.25)) ? 0.25 : 1.0);
                        if (_10672 == 0.0)
                        {
                            _15654 = _15603;
                            break;
                        }
                        float3 _10688 = (_3449._m0 * 0.0500000007450580596923828125) + float3(float(_328._m11) * 0.0005000000237487256526947021484375);
                        float3 _10743 = floor(_10688);
                        float3 _10746 = _10688 - _10743;
                        float3 _10754 = (_10746 * _10746) * (float3(3.0) - (_10746 * 2.0));
                        float3 _10828 = fract(_10743 * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _10837 = _10828 + float3(dot(_10828, _10828.yxz + float3(19.1900005340576171875)));
                        float _10839 = _10837.x;
                        float _10841 = _10837.y;
                        float _10844 = _10837.z;
                        float3 _10871 = fract((_10743 + float3(1.0, 0.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _10880 = _10871 + float3(dot(_10871, _10871.yxz + float3(19.1900005340576171875)));
                        float _10882 = _10880.x;
                        float _10884 = _10880.y;
                        float _10887 = _10880.z;
                        float _10768 = _10754.x;
                        float3 _10914 = fract((_10743 + float3(0.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _10923 = _10914 + float3(dot(_10914, _10914.yxz + float3(19.1900005340576171875)));
                        float _10925 = _10923.x;
                        float _10927 = _10923.y;
                        float _10930 = _10923.z;
                        float3 _10957 = fract((_10743 + float3(1.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _10966 = _10957 + float3(dot(_10957, _10957.yxz + float3(19.1900005340576171875)));
                        float _10968 = _10966.x;
                        float _10970 = _10966.y;
                        float _10973 = _10966.z;
                        float _10786 = _10754.z;
                        float3 _11000 = fract((_10743 + float3(0.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11009 = _11000 + float3(dot(_11000, _11000.yxz + float3(19.1900005340576171875)));
                        float _11011 = _11009.x;
                        float _11013 = _11009.y;
                        float _11016 = _11009.z;
                        float3 _11043 = fract((_10743 + float3(1.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11052 = _11043 + float3(dot(_11043, _11043.yxz + float3(19.1900005340576171875)));
                        float _11054 = _11052.x;
                        float _11056 = _11052.y;
                        float _11059 = _11052.z;
                        float3 _11086 = fract((_10743 + float3(0.0, 1.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11095 = _11086 + float3(dot(_11086, _11086.yxz + float3(19.1900005340576171875)));
                        float _11097 = _11095.x;
                        float _11099 = _11095.y;
                        float _11102 = _11095.z;
                        float3 _11129 = fract((_10743 + float3(1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11138 = _11129 + float3(dot(_11129, _11129.yxz + float3(19.1900005340576171875)));
                        float _11140 = _11138.x;
                        float _11142 = _11138.y;
                        float _11145 = _11138.z;
                        float _10823 = mix(mix(mix(dot(_10746, float3(-1.0) + (fract(float3((_10839 + _10841) * _10844, (_10839 + _10844) * _10841, (_10841 + _10844) * _10839)) * 2.0)), dot(_10746 - float3(1.0, 0.0, 0.0), float3(-1.0) + (fract(float3((_10882 + _10884) * _10887, (_10882 + _10887) * _10884, (_10884 + _10887) * _10882)) * 2.0)), _10768), mix(dot(_10746 - float3(0.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_10925 + _10927) * _10930, (_10925 + _10930) * _10927, (_10927 + _10930) * _10925)) * 2.0)), dot(_10746 - float3(1.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_10968 + _10970) * _10973, (_10968 + _10973) * _10970, (_10970 + _10973) * _10968)) * 2.0)), _10768), _10786), mix(mix(dot(_10746 - float3(0.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_11011 + _11013) * _11016, (_11011 + _11016) * _11013, (_11013 + _11016) * _11011)) * 2.0)), dot(_10746 - float3(1.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_11054 + _11056) * _11059, (_11054 + _11059) * _11056, (_11056 + _11059) * _11054)) * 2.0)), _10768), mix(dot(_10746 - float3(0.0, 1.0, 1.0), float3(-1.0) + (fract(float3((_11097 + _11099) * _11102, (_11097 + _11102) * _11099, (_11099 + _11102) * _11097)) * 2.0)), dot(_10746 - float3(1.0), float3(-1.0) + (fract(float3((_11140 + _11142) * _11145, (_11140 + _11145) * _11142, (_11142 + _11145) * _11140)) * 2.0)), _10768), _10786), _10754.y);
                        _15654 = _15603 + fast::max(float3(0.0), ((_9052 + _15603) * _10672) * fast::clamp(powr(1.019999980926513671875 - abs(_10823), 5.0), 0.0, 1.0));
                        break;
                    } while(false);
                    bool _11190 = (_1002._m7 & 112) != int(0u);
                    bool _11194 = (_1002._m7 & 8) != int(0u);
                    bool _11197 = _1002._m14 != 0;
                    float3 _15656;
                    float3 _15657;
                    _15657 = _15654;
                    _15656 = _15600;
                    float3 _17145;
                    float3 _17146;
                    float _17291;
                    float _15886;
                    for (int _15655 = 0; _15655 < _328._m27; _15886 = _17291, _15657 = _17146, _15656 = _17145, _15655++)
                    {
                        float3 _11217 = fast::normalize(_328._m2 * float4(_328._m29[_15655]._m0.xyz, 0.0)).xyz;
                        float _11221 = dot(_11217, _15587);
                        float _15854;
                        if ((_11190 || _11194) || _11197)
                        {
                            _15854 = abs(_11221);
                        }
                        else
                        {
                            _15854 = fast::max(0.0, _11221);
                        }
                        if (_15854 <= 0.0)
                        {
                            _17291 = _15886;
                            _17146 = _15657;
                            _17145 = _15656;
                            continue;
                        }
                        float _15902;
                        if (_328._m29[_15655]._m5 > 0.0)
                        {
                            float _11336 = mix(1.0, _1739.sample(_1739Smplr, (((_3449._m0.xy + (_328._m41.xy * (_328._m41.z - _3449._m0.z))) - _328._m40.xy) * _328._m40.zw), level(0.0)).x, _328._m29[_15655]._m5 * fast::clamp(1.0 - ((_3449._m0.z - _328._m41.z) * _328._m41.w), 0.0, 1.0));
                            if (_11336 <= 0.0)
                            {
                                _17291 = _15886;
                                _17146 = _15657;
                                _17145 = _15656;
                                continue;
                            }
                            _15902 = _11336;
                        }
                        else
                        {
                            _15902 = 1.0;
                        }
                        float _15881;
                        do
                        {
                            if (_328._m29[_15655]._m3 == 0)
                            {
                                _15881 = 1.0;
                                break;
                            }
                            float2 _11388 = float2(1.0) / float2(int3(_1854.get_width(), _1854.get_height(), _1854.get_array_size()).xy);
                            bool _15873;
                            float _15882;
                            int _15857 = 0;
                            for (;;)
                            {
                                if (_15857 < _328._m29[_15655]._m3)
                                {
                                    int _11471 = _15857 / 4;
                                    int _11473 = spvSMod(_15857, 4);
                                    float4 _11489 = _328._m29[_15655]._m7[_15857] * float4(_3449._m0 + (_8998 * _328._m29[_15655]._m2[_11471][_11473]), 1.0);
                                    float _11492 = _11489.x * 0.5;
                                    float _11493 = _11492 + 0.5;
                                    float _11496 = _11489.y * 0.5;
                                    float _11497 = 0.5 - _11496;
                                    float _11499 = _11489.z;
                                    float3 _11500 = float3(_11493, _11497, _11499);
                                    float _11516 = _11388.x * 2.0;
                                    float _11517 = fast::min(fast::min(_11493, _11497), fast::min(0.5 - _11492, _11496 + 0.5)) - _11516;
                                    if ((isunordered(_11517, 0.0) || _11517 < 0.0))
                                    {
                                        _15857++;
                                        continue;
                                    }
                                    float _11565 = float(_328._m29[_15655]._m4 + _15857);
                                    int _15858;
                                    float _15859;
                                    _15859 = 0.0;
                                    _15858 = -1;
                                    float _15880;
                                    for (; _15858 <= 1; _15859 = _15880, _15858++)
                                    {
                                        _15880 = _15859;
                                        for (int _15878 = -1; _15878 <= 1; )
                                        {
                                            float4 _11592 = float4(_11500.xy + (float2(float(_15858), float(_15878)) * _11388), _11565, _11499);
                                            _15880 += _1854.sample_compare(_1854Smplr, _11592.xy, uint(rint(_11592.z)), _11499);
                                            _15878++;
                                            continue;
                                        }
                                    }
                                    float _11606 = _15859 * 0.111111111938953399658203125;
                                    int _11537 = _15857 + 1;
                                    bool _11543 = _328._m29[_15655]._m6 > 0.0;
                                    float _15860;
                                    if ((_11537 == _328._m29[_15655]._m3) && _11543)
                                    {
                                        _15860 = mix(1.0, _11606, fast::clamp(_11517 / _328._m29[_15655]._m6, 0.0, 1.0));
                                    }
                                    else
                                    {
                                        _15860 = _11606;
                                    }
                                    float _11413 = _11517 * 10.0;
                                    bool _11415 = _11413 < 1.0;
                                    bool _11422;
                                    if (_11415)
                                    {
                                        _11422 = _11537 < _328._m29[_15655]._m3;
                                    }
                                    else
                                    {
                                        _11422 = _11415;
                                    }
                                    float _15870;
                                    if (_11422)
                                    {
                                        float4 _11631 = _328._m29[_15655]._m7[_11537] * float4(_3449._m0 + (_8998 * _328._m29[_15655]._m2[_11537 / 4][spvSMod(_11537, 4)]), 1.0);
                                        float _11634 = _11631.x * 0.5;
                                        float _11635 = _11634 + 0.5;
                                        float _11638 = _11631.y * 0.5;
                                        float _11639 = 0.5 - _11638;
                                        float _11641 = _11631.z;
                                        float3 _11642 = float3(_11635, _11639, _11641);
                                        float _11659 = fast::min(fast::min(_11635, _11639), fast::min(0.5 - _11634, _11638 + 0.5)) - _11516;
                                        float _15871;
                                        if (_11659 >= 0.0)
                                        {
                                            float _11707 = float(_328._m29[_15655]._m4 + _11537);
                                            int _15865;
                                            float _15866;
                                            _15866 = 0.0;
                                            _15865 = -1;
                                            float _15877;
                                            for (; _15865 <= 1; _15866 = _15877, _15865++)
                                            {
                                                _15877 = _15866;
                                                for (int _15875 = -1; _15875 <= 1; )
                                                {
                                                    float4 _11734 = float4(_11642.xy + (float2(float(_15865), float(_15875)) * _11388), _11707, _11641);
                                                    _15877 += _1854.sample_compare(_1854Smplr, _11734.xy, uint(rint(_11734.z)), _11641);
                                                    _15875++;
                                                    continue;
                                                }
                                            }
                                            float _11748 = _15866 * 0.111111111938953399658203125;
                                            float _15867;
                                            if (((_15857 + 2) == _328._m29[_15655]._m3) && _11543)
                                            {
                                                _15867 = mix(1.0, _11748, fast::clamp(_11659 / _328._m29[_15655]._m6, 0.0, 1.0));
                                            }
                                            else
                                            {
                                                _15867 = _11748;
                                            }
                                            _15871 = mix(_15867, _15860, _11413);
                                        }
                                        else
                                        {
                                            float _15872;
                                            if (_11543)
                                            {
                                                _15872 = mix(1.0, _15860, _11413);
                                            }
                                            else
                                            {
                                                _15872 = _15860;
                                            }
                                            _15871 = _15872;
                                        }
                                        _15870 = _15871;
                                    }
                                    else
                                    {
                                        _15870 = _15860;
                                    }
                                    _15882 = _15870;
                                    _15873 = true;
                                    break;
                                }
                                else
                                {
                                    _15882 = _15886;
                                    _15873 = false;
                                    break;
                                }
                            }
                            if (_15873)
                            {
                                _15881 = _15882;
                                break;
                            }
                            _15881 = 1.0;
                            break;
                        } while(false);
                        float _11263 = _15902 * _15881;
                        if (_11263 <= 0.0)
                        {
                            _17291 = _15881;
                            _17146 = _15657;
                            _17145 = _15656;
                            continue;
                        }
                        float3 _11768 = (_328._m29[_15655]._m1.xyz * _328._m29[_15655]._m1.w) * _328._m13;
                        float3 _11781 = powr(fast::max(mix(float3(dot(_11768, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _11768, float3(_328._m14)), float3(0.0)), float3(2.2000000476837158203125));
                        _17291 = _15881;
                        _17146 = _15657 + ((_11781 * _15854) * _11263);
                        _17145 = _15656 + (((_11781 * _11263) * _15162.xyz) * powr(fast::max(0.0, dot(fast::normalize(_11217 + _3454), _15587)), _15586.w));
                    }
                    _15664 = _15656;
                    _15659 = _15657;
                    _15658 = _9052;
                }
                else
                {
                    _15664 = float3(0.0);
                    _15659 = float3(0.0);
                    _15658 = float3(0.0);
                }
                float3 _15673;
                float3 _15674;
                float3 _15675;
                if (_8601 > 0.0)
                {
                    float3 _8639 = float3(_8601);
                    bool _11833;
                    if (_3469)
                    {
                        _11833 = (_1002._m7 & 120) == 0;
                    }
                    else
                    {
                        _11833 = _3469;
                    }
                    float3 _11836 = fast::normalize(_3449._m1);
                    float3 _15661;
                    _15661 = float3(0.0);
                    float3 _17147;
                    for (int _15660 = 0; _15660 < _328._m27; _15661 = _17147, _15660++)
                    {
                        float _11849 = dot(_328._m29[_15660]._m0.xyz, _11836);
                        float _15832;
                        if (_11833)
                        {
                            _15832 = fast::max(0.0, _11849);
                        }
                        else
                        {
                            _15832 = abs(_11849);
                        }
                        if (_15832 <= 0.0)
                        {
                            _17147 = _15661;
                            continue;
                        }
                        float _15834;
                        if (_328._m29[_15660]._m5 > 0.0)
                        {
                            _15834 = mix(1.0, _1739.sample(_1739Smplr, (((_3449._m0.xy + (_328._m41.xy * (_328._m41.z - _3449._m0.z))) - _328._m40.xy) * _328._m40.zw), level(0.0)).x, _328._m29[_15660]._m5 * fast::clamp(1.0 - ((_3449._m0.z - _328._m41.z) * _328._m41.w), 0.0, 1.0));
                        }
                        else
                        {
                            _15834 = 1.0;
                        }
                        float _15847;
                        if (_15834 > 0.0)
                        {
                            float _15837;
                            do
                            {
                                int _11965 = _328._m29[_15660]._m3 - 1;
                                if (_11965 < 0)
                                {
                                    _15837 = 1.0;
                                    break;
                                }
                                float4 _12046 = _328._m29[_15660]._m7[_11965] * float4(_3449._m0 + (_11836 * _328._m29[_15660]._m2[_11965 / 4][spvSMod(_11965, 4)]), 1.0);
                                float _12049 = _12046.x * 0.5;
                                float _12050 = _12049 + 0.5;
                                float _12053 = _12046.y * 0.5;
                                float _12054 = 0.5 - _12053;
                                float _12056 = _12046.z;
                                float _12074 = fast::min(fast::min(_12050, _12054), fast::min(0.5 - _12049, _12053 + 0.5)) - ((float2(1.0) / float2(int3(_1854.get_width(), _1854.get_height(), _1854.get_array_size()).xy)).x * 2.0);
                                if ((isunordered(_12074, 0.0) || _12074 < 0.0))
                                {
                                    _15837 = 1.0;
                                    break;
                                }
                                float4 _12001 = float4(_12050, _12054, float(_328._m29[_15660]._m4 + _11965), _12056);
                                float _12003 = _1854.sample_compare(_1854Smplr, _12001.xy, uint(rint(_12001.z)), _12056);
                                float _15836;
                                if (_328._m29[_15660]._m6 > 0.0)
                                {
                                    _15836 = mix(1.0, _12003, fast::clamp(_12074 / _328._m29[_15660]._m6, 0.0, 1.0));
                                }
                                else
                                {
                                    _15836 = _12003;
                                }
                                _15837 = _15836;
                                break;
                            } while(false);
                            _15847 = _15834 * _15837;
                        }
                        else
                        {
                            _15847 = _15834;
                        }
                        float3 _12096 = (_328._m29[_15660]._m1.xyz * _328._m29[_15660]._m1.w) * _328._m13;
                        _17147 = _15661 + ((powr(fast::max(mix(float3(dot(_12096, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _12096, float3(_328._m14)), float3(0.0)), float3(2.2000000476837158203125)) * _15832) * _15847);
                    }
                    _15675 = mix(_15658, _3449._m9, _8639);
                    _15674 = mix(_15659, _3449._m10 + _15661, _8639);
                    _15673 = _15664 * (1.0 - _8601);
                }
                else
                {
                    _15675 = _15658;
                    _15674 = _15659;
                    _15673 = _15664;
                }
                float _15723;
                do
                {
                    if (_328._m43.x <= 0.0)
                    {
                        _15723 = 1.0;
                        break;
                    }
                    float4 _12136 = _328._m42 * float4(_3449._m0, 1.0);
                    float _12138 = _12136.w;
                    if (_12138 > 0.0)
                    {
                        float2 _12155 = float2(((_12136.x / _12138) * 0.5) + 0.5, 0.5 - ((_12136.y / _12138) * 0.5));
                        bool _12158 = all(_12155 >= float2(0.0));
                        bool _12164;
                        if (_12158)
                        {
                            _12164 = all(_12155 <= float2(1.0));
                        }
                        else
                        {
                            _12164 = _12158;
                        }
                        if (_12164)
                        {
                            float4 _12168 = _1487.sample(_1487Smplr, _12155, level(0.0));
                            if (abs(_12168.y - _12138) < ((0.02999999932944774627685546875 * _12138) + 0.0500000007450580596923828125))
                            {
                                _15723 = _12168.x;
                                break;
                            }
                        }
                    }
                    float _15722;
                    if (gl_FragCoord.z >= 0.89999997615814208984375)
                    {
                        _15722 = (gl_FragCoord.z - 0.89999997615814208984375) * 10.0;
                    }
                    else
                    {
                        _15722 = gl_FragCoord.z;
                    }
                    float _12214 = (_328._m9.x * _328._m9.y) / ((_15722 * (_328._m9.y - _328._m9.x)) + _328._m9.x);
                    float4 _12223 = _1487.sample(_1487Smplr, (gl_FragCoord.xy / float2(_328._m0.zw)), level(0.0));
                    if (abs(_12223.y - _12214) < ((0.02999999932944774627685546875 * _12214) + 0.0500000007450580596923828125))
                    {
                        _15723 = _12223.x;
                        break;
                    }
                    _15723 = 1.0;
                    break;
                } while(false);
                float4 _3740 = out.m_3443;
                float3 _12260 = powr(fast::max((powr(fast::max(_3740.xyz, float3(0.0)), float3(2.2000000476837158203125)) * mix(float3(1.0), ((_15675 * (1.0 - (in.m_3382 * _328._m16))) * _15723) + _15674, float3(_1002._m19))) + (_15673 * _1002._m19), float3(0.0)), float3(0.4545454680919647216796875));
                out.m_3443.x = _12260.x;
                out.m_3443.y = _12260.y;
                out.m_3443.z = _12260.z;
            }
            if ((_1002._m14 & 262144) == 262144)
            {
                float4 _3766 = out.m_3443;
                float3 _3768 = _3766.xyz + (_15458.xyz * _1002._m20);
                out.m_3443.x = _3768.x;
                out.m_3443.y = _3768.y;
                out.m_3443.z = _3768.z;
            }
            float4 _3776 = out.m_3443;
            float4 _15830;
            do
            {
                float _12393 = _328._m6.w * _328._m34;
                float3 _12467 = transpose(float3x3(_328._m2[0].xyz, _328._m2[1].xyz, _328._m2[2].xyz)) * _328._m2[3].xyz;
                float3 _12468 = -_12467;
                float _12420 = _12468.z;
                float _12424 = fast::min(_12420, _3449._m0.z);
                float _12428 = fast::max(_12420, _3449._m0.z);
                float _12431 = _12428 - _12424;
                float _15807;
                if (_12431 > 1.0)
                {
                    _15807 = ((fast::min(_12428, _328._m35) - fast::min(_12424, _328._m35)) + (_328._m37 * (exp((-fast::max(fast::max(_12424, _328._m35) - _328._m35, 0.0)) / _328._m37) - exp((-fast::max(fast::max(_12428, _328._m35) - _328._m35, 0.0)) / _328._m37)))) / _12431;
                }
                else
                {
                    _15807 = exp((-fast::max((0.5 * (_12424 + _12428)) - _328._m35, 0.0)) / _328._m37);
                }
                float _12407 = _12393 * smoothstep(_328._m7.x, fast::max(_328._m7.y, _328._m7.x + 1.0), _3459 * mix(_15807, 1.0, _328._m36));
                float _15812;
                do
                {
                    if (_328._m6.w <= 0.0)
                    {
                        _15812 = 0.0;
                        break;
                    }
                    float _15808;
                    do
                    {
                        if (_328._m28.y <= 0.0)
                        {
                            _15808 = 0.0;
                            break;
                        }
                        _15808 = smoothstep(_328._m28.x, fast::max(_328._m28.y, _328._m28.x + 1.0), distance(_12468, _3449._m0));
                        break;
                    } while(false);
                    float _15811;
                    do
                    {
                        if (_328._m7.w <= 0.0)
                        {
                            _15811 = 0.0;
                            break;
                        }
                        float _15810;
                        _15810 = 0.0;
                        for (int _15809 = 0; _15809 < 16; )
                        {
                            float2 _12635 = mix(_12468.xy, _3449._m0.xy, float2((float(_15809) + 0.5) * 0.0625));
                            float2 _12646 = fast::min(_12635 - _328._m8.xy, _328._m8.zw - _12635);
                            _15810 += (1.0 - smoothstep(0.0, _328._m7.w, fast::min(_12646.x, _12646.y)));
                            _15809++;
                            continue;
                        }
                        _15811 = 1.0 - exp(-(((_15810 * 0.375) * distance(_12468.xy, _3449._m0.xy)) / _328._m7.w));
                        break;
                    } while(false);
                    _15812 = _328._m6.w * fast::max(_15808, _15811);
                    break;
                } while(false);
                float _15819;
                if ((_1002._m14 & 16777216) == 16777216)
                {
                    _15819 = 1.0 - smoothstep(_1002._m24, _1002._m25, _3459);
                }
                else
                {
                    _15819 = 1.0;
                }
                if ((_1002._m14 & 67108864) == 67108864)
                {
                    float3 _12302 = mix(_3776.xyz, _328._m6.xyz, float3(_12407));
                    float4 _15409;
                    _15409.x = _12302.x;
                    _15409.y = _12302.y;
                    _15409.z = _12302.z;
                    float3 _12686 = fast::normalize(_3449._m0 + _12467);
                    float4 _12720 = _901.sample(_901Smplr, float3(-_12686.x, _12686.yz));
                    float _12743 = fast::max(dot(_12686, _328._m31.xyz), 0.0);
                    float _12747 = 1.0 - abs(_12686.z);
                    float _15825;
                    do
                    {
                        if (_328._m7.z <= 0.0)
                        {
                            _15825 = 0.0;
                            break;
                        }
                        float3 _12802 = fast::normalize(_12686);
                        float _12804 = _12802.z;
                        float _15824;
                        if (_12804 > 0.0)
                        {
                            _15824 = fast::clamp((fast::max(_328._m35 - _12420, 0.0) + (_328._m37 * exp((-fast::max(fast::max(_12420, _328._m35) - _328._m35, 0.0)) / _328._m37))) / (_12804 * _328._m7.y), 0.0, 1.0);
                        }
                        else
                        {
                            _15824 = 1.0;
                        }
                        _15825 = (_12393 * (1.0 - smoothstep(0.0, _328._m7.z, _12804))) * mix(_15824, 1.0, _328._m36);
                        break;
                    } while(false);
                    _15830 = float4(mix(_15409.xyz, mix((_12720.xyz * _328._m30.xyz) + (_328._m33.xyz * ((((((_12743 * _12743) * _12743) * _12743) * _12747) * _12747) + (0.5 * powr(_12743, 64.0)))), _328._m6.xyz, float3(fast::max(_15825, _328._m6.w * _328._m30.w))), float3(_15812)), _3776.w * _15819);
                    break;
                }
                float4 _15831;
                if (_1002._m26 < 0.0)
                {
                    if (_15819 < 0.5)
                    {
                        discard_fragment();
                    }
                    float3 _12343 = mix(_3776.xyz, _328._m6.xyz, float3(_12407));
                    float4 _15431 = _3776;
                    _15431.x = _12343.x;
                    _15431.y = _12343.y;
                    _15431.z = _12343.z;
                    float3 _12887 = fast::normalize(_3449._m0 + _12467);
                    float4 _12921 = _901.sample(_901Smplr, float3(-_12887.x, _12887.yz));
                    float _12944 = fast::max(dot(_12887, _328._m31.xyz), 0.0);
                    float _12948 = 1.0 - abs(_12887.z);
                    float _15821;
                    do
                    {
                        if (_328._m7.z <= 0.0)
                        {
                            _15821 = 0.0;
                            break;
                        }
                        float3 _13003 = fast::normalize(_12887);
                        float _13005 = _13003.z;
                        float _15820;
                        if (_13005 > 0.0)
                        {
                            _15820 = fast::clamp((fast::max(_328._m35 - _12420, 0.0) + (_328._m37 * exp((-fast::max(fast::max(_12420, _328._m35) - _328._m35, 0.0)) / _328._m37))) / (_13005 * _328._m7.y), 0.0, 1.0);
                        }
                        else
                        {
                            _15820 = 1.0;
                        }
                        _15821 = (_12393 * (1.0 - smoothstep(0.0, _328._m7.z, _13005))) * mix(_15820, 1.0, _328._m36);
                        break;
                    } while(false);
                    float3 _12356 = mix(_15431.xyz, mix((_12921.xyz * _328._m30.xyz) + (_328._m33.xyz * ((((((_12944 * _12944) * _12944) * _12944) * _12948) * _12948) + (0.5 * powr(_12944, 64.0)))), _328._m6.xyz, float3(fast::max(_15821, _328._m6.w * _328._m30.w))), float3(_15812));
                    float4 _15444 = _15431;
                    _15444.x = _12356.x;
                    _15444.y = _12356.y;
                    _15444.z = _12356.z;
                    _15831 = _15444;
                }
                else
                {
                    _15831 = mix(float4(_1002._m26, _1002._m26, _1002._m26, _1002._m27), _3776, float4(((1.0 - _12407) * (1.0 - _15812)) * _15819));
                }
                _15830 = _15831;
                break;
            } while(false);
            out.m_3443 = _15830;
        }
        if (_328._m26 == 1)
        {
            float3 _16630;
            do
            {
                int3 _13132 = clamp(int3(floor(((_3449._m0 - _328._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_328._m5._m3.xyz) - int3(1));
                int _13159 = (((((_13132.z * int(_328._m5._m3.y)) + _13132.y) * int(_328._m5._m3.x)) + _13132.x) * 2) + 1;
                if (_1330._m0[_13159] < 3)
                {
                    _16630 = float3(0.0, 0.20000000298023223876953125, 1.0);
                    break;
                }
                else
                {
                    if (_1330._m0[_13159] < 6)
                    {
                        _16630 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                        break;
                    }
                    else
                    {
                        if (_1330._m0[_13159] < 9)
                        {
                            _16630 = float3(1.0, 0.60000002384185791015625, 0.0);
                            break;
                        }
                    }
                }
                _16630 = float3(1.0, 0.100000001490116119384765625, 0.0);
                break;
            } while(false);
            out.m_3443.x = _16630.x;
            out.m_3443.y = _16630.y;
            out.m_3443.z = _16630.z;
        }
        break;
    } while(false);
    return out;
}


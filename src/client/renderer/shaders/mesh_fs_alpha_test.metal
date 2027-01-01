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

struct _259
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

struct _326
{
    float4 _m0;
    float4 _m1;
    float4 _m2;
    float4 _m3;
};

struct _331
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

struct _333
{
    int4 _m0;
    float4x4 _m1;
    float4x4 _m2;
    float4x4 _m3;
    float4x4 _m4;
    _326 _m5;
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
    _331 _m29[2];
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

struct _1036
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
    int _m13;
    float _m14;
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
    int _m30;
    float4 _m31[2];
    float4 _m32[3];
};

struct _1355
{
    int _m0[1];
};

struct _1372
{
    int _m0[1];
};

struct _2880
{
    float4 _m0;
    float4 _m1;
    float2 _m2;
};

struct _2882
{
    int _m0;
    _2880 _m1[1];
};

struct _2912
{
    int _m0;
    _2880 _m1[1];
};

struct _2919
{
    uint4 _m0[4];
    float _m1;
};

constant float _16037 = {};
constant float3 _16046 = {};
constant float4 _16071 = {};
constant float4 _17958 = {};

constant spvUnsafeArray<float2, 16> _2437 = spvUnsafeArray<float2, 16>({ float2(0.2770744860172271728515625, 0.69514548778533935546875), float2(-0.59327852725982666015625, -0.1203283965587615966796875), float2(0.449474990367889404296875, 0.246909797191619873046875), float2(-0.1460638940334320068359375, -0.5679666996002197265625), float2(0.64004981517791748046875, -0.407194793224334716796875), float2(-0.3631913959980010986328125, 0.79357779026031494140625), float2(0.124885700643062591552734375, -0.897523820400238037109375), float2(-0.7720317840576171875, 0.443845808506011962890625), float2(0.88518059253692626953125, 0.1653372943401336669921875), float2(-0.52380120754241943359375, -0.726029574871063232421875), float2(0.3642682135105133056640625, 0.596805393695831298828125), float2(-0.833170115947723388671875, -0.33283460140228271484375), float2(0.552725970745086669921875, -0.698580920696258544921875), float2(-0.24071229994297027587890625, 0.3153156936168670654296875), float2(0.72694051265716552734375, -0.14306400716304779052734375), float2(-0.64446747303009033203125, 0.64446747303009033203125) });

struct main0_out
{
    float4 m_3503 [[color(0)]];
    float m_3459 [[color(1)]];
};

struct main0_in
{
    float3 m_3509_m0 [[user(locn0)]];
    float3 m_3509_m1 [[user(locn1)]];
    float3 m_3509_m2 [[user(locn2)]];
    float3 m_3509_m3 [[user(locn3)]];
    float3 m_3509_m4 [[user(locn4)]];
    float3 m_3509_m5 [[user(locn5)]];
    float2 m_3509_m6 [[user(locn6)]];
    float3 m_3509_m7 [[user(locn7)]];
    float4 m_3509_m8 [[user(locn8)]];
    float3 m_3509_m9 [[user(locn9)]];
    float3 m_3509_m10 [[user(locn10)]];
    float m_3509_m11 [[user(locn11)]];
    float m_3448 [[user(locn13)]];
};

fragment main0_out main0(main0_in in [[stage_in]], constant _333& _335 [[buffer(0)]], constant _2919& _2921 [[buffer(1)]], constant _1036& _1038 [[buffer(2)]], const device _2882& _2884 [[buffer(3)]], const device _2912& _2914 [[buffer(4)]], const device _1355& _1357 [[buffer(5)]], const device _1372& _1374 [[buffer(6)]], texture2d_array<float> _1013 [[texture(0)]], depth2d<float> _2170 [[texture(1)]], depth2d<float> _2181 [[texture(2)]], depth2d<float> _2192 [[texture(3)]], depth2d<float> _2203 [[texture(4)]], depth2d<float> _2214 [[texture(5)]], depth2d<float> _2221 [[texture(6)]], texture3d<float> _1431 [[texture(7)]], texture3d<float> _1446 [[texture(8)]], texturecube<float> _908 [[texture(9)]], texture2d<float> _1144 [[texture(10)]], texture2d<float> _1148 [[texture(11)]], depth2d_array<float> _1740 [[texture(12)]], texture2d<float> _1625 [[texture(13)]], sampler _1013Smplr [[sampler(0)]], sampler _2170Smplr [[sampler(1)]], sampler _2181Smplr [[sampler(2)]], sampler _2192Smplr [[sampler(3)]], sampler _2203Smplr [[sampler(4)]], sampler _2214Smplr [[sampler(5)]], sampler _2221Smplr [[sampler(6)]], sampler _1431Smplr [[sampler(7)]], sampler _1446Smplr [[sampler(8)]], sampler _908Smplr [[sampler(9)]], sampler _1144Smplr [[sampler(10)]], sampler _1148Smplr [[sampler(11)]], sampler _1740Smplr [[sampler(12)]], sampler _1625Smplr [[sampler(13)]], float4 gl_FragCoord [[position]])
{
    main0_out out = {};
    _259 _3509 = {};
    _3509._m0 = in.m_3509_m0;
    _3509._m1 = in.m_3509_m1;
    _3509._m2 = in.m_3509_m2;
    _3509._m3 = in.m_3509_m3;
    _3509._m4 = in.m_3509_m4;
    _3509._m5 = in.m_3509_m5;
    _3509._m6 = in.m_3509_m6;
    _3509._m7 = in.m_3509_m7;
    _3509._m8 = in.m_3509_m8;
    _3509._m9 = in.m_3509_m9;
    _3509._m10 = in.m_3509_m10;
    _3509._m11 = in.m_3509_m11;
    do
    {
        out.m_3459 = gl_FragCoord.z;
        bool _3466 = _2921._m1 > 0.0;
        bool _3476;
        if (_3466)
        {
            _3476 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy, float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) < _2921._m1;
        }
        else
        {
            _3476 = _3466;
        }
        if (_3476)
        {
            discard_fragment();
        }
        bool _3482 = _2921._m1 < 0.0;
        bool _3493;
        if (_3482)
        {
            _3493 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy, float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) >= (1.0 + _2921._m1);
        }
        else
        {
            _3493 = _3482;
        }
        if (_3493)
        {
            discard_fragment();
        }
        if (_335._m25 != 0)
        {
            out.m_3503 = float4(1.0);
            break;
        }
        float3 _3514 = fast::normalize(-_3509._m2);
        float _3519 = length(_3509._m2);
        bool _3529 = _1038._m13 == 0;
        if (_3529)
        {
            float3 _3985 = float3(_3509._m6, 0.0);
            float4 _3986 = _1013.sample(_1013Smplr, _3985.xy, uint(rint(_3985.z)));
            if ((_1038._m7 & 1024) == 1024)
            {
                if (_3986.w < _1038._m8)
                {
                    discard_fragment();
                }
            }
            float4 _16807;
            do
            {
                if (int3(_1013.get_width(), _1013.get_height(), _1013.get_array_size()).z < 4)
                {
                    _16807 = float4(0.0);
                    break;
                }
                float3 _4003 = float3(_3509._m6, 3.0);
                _16807 = _1013.sample(_1013Smplr, _4003.xy, uint(rint(_4003.z)));
                break;
            } while(false);
            float3 _3564 = _3986.xyz * (1.0 - _16807.w);
            _3986.x = _3564.x;
            _3986.y = _3564.y;
            _3986.z = _3564.z;
            float3 _3584 = _3986.xyz + ((_1038._m32[0] * _16807.x).xyz * _16807.w);
            float4 _15414 = _3986;
            _15414.x = _3584.x;
            _15414.y = _3584.y;
            _15414.z = _3584.z;
            float3 _3603 = _15414.xyz + ((_1038._m32[1] * _16807.y).xyz * _16807.w);
            float4 _15422 = _15414;
            _15422.x = _3603.x;
            _15422.y = _3603.y;
            _15422.z = _3603.z;
            float3 _3622 = _15422.xyz + ((_1038._m32[2] * _16807.z).xyz * _16807.w);
            float4 _15430 = _15422;
            _15430.x = _3622.x;
            _15430.y = _3622.y;
            _15430.z = _3622.z;
            float4 _16812;
            if (_335._m26 == 2)
            {
                float3 _16810;
                do
                {
                    int3 _4066 = clamp(int3(floor(((_3509._m0 - _335._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_335._m5._m3.xyz) - int3(1));
                    int _4093 = (((((_4066.z * int(_335._m5._m3.y)) + _4066.y) * int(_335._m5._m3.x)) + _4066.x) * 2) + 1;
                    if (_1357._m0[_4093] < 3)
                    {
                        _16810 = float3(0.0, 0.20000000298023223876953125, 1.0);
                        break;
                    }
                    else
                    {
                        if (_1357._m0[_4093] < 6)
                        {
                            _16810 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                            break;
                        }
                        else
                        {
                            if (_1357._m0[_4093] < 9)
                            {
                                _16810 = float3(1.0, 0.60000002384185791015625, 0.0);
                                break;
                            }
                        }
                    }
                    _16810 = float3(1.0, 0.100000001490116119384765625, 0.0);
                    break;
                } while(false);
                float3 _4015 = _16810 * (0.5 + dot(_15430.xyz, float3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625)));
                float4 _15439 = _15430;
                _15439.x = _4015.x;
                _15439.y = _4015.y;
                _15439.z = _4015.z;
                _16812 = _15439;
            }
            else
            {
                _16812 = _15430;
            }
            out.m_3503 = _16812 * _3509._m8;
            float _4130 = fast::clamp((_3519 - _335._m17) * 0.0078125, 0.0, 1.0);
            float3 _16944;
            float3 _16945;
            float3 _16950;
            float4 _16965;
            float3 _16969;
            if (_4130 < 1.0)
            {
                float4 _16872;
                float3 _16873;
                if ((_1038._m13 & 131072) == 131072)
                {
                    float _4207 = powr(1.0 + _1038._m10, 4.0);
                    _16873 = fast::normalize(_3509._m3);
                    _16872 = float4(_16812.xyz * powr(8.0 / (_4207 + 2.0), 0.4545454680919647216796875), _4207);
                }
                else
                {
                    float3 _4269 = float3(_3509._m6, 1.0);
                    float3 _4280 = float3(_1038._m9, _1038._m9, 1.0);
                    float3 _4303 = float3(_3509._m6, 2.0);
                    float4 _4304 = _1013.sample(_1013Smplr, _4303.xy, uint(rint(_4303.z)));
                    float2 _4325;
                    _4325.x = _1013.calculate_clamped_lod(_1013Smplr, _3509._m6);
                    _4325.y = _1013.calculate_unclamped_lod(_1013Smplr, _3509._m6);
                    float _4347 = powr(1.0 + (_1038._m10 * _4304.w), 4.0);
                    _16873 = fast::normalize(float3x3(_3509._m4, _3509._m5, _3509._m3) * (((_1013.sample(_1013Smplr, _4269.xy, uint(rint(_4269.z))).xyz * 2.0) - float3(1.0)) * _4280));
                    _16872 = float4(_4304.xyz, _4347 * fast::min(1.0 / (1.0 + (_4347 * ((1.0 / fast::clamp(length(((_1013.sample(_1013Smplr, _4269.xy, uint(rint(_4269.z)), level(0.0)).xyz * 2.0) - float3(1.0)) * _4280), 0.0, 1.0)) - 1.0))), 1.0 / (1.0 + (_4347 * ((1.0 / fast::clamp(length(((_1013.sample(_1013Smplr, _4269.xy, uint(rint(_4269.z)), level(fast::max(1.0, _4325.x))).xyz * 2.0) - float3(1.0)) * _4280), 0.0, 1.0)) - 1.0)))));
                }
                float3 _4403 = powr(fast::max(_16872.xyz, float3(0.0)), float3(2.2000000476837158203125));
                float _4256 = _4403.x;
                float4 _15446 = _16872;
                _15446.x = _4256;
                float _4258 = _4403.y;
                _15446.y = _4258;
                float _4260 = _4403.z;
                _15446.z = _4260;
                float _4411 = fract(sin(dot(_3509._m0, float3(12.98980045318603515625, 78.233001708984375, 45.16400146484375))) * 43758.546875) * 6.28318500518798828125;
                float _4142 = sin(_4411);
                float _4144 = cos(_4411);
                float3 _4526 = fast::normalize(_3509._m1);
                float _4547 = 0.5 * _4526.z;
                float4 _4585 = _1446.sample(_1446Smplr, _3509._m7);
                float4 _4592 = _1446.sample(_1446Smplr, _3509._m7);
                float _4557 = fast::max(0.25, _4585.y) * (1.0 - (_4592.x * _335._m16));
                float3 _16875;
                _16875 = float3(0.0);
                for (int _16874 = 0; _16874 < _335._m27; )
                {
                    float3 _4645 = (_335._m29[_16874]._m1.xyz * _335._m29[_16874]._m1.w) * _335._m13;
                    _16875 += (powr(fast::max(mix(float3(dot(_4645, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _4645, float3(_335._m14)), float3(0.0)), float3(2.2000000476837158203125)) * fast::max(_335._m29[_16874]._m0.z, 0.0));
                    _16874++;
                    continue;
                }
                float3 _4580 = (powr(fast::max((powr(float3(2.0) + _908.sample(_908Smplr, _4526, level(6.0)).xyz, float3(2.0)) * float3(_335._m12)) * _4557, float3(0.0)), float3(2.2000000476837158203125)) * mix(0.5, 1.0, 0.5 + _4547)) + (((_16875 * float3(0.1500000059604644775390625, 0.1599999964237213134765625, 0.0900000035762786865234375)) * powr(fast::max(float3(_4557), float3(0.0)), float3(2.2000000476837158203125))) * (0.5 - _4547));
                float3 _16887;
                float3 _16890;
                if (_335._m23 == 0)
                {
                    int3 _4686 = clamp(int3(floor(((_3509._m0 - _335._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_335._m5._m3.xyz) - int3(1));
                    int _4707 = ((((_4686.z * int(_335._m5._m3.y)) + _4686.y) * int(_335._m5._m3.x)) + _4686.x) * 2;
                    int _4713 = _4707 + 1;
                    float3 _16888;
                    float3 _16891;
                    _16891 = float3(0.0);
                    _16888 = float3(0.0);
                    float3 _17498;
                    float3 _17499;
                    for (int _16876 = 0; _16876 < _1357._m0[_4713]; _16891 = _17499, _16888 = _17498, _16876++)
                    {
                        int _4456 = _1357._m0[_4707] + _16876;
                        do
                        {
                            float3 _4750 = _2884._m1[_1374._m0[_4456]]._m0.xyz - _3509._m0;
                            float _4759 = fast::clamp(1.0 - (length(_4750) / _2884._m1[_1374._m0[_4456]]._m0.w), 0.0, 1.0);
                            if (_4759 <= 0.0)
                            {
                                _17499 = _16891;
                                _17498 = _16888;
                                break;
                            }
                            float3 _4773 = fast::normalize(_335._m2 * float4(_4750, 0.0)).xyz;
                            float _4788 = dot(_4773, _16873);
                            float _17346;
                            if ((((_1038._m7 & 112) != int(0u)) || ((_1038._m7 & 8) != int(0u))) || (_1038._m13 != 0))
                            {
                                _17346 = abs(_4788);
                            }
                            else
                            {
                                _17346 = fast::max(0.0, _4788);
                            }
                            if ((_4759 * _17346) <= 0.0)
                            {
                                _17499 = _16891;
                                _17498 = _16888;
                                break;
                            }
                            float3 _4860 = (_2884._m1[_1374._m0[_4456]]._m1.xyz * _2884._m1[_1374._m0[_4456]]._m1.w) * _335._m13;
                            float3 _4873 = powr(fast::max(mix(float3(dot(_4860, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _4860, float3(_335._m14)) * _4759, float3(0.0)), float3(2.2000000476837158203125));
                            float _17404;
                            do
                            {
                                if (_2884._m1[_1374._m0[_4456]]._m2.x < 0.0)
                                {
                                    _17404 = 1.0;
                                    break;
                                }
                                float2 _4936 = float2(int2(_2170.get_width(), _2170.get_height()));
                                float2 _4943 = _2884._m1[_1374._m0[_4456]]._m2 / _4936;
                                float3 _4953 = _3509._m0 - _2884._m1[_1374._m0[_4456]]._m0.xyz;
                                float _4965 = ((_2884._m1[_1374._m0[_4456]]._m0.w * 3.0) * (length(_4953) / _2884._m1[_1374._m0[_4456]]._m0.w)) * 0.004999999888241291046142578125;
                                float3 _4987 = (_3509._m0 + ((_3509._m1 * _4965) * (1.0 - fast::max(dot(_3509._m1, fast::normalize(-_4953)), 0.0)))) - _2884._m1[_1374._m0[_4456]]._m0.xyz;
                                float _4993 = length(_4987) / _2884._m1[_1374._m0[_4456]]._m0.w;
                                float3 _5124 = abs(_4987);
                                float _5126 = _5124.x;
                                float _5128 = _5124.y;
                                bool _5129 = _5126 >= _5128;
                                bool _5137;
                                if (_5129)
                                {
                                    _5137 = _5126 >= _5124.z;
                                }
                                else
                                {
                                    _5137 = _5129;
                                }
                                int _17349;
                                if (_5137)
                                {
                                    _17349 = (_4987.x > 0.0) ? 0 : 1;
                                }
                                else
                                {
                                    bool _5163 = _5128 >= _5126;
                                    bool _5171;
                                    if (_5163)
                                    {
                                        _5171 = _5128 >= _5124.z;
                                    }
                                    else
                                    {
                                        _5171 = _5163;
                                    }
                                    int _17351;
                                    if (_5171)
                                    {
                                        _17351 = (_4987.y > 0.0) ? 2 : 3;
                                    }
                                    else
                                    {
                                        _17351 = (_4987.z > 0.0) ? 4 : 5;
                                    }
                                    _17349 = _17351;
                                }
                                float3 _17354;
                                float3 _17359;
                                if (_17349 == 0)
                                {
                                    _17359 = float3(0.0, -1.0, 0.0);
                                    _17354 = float3(0.0, 0.0, -1.0);
                                }
                                else
                                {
                                    float3 _17355;
                                    float3 _17360;
                                    if (_17349 == 1)
                                    {
                                        _17360 = float3(0.0, -1.0, 0.0);
                                        _17355 = float3(0.0, 0.0, 1.0);
                                    }
                                    else
                                    {
                                        float3 _17356;
                                        float3 _17361;
                                        if (_17349 == 2)
                                        {
                                            _17361 = float3(0.0, 0.0, 1.0);
                                            _17356 = float3(1.0, 0.0, 0.0);
                                        }
                                        else
                                        {
                                            bool _5235 = _17349 == 3;
                                            float3 _17357;
                                            if (_5235)
                                            {
                                                _17357 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                _17357 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_17349 == 4));
                                            }
                                            _17361 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_5235));
                                            _17356 = _17357;
                                        }
                                        _17360 = _17361;
                                        _17355 = _17356;
                                    }
                                    _17359 = _17360;
                                    _17354 = _17355;
                                }
                                float2 _5005 = float2(0.5) / _4936;
                                float2 _5008 = _4943 + _5005;
                                float2 _5014 = (_4943 + float2(0.03125)) - _5005;
                                float _5021 = _4759 * fast::clamp(1.0 - (_3519 * 0.00048828125), 0.0, 1.0);
                                int _17364;
                                if (_5021 > 0.300000011920928955078125)
                                {
                                    _17364 = 1;
                                }
                                else
                                {
                                    _17364 = (_5021 > 0.100000001490116119384765625) ? 2 : 4;
                                }
                                int _5034 = max(1, (_335._m18 / _17364));
                                float _17366;
                                _17366 = 0.0;
                                float _5108;
                                for (int _17365 = 0; _17365 < _5034; _17366 = _5108, _17365++)
                                {
                                    float3 _5080 = _4987 + (((_17354 * ((_4144 * _2437[_17365].x) - (_4142 * _2437[_17365].y))) - (_17359 * ((_4142 * _2437[_17365].x) + (_4144 * _2437[_17365].y)))) * _4965);
                                    float3 _5252 = abs(_5080);
                                    float _5254 = _5252.x;
                                    float _5256 = _5252.y;
                                    bool _5257 = _5254 >= _5256;
                                    bool _5265;
                                    if (_5257)
                                    {
                                        _5265 = _5254 >= _5252.z;
                                    }
                                    else
                                    {
                                        _5265 = _5257;
                                    }
                                    float _17367;
                                    float _17372;
                                    float _17377;
                                    int _17382;
                                    if (_5265)
                                    {
                                        bool _5271 = _5080.x > 0.0;
                                        float _17368;
                                        if (_5271)
                                        {
                                            _17368 = -_5080.z;
                                        }
                                        else
                                        {
                                            _17368 = _5080.z;
                                        }
                                        _17382 = _5271 ? 0 : 1;
                                        _17377 = _5254;
                                        _17372 = -_5080.y;
                                        _17367 = _17368;
                                    }
                                    else
                                    {
                                        bool _5291 = _5256 >= _5254;
                                        bool _5299;
                                        if (_5291)
                                        {
                                            _5299 = _5256 >= _5252.z;
                                        }
                                        else
                                        {
                                            _5299 = _5291;
                                        }
                                        float _17369;
                                        float _17374;
                                        float _17379;
                                        int _17384;
                                        if (_5299)
                                        {
                                            bool _5305 = _5080.y > 0.0;
                                            float _17375;
                                            if (_5305)
                                            {
                                                _17375 = _5080.z;
                                            }
                                            else
                                            {
                                                _17375 = -_5080.z;
                                            }
                                            _17384 = _5305 ? 2 : 3;
                                            _17379 = _5256;
                                            _17374 = _17375;
                                            _17369 = _5080.x;
                                        }
                                        else
                                        {
                                            bool _5323 = _5080.z > 0.0;
                                            float _17371;
                                            if (_5323)
                                            {
                                                _17371 = _5080.x;
                                            }
                                            else
                                            {
                                                _17371 = -_5080.x;
                                            }
                                            _17384 = _5323 ? 4 : 5;
                                            _17379 = _5252.z;
                                            _17374 = -_5080.y;
                                            _17369 = _17371;
                                        }
                                        _17382 = _17384;
                                        _17377 = _17379;
                                        _17372 = _17374;
                                        _17367 = _17369;
                                    }
                                    float2 _5348 = (float2(_17367, _17372) / float2(2.0 * _17377)) + float2(0.5);
                                    _5348.y = 1.0 - _5348.y;
                                    float3 _5104 = float3(fast::clamp(_4943 + (_5348 * float2(0.03125)), _5008, _5014), _4993);
                                    float _17387;
                                    do
                                    {
                                        if (_17382 == 0)
                                        {
                                            _17387 = _2170.sample_compare(_2170Smplr, _5104.xy, _4993);
                                            break;
                                        }
                                        else
                                        {
                                            if (_17382 == 1)
                                            {
                                                _17387 = _2181.sample_compare(_2181Smplr, _5104.xy, _4993);
                                                break;
                                            }
                                            else
                                            {
                                                if (_17382 == 2)
                                                {
                                                    _17387 = _2192.sample_compare(_2192Smplr, _5104.xy, _4993);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_17382 == 3)
                                                    {
                                                        _17387 = _2203.sample_compare(_2203Smplr, _5104.xy, _4993);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_17382 == 4)
                                                        {
                                                            _17387 = _2214.sample_compare(_2214Smplr, _5104.xy, _4993);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            _17387 = _2221.sample_compare(_2221Smplr, _5104.xy, _4993);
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
                                    _5108 = _17366 + _17387;
                                }
                                _17404 = _17366 / float(_5034);
                                break;
                            } while(false);
                            if (_17404 <= 0.0)
                            {
                                _17499 = _16891;
                                _17498 = _16888;
                                break;
                            }
                            float3 _5423 = fast::normalize(_4773 + _3514);
                            float _5428 = fast::max(0.0, dot(_5423, _3514));
                            float _5465 = 1.0 - fast::clamp(_5428, 0.0, 1.0);
                            float _5468 = _5465 * _5465;
                            _17499 = _16891 + ((_4873 * _17346) * _17404);
                            _17498 = _16888 + (((_4873 * _17404) * (_15446.xyz + (fast::max(float3(0.0), float3(fast::clamp(50.0 * fast::max(_4256, fast::max(_4258, _4260)), 0.0, 1.0)) - _15446.xyz) * ((_5468 * _5468) * _5465)))) * (((((_16872.w + 2.0) * 0.125) * powr(fast::max(0.0, dot(_5423, _16873)), _16872.w)) / fast::max(_5428 * _5428, 0.0199999995529651641845703125)) * fast::max(0.0, _4788)));
                            break;
                        } while(false);
                    }
                    _16890 = _16891;
                    _16887 = _16888;
                }
                else
                {
                    _16890 = float3(0.0);
                    _16887 = float3(0.0);
                }
                float3 _16886;
                float3 _16889;
                _16889 = _16890;
                _16886 = _16887;
                spvUnsafeArray<uint4, 4> _4424;
                float3 _17691;
                float3 _17692;
                for (int _16877 = 0; _16877 < _2914._m0; _16889 = _17692, _16886 = _17691, _16877++)
                {
                    _4424[0] = _2921._m0[0u];
                    _4424[1] = _2921._m0[1u];
                    _4424[2] = _2921._m0[2u];
                    _4424[3] = _2921._m0[3u];
                    if ((_4424[_16877 >> 7][(_16877 >> 5) & 3] & (1u << uint(_16877 & 31))) != 0u)
                    {
                        float3 _17318;
                        float3 _17319;
                        do
                        {
                            float3 _5534 = _2914._m1[_16877]._m0.xyz - _3509._m0;
                            float _5543 = fast::clamp(1.0 - (length(_5534) / _2914._m1[_16877]._m0.w), 0.0, 1.0);
                            if (_5543 <= 0.0)
                            {
                                _17319 = _16889;
                                _17318 = _16886;
                                break;
                            }
                            float3 _5557 = fast::normalize(_335._m2 * float4(_5534, 0.0)).xyz;
                            float _5572 = dot(_5557, _16873);
                            float _17166;
                            if ((((_1038._m7 & 112) != int(0u)) || ((_1038._m7 & 8) != int(0u))) || (_1038._m13 != 0))
                            {
                                _17166 = abs(_5572);
                            }
                            else
                            {
                                _17166 = fast::max(0.0, _5572);
                            }
                            if ((_5543 * _17166) <= 0.0)
                            {
                                _17319 = _16889;
                                _17318 = _16886;
                                break;
                            }
                            float3 _5644 = (_2914._m1[_16877]._m1.xyz * _2914._m1[_16877]._m1.w) * _335._m13;
                            float3 _5657 = powr(fast::max(mix(float3(dot(_5644, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _5644, float3(_335._m14)) * _5543, float3(0.0)), float3(2.2000000476837158203125));
                            float _17224;
                            do
                            {
                                if (_2914._m1[_16877]._m2.x < 0.0)
                                {
                                    _17224 = 1.0;
                                    break;
                                }
                                float2 _5720 = float2(int2(_2170.get_width(), _2170.get_height()));
                                float2 _5727 = _2914._m1[_16877]._m2 / _5720;
                                float3 _5737 = _3509._m0 - _2914._m1[_16877]._m0.xyz;
                                float _5749 = ((_2914._m1[_16877]._m0.w * 3.0) * (length(_5737) / _2914._m1[_16877]._m0.w)) * 0.004999999888241291046142578125;
                                float3 _5771 = (_3509._m0 + ((_3509._m1 * _5749) * (1.0 - fast::max(dot(_3509._m1, fast::normalize(-_5737)), 0.0)))) - _2914._m1[_16877]._m0.xyz;
                                float _5777 = length(_5771) / _2914._m1[_16877]._m0.w;
                                float3 _5908 = abs(_5771);
                                float _5910 = _5908.x;
                                float _5912 = _5908.y;
                                bool _5913 = _5910 >= _5912;
                                bool _5921;
                                if (_5913)
                                {
                                    _5921 = _5910 >= _5908.z;
                                }
                                else
                                {
                                    _5921 = _5913;
                                }
                                int _17169;
                                if (_5921)
                                {
                                    _17169 = (_5771.x > 0.0) ? 0 : 1;
                                }
                                else
                                {
                                    bool _5947 = _5912 >= _5910;
                                    bool _5955;
                                    if (_5947)
                                    {
                                        _5955 = _5912 >= _5908.z;
                                    }
                                    else
                                    {
                                        _5955 = _5947;
                                    }
                                    int _17171;
                                    if (_5955)
                                    {
                                        _17171 = (_5771.y > 0.0) ? 2 : 3;
                                    }
                                    else
                                    {
                                        _17171 = (_5771.z > 0.0) ? 4 : 5;
                                    }
                                    _17169 = _17171;
                                }
                                float3 _17174;
                                float3 _17179;
                                if (_17169 == 0)
                                {
                                    _17179 = float3(0.0, -1.0, 0.0);
                                    _17174 = float3(0.0, 0.0, -1.0);
                                }
                                else
                                {
                                    float3 _17175;
                                    float3 _17180;
                                    if (_17169 == 1)
                                    {
                                        _17180 = float3(0.0, -1.0, 0.0);
                                        _17175 = float3(0.0, 0.0, 1.0);
                                    }
                                    else
                                    {
                                        float3 _17176;
                                        float3 _17181;
                                        if (_17169 == 2)
                                        {
                                            _17181 = float3(0.0, 0.0, 1.0);
                                            _17176 = float3(1.0, 0.0, 0.0);
                                        }
                                        else
                                        {
                                            bool _6019 = _17169 == 3;
                                            float3 _17177;
                                            if (_6019)
                                            {
                                                _17177 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                _17177 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_17169 == 4));
                                            }
                                            _17181 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_6019));
                                            _17176 = _17177;
                                        }
                                        _17180 = _17181;
                                        _17175 = _17176;
                                    }
                                    _17179 = _17180;
                                    _17174 = _17175;
                                }
                                float2 _5789 = float2(0.5) / _5720;
                                float2 _5792 = _5727 + _5789;
                                float2 _5798 = (_5727 + float2(0.03125)) - _5789;
                                float _5805 = _5543 * fast::clamp(1.0 - (_3519 * 0.00048828125), 0.0, 1.0);
                                int _17184;
                                if (_5805 > 0.300000011920928955078125)
                                {
                                    _17184 = 1;
                                }
                                else
                                {
                                    _17184 = (_5805 > 0.100000001490116119384765625) ? 2 : 4;
                                }
                                int _5818 = max(1, (_335._m18 / _17184));
                                float _17186;
                                _17186 = 0.0;
                                float _5892;
                                for (int _17185 = 0; _17185 < _5818; _17186 = _5892, _17185++)
                                {
                                    float3 _5864 = _5771 + (((_17174 * ((_4144 * _2437[_17185].x) - (_4142 * _2437[_17185].y))) - (_17179 * ((_4142 * _2437[_17185].x) + (_4144 * _2437[_17185].y)))) * _5749);
                                    float3 _6036 = abs(_5864);
                                    float _6038 = _6036.x;
                                    float _6040 = _6036.y;
                                    bool _6041 = _6038 >= _6040;
                                    bool _6049;
                                    if (_6041)
                                    {
                                        _6049 = _6038 >= _6036.z;
                                    }
                                    else
                                    {
                                        _6049 = _6041;
                                    }
                                    float _17187;
                                    float _17192;
                                    float _17197;
                                    int _17202;
                                    if (_6049)
                                    {
                                        bool _6055 = _5864.x > 0.0;
                                        float _17188;
                                        if (_6055)
                                        {
                                            _17188 = -_5864.z;
                                        }
                                        else
                                        {
                                            _17188 = _5864.z;
                                        }
                                        _17202 = _6055 ? 0 : 1;
                                        _17197 = _6038;
                                        _17192 = -_5864.y;
                                        _17187 = _17188;
                                    }
                                    else
                                    {
                                        bool _6075 = _6040 >= _6038;
                                        bool _6083;
                                        if (_6075)
                                        {
                                            _6083 = _6040 >= _6036.z;
                                        }
                                        else
                                        {
                                            _6083 = _6075;
                                        }
                                        float _17189;
                                        float _17194;
                                        float _17199;
                                        int _17204;
                                        if (_6083)
                                        {
                                            bool _6089 = _5864.y > 0.0;
                                            float _17195;
                                            if (_6089)
                                            {
                                                _17195 = _5864.z;
                                            }
                                            else
                                            {
                                                _17195 = -_5864.z;
                                            }
                                            _17204 = _6089 ? 2 : 3;
                                            _17199 = _6040;
                                            _17194 = _17195;
                                            _17189 = _5864.x;
                                        }
                                        else
                                        {
                                            bool _6107 = _5864.z > 0.0;
                                            float _17191;
                                            if (_6107)
                                            {
                                                _17191 = _5864.x;
                                            }
                                            else
                                            {
                                                _17191 = -_5864.x;
                                            }
                                            _17204 = _6107 ? 4 : 5;
                                            _17199 = _6036.z;
                                            _17194 = -_5864.y;
                                            _17189 = _17191;
                                        }
                                        _17202 = _17204;
                                        _17197 = _17199;
                                        _17192 = _17194;
                                        _17187 = _17189;
                                    }
                                    float2 _6132 = (float2(_17187, _17192) / float2(2.0 * _17197)) + float2(0.5);
                                    _6132.y = 1.0 - _6132.y;
                                    float3 _5888 = float3(fast::clamp(_5727 + (_6132 * float2(0.03125)), _5792, _5798), _5777);
                                    float _17207;
                                    do
                                    {
                                        if (_17202 == 0)
                                        {
                                            _17207 = _2170.sample_compare(_2170Smplr, _5888.xy, _5777);
                                            break;
                                        }
                                        else
                                        {
                                            if (_17202 == 1)
                                            {
                                                _17207 = _2181.sample_compare(_2181Smplr, _5888.xy, _5777);
                                                break;
                                            }
                                            else
                                            {
                                                if (_17202 == 2)
                                                {
                                                    _17207 = _2192.sample_compare(_2192Smplr, _5888.xy, _5777);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_17202 == 3)
                                                    {
                                                        _17207 = _2203.sample_compare(_2203Smplr, _5888.xy, _5777);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_17202 == 4)
                                                        {
                                                            _17207 = _2214.sample_compare(_2214Smplr, _5888.xy, _5777);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            _17207 = _2221.sample_compare(_2221Smplr, _5888.xy, _5777);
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
                                    _5892 = _17186 + _17207;
                                }
                                _17224 = _17186 / float(_5818);
                                break;
                            } while(false);
                            if (_17224 <= 0.0)
                            {
                                _17319 = _16889;
                                _17318 = _16886;
                                break;
                            }
                            float3 _6207 = fast::normalize(_5557 + _3514);
                            float _6212 = fast::max(0.0, dot(_6207, _3514));
                            float _6249 = 1.0 - fast::clamp(_6212, 0.0, 1.0);
                            float _6252 = _6249 * _6249;
                            _17319 = _16889 + ((_5657 * _17166) * _17224);
                            _17318 = _16886 + (((_5657 * _17224) * (_15446.xyz + (fast::max(float3(0.0), float3(fast::clamp(50.0 * fast::max(_4256, fast::max(_4258, _4260)), 0.0, 1.0)) - _15446.xyz) * ((_6252 * _6252) * _6249)))) * (((((_16872.w + 2.0) * 0.125) * powr(fast::max(0.0, dot(_6207, _16873)), _16872.w)) / fast::max(_6212 * _6212, 0.0199999995529651641845703125)) * fast::max(0.0, _5572)));
                            break;
                        } while(false);
                        _17692 = _17319;
                        _17691 = _17318;
                    }
                    else
                    {
                        _17692 = _16889;
                        _17691 = _16886;
                    }
                }
                float3 _16940;
                do
                {
                    float4 _6368 = _1431.sample(_1431Smplr, _3509._m7);
                    float3 _6376 = ((_6368.xyz * 2.0) - float3(1.0)) * _335._m15;
                    float _6294 = length(_6376);
                    if (_6294 == 0.0)
                    {
                        _16940 = _16889;
                        break;
                    }
                    float _6320 = _6294 * ((dot(_3509._m3, fast::normalize(float3x3(_335._m2[0].xyz, _335._m2[1].xyz, _335._m2[2].xyz) * _6376)) < (-0.25)) ? 0.25 : 1.0);
                    if (_6320 == 0.0)
                    {
                        _16940 = _16889;
                        break;
                    }
                    float3 _6336 = (_3509._m0 * 0.0500000007450580596923828125) + float3(float(_335._m11) * 0.0005000000237487256526947021484375);
                    float3 _6391 = floor(_6336);
                    float3 _6394 = _6336 - _6391;
                    float3 _6402 = (_6394 * _6394) * (float3(3.0) - (_6394 * 2.0));
                    float3 _6476 = fract(_6391 * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6485 = _6476 + float3(dot(_6476, _6476.yxz + float3(19.1900005340576171875)));
                    float _6487 = _6485.x;
                    float _6489 = _6485.y;
                    float _6492 = _6485.z;
                    float3 _6519 = fract((_6391 + float3(1.0, 0.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6528 = _6519 + float3(dot(_6519, _6519.yxz + float3(19.1900005340576171875)));
                    float _6530 = _6528.x;
                    float _6532 = _6528.y;
                    float _6535 = _6528.z;
                    float _6416 = _6402.x;
                    float3 _6562 = fract((_6391 + float3(0.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6571 = _6562 + float3(dot(_6562, _6562.yxz + float3(19.1900005340576171875)));
                    float _6573 = _6571.x;
                    float _6575 = _6571.y;
                    float _6578 = _6571.z;
                    float3 _6605 = fract((_6391 + float3(1.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6614 = _6605 + float3(dot(_6605, _6605.yxz + float3(19.1900005340576171875)));
                    float _6616 = _6614.x;
                    float _6618 = _6614.y;
                    float _6621 = _6614.z;
                    float _6434 = _6402.z;
                    float3 _6648 = fract((_6391 + float3(0.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6657 = _6648 + float3(dot(_6648, _6648.yxz + float3(19.1900005340576171875)));
                    float _6659 = _6657.x;
                    float _6661 = _6657.y;
                    float _6664 = _6657.z;
                    float3 _6691 = fract((_6391 + float3(1.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6700 = _6691 + float3(dot(_6691, _6691.yxz + float3(19.1900005340576171875)));
                    float _6702 = _6700.x;
                    float _6704 = _6700.y;
                    float _6707 = _6700.z;
                    float3 _6734 = fract((_6391 + float3(0.0, 1.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6743 = _6734 + float3(dot(_6734, _6734.yxz + float3(19.1900005340576171875)));
                    float _6745 = _6743.x;
                    float _6747 = _6743.y;
                    float _6750 = _6743.z;
                    float3 _6777 = fract((_6391 + float3(1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6786 = _6777 + float3(dot(_6777, _6777.yxz + float3(19.1900005340576171875)));
                    float _6788 = _6786.x;
                    float _6790 = _6786.y;
                    float _6793 = _6786.z;
                    float _6471 = mix(mix(mix(dot(_6394, float3(-1.0) + (fract(float3((_6487 + _6489) * _6492, (_6487 + _6492) * _6489, (_6489 + _6492) * _6487)) * 2.0)), dot(_6394 - float3(1.0, 0.0, 0.0), float3(-1.0) + (fract(float3((_6530 + _6532) * _6535, (_6530 + _6535) * _6532, (_6532 + _6535) * _6530)) * 2.0)), _6416), mix(dot(_6394 - float3(0.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_6573 + _6575) * _6578, (_6573 + _6578) * _6575, (_6575 + _6578) * _6573)) * 2.0)), dot(_6394 - float3(1.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_6616 + _6618) * _6621, (_6616 + _6621) * _6618, (_6618 + _6621) * _6616)) * 2.0)), _6416), _6434), mix(mix(dot(_6394 - float3(0.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_6659 + _6661) * _6664, (_6659 + _6664) * _6661, (_6661 + _6664) * _6659)) * 2.0)), dot(_6394 - float3(1.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_6702 + _6704) * _6707, (_6702 + _6707) * _6704, (_6704 + _6707) * _6702)) * 2.0)), _6416), mix(dot(_6394 - float3(0.0, 1.0, 1.0), float3(-1.0) + (fract(float3((_6745 + _6747) * _6750, (_6745 + _6750) * _6747, (_6747 + _6750) * _6745)) * 2.0)), dot(_6394 - float3(1.0), float3(-1.0) + (fract(float3((_6788 + _6790) * _6793, (_6788 + _6793) * _6790, (_6790 + _6793) * _6788)) * 2.0)), _6416), _6434), _6402.y);
                    _16940 = _16889 + fast::max(float3(0.0), ((_4580 + _16889) * _6320) * fast::clamp(powr(1.019999980926513671875 - abs(_6471), 5.0), 0.0, 1.0));
                    break;
                } while(false);
                bool _6838 = (_1038._m7 & 112) != int(0u);
                bool _6842 = (_1038._m7 & 8) != int(0u);
                bool _6845 = _1038._m13 != 0;
                float3 _16942;
                float3 _16943;
                _16943 = _16940;
                _16942 = _16886;
                float3 _17705;
                float3 _17706;
                float _17851;
                float _17081;
                for (int _16941 = 0; _16941 < _335._m27; _17081 = _17851, _16943 = _17706, _16942 = _17705, _16941++)
                {
                    float3 _6865 = fast::normalize(_335._m2 * float4(_335._m29[_16941]._m0.xyz, 0.0)).xyz;
                    float _6869 = dot(_6865, _16873);
                    float _17049;
                    if ((_6838 || _6842) || _6845)
                    {
                        _17049 = abs(_6869);
                    }
                    else
                    {
                        _17049 = fast::max(0.0, _6869);
                    }
                    if (_17049 <= 0.0)
                    {
                        _17851 = _17081;
                        _17706 = _16943;
                        _17705 = _16942;
                        continue;
                    }
                    float _17095;
                    if (_335._m29[_16941]._m5 > 0.0)
                    {
                        float _6984 = mix(1.0, _1625.sample(_1625Smplr, (((_3509._m0.xy + (_335._m41.xy * (_335._m41.z - _3509._m0.z))) - _335._m40.xy) * _335._m40.zw), level(0.0)).x, _335._m29[_16941]._m5 * fast::clamp(1.0 - ((_3509._m0.z - _335._m41.z) * _335._m41.w), 0.0, 1.0));
                        if (_6984 <= 0.0)
                        {
                            _17851 = _17081;
                            _17706 = _16943;
                            _17705 = _16942;
                            continue;
                        }
                        _17095 = _6984;
                    }
                    else
                    {
                        _17095 = 1.0;
                    }
                    float _17076;
                    do
                    {
                        if (_335._m29[_16941]._m3 == 0)
                        {
                            _17076 = 1.0;
                            break;
                        }
                        float2 _7036 = float2(1.0) / float2(int3(_1740.get_width(), _1740.get_height(), _1740.get_array_size()).xy);
                        bool _17068;
                        float _17077;
                        int _17052 = 0;
                        for (;;)
                        {
                            if (_17052 < _335._m29[_16941]._m3)
                            {
                                int _7119 = _17052 / 4;
                                int _7121 = spvSMod(_17052, 4);
                                float4 _7137 = _335._m29[_16941]._m7[_17052] * float4(_3509._m0 + (_4526 * _335._m29[_16941]._m2[_7119][_7121]), 1.0);
                                float _7140 = _7137.x * 0.5;
                                float _7141 = _7140 + 0.5;
                                float _7144 = _7137.y * 0.5;
                                float _7145 = 0.5 - _7144;
                                float _7147 = _7137.z;
                                float3 _7148 = float3(_7141, _7145, _7147);
                                float _7164 = _7036.x * 2.0;
                                float _7165 = fast::min(fast::min(_7141, _7145), fast::min(0.5 - _7140, _7144 + 0.5)) - _7164;
                                if ((isunordered(_7165, 0.0) || _7165 < 0.0))
                                {
                                    _17052++;
                                    continue;
                                }
                                float _7213 = float(_335._m29[_16941]._m4 + _17052);
                                int _17053;
                                float _17054;
                                _17054 = 0.0;
                                _17053 = -1;
                                float _17075;
                                for (; _17053 <= 1; _17054 = _17075, _17053++)
                                {
                                    _17075 = _17054;
                                    for (int _17073 = -1; _17073 <= 1; )
                                    {
                                        float4 _7240 = float4(_7148.xy + (float2(float(_17053), float(_17073)) * _7036), _7213, _7147);
                                        _17075 += _1740.sample_compare(_1740Smplr, _7240.xy, uint(rint(_7240.z)), _7147);
                                        _17073++;
                                        continue;
                                    }
                                }
                                float _7254 = _17054 * 0.111111111938953399658203125;
                                int _7185 = _17052 + 1;
                                bool _7191 = _335._m29[_16941]._m6 > 0.0;
                                float _17055;
                                if ((_7185 == _335._m29[_16941]._m3) && _7191)
                                {
                                    _17055 = mix(1.0, _7254, fast::clamp(_7165 / _335._m29[_16941]._m6, 0.0, 1.0));
                                }
                                else
                                {
                                    _17055 = _7254;
                                }
                                float _7061 = _7165 * 10.0;
                                bool _7063 = _7061 < 1.0;
                                bool _7070;
                                if (_7063)
                                {
                                    _7070 = _7185 < _335._m29[_16941]._m3;
                                }
                                else
                                {
                                    _7070 = _7063;
                                }
                                float _17065;
                                if (_7070)
                                {
                                    float4 _7279 = _335._m29[_16941]._m7[_7185] * float4(_3509._m0 + (_4526 * _335._m29[_16941]._m2[_7185 / 4][spvSMod(_7185, 4)]), 1.0);
                                    float _7282 = _7279.x * 0.5;
                                    float _7283 = _7282 + 0.5;
                                    float _7286 = _7279.y * 0.5;
                                    float _7287 = 0.5 - _7286;
                                    float _7289 = _7279.z;
                                    float3 _7290 = float3(_7283, _7287, _7289);
                                    float _7307 = fast::min(fast::min(_7283, _7287), fast::min(0.5 - _7282, _7286 + 0.5)) - _7164;
                                    float _17066;
                                    if (_7307 >= 0.0)
                                    {
                                        float _7355 = float(_335._m29[_16941]._m4 + _7185);
                                        int _17060;
                                        float _17061;
                                        _17061 = 0.0;
                                        _17060 = -1;
                                        float _17072;
                                        for (; _17060 <= 1; _17061 = _17072, _17060++)
                                        {
                                            _17072 = _17061;
                                            for (int _17070 = -1; _17070 <= 1; )
                                            {
                                                float4 _7382 = float4(_7290.xy + (float2(float(_17060), float(_17070)) * _7036), _7355, _7289);
                                                _17072 += _1740.sample_compare(_1740Smplr, _7382.xy, uint(rint(_7382.z)), _7289);
                                                _17070++;
                                                continue;
                                            }
                                        }
                                        float _7396 = _17061 * 0.111111111938953399658203125;
                                        float _17062;
                                        if (((_17052 + 2) == _335._m29[_16941]._m3) && _7191)
                                        {
                                            _17062 = mix(1.0, _7396, fast::clamp(_7307 / _335._m29[_16941]._m6, 0.0, 1.0));
                                        }
                                        else
                                        {
                                            _17062 = _7396;
                                        }
                                        _17066 = mix(_17062, _17055, _7061);
                                    }
                                    else
                                    {
                                        float _17067;
                                        if (_7191)
                                        {
                                            _17067 = mix(1.0, _17055, _7061);
                                        }
                                        else
                                        {
                                            _17067 = _17055;
                                        }
                                        _17066 = _17067;
                                    }
                                    _17065 = _17066;
                                }
                                else
                                {
                                    _17065 = _17055;
                                }
                                _17077 = _17065;
                                _17068 = true;
                                break;
                            }
                            else
                            {
                                _17077 = _17081;
                                _17068 = false;
                                break;
                            }
                        }
                        if (_17068)
                        {
                            _17076 = _17077;
                            break;
                        }
                        _17076 = 1.0;
                        break;
                    } while(false);
                    float _6911 = _17095 * _17076;
                    if (_6911 <= 0.0)
                    {
                        _17851 = _17076;
                        _17706 = _16943;
                        _17705 = _16942;
                        continue;
                    }
                    float3 _7416 = (_335._m29[_16941]._m1.xyz * _335._m29[_16941]._m1.w) * _335._m13;
                    float3 _7429 = powr(fast::max(mix(float3(dot(_7416, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _7416, float3(_335._m14)), float3(0.0)), float3(2.2000000476837158203125));
                    float3 _7448 = fast::normalize(_6865 + _3514);
                    float _7453 = fast::max(0.0, dot(_7448, _3514));
                    float _7490 = 1.0 - fast::clamp(_7453, 0.0, 1.0);
                    float _7493 = _7490 * _7490;
                    _17851 = _17076;
                    _17706 = _16943 + ((_7429 * _17049) * _6911);
                    _17705 = _16942 + (((_7429 * _6911) * (_15446.xyz + (fast::max(float3(0.0), float3(fast::clamp(50.0 * fast::max(_4256, fast::max(_4258, _4260)), 0.0, 1.0)) - _15446.xyz) * ((_7493 * _7493) * _7490)))) * (((((_16872.w + 2.0) * 0.125) * powr(fast::max(0.0, dot(_7448, _16873)), _16872.w)) / fast::max(_7453 * _7453, 0.0199999995529651641845703125)) * fast::max(0.0, _6869)));
                }
                _16969 = _16873;
                _16965 = _15446;
                _16950 = _16942;
                _16945 = _16943;
                _16944 = _4580;
            }
            else
            {
                _16969 = _16046;
                _16965 = _16071;
                _16950 = float3(0.0);
                _16945 = float3(0.0);
                _16944 = float3(0.0);
            }
            float3 _16959;
            float3 _16960;
            float3 _16961;
            if (_4130 > 0.0)
            {
                float3 _4168 = float3(_4130);
                bool _7541;
                if (_3529)
                {
                    _7541 = (_1038._m7 & 120) == 0;
                }
                else
                {
                    _7541 = _3529;
                }
                float3 _7544 = fast::normalize(_3509._m1);
                float3 _16947;
                _16947 = float3(0.0);
                float3 _17707;
                for (int _16946 = 0; _16946 < _335._m27; _16947 = _17707, _16946++)
                {
                    float _7557 = dot(_335._m29[_16946]._m0.xyz, _7544);
                    float _17027;
                    if (_7541)
                    {
                        _17027 = fast::max(0.0, _7557);
                    }
                    else
                    {
                        _17027 = abs(_7557);
                    }
                    if (_17027 <= 0.0)
                    {
                        _17707 = _16947;
                        continue;
                    }
                    float _17029;
                    if (_335._m29[_16946]._m5 > 0.0)
                    {
                        _17029 = mix(1.0, _1625.sample(_1625Smplr, (((_3509._m0.xy + (_335._m41.xy * (_335._m41.z - _3509._m0.z))) - _335._m40.xy) * _335._m40.zw), level(0.0)).x, _335._m29[_16946]._m5 * fast::clamp(1.0 - ((_3509._m0.z - _335._m41.z) * _335._m41.w), 0.0, 1.0));
                    }
                    else
                    {
                        _17029 = 1.0;
                    }
                    float _17042;
                    if (_17029 > 0.0)
                    {
                        float _17032;
                        do
                        {
                            int _7673 = _335._m29[_16946]._m3 - 1;
                            if (_7673 < 0)
                            {
                                _17032 = 1.0;
                                break;
                            }
                            float4 _7754 = _335._m29[_16946]._m7[_7673] * float4(_3509._m0 + (_7544 * _335._m29[_16946]._m2[_7673 / 4][spvSMod(_7673, 4)]), 1.0);
                            float _7757 = _7754.x * 0.5;
                            float _7758 = _7757 + 0.5;
                            float _7761 = _7754.y * 0.5;
                            float _7762 = 0.5 - _7761;
                            float _7764 = _7754.z;
                            float _7782 = fast::min(fast::min(_7758, _7762), fast::min(0.5 - _7757, _7761 + 0.5)) - ((float2(1.0) / float2(int3(_1740.get_width(), _1740.get_height(), _1740.get_array_size()).xy)).x * 2.0);
                            if ((isunordered(_7782, 0.0) || _7782 < 0.0))
                            {
                                _17032 = 1.0;
                                break;
                            }
                            float4 _7709 = float4(_7758, _7762, float(_335._m29[_16946]._m4 + _7673), _7764);
                            float _7711 = _1740.sample_compare(_1740Smplr, _7709.xy, uint(rint(_7709.z)), _7764);
                            float _17031;
                            if (_335._m29[_16946]._m6 > 0.0)
                            {
                                _17031 = mix(1.0, _7711, fast::clamp(_7782 / _335._m29[_16946]._m6, 0.0, 1.0));
                            }
                            else
                            {
                                _17031 = _7711;
                            }
                            _17032 = _17031;
                            break;
                        } while(false);
                        _17042 = _17029 * _17032;
                    }
                    else
                    {
                        _17042 = _17029;
                    }
                    float3 _7804 = (_335._m29[_16946]._m1.xyz * _335._m29[_16946]._m1.w) * _335._m13;
                    _17707 = _16947 + ((powr(fast::max(mix(float3(dot(_7804, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _7804, float3(_335._m14)), float3(0.0)), float3(2.2000000476837158203125)) * _17027) * _17042);
                }
                _16961 = mix(_16944, _3509._m9, _4168);
                _16960 = mix(_16945, _3509._m10 + _16947, _4168);
                _16959 = _16950 * (1.0 - _4130);
            }
            else
            {
                _16961 = _16944;
                _16960 = _16945;
                _16959 = _16950;
            }
            float _4108 = 1.0 - (in.m_3448 * _335._m16);
            float4 _3665 = out.m_3503;
            float3 _7838 = powr(fast::max((powr(fast::max(_3665.xyz, float3(0.0)), float3(2.2000000476837158203125)) * ((_16961 * _4108) + _16960)) + _16959, float3(0.0)), float3(0.4545454680919647216796875));
            out.m_3503.x = _7838.x;
            out.m_3503.y = _7838.y;
            out.m_3503.z = _7838.z;
            if ((_1038._m7 & 65536) != int(0u))
            {
                float3 _17012;
                do
                {
                    float _7866 = 1.0 - _4130;
                    if (_7866 <= 0.0)
                    {
                        _17012 = out.m_3503.xyz;
                        break;
                    }
                    float3 _7877 = float3(_3509._m6, 2.0);
                    float4 _7878 = _1013.sample(_1013Smplr, _7877.xy, uint(rint(_7877.z)));
                    float3x3 _7890 = transpose(float3x3(_335._m2[0].xyz, _335._m2[1].xyz, _335._m2[2].xyz));
                    float3 _7897 = _7890 * reflect(-_3514, _16969);
                    float _7963 = _7897.z;
                    float _7989 = fast::max(dot(_7897, _335._m31.xyz), 0.0);
                    float _7993 = 1.0 - abs(_7963);
                    float _17009;
                    do
                    {
                        if (_335._m7.z <= 0.0)
                        {
                            _17009 = 0.0;
                            break;
                        }
                        float3 _8048 = fast::normalize(_7897);
                        float _8050 = _8048.z;
                        float _17008;
                        if (_8050 > 0.0)
                        {
                            float3 _8114 = -(_7890 * _335._m2[3].xyz);
                            float _8054 = _8114.z;
                            _17008 = fast::clamp((fast::max(_335._m35 - _8054, 0.0) + (_335._m37 * exp((-fast::max(fast::max(_8054, _335._m35) - _335._m35, 0.0)) / _335._m37))) / (_8050 * _335._m7.y), 0.0, 1.0);
                        }
                        else
                        {
                            _17008 = 1.0;
                        }
                        _17009 = ((_335._m6.w * _335._m34) * (1.0 - smoothstep(0.0, _335._m7.z, _8050))) * mix(_17008, 1.0, _335._m36);
                        break;
                    } while(false);
                    float3 _17011;
                    _17011 = float3(0.0);
                    for (int _17010 = 0; _17010 < _335._m27; )
                    {
                        float3 _8178 = (_335._m29[_17010]._m1.xyz * _335._m29[_17010]._m1.w) * _335._m13;
                        _17011 += (powr(fast::max(mix(float3(dot(_8178, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _8178, float3(_335._m14)), float3(0.0)), float3(2.2000000476837158203125)) * fast::max(_335._m29[_17010]._m0.z, 0.0));
                        _17010++;
                        continue;
                    }
                    float3 _7914 = mix(_17011 * float3(0.1500000059604644775390625, 0.1599999964237213134765625, 0.0900000035762786865234375), powr(fast::max(mix((_908.sample(_908Smplr, float3(-_7897.x, _7897.y, _7963), level(fast::clamp(7.0 - log2(_16965.w + 1.0), 0.0, 6.0))).xyz * _335._m30.xyz) + (_335._m33.xyz * ((((((_7989 * _7989) * _7989) * _7989) * _7993) * _7993) + (0.5 * powr(_7989, 64.0)))), _335._m6.xyz, float3(fast::max(_17009, _335._m6.w * _335._m30.w))), float3(0.0)), float3(2.2000000476837158203125)), float3(smoothstep(-0.100000001490116119384765625, 0.100000001490116119384765625, _7963)));
                    float _8199 = 1.0 - fast::clamp(dot(_16969, _3514), 0.0, 1.0);
                    float _8202 = _8199 * _8199;
                    _17012 = powr(fast::max(powr(fast::max(out.m_3503.xyz, float3(0.0)), float3(2.2000000476837158203125)) + (((((_16965.xyz + (fast::max(float3(0.0), float3(fast::clamp(50.0 * fast::max(_16965.x, fast::max(_16965.y, _16965.z)), 0.0, 1.0)) - _16965.xyz) * ((_8202 * _8202) * _8199))) * mix(float3(dot(_7914, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _7914, float3(0.1500000059604644775390625))) * powr(_7878.w, 4.0)) * _4108) * _7866), float3(0.0)), float3(0.4545454680919647216796875));
                    break;
                } while(false);
                out.m_3503.x = _17012.x;
                out.m_3503.y = _17012.y;
                out.m_3503.z = _17012.z;
            }
            float4 _3699 = out.m_3503;
            float _8243 = _335._m6.w * _335._m34;
            float3 _8317 = transpose(float3x3(_335._m2[0].xyz, _335._m2[1].xyz, _335._m2[2].xyz)) * _335._m2[3].xyz;
            float3 _8318 = -_8317;
            float _8270 = _8318.z;
            float _8274 = fast::min(_8270, _3509._m0.z);
            float _8278 = fast::max(_8270, _3509._m0.z);
            float _8281 = _8278 - _8274;
            float _17018;
            if (_8281 > 1.0)
            {
                _17018 = ((fast::min(_8278, _335._m35) - fast::min(_8274, _335._m35)) + (_335._m37 * (exp((-fast::max(fast::max(_8274, _335._m35) - _335._m35, 0.0)) / _335._m37) - exp((-fast::max(fast::max(_8278, _335._m35) - _335._m35, 0.0)) / _335._m37)))) / _8281;
            }
            else
            {
                _17018 = exp((-fast::max((0.5 * (_8274 + _8278)) - _335._m35, 0.0)) / _335._m37);
            }
            float3 _3712 = mix(_3699.xyz, _335._m6.xyz, float3(_8243 * smoothstep(_335._m7.x, fast::max(_335._m7.y, _335._m7.x + 1.0), _3519 * mix(_17018, 1.0, _335._m36))));
            out.m_3503.x = _3712.x;
            out.m_3503.y = _3712.y;
            out.m_3503.z = _3712.z;
            float _17023;
            do
            {
                if (_335._m6.w <= 0.0)
                {
                    _17023 = 0.0;
                    break;
                }
                float _17019;
                do
                {
                    if (_335._m28.y <= 0.0)
                    {
                        _17019 = 0.0;
                        break;
                    }
                    _17019 = smoothstep(_335._m28.x, fast::max(_335._m28.y, _335._m28.x + 1.0), distance(_8318, _3509._m0));
                    break;
                } while(false);
                float _17022;
                do
                {
                    if (_335._m7.w <= 0.0)
                    {
                        _17022 = 0.0;
                        break;
                    }
                    float _17021;
                    _17021 = 0.0;
                    for (int _17020 = 0; _17020 < 16; )
                    {
                        float2 _8485 = mix(_8318.xy, _3509._m0.xy, float2((float(_17020) + 0.5) * 0.0625));
                        float2 _8496 = fast::min(_8485 - _335._m8.xy, _335._m8.zw - _8485);
                        _17021 += (1.0 - smoothstep(0.0, _335._m7.w, fast::min(_8496.x, _8496.y)));
                        _17020++;
                        continue;
                    }
                    _17022 = 1.0 - exp(-(((_17021 * 0.375) * distance(_8318.xy, _3509._m0.xy)) / _335._m7.w));
                    break;
                } while(false);
                _17023 = _335._m6.w * fast::max(_17019, _17022);
                break;
            } while(false);
            if (_17023 > 0.0)
            {
                float4 _3728 = out.m_3503;
                float3 _8536 = fast::normalize(_3509._m0 + _8317);
                float4 _8570 = _908.sample(_908Smplr, float3(-_8536.x, _8536.yz));
                float _8593 = fast::max(dot(_8536, _335._m31.xyz), 0.0);
                float _8597 = 1.0 - abs(_8536.z);
                float _17025;
                do
                {
                    if (_335._m7.z <= 0.0)
                    {
                        _17025 = 0.0;
                        break;
                    }
                    float3 _8652 = fast::normalize(_8536);
                    float _8654 = _8652.z;
                    float _17024;
                    if (_8654 > 0.0)
                    {
                        _17024 = fast::clamp((fast::max(_335._m35 - _8270, 0.0) + (_335._m37 * exp((-fast::max(fast::max(_8270, _335._m35) - _335._m35, 0.0)) / _335._m37))) / (_8654 * _335._m7.y), 0.0, 1.0);
                    }
                    else
                    {
                        _17024 = 1.0;
                    }
                    _17025 = (_8243 * (1.0 - smoothstep(0.0, _335._m7.z, _8654))) * mix(_17024, 1.0, _335._m36);
                    break;
                } while(false);
                float3 _3736 = mix(_3728.xyz, mix((_8570.xyz * _335._m30.xyz) + (_335._m33.xyz * ((((((_8593 * _8593) * _8593) * _8593) * _8597) * _8597) + (0.5 * powr(_8593, 64.0)))), _335._m6.xyz, float3(fast::max(_17025, _335._m6.w * _335._m30.w))), float3(_17023));
                out.m_3503.x = _3736.x;
                out.m_3503.y = _3736.y;
                out.m_3503.z = _3736.z;
            }
        }
        else
        {
            float4 _16019;
            if ((_1038._m13 & 33554432) == 33554432)
            {
                float3 _8784 = transpose(float3x3(_335._m2[0].xyz, _335._m2[1].xyz, _335._m2[2].xyz)) * _335._m2[3].xyz;
                float3 _8785 = -_8784;
                float3 _8740 = fast::normalize(_3509._m0 + _8784);
                float3 _8745 = faceforward(fast::normalize(_3509._m1), _8740, _3509._m1);
                float _8750 = fast::clamp(1.0 + dot(_8745, _8740), 0.0, 1.0);
                float3 _8753 = reflect(_8740, _8745);
                float4 _8801 = _908.sample(_908Smplr, float3(-_8753.x, _8753.yz));
                float _8824 = fast::max(dot(_8753, _335._m31.xyz), 0.0);
                float _8828 = 1.0 - abs(_8753.z);
                float _16018;
                do
                {
                    if (_335._m7.z <= 0.0)
                    {
                        _16018 = 0.0;
                        break;
                    }
                    float3 _8883 = fast::normalize(_8753);
                    float _8885 = _8883.z;
                    float _16017;
                    if (_8885 > 0.0)
                    {
                        float _8889 = _8785.z;
                        _16017 = fast::clamp((fast::max(_335._m35 - _8889, 0.0) + (_335._m37 * exp((-fast::max(fast::max(_8889, _335._m35) - _335._m35, 0.0)) / _335._m37))) / (_8885 * _335._m7.y), 0.0, 1.0);
                    }
                    else
                    {
                        _16017 = 1.0;
                    }
                    _16018 = ((_335._m6.w * _335._m34) * (1.0 - smoothstep(0.0, _335._m7.z, _8885))) * mix(_16017, 1.0, _335._m36);
                    break;
                } while(false);
                float3 _8812 = mix((_8801.xyz * _335._m30.xyz) + (_335._m33.xyz * ((((((_8824 * _8824) * _8824) * _8824) * _8828) * _8828) + (0.5 * powr(_8824, 64.0)))), _335._m6.xyz, float3(fast::max(_16018, _335._m6.w * _335._m30.w)));
                _16019 = float4(_8812, mix(0.07999999821186065673828125, 1.0, (((_8750 * _8750) * _8750) * _8750) * _8750)) * _3509._m8;
            }
            else
            {
                float4 _16016;
                do
                {
                    if ((_1038._m13 & 2048) == 2048)
                    {
                        _16016 = mix(_1144.sample(_1144Smplr, _3509._m6), _1148.sample(_1148Smplr, _3509._m6), float4(_1038._m20));
                        break;
                    }
                    _16016 = _1144.sample(_1144Smplr, _3509._m6);
                    break;
                } while(false);
                _16019 = _16016 * _3509._m8;
            }
            float4 _16022;
            if (_335._m26 == 2)
            {
                float3 _16020;
                do
                {
                    int3 _9047 = clamp(int3(floor(((_3509._m0 - _335._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_335._m5._m3.xyz) - int3(1));
                    int _9074 = (((((_9047.z * int(_335._m5._m3.y)) + _9047.y) * int(_335._m5._m3.x)) + _9047.x) * 2) + 1;
                    if (_1357._m0[_9074] < 3)
                    {
                        _16020 = float3(0.0, 0.20000000298023223876953125, 1.0);
                        break;
                    }
                    else
                    {
                        if (_1357._m0[_9074] < 6)
                        {
                            _16020 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                            break;
                        }
                        else
                        {
                            if (_1357._m0[_9074] < 9)
                            {
                                _16020 = float3(1.0, 0.60000002384185791015625, 0.0);
                                break;
                            }
                        }
                    }
                    _16020 = float3(1.0, 0.100000001490116119384765625, 0.0);
                    break;
                } while(false);
                float3 _8996 = _16020 * (0.5 + dot(_16019.xyz, float3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625)));
                float4 _15721 = _16019;
                _15721.x = _8996.x;
                _15721.y = _8996.y;
                _15721.z = _8996.z;
                _16022 = _15721;
            }
            else
            {
                _16022 = _16019;
            }
            out.m_3503 = _16022;
            if ((_1038._m13 & 65536) == 65536)
            {
                float _9111 = fast::clamp((_3519 - _335._m17) * 0.0078125, 0.0, 1.0);
                float3 _16214;
                float3 _16215;
                float3 _16220;
                if (_9111 < 1.0)
                {
                    float4 _16142;
                    float3 _16143;
                    if ((_1038._m13 & 131072) == 131072)
                    {
                        float _9188 = powr(1.0 + _1038._m10, 4.0);
                        _16143 = fast::normalize(_3509._m3);
                        _16142 = float4(_16022.xyz * powr(8.0 / (_9188 + 2.0), 0.4545454680919647216796875), _9188);
                    }
                    else
                    {
                        float3 _9250 = float3(_3509._m6, 1.0);
                        float3 _9261 = float3(_1038._m9, _1038._m9, 1.0);
                        float3 _9284 = float3(_3509._m6, 2.0);
                        float4 _9285 = _1013.sample(_1013Smplr, _9284.xy, uint(rint(_9284.z)));
                        float2 _9306;
                        _9306.x = _1013.calculate_clamped_lod(_1013Smplr, _3509._m6);
                        _9306.y = _1013.calculate_unclamped_lod(_1013Smplr, _3509._m6);
                        float _9328 = powr(1.0 + (_1038._m10 * _9285.w), 4.0);
                        _16143 = fast::normalize(float3x3(_3509._m4, _3509._m5, _3509._m3) * (((_1013.sample(_1013Smplr, _9250.xy, uint(rint(_9250.z))).xyz * 2.0) - float3(1.0)) * _9261));
                        _16142 = float4(_9285.xyz, _9328 * fast::min(1.0 / (1.0 + (_9328 * ((1.0 / fast::clamp(length(((_1013.sample(_1013Smplr, _9250.xy, uint(rint(_9250.z)), level(0.0)).xyz * 2.0) - float3(1.0)) * _9261), 0.0, 1.0)) - 1.0))), 1.0 / (1.0 + (_9328 * ((1.0 / fast::clamp(length(((_1013.sample(_1013Smplr, _9250.xy, uint(rint(_9250.z)), level(fast::max(1.0, _9306.x))).xyz * 2.0) - float3(1.0)) * _9261), 0.0, 1.0)) - 1.0)))));
                    }
                    float3 _9384 = powr(fast::max(_16142.xyz, float3(0.0)), float3(2.2000000476837158203125));
                    float _9237 = _9384.x;
                    float4 _15728;
                    _15728.x = _9237;
                    float _9239 = _9384.y;
                    _15728.y = _9239;
                    float _9241 = _9384.z;
                    _15728.z = _9241;
                    float _9392 = fract(sin(dot(_3509._m0, float3(12.98980045318603515625, 78.233001708984375, 45.16400146484375))) * 43758.546875) * 6.28318500518798828125;
                    float _9123 = sin(_9392);
                    float _9125 = cos(_9392);
                    float3 _9507 = fast::normalize(_3509._m1);
                    float _9528 = 0.5 * _9507.z;
                    float4 _9566 = _1446.sample(_1446Smplr, _3509._m7);
                    float4 _9573 = _1446.sample(_1446Smplr, _3509._m7);
                    float _9538 = fast::max(0.25, _9566.y) * (1.0 - (_9573.x * _335._m16));
                    float3 _16145;
                    _16145 = float3(0.0);
                    for (int _16144 = 0; _16144 < _335._m27; )
                    {
                        float3 _9626 = (_335._m29[_16144]._m1.xyz * _335._m29[_16144]._m1.w) * _335._m13;
                        _16145 += (powr(fast::max(mix(float3(dot(_9626, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _9626, float3(_335._m14)), float3(0.0)), float3(2.2000000476837158203125)) * fast::max(_335._m29[_16144]._m0.z, 0.0));
                        _16144++;
                        continue;
                    }
                    float3 _9561 = (powr(fast::max((powr(float3(2.0) + _908.sample(_908Smplr, _9507, level(6.0)).xyz, float3(2.0)) * float3(_335._m12)) * _9538, float3(0.0)), float3(2.2000000476837158203125)) * mix(0.5, 1.0, 0.5 + _9528)) + (((_16145 * float3(0.1500000059604644775390625, 0.1599999964237213134765625, 0.0900000035762786865234375)) * powr(fast::max(float3(_9538), float3(0.0)), float3(2.2000000476837158203125))) * (0.5 - _9528));
                    float3 _16157;
                    float3 _16160;
                    if (_335._m23 == 0)
                    {
                        int3 _9667 = clamp(int3(floor(((_3509._m0 - _335._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_335._m5._m3.xyz) - int3(1));
                        int _9688 = ((((_9667.z * int(_335._m5._m3.y)) + _9667.y) * int(_335._m5._m3.x)) + _9667.x) * 2;
                        int _9694 = _9688 + 1;
                        float3 _16158;
                        float3 _16161;
                        _16161 = float3(0.0);
                        _16158 = float3(0.0);
                        float3 _16779;
                        float3 _16780;
                        for (int _16146 = 0; _16146 < _1357._m0[_9694]; _16161 = _16780, _16158 = _16779, _16146++)
                        {
                            int _9437 = _1357._m0[_9688] + _16146;
                            do
                            {
                                float3 _9731 = _2884._m1[_1374._m0[_9437]]._m0.xyz - _3509._m0;
                                float _9740 = fast::clamp(1.0 - (length(_9731) / _2884._m1[_1374._m0[_9437]]._m0.w), 0.0, 1.0);
                                if (_9740 <= 0.0)
                                {
                                    _16780 = _16161;
                                    _16779 = _16158;
                                    break;
                                }
                                float3 _9754 = fast::normalize(_335._m2 * float4(_9731, 0.0)).xyz;
                                float _9769 = dot(_9754, _16143);
                                float _16627;
                                if ((((_1038._m7 & 112) != int(0u)) || ((_1038._m7 & 8) != int(0u))) || (_1038._m13 != 0))
                                {
                                    _16627 = abs(_9769);
                                }
                                else
                                {
                                    _16627 = fast::max(0.0, _9769);
                                }
                                if ((_9740 * _16627) <= 0.0)
                                {
                                    _16780 = _16161;
                                    _16779 = _16158;
                                    break;
                                }
                                float3 _9841 = (_2884._m1[_1374._m0[_9437]]._m1.xyz * _2884._m1[_1374._m0[_9437]]._m1.w) * _335._m13;
                                float3 _9854 = powr(fast::max(mix(float3(dot(_9841, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _9841, float3(_335._m14)) * _9740, float3(0.0)), float3(2.2000000476837158203125));
                                float _16685;
                                do
                                {
                                    if (_2884._m1[_1374._m0[_9437]]._m2.x < 0.0)
                                    {
                                        _16685 = 1.0;
                                        break;
                                    }
                                    float2 _9917 = float2(int2(_2170.get_width(), _2170.get_height()));
                                    float2 _9924 = _2884._m1[_1374._m0[_9437]]._m2 / _9917;
                                    float3 _9934 = _3509._m0 - _2884._m1[_1374._m0[_9437]]._m0.xyz;
                                    float _9946 = ((_2884._m1[_1374._m0[_9437]]._m0.w * 3.0) * (length(_9934) / _2884._m1[_1374._m0[_9437]]._m0.w)) * 0.004999999888241291046142578125;
                                    float3 _9968 = (_3509._m0 + ((_3509._m1 * _9946) * (1.0 - fast::max(dot(_3509._m1, fast::normalize(-_9934)), 0.0)))) - _2884._m1[_1374._m0[_9437]]._m0.xyz;
                                    float _9974 = length(_9968) / _2884._m1[_1374._m0[_9437]]._m0.w;
                                    float3 _10105 = abs(_9968);
                                    float _10107 = _10105.x;
                                    float _10109 = _10105.y;
                                    bool _10110 = _10107 >= _10109;
                                    bool _10118;
                                    if (_10110)
                                    {
                                        _10118 = _10107 >= _10105.z;
                                    }
                                    else
                                    {
                                        _10118 = _10110;
                                    }
                                    int _16630;
                                    if (_10118)
                                    {
                                        _16630 = (_9968.x > 0.0) ? 0 : 1;
                                    }
                                    else
                                    {
                                        bool _10144 = _10109 >= _10107;
                                        bool _10152;
                                        if (_10144)
                                        {
                                            _10152 = _10109 >= _10105.z;
                                        }
                                        else
                                        {
                                            _10152 = _10144;
                                        }
                                        int _16632;
                                        if (_10152)
                                        {
                                            _16632 = (_9968.y > 0.0) ? 2 : 3;
                                        }
                                        else
                                        {
                                            _16632 = (_9968.z > 0.0) ? 4 : 5;
                                        }
                                        _16630 = _16632;
                                    }
                                    float3 _16635;
                                    float3 _16640;
                                    if (_16630 == 0)
                                    {
                                        _16640 = float3(0.0, -1.0, 0.0);
                                        _16635 = float3(0.0, 0.0, -1.0);
                                    }
                                    else
                                    {
                                        float3 _16636;
                                        float3 _16641;
                                        if (_16630 == 1)
                                        {
                                            _16641 = float3(0.0, -1.0, 0.0);
                                            _16636 = float3(0.0, 0.0, 1.0);
                                        }
                                        else
                                        {
                                            float3 _16637;
                                            float3 _16642;
                                            if (_16630 == 2)
                                            {
                                                _16642 = float3(0.0, 0.0, 1.0);
                                                _16637 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                bool _10216 = _16630 == 3;
                                                float3 _16638;
                                                if (_10216)
                                                {
                                                    _16638 = float3(1.0, 0.0, 0.0);
                                                }
                                                else
                                                {
                                                    _16638 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_16630 == 4));
                                                }
                                                _16642 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_10216));
                                                _16637 = _16638;
                                            }
                                            _16641 = _16642;
                                            _16636 = _16637;
                                        }
                                        _16640 = _16641;
                                        _16635 = _16636;
                                    }
                                    float2 _9986 = float2(0.5) / _9917;
                                    float2 _9989 = _9924 + _9986;
                                    float2 _9995 = (_9924 + float2(0.03125)) - _9986;
                                    float _10002 = _9740 * fast::clamp(1.0 - (_3519 * 0.00048828125), 0.0, 1.0);
                                    int _16645;
                                    if (_10002 > 0.300000011920928955078125)
                                    {
                                        _16645 = 1;
                                    }
                                    else
                                    {
                                        _16645 = (_10002 > 0.100000001490116119384765625) ? 2 : 4;
                                    }
                                    int _10015 = max(1, (_335._m18 / _16645));
                                    float _16647;
                                    _16647 = 0.0;
                                    float _10089;
                                    for (int _16646 = 0; _16646 < _10015; _16647 = _10089, _16646++)
                                    {
                                        float3 _10061 = _9968 + (((_16635 * ((_9125 * _2437[_16646].x) - (_9123 * _2437[_16646].y))) - (_16640 * ((_9123 * _2437[_16646].x) + (_9125 * _2437[_16646].y)))) * _9946);
                                        float3 _10233 = abs(_10061);
                                        float _10235 = _10233.x;
                                        float _10237 = _10233.y;
                                        bool _10238 = _10235 >= _10237;
                                        bool _10246;
                                        if (_10238)
                                        {
                                            _10246 = _10235 >= _10233.z;
                                        }
                                        else
                                        {
                                            _10246 = _10238;
                                        }
                                        float _16648;
                                        float _16653;
                                        float _16658;
                                        int _16663;
                                        if (_10246)
                                        {
                                            bool _10252 = _10061.x > 0.0;
                                            float _16649;
                                            if (_10252)
                                            {
                                                _16649 = -_10061.z;
                                            }
                                            else
                                            {
                                                _16649 = _10061.z;
                                            }
                                            _16663 = _10252 ? 0 : 1;
                                            _16658 = _10235;
                                            _16653 = -_10061.y;
                                            _16648 = _16649;
                                        }
                                        else
                                        {
                                            bool _10272 = _10237 >= _10235;
                                            bool _10280;
                                            if (_10272)
                                            {
                                                _10280 = _10237 >= _10233.z;
                                            }
                                            else
                                            {
                                                _10280 = _10272;
                                            }
                                            float _16650;
                                            float _16655;
                                            float _16660;
                                            int _16665;
                                            if (_10280)
                                            {
                                                bool _10286 = _10061.y > 0.0;
                                                float _16656;
                                                if (_10286)
                                                {
                                                    _16656 = _10061.z;
                                                }
                                                else
                                                {
                                                    _16656 = -_10061.z;
                                                }
                                                _16665 = _10286 ? 2 : 3;
                                                _16660 = _10237;
                                                _16655 = _16656;
                                                _16650 = _10061.x;
                                            }
                                            else
                                            {
                                                bool _10304 = _10061.z > 0.0;
                                                float _16652;
                                                if (_10304)
                                                {
                                                    _16652 = _10061.x;
                                                }
                                                else
                                                {
                                                    _16652 = -_10061.x;
                                                }
                                                _16665 = _10304 ? 4 : 5;
                                                _16660 = _10233.z;
                                                _16655 = -_10061.y;
                                                _16650 = _16652;
                                            }
                                            _16663 = _16665;
                                            _16658 = _16660;
                                            _16653 = _16655;
                                            _16648 = _16650;
                                        }
                                        float2 _10329 = (float2(_16648, _16653) / float2(2.0 * _16658)) + float2(0.5);
                                        _10329.y = 1.0 - _10329.y;
                                        float3 _10085 = float3(fast::clamp(_9924 + (_10329 * float2(0.03125)), _9989, _9995), _9974);
                                        float _16668;
                                        do
                                        {
                                            if (_16663 == 0)
                                            {
                                                _16668 = _2170.sample_compare(_2170Smplr, _10085.xy, _9974);
                                                break;
                                            }
                                            else
                                            {
                                                if (_16663 == 1)
                                                {
                                                    _16668 = _2181.sample_compare(_2181Smplr, _10085.xy, _9974);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_16663 == 2)
                                                    {
                                                        _16668 = _2192.sample_compare(_2192Smplr, _10085.xy, _9974);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_16663 == 3)
                                                        {
                                                            _16668 = _2203.sample_compare(_2203Smplr, _10085.xy, _9974);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            if (_16663 == 4)
                                                            {
                                                                _16668 = _2214.sample_compare(_2214Smplr, _10085.xy, _9974);
                                                                break;
                                                            }
                                                            else
                                                            {
                                                                _16668 = _2221.sample_compare(_2221Smplr, _10085.xy, _9974);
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
                                        _10089 = _16647 + _16668;
                                    }
                                    _16685 = _16647 / float(_10015);
                                    break;
                                } while(false);
                                if (_16685 <= 0.0)
                                {
                                    _16780 = _16161;
                                    _16779 = _16158;
                                    break;
                                }
                                float3 _10404 = fast::normalize(_9754 + _3514);
                                float _10409 = fast::max(0.0, dot(_10404, _3514));
                                float _10446 = 1.0 - fast::clamp(_10409, 0.0, 1.0);
                                float _10449 = _10446 * _10446;
                                _16780 = _16161 + ((_9854 * _16627) * _16685);
                                _16779 = _16158 + (((_9854 * _16685) * (_15728.xyz + (fast::max(float3(0.0), float3(fast::clamp(50.0 * fast::max(_9237, fast::max(_9239, _9241)), 0.0, 1.0)) - _15728.xyz) * ((_10449 * _10449) * _10446)))) * (((((_16142.w + 2.0) * 0.125) * powr(fast::max(0.0, dot(_10404, _16143)), _16142.w)) / fast::max(_10409 * _10409, 0.0199999995529651641845703125)) * fast::max(0.0, _9769)));
                                break;
                            } while(false);
                        }
                        _16160 = _16161;
                        _16157 = _16158;
                    }
                    else
                    {
                        _16160 = float3(0.0);
                        _16157 = float3(0.0);
                    }
                    float3 _16156;
                    float3 _16159;
                    _16159 = _16160;
                    _16156 = _16157;
                    spvUnsafeArray<uint4, 4> _9405;
                    float3 _17527;
                    float3 _17528;
                    for (int _16147 = 0; _16147 < _2914._m0; _16159 = _17528, _16156 = _17527, _16147++)
                    {
                        _9405[0] = _2921._m0[0u];
                        _9405[1] = _2921._m0[1u];
                        _9405[2] = _2921._m0[2u];
                        _9405[3] = _2921._m0[3u];
                        if ((_9405[_16147 >> 7][(_16147 >> 5) & 3] & (1u << uint(_16147 & 31))) != 0u)
                        {
                            float3 _16599;
                            float3 _16600;
                            do
                            {
                                float3 _10515 = _2914._m1[_16147]._m0.xyz - _3509._m0;
                                float _10524 = fast::clamp(1.0 - (length(_10515) / _2914._m1[_16147]._m0.w), 0.0, 1.0);
                                if (_10524 <= 0.0)
                                {
                                    _16600 = _16159;
                                    _16599 = _16156;
                                    break;
                                }
                                float3 _10538 = fast::normalize(_335._m2 * float4(_10515, 0.0)).xyz;
                                float _10553 = dot(_10538, _16143);
                                float _16447;
                                if ((((_1038._m7 & 112) != int(0u)) || ((_1038._m7 & 8) != int(0u))) || (_1038._m13 != 0))
                                {
                                    _16447 = abs(_10553);
                                }
                                else
                                {
                                    _16447 = fast::max(0.0, _10553);
                                }
                                if ((_10524 * _16447) <= 0.0)
                                {
                                    _16600 = _16159;
                                    _16599 = _16156;
                                    break;
                                }
                                float3 _10625 = (_2914._m1[_16147]._m1.xyz * _2914._m1[_16147]._m1.w) * _335._m13;
                                float3 _10638 = powr(fast::max(mix(float3(dot(_10625, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _10625, float3(_335._m14)) * _10524, float3(0.0)), float3(2.2000000476837158203125));
                                float _16505;
                                do
                                {
                                    if (_2914._m1[_16147]._m2.x < 0.0)
                                    {
                                        _16505 = 1.0;
                                        break;
                                    }
                                    float2 _10701 = float2(int2(_2170.get_width(), _2170.get_height()));
                                    float2 _10708 = _2914._m1[_16147]._m2 / _10701;
                                    float3 _10718 = _3509._m0 - _2914._m1[_16147]._m0.xyz;
                                    float _10730 = ((_2914._m1[_16147]._m0.w * 3.0) * (length(_10718) / _2914._m1[_16147]._m0.w)) * 0.004999999888241291046142578125;
                                    float3 _10752 = (_3509._m0 + ((_3509._m1 * _10730) * (1.0 - fast::max(dot(_3509._m1, fast::normalize(-_10718)), 0.0)))) - _2914._m1[_16147]._m0.xyz;
                                    float _10758 = length(_10752) / _2914._m1[_16147]._m0.w;
                                    float3 _10889 = abs(_10752);
                                    float _10891 = _10889.x;
                                    float _10893 = _10889.y;
                                    bool _10894 = _10891 >= _10893;
                                    bool _10902;
                                    if (_10894)
                                    {
                                        _10902 = _10891 >= _10889.z;
                                    }
                                    else
                                    {
                                        _10902 = _10894;
                                    }
                                    int _16450;
                                    if (_10902)
                                    {
                                        _16450 = (_10752.x > 0.0) ? 0 : 1;
                                    }
                                    else
                                    {
                                        bool _10928 = _10893 >= _10891;
                                        bool _10936;
                                        if (_10928)
                                        {
                                            _10936 = _10893 >= _10889.z;
                                        }
                                        else
                                        {
                                            _10936 = _10928;
                                        }
                                        int _16452;
                                        if (_10936)
                                        {
                                            _16452 = (_10752.y > 0.0) ? 2 : 3;
                                        }
                                        else
                                        {
                                            _16452 = (_10752.z > 0.0) ? 4 : 5;
                                        }
                                        _16450 = _16452;
                                    }
                                    float3 _16455;
                                    float3 _16460;
                                    if (_16450 == 0)
                                    {
                                        _16460 = float3(0.0, -1.0, 0.0);
                                        _16455 = float3(0.0, 0.0, -1.0);
                                    }
                                    else
                                    {
                                        float3 _16456;
                                        float3 _16461;
                                        if (_16450 == 1)
                                        {
                                            _16461 = float3(0.0, -1.0, 0.0);
                                            _16456 = float3(0.0, 0.0, 1.0);
                                        }
                                        else
                                        {
                                            float3 _16457;
                                            float3 _16462;
                                            if (_16450 == 2)
                                            {
                                                _16462 = float3(0.0, 0.0, 1.0);
                                                _16457 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                bool _11000 = _16450 == 3;
                                                float3 _16458;
                                                if (_11000)
                                                {
                                                    _16458 = float3(1.0, 0.0, 0.0);
                                                }
                                                else
                                                {
                                                    _16458 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_16450 == 4));
                                                }
                                                _16462 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_11000));
                                                _16457 = _16458;
                                            }
                                            _16461 = _16462;
                                            _16456 = _16457;
                                        }
                                        _16460 = _16461;
                                        _16455 = _16456;
                                    }
                                    float2 _10770 = float2(0.5) / _10701;
                                    float2 _10773 = _10708 + _10770;
                                    float2 _10779 = (_10708 + float2(0.03125)) - _10770;
                                    float _10786 = _10524 * fast::clamp(1.0 - (_3519 * 0.00048828125), 0.0, 1.0);
                                    int _16465;
                                    if (_10786 > 0.300000011920928955078125)
                                    {
                                        _16465 = 1;
                                    }
                                    else
                                    {
                                        _16465 = (_10786 > 0.100000001490116119384765625) ? 2 : 4;
                                    }
                                    int _10799 = max(1, (_335._m18 / _16465));
                                    float _16467;
                                    _16467 = 0.0;
                                    float _10873;
                                    for (int _16466 = 0; _16466 < _10799; _16467 = _10873, _16466++)
                                    {
                                        float3 _10845 = _10752 + (((_16455 * ((_9125 * _2437[_16466].x) - (_9123 * _2437[_16466].y))) - (_16460 * ((_9123 * _2437[_16466].x) + (_9125 * _2437[_16466].y)))) * _10730);
                                        float3 _11017 = abs(_10845);
                                        float _11019 = _11017.x;
                                        float _11021 = _11017.y;
                                        bool _11022 = _11019 >= _11021;
                                        bool _11030;
                                        if (_11022)
                                        {
                                            _11030 = _11019 >= _11017.z;
                                        }
                                        else
                                        {
                                            _11030 = _11022;
                                        }
                                        float _16468;
                                        float _16473;
                                        float _16478;
                                        int _16483;
                                        if (_11030)
                                        {
                                            bool _11036 = _10845.x > 0.0;
                                            float _16469;
                                            if (_11036)
                                            {
                                                _16469 = -_10845.z;
                                            }
                                            else
                                            {
                                                _16469 = _10845.z;
                                            }
                                            _16483 = _11036 ? 0 : 1;
                                            _16478 = _11019;
                                            _16473 = -_10845.y;
                                            _16468 = _16469;
                                        }
                                        else
                                        {
                                            bool _11056 = _11021 >= _11019;
                                            bool _11064;
                                            if (_11056)
                                            {
                                                _11064 = _11021 >= _11017.z;
                                            }
                                            else
                                            {
                                                _11064 = _11056;
                                            }
                                            float _16470;
                                            float _16475;
                                            float _16480;
                                            int _16485;
                                            if (_11064)
                                            {
                                                bool _11070 = _10845.y > 0.0;
                                                float _16476;
                                                if (_11070)
                                                {
                                                    _16476 = _10845.z;
                                                }
                                                else
                                                {
                                                    _16476 = -_10845.z;
                                                }
                                                _16485 = _11070 ? 2 : 3;
                                                _16480 = _11021;
                                                _16475 = _16476;
                                                _16470 = _10845.x;
                                            }
                                            else
                                            {
                                                bool _11088 = _10845.z > 0.0;
                                                float _16472;
                                                if (_11088)
                                                {
                                                    _16472 = _10845.x;
                                                }
                                                else
                                                {
                                                    _16472 = -_10845.x;
                                                }
                                                _16485 = _11088 ? 4 : 5;
                                                _16480 = _11017.z;
                                                _16475 = -_10845.y;
                                                _16470 = _16472;
                                            }
                                            _16483 = _16485;
                                            _16478 = _16480;
                                            _16473 = _16475;
                                            _16468 = _16470;
                                        }
                                        float2 _11113 = (float2(_16468, _16473) / float2(2.0 * _16478)) + float2(0.5);
                                        _11113.y = 1.0 - _11113.y;
                                        float3 _10869 = float3(fast::clamp(_10708 + (_11113 * float2(0.03125)), _10773, _10779), _10758);
                                        float _16488;
                                        do
                                        {
                                            if (_16483 == 0)
                                            {
                                                _16488 = _2170.sample_compare(_2170Smplr, _10869.xy, _10758);
                                                break;
                                            }
                                            else
                                            {
                                                if (_16483 == 1)
                                                {
                                                    _16488 = _2181.sample_compare(_2181Smplr, _10869.xy, _10758);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_16483 == 2)
                                                    {
                                                        _16488 = _2192.sample_compare(_2192Smplr, _10869.xy, _10758);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_16483 == 3)
                                                        {
                                                            _16488 = _2203.sample_compare(_2203Smplr, _10869.xy, _10758);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            if (_16483 == 4)
                                                            {
                                                                _16488 = _2214.sample_compare(_2214Smplr, _10869.xy, _10758);
                                                                break;
                                                            }
                                                            else
                                                            {
                                                                _16488 = _2221.sample_compare(_2221Smplr, _10869.xy, _10758);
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
                                        _10873 = _16467 + _16488;
                                    }
                                    _16505 = _16467 / float(_10799);
                                    break;
                                } while(false);
                                if (_16505 <= 0.0)
                                {
                                    _16600 = _16159;
                                    _16599 = _16156;
                                    break;
                                }
                                float3 _11188 = fast::normalize(_10538 + _3514);
                                float _11193 = fast::max(0.0, dot(_11188, _3514));
                                float _11230 = 1.0 - fast::clamp(_11193, 0.0, 1.0);
                                float _11233 = _11230 * _11230;
                                _16600 = _16159 + ((_10638 * _16447) * _16505);
                                _16599 = _16156 + (((_10638 * _16505) * (_15728.xyz + (fast::max(float3(0.0), float3(fast::clamp(50.0 * fast::max(_9237, fast::max(_9239, _9241)), 0.0, 1.0)) - _15728.xyz) * ((_11233 * _11233) * _11230)))) * (((((_16142.w + 2.0) * 0.125) * powr(fast::max(0.0, dot(_11188, _16143)), _16142.w)) / fast::max(_11193 * _11193, 0.0199999995529651641845703125)) * fast::max(0.0, _10553)));
                                break;
                            } while(false);
                            _17528 = _16600;
                            _17527 = _16599;
                        }
                        else
                        {
                            _17528 = _16159;
                            _17527 = _16156;
                        }
                    }
                    float3 _16210;
                    do
                    {
                        float4 _11349 = _1431.sample(_1431Smplr, _3509._m7);
                        float3 _11357 = ((_11349.xyz * 2.0) - float3(1.0)) * _335._m15;
                        float _11275 = length(_11357);
                        if (_11275 == 0.0)
                        {
                            _16210 = _16159;
                            break;
                        }
                        float _11301 = _11275 * ((dot(_3509._m3, fast::normalize(float3x3(_335._m2[0].xyz, _335._m2[1].xyz, _335._m2[2].xyz) * _11357)) < (-0.25)) ? 0.25 : 1.0);
                        if (_11301 == 0.0)
                        {
                            _16210 = _16159;
                            break;
                        }
                        float3 _11317 = (_3509._m0 * 0.0500000007450580596923828125) + float3(float(_335._m11) * 0.0005000000237487256526947021484375);
                        float3 _11372 = floor(_11317);
                        float3 _11375 = _11317 - _11372;
                        float3 _11383 = (_11375 * _11375) * (float3(3.0) - (_11375 * 2.0));
                        float3 _11457 = fract(_11372 * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11466 = _11457 + float3(dot(_11457, _11457.yxz + float3(19.1900005340576171875)));
                        float _11468 = _11466.x;
                        float _11470 = _11466.y;
                        float _11473 = _11466.z;
                        float3 _11500 = fract((_11372 + float3(1.0, 0.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11509 = _11500 + float3(dot(_11500, _11500.yxz + float3(19.1900005340576171875)));
                        float _11511 = _11509.x;
                        float _11513 = _11509.y;
                        float _11516 = _11509.z;
                        float _11397 = _11383.x;
                        float3 _11543 = fract((_11372 + float3(0.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11552 = _11543 + float3(dot(_11543, _11543.yxz + float3(19.1900005340576171875)));
                        float _11554 = _11552.x;
                        float _11556 = _11552.y;
                        float _11559 = _11552.z;
                        float3 _11586 = fract((_11372 + float3(1.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11595 = _11586 + float3(dot(_11586, _11586.yxz + float3(19.1900005340576171875)));
                        float _11597 = _11595.x;
                        float _11599 = _11595.y;
                        float _11602 = _11595.z;
                        float _11415 = _11383.z;
                        float3 _11629 = fract((_11372 + float3(0.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11638 = _11629 + float3(dot(_11629, _11629.yxz + float3(19.1900005340576171875)));
                        float _11640 = _11638.x;
                        float _11642 = _11638.y;
                        float _11645 = _11638.z;
                        float3 _11672 = fract((_11372 + float3(1.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11681 = _11672 + float3(dot(_11672, _11672.yxz + float3(19.1900005340576171875)));
                        float _11683 = _11681.x;
                        float _11685 = _11681.y;
                        float _11688 = _11681.z;
                        float3 _11715 = fract((_11372 + float3(0.0, 1.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11724 = _11715 + float3(dot(_11715, _11715.yxz + float3(19.1900005340576171875)));
                        float _11726 = _11724.x;
                        float _11728 = _11724.y;
                        float _11731 = _11724.z;
                        float3 _11758 = fract((_11372 + float3(1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11767 = _11758 + float3(dot(_11758, _11758.yxz + float3(19.1900005340576171875)));
                        float _11769 = _11767.x;
                        float _11771 = _11767.y;
                        float _11774 = _11767.z;
                        float _11452 = mix(mix(mix(dot(_11375, float3(-1.0) + (fract(float3((_11468 + _11470) * _11473, (_11468 + _11473) * _11470, (_11470 + _11473) * _11468)) * 2.0)), dot(_11375 - float3(1.0, 0.0, 0.0), float3(-1.0) + (fract(float3((_11511 + _11513) * _11516, (_11511 + _11516) * _11513, (_11513 + _11516) * _11511)) * 2.0)), _11397), mix(dot(_11375 - float3(0.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_11554 + _11556) * _11559, (_11554 + _11559) * _11556, (_11556 + _11559) * _11554)) * 2.0)), dot(_11375 - float3(1.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_11597 + _11599) * _11602, (_11597 + _11602) * _11599, (_11599 + _11602) * _11597)) * 2.0)), _11397), _11415), mix(mix(dot(_11375 - float3(0.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_11640 + _11642) * _11645, (_11640 + _11645) * _11642, (_11642 + _11645) * _11640)) * 2.0)), dot(_11375 - float3(1.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_11683 + _11685) * _11688, (_11683 + _11688) * _11685, (_11685 + _11688) * _11683)) * 2.0)), _11397), mix(dot(_11375 - float3(0.0, 1.0, 1.0), float3(-1.0) + (fract(float3((_11726 + _11728) * _11731, (_11726 + _11731) * _11728, (_11728 + _11731) * _11726)) * 2.0)), dot(_11375 - float3(1.0), float3(-1.0) + (fract(float3((_11769 + _11771) * _11774, (_11769 + _11774) * _11771, (_11771 + _11774) * _11769)) * 2.0)), _11397), _11415), _11383.y);
                        _16210 = _16159 + fast::max(float3(0.0), ((_9561 + _16159) * _11301) * fast::clamp(powr(1.019999980926513671875 - abs(_11452), 5.0), 0.0, 1.0));
                        break;
                    } while(false);
                    bool _11819 = (_1038._m7 & 112) != int(0u);
                    bool _11823 = (_1038._m7 & 8) != int(0u);
                    bool _11826 = _1038._m13 != 0;
                    float3 _16212;
                    float3 _16213;
                    _16213 = _16210;
                    _16212 = _16156;
                    float3 _17541;
                    float3 _17542;
                    float _17687;
                    float _16360;
                    for (int _16211 = 0; _16211 < _335._m27; _16360 = _17687, _16213 = _17542, _16212 = _17541, _16211++)
                    {
                        float3 _11846 = fast::normalize(_335._m2 * float4(_335._m29[_16211]._m0.xyz, 0.0)).xyz;
                        float _11850 = dot(_11846, _16143);
                        float _16328;
                        if ((_11819 || _11823) || _11826)
                        {
                            _16328 = abs(_11850);
                        }
                        else
                        {
                            _16328 = fast::max(0.0, _11850);
                        }
                        if (_16328 <= 0.0)
                        {
                            _17687 = _16360;
                            _17542 = _16213;
                            _17541 = _16212;
                            continue;
                        }
                        float _16376;
                        if (_335._m29[_16211]._m5 > 0.0)
                        {
                            float _11965 = mix(1.0, _1625.sample(_1625Smplr, (((_3509._m0.xy + (_335._m41.xy * (_335._m41.z - _3509._m0.z))) - _335._m40.xy) * _335._m40.zw), level(0.0)).x, _335._m29[_16211]._m5 * fast::clamp(1.0 - ((_3509._m0.z - _335._m41.z) * _335._m41.w), 0.0, 1.0));
                            if (_11965 <= 0.0)
                            {
                                _17687 = _16360;
                                _17542 = _16213;
                                _17541 = _16212;
                                continue;
                            }
                            _16376 = _11965;
                        }
                        else
                        {
                            _16376 = 1.0;
                        }
                        float _16355;
                        do
                        {
                            if (_335._m29[_16211]._m3 == 0)
                            {
                                _16355 = 1.0;
                                break;
                            }
                            float2 _12017 = float2(1.0) / float2(int3(_1740.get_width(), _1740.get_height(), _1740.get_array_size()).xy);
                            bool _16347;
                            float _16356;
                            int _16331 = 0;
                            for (;;)
                            {
                                if (_16331 < _335._m29[_16211]._m3)
                                {
                                    int _12100 = _16331 / 4;
                                    int _12102 = spvSMod(_16331, 4);
                                    float4 _12118 = _335._m29[_16211]._m7[_16331] * float4(_3509._m0 + (_9507 * _335._m29[_16211]._m2[_12100][_12102]), 1.0);
                                    float _12121 = _12118.x * 0.5;
                                    float _12122 = _12121 + 0.5;
                                    float _12125 = _12118.y * 0.5;
                                    float _12126 = 0.5 - _12125;
                                    float _12128 = _12118.z;
                                    float3 _12129 = float3(_12122, _12126, _12128);
                                    float _12145 = _12017.x * 2.0;
                                    float _12146 = fast::min(fast::min(_12122, _12126), fast::min(0.5 - _12121, _12125 + 0.5)) - _12145;
                                    if ((isunordered(_12146, 0.0) || _12146 < 0.0))
                                    {
                                        _16331++;
                                        continue;
                                    }
                                    float _12194 = float(_335._m29[_16211]._m4 + _16331);
                                    int _16332;
                                    float _16333;
                                    _16333 = 0.0;
                                    _16332 = -1;
                                    float _16354;
                                    for (; _16332 <= 1; _16333 = _16354, _16332++)
                                    {
                                        _16354 = _16333;
                                        for (int _16352 = -1; _16352 <= 1; )
                                        {
                                            float4 _12221 = float4(_12129.xy + (float2(float(_16332), float(_16352)) * _12017), _12194, _12128);
                                            _16354 += _1740.sample_compare(_1740Smplr, _12221.xy, uint(rint(_12221.z)), _12128);
                                            _16352++;
                                            continue;
                                        }
                                    }
                                    float _12235 = _16333 * 0.111111111938953399658203125;
                                    int _12166 = _16331 + 1;
                                    bool _12172 = _335._m29[_16211]._m6 > 0.0;
                                    float _16334;
                                    if ((_12166 == _335._m29[_16211]._m3) && _12172)
                                    {
                                        _16334 = mix(1.0, _12235, fast::clamp(_12146 / _335._m29[_16211]._m6, 0.0, 1.0));
                                    }
                                    else
                                    {
                                        _16334 = _12235;
                                    }
                                    float _12042 = _12146 * 10.0;
                                    bool _12044 = _12042 < 1.0;
                                    bool _12051;
                                    if (_12044)
                                    {
                                        _12051 = _12166 < _335._m29[_16211]._m3;
                                    }
                                    else
                                    {
                                        _12051 = _12044;
                                    }
                                    float _16344;
                                    if (_12051)
                                    {
                                        float4 _12260 = _335._m29[_16211]._m7[_12166] * float4(_3509._m0 + (_9507 * _335._m29[_16211]._m2[_12166 / 4][spvSMod(_12166, 4)]), 1.0);
                                        float _12263 = _12260.x * 0.5;
                                        float _12264 = _12263 + 0.5;
                                        float _12267 = _12260.y * 0.5;
                                        float _12268 = 0.5 - _12267;
                                        float _12270 = _12260.z;
                                        float3 _12271 = float3(_12264, _12268, _12270);
                                        float _12288 = fast::min(fast::min(_12264, _12268), fast::min(0.5 - _12263, _12267 + 0.5)) - _12145;
                                        float _16345;
                                        if (_12288 >= 0.0)
                                        {
                                            float _12336 = float(_335._m29[_16211]._m4 + _12166);
                                            int _16339;
                                            float _16340;
                                            _16340 = 0.0;
                                            _16339 = -1;
                                            float _16351;
                                            for (; _16339 <= 1; _16340 = _16351, _16339++)
                                            {
                                                _16351 = _16340;
                                                for (int _16349 = -1; _16349 <= 1; )
                                                {
                                                    float4 _12363 = float4(_12271.xy + (float2(float(_16339), float(_16349)) * _12017), _12336, _12270);
                                                    _16351 += _1740.sample_compare(_1740Smplr, _12363.xy, uint(rint(_12363.z)), _12270);
                                                    _16349++;
                                                    continue;
                                                }
                                            }
                                            float _12377 = _16340 * 0.111111111938953399658203125;
                                            float _16341;
                                            if (((_16331 + 2) == _335._m29[_16211]._m3) && _12172)
                                            {
                                                _16341 = mix(1.0, _12377, fast::clamp(_12288 / _335._m29[_16211]._m6, 0.0, 1.0));
                                            }
                                            else
                                            {
                                                _16341 = _12377;
                                            }
                                            _16345 = mix(_16341, _16334, _12042);
                                        }
                                        else
                                        {
                                            float _16346;
                                            if (_12172)
                                            {
                                                _16346 = mix(1.0, _16334, _12042);
                                            }
                                            else
                                            {
                                                _16346 = _16334;
                                            }
                                            _16345 = _16346;
                                        }
                                        _16344 = _16345;
                                    }
                                    else
                                    {
                                        _16344 = _16334;
                                    }
                                    _16356 = _16344;
                                    _16347 = true;
                                    break;
                                }
                                else
                                {
                                    _16356 = _16360;
                                    _16347 = false;
                                    break;
                                }
                            }
                            if (_16347)
                            {
                                _16355 = _16356;
                                break;
                            }
                            _16355 = 1.0;
                            break;
                        } while(false);
                        float _11892 = _16376 * _16355;
                        if (_11892 <= 0.0)
                        {
                            _17687 = _16355;
                            _17542 = _16213;
                            _17541 = _16212;
                            continue;
                        }
                        float3 _12397 = (_335._m29[_16211]._m1.xyz * _335._m29[_16211]._m1.w) * _335._m13;
                        float3 _12410 = powr(fast::max(mix(float3(dot(_12397, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _12397, float3(_335._m14)), float3(0.0)), float3(2.2000000476837158203125));
                        float3 _12429 = fast::normalize(_11846 + _3514);
                        float _12434 = fast::max(0.0, dot(_12429, _3514));
                        float _12471 = 1.0 - fast::clamp(_12434, 0.0, 1.0);
                        float _12474 = _12471 * _12471;
                        _17687 = _16355;
                        _17542 = _16213 + ((_12410 * _16328) * _11892);
                        _17541 = _16212 + (((_12410 * _11892) * (_15728.xyz + (fast::max(float3(0.0), float3(fast::clamp(50.0 * fast::max(_9237, fast::max(_9239, _9241)), 0.0, 1.0)) - _15728.xyz) * ((_12474 * _12474) * _12471)))) * (((((_16142.w + 2.0) * 0.125) * powr(fast::max(0.0, dot(_12429, _16143)), _16142.w)) / fast::max(_12434 * _12434, 0.0199999995529651641845703125)) * fast::max(0.0, _11850)));
                    }
                    _16220 = _16212;
                    _16215 = _16213;
                    _16214 = _9561;
                }
                else
                {
                    _16220 = float3(0.0);
                    _16215 = float3(0.0);
                    _16214 = float3(0.0);
                }
                float3 _16229;
                float3 _16230;
                float3 _16231;
                if (_9111 > 0.0)
                {
                    float3 _9149 = float3(_9111);
                    bool _12522;
                    if (_3529)
                    {
                        _12522 = (_1038._m7 & 120) == 0;
                    }
                    else
                    {
                        _12522 = _3529;
                    }
                    float3 _12525 = fast::normalize(_3509._m1);
                    float3 _16217;
                    _16217 = float3(0.0);
                    float3 _17543;
                    for (int _16216 = 0; _16216 < _335._m27; _16217 = _17543, _16216++)
                    {
                        float _12538 = dot(_335._m29[_16216]._m0.xyz, _12525);
                        float _16306;
                        if (_12522)
                        {
                            _16306 = fast::max(0.0, _12538);
                        }
                        else
                        {
                            _16306 = abs(_12538);
                        }
                        if (_16306 <= 0.0)
                        {
                            _17543 = _16217;
                            continue;
                        }
                        float _16308;
                        if (_335._m29[_16216]._m5 > 0.0)
                        {
                            _16308 = mix(1.0, _1625.sample(_1625Smplr, (((_3509._m0.xy + (_335._m41.xy * (_335._m41.z - _3509._m0.z))) - _335._m40.xy) * _335._m40.zw), level(0.0)).x, _335._m29[_16216]._m5 * fast::clamp(1.0 - ((_3509._m0.z - _335._m41.z) * _335._m41.w), 0.0, 1.0));
                        }
                        else
                        {
                            _16308 = 1.0;
                        }
                        float _16321;
                        if (_16308 > 0.0)
                        {
                            float _16311;
                            do
                            {
                                int _12654 = _335._m29[_16216]._m3 - 1;
                                if (_12654 < 0)
                                {
                                    _16311 = 1.0;
                                    break;
                                }
                                float4 _12735 = _335._m29[_16216]._m7[_12654] * float4(_3509._m0 + (_12525 * _335._m29[_16216]._m2[_12654 / 4][spvSMod(_12654, 4)]), 1.0);
                                float _12738 = _12735.x * 0.5;
                                float _12739 = _12738 + 0.5;
                                float _12742 = _12735.y * 0.5;
                                float _12743 = 0.5 - _12742;
                                float _12745 = _12735.z;
                                float _12763 = fast::min(fast::min(_12739, _12743), fast::min(0.5 - _12738, _12742 + 0.5)) - ((float2(1.0) / float2(int3(_1740.get_width(), _1740.get_height(), _1740.get_array_size()).xy)).x * 2.0);
                                if ((isunordered(_12763, 0.0) || _12763 < 0.0))
                                {
                                    _16311 = 1.0;
                                    break;
                                }
                                float4 _12690 = float4(_12739, _12743, float(_335._m29[_16216]._m4 + _12654), _12745);
                                float _12692 = _1740.sample_compare(_1740Smplr, _12690.xy, uint(rint(_12690.z)), _12745);
                                float _16310;
                                if (_335._m29[_16216]._m6 > 0.0)
                                {
                                    _16310 = mix(1.0, _12692, fast::clamp(_12763 / _335._m29[_16216]._m6, 0.0, 1.0));
                                }
                                else
                                {
                                    _16310 = _12692;
                                }
                                _16311 = _16310;
                                break;
                            } while(false);
                            _16321 = _16308 * _16311;
                        }
                        else
                        {
                            _16321 = _16308;
                        }
                        float3 _12785 = (_335._m29[_16216]._m1.xyz * _335._m29[_16216]._m1.w) * _335._m13;
                        _17543 = _16217 + ((powr(fast::max(mix(float3(dot(_12785, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _12785, float3(_335._m14)), float3(0.0)), float3(2.2000000476837158203125)) * _16306) * _16321);
                    }
                    _16231 = mix(_16214, _3509._m9, _9149);
                    _16230 = mix(_16215, _3509._m10 + _16217, _9149);
                    _16229 = _16220 * (1.0 - _9111);
                }
                else
                {
                    _16231 = _16214;
                    _16230 = _16215;
                    _16229 = _16220;
                }
                float4 _3820 = out.m_3503;
                float3 _12819 = powr(fast::max((powr(fast::max(_3820.xyz, float3(0.0)), float3(2.2000000476837158203125)) * mix(float3(1.0), (_16231 * (1.0 - (in.m_3448 * _335._m16))) + _16230, float3(_1038._m18))) + (_16229 * _1038._m18), float3(0.0)), float3(0.4545454680919647216796875));
                out.m_3503.x = _12819.x;
                out.m_3503.y = _12819.y;
                out.m_3503.z = _12819.z;
            }
            if ((_1038._m13 & 262144) == 262144)
            {
                float4 _3846 = out.m_3503;
                float3 _3848 = _3846.xyz + (_16022.xyz * _1038._m19);
                out.m_3503.x = _3848.x;
                out.m_3503.y = _3848.y;
                out.m_3503.z = _3848.z;
            }
            float4 _3856 = out.m_3503;
            float4 _16304;
            do
            {
                float _12952 = _335._m6.w * _335._m34;
                float3 _13026 = transpose(float3x3(_335._m2[0].xyz, _335._m2[1].xyz, _335._m2[2].xyz)) * _335._m2[3].xyz;
                float3 _13027 = -_13026;
                float _12979 = _13027.z;
                float _12983 = fast::min(_12979, _3509._m0.z);
                float _12987 = fast::max(_12979, _3509._m0.z);
                float _12990 = _12987 - _12983;
                float _16281;
                if (_12990 > 1.0)
                {
                    _16281 = ((fast::min(_12987, _335._m35) - fast::min(_12983, _335._m35)) + (_335._m37 * (exp((-fast::max(fast::max(_12983, _335._m35) - _335._m35, 0.0)) / _335._m37) - exp((-fast::max(fast::max(_12987, _335._m35) - _335._m35, 0.0)) / _335._m37)))) / _12990;
                }
                else
                {
                    _16281 = exp((-fast::max((0.5 * (_12983 + _12987)) - _335._m35, 0.0)) / _335._m37);
                }
                float _12966 = _12952 * smoothstep(_335._m7.x, fast::max(_335._m7.y, _335._m7.x + 1.0), _3519 * mix(_16281, 1.0, _335._m36));
                float _16286;
                do
                {
                    if (_335._m6.w <= 0.0)
                    {
                        _16286 = 0.0;
                        break;
                    }
                    float _16282;
                    do
                    {
                        if (_335._m28.y <= 0.0)
                        {
                            _16282 = 0.0;
                            break;
                        }
                        _16282 = smoothstep(_335._m28.x, fast::max(_335._m28.y, _335._m28.x + 1.0), distance(_13027, _3509._m0));
                        break;
                    } while(false);
                    float _16285;
                    do
                    {
                        if (_335._m7.w <= 0.0)
                        {
                            _16285 = 0.0;
                            break;
                        }
                        float _16284;
                        _16284 = 0.0;
                        for (int _16283 = 0; _16283 < 16; )
                        {
                            float2 _13194 = mix(_13027.xy, _3509._m0.xy, float2((float(_16283) + 0.5) * 0.0625));
                            float2 _13205 = fast::min(_13194 - _335._m8.xy, _335._m8.zw - _13194);
                            _16284 += (1.0 - smoothstep(0.0, _335._m7.w, fast::min(_13205.x, _13205.y)));
                            _16283++;
                            continue;
                        }
                        _16285 = 1.0 - exp(-(((_16284 * 0.375) * distance(_13027.xy, _3509._m0.xy)) / _335._m7.w));
                        break;
                    } while(false);
                    _16286 = _335._m6.w * fast::max(_16282, _16285);
                    break;
                } while(false);
                float _16293;
                if ((_1038._m13 & 16777216) == 16777216)
                {
                    _16293 = 1.0 - smoothstep(_1038._m23, _1038._m24, _3519);
                }
                else
                {
                    _16293 = 1.0;
                }
                if ((_1038._m13 & 67108864) == 67108864)
                {
                    float3 _12861 = mix(_3856.xyz, _335._m6.xyz, float3(_12966));
                    float4 _15973;
                    _15973.x = _12861.x;
                    _15973.y = _12861.y;
                    _15973.z = _12861.z;
                    float3 _13245 = fast::normalize(_3509._m0 + _13026);
                    float4 _13279 = _908.sample(_908Smplr, float3(-_13245.x, _13245.yz));
                    float _13302 = fast::max(dot(_13245, _335._m31.xyz), 0.0);
                    float _13306 = 1.0 - abs(_13245.z);
                    float _16299;
                    do
                    {
                        if (_335._m7.z <= 0.0)
                        {
                            _16299 = 0.0;
                            break;
                        }
                        float3 _13361 = fast::normalize(_13245);
                        float _13363 = _13361.z;
                        float _16298;
                        if (_13363 > 0.0)
                        {
                            _16298 = fast::clamp((fast::max(_335._m35 - _12979, 0.0) + (_335._m37 * exp((-fast::max(fast::max(_12979, _335._m35) - _335._m35, 0.0)) / _335._m37))) / (_13363 * _335._m7.y), 0.0, 1.0);
                        }
                        else
                        {
                            _16298 = 1.0;
                        }
                        _16299 = (_12952 * (1.0 - smoothstep(0.0, _335._m7.z, _13363))) * mix(_16298, 1.0, _335._m36);
                        break;
                    } while(false);
                    _16304 = float4(mix(_15973.xyz, mix((_13279.xyz * _335._m30.xyz) + (_335._m33.xyz * ((((((_13302 * _13302) * _13302) * _13302) * _13306) * _13306) + (0.5 * powr(_13302, 64.0)))), _335._m6.xyz, float3(fast::max(_16299, _335._m6.w * _335._m30.w))), float3(_16286)), _3856.w * _16293);
                    break;
                }
                float4 _16305;
                if (_1038._m25 < 0.0)
                {
                    if (_16293 < 0.5)
                    {
                        discard_fragment();
                    }
                    float3 _12902 = mix(_3856.xyz, _335._m6.xyz, float3(_12966));
                    float4 _15995 = _3856;
                    _15995.x = _12902.x;
                    _15995.y = _12902.y;
                    _15995.z = _12902.z;
                    float3 _13446 = fast::normalize(_3509._m0 + _13026);
                    float4 _13480 = _908.sample(_908Smplr, float3(-_13446.x, _13446.yz));
                    float _13503 = fast::max(dot(_13446, _335._m31.xyz), 0.0);
                    float _13507 = 1.0 - abs(_13446.z);
                    float _16295;
                    do
                    {
                        if (_335._m7.z <= 0.0)
                        {
                            _16295 = 0.0;
                            break;
                        }
                        float3 _13562 = fast::normalize(_13446);
                        float _13564 = _13562.z;
                        float _16294;
                        if (_13564 > 0.0)
                        {
                            _16294 = fast::clamp((fast::max(_335._m35 - _12979, 0.0) + (_335._m37 * exp((-fast::max(fast::max(_12979, _335._m35) - _335._m35, 0.0)) / _335._m37))) / (_13564 * _335._m7.y), 0.0, 1.0);
                        }
                        else
                        {
                            _16294 = 1.0;
                        }
                        _16295 = (_12952 * (1.0 - smoothstep(0.0, _335._m7.z, _13564))) * mix(_16294, 1.0, _335._m36);
                        break;
                    } while(false);
                    float3 _12915 = mix(_15995.xyz, mix((_13480.xyz * _335._m30.xyz) + (_335._m33.xyz * ((((((_13503 * _13503) * _13503) * _13503) * _13507) * _13507) + (0.5 * powr(_13503, 64.0)))), _335._m6.xyz, float3(fast::max(_16295, _335._m6.w * _335._m30.w))), float3(_16286));
                    float4 _16008 = _15995;
                    _16008.x = _12915.x;
                    _16008.y = _12915.y;
                    _16008.z = _12915.z;
                    _16305 = _16008;
                }
                else
                {
                    _16305 = mix(float4(_1038._m25, _1038._m25, _1038._m25, _1038._m26), _3856, float4(((1.0 - _12966) * (1.0 - _16286)) * _16293));
                }
                _16304 = _16305;
                break;
            } while(false);
            out.m_3503 = _16304;
        }
        if (_335._m26 == 1)
        {
            float3 _17026;
            do
            {
                int3 _13691 = clamp(int3(floor(((_3509._m0 - _335._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_335._m5._m3.xyz) - int3(1));
                int _13718 = (((((_13691.z * int(_335._m5._m3.y)) + _13691.y) * int(_335._m5._m3.x)) + _13691.x) * 2) + 1;
                if (_1357._m0[_13718] < 3)
                {
                    _17026 = float3(0.0, 0.20000000298023223876953125, 1.0);
                    break;
                }
                else
                {
                    if (_1357._m0[_13718] < 6)
                    {
                        _17026 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                        break;
                    }
                    else
                    {
                        if (_1357._m0[_13718] < 9)
                        {
                            _17026 = float3(1.0, 0.60000002384185791015625, 0.0);
                            break;
                        }
                    }
                }
                _17026 = float3(1.0, 0.100000001490116119384765625, 0.0);
                break;
            } while(false);
            out.m_3503.x = _17026.x;
            out.m_3503.y = _17026.y;
            out.m_3503.z = _17026.z;
        }
        break;
    } while(false);
    return out;
}


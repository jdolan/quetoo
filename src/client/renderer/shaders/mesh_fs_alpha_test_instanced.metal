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

constant float _16034 = {};
constant float3 _16043 = {};
constant float4 _16068 = {};
constant float4 _17955 = {};

constant spvUnsafeArray<float2, 16> _2437 = spvUnsafeArray<float2, 16>({ float2(0.2770744860172271728515625, 0.69514548778533935546875), float2(-0.59327852725982666015625, -0.1203283965587615966796875), float2(0.449474990367889404296875, 0.246909797191619873046875), float2(-0.1460638940334320068359375, -0.5679666996002197265625), float2(0.64004981517791748046875, -0.407194793224334716796875), float2(-0.3631913959980010986328125, 0.79357779026031494140625), float2(0.124885700643062591552734375, -0.897523820400238037109375), float2(-0.7720317840576171875, 0.443845808506011962890625), float2(0.88518059253692626953125, 0.1653372943401336669921875), float2(-0.52380120754241943359375, -0.726029574871063232421875), float2(0.3642682135105133056640625, 0.596805393695831298828125), float2(-0.833170115947723388671875, -0.33283460140228271484375), float2(0.552725970745086669921875, -0.698580920696258544921875), float2(-0.24071229994297027587890625, 0.3153156936168670654296875), float2(0.72694051265716552734375, -0.14306400716304779052734375), float2(-0.64446747303009033203125, 0.64446747303009033203125) });

struct main0_out
{
    float4 m_3500 [[color(0)]];
    float m_3459 [[color(1)]];
};

struct main0_in
{
    float3 m_3506_m0 [[user(locn0)]];
    float3 m_3506_m1 [[user(locn1)]];
    float3 m_3506_m2 [[user(locn2)]];
    float3 m_3506_m3 [[user(locn3)]];
    float3 m_3506_m4 [[user(locn4)]];
    float3 m_3506_m5 [[user(locn5)]];
    float2 m_3506_m6 [[user(locn6)]];
    float3 m_3506_m7 [[user(locn7)]];
    float4 m_3506_m8 [[user(locn8)]];
    float3 m_3506_m9 [[user(locn9)]];
    float3 m_3506_m10 [[user(locn10)]];
    float m_3506_m11 [[user(locn11)]];
    float m_3464 [[user(locn12), flat]];
    float m_3448 [[user(locn13)]];
};

fragment main0_out main0(main0_in in [[stage_in]], constant _333& _335 [[buffer(0)]], constant _2919& _2921 [[buffer(1)]], constant _1036& _1038 [[buffer(2)]], const device _2882& _2884 [[buffer(3)]], const device _2912& _2914 [[buffer(4)]], const device _1355& _1357 [[buffer(5)]], const device _1372& _1374 [[buffer(6)]], texture2d_array<float> _1013 [[texture(0)]], depth2d<float> _2170 [[texture(1)]], depth2d<float> _2181 [[texture(2)]], depth2d<float> _2192 [[texture(3)]], depth2d<float> _2203 [[texture(4)]], depth2d<float> _2214 [[texture(5)]], depth2d<float> _2221 [[texture(6)]], texture3d<float> _1431 [[texture(7)]], texture3d<float> _1446 [[texture(8)]], texturecube<float> _908 [[texture(9)]], texture2d<float> _1144 [[texture(10)]], texture2d<float> _1148 [[texture(11)]], depth2d_array<float> _1740 [[texture(12)]], texture2d<float> _1625 [[texture(13)]], sampler _1013Smplr [[sampler(0)]], sampler _2170Smplr [[sampler(1)]], sampler _2181Smplr [[sampler(2)]], sampler _2192Smplr [[sampler(3)]], sampler _2203Smplr [[sampler(4)]], sampler _2214Smplr [[sampler(5)]], sampler _2221Smplr [[sampler(6)]], sampler _1431Smplr [[sampler(7)]], sampler _1446Smplr [[sampler(8)]], sampler _908Smplr [[sampler(9)]], sampler _1144Smplr [[sampler(10)]], sampler _1148Smplr [[sampler(11)]], sampler _1740Smplr [[sampler(12)]], sampler _1625Smplr [[sampler(13)]], float4 gl_FragCoord [[position]])
{
    main0_out out = {};
    _259 _3506 = {};
    _3506._m0 = in.m_3506_m0;
    _3506._m1 = in.m_3506_m1;
    _3506._m2 = in.m_3506_m2;
    _3506._m3 = in.m_3506_m3;
    _3506._m4 = in.m_3506_m4;
    _3506._m5 = in.m_3506_m5;
    _3506._m6 = in.m_3506_m6;
    _3506._m7 = in.m_3506_m7;
    _3506._m8 = in.m_3506_m8;
    _3506._m9 = in.m_3506_m9;
    _3506._m10 = in.m_3506_m10;
    _3506._m11 = in.m_3506_m11;
    do
    {
        out.m_3459 = gl_FragCoord.z;
        bool _3466 = in.m_3464 > 0.0;
        bool _3475;
        if (_3466)
        {
            _3475 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy, float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) < in.m_3464;
        }
        else
        {
            _3475 = _3466;
        }
        if (_3475)
        {
            discard_fragment();
        }
        bool _3480 = in.m_3464 < 0.0;
        bool _3490;
        if (_3480)
        {
            _3490 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy, float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) >= (1.0 + in.m_3464);
        }
        else
        {
            _3490 = _3480;
        }
        if (_3490)
        {
            discard_fragment();
        }
        if (_335._m25 != 0)
        {
            out.m_3500 = float4(1.0);
            break;
        }
        float3 _3511 = fast::normalize(-_3506._m2);
        float _3516 = length(_3506._m2);
        bool _3526 = _1038._m13 == 0;
        if (_3526)
        {
            float3 _3982 = float3(_3506._m6, 0.0);
            float4 _3983 = _1013.sample(_1013Smplr, _3982.xy, uint(rint(_3982.z)));
            if ((_1038._m7 & 1024) == 1024)
            {
                if (_3983.w < _1038._m8)
                {
                    discard_fragment();
                }
            }
            float4 _16804;
            do
            {
                if (int3(_1013.get_width(), _1013.get_height(), _1013.get_array_size()).z < 4)
                {
                    _16804 = float4(0.0);
                    break;
                }
                float3 _4000 = float3(_3506._m6, 3.0);
                _16804 = _1013.sample(_1013Smplr, _4000.xy, uint(rint(_4000.z)));
                break;
            } while(false);
            float3 _3561 = _3983.xyz * (1.0 - _16804.w);
            _3983.x = _3561.x;
            _3983.y = _3561.y;
            _3983.z = _3561.z;
            float3 _3581 = _3983.xyz + ((_1038._m32[0] * _16804.x).xyz * _16804.w);
            float4 _15411 = _3983;
            _15411.x = _3581.x;
            _15411.y = _3581.y;
            _15411.z = _3581.z;
            float3 _3600 = _15411.xyz + ((_1038._m32[1] * _16804.y).xyz * _16804.w);
            float4 _15419 = _15411;
            _15419.x = _3600.x;
            _15419.y = _3600.y;
            _15419.z = _3600.z;
            float3 _3619 = _15419.xyz + ((_1038._m32[2] * _16804.z).xyz * _16804.w);
            float4 _15427 = _15419;
            _15427.x = _3619.x;
            _15427.y = _3619.y;
            _15427.z = _3619.z;
            float4 _16809;
            if (_335._m26 == 2)
            {
                float3 _16807;
                do
                {
                    int3 _4063 = clamp(int3(floor(((_3506._m0 - _335._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_335._m5._m3.xyz) - int3(1));
                    int _4090 = (((((_4063.z * int(_335._m5._m3.y)) + _4063.y) * int(_335._m5._m3.x)) + _4063.x) * 2) + 1;
                    if (_1357._m0[_4090] < 3)
                    {
                        _16807 = float3(0.0, 0.20000000298023223876953125, 1.0);
                        break;
                    }
                    else
                    {
                        if (_1357._m0[_4090] < 6)
                        {
                            _16807 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                            break;
                        }
                        else
                        {
                            if (_1357._m0[_4090] < 9)
                            {
                                _16807 = float3(1.0, 0.60000002384185791015625, 0.0);
                                break;
                            }
                        }
                    }
                    _16807 = float3(1.0, 0.100000001490116119384765625, 0.0);
                    break;
                } while(false);
                float3 _4012 = _16807 * (0.5 + dot(_15427.xyz, float3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625)));
                float4 _15436 = _15427;
                _15436.x = _4012.x;
                _15436.y = _4012.y;
                _15436.z = _4012.z;
                _16809 = _15436;
            }
            else
            {
                _16809 = _15427;
            }
            out.m_3500 = _16809 * _3506._m8;
            float _4127 = fast::clamp((_3516 - _335._m17) * 0.0078125, 0.0, 1.0);
            float3 _16941;
            float3 _16942;
            float3 _16947;
            float4 _16962;
            float3 _16966;
            if (_4127 < 1.0)
            {
                float4 _16869;
                float3 _16870;
                if ((_1038._m13 & 131072) == 131072)
                {
                    float _4204 = powr(1.0 + _1038._m10, 4.0);
                    _16870 = fast::normalize(_3506._m3);
                    _16869 = float4(_16809.xyz * powr(8.0 / (_4204 + 2.0), 0.4545454680919647216796875), _4204);
                }
                else
                {
                    float3 _4266 = float3(_3506._m6, 1.0);
                    float3 _4277 = float3(_1038._m9, _1038._m9, 1.0);
                    float3 _4300 = float3(_3506._m6, 2.0);
                    float4 _4301 = _1013.sample(_1013Smplr, _4300.xy, uint(rint(_4300.z)));
                    float2 _4322;
                    _4322.x = _1013.calculate_clamped_lod(_1013Smplr, _3506._m6);
                    _4322.y = _1013.calculate_unclamped_lod(_1013Smplr, _3506._m6);
                    float _4344 = powr(1.0 + (_1038._m10 * _4301.w), 4.0);
                    _16870 = fast::normalize(float3x3(_3506._m4, _3506._m5, _3506._m3) * (((_1013.sample(_1013Smplr, _4266.xy, uint(rint(_4266.z))).xyz * 2.0) - float3(1.0)) * _4277));
                    _16869 = float4(_4301.xyz, _4344 * fast::min(1.0 / (1.0 + (_4344 * ((1.0 / fast::clamp(length(((_1013.sample(_1013Smplr, _4266.xy, uint(rint(_4266.z)), level(0.0)).xyz * 2.0) - float3(1.0)) * _4277), 0.0, 1.0)) - 1.0))), 1.0 / (1.0 + (_4344 * ((1.0 / fast::clamp(length(((_1013.sample(_1013Smplr, _4266.xy, uint(rint(_4266.z)), level(fast::max(1.0, _4322.x))).xyz * 2.0) - float3(1.0)) * _4277), 0.0, 1.0)) - 1.0)))));
                }
                float3 _4400 = powr(fast::max(_16869.xyz, float3(0.0)), float3(2.2000000476837158203125));
                float _4253 = _4400.x;
                float4 _15443 = _16869;
                _15443.x = _4253;
                float _4255 = _4400.y;
                _15443.y = _4255;
                float _4257 = _4400.z;
                _15443.z = _4257;
                float _4408 = fract(sin(dot(_3506._m0, float3(12.98980045318603515625, 78.233001708984375, 45.16400146484375))) * 43758.546875) * 6.28318500518798828125;
                float _4139 = sin(_4408);
                float _4141 = cos(_4408);
                float3 _4523 = fast::normalize(_3506._m1);
                float _4544 = 0.5 * _4523.z;
                float4 _4582 = _1446.sample(_1446Smplr, _3506._m7);
                float4 _4589 = _1446.sample(_1446Smplr, _3506._m7);
                float _4554 = fast::max(0.25, _4582.y) * (1.0 - (_4589.x * _335._m16));
                float3 _16872;
                _16872 = float3(0.0);
                for (int _16871 = 0; _16871 < _335._m27; )
                {
                    float3 _4642 = (_335._m29[_16871]._m1.xyz * _335._m29[_16871]._m1.w) * _335._m13;
                    _16872 += (powr(fast::max(mix(float3(dot(_4642, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _4642, float3(_335._m14)), float3(0.0)), float3(2.2000000476837158203125)) * fast::max(_335._m29[_16871]._m0.z, 0.0));
                    _16871++;
                    continue;
                }
                float3 _4577 = (powr(fast::max((powr(float3(2.0) + _908.sample(_908Smplr, _4523, level(6.0)).xyz, float3(2.0)) * float3(_335._m12)) * _4554, float3(0.0)), float3(2.2000000476837158203125)) * mix(0.5, 1.0, 0.5 + _4544)) + (((_16872 * float3(0.1500000059604644775390625, 0.1599999964237213134765625, 0.0900000035762786865234375)) * powr(fast::max(float3(_4554), float3(0.0)), float3(2.2000000476837158203125))) * (0.5 - _4544));
                float3 _16884;
                float3 _16887;
                if (_335._m23 == 0)
                {
                    int3 _4683 = clamp(int3(floor(((_3506._m0 - _335._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_335._m5._m3.xyz) - int3(1));
                    int _4704 = ((((_4683.z * int(_335._m5._m3.y)) + _4683.y) * int(_335._m5._m3.x)) + _4683.x) * 2;
                    int _4710 = _4704 + 1;
                    float3 _16885;
                    float3 _16888;
                    _16888 = float3(0.0);
                    _16885 = float3(0.0);
                    float3 _17495;
                    float3 _17496;
                    for (int _16873 = 0; _16873 < _1357._m0[_4710]; _16888 = _17496, _16885 = _17495, _16873++)
                    {
                        int _4453 = _1357._m0[_4704] + _16873;
                        do
                        {
                            float3 _4747 = _2884._m1[_1374._m0[_4453]]._m0.xyz - _3506._m0;
                            float _4756 = fast::clamp(1.0 - (length(_4747) / _2884._m1[_1374._m0[_4453]]._m0.w), 0.0, 1.0);
                            if (_4756 <= 0.0)
                            {
                                _17496 = _16888;
                                _17495 = _16885;
                                break;
                            }
                            float3 _4770 = fast::normalize(_335._m2 * float4(_4747, 0.0)).xyz;
                            float _4785 = dot(_4770, _16870);
                            float _17343;
                            if ((((_1038._m7 & 112) != int(0u)) || ((_1038._m7 & 8) != int(0u))) || (_1038._m13 != 0))
                            {
                                _17343 = abs(_4785);
                            }
                            else
                            {
                                _17343 = fast::max(0.0, _4785);
                            }
                            if ((_4756 * _17343) <= 0.0)
                            {
                                _17496 = _16888;
                                _17495 = _16885;
                                break;
                            }
                            float3 _4857 = (_2884._m1[_1374._m0[_4453]]._m1.xyz * _2884._m1[_1374._m0[_4453]]._m1.w) * _335._m13;
                            float3 _4870 = powr(fast::max(mix(float3(dot(_4857, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _4857, float3(_335._m14)) * _4756, float3(0.0)), float3(2.2000000476837158203125));
                            float _17401;
                            do
                            {
                                if (_2884._m1[_1374._m0[_4453]]._m2.x < 0.0)
                                {
                                    _17401 = 1.0;
                                    break;
                                }
                                float2 _4933 = float2(int2(_2170.get_width(), _2170.get_height()));
                                float2 _4940 = _2884._m1[_1374._m0[_4453]]._m2 / _4933;
                                float3 _4950 = _3506._m0 - _2884._m1[_1374._m0[_4453]]._m0.xyz;
                                float _4962 = ((_2884._m1[_1374._m0[_4453]]._m0.w * 3.0) * (length(_4950) / _2884._m1[_1374._m0[_4453]]._m0.w)) * 0.004999999888241291046142578125;
                                float3 _4984 = (_3506._m0 + ((_3506._m1 * _4962) * (1.0 - fast::max(dot(_3506._m1, fast::normalize(-_4950)), 0.0)))) - _2884._m1[_1374._m0[_4453]]._m0.xyz;
                                float _4990 = length(_4984) / _2884._m1[_1374._m0[_4453]]._m0.w;
                                float3 _5121 = abs(_4984);
                                float _5123 = _5121.x;
                                float _5125 = _5121.y;
                                bool _5126 = _5123 >= _5125;
                                bool _5134;
                                if (_5126)
                                {
                                    _5134 = _5123 >= _5121.z;
                                }
                                else
                                {
                                    _5134 = _5126;
                                }
                                int _17346;
                                if (_5134)
                                {
                                    _17346 = (_4984.x > 0.0) ? 0 : 1;
                                }
                                else
                                {
                                    bool _5160 = _5125 >= _5123;
                                    bool _5168;
                                    if (_5160)
                                    {
                                        _5168 = _5125 >= _5121.z;
                                    }
                                    else
                                    {
                                        _5168 = _5160;
                                    }
                                    int _17348;
                                    if (_5168)
                                    {
                                        _17348 = (_4984.y > 0.0) ? 2 : 3;
                                    }
                                    else
                                    {
                                        _17348 = (_4984.z > 0.0) ? 4 : 5;
                                    }
                                    _17346 = _17348;
                                }
                                float3 _17351;
                                float3 _17356;
                                if (_17346 == 0)
                                {
                                    _17356 = float3(0.0, -1.0, 0.0);
                                    _17351 = float3(0.0, 0.0, -1.0);
                                }
                                else
                                {
                                    float3 _17352;
                                    float3 _17357;
                                    if (_17346 == 1)
                                    {
                                        _17357 = float3(0.0, -1.0, 0.0);
                                        _17352 = float3(0.0, 0.0, 1.0);
                                    }
                                    else
                                    {
                                        float3 _17353;
                                        float3 _17358;
                                        if (_17346 == 2)
                                        {
                                            _17358 = float3(0.0, 0.0, 1.0);
                                            _17353 = float3(1.0, 0.0, 0.0);
                                        }
                                        else
                                        {
                                            bool _5232 = _17346 == 3;
                                            float3 _17354;
                                            if (_5232)
                                            {
                                                _17354 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                _17354 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_17346 == 4));
                                            }
                                            _17358 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_5232));
                                            _17353 = _17354;
                                        }
                                        _17357 = _17358;
                                        _17352 = _17353;
                                    }
                                    _17356 = _17357;
                                    _17351 = _17352;
                                }
                                float2 _5002 = float2(0.5) / _4933;
                                float2 _5005 = _4940 + _5002;
                                float2 _5011 = (_4940 + float2(0.03125)) - _5002;
                                float _5018 = _4756 * fast::clamp(1.0 - (_3516 * 0.00048828125), 0.0, 1.0);
                                int _17361;
                                if (_5018 > 0.300000011920928955078125)
                                {
                                    _17361 = 1;
                                }
                                else
                                {
                                    _17361 = (_5018 > 0.100000001490116119384765625) ? 2 : 4;
                                }
                                int _5031 = max(1, (_335._m18 / _17361));
                                float _17363;
                                _17363 = 0.0;
                                float _5105;
                                for (int _17362 = 0; _17362 < _5031; _17363 = _5105, _17362++)
                                {
                                    float3 _5077 = _4984 + (((_17351 * ((_4141 * _2437[_17362].x) - (_4139 * _2437[_17362].y))) - (_17356 * ((_4139 * _2437[_17362].x) + (_4141 * _2437[_17362].y)))) * _4962);
                                    float3 _5249 = abs(_5077);
                                    float _5251 = _5249.x;
                                    float _5253 = _5249.y;
                                    bool _5254 = _5251 >= _5253;
                                    bool _5262;
                                    if (_5254)
                                    {
                                        _5262 = _5251 >= _5249.z;
                                    }
                                    else
                                    {
                                        _5262 = _5254;
                                    }
                                    float _17364;
                                    float _17369;
                                    float _17374;
                                    int _17379;
                                    if (_5262)
                                    {
                                        bool _5268 = _5077.x > 0.0;
                                        float _17365;
                                        if (_5268)
                                        {
                                            _17365 = -_5077.z;
                                        }
                                        else
                                        {
                                            _17365 = _5077.z;
                                        }
                                        _17379 = _5268 ? 0 : 1;
                                        _17374 = _5251;
                                        _17369 = -_5077.y;
                                        _17364 = _17365;
                                    }
                                    else
                                    {
                                        bool _5288 = _5253 >= _5251;
                                        bool _5296;
                                        if (_5288)
                                        {
                                            _5296 = _5253 >= _5249.z;
                                        }
                                        else
                                        {
                                            _5296 = _5288;
                                        }
                                        float _17366;
                                        float _17371;
                                        float _17376;
                                        int _17381;
                                        if (_5296)
                                        {
                                            bool _5302 = _5077.y > 0.0;
                                            float _17372;
                                            if (_5302)
                                            {
                                                _17372 = _5077.z;
                                            }
                                            else
                                            {
                                                _17372 = -_5077.z;
                                            }
                                            _17381 = _5302 ? 2 : 3;
                                            _17376 = _5253;
                                            _17371 = _17372;
                                            _17366 = _5077.x;
                                        }
                                        else
                                        {
                                            bool _5320 = _5077.z > 0.0;
                                            float _17368;
                                            if (_5320)
                                            {
                                                _17368 = _5077.x;
                                            }
                                            else
                                            {
                                                _17368 = -_5077.x;
                                            }
                                            _17381 = _5320 ? 4 : 5;
                                            _17376 = _5249.z;
                                            _17371 = -_5077.y;
                                            _17366 = _17368;
                                        }
                                        _17379 = _17381;
                                        _17374 = _17376;
                                        _17369 = _17371;
                                        _17364 = _17366;
                                    }
                                    float2 _5345 = (float2(_17364, _17369) / float2(2.0 * _17374)) + float2(0.5);
                                    _5345.y = 1.0 - _5345.y;
                                    float3 _5101 = float3(fast::clamp(_4940 + (_5345 * float2(0.03125)), _5005, _5011), _4990);
                                    float _17384;
                                    do
                                    {
                                        if (_17379 == 0)
                                        {
                                            _17384 = _2170.sample_compare(_2170Smplr, _5101.xy, _4990);
                                            break;
                                        }
                                        else
                                        {
                                            if (_17379 == 1)
                                            {
                                                _17384 = _2181.sample_compare(_2181Smplr, _5101.xy, _4990);
                                                break;
                                            }
                                            else
                                            {
                                                if (_17379 == 2)
                                                {
                                                    _17384 = _2192.sample_compare(_2192Smplr, _5101.xy, _4990);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_17379 == 3)
                                                    {
                                                        _17384 = _2203.sample_compare(_2203Smplr, _5101.xy, _4990);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_17379 == 4)
                                                        {
                                                            _17384 = _2214.sample_compare(_2214Smplr, _5101.xy, _4990);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            _17384 = _2221.sample_compare(_2221Smplr, _5101.xy, _4990);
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
                                    _5105 = _17363 + _17384;
                                }
                                _17401 = _17363 / float(_5031);
                                break;
                            } while(false);
                            if (_17401 <= 0.0)
                            {
                                _17496 = _16888;
                                _17495 = _16885;
                                break;
                            }
                            float3 _5420 = fast::normalize(_4770 + _3511);
                            float _5425 = fast::max(0.0, dot(_5420, _3511));
                            float _5462 = 1.0 - fast::clamp(_5425, 0.0, 1.0);
                            float _5465 = _5462 * _5462;
                            _17496 = _16888 + ((_4870 * _17343) * _17401);
                            _17495 = _16885 + (((_4870 * _17401) * (_15443.xyz + (fast::max(float3(0.0), float3(fast::clamp(50.0 * fast::max(_4253, fast::max(_4255, _4257)), 0.0, 1.0)) - _15443.xyz) * ((_5465 * _5465) * _5462)))) * (((((_16869.w + 2.0) * 0.125) * powr(fast::max(0.0, dot(_5420, _16870)), _16869.w)) / fast::max(_5425 * _5425, 0.0199999995529651641845703125)) * fast::max(0.0, _4785)));
                            break;
                        } while(false);
                    }
                    _16887 = _16888;
                    _16884 = _16885;
                }
                else
                {
                    _16887 = float3(0.0);
                    _16884 = float3(0.0);
                }
                float3 _16883;
                float3 _16886;
                _16886 = _16887;
                _16883 = _16884;
                spvUnsafeArray<uint4, 4> _4421;
                float3 _17688;
                float3 _17689;
                for (int _16874 = 0; _16874 < _2914._m0; _16886 = _17689, _16883 = _17688, _16874++)
                {
                    _4421[0] = _2921._m0[0u];
                    _4421[1] = _2921._m0[1u];
                    _4421[2] = _2921._m0[2u];
                    _4421[3] = _2921._m0[3u];
                    if ((_4421[_16874 >> 7][(_16874 >> 5) & 3] & (1u << uint(_16874 & 31))) != 0u)
                    {
                        float3 _17315;
                        float3 _17316;
                        do
                        {
                            float3 _5531 = _2914._m1[_16874]._m0.xyz - _3506._m0;
                            float _5540 = fast::clamp(1.0 - (length(_5531) / _2914._m1[_16874]._m0.w), 0.0, 1.0);
                            if (_5540 <= 0.0)
                            {
                                _17316 = _16886;
                                _17315 = _16883;
                                break;
                            }
                            float3 _5554 = fast::normalize(_335._m2 * float4(_5531, 0.0)).xyz;
                            float _5569 = dot(_5554, _16870);
                            float _17163;
                            if ((((_1038._m7 & 112) != int(0u)) || ((_1038._m7 & 8) != int(0u))) || (_1038._m13 != 0))
                            {
                                _17163 = abs(_5569);
                            }
                            else
                            {
                                _17163 = fast::max(0.0, _5569);
                            }
                            if ((_5540 * _17163) <= 0.0)
                            {
                                _17316 = _16886;
                                _17315 = _16883;
                                break;
                            }
                            float3 _5641 = (_2914._m1[_16874]._m1.xyz * _2914._m1[_16874]._m1.w) * _335._m13;
                            float3 _5654 = powr(fast::max(mix(float3(dot(_5641, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _5641, float3(_335._m14)) * _5540, float3(0.0)), float3(2.2000000476837158203125));
                            float _17221;
                            do
                            {
                                if (_2914._m1[_16874]._m2.x < 0.0)
                                {
                                    _17221 = 1.0;
                                    break;
                                }
                                float2 _5717 = float2(int2(_2170.get_width(), _2170.get_height()));
                                float2 _5724 = _2914._m1[_16874]._m2 / _5717;
                                float3 _5734 = _3506._m0 - _2914._m1[_16874]._m0.xyz;
                                float _5746 = ((_2914._m1[_16874]._m0.w * 3.0) * (length(_5734) / _2914._m1[_16874]._m0.w)) * 0.004999999888241291046142578125;
                                float3 _5768 = (_3506._m0 + ((_3506._m1 * _5746) * (1.0 - fast::max(dot(_3506._m1, fast::normalize(-_5734)), 0.0)))) - _2914._m1[_16874]._m0.xyz;
                                float _5774 = length(_5768) / _2914._m1[_16874]._m0.w;
                                float3 _5905 = abs(_5768);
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
                                int _17166;
                                if (_5918)
                                {
                                    _17166 = (_5768.x > 0.0) ? 0 : 1;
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
                                    int _17168;
                                    if (_5952)
                                    {
                                        _17168 = (_5768.y > 0.0) ? 2 : 3;
                                    }
                                    else
                                    {
                                        _17168 = (_5768.z > 0.0) ? 4 : 5;
                                    }
                                    _17166 = _17168;
                                }
                                float3 _17171;
                                float3 _17176;
                                if (_17166 == 0)
                                {
                                    _17176 = float3(0.0, -1.0, 0.0);
                                    _17171 = float3(0.0, 0.0, -1.0);
                                }
                                else
                                {
                                    float3 _17172;
                                    float3 _17177;
                                    if (_17166 == 1)
                                    {
                                        _17177 = float3(0.0, -1.0, 0.0);
                                        _17172 = float3(0.0, 0.0, 1.0);
                                    }
                                    else
                                    {
                                        float3 _17173;
                                        float3 _17178;
                                        if (_17166 == 2)
                                        {
                                            _17178 = float3(0.0, 0.0, 1.0);
                                            _17173 = float3(1.0, 0.0, 0.0);
                                        }
                                        else
                                        {
                                            bool _6016 = _17166 == 3;
                                            float3 _17174;
                                            if (_6016)
                                            {
                                                _17174 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                _17174 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_17166 == 4));
                                            }
                                            _17178 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_6016));
                                            _17173 = _17174;
                                        }
                                        _17177 = _17178;
                                        _17172 = _17173;
                                    }
                                    _17176 = _17177;
                                    _17171 = _17172;
                                }
                                float2 _5786 = float2(0.5) / _5717;
                                float2 _5789 = _5724 + _5786;
                                float2 _5795 = (_5724 + float2(0.03125)) - _5786;
                                float _5802 = _5540 * fast::clamp(1.0 - (_3516 * 0.00048828125), 0.0, 1.0);
                                int _17181;
                                if (_5802 > 0.300000011920928955078125)
                                {
                                    _17181 = 1;
                                }
                                else
                                {
                                    _17181 = (_5802 > 0.100000001490116119384765625) ? 2 : 4;
                                }
                                int _5815 = max(1, (_335._m18 / _17181));
                                float _17183;
                                _17183 = 0.0;
                                float _5889;
                                for (int _17182 = 0; _17182 < _5815; _17183 = _5889, _17182++)
                                {
                                    float3 _5861 = _5768 + (((_17171 * ((_4141 * _2437[_17182].x) - (_4139 * _2437[_17182].y))) - (_17176 * ((_4139 * _2437[_17182].x) + (_4141 * _2437[_17182].y)))) * _5746);
                                    float3 _6033 = abs(_5861);
                                    float _6035 = _6033.x;
                                    float _6037 = _6033.y;
                                    bool _6038 = _6035 >= _6037;
                                    bool _6046;
                                    if (_6038)
                                    {
                                        _6046 = _6035 >= _6033.z;
                                    }
                                    else
                                    {
                                        _6046 = _6038;
                                    }
                                    float _17184;
                                    float _17189;
                                    float _17194;
                                    int _17199;
                                    if (_6046)
                                    {
                                        bool _6052 = _5861.x > 0.0;
                                        float _17185;
                                        if (_6052)
                                        {
                                            _17185 = -_5861.z;
                                        }
                                        else
                                        {
                                            _17185 = _5861.z;
                                        }
                                        _17199 = _6052 ? 0 : 1;
                                        _17194 = _6035;
                                        _17189 = -_5861.y;
                                        _17184 = _17185;
                                    }
                                    else
                                    {
                                        bool _6072 = _6037 >= _6035;
                                        bool _6080;
                                        if (_6072)
                                        {
                                            _6080 = _6037 >= _6033.z;
                                        }
                                        else
                                        {
                                            _6080 = _6072;
                                        }
                                        float _17186;
                                        float _17191;
                                        float _17196;
                                        int _17201;
                                        if (_6080)
                                        {
                                            bool _6086 = _5861.y > 0.0;
                                            float _17192;
                                            if (_6086)
                                            {
                                                _17192 = _5861.z;
                                            }
                                            else
                                            {
                                                _17192 = -_5861.z;
                                            }
                                            _17201 = _6086 ? 2 : 3;
                                            _17196 = _6037;
                                            _17191 = _17192;
                                            _17186 = _5861.x;
                                        }
                                        else
                                        {
                                            bool _6104 = _5861.z > 0.0;
                                            float _17188;
                                            if (_6104)
                                            {
                                                _17188 = _5861.x;
                                            }
                                            else
                                            {
                                                _17188 = -_5861.x;
                                            }
                                            _17201 = _6104 ? 4 : 5;
                                            _17196 = _6033.z;
                                            _17191 = -_5861.y;
                                            _17186 = _17188;
                                        }
                                        _17199 = _17201;
                                        _17194 = _17196;
                                        _17189 = _17191;
                                        _17184 = _17186;
                                    }
                                    float2 _6129 = (float2(_17184, _17189) / float2(2.0 * _17194)) + float2(0.5);
                                    _6129.y = 1.0 - _6129.y;
                                    float3 _5885 = float3(fast::clamp(_5724 + (_6129 * float2(0.03125)), _5789, _5795), _5774);
                                    float _17204;
                                    do
                                    {
                                        if (_17199 == 0)
                                        {
                                            _17204 = _2170.sample_compare(_2170Smplr, _5885.xy, _5774);
                                            break;
                                        }
                                        else
                                        {
                                            if (_17199 == 1)
                                            {
                                                _17204 = _2181.sample_compare(_2181Smplr, _5885.xy, _5774);
                                                break;
                                            }
                                            else
                                            {
                                                if (_17199 == 2)
                                                {
                                                    _17204 = _2192.sample_compare(_2192Smplr, _5885.xy, _5774);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_17199 == 3)
                                                    {
                                                        _17204 = _2203.sample_compare(_2203Smplr, _5885.xy, _5774);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_17199 == 4)
                                                        {
                                                            _17204 = _2214.sample_compare(_2214Smplr, _5885.xy, _5774);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            _17204 = _2221.sample_compare(_2221Smplr, _5885.xy, _5774);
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
                                    _5889 = _17183 + _17204;
                                }
                                _17221 = _17183 / float(_5815);
                                break;
                            } while(false);
                            if (_17221 <= 0.0)
                            {
                                _17316 = _16886;
                                _17315 = _16883;
                                break;
                            }
                            float3 _6204 = fast::normalize(_5554 + _3511);
                            float _6209 = fast::max(0.0, dot(_6204, _3511));
                            float _6246 = 1.0 - fast::clamp(_6209, 0.0, 1.0);
                            float _6249 = _6246 * _6246;
                            _17316 = _16886 + ((_5654 * _17163) * _17221);
                            _17315 = _16883 + (((_5654 * _17221) * (_15443.xyz + (fast::max(float3(0.0), float3(fast::clamp(50.0 * fast::max(_4253, fast::max(_4255, _4257)), 0.0, 1.0)) - _15443.xyz) * ((_6249 * _6249) * _6246)))) * (((((_16869.w + 2.0) * 0.125) * powr(fast::max(0.0, dot(_6204, _16870)), _16869.w)) / fast::max(_6209 * _6209, 0.0199999995529651641845703125)) * fast::max(0.0, _5569)));
                            break;
                        } while(false);
                        _17689 = _17316;
                        _17688 = _17315;
                    }
                    else
                    {
                        _17689 = _16886;
                        _17688 = _16883;
                    }
                }
                float3 _16937;
                do
                {
                    float4 _6365 = _1431.sample(_1431Smplr, _3506._m7);
                    float3 _6373 = ((_6365.xyz * 2.0) - float3(1.0)) * _335._m15;
                    float _6291 = length(_6373);
                    if (_6291 == 0.0)
                    {
                        _16937 = _16886;
                        break;
                    }
                    float _6317 = _6291 * ((dot(_3506._m3, fast::normalize(float3x3(_335._m2[0].xyz, _335._m2[1].xyz, _335._m2[2].xyz) * _6373)) < (-0.25)) ? 0.25 : 1.0);
                    if (_6317 == 0.0)
                    {
                        _16937 = _16886;
                        break;
                    }
                    float3 _6333 = (_3506._m0 * 0.0500000007450580596923828125) + float3(float(_335._m11) * 0.0005000000237487256526947021484375);
                    float3 _6388 = floor(_6333);
                    float3 _6391 = _6333 - _6388;
                    float3 _6399 = (_6391 * _6391) * (float3(3.0) - (_6391 * 2.0));
                    float3 _6473 = fract(_6388 * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6482 = _6473 + float3(dot(_6473, _6473.yxz + float3(19.1900005340576171875)));
                    float _6484 = _6482.x;
                    float _6486 = _6482.y;
                    float _6489 = _6482.z;
                    float3 _6516 = fract((_6388 + float3(1.0, 0.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6525 = _6516 + float3(dot(_6516, _6516.yxz + float3(19.1900005340576171875)));
                    float _6527 = _6525.x;
                    float _6529 = _6525.y;
                    float _6532 = _6525.z;
                    float _6413 = _6399.x;
                    float3 _6559 = fract((_6388 + float3(0.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6568 = _6559 + float3(dot(_6559, _6559.yxz + float3(19.1900005340576171875)));
                    float _6570 = _6568.x;
                    float _6572 = _6568.y;
                    float _6575 = _6568.z;
                    float3 _6602 = fract((_6388 + float3(1.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6611 = _6602 + float3(dot(_6602, _6602.yxz + float3(19.1900005340576171875)));
                    float _6613 = _6611.x;
                    float _6615 = _6611.y;
                    float _6618 = _6611.z;
                    float _6431 = _6399.z;
                    float3 _6645 = fract((_6388 + float3(0.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6654 = _6645 + float3(dot(_6645, _6645.yxz + float3(19.1900005340576171875)));
                    float _6656 = _6654.x;
                    float _6658 = _6654.y;
                    float _6661 = _6654.z;
                    float3 _6688 = fract((_6388 + float3(1.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6697 = _6688 + float3(dot(_6688, _6688.yxz + float3(19.1900005340576171875)));
                    float _6699 = _6697.x;
                    float _6701 = _6697.y;
                    float _6704 = _6697.z;
                    float3 _6731 = fract((_6388 + float3(0.0, 1.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6740 = _6731 + float3(dot(_6731, _6731.yxz + float3(19.1900005340576171875)));
                    float _6742 = _6740.x;
                    float _6744 = _6740.y;
                    float _6747 = _6740.z;
                    float3 _6774 = fract((_6388 + float3(1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6783 = _6774 + float3(dot(_6774, _6774.yxz + float3(19.1900005340576171875)));
                    float _6785 = _6783.x;
                    float _6787 = _6783.y;
                    float _6790 = _6783.z;
                    float _6468 = mix(mix(mix(dot(_6391, float3(-1.0) + (fract(float3((_6484 + _6486) * _6489, (_6484 + _6489) * _6486, (_6486 + _6489) * _6484)) * 2.0)), dot(_6391 - float3(1.0, 0.0, 0.0), float3(-1.0) + (fract(float3((_6527 + _6529) * _6532, (_6527 + _6532) * _6529, (_6529 + _6532) * _6527)) * 2.0)), _6413), mix(dot(_6391 - float3(0.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_6570 + _6572) * _6575, (_6570 + _6575) * _6572, (_6572 + _6575) * _6570)) * 2.0)), dot(_6391 - float3(1.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_6613 + _6615) * _6618, (_6613 + _6618) * _6615, (_6615 + _6618) * _6613)) * 2.0)), _6413), _6431), mix(mix(dot(_6391 - float3(0.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_6656 + _6658) * _6661, (_6656 + _6661) * _6658, (_6658 + _6661) * _6656)) * 2.0)), dot(_6391 - float3(1.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_6699 + _6701) * _6704, (_6699 + _6704) * _6701, (_6701 + _6704) * _6699)) * 2.0)), _6413), mix(dot(_6391 - float3(0.0, 1.0, 1.0), float3(-1.0) + (fract(float3((_6742 + _6744) * _6747, (_6742 + _6747) * _6744, (_6744 + _6747) * _6742)) * 2.0)), dot(_6391 - float3(1.0), float3(-1.0) + (fract(float3((_6785 + _6787) * _6790, (_6785 + _6790) * _6787, (_6787 + _6790) * _6785)) * 2.0)), _6413), _6431), _6399.y);
                    _16937 = _16886 + fast::max(float3(0.0), ((_4577 + _16886) * _6317) * fast::clamp(powr(1.019999980926513671875 - abs(_6468), 5.0), 0.0, 1.0));
                    break;
                } while(false);
                bool _6835 = (_1038._m7 & 112) != int(0u);
                bool _6839 = (_1038._m7 & 8) != int(0u);
                bool _6842 = _1038._m13 != 0;
                float3 _16939;
                float3 _16940;
                _16940 = _16937;
                _16939 = _16883;
                float3 _17702;
                float3 _17703;
                float _17848;
                float _17078;
                for (int _16938 = 0; _16938 < _335._m27; _17078 = _17848, _16940 = _17703, _16939 = _17702, _16938++)
                {
                    float3 _6862 = fast::normalize(_335._m2 * float4(_335._m29[_16938]._m0.xyz, 0.0)).xyz;
                    float _6866 = dot(_6862, _16870);
                    float _17046;
                    if ((_6835 || _6839) || _6842)
                    {
                        _17046 = abs(_6866);
                    }
                    else
                    {
                        _17046 = fast::max(0.0, _6866);
                    }
                    if (_17046 <= 0.0)
                    {
                        _17848 = _17078;
                        _17703 = _16940;
                        _17702 = _16939;
                        continue;
                    }
                    float _17092;
                    if (_335._m29[_16938]._m5 > 0.0)
                    {
                        float _6981 = mix(1.0, _1625.sample(_1625Smplr, (((_3506._m0.xy + (_335._m41.xy * (_335._m41.z - _3506._m0.z))) - _335._m40.xy) * _335._m40.zw), level(0.0)).x, _335._m29[_16938]._m5 * fast::clamp(1.0 - ((_3506._m0.z - _335._m41.z) * _335._m41.w), 0.0, 1.0));
                        if (_6981 <= 0.0)
                        {
                            _17848 = _17078;
                            _17703 = _16940;
                            _17702 = _16939;
                            continue;
                        }
                        _17092 = _6981;
                    }
                    else
                    {
                        _17092 = 1.0;
                    }
                    float _17073;
                    do
                    {
                        if (_335._m29[_16938]._m3 == 0)
                        {
                            _17073 = 1.0;
                            break;
                        }
                        float2 _7033 = float2(1.0) / float2(int3(_1740.get_width(), _1740.get_height(), _1740.get_array_size()).xy);
                        bool _17065;
                        float _17074;
                        int _17049 = 0;
                        for (;;)
                        {
                            if (_17049 < _335._m29[_16938]._m3)
                            {
                                int _7116 = _17049 / 4;
                                int _7118 = spvSMod(_17049, 4);
                                float4 _7134 = _335._m29[_16938]._m7[_17049] * float4(_3506._m0 + (_4523 * _335._m29[_16938]._m2[_7116][_7118]), 1.0);
                                float _7137 = _7134.x * 0.5;
                                float _7138 = _7137 + 0.5;
                                float _7141 = _7134.y * 0.5;
                                float _7142 = 0.5 - _7141;
                                float _7144 = _7134.z;
                                float3 _7145 = float3(_7138, _7142, _7144);
                                float _7161 = _7033.x * 2.0;
                                float _7162 = fast::min(fast::min(_7138, _7142), fast::min(0.5 - _7137, _7141 + 0.5)) - _7161;
                                if ((isunordered(_7162, 0.0) || _7162 < 0.0))
                                {
                                    _17049++;
                                    continue;
                                }
                                float _7210 = float(_335._m29[_16938]._m4 + _17049);
                                int _17050;
                                float _17051;
                                _17051 = 0.0;
                                _17050 = -1;
                                float _17072;
                                for (; _17050 <= 1; _17051 = _17072, _17050++)
                                {
                                    _17072 = _17051;
                                    for (int _17070 = -1; _17070 <= 1; )
                                    {
                                        float4 _7237 = float4(_7145.xy + (float2(float(_17050), float(_17070)) * _7033), _7210, _7144);
                                        _17072 += _1740.sample_compare(_1740Smplr, _7237.xy, uint(rint(_7237.z)), _7144);
                                        _17070++;
                                        continue;
                                    }
                                }
                                float _7251 = _17051 * 0.111111111938953399658203125;
                                int _7182 = _17049 + 1;
                                bool _7188 = _335._m29[_16938]._m6 > 0.0;
                                float _17052;
                                if ((_7182 == _335._m29[_16938]._m3) && _7188)
                                {
                                    _17052 = mix(1.0, _7251, fast::clamp(_7162 / _335._m29[_16938]._m6, 0.0, 1.0));
                                }
                                else
                                {
                                    _17052 = _7251;
                                }
                                float _7058 = _7162 * 10.0;
                                bool _7060 = _7058 < 1.0;
                                bool _7067;
                                if (_7060)
                                {
                                    _7067 = _7182 < _335._m29[_16938]._m3;
                                }
                                else
                                {
                                    _7067 = _7060;
                                }
                                float _17062;
                                if (_7067)
                                {
                                    float4 _7276 = _335._m29[_16938]._m7[_7182] * float4(_3506._m0 + (_4523 * _335._m29[_16938]._m2[_7182 / 4][spvSMod(_7182, 4)]), 1.0);
                                    float _7279 = _7276.x * 0.5;
                                    float _7280 = _7279 + 0.5;
                                    float _7283 = _7276.y * 0.5;
                                    float _7284 = 0.5 - _7283;
                                    float _7286 = _7276.z;
                                    float3 _7287 = float3(_7280, _7284, _7286);
                                    float _7304 = fast::min(fast::min(_7280, _7284), fast::min(0.5 - _7279, _7283 + 0.5)) - _7161;
                                    float _17063;
                                    if (_7304 >= 0.0)
                                    {
                                        float _7352 = float(_335._m29[_16938]._m4 + _7182);
                                        int _17057;
                                        float _17058;
                                        _17058 = 0.0;
                                        _17057 = -1;
                                        float _17069;
                                        for (; _17057 <= 1; _17058 = _17069, _17057++)
                                        {
                                            _17069 = _17058;
                                            for (int _17067 = -1; _17067 <= 1; )
                                            {
                                                float4 _7379 = float4(_7287.xy + (float2(float(_17057), float(_17067)) * _7033), _7352, _7286);
                                                _17069 += _1740.sample_compare(_1740Smplr, _7379.xy, uint(rint(_7379.z)), _7286);
                                                _17067++;
                                                continue;
                                            }
                                        }
                                        float _7393 = _17058 * 0.111111111938953399658203125;
                                        float _17059;
                                        if (((_17049 + 2) == _335._m29[_16938]._m3) && _7188)
                                        {
                                            _17059 = mix(1.0, _7393, fast::clamp(_7304 / _335._m29[_16938]._m6, 0.0, 1.0));
                                        }
                                        else
                                        {
                                            _17059 = _7393;
                                        }
                                        _17063 = mix(_17059, _17052, _7058);
                                    }
                                    else
                                    {
                                        float _17064;
                                        if (_7188)
                                        {
                                            _17064 = mix(1.0, _17052, _7058);
                                        }
                                        else
                                        {
                                            _17064 = _17052;
                                        }
                                        _17063 = _17064;
                                    }
                                    _17062 = _17063;
                                }
                                else
                                {
                                    _17062 = _17052;
                                }
                                _17074 = _17062;
                                _17065 = true;
                                break;
                            }
                            else
                            {
                                _17074 = _17078;
                                _17065 = false;
                                break;
                            }
                        }
                        if (_17065)
                        {
                            _17073 = _17074;
                            break;
                        }
                        _17073 = 1.0;
                        break;
                    } while(false);
                    float _6908 = _17092 * _17073;
                    if (_6908 <= 0.0)
                    {
                        _17848 = _17073;
                        _17703 = _16940;
                        _17702 = _16939;
                        continue;
                    }
                    float3 _7413 = (_335._m29[_16938]._m1.xyz * _335._m29[_16938]._m1.w) * _335._m13;
                    float3 _7426 = powr(fast::max(mix(float3(dot(_7413, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _7413, float3(_335._m14)), float3(0.0)), float3(2.2000000476837158203125));
                    float3 _7445 = fast::normalize(_6862 + _3511);
                    float _7450 = fast::max(0.0, dot(_7445, _3511));
                    float _7487 = 1.0 - fast::clamp(_7450, 0.0, 1.0);
                    float _7490 = _7487 * _7487;
                    _17848 = _17073;
                    _17703 = _16940 + ((_7426 * _17046) * _6908);
                    _17702 = _16939 + (((_7426 * _6908) * (_15443.xyz + (fast::max(float3(0.0), float3(fast::clamp(50.0 * fast::max(_4253, fast::max(_4255, _4257)), 0.0, 1.0)) - _15443.xyz) * ((_7490 * _7490) * _7487)))) * (((((_16869.w + 2.0) * 0.125) * powr(fast::max(0.0, dot(_7445, _16870)), _16869.w)) / fast::max(_7450 * _7450, 0.0199999995529651641845703125)) * fast::max(0.0, _6866)));
                }
                _16966 = _16870;
                _16962 = _15443;
                _16947 = _16939;
                _16942 = _16940;
                _16941 = _4577;
            }
            else
            {
                _16966 = _16043;
                _16962 = _16068;
                _16947 = float3(0.0);
                _16942 = float3(0.0);
                _16941 = float3(0.0);
            }
            float3 _16956;
            float3 _16957;
            float3 _16958;
            if (_4127 > 0.0)
            {
                float3 _4165 = float3(_4127);
                bool _7538;
                if (_3526)
                {
                    _7538 = (_1038._m7 & 120) == 0;
                }
                else
                {
                    _7538 = _3526;
                }
                float3 _7541 = fast::normalize(_3506._m1);
                float3 _16944;
                _16944 = float3(0.0);
                float3 _17704;
                for (int _16943 = 0; _16943 < _335._m27; _16944 = _17704, _16943++)
                {
                    float _7554 = dot(_335._m29[_16943]._m0.xyz, _7541);
                    float _17024;
                    if (_7538)
                    {
                        _17024 = fast::max(0.0, _7554);
                    }
                    else
                    {
                        _17024 = abs(_7554);
                    }
                    if (_17024 <= 0.0)
                    {
                        _17704 = _16944;
                        continue;
                    }
                    float _17026;
                    if (_335._m29[_16943]._m5 > 0.0)
                    {
                        _17026 = mix(1.0, _1625.sample(_1625Smplr, (((_3506._m0.xy + (_335._m41.xy * (_335._m41.z - _3506._m0.z))) - _335._m40.xy) * _335._m40.zw), level(0.0)).x, _335._m29[_16943]._m5 * fast::clamp(1.0 - ((_3506._m0.z - _335._m41.z) * _335._m41.w), 0.0, 1.0));
                    }
                    else
                    {
                        _17026 = 1.0;
                    }
                    float _17039;
                    if (_17026 > 0.0)
                    {
                        float _17029;
                        do
                        {
                            int _7670 = _335._m29[_16943]._m3 - 1;
                            if (_7670 < 0)
                            {
                                _17029 = 1.0;
                                break;
                            }
                            float4 _7751 = _335._m29[_16943]._m7[_7670] * float4(_3506._m0 + (_7541 * _335._m29[_16943]._m2[_7670 / 4][spvSMod(_7670, 4)]), 1.0);
                            float _7754 = _7751.x * 0.5;
                            float _7755 = _7754 + 0.5;
                            float _7758 = _7751.y * 0.5;
                            float _7759 = 0.5 - _7758;
                            float _7761 = _7751.z;
                            float _7779 = fast::min(fast::min(_7755, _7759), fast::min(0.5 - _7754, _7758 + 0.5)) - ((float2(1.0) / float2(int3(_1740.get_width(), _1740.get_height(), _1740.get_array_size()).xy)).x * 2.0);
                            if ((isunordered(_7779, 0.0) || _7779 < 0.0))
                            {
                                _17029 = 1.0;
                                break;
                            }
                            float4 _7706 = float4(_7755, _7759, float(_335._m29[_16943]._m4 + _7670), _7761);
                            float _7708 = _1740.sample_compare(_1740Smplr, _7706.xy, uint(rint(_7706.z)), _7761);
                            float _17028;
                            if (_335._m29[_16943]._m6 > 0.0)
                            {
                                _17028 = mix(1.0, _7708, fast::clamp(_7779 / _335._m29[_16943]._m6, 0.0, 1.0));
                            }
                            else
                            {
                                _17028 = _7708;
                            }
                            _17029 = _17028;
                            break;
                        } while(false);
                        _17039 = _17026 * _17029;
                    }
                    else
                    {
                        _17039 = _17026;
                    }
                    float3 _7801 = (_335._m29[_16943]._m1.xyz * _335._m29[_16943]._m1.w) * _335._m13;
                    _17704 = _16944 + ((powr(fast::max(mix(float3(dot(_7801, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _7801, float3(_335._m14)), float3(0.0)), float3(2.2000000476837158203125)) * _17024) * _17039);
                }
                _16958 = mix(_16941, _3506._m9, _4165);
                _16957 = mix(_16942, _3506._m10 + _16944, _4165);
                _16956 = _16947 * (1.0 - _4127);
            }
            else
            {
                _16958 = _16941;
                _16957 = _16942;
                _16956 = _16947;
            }
            float _4105 = 1.0 - (in.m_3448 * _335._m16);
            float4 _3662 = out.m_3500;
            float3 _7835 = powr(fast::max((powr(fast::max(_3662.xyz, float3(0.0)), float3(2.2000000476837158203125)) * ((_16958 * _4105) + _16957)) + _16956, float3(0.0)), float3(0.4545454680919647216796875));
            out.m_3500.x = _7835.x;
            out.m_3500.y = _7835.y;
            out.m_3500.z = _7835.z;
            if ((_1038._m7 & 65536) != int(0u))
            {
                float3 _17009;
                do
                {
                    float _7863 = 1.0 - _4127;
                    if (_7863 <= 0.0)
                    {
                        _17009 = out.m_3500.xyz;
                        break;
                    }
                    float3 _7874 = float3(_3506._m6, 2.0);
                    float4 _7875 = _1013.sample(_1013Smplr, _7874.xy, uint(rint(_7874.z)));
                    float3x3 _7887 = transpose(float3x3(_335._m2[0].xyz, _335._m2[1].xyz, _335._m2[2].xyz));
                    float3 _7894 = _7887 * reflect(-_3511, _16966);
                    float _7960 = _7894.z;
                    float _7986 = fast::max(dot(_7894, _335._m31.xyz), 0.0);
                    float _7990 = 1.0 - abs(_7960);
                    float _17006;
                    do
                    {
                        if (_335._m7.z <= 0.0)
                        {
                            _17006 = 0.0;
                            break;
                        }
                        float3 _8045 = fast::normalize(_7894);
                        float _8047 = _8045.z;
                        float _17005;
                        if (_8047 > 0.0)
                        {
                            float3 _8111 = -(_7887 * _335._m2[3].xyz);
                            float _8051 = _8111.z;
                            _17005 = fast::clamp((fast::max(_335._m35 - _8051, 0.0) + (_335._m37 * exp((-fast::max(fast::max(_8051, _335._m35) - _335._m35, 0.0)) / _335._m37))) / (_8047 * _335._m7.y), 0.0, 1.0);
                        }
                        else
                        {
                            _17005 = 1.0;
                        }
                        _17006 = ((_335._m6.w * _335._m34) * (1.0 - smoothstep(0.0, _335._m7.z, _8047))) * mix(_17005, 1.0, _335._m36);
                        break;
                    } while(false);
                    float3 _17008;
                    _17008 = float3(0.0);
                    for (int _17007 = 0; _17007 < _335._m27; )
                    {
                        float3 _8175 = (_335._m29[_17007]._m1.xyz * _335._m29[_17007]._m1.w) * _335._m13;
                        _17008 += (powr(fast::max(mix(float3(dot(_8175, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _8175, float3(_335._m14)), float3(0.0)), float3(2.2000000476837158203125)) * fast::max(_335._m29[_17007]._m0.z, 0.0));
                        _17007++;
                        continue;
                    }
                    float3 _7911 = mix(_17008 * float3(0.1500000059604644775390625, 0.1599999964237213134765625, 0.0900000035762786865234375), powr(fast::max(mix((_908.sample(_908Smplr, float3(-_7894.x, _7894.y, _7960), level(fast::clamp(7.0 - log2(_16962.w + 1.0), 0.0, 6.0))).xyz * _335._m30.xyz) + (_335._m33.xyz * ((((((_7986 * _7986) * _7986) * _7986) * _7990) * _7990) + (0.5 * powr(_7986, 64.0)))), _335._m6.xyz, float3(fast::max(_17006, _335._m6.w * _335._m30.w))), float3(0.0)), float3(2.2000000476837158203125)), float3(smoothstep(-0.100000001490116119384765625, 0.100000001490116119384765625, _7960)));
                    float _8196 = 1.0 - fast::clamp(dot(_16966, _3511), 0.0, 1.0);
                    float _8199 = _8196 * _8196;
                    _17009 = powr(fast::max(powr(fast::max(out.m_3500.xyz, float3(0.0)), float3(2.2000000476837158203125)) + (((((_16962.xyz + (fast::max(float3(0.0), float3(fast::clamp(50.0 * fast::max(_16962.x, fast::max(_16962.y, _16962.z)), 0.0, 1.0)) - _16962.xyz) * ((_8199 * _8199) * _8196))) * mix(float3(dot(_7911, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _7911, float3(0.1500000059604644775390625))) * powr(_7875.w, 4.0)) * _4105) * _7863), float3(0.0)), float3(0.4545454680919647216796875));
                    break;
                } while(false);
                out.m_3500.x = _17009.x;
                out.m_3500.y = _17009.y;
                out.m_3500.z = _17009.z;
            }
            float4 _3696 = out.m_3500;
            float _8240 = _335._m6.w * _335._m34;
            float3 _8314 = transpose(float3x3(_335._m2[0].xyz, _335._m2[1].xyz, _335._m2[2].xyz)) * _335._m2[3].xyz;
            float3 _8315 = -_8314;
            float _8267 = _8315.z;
            float _8271 = fast::min(_8267, _3506._m0.z);
            float _8275 = fast::max(_8267, _3506._m0.z);
            float _8278 = _8275 - _8271;
            float _17015;
            if (_8278 > 1.0)
            {
                _17015 = ((fast::min(_8275, _335._m35) - fast::min(_8271, _335._m35)) + (_335._m37 * (exp((-fast::max(fast::max(_8271, _335._m35) - _335._m35, 0.0)) / _335._m37) - exp((-fast::max(fast::max(_8275, _335._m35) - _335._m35, 0.0)) / _335._m37)))) / _8278;
            }
            else
            {
                _17015 = exp((-fast::max((0.5 * (_8271 + _8275)) - _335._m35, 0.0)) / _335._m37);
            }
            float3 _3709 = mix(_3696.xyz, _335._m6.xyz, float3(_8240 * smoothstep(_335._m7.x, fast::max(_335._m7.y, _335._m7.x + 1.0), _3516 * mix(_17015, 1.0, _335._m36))));
            out.m_3500.x = _3709.x;
            out.m_3500.y = _3709.y;
            out.m_3500.z = _3709.z;
            float _17020;
            do
            {
                if (_335._m6.w <= 0.0)
                {
                    _17020 = 0.0;
                    break;
                }
                float _17016;
                do
                {
                    if (_335._m28.y <= 0.0)
                    {
                        _17016 = 0.0;
                        break;
                    }
                    _17016 = smoothstep(_335._m28.x, fast::max(_335._m28.y, _335._m28.x + 1.0), distance(_8315, _3506._m0));
                    break;
                } while(false);
                float _17019;
                do
                {
                    if (_335._m7.w <= 0.0)
                    {
                        _17019 = 0.0;
                        break;
                    }
                    float _17018;
                    _17018 = 0.0;
                    for (int _17017 = 0; _17017 < 16; )
                    {
                        float2 _8482 = mix(_8315.xy, _3506._m0.xy, float2((float(_17017) + 0.5) * 0.0625));
                        float2 _8493 = fast::min(_8482 - _335._m8.xy, _335._m8.zw - _8482);
                        _17018 += (1.0 - smoothstep(0.0, _335._m7.w, fast::min(_8493.x, _8493.y)));
                        _17017++;
                        continue;
                    }
                    _17019 = 1.0 - exp(-(((_17018 * 0.375) * distance(_8315.xy, _3506._m0.xy)) / _335._m7.w));
                    break;
                } while(false);
                _17020 = _335._m6.w * fast::max(_17016, _17019);
                break;
            } while(false);
            if (_17020 > 0.0)
            {
                float4 _3725 = out.m_3500;
                float3 _8533 = fast::normalize(_3506._m0 + _8314);
                float4 _8567 = _908.sample(_908Smplr, float3(-_8533.x, _8533.yz));
                float _8590 = fast::max(dot(_8533, _335._m31.xyz), 0.0);
                float _8594 = 1.0 - abs(_8533.z);
                float _17022;
                do
                {
                    if (_335._m7.z <= 0.0)
                    {
                        _17022 = 0.0;
                        break;
                    }
                    float3 _8649 = fast::normalize(_8533);
                    float _8651 = _8649.z;
                    float _17021;
                    if (_8651 > 0.0)
                    {
                        _17021 = fast::clamp((fast::max(_335._m35 - _8267, 0.0) + (_335._m37 * exp((-fast::max(fast::max(_8267, _335._m35) - _335._m35, 0.0)) / _335._m37))) / (_8651 * _335._m7.y), 0.0, 1.0);
                    }
                    else
                    {
                        _17021 = 1.0;
                    }
                    _17022 = (_8240 * (1.0 - smoothstep(0.0, _335._m7.z, _8651))) * mix(_17021, 1.0, _335._m36);
                    break;
                } while(false);
                float3 _3733 = mix(_3725.xyz, mix((_8567.xyz * _335._m30.xyz) + (_335._m33.xyz * ((((((_8590 * _8590) * _8590) * _8590) * _8594) * _8594) + (0.5 * powr(_8590, 64.0)))), _335._m6.xyz, float3(fast::max(_17022, _335._m6.w * _335._m30.w))), float3(_17020));
                out.m_3500.x = _3733.x;
                out.m_3500.y = _3733.y;
                out.m_3500.z = _3733.z;
            }
        }
        else
        {
            float4 _16016;
            if ((_1038._m13 & 33554432) == 33554432)
            {
                float3 _8781 = transpose(float3x3(_335._m2[0].xyz, _335._m2[1].xyz, _335._m2[2].xyz)) * _335._m2[3].xyz;
                float3 _8782 = -_8781;
                float3 _8737 = fast::normalize(_3506._m0 + _8781);
                float3 _8742 = faceforward(fast::normalize(_3506._m1), _8737, _3506._m1);
                float _8747 = fast::clamp(1.0 + dot(_8742, _8737), 0.0, 1.0);
                float3 _8750 = reflect(_8737, _8742);
                float4 _8798 = _908.sample(_908Smplr, float3(-_8750.x, _8750.yz));
                float _8821 = fast::max(dot(_8750, _335._m31.xyz), 0.0);
                float _8825 = 1.0 - abs(_8750.z);
                float _16015;
                do
                {
                    if (_335._m7.z <= 0.0)
                    {
                        _16015 = 0.0;
                        break;
                    }
                    float3 _8880 = fast::normalize(_8750);
                    float _8882 = _8880.z;
                    float _16014;
                    if (_8882 > 0.0)
                    {
                        float _8886 = _8782.z;
                        _16014 = fast::clamp((fast::max(_335._m35 - _8886, 0.0) + (_335._m37 * exp((-fast::max(fast::max(_8886, _335._m35) - _335._m35, 0.0)) / _335._m37))) / (_8882 * _335._m7.y), 0.0, 1.0);
                    }
                    else
                    {
                        _16014 = 1.0;
                    }
                    _16015 = ((_335._m6.w * _335._m34) * (1.0 - smoothstep(0.0, _335._m7.z, _8882))) * mix(_16014, 1.0, _335._m36);
                    break;
                } while(false);
                float3 _8809 = mix((_8798.xyz * _335._m30.xyz) + (_335._m33.xyz * ((((((_8821 * _8821) * _8821) * _8821) * _8825) * _8825) + (0.5 * powr(_8821, 64.0)))), _335._m6.xyz, float3(fast::max(_16015, _335._m6.w * _335._m30.w)));
                _16016 = float4(_8809, mix(0.07999999821186065673828125, 1.0, (((_8747 * _8747) * _8747) * _8747) * _8747)) * _3506._m8;
            }
            else
            {
                float4 _16013;
                do
                {
                    if ((_1038._m13 & 2048) == 2048)
                    {
                        _16013 = mix(_1144.sample(_1144Smplr, _3506._m6), _1148.sample(_1148Smplr, _3506._m6), float4(_1038._m20));
                        break;
                    }
                    _16013 = _1144.sample(_1144Smplr, _3506._m6);
                    break;
                } while(false);
                _16016 = _16013 * _3506._m8;
            }
            float4 _16019;
            if (_335._m26 == 2)
            {
                float3 _16017;
                do
                {
                    int3 _9044 = clamp(int3(floor(((_3506._m0 - _335._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_335._m5._m3.xyz) - int3(1));
                    int _9071 = (((((_9044.z * int(_335._m5._m3.y)) + _9044.y) * int(_335._m5._m3.x)) + _9044.x) * 2) + 1;
                    if (_1357._m0[_9071] < 3)
                    {
                        _16017 = float3(0.0, 0.20000000298023223876953125, 1.0);
                        break;
                    }
                    else
                    {
                        if (_1357._m0[_9071] < 6)
                        {
                            _16017 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                            break;
                        }
                        else
                        {
                            if (_1357._m0[_9071] < 9)
                            {
                                _16017 = float3(1.0, 0.60000002384185791015625, 0.0);
                                break;
                            }
                        }
                    }
                    _16017 = float3(1.0, 0.100000001490116119384765625, 0.0);
                    break;
                } while(false);
                float3 _8993 = _16017 * (0.5 + dot(_16016.xyz, float3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625)));
                float4 _15718 = _16016;
                _15718.x = _8993.x;
                _15718.y = _8993.y;
                _15718.z = _8993.z;
                _16019 = _15718;
            }
            else
            {
                _16019 = _16016;
            }
            out.m_3500 = _16019;
            if ((_1038._m13 & 65536) == 65536)
            {
                float _9108 = fast::clamp((_3516 - _335._m17) * 0.0078125, 0.0, 1.0);
                float3 _16211;
                float3 _16212;
                float3 _16217;
                if (_9108 < 1.0)
                {
                    float4 _16139;
                    float3 _16140;
                    if ((_1038._m13 & 131072) == 131072)
                    {
                        float _9185 = powr(1.0 + _1038._m10, 4.0);
                        _16140 = fast::normalize(_3506._m3);
                        _16139 = float4(_16019.xyz * powr(8.0 / (_9185 + 2.0), 0.4545454680919647216796875), _9185);
                    }
                    else
                    {
                        float3 _9247 = float3(_3506._m6, 1.0);
                        float3 _9258 = float3(_1038._m9, _1038._m9, 1.0);
                        float3 _9281 = float3(_3506._m6, 2.0);
                        float4 _9282 = _1013.sample(_1013Smplr, _9281.xy, uint(rint(_9281.z)));
                        float2 _9303;
                        _9303.x = _1013.calculate_clamped_lod(_1013Smplr, _3506._m6);
                        _9303.y = _1013.calculate_unclamped_lod(_1013Smplr, _3506._m6);
                        float _9325 = powr(1.0 + (_1038._m10 * _9282.w), 4.0);
                        _16140 = fast::normalize(float3x3(_3506._m4, _3506._m5, _3506._m3) * (((_1013.sample(_1013Smplr, _9247.xy, uint(rint(_9247.z))).xyz * 2.0) - float3(1.0)) * _9258));
                        _16139 = float4(_9282.xyz, _9325 * fast::min(1.0 / (1.0 + (_9325 * ((1.0 / fast::clamp(length(((_1013.sample(_1013Smplr, _9247.xy, uint(rint(_9247.z)), level(0.0)).xyz * 2.0) - float3(1.0)) * _9258), 0.0, 1.0)) - 1.0))), 1.0 / (1.0 + (_9325 * ((1.0 / fast::clamp(length(((_1013.sample(_1013Smplr, _9247.xy, uint(rint(_9247.z)), level(fast::max(1.0, _9303.x))).xyz * 2.0) - float3(1.0)) * _9258), 0.0, 1.0)) - 1.0)))));
                    }
                    float3 _9381 = powr(fast::max(_16139.xyz, float3(0.0)), float3(2.2000000476837158203125));
                    float _9234 = _9381.x;
                    float4 _15725;
                    _15725.x = _9234;
                    float _9236 = _9381.y;
                    _15725.y = _9236;
                    float _9238 = _9381.z;
                    _15725.z = _9238;
                    float _9389 = fract(sin(dot(_3506._m0, float3(12.98980045318603515625, 78.233001708984375, 45.16400146484375))) * 43758.546875) * 6.28318500518798828125;
                    float _9120 = sin(_9389);
                    float _9122 = cos(_9389);
                    float3 _9504 = fast::normalize(_3506._m1);
                    float _9525 = 0.5 * _9504.z;
                    float4 _9563 = _1446.sample(_1446Smplr, _3506._m7);
                    float4 _9570 = _1446.sample(_1446Smplr, _3506._m7);
                    float _9535 = fast::max(0.25, _9563.y) * (1.0 - (_9570.x * _335._m16));
                    float3 _16142;
                    _16142 = float3(0.0);
                    for (int _16141 = 0; _16141 < _335._m27; )
                    {
                        float3 _9623 = (_335._m29[_16141]._m1.xyz * _335._m29[_16141]._m1.w) * _335._m13;
                        _16142 += (powr(fast::max(mix(float3(dot(_9623, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _9623, float3(_335._m14)), float3(0.0)), float3(2.2000000476837158203125)) * fast::max(_335._m29[_16141]._m0.z, 0.0));
                        _16141++;
                        continue;
                    }
                    float3 _9558 = (powr(fast::max((powr(float3(2.0) + _908.sample(_908Smplr, _9504, level(6.0)).xyz, float3(2.0)) * float3(_335._m12)) * _9535, float3(0.0)), float3(2.2000000476837158203125)) * mix(0.5, 1.0, 0.5 + _9525)) + (((_16142 * float3(0.1500000059604644775390625, 0.1599999964237213134765625, 0.0900000035762786865234375)) * powr(fast::max(float3(_9535), float3(0.0)), float3(2.2000000476837158203125))) * (0.5 - _9525));
                    float3 _16154;
                    float3 _16157;
                    if (_335._m23 == 0)
                    {
                        int3 _9664 = clamp(int3(floor(((_3506._m0 - _335._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_335._m5._m3.xyz) - int3(1));
                        int _9685 = ((((_9664.z * int(_335._m5._m3.y)) + _9664.y) * int(_335._m5._m3.x)) + _9664.x) * 2;
                        int _9691 = _9685 + 1;
                        float3 _16155;
                        float3 _16158;
                        _16158 = float3(0.0);
                        _16155 = float3(0.0);
                        float3 _16776;
                        float3 _16777;
                        for (int _16143 = 0; _16143 < _1357._m0[_9691]; _16158 = _16777, _16155 = _16776, _16143++)
                        {
                            int _9434 = _1357._m0[_9685] + _16143;
                            do
                            {
                                float3 _9728 = _2884._m1[_1374._m0[_9434]]._m0.xyz - _3506._m0;
                                float _9737 = fast::clamp(1.0 - (length(_9728) / _2884._m1[_1374._m0[_9434]]._m0.w), 0.0, 1.0);
                                if (_9737 <= 0.0)
                                {
                                    _16777 = _16158;
                                    _16776 = _16155;
                                    break;
                                }
                                float3 _9751 = fast::normalize(_335._m2 * float4(_9728, 0.0)).xyz;
                                float _9766 = dot(_9751, _16140);
                                float _16624;
                                if ((((_1038._m7 & 112) != int(0u)) || ((_1038._m7 & 8) != int(0u))) || (_1038._m13 != 0))
                                {
                                    _16624 = abs(_9766);
                                }
                                else
                                {
                                    _16624 = fast::max(0.0, _9766);
                                }
                                if ((_9737 * _16624) <= 0.0)
                                {
                                    _16777 = _16158;
                                    _16776 = _16155;
                                    break;
                                }
                                float3 _9838 = (_2884._m1[_1374._m0[_9434]]._m1.xyz * _2884._m1[_1374._m0[_9434]]._m1.w) * _335._m13;
                                float3 _9851 = powr(fast::max(mix(float3(dot(_9838, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _9838, float3(_335._m14)) * _9737, float3(0.0)), float3(2.2000000476837158203125));
                                float _16682;
                                do
                                {
                                    if (_2884._m1[_1374._m0[_9434]]._m2.x < 0.0)
                                    {
                                        _16682 = 1.0;
                                        break;
                                    }
                                    float2 _9914 = float2(int2(_2170.get_width(), _2170.get_height()));
                                    float2 _9921 = _2884._m1[_1374._m0[_9434]]._m2 / _9914;
                                    float3 _9931 = _3506._m0 - _2884._m1[_1374._m0[_9434]]._m0.xyz;
                                    float _9943 = ((_2884._m1[_1374._m0[_9434]]._m0.w * 3.0) * (length(_9931) / _2884._m1[_1374._m0[_9434]]._m0.w)) * 0.004999999888241291046142578125;
                                    float3 _9965 = (_3506._m0 + ((_3506._m1 * _9943) * (1.0 - fast::max(dot(_3506._m1, fast::normalize(-_9931)), 0.0)))) - _2884._m1[_1374._m0[_9434]]._m0.xyz;
                                    float _9971 = length(_9965) / _2884._m1[_1374._m0[_9434]]._m0.w;
                                    float3 _10102 = abs(_9965);
                                    float _10104 = _10102.x;
                                    float _10106 = _10102.y;
                                    bool _10107 = _10104 >= _10106;
                                    bool _10115;
                                    if (_10107)
                                    {
                                        _10115 = _10104 >= _10102.z;
                                    }
                                    else
                                    {
                                        _10115 = _10107;
                                    }
                                    int _16627;
                                    if (_10115)
                                    {
                                        _16627 = (_9965.x > 0.0) ? 0 : 1;
                                    }
                                    else
                                    {
                                        bool _10141 = _10106 >= _10104;
                                        bool _10149;
                                        if (_10141)
                                        {
                                            _10149 = _10106 >= _10102.z;
                                        }
                                        else
                                        {
                                            _10149 = _10141;
                                        }
                                        int _16629;
                                        if (_10149)
                                        {
                                            _16629 = (_9965.y > 0.0) ? 2 : 3;
                                        }
                                        else
                                        {
                                            _16629 = (_9965.z > 0.0) ? 4 : 5;
                                        }
                                        _16627 = _16629;
                                    }
                                    float3 _16632;
                                    float3 _16637;
                                    if (_16627 == 0)
                                    {
                                        _16637 = float3(0.0, -1.0, 0.0);
                                        _16632 = float3(0.0, 0.0, -1.0);
                                    }
                                    else
                                    {
                                        float3 _16633;
                                        float3 _16638;
                                        if (_16627 == 1)
                                        {
                                            _16638 = float3(0.0, -1.0, 0.0);
                                            _16633 = float3(0.0, 0.0, 1.0);
                                        }
                                        else
                                        {
                                            float3 _16634;
                                            float3 _16639;
                                            if (_16627 == 2)
                                            {
                                                _16639 = float3(0.0, 0.0, 1.0);
                                                _16634 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                bool _10213 = _16627 == 3;
                                                float3 _16635;
                                                if (_10213)
                                                {
                                                    _16635 = float3(1.0, 0.0, 0.0);
                                                }
                                                else
                                                {
                                                    _16635 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_16627 == 4));
                                                }
                                                _16639 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_10213));
                                                _16634 = _16635;
                                            }
                                            _16638 = _16639;
                                            _16633 = _16634;
                                        }
                                        _16637 = _16638;
                                        _16632 = _16633;
                                    }
                                    float2 _9983 = float2(0.5) / _9914;
                                    float2 _9986 = _9921 + _9983;
                                    float2 _9992 = (_9921 + float2(0.03125)) - _9983;
                                    float _9999 = _9737 * fast::clamp(1.0 - (_3516 * 0.00048828125), 0.0, 1.0);
                                    int _16642;
                                    if (_9999 > 0.300000011920928955078125)
                                    {
                                        _16642 = 1;
                                    }
                                    else
                                    {
                                        _16642 = (_9999 > 0.100000001490116119384765625) ? 2 : 4;
                                    }
                                    int _10012 = max(1, (_335._m18 / _16642));
                                    float _16644;
                                    _16644 = 0.0;
                                    float _10086;
                                    for (int _16643 = 0; _16643 < _10012; _16644 = _10086, _16643++)
                                    {
                                        float3 _10058 = _9965 + (((_16632 * ((_9122 * _2437[_16643].x) - (_9120 * _2437[_16643].y))) - (_16637 * ((_9120 * _2437[_16643].x) + (_9122 * _2437[_16643].y)))) * _9943);
                                        float3 _10230 = abs(_10058);
                                        float _10232 = _10230.x;
                                        float _10234 = _10230.y;
                                        bool _10235 = _10232 >= _10234;
                                        bool _10243;
                                        if (_10235)
                                        {
                                            _10243 = _10232 >= _10230.z;
                                        }
                                        else
                                        {
                                            _10243 = _10235;
                                        }
                                        float _16645;
                                        float _16650;
                                        float _16655;
                                        int _16660;
                                        if (_10243)
                                        {
                                            bool _10249 = _10058.x > 0.0;
                                            float _16646;
                                            if (_10249)
                                            {
                                                _16646 = -_10058.z;
                                            }
                                            else
                                            {
                                                _16646 = _10058.z;
                                            }
                                            _16660 = _10249 ? 0 : 1;
                                            _16655 = _10232;
                                            _16650 = -_10058.y;
                                            _16645 = _16646;
                                        }
                                        else
                                        {
                                            bool _10269 = _10234 >= _10232;
                                            bool _10277;
                                            if (_10269)
                                            {
                                                _10277 = _10234 >= _10230.z;
                                            }
                                            else
                                            {
                                                _10277 = _10269;
                                            }
                                            float _16647;
                                            float _16652;
                                            float _16657;
                                            int _16662;
                                            if (_10277)
                                            {
                                                bool _10283 = _10058.y > 0.0;
                                                float _16653;
                                                if (_10283)
                                                {
                                                    _16653 = _10058.z;
                                                }
                                                else
                                                {
                                                    _16653 = -_10058.z;
                                                }
                                                _16662 = _10283 ? 2 : 3;
                                                _16657 = _10234;
                                                _16652 = _16653;
                                                _16647 = _10058.x;
                                            }
                                            else
                                            {
                                                bool _10301 = _10058.z > 0.0;
                                                float _16649;
                                                if (_10301)
                                                {
                                                    _16649 = _10058.x;
                                                }
                                                else
                                                {
                                                    _16649 = -_10058.x;
                                                }
                                                _16662 = _10301 ? 4 : 5;
                                                _16657 = _10230.z;
                                                _16652 = -_10058.y;
                                                _16647 = _16649;
                                            }
                                            _16660 = _16662;
                                            _16655 = _16657;
                                            _16650 = _16652;
                                            _16645 = _16647;
                                        }
                                        float2 _10326 = (float2(_16645, _16650) / float2(2.0 * _16655)) + float2(0.5);
                                        _10326.y = 1.0 - _10326.y;
                                        float3 _10082 = float3(fast::clamp(_9921 + (_10326 * float2(0.03125)), _9986, _9992), _9971);
                                        float _16665;
                                        do
                                        {
                                            if (_16660 == 0)
                                            {
                                                _16665 = _2170.sample_compare(_2170Smplr, _10082.xy, _9971);
                                                break;
                                            }
                                            else
                                            {
                                                if (_16660 == 1)
                                                {
                                                    _16665 = _2181.sample_compare(_2181Smplr, _10082.xy, _9971);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_16660 == 2)
                                                    {
                                                        _16665 = _2192.sample_compare(_2192Smplr, _10082.xy, _9971);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_16660 == 3)
                                                        {
                                                            _16665 = _2203.sample_compare(_2203Smplr, _10082.xy, _9971);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            if (_16660 == 4)
                                                            {
                                                                _16665 = _2214.sample_compare(_2214Smplr, _10082.xy, _9971);
                                                                break;
                                                            }
                                                            else
                                                            {
                                                                _16665 = _2221.sample_compare(_2221Smplr, _10082.xy, _9971);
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
                                        _10086 = _16644 + _16665;
                                    }
                                    _16682 = _16644 / float(_10012);
                                    break;
                                } while(false);
                                if (_16682 <= 0.0)
                                {
                                    _16777 = _16158;
                                    _16776 = _16155;
                                    break;
                                }
                                float3 _10401 = fast::normalize(_9751 + _3511);
                                float _10406 = fast::max(0.0, dot(_10401, _3511));
                                float _10443 = 1.0 - fast::clamp(_10406, 0.0, 1.0);
                                float _10446 = _10443 * _10443;
                                _16777 = _16158 + ((_9851 * _16624) * _16682);
                                _16776 = _16155 + (((_9851 * _16682) * (_15725.xyz + (fast::max(float3(0.0), float3(fast::clamp(50.0 * fast::max(_9234, fast::max(_9236, _9238)), 0.0, 1.0)) - _15725.xyz) * ((_10446 * _10446) * _10443)))) * (((((_16139.w + 2.0) * 0.125) * powr(fast::max(0.0, dot(_10401, _16140)), _16139.w)) / fast::max(_10406 * _10406, 0.0199999995529651641845703125)) * fast::max(0.0, _9766)));
                                break;
                            } while(false);
                        }
                        _16157 = _16158;
                        _16154 = _16155;
                    }
                    else
                    {
                        _16157 = float3(0.0);
                        _16154 = float3(0.0);
                    }
                    float3 _16153;
                    float3 _16156;
                    _16156 = _16157;
                    _16153 = _16154;
                    spvUnsafeArray<uint4, 4> _9402;
                    float3 _17524;
                    float3 _17525;
                    for (int _16144 = 0; _16144 < _2914._m0; _16156 = _17525, _16153 = _17524, _16144++)
                    {
                        _9402[0] = _2921._m0[0u];
                        _9402[1] = _2921._m0[1u];
                        _9402[2] = _2921._m0[2u];
                        _9402[3] = _2921._m0[3u];
                        if ((_9402[_16144 >> 7][(_16144 >> 5) & 3] & (1u << uint(_16144 & 31))) != 0u)
                        {
                            float3 _16596;
                            float3 _16597;
                            do
                            {
                                float3 _10512 = _2914._m1[_16144]._m0.xyz - _3506._m0;
                                float _10521 = fast::clamp(1.0 - (length(_10512) / _2914._m1[_16144]._m0.w), 0.0, 1.0);
                                if (_10521 <= 0.0)
                                {
                                    _16597 = _16156;
                                    _16596 = _16153;
                                    break;
                                }
                                float3 _10535 = fast::normalize(_335._m2 * float4(_10512, 0.0)).xyz;
                                float _10550 = dot(_10535, _16140);
                                float _16444;
                                if ((((_1038._m7 & 112) != int(0u)) || ((_1038._m7 & 8) != int(0u))) || (_1038._m13 != 0))
                                {
                                    _16444 = abs(_10550);
                                }
                                else
                                {
                                    _16444 = fast::max(0.0, _10550);
                                }
                                if ((_10521 * _16444) <= 0.0)
                                {
                                    _16597 = _16156;
                                    _16596 = _16153;
                                    break;
                                }
                                float3 _10622 = (_2914._m1[_16144]._m1.xyz * _2914._m1[_16144]._m1.w) * _335._m13;
                                float3 _10635 = powr(fast::max(mix(float3(dot(_10622, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _10622, float3(_335._m14)) * _10521, float3(0.0)), float3(2.2000000476837158203125));
                                float _16502;
                                do
                                {
                                    if (_2914._m1[_16144]._m2.x < 0.0)
                                    {
                                        _16502 = 1.0;
                                        break;
                                    }
                                    float2 _10698 = float2(int2(_2170.get_width(), _2170.get_height()));
                                    float2 _10705 = _2914._m1[_16144]._m2 / _10698;
                                    float3 _10715 = _3506._m0 - _2914._m1[_16144]._m0.xyz;
                                    float _10727 = ((_2914._m1[_16144]._m0.w * 3.0) * (length(_10715) / _2914._m1[_16144]._m0.w)) * 0.004999999888241291046142578125;
                                    float3 _10749 = (_3506._m0 + ((_3506._m1 * _10727) * (1.0 - fast::max(dot(_3506._m1, fast::normalize(-_10715)), 0.0)))) - _2914._m1[_16144]._m0.xyz;
                                    float _10755 = length(_10749) / _2914._m1[_16144]._m0.w;
                                    float3 _10886 = abs(_10749);
                                    float _10888 = _10886.x;
                                    float _10890 = _10886.y;
                                    bool _10891 = _10888 >= _10890;
                                    bool _10899;
                                    if (_10891)
                                    {
                                        _10899 = _10888 >= _10886.z;
                                    }
                                    else
                                    {
                                        _10899 = _10891;
                                    }
                                    int _16447;
                                    if (_10899)
                                    {
                                        _16447 = (_10749.x > 0.0) ? 0 : 1;
                                    }
                                    else
                                    {
                                        bool _10925 = _10890 >= _10888;
                                        bool _10933;
                                        if (_10925)
                                        {
                                            _10933 = _10890 >= _10886.z;
                                        }
                                        else
                                        {
                                            _10933 = _10925;
                                        }
                                        int _16449;
                                        if (_10933)
                                        {
                                            _16449 = (_10749.y > 0.0) ? 2 : 3;
                                        }
                                        else
                                        {
                                            _16449 = (_10749.z > 0.0) ? 4 : 5;
                                        }
                                        _16447 = _16449;
                                    }
                                    float3 _16452;
                                    float3 _16457;
                                    if (_16447 == 0)
                                    {
                                        _16457 = float3(0.0, -1.0, 0.0);
                                        _16452 = float3(0.0, 0.0, -1.0);
                                    }
                                    else
                                    {
                                        float3 _16453;
                                        float3 _16458;
                                        if (_16447 == 1)
                                        {
                                            _16458 = float3(0.0, -1.0, 0.0);
                                            _16453 = float3(0.0, 0.0, 1.0);
                                        }
                                        else
                                        {
                                            float3 _16454;
                                            float3 _16459;
                                            if (_16447 == 2)
                                            {
                                                _16459 = float3(0.0, 0.0, 1.0);
                                                _16454 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                bool _10997 = _16447 == 3;
                                                float3 _16455;
                                                if (_10997)
                                                {
                                                    _16455 = float3(1.0, 0.0, 0.0);
                                                }
                                                else
                                                {
                                                    _16455 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_16447 == 4));
                                                }
                                                _16459 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_10997));
                                                _16454 = _16455;
                                            }
                                            _16458 = _16459;
                                            _16453 = _16454;
                                        }
                                        _16457 = _16458;
                                        _16452 = _16453;
                                    }
                                    float2 _10767 = float2(0.5) / _10698;
                                    float2 _10770 = _10705 + _10767;
                                    float2 _10776 = (_10705 + float2(0.03125)) - _10767;
                                    float _10783 = _10521 * fast::clamp(1.0 - (_3516 * 0.00048828125), 0.0, 1.0);
                                    int _16462;
                                    if (_10783 > 0.300000011920928955078125)
                                    {
                                        _16462 = 1;
                                    }
                                    else
                                    {
                                        _16462 = (_10783 > 0.100000001490116119384765625) ? 2 : 4;
                                    }
                                    int _10796 = max(1, (_335._m18 / _16462));
                                    float _16464;
                                    _16464 = 0.0;
                                    float _10870;
                                    for (int _16463 = 0; _16463 < _10796; _16464 = _10870, _16463++)
                                    {
                                        float3 _10842 = _10749 + (((_16452 * ((_9122 * _2437[_16463].x) - (_9120 * _2437[_16463].y))) - (_16457 * ((_9120 * _2437[_16463].x) + (_9122 * _2437[_16463].y)))) * _10727);
                                        float3 _11014 = abs(_10842);
                                        float _11016 = _11014.x;
                                        float _11018 = _11014.y;
                                        bool _11019 = _11016 >= _11018;
                                        bool _11027;
                                        if (_11019)
                                        {
                                            _11027 = _11016 >= _11014.z;
                                        }
                                        else
                                        {
                                            _11027 = _11019;
                                        }
                                        float _16465;
                                        float _16470;
                                        float _16475;
                                        int _16480;
                                        if (_11027)
                                        {
                                            bool _11033 = _10842.x > 0.0;
                                            float _16466;
                                            if (_11033)
                                            {
                                                _16466 = -_10842.z;
                                            }
                                            else
                                            {
                                                _16466 = _10842.z;
                                            }
                                            _16480 = _11033 ? 0 : 1;
                                            _16475 = _11016;
                                            _16470 = -_10842.y;
                                            _16465 = _16466;
                                        }
                                        else
                                        {
                                            bool _11053 = _11018 >= _11016;
                                            bool _11061;
                                            if (_11053)
                                            {
                                                _11061 = _11018 >= _11014.z;
                                            }
                                            else
                                            {
                                                _11061 = _11053;
                                            }
                                            float _16467;
                                            float _16472;
                                            float _16477;
                                            int _16482;
                                            if (_11061)
                                            {
                                                bool _11067 = _10842.y > 0.0;
                                                float _16473;
                                                if (_11067)
                                                {
                                                    _16473 = _10842.z;
                                                }
                                                else
                                                {
                                                    _16473 = -_10842.z;
                                                }
                                                _16482 = _11067 ? 2 : 3;
                                                _16477 = _11018;
                                                _16472 = _16473;
                                                _16467 = _10842.x;
                                            }
                                            else
                                            {
                                                bool _11085 = _10842.z > 0.0;
                                                float _16469;
                                                if (_11085)
                                                {
                                                    _16469 = _10842.x;
                                                }
                                                else
                                                {
                                                    _16469 = -_10842.x;
                                                }
                                                _16482 = _11085 ? 4 : 5;
                                                _16477 = _11014.z;
                                                _16472 = -_10842.y;
                                                _16467 = _16469;
                                            }
                                            _16480 = _16482;
                                            _16475 = _16477;
                                            _16470 = _16472;
                                            _16465 = _16467;
                                        }
                                        float2 _11110 = (float2(_16465, _16470) / float2(2.0 * _16475)) + float2(0.5);
                                        _11110.y = 1.0 - _11110.y;
                                        float3 _10866 = float3(fast::clamp(_10705 + (_11110 * float2(0.03125)), _10770, _10776), _10755);
                                        float _16485;
                                        do
                                        {
                                            if (_16480 == 0)
                                            {
                                                _16485 = _2170.sample_compare(_2170Smplr, _10866.xy, _10755);
                                                break;
                                            }
                                            else
                                            {
                                                if (_16480 == 1)
                                                {
                                                    _16485 = _2181.sample_compare(_2181Smplr, _10866.xy, _10755);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_16480 == 2)
                                                    {
                                                        _16485 = _2192.sample_compare(_2192Smplr, _10866.xy, _10755);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_16480 == 3)
                                                        {
                                                            _16485 = _2203.sample_compare(_2203Smplr, _10866.xy, _10755);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            if (_16480 == 4)
                                                            {
                                                                _16485 = _2214.sample_compare(_2214Smplr, _10866.xy, _10755);
                                                                break;
                                                            }
                                                            else
                                                            {
                                                                _16485 = _2221.sample_compare(_2221Smplr, _10866.xy, _10755);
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
                                        _10870 = _16464 + _16485;
                                    }
                                    _16502 = _16464 / float(_10796);
                                    break;
                                } while(false);
                                if (_16502 <= 0.0)
                                {
                                    _16597 = _16156;
                                    _16596 = _16153;
                                    break;
                                }
                                float3 _11185 = fast::normalize(_10535 + _3511);
                                float _11190 = fast::max(0.0, dot(_11185, _3511));
                                float _11227 = 1.0 - fast::clamp(_11190, 0.0, 1.0);
                                float _11230 = _11227 * _11227;
                                _16597 = _16156 + ((_10635 * _16444) * _16502);
                                _16596 = _16153 + (((_10635 * _16502) * (_15725.xyz + (fast::max(float3(0.0), float3(fast::clamp(50.0 * fast::max(_9234, fast::max(_9236, _9238)), 0.0, 1.0)) - _15725.xyz) * ((_11230 * _11230) * _11227)))) * (((((_16139.w + 2.0) * 0.125) * powr(fast::max(0.0, dot(_11185, _16140)), _16139.w)) / fast::max(_11190 * _11190, 0.0199999995529651641845703125)) * fast::max(0.0, _10550)));
                                break;
                            } while(false);
                            _17525 = _16597;
                            _17524 = _16596;
                        }
                        else
                        {
                            _17525 = _16156;
                            _17524 = _16153;
                        }
                    }
                    float3 _16207;
                    do
                    {
                        float4 _11346 = _1431.sample(_1431Smplr, _3506._m7);
                        float3 _11354 = ((_11346.xyz * 2.0) - float3(1.0)) * _335._m15;
                        float _11272 = length(_11354);
                        if (_11272 == 0.0)
                        {
                            _16207 = _16156;
                            break;
                        }
                        float _11298 = _11272 * ((dot(_3506._m3, fast::normalize(float3x3(_335._m2[0].xyz, _335._m2[1].xyz, _335._m2[2].xyz) * _11354)) < (-0.25)) ? 0.25 : 1.0);
                        if (_11298 == 0.0)
                        {
                            _16207 = _16156;
                            break;
                        }
                        float3 _11314 = (_3506._m0 * 0.0500000007450580596923828125) + float3(float(_335._m11) * 0.0005000000237487256526947021484375);
                        float3 _11369 = floor(_11314);
                        float3 _11372 = _11314 - _11369;
                        float3 _11380 = (_11372 * _11372) * (float3(3.0) - (_11372 * 2.0));
                        float3 _11454 = fract(_11369 * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11463 = _11454 + float3(dot(_11454, _11454.yxz + float3(19.1900005340576171875)));
                        float _11465 = _11463.x;
                        float _11467 = _11463.y;
                        float _11470 = _11463.z;
                        float3 _11497 = fract((_11369 + float3(1.0, 0.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11506 = _11497 + float3(dot(_11497, _11497.yxz + float3(19.1900005340576171875)));
                        float _11508 = _11506.x;
                        float _11510 = _11506.y;
                        float _11513 = _11506.z;
                        float _11394 = _11380.x;
                        float3 _11540 = fract((_11369 + float3(0.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11549 = _11540 + float3(dot(_11540, _11540.yxz + float3(19.1900005340576171875)));
                        float _11551 = _11549.x;
                        float _11553 = _11549.y;
                        float _11556 = _11549.z;
                        float3 _11583 = fract((_11369 + float3(1.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11592 = _11583 + float3(dot(_11583, _11583.yxz + float3(19.1900005340576171875)));
                        float _11594 = _11592.x;
                        float _11596 = _11592.y;
                        float _11599 = _11592.z;
                        float _11412 = _11380.z;
                        float3 _11626 = fract((_11369 + float3(0.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11635 = _11626 + float3(dot(_11626, _11626.yxz + float3(19.1900005340576171875)));
                        float _11637 = _11635.x;
                        float _11639 = _11635.y;
                        float _11642 = _11635.z;
                        float3 _11669 = fract((_11369 + float3(1.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11678 = _11669 + float3(dot(_11669, _11669.yxz + float3(19.1900005340576171875)));
                        float _11680 = _11678.x;
                        float _11682 = _11678.y;
                        float _11685 = _11678.z;
                        float3 _11712 = fract((_11369 + float3(0.0, 1.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11721 = _11712 + float3(dot(_11712, _11712.yxz + float3(19.1900005340576171875)));
                        float _11723 = _11721.x;
                        float _11725 = _11721.y;
                        float _11728 = _11721.z;
                        float3 _11755 = fract((_11369 + float3(1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11764 = _11755 + float3(dot(_11755, _11755.yxz + float3(19.1900005340576171875)));
                        float _11766 = _11764.x;
                        float _11768 = _11764.y;
                        float _11771 = _11764.z;
                        float _11449 = mix(mix(mix(dot(_11372, float3(-1.0) + (fract(float3((_11465 + _11467) * _11470, (_11465 + _11470) * _11467, (_11467 + _11470) * _11465)) * 2.0)), dot(_11372 - float3(1.0, 0.0, 0.0), float3(-1.0) + (fract(float3((_11508 + _11510) * _11513, (_11508 + _11513) * _11510, (_11510 + _11513) * _11508)) * 2.0)), _11394), mix(dot(_11372 - float3(0.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_11551 + _11553) * _11556, (_11551 + _11556) * _11553, (_11553 + _11556) * _11551)) * 2.0)), dot(_11372 - float3(1.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_11594 + _11596) * _11599, (_11594 + _11599) * _11596, (_11596 + _11599) * _11594)) * 2.0)), _11394), _11412), mix(mix(dot(_11372 - float3(0.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_11637 + _11639) * _11642, (_11637 + _11642) * _11639, (_11639 + _11642) * _11637)) * 2.0)), dot(_11372 - float3(1.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_11680 + _11682) * _11685, (_11680 + _11685) * _11682, (_11682 + _11685) * _11680)) * 2.0)), _11394), mix(dot(_11372 - float3(0.0, 1.0, 1.0), float3(-1.0) + (fract(float3((_11723 + _11725) * _11728, (_11723 + _11728) * _11725, (_11725 + _11728) * _11723)) * 2.0)), dot(_11372 - float3(1.0), float3(-1.0) + (fract(float3((_11766 + _11768) * _11771, (_11766 + _11771) * _11768, (_11768 + _11771) * _11766)) * 2.0)), _11394), _11412), _11380.y);
                        _16207 = _16156 + fast::max(float3(0.0), ((_9558 + _16156) * _11298) * fast::clamp(powr(1.019999980926513671875 - abs(_11449), 5.0), 0.0, 1.0));
                        break;
                    } while(false);
                    bool _11816 = (_1038._m7 & 112) != int(0u);
                    bool _11820 = (_1038._m7 & 8) != int(0u);
                    bool _11823 = _1038._m13 != 0;
                    float3 _16209;
                    float3 _16210;
                    _16210 = _16207;
                    _16209 = _16153;
                    float3 _17538;
                    float3 _17539;
                    float _17684;
                    float _16357;
                    for (int _16208 = 0; _16208 < _335._m27; _16357 = _17684, _16210 = _17539, _16209 = _17538, _16208++)
                    {
                        float3 _11843 = fast::normalize(_335._m2 * float4(_335._m29[_16208]._m0.xyz, 0.0)).xyz;
                        float _11847 = dot(_11843, _16140);
                        float _16325;
                        if ((_11816 || _11820) || _11823)
                        {
                            _16325 = abs(_11847);
                        }
                        else
                        {
                            _16325 = fast::max(0.0, _11847);
                        }
                        if (_16325 <= 0.0)
                        {
                            _17684 = _16357;
                            _17539 = _16210;
                            _17538 = _16209;
                            continue;
                        }
                        float _16373;
                        if (_335._m29[_16208]._m5 > 0.0)
                        {
                            float _11962 = mix(1.0, _1625.sample(_1625Smplr, (((_3506._m0.xy + (_335._m41.xy * (_335._m41.z - _3506._m0.z))) - _335._m40.xy) * _335._m40.zw), level(0.0)).x, _335._m29[_16208]._m5 * fast::clamp(1.0 - ((_3506._m0.z - _335._m41.z) * _335._m41.w), 0.0, 1.0));
                            if (_11962 <= 0.0)
                            {
                                _17684 = _16357;
                                _17539 = _16210;
                                _17538 = _16209;
                                continue;
                            }
                            _16373 = _11962;
                        }
                        else
                        {
                            _16373 = 1.0;
                        }
                        float _16352;
                        do
                        {
                            if (_335._m29[_16208]._m3 == 0)
                            {
                                _16352 = 1.0;
                                break;
                            }
                            float2 _12014 = float2(1.0) / float2(int3(_1740.get_width(), _1740.get_height(), _1740.get_array_size()).xy);
                            bool _16344;
                            float _16353;
                            int _16328 = 0;
                            for (;;)
                            {
                                if (_16328 < _335._m29[_16208]._m3)
                                {
                                    int _12097 = _16328 / 4;
                                    int _12099 = spvSMod(_16328, 4);
                                    float4 _12115 = _335._m29[_16208]._m7[_16328] * float4(_3506._m0 + (_9504 * _335._m29[_16208]._m2[_12097][_12099]), 1.0);
                                    float _12118 = _12115.x * 0.5;
                                    float _12119 = _12118 + 0.5;
                                    float _12122 = _12115.y * 0.5;
                                    float _12123 = 0.5 - _12122;
                                    float _12125 = _12115.z;
                                    float3 _12126 = float3(_12119, _12123, _12125);
                                    float _12142 = _12014.x * 2.0;
                                    float _12143 = fast::min(fast::min(_12119, _12123), fast::min(0.5 - _12118, _12122 + 0.5)) - _12142;
                                    if ((isunordered(_12143, 0.0) || _12143 < 0.0))
                                    {
                                        _16328++;
                                        continue;
                                    }
                                    float _12191 = float(_335._m29[_16208]._m4 + _16328);
                                    int _16329;
                                    float _16330;
                                    _16330 = 0.0;
                                    _16329 = -1;
                                    float _16351;
                                    for (; _16329 <= 1; _16330 = _16351, _16329++)
                                    {
                                        _16351 = _16330;
                                        for (int _16349 = -1; _16349 <= 1; )
                                        {
                                            float4 _12218 = float4(_12126.xy + (float2(float(_16329), float(_16349)) * _12014), _12191, _12125);
                                            _16351 += _1740.sample_compare(_1740Smplr, _12218.xy, uint(rint(_12218.z)), _12125);
                                            _16349++;
                                            continue;
                                        }
                                    }
                                    float _12232 = _16330 * 0.111111111938953399658203125;
                                    int _12163 = _16328 + 1;
                                    bool _12169 = _335._m29[_16208]._m6 > 0.0;
                                    float _16331;
                                    if ((_12163 == _335._m29[_16208]._m3) && _12169)
                                    {
                                        _16331 = mix(1.0, _12232, fast::clamp(_12143 / _335._m29[_16208]._m6, 0.0, 1.0));
                                    }
                                    else
                                    {
                                        _16331 = _12232;
                                    }
                                    float _12039 = _12143 * 10.0;
                                    bool _12041 = _12039 < 1.0;
                                    bool _12048;
                                    if (_12041)
                                    {
                                        _12048 = _12163 < _335._m29[_16208]._m3;
                                    }
                                    else
                                    {
                                        _12048 = _12041;
                                    }
                                    float _16341;
                                    if (_12048)
                                    {
                                        float4 _12257 = _335._m29[_16208]._m7[_12163] * float4(_3506._m0 + (_9504 * _335._m29[_16208]._m2[_12163 / 4][spvSMod(_12163, 4)]), 1.0);
                                        float _12260 = _12257.x * 0.5;
                                        float _12261 = _12260 + 0.5;
                                        float _12264 = _12257.y * 0.5;
                                        float _12265 = 0.5 - _12264;
                                        float _12267 = _12257.z;
                                        float3 _12268 = float3(_12261, _12265, _12267);
                                        float _12285 = fast::min(fast::min(_12261, _12265), fast::min(0.5 - _12260, _12264 + 0.5)) - _12142;
                                        float _16342;
                                        if (_12285 >= 0.0)
                                        {
                                            float _12333 = float(_335._m29[_16208]._m4 + _12163);
                                            int _16336;
                                            float _16337;
                                            _16337 = 0.0;
                                            _16336 = -1;
                                            float _16348;
                                            for (; _16336 <= 1; _16337 = _16348, _16336++)
                                            {
                                                _16348 = _16337;
                                                for (int _16346 = -1; _16346 <= 1; )
                                                {
                                                    float4 _12360 = float4(_12268.xy + (float2(float(_16336), float(_16346)) * _12014), _12333, _12267);
                                                    _16348 += _1740.sample_compare(_1740Smplr, _12360.xy, uint(rint(_12360.z)), _12267);
                                                    _16346++;
                                                    continue;
                                                }
                                            }
                                            float _12374 = _16337 * 0.111111111938953399658203125;
                                            float _16338;
                                            if (((_16328 + 2) == _335._m29[_16208]._m3) && _12169)
                                            {
                                                _16338 = mix(1.0, _12374, fast::clamp(_12285 / _335._m29[_16208]._m6, 0.0, 1.0));
                                            }
                                            else
                                            {
                                                _16338 = _12374;
                                            }
                                            _16342 = mix(_16338, _16331, _12039);
                                        }
                                        else
                                        {
                                            float _16343;
                                            if (_12169)
                                            {
                                                _16343 = mix(1.0, _16331, _12039);
                                            }
                                            else
                                            {
                                                _16343 = _16331;
                                            }
                                            _16342 = _16343;
                                        }
                                        _16341 = _16342;
                                    }
                                    else
                                    {
                                        _16341 = _16331;
                                    }
                                    _16353 = _16341;
                                    _16344 = true;
                                    break;
                                }
                                else
                                {
                                    _16353 = _16357;
                                    _16344 = false;
                                    break;
                                }
                            }
                            if (_16344)
                            {
                                _16352 = _16353;
                                break;
                            }
                            _16352 = 1.0;
                            break;
                        } while(false);
                        float _11889 = _16373 * _16352;
                        if (_11889 <= 0.0)
                        {
                            _17684 = _16352;
                            _17539 = _16210;
                            _17538 = _16209;
                            continue;
                        }
                        float3 _12394 = (_335._m29[_16208]._m1.xyz * _335._m29[_16208]._m1.w) * _335._m13;
                        float3 _12407 = powr(fast::max(mix(float3(dot(_12394, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _12394, float3(_335._m14)), float3(0.0)), float3(2.2000000476837158203125));
                        float3 _12426 = fast::normalize(_11843 + _3511);
                        float _12431 = fast::max(0.0, dot(_12426, _3511));
                        float _12468 = 1.0 - fast::clamp(_12431, 0.0, 1.0);
                        float _12471 = _12468 * _12468;
                        _17684 = _16352;
                        _17539 = _16210 + ((_12407 * _16325) * _11889);
                        _17538 = _16209 + (((_12407 * _11889) * (_15725.xyz + (fast::max(float3(0.0), float3(fast::clamp(50.0 * fast::max(_9234, fast::max(_9236, _9238)), 0.0, 1.0)) - _15725.xyz) * ((_12471 * _12471) * _12468)))) * (((((_16139.w + 2.0) * 0.125) * powr(fast::max(0.0, dot(_12426, _16140)), _16139.w)) / fast::max(_12431 * _12431, 0.0199999995529651641845703125)) * fast::max(0.0, _11847)));
                    }
                    _16217 = _16209;
                    _16212 = _16210;
                    _16211 = _9558;
                }
                else
                {
                    _16217 = float3(0.0);
                    _16212 = float3(0.0);
                    _16211 = float3(0.0);
                }
                float3 _16226;
                float3 _16227;
                float3 _16228;
                if (_9108 > 0.0)
                {
                    float3 _9146 = float3(_9108);
                    bool _12519;
                    if (_3526)
                    {
                        _12519 = (_1038._m7 & 120) == 0;
                    }
                    else
                    {
                        _12519 = _3526;
                    }
                    float3 _12522 = fast::normalize(_3506._m1);
                    float3 _16214;
                    _16214 = float3(0.0);
                    float3 _17540;
                    for (int _16213 = 0; _16213 < _335._m27; _16214 = _17540, _16213++)
                    {
                        float _12535 = dot(_335._m29[_16213]._m0.xyz, _12522);
                        float _16303;
                        if (_12519)
                        {
                            _16303 = fast::max(0.0, _12535);
                        }
                        else
                        {
                            _16303 = abs(_12535);
                        }
                        if (_16303 <= 0.0)
                        {
                            _17540 = _16214;
                            continue;
                        }
                        float _16305;
                        if (_335._m29[_16213]._m5 > 0.0)
                        {
                            _16305 = mix(1.0, _1625.sample(_1625Smplr, (((_3506._m0.xy + (_335._m41.xy * (_335._m41.z - _3506._m0.z))) - _335._m40.xy) * _335._m40.zw), level(0.0)).x, _335._m29[_16213]._m5 * fast::clamp(1.0 - ((_3506._m0.z - _335._m41.z) * _335._m41.w), 0.0, 1.0));
                        }
                        else
                        {
                            _16305 = 1.0;
                        }
                        float _16318;
                        if (_16305 > 0.0)
                        {
                            float _16308;
                            do
                            {
                                int _12651 = _335._m29[_16213]._m3 - 1;
                                if (_12651 < 0)
                                {
                                    _16308 = 1.0;
                                    break;
                                }
                                float4 _12732 = _335._m29[_16213]._m7[_12651] * float4(_3506._m0 + (_12522 * _335._m29[_16213]._m2[_12651 / 4][spvSMod(_12651, 4)]), 1.0);
                                float _12735 = _12732.x * 0.5;
                                float _12736 = _12735 + 0.5;
                                float _12739 = _12732.y * 0.5;
                                float _12740 = 0.5 - _12739;
                                float _12742 = _12732.z;
                                float _12760 = fast::min(fast::min(_12736, _12740), fast::min(0.5 - _12735, _12739 + 0.5)) - ((float2(1.0) / float2(int3(_1740.get_width(), _1740.get_height(), _1740.get_array_size()).xy)).x * 2.0);
                                if ((isunordered(_12760, 0.0) || _12760 < 0.0))
                                {
                                    _16308 = 1.0;
                                    break;
                                }
                                float4 _12687 = float4(_12736, _12740, float(_335._m29[_16213]._m4 + _12651), _12742);
                                float _12689 = _1740.sample_compare(_1740Smplr, _12687.xy, uint(rint(_12687.z)), _12742);
                                float _16307;
                                if (_335._m29[_16213]._m6 > 0.0)
                                {
                                    _16307 = mix(1.0, _12689, fast::clamp(_12760 / _335._m29[_16213]._m6, 0.0, 1.0));
                                }
                                else
                                {
                                    _16307 = _12689;
                                }
                                _16308 = _16307;
                                break;
                            } while(false);
                            _16318 = _16305 * _16308;
                        }
                        else
                        {
                            _16318 = _16305;
                        }
                        float3 _12782 = (_335._m29[_16213]._m1.xyz * _335._m29[_16213]._m1.w) * _335._m13;
                        _17540 = _16214 + ((powr(fast::max(mix(float3(dot(_12782, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _12782, float3(_335._m14)), float3(0.0)), float3(2.2000000476837158203125)) * _16303) * _16318);
                    }
                    _16228 = mix(_16211, _3506._m9, _9146);
                    _16227 = mix(_16212, _3506._m10 + _16214, _9146);
                    _16226 = _16217 * (1.0 - _9108);
                }
                else
                {
                    _16228 = _16211;
                    _16227 = _16212;
                    _16226 = _16217;
                }
                float4 _3817 = out.m_3500;
                float3 _12816 = powr(fast::max((powr(fast::max(_3817.xyz, float3(0.0)), float3(2.2000000476837158203125)) * mix(float3(1.0), (_16228 * (1.0 - (in.m_3448 * _335._m16))) + _16227, float3(_1038._m18))) + (_16226 * _1038._m18), float3(0.0)), float3(0.4545454680919647216796875));
                out.m_3500.x = _12816.x;
                out.m_3500.y = _12816.y;
                out.m_3500.z = _12816.z;
            }
            if ((_1038._m13 & 262144) == 262144)
            {
                float4 _3843 = out.m_3500;
                float3 _3845 = _3843.xyz + (_16019.xyz * _1038._m19);
                out.m_3500.x = _3845.x;
                out.m_3500.y = _3845.y;
                out.m_3500.z = _3845.z;
            }
            float4 _3853 = out.m_3500;
            float4 _16301;
            do
            {
                float _12949 = _335._m6.w * _335._m34;
                float3 _13023 = transpose(float3x3(_335._m2[0].xyz, _335._m2[1].xyz, _335._m2[2].xyz)) * _335._m2[3].xyz;
                float3 _13024 = -_13023;
                float _12976 = _13024.z;
                float _12980 = fast::min(_12976, _3506._m0.z);
                float _12984 = fast::max(_12976, _3506._m0.z);
                float _12987 = _12984 - _12980;
                float _16278;
                if (_12987 > 1.0)
                {
                    _16278 = ((fast::min(_12984, _335._m35) - fast::min(_12980, _335._m35)) + (_335._m37 * (exp((-fast::max(fast::max(_12980, _335._m35) - _335._m35, 0.0)) / _335._m37) - exp((-fast::max(fast::max(_12984, _335._m35) - _335._m35, 0.0)) / _335._m37)))) / _12987;
                }
                else
                {
                    _16278 = exp((-fast::max((0.5 * (_12980 + _12984)) - _335._m35, 0.0)) / _335._m37);
                }
                float _12963 = _12949 * smoothstep(_335._m7.x, fast::max(_335._m7.y, _335._m7.x + 1.0), _3516 * mix(_16278, 1.0, _335._m36));
                float _16283;
                do
                {
                    if (_335._m6.w <= 0.0)
                    {
                        _16283 = 0.0;
                        break;
                    }
                    float _16279;
                    do
                    {
                        if (_335._m28.y <= 0.0)
                        {
                            _16279 = 0.0;
                            break;
                        }
                        _16279 = smoothstep(_335._m28.x, fast::max(_335._m28.y, _335._m28.x + 1.0), distance(_13024, _3506._m0));
                        break;
                    } while(false);
                    float _16282;
                    do
                    {
                        if (_335._m7.w <= 0.0)
                        {
                            _16282 = 0.0;
                            break;
                        }
                        float _16281;
                        _16281 = 0.0;
                        for (int _16280 = 0; _16280 < 16; )
                        {
                            float2 _13191 = mix(_13024.xy, _3506._m0.xy, float2((float(_16280) + 0.5) * 0.0625));
                            float2 _13202 = fast::min(_13191 - _335._m8.xy, _335._m8.zw - _13191);
                            _16281 += (1.0 - smoothstep(0.0, _335._m7.w, fast::min(_13202.x, _13202.y)));
                            _16280++;
                            continue;
                        }
                        _16282 = 1.0 - exp(-(((_16281 * 0.375) * distance(_13024.xy, _3506._m0.xy)) / _335._m7.w));
                        break;
                    } while(false);
                    _16283 = _335._m6.w * fast::max(_16279, _16282);
                    break;
                } while(false);
                float _16290;
                if ((_1038._m13 & 16777216) == 16777216)
                {
                    _16290 = 1.0 - smoothstep(_1038._m23, _1038._m24, _3516);
                }
                else
                {
                    _16290 = 1.0;
                }
                if ((_1038._m13 & 67108864) == 67108864)
                {
                    float3 _12858 = mix(_3853.xyz, _335._m6.xyz, float3(_12963));
                    float4 _15970;
                    _15970.x = _12858.x;
                    _15970.y = _12858.y;
                    _15970.z = _12858.z;
                    float3 _13242 = fast::normalize(_3506._m0 + _13023);
                    float4 _13276 = _908.sample(_908Smplr, float3(-_13242.x, _13242.yz));
                    float _13299 = fast::max(dot(_13242, _335._m31.xyz), 0.0);
                    float _13303 = 1.0 - abs(_13242.z);
                    float _16296;
                    do
                    {
                        if (_335._m7.z <= 0.0)
                        {
                            _16296 = 0.0;
                            break;
                        }
                        float3 _13358 = fast::normalize(_13242);
                        float _13360 = _13358.z;
                        float _16295;
                        if (_13360 > 0.0)
                        {
                            _16295 = fast::clamp((fast::max(_335._m35 - _12976, 0.0) + (_335._m37 * exp((-fast::max(fast::max(_12976, _335._m35) - _335._m35, 0.0)) / _335._m37))) / (_13360 * _335._m7.y), 0.0, 1.0);
                        }
                        else
                        {
                            _16295 = 1.0;
                        }
                        _16296 = (_12949 * (1.0 - smoothstep(0.0, _335._m7.z, _13360))) * mix(_16295, 1.0, _335._m36);
                        break;
                    } while(false);
                    _16301 = float4(mix(_15970.xyz, mix((_13276.xyz * _335._m30.xyz) + (_335._m33.xyz * ((((((_13299 * _13299) * _13299) * _13299) * _13303) * _13303) + (0.5 * powr(_13299, 64.0)))), _335._m6.xyz, float3(fast::max(_16296, _335._m6.w * _335._m30.w))), float3(_16283)), _3853.w * _16290);
                    break;
                }
                float4 _16302;
                if (_1038._m25 < 0.0)
                {
                    if (_16290 < 0.5)
                    {
                        discard_fragment();
                    }
                    float3 _12899 = mix(_3853.xyz, _335._m6.xyz, float3(_12963));
                    float4 _15992 = _3853;
                    _15992.x = _12899.x;
                    _15992.y = _12899.y;
                    _15992.z = _12899.z;
                    float3 _13443 = fast::normalize(_3506._m0 + _13023);
                    float4 _13477 = _908.sample(_908Smplr, float3(-_13443.x, _13443.yz));
                    float _13500 = fast::max(dot(_13443, _335._m31.xyz), 0.0);
                    float _13504 = 1.0 - abs(_13443.z);
                    float _16292;
                    do
                    {
                        if (_335._m7.z <= 0.0)
                        {
                            _16292 = 0.0;
                            break;
                        }
                        float3 _13559 = fast::normalize(_13443);
                        float _13561 = _13559.z;
                        float _16291;
                        if (_13561 > 0.0)
                        {
                            _16291 = fast::clamp((fast::max(_335._m35 - _12976, 0.0) + (_335._m37 * exp((-fast::max(fast::max(_12976, _335._m35) - _335._m35, 0.0)) / _335._m37))) / (_13561 * _335._m7.y), 0.0, 1.0);
                        }
                        else
                        {
                            _16291 = 1.0;
                        }
                        _16292 = (_12949 * (1.0 - smoothstep(0.0, _335._m7.z, _13561))) * mix(_16291, 1.0, _335._m36);
                        break;
                    } while(false);
                    float3 _12912 = mix(_15992.xyz, mix((_13477.xyz * _335._m30.xyz) + (_335._m33.xyz * ((((((_13500 * _13500) * _13500) * _13500) * _13504) * _13504) + (0.5 * powr(_13500, 64.0)))), _335._m6.xyz, float3(fast::max(_16292, _335._m6.w * _335._m30.w))), float3(_16283));
                    float4 _16005 = _15992;
                    _16005.x = _12912.x;
                    _16005.y = _12912.y;
                    _16005.z = _12912.z;
                    _16302 = _16005;
                }
                else
                {
                    _16302 = mix(float4(_1038._m25, _1038._m25, _1038._m25, _1038._m26), _3853, float4(((1.0 - _12963) * (1.0 - _16283)) * _16290));
                }
                _16301 = _16302;
                break;
            } while(false);
            out.m_3500 = _16301;
        }
        if (_335._m26 == 1)
        {
            float3 _17023;
            do
            {
                int3 _13688 = clamp(int3(floor(((_3506._m0 - _335._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_335._m5._m3.xyz) - int3(1));
                int _13715 = (((((_13688.z * int(_335._m5._m3.y)) + _13688.y) * int(_335._m5._m3.x)) + _13688.x) * 2) + 1;
                if (_1357._m0[_13715] < 3)
                {
                    _17023 = float3(0.0, 0.20000000298023223876953125, 1.0);
                    break;
                }
                else
                {
                    if (_1357._m0[_13715] < 6)
                    {
                        _17023 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                        break;
                    }
                    else
                    {
                        if (_1357._m0[_13715] < 9)
                        {
                            _17023 = float3(1.0, 0.60000002384185791015625, 0.0);
                            break;
                        }
                    }
                }
                _17023 = float3(1.0, 0.100000001490116119384765625, 0.0);
                break;
            } while(false);
            out.m_3500.x = _17023.x;
            out.m_3500.y = _17023.y;
            out.m_3500.z = _17023.z;
        }
        break;
    } while(false);
    return out;
}


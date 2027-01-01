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

struct _327
{
    float4 _m0;
    float4 _m1;
    float4 _m2;
    float4 _m3;
};

struct _332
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

struct _334
{
    int4 _m0;
    float4x4 _m1;
    float4x4 _m2;
    float4x4 _m3;
    float4x4 _m4;
    _327 _m5;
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
    _332 _m29[2];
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

struct _1037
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
    float _m31;
    int _m32;
    float4 _m33[2];
    float4 _m34[3];
};

struct _1387
{
    int _m0[1];
};

struct _1404
{
    int _m0[1];
};

struct _2848
{
    float4 _m0;
    float4 _m1;
    float2 _m2;
};

struct _2850
{
    int _m0;
    _2848 _m1[1];
};

struct _2880
{
    int _m0;
    _2848 _m1[1];
};

struct _2887
{
    uint4 _m0[4];
    float _m1;
};

constant float _15711 = {};
constant float3 _15720 = {};
constant float4 _15745 = {};
constant float4 _17647 = {};

constant spvUnsafeArray<float2, 16> _2467 = spvUnsafeArray<float2, 16>({ float2(0.2770744860172271728515625, 0.69514548778533935546875), float2(-0.59327852725982666015625, -0.1203283965587615966796875), float2(0.449474990367889404296875, 0.246909797191619873046875), float2(-0.1460638940334320068359375, -0.5679666996002197265625), float2(0.64004981517791748046875, -0.407194793224334716796875), float2(-0.3631913959980010986328125, 0.79357779026031494140625), float2(0.124885700643062591552734375, -0.897523820400238037109375), float2(-0.7720317840576171875, 0.443845808506011962890625), float2(0.88518059253692626953125, 0.1653372943401336669921875), float2(-0.52380120754241943359375, -0.726029574871063232421875), float2(0.3642682135105133056640625, 0.596805393695831298828125), float2(-0.833170115947723388671875, -0.33283460140228271484375), float2(0.552725970745086669921875, -0.698580920696258544921875), float2(-0.24071229994297027587890625, 0.3153156936168670654296875), float2(0.72694051265716552734375, -0.14306400716304779052734375), float2(-0.64446747303009033203125, 0.64446747303009033203125) });

struct main0_out
{
    float4 m_3483 [[color(0)]];
    float m_3442 [[color(1)]];
};

struct main0_in
{
    float3 m_3489_m0 [[user(locn0)]];
    float3 m_3489_m1 [[user(locn1)]];
    float3 m_3489_m2 [[user(locn2)]];
    float3 m_3489_m3 [[user(locn3)]];
    float3 m_3489_m4 [[user(locn4)]];
    float3 m_3489_m5 [[user(locn5)]];
    float2 m_3489_m6 [[user(locn6)]];
    float3 m_3489_m7 [[user(locn7)]];
    float4 m_3489_m8 [[user(locn8)]];
    float3 m_3489_m9 [[user(locn9)]];
    float3 m_3489_m10 [[user(locn10)]];
    float m_3489_m11 [[user(locn11)]];
    float m_3447 [[user(locn12), flat]];
    float m_3431 [[user(locn13)]];
};

fragment main0_out main0(main0_in in [[stage_in]], constant _334& _336 [[buffer(0)]], constant _2887& _2889 [[buffer(1)]], constant _1037& _1039 [[buffer(2)]], const device _2850& _2852 [[buffer(3)]], const device _2880& _2882 [[buffer(4)]], const device _1387& _1389 [[buffer(5)]], const device _1404& _1406 [[buffer(6)]], texture2d_array<float> _1014 [[texture(0)]], depth2d<float> _2200 [[texture(1)]], depth2d<float> _2211 [[texture(2)]], depth2d<float> _2222 [[texture(3)]], depth2d<float> _2233 [[texture(4)]], depth2d<float> _2244 [[texture(5)]], depth2d<float> _2251 [[texture(6)]], texture3d<float> _1463 [[texture(7)]], texture3d<float> _1478 [[texture(8)]], texturecube<float> _909 [[texture(9)]], texture2d<float> _1176 [[texture(10)]], texture2d<float> _1180 [[texture(11)]], depth2d_array<float> _1770 [[texture(12)]], texture2d<float> _1655 [[texture(13)]], sampler _1014Smplr [[sampler(0)]], sampler _2200Smplr [[sampler(1)]], sampler _2211Smplr [[sampler(2)]], sampler _2222Smplr [[sampler(3)]], sampler _2233Smplr [[sampler(4)]], sampler _2244Smplr [[sampler(5)]], sampler _2251Smplr [[sampler(6)]], sampler _1463Smplr [[sampler(7)]], sampler _1478Smplr [[sampler(8)]], sampler _909Smplr [[sampler(9)]], sampler _1176Smplr [[sampler(10)]], sampler _1180Smplr [[sampler(11)]], sampler _1770Smplr [[sampler(12)]], sampler _1655Smplr [[sampler(13)]], float4 gl_FragCoord [[position]])
{
    main0_out out = {};
    _259 _3489 = {};
    _3489._m0 = in.m_3489_m0;
    _3489._m1 = in.m_3489_m1;
    _3489._m2 = in.m_3489_m2;
    _3489._m3 = in.m_3489_m3;
    _3489._m4 = in.m_3489_m4;
    _3489._m5 = in.m_3489_m5;
    _3489._m6 = in.m_3489_m6;
    _3489._m7 = in.m_3489_m7;
    _3489._m8 = in.m_3489_m8;
    _3489._m9 = in.m_3489_m9;
    _3489._m10 = in.m_3489_m10;
    _3489._m11 = in.m_3489_m11;
    do
    {
        out.m_3442 = gl_FragCoord.z;
        bool _3449 = in.m_3447 > 0.0;
        bool _3458;
        if (_3449)
        {
            _3458 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy, float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) < in.m_3447;
        }
        else
        {
            _3458 = _3449;
        }
        if (_3458)
        {
            discard_fragment();
        }
        bool _3463 = in.m_3447 < 0.0;
        bool _3473;
        if (_3463)
        {
            _3473 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy, float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) >= (1.0 + in.m_3447);
        }
        else
        {
            _3473 = _3463;
        }
        if (_3473)
        {
            discard_fragment();
        }
        if (_336._m25 != 0)
        {
            out.m_3483 = float4(1.0);
            break;
        }
        float3 _3494 = fast::normalize(-_3489._m2);
        float _3499 = length(_3489._m2);
        bool _3509 = _1039._m14 == 0;
        if (_3509)
        {
            float3 _3964 = float3(_3489._m6, 0.0);
            float4 _3965 = _1014.sample(_1014Smplr, _3964.xy, uint(rint(_3964.z)));
            if ((_1039._m7 & 1024) == 1024)
            {
                if (_3965.w < _1039._m8)
                {
                    discard_fragment();
                }
            }
            float4 _16489;
            do
            {
                if (int3(_1014.get_width(), _1014.get_height(), _1014.get_array_size()).z < 4)
                {
                    _16489 = float4(0.0);
                    break;
                }
                float3 _3982 = float3(_3489._m6, 3.0);
                _16489 = _1014.sample(_1014Smplr, _3982.xy, uint(rint(_3982.z)));
                break;
            } while(false);
            float3 _3544 = _3965.xyz * (1.0 - _16489.w);
            _3965.x = _3544.x;
            _3965.y = _3544.y;
            _3965.z = _3544.z;
            float3 _3563 = _3965.xyz + ((_1039._m34[0] * _16489.x).xyz * _16489.w);
            float4 _15080 = _3965;
            _15080.x = _3563.x;
            _15080.y = _3563.y;
            _15080.z = _3563.z;
            float3 _3582 = _15080.xyz + ((_1039._m34[1] * _16489.y).xyz * _16489.w);
            float4 _15088 = _15080;
            _15088.x = _3582.x;
            _15088.y = _3582.y;
            _15088.z = _3582.z;
            float3 _3601 = _15088.xyz + ((_1039._m34[2] * _16489.z).xyz * _16489.w);
            float4 _15096 = _15088;
            _15096.x = _3601.x;
            _15096.y = _3601.y;
            _15096.z = _3601.z;
            float4 _16494;
            if (_336._m26 == 2)
            {
                float3 _16492;
                do
                {
                    int3 _4045 = clamp(int3(floor(((_3489._m0 - _336._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_336._m5._m3.xyz) - int3(1));
                    int _4072 = (((((_4045.z * int(_336._m5._m3.y)) + _4045.y) * int(_336._m5._m3.x)) + _4045.x) * 2) + 1;
                    if (_1389._m0[_4072] < 3)
                    {
                        _16492 = float3(0.0, 0.20000000298023223876953125, 1.0);
                        break;
                    }
                    else
                    {
                        if (_1389._m0[_4072] < 6)
                        {
                            _16492 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                            break;
                        }
                        else
                        {
                            if (_1389._m0[_4072] < 9)
                            {
                                _16492 = float3(1.0, 0.60000002384185791015625, 0.0);
                                break;
                            }
                        }
                    }
                    _16492 = float3(1.0, 0.100000001490116119384765625, 0.0);
                    break;
                } while(false);
                float3 _3994 = _16492 * (0.5 + dot(_15096.xyz, float3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625)));
                float4 _15105 = _15096;
                _15105.x = _3994.x;
                _15105.y = _3994.y;
                _15105.z = _3994.z;
                _16494 = _15105;
            }
            else
            {
                _16494 = _15096;
            }
            out.m_3483 = _16494 * _3489._m8;
            float _4109 = fast::clamp((_3499 - _336._m17) * 0.0078125, 0.0, 1.0);
            float3 _16632;
            float3 _16633;
            float3 _16638;
            float4 _16653;
            float3 _16657;
            if (_4109 < 1.0)
            {
                float4 _16560;
                float3 _16561;
                if ((_1039._m14 & 131072) == 131072)
                {
                    _16561 = fast::normalize(_3489._m3);
                    _16560 = float4(_16494.xyz, powr(1.0 + _1039._m11, 4.0));
                }
                else
                {
                    float3 _4241 = float3(_3489._m6, 1.0);
                    float3 _4252 = float3(_1039._m9, _1039._m9, 1.0);
                    float3 _4277 = float3(_3489._m6, 2.0);
                    float4 _4278 = _1014.sample(_1014Smplr, _4277.xy, uint(rint(_4277.z)));
                    float3 _4283 = _4278.xyz * _1039._m10;
                    float4 _15111;
                    _15111.x = _4283.x;
                    _15111.y = _4283.y;
                    _15111.z = _4283.z;
                    float2 _4310;
                    _4310.x = _1014.calculate_clamped_lod(_1014Smplr, _3489._m6);
                    _4310.y = _1014.calculate_unclamped_lod(_1014Smplr, _3489._m6);
                    float _4332 = powr(1.0 + (_1039._m11 * _4278.w), 4.0);
                    _16561 = fast::normalize(float3x3(_3489._m4, _3489._m5, _3489._m3) * (((_1014.sample(_1014Smplr, _4241.xy, uint(rint(_4241.z))).xyz * 2.0) - float3(1.0)) * _4252));
                    _16560 = float4(_15111.xyz * powr((_4332 + 8.0) / (powr(1.0 + _1039._m11, 4.0) + 8.0), 0.4545454680919647216796875), _4332 * fast::min(1.0 / (1.0 + (_4332 * ((1.0 / fast::clamp(length(((_1014.sample(_1014Smplr, _4241.xy, uint(rint(_4241.z)), level(0.0)).xyz * 2.0) - float3(1.0)) * _4252), 0.0, 1.0)) - 1.0))), 1.0 / (1.0 + (_4332 * ((1.0 / fast::clamp(length(((_1014.sample(_1014Smplr, _4241.xy, uint(rint(_4241.z)), level(fast::max(1.0, _4310.x))).xyz * 2.0) - float3(1.0)) * _4252), 0.0, 1.0)) - 1.0)))));
                }
                float3 _4403 = powr(fast::max(_16560.xyz, float3(0.0)), float3(2.2000000476837158203125));
                float4 _15126 = _16560;
                _15126.x = _4403.x;
                _15126.y = _4403.y;
                _15126.z = _4403.z;
                float _4411 = fract(sin(dot(_3489._m0, float3(12.98980045318603515625, 78.233001708984375, 45.16400146484375))) * 43758.546875) * 6.28318500518798828125;
                float _4121 = sin(_4411);
                float _4123 = cos(_4411);
                float3 _4526 = fast::normalize(_3489._m1);
                float _4547 = 0.5 * _4526.z;
                float4 _4585 = _1478.sample(_1478Smplr, _3489._m7);
                float4 _4592 = _1478.sample(_1478Smplr, _3489._m7);
                float _4557 = fast::max(0.25, _4585.y) * (1.0 - (_4592.x * _336._m16));
                float3 _16563;
                _16563 = float3(0.0);
                for (int _16562 = 0; _16562 < _336._m27; )
                {
                    float3 _4645 = (_336._m29[_16562]._m1.xyz * _336._m29[_16562]._m1.w) * _336._m13;
                    _16563 += (powr(fast::max(mix(float3(dot(_4645, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _4645, float3(_336._m14)), float3(0.0)), float3(2.2000000476837158203125)) * fast::max(_336._m29[_16562]._m0.z, 0.0));
                    _16562++;
                    continue;
                }
                float3 _4580 = (powr(fast::max((powr(float3(2.0) + _909.sample(_909Smplr, _4526, level(6.0)).xyz, float3(2.0)) * float3(_336._m12)) * _4557, float3(0.0)), float3(2.2000000476837158203125)) * mix(0.5, 1.0, 0.5 + _4547)) + (((_16563 * float3(0.1500000059604644775390625, 0.1599999964237213134765625, 0.0900000035762786865234375)) * powr(fast::max(float3(_4557), float3(0.0)), float3(2.2000000476837158203125))) * (0.5 - _4547));
                float3 _16575;
                float3 _16578;
                if (_336._m23 == 0)
                {
                    int3 _4686 = clamp(int3(floor(((_3489._m0 - _336._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_336._m5._m3.xyz) - int3(1));
                    int _4707 = ((((_4686.z * int(_336._m5._m3.y)) + _4686.y) * int(_336._m5._m3.x)) + _4686.x) * 2;
                    int _4713 = _4707 + 1;
                    float3 _16576;
                    float3 _16579;
                    _16579 = float3(0.0);
                    _16576 = float3(0.0);
                    float3 _17186;
                    float3 _17187;
                    for (int _16564 = 0; _16564 < _1389._m0[_4713]; _16579 = _17187, _16576 = _17186, _16564++)
                    {
                        int _4456 = _1389._m0[_4707] + _16564;
                        do
                        {
                            float3 _4750 = _2852._m1[_1406._m0[_4456]]._m0.xyz - _3489._m0;
                            float _4759 = fast::clamp(1.0 - (length(_4750) / _2852._m1[_1406._m0[_4456]]._m0.w), 0.0, 1.0);
                            if (_4759 <= 0.0)
                            {
                                _17187 = _16579;
                                _17186 = _16576;
                                break;
                            }
                            float3 _4773 = fast::normalize(_336._m2 * float4(_4750, 0.0)).xyz;
                            float _4788 = dot(_4773, _16561);
                            float _17034;
                            if ((((_1039._m7 & 112) != int(0u)) || ((_1039._m7 & 8) != int(0u))) || (_1039._m14 != 0))
                            {
                                _17034 = abs(_4788);
                            }
                            else
                            {
                                _17034 = fast::max(0.0, _4788);
                            }
                            if ((_4759 * _17034) <= 0.0)
                            {
                                _17187 = _16579;
                                _17186 = _16576;
                                break;
                            }
                            float3 _4860 = (_2852._m1[_1406._m0[_4456]]._m1.xyz * _2852._m1[_1406._m0[_4456]]._m1.w) * _336._m13;
                            float3 _4873 = powr(fast::max(mix(float3(dot(_4860, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _4860, float3(_336._m14)) * _4759, float3(0.0)), float3(2.2000000476837158203125));
                            float _17092;
                            do
                            {
                                if (_2852._m1[_1406._m0[_4456]]._m2.x < 0.0)
                                {
                                    _17092 = 1.0;
                                    break;
                                }
                                float2 _4936 = float2(int2(_2200.get_width(), _2200.get_height()));
                                float2 _4943 = _2852._m1[_1406._m0[_4456]]._m2 / _4936;
                                float3 _4953 = _3489._m0 - _2852._m1[_1406._m0[_4456]]._m0.xyz;
                                float _4965 = ((_2852._m1[_1406._m0[_4456]]._m0.w * 3.0) * (length(_4953) / _2852._m1[_1406._m0[_4456]]._m0.w)) * 0.004999999888241291046142578125;
                                float3 _4987 = (_3489._m0 + ((_3489._m1 * _4965) * (1.0 - fast::max(dot(_3489._m1, fast::normalize(-_4953)), 0.0)))) - _2852._m1[_1406._m0[_4456]]._m0.xyz;
                                float _4993 = length(_4987) / _2852._m1[_1406._m0[_4456]]._m0.w;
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
                                int _17037;
                                if (_5137)
                                {
                                    _17037 = (_4987.x > 0.0) ? 0 : 1;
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
                                    int _17039;
                                    if (_5171)
                                    {
                                        _17039 = (_4987.y > 0.0) ? 2 : 3;
                                    }
                                    else
                                    {
                                        _17039 = (_4987.z > 0.0) ? 4 : 5;
                                    }
                                    _17037 = _17039;
                                }
                                float3 _17042;
                                float3 _17047;
                                if (_17037 == 0)
                                {
                                    _17047 = float3(0.0, -1.0, 0.0);
                                    _17042 = float3(0.0, 0.0, -1.0);
                                }
                                else
                                {
                                    float3 _17043;
                                    float3 _17048;
                                    if (_17037 == 1)
                                    {
                                        _17048 = float3(0.0, -1.0, 0.0);
                                        _17043 = float3(0.0, 0.0, 1.0);
                                    }
                                    else
                                    {
                                        float3 _17044;
                                        float3 _17049;
                                        if (_17037 == 2)
                                        {
                                            _17049 = float3(0.0, 0.0, 1.0);
                                            _17044 = float3(1.0, 0.0, 0.0);
                                        }
                                        else
                                        {
                                            bool _5235 = _17037 == 3;
                                            float3 _17045;
                                            if (_5235)
                                            {
                                                _17045 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                _17045 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_17037 == 4));
                                            }
                                            _17049 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_5235));
                                            _17044 = _17045;
                                        }
                                        _17048 = _17049;
                                        _17043 = _17044;
                                    }
                                    _17047 = _17048;
                                    _17042 = _17043;
                                }
                                float2 _5005 = float2(0.5) / _4936;
                                float2 _5008 = _4943 + _5005;
                                float2 _5014 = (_4943 + float2(0.03125)) - _5005;
                                float _5021 = _4759 * fast::clamp(1.0 - (_3499 * 0.00048828125), 0.0, 1.0);
                                int _17052;
                                if (_5021 > 0.300000011920928955078125)
                                {
                                    _17052 = 1;
                                }
                                else
                                {
                                    _17052 = (_5021 > 0.100000001490116119384765625) ? 2 : 4;
                                }
                                int _5034 = max(1, (_336._m18 / _17052));
                                float _17054;
                                _17054 = 0.0;
                                float _5108;
                                for (int _17053 = 0; _17053 < _5034; _17054 = _5108, _17053++)
                                {
                                    float3 _5080 = _4987 + (((_17042 * ((_4123 * _2467[_17053].x) - (_4121 * _2467[_17053].y))) - (_17047 * ((_4121 * _2467[_17053].x) + (_4123 * _2467[_17053].y)))) * _4965);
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
                                    float _17055;
                                    float _17060;
                                    float _17065;
                                    int _17070;
                                    if (_5265)
                                    {
                                        bool _5271 = _5080.x > 0.0;
                                        float _17056;
                                        if (_5271)
                                        {
                                            _17056 = -_5080.z;
                                        }
                                        else
                                        {
                                            _17056 = _5080.z;
                                        }
                                        _17070 = _5271 ? 0 : 1;
                                        _17065 = _5254;
                                        _17060 = -_5080.y;
                                        _17055 = _17056;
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
                                        float _17057;
                                        float _17062;
                                        float _17067;
                                        int _17072;
                                        if (_5299)
                                        {
                                            bool _5305 = _5080.y > 0.0;
                                            float _17063;
                                            if (_5305)
                                            {
                                                _17063 = _5080.z;
                                            }
                                            else
                                            {
                                                _17063 = -_5080.z;
                                            }
                                            _17072 = _5305 ? 2 : 3;
                                            _17067 = _5256;
                                            _17062 = _17063;
                                            _17057 = _5080.x;
                                        }
                                        else
                                        {
                                            bool _5323 = _5080.z > 0.0;
                                            float _17059;
                                            if (_5323)
                                            {
                                                _17059 = _5080.x;
                                            }
                                            else
                                            {
                                                _17059 = -_5080.x;
                                            }
                                            _17072 = _5323 ? 4 : 5;
                                            _17067 = _5252.z;
                                            _17062 = -_5080.y;
                                            _17057 = _17059;
                                        }
                                        _17070 = _17072;
                                        _17065 = _17067;
                                        _17060 = _17062;
                                        _17055 = _17057;
                                    }
                                    float2 _5348 = (float2(_17055, _17060) / float2(2.0 * _17065)) + float2(0.5);
                                    _5348.y = 1.0 - _5348.y;
                                    float3 _5104 = float3(fast::clamp(_4943 + (_5348 * float2(0.03125)), _5008, _5014), _4993);
                                    float _17075;
                                    do
                                    {
                                        if (_17070 == 0)
                                        {
                                            _17075 = _2200.sample_compare(_2200Smplr, _5104.xy, _4993);
                                            break;
                                        }
                                        else
                                        {
                                            if (_17070 == 1)
                                            {
                                                _17075 = _2211.sample_compare(_2211Smplr, _5104.xy, _4993);
                                                break;
                                            }
                                            else
                                            {
                                                if (_17070 == 2)
                                                {
                                                    _17075 = _2222.sample_compare(_2222Smplr, _5104.xy, _4993);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_17070 == 3)
                                                    {
                                                        _17075 = _2233.sample_compare(_2233Smplr, _5104.xy, _4993);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_17070 == 4)
                                                        {
                                                            _17075 = _2244.sample_compare(_2244Smplr, _5104.xy, _4993);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            _17075 = _2251.sample_compare(_2251Smplr, _5104.xy, _4993);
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
                                    _5108 = _17054 + _17075;
                                }
                                _17092 = _17054 / float(_5034);
                                break;
                            } while(false);
                            if (_17092 <= 0.0)
                            {
                                _17187 = _16579;
                                _17186 = _16576;
                                break;
                            }
                            _17187 = _16579 + ((_4873 * _17034) * _17092);
                            _17186 = _16576 + (((_4873 * _17092) * _15126.xyz) * powr(fast::max(0.0, dot(fast::normalize(_4773 + _3494), _16561)), _16560.w));
                            break;
                        } while(false);
                    }
                    _16578 = _16579;
                    _16575 = _16576;
                }
                else
                {
                    _16578 = float3(0.0);
                    _16575 = float3(0.0);
                }
                float3 _16574;
                float3 _16577;
                _16577 = _16578;
                _16574 = _16575;
                spvUnsafeArray<uint4, 4> _4424;
                float3 _17379;
                float3 _17380;
                for (int _16565 = 0; _16565 < _2882._m0; _16577 = _17380, _16574 = _17379, _16565++)
                {
                    _4424[0] = _2889._m0[0u];
                    _4424[1] = _2889._m0[1u];
                    _4424[2] = _2889._m0[2u];
                    _4424[3] = _2889._m0[3u];
                    if ((_4424[_16565 >> 7][(_16565 >> 5) & 3] & (1u << uint(_16565 & 31))) != 0u)
                    {
                        float3 _17006;
                        float3 _17007;
                        do
                        {
                            float3 _5474 = _2882._m1[_16565]._m0.xyz - _3489._m0;
                            float _5483 = fast::clamp(1.0 - (length(_5474) / _2882._m1[_16565]._m0.w), 0.0, 1.0);
                            if (_5483 <= 0.0)
                            {
                                _17007 = _16577;
                                _17006 = _16574;
                                break;
                            }
                            float3 _5497 = fast::normalize(_336._m2 * float4(_5474, 0.0)).xyz;
                            float _5512 = dot(_5497, _16561);
                            float _16854;
                            if ((((_1039._m7 & 112) != int(0u)) || ((_1039._m7 & 8) != int(0u))) || (_1039._m14 != 0))
                            {
                                _16854 = abs(_5512);
                            }
                            else
                            {
                                _16854 = fast::max(0.0, _5512);
                            }
                            if ((_5483 * _16854) <= 0.0)
                            {
                                _17007 = _16577;
                                _17006 = _16574;
                                break;
                            }
                            float3 _5584 = (_2882._m1[_16565]._m1.xyz * _2882._m1[_16565]._m1.w) * _336._m13;
                            float3 _5597 = powr(fast::max(mix(float3(dot(_5584, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _5584, float3(_336._m14)) * _5483, float3(0.0)), float3(2.2000000476837158203125));
                            float _16912;
                            do
                            {
                                if (_2882._m1[_16565]._m2.x < 0.0)
                                {
                                    _16912 = 1.0;
                                    break;
                                }
                                float2 _5660 = float2(int2(_2200.get_width(), _2200.get_height()));
                                float2 _5667 = _2882._m1[_16565]._m2 / _5660;
                                float3 _5677 = _3489._m0 - _2882._m1[_16565]._m0.xyz;
                                float _5689 = ((_2882._m1[_16565]._m0.w * 3.0) * (length(_5677) / _2882._m1[_16565]._m0.w)) * 0.004999999888241291046142578125;
                                float3 _5711 = (_3489._m0 + ((_3489._m1 * _5689) * (1.0 - fast::max(dot(_3489._m1, fast::normalize(-_5677)), 0.0)))) - _2882._m1[_16565]._m0.xyz;
                                float _5717 = length(_5711) / _2882._m1[_16565]._m0.w;
                                float3 _5848 = abs(_5711);
                                float _5850 = _5848.x;
                                float _5852 = _5848.y;
                                bool _5853 = _5850 >= _5852;
                                bool _5861;
                                if (_5853)
                                {
                                    _5861 = _5850 >= _5848.z;
                                }
                                else
                                {
                                    _5861 = _5853;
                                }
                                int _16857;
                                if (_5861)
                                {
                                    _16857 = (_5711.x > 0.0) ? 0 : 1;
                                }
                                else
                                {
                                    bool _5887 = _5852 >= _5850;
                                    bool _5895;
                                    if (_5887)
                                    {
                                        _5895 = _5852 >= _5848.z;
                                    }
                                    else
                                    {
                                        _5895 = _5887;
                                    }
                                    int _16859;
                                    if (_5895)
                                    {
                                        _16859 = (_5711.y > 0.0) ? 2 : 3;
                                    }
                                    else
                                    {
                                        _16859 = (_5711.z > 0.0) ? 4 : 5;
                                    }
                                    _16857 = _16859;
                                }
                                float3 _16862;
                                float3 _16867;
                                if (_16857 == 0)
                                {
                                    _16867 = float3(0.0, -1.0, 0.0);
                                    _16862 = float3(0.0, 0.0, -1.0);
                                }
                                else
                                {
                                    float3 _16863;
                                    float3 _16868;
                                    if (_16857 == 1)
                                    {
                                        _16868 = float3(0.0, -1.0, 0.0);
                                        _16863 = float3(0.0, 0.0, 1.0);
                                    }
                                    else
                                    {
                                        float3 _16864;
                                        float3 _16869;
                                        if (_16857 == 2)
                                        {
                                            _16869 = float3(0.0, 0.0, 1.0);
                                            _16864 = float3(1.0, 0.0, 0.0);
                                        }
                                        else
                                        {
                                            bool _5959 = _16857 == 3;
                                            float3 _16865;
                                            if (_5959)
                                            {
                                                _16865 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                _16865 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_16857 == 4));
                                            }
                                            _16869 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_5959));
                                            _16864 = _16865;
                                        }
                                        _16868 = _16869;
                                        _16863 = _16864;
                                    }
                                    _16867 = _16868;
                                    _16862 = _16863;
                                }
                                float2 _5729 = float2(0.5) / _5660;
                                float2 _5732 = _5667 + _5729;
                                float2 _5738 = (_5667 + float2(0.03125)) - _5729;
                                float _5745 = _5483 * fast::clamp(1.0 - (_3499 * 0.00048828125), 0.0, 1.0);
                                int _16872;
                                if (_5745 > 0.300000011920928955078125)
                                {
                                    _16872 = 1;
                                }
                                else
                                {
                                    _16872 = (_5745 > 0.100000001490116119384765625) ? 2 : 4;
                                }
                                int _5758 = max(1, (_336._m18 / _16872));
                                float _16874;
                                _16874 = 0.0;
                                float _5832;
                                for (int _16873 = 0; _16873 < _5758; _16874 = _5832, _16873++)
                                {
                                    float3 _5804 = _5711 + (((_16862 * ((_4123 * _2467[_16873].x) - (_4121 * _2467[_16873].y))) - (_16867 * ((_4121 * _2467[_16873].x) + (_4123 * _2467[_16873].y)))) * _5689);
                                    float3 _5976 = abs(_5804);
                                    float _5978 = _5976.x;
                                    float _5980 = _5976.y;
                                    bool _5981 = _5978 >= _5980;
                                    bool _5989;
                                    if (_5981)
                                    {
                                        _5989 = _5978 >= _5976.z;
                                    }
                                    else
                                    {
                                        _5989 = _5981;
                                    }
                                    float _16875;
                                    float _16880;
                                    float _16885;
                                    int _16890;
                                    if (_5989)
                                    {
                                        bool _5995 = _5804.x > 0.0;
                                        float _16876;
                                        if (_5995)
                                        {
                                            _16876 = -_5804.z;
                                        }
                                        else
                                        {
                                            _16876 = _5804.z;
                                        }
                                        _16890 = _5995 ? 0 : 1;
                                        _16885 = _5978;
                                        _16880 = -_5804.y;
                                        _16875 = _16876;
                                    }
                                    else
                                    {
                                        bool _6015 = _5980 >= _5978;
                                        bool _6023;
                                        if (_6015)
                                        {
                                            _6023 = _5980 >= _5976.z;
                                        }
                                        else
                                        {
                                            _6023 = _6015;
                                        }
                                        float _16877;
                                        float _16882;
                                        float _16887;
                                        int _16892;
                                        if (_6023)
                                        {
                                            bool _6029 = _5804.y > 0.0;
                                            float _16883;
                                            if (_6029)
                                            {
                                                _16883 = _5804.z;
                                            }
                                            else
                                            {
                                                _16883 = -_5804.z;
                                            }
                                            _16892 = _6029 ? 2 : 3;
                                            _16887 = _5980;
                                            _16882 = _16883;
                                            _16877 = _5804.x;
                                        }
                                        else
                                        {
                                            bool _6047 = _5804.z > 0.0;
                                            float _16879;
                                            if (_6047)
                                            {
                                                _16879 = _5804.x;
                                            }
                                            else
                                            {
                                                _16879 = -_5804.x;
                                            }
                                            _16892 = _6047 ? 4 : 5;
                                            _16887 = _5976.z;
                                            _16882 = -_5804.y;
                                            _16877 = _16879;
                                        }
                                        _16890 = _16892;
                                        _16885 = _16887;
                                        _16880 = _16882;
                                        _16875 = _16877;
                                    }
                                    float2 _6072 = (float2(_16875, _16880) / float2(2.0 * _16885)) + float2(0.5);
                                    _6072.y = 1.0 - _6072.y;
                                    float3 _5828 = float3(fast::clamp(_5667 + (_6072 * float2(0.03125)), _5732, _5738), _5717);
                                    float _16895;
                                    do
                                    {
                                        if (_16890 == 0)
                                        {
                                            _16895 = _2200.sample_compare(_2200Smplr, _5828.xy, _5717);
                                            break;
                                        }
                                        else
                                        {
                                            if (_16890 == 1)
                                            {
                                                _16895 = _2211.sample_compare(_2211Smplr, _5828.xy, _5717);
                                                break;
                                            }
                                            else
                                            {
                                                if (_16890 == 2)
                                                {
                                                    _16895 = _2222.sample_compare(_2222Smplr, _5828.xy, _5717);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_16890 == 3)
                                                    {
                                                        _16895 = _2233.sample_compare(_2233Smplr, _5828.xy, _5717);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_16890 == 4)
                                                        {
                                                            _16895 = _2244.sample_compare(_2244Smplr, _5828.xy, _5717);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            _16895 = _2251.sample_compare(_2251Smplr, _5828.xy, _5717);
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
                                    _5832 = _16874 + _16895;
                                }
                                _16912 = _16874 / float(_5758);
                                break;
                            } while(false);
                            if (_16912 <= 0.0)
                            {
                                _17007 = _16577;
                                _17006 = _16574;
                                break;
                            }
                            _17007 = _16577 + ((_5597 * _16854) * _16912);
                            _17006 = _16574 + (((_5597 * _16912) * _15126.xyz) * powr(fast::max(0.0, dot(fast::normalize(_5497 + _3494), _16561)), _16560.w));
                            break;
                        } while(false);
                        _17380 = _17007;
                        _17379 = _17006;
                    }
                    else
                    {
                        _17380 = _16577;
                        _17379 = _16574;
                    }
                }
                float3 _16628;
                do
                {
                    float4 _6248 = _1463.sample(_1463Smplr, _3489._m7);
                    float3 _6256 = ((_6248.xyz * 2.0) - float3(1.0)) * _336._m15;
                    float _6174 = length(_6256);
                    if (_6174 == 0.0)
                    {
                        _16628 = _16577;
                        break;
                    }
                    float _6200 = _6174 * ((dot(_3489._m3, fast::normalize(float3x3(_336._m2[0].xyz, _336._m2[1].xyz, _336._m2[2].xyz) * _6256)) < (-0.25)) ? 0.25 : 1.0);
                    if (_6200 == 0.0)
                    {
                        _16628 = _16577;
                        break;
                    }
                    float3 _6216 = (_3489._m0 * 0.0500000007450580596923828125) + float3(float(_336._m11) * 0.0005000000237487256526947021484375);
                    float3 _6271 = floor(_6216);
                    float3 _6274 = _6216 - _6271;
                    float3 _6282 = (_6274 * _6274) * (float3(3.0) - (_6274 * 2.0));
                    float3 _6356 = fract(_6271 * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6365 = _6356 + float3(dot(_6356, _6356.yxz + float3(19.1900005340576171875)));
                    float _6367 = _6365.x;
                    float _6369 = _6365.y;
                    float _6372 = _6365.z;
                    float3 _6399 = fract((_6271 + float3(1.0, 0.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6408 = _6399 + float3(dot(_6399, _6399.yxz + float3(19.1900005340576171875)));
                    float _6410 = _6408.x;
                    float _6412 = _6408.y;
                    float _6415 = _6408.z;
                    float _6296 = _6282.x;
                    float3 _6442 = fract((_6271 + float3(0.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6451 = _6442 + float3(dot(_6442, _6442.yxz + float3(19.1900005340576171875)));
                    float _6453 = _6451.x;
                    float _6455 = _6451.y;
                    float _6458 = _6451.z;
                    float3 _6485 = fract((_6271 + float3(1.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6494 = _6485 + float3(dot(_6485, _6485.yxz + float3(19.1900005340576171875)));
                    float _6496 = _6494.x;
                    float _6498 = _6494.y;
                    float _6501 = _6494.z;
                    float _6314 = _6282.z;
                    float3 _6528 = fract((_6271 + float3(0.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6537 = _6528 + float3(dot(_6528, _6528.yxz + float3(19.1900005340576171875)));
                    float _6539 = _6537.x;
                    float _6541 = _6537.y;
                    float _6544 = _6537.z;
                    float3 _6571 = fract((_6271 + float3(1.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6580 = _6571 + float3(dot(_6571, _6571.yxz + float3(19.1900005340576171875)));
                    float _6582 = _6580.x;
                    float _6584 = _6580.y;
                    float _6587 = _6580.z;
                    float3 _6614 = fract((_6271 + float3(0.0, 1.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6623 = _6614 + float3(dot(_6614, _6614.yxz + float3(19.1900005340576171875)));
                    float _6625 = _6623.x;
                    float _6627 = _6623.y;
                    float _6630 = _6623.z;
                    float3 _6657 = fract((_6271 + float3(1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6666 = _6657 + float3(dot(_6657, _6657.yxz + float3(19.1900005340576171875)));
                    float _6668 = _6666.x;
                    float _6670 = _6666.y;
                    float _6673 = _6666.z;
                    float _6351 = mix(mix(mix(dot(_6274, float3(-1.0) + (fract(float3((_6367 + _6369) * _6372, (_6367 + _6372) * _6369, (_6369 + _6372) * _6367)) * 2.0)), dot(_6274 - float3(1.0, 0.0, 0.0), float3(-1.0) + (fract(float3((_6410 + _6412) * _6415, (_6410 + _6415) * _6412, (_6412 + _6415) * _6410)) * 2.0)), _6296), mix(dot(_6274 - float3(0.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_6453 + _6455) * _6458, (_6453 + _6458) * _6455, (_6455 + _6458) * _6453)) * 2.0)), dot(_6274 - float3(1.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_6496 + _6498) * _6501, (_6496 + _6501) * _6498, (_6498 + _6501) * _6496)) * 2.0)), _6296), _6314), mix(mix(dot(_6274 - float3(0.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_6539 + _6541) * _6544, (_6539 + _6544) * _6541, (_6541 + _6544) * _6539)) * 2.0)), dot(_6274 - float3(1.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_6582 + _6584) * _6587, (_6582 + _6587) * _6584, (_6584 + _6587) * _6582)) * 2.0)), _6296), mix(dot(_6274 - float3(0.0, 1.0, 1.0), float3(-1.0) + (fract(float3((_6625 + _6627) * _6630, (_6625 + _6630) * _6627, (_6627 + _6630) * _6625)) * 2.0)), dot(_6274 - float3(1.0), float3(-1.0) + (fract(float3((_6668 + _6670) * _6673, (_6668 + _6673) * _6670, (_6670 + _6673) * _6668)) * 2.0)), _6296), _6314), _6282.y);
                    _16628 = _16577 + fast::max(float3(0.0), ((_4580 + _16577) * _6200) * fast::clamp(powr(1.019999980926513671875 - abs(_6351), 5.0), 0.0, 1.0));
                    break;
                } while(false);
                bool _6718 = (_1039._m7 & 112) != int(0u);
                bool _6722 = (_1039._m7 & 8) != int(0u);
                bool _6725 = _1039._m14 != 0;
                float3 _16630;
                float3 _16631;
                _16631 = _16628;
                _16630 = _16574;
                float3 _17393;
                float3 _17394;
                float _17539;
                float _16769;
                for (int _16629 = 0; _16629 < _336._m27; _16769 = _17539, _16631 = _17394, _16630 = _17393, _16629++)
                {
                    float3 _6745 = fast::normalize(_336._m2 * float4(_336._m29[_16629]._m0.xyz, 0.0)).xyz;
                    float _6749 = dot(_6745, _16561);
                    float _16737;
                    if ((_6718 || _6722) || _6725)
                    {
                        _16737 = abs(_6749);
                    }
                    else
                    {
                        _16737 = fast::max(0.0, _6749);
                    }
                    if (_16737 <= 0.0)
                    {
                        _17539 = _16769;
                        _17394 = _16631;
                        _17393 = _16630;
                        continue;
                    }
                    float _16783;
                    if (_336._m29[_16629]._m5 > 0.0)
                    {
                        float _6864 = mix(1.0, _1655.sample(_1655Smplr, (((_3489._m0.xy + (_336._m41.xy * (_336._m41.z - _3489._m0.z))) - _336._m40.xy) * _336._m40.zw), level(0.0)).x, _336._m29[_16629]._m5 * fast::clamp(1.0 - ((_3489._m0.z - _336._m41.z) * _336._m41.w), 0.0, 1.0));
                        if (_6864 <= 0.0)
                        {
                            _17539 = _16769;
                            _17394 = _16631;
                            _17393 = _16630;
                            continue;
                        }
                        _16783 = _6864;
                    }
                    else
                    {
                        _16783 = 1.0;
                    }
                    float _16764;
                    do
                    {
                        if (_336._m29[_16629]._m3 == 0)
                        {
                            _16764 = 1.0;
                            break;
                        }
                        float2 _6916 = float2(1.0) / float2(int3(_1770.get_width(), _1770.get_height(), _1770.get_array_size()).xy);
                        bool _16756;
                        float _16765;
                        int _16740 = 0;
                        for (;;)
                        {
                            if (_16740 < _336._m29[_16629]._m3)
                            {
                                int _6999 = _16740 / 4;
                                int _7001 = spvSMod(_16740, 4);
                                float4 _7017 = _336._m29[_16629]._m7[_16740] * float4(_3489._m0 + (_4526 * _336._m29[_16629]._m2[_6999][_7001]), 1.0);
                                float _7020 = _7017.x * 0.5;
                                float _7021 = _7020 + 0.5;
                                float _7024 = _7017.y * 0.5;
                                float _7025 = 0.5 - _7024;
                                float _7027 = _7017.z;
                                float3 _7028 = float3(_7021, _7025, _7027);
                                float _7044 = _6916.x * 2.0;
                                float _7045 = fast::min(fast::min(_7021, _7025), fast::min(0.5 - _7020, _7024 + 0.5)) - _7044;
                                if ((isunordered(_7045, 0.0) || _7045 < 0.0))
                                {
                                    _16740++;
                                    continue;
                                }
                                float _7093 = float(_336._m29[_16629]._m4 + _16740);
                                int _16741;
                                float _16742;
                                _16742 = 0.0;
                                _16741 = -1;
                                float _16763;
                                for (; _16741 <= 1; _16742 = _16763, _16741++)
                                {
                                    _16763 = _16742;
                                    for (int _16761 = -1; _16761 <= 1; )
                                    {
                                        float4 _7120 = float4(_7028.xy + (float2(float(_16741), float(_16761)) * _6916), _7093, _7027);
                                        _16763 += _1770.sample_compare(_1770Smplr, _7120.xy, uint(rint(_7120.z)), _7027);
                                        _16761++;
                                        continue;
                                    }
                                }
                                float _7134 = _16742 * 0.111111111938953399658203125;
                                int _7065 = _16740 + 1;
                                bool _7071 = _336._m29[_16629]._m6 > 0.0;
                                float _16743;
                                if ((_7065 == _336._m29[_16629]._m3) && _7071)
                                {
                                    _16743 = mix(1.0, _7134, fast::clamp(_7045 / _336._m29[_16629]._m6, 0.0, 1.0));
                                }
                                else
                                {
                                    _16743 = _7134;
                                }
                                float _6941 = _7045 * 10.0;
                                bool _6943 = _6941 < 1.0;
                                bool _6950;
                                if (_6943)
                                {
                                    _6950 = _7065 < _336._m29[_16629]._m3;
                                }
                                else
                                {
                                    _6950 = _6943;
                                }
                                float _16753;
                                if (_6950)
                                {
                                    float4 _7159 = _336._m29[_16629]._m7[_7065] * float4(_3489._m0 + (_4526 * _336._m29[_16629]._m2[_7065 / 4][spvSMod(_7065, 4)]), 1.0);
                                    float _7162 = _7159.x * 0.5;
                                    float _7163 = _7162 + 0.5;
                                    float _7166 = _7159.y * 0.5;
                                    float _7167 = 0.5 - _7166;
                                    float _7169 = _7159.z;
                                    float3 _7170 = float3(_7163, _7167, _7169);
                                    float _7187 = fast::min(fast::min(_7163, _7167), fast::min(0.5 - _7162, _7166 + 0.5)) - _7044;
                                    float _16754;
                                    if (_7187 >= 0.0)
                                    {
                                        float _7235 = float(_336._m29[_16629]._m4 + _7065);
                                        int _16748;
                                        float _16749;
                                        _16749 = 0.0;
                                        _16748 = -1;
                                        float _16760;
                                        for (; _16748 <= 1; _16749 = _16760, _16748++)
                                        {
                                            _16760 = _16749;
                                            for (int _16758 = -1; _16758 <= 1; )
                                            {
                                                float4 _7262 = float4(_7170.xy + (float2(float(_16748), float(_16758)) * _6916), _7235, _7169);
                                                _16760 += _1770.sample_compare(_1770Smplr, _7262.xy, uint(rint(_7262.z)), _7169);
                                                _16758++;
                                                continue;
                                            }
                                        }
                                        float _7276 = _16749 * 0.111111111938953399658203125;
                                        float _16750;
                                        if (((_16740 + 2) == _336._m29[_16629]._m3) && _7071)
                                        {
                                            _16750 = mix(1.0, _7276, fast::clamp(_7187 / _336._m29[_16629]._m6, 0.0, 1.0));
                                        }
                                        else
                                        {
                                            _16750 = _7276;
                                        }
                                        _16754 = mix(_16750, _16743, _6941);
                                    }
                                    else
                                    {
                                        float _16755;
                                        if (_7071)
                                        {
                                            _16755 = mix(1.0, _16743, _6941);
                                        }
                                        else
                                        {
                                            _16755 = _16743;
                                        }
                                        _16754 = _16755;
                                    }
                                    _16753 = _16754;
                                }
                                else
                                {
                                    _16753 = _16743;
                                }
                                _16765 = _16753;
                                _16756 = true;
                                break;
                            }
                            else
                            {
                                _16765 = _16769;
                                _16756 = false;
                                break;
                            }
                        }
                        if (_16756)
                        {
                            _16764 = _16765;
                            break;
                        }
                        _16764 = 1.0;
                        break;
                    } while(false);
                    float _6791 = _16783 * _16764;
                    if (_6791 <= 0.0)
                    {
                        _17539 = _16764;
                        _17394 = _16631;
                        _17393 = _16630;
                        continue;
                    }
                    float3 _7296 = (_336._m29[_16629]._m1.xyz * _336._m29[_16629]._m1.w) * _336._m13;
                    float3 _7309 = powr(fast::max(mix(float3(dot(_7296, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _7296, float3(_336._m14)), float3(0.0)), float3(2.2000000476837158203125));
                    _17539 = _16764;
                    _17394 = _16631 + ((_7309 * _16737) * _6791);
                    _17393 = _16630 + (((_7309 * _6791) * _15126.xyz) * powr(fast::max(0.0, dot(fast::normalize(_6745 + _3494), _16561)), _16560.w));
                }
                _16657 = _16561;
                _16653 = _15126;
                _16638 = _16630;
                _16633 = _16631;
                _16632 = _4580;
            }
            else
            {
                _16657 = _15720;
                _16653 = _15745;
                _16638 = float3(0.0);
                _16633 = float3(0.0);
                _16632 = float3(0.0);
            }
            float3 _16647;
            float3 _16648;
            float3 _16649;
            if (_4109 > 0.0)
            {
                float3 _4147 = float3(_4109);
                bool _7361;
                if (_3509)
                {
                    _7361 = (_1039._m7 & 120) == 0;
                }
                else
                {
                    _7361 = _3509;
                }
                float3 _7364 = fast::normalize(_3489._m1);
                float3 _16635;
                _16635 = float3(0.0);
                float3 _17395;
                for (int _16634 = 0; _16634 < _336._m27; _16635 = _17395, _16634++)
                {
                    float _7377 = dot(_336._m29[_16634]._m0.xyz, _7364);
                    float _16715;
                    if (_7361)
                    {
                        _16715 = fast::max(0.0, _7377);
                    }
                    else
                    {
                        _16715 = abs(_7377);
                    }
                    if (_16715 <= 0.0)
                    {
                        _17395 = _16635;
                        continue;
                    }
                    float _16717;
                    if (_336._m29[_16634]._m5 > 0.0)
                    {
                        _16717 = mix(1.0, _1655.sample(_1655Smplr, (((_3489._m0.xy + (_336._m41.xy * (_336._m41.z - _3489._m0.z))) - _336._m40.xy) * _336._m40.zw), level(0.0)).x, _336._m29[_16634]._m5 * fast::clamp(1.0 - ((_3489._m0.z - _336._m41.z) * _336._m41.w), 0.0, 1.0));
                    }
                    else
                    {
                        _16717 = 1.0;
                    }
                    float _16730;
                    if (_16717 > 0.0)
                    {
                        float _16720;
                        do
                        {
                            int _7493 = _336._m29[_16634]._m3 - 1;
                            if (_7493 < 0)
                            {
                                _16720 = 1.0;
                                break;
                            }
                            float4 _7574 = _336._m29[_16634]._m7[_7493] * float4(_3489._m0 + (_7364 * _336._m29[_16634]._m2[_7493 / 4][spvSMod(_7493, 4)]), 1.0);
                            float _7577 = _7574.x * 0.5;
                            float _7578 = _7577 + 0.5;
                            float _7581 = _7574.y * 0.5;
                            float _7582 = 0.5 - _7581;
                            float _7584 = _7574.z;
                            float _7602 = fast::min(fast::min(_7578, _7582), fast::min(0.5 - _7577, _7581 + 0.5)) - ((float2(1.0) / float2(int3(_1770.get_width(), _1770.get_height(), _1770.get_array_size()).xy)).x * 2.0);
                            if ((isunordered(_7602, 0.0) || _7602 < 0.0))
                            {
                                _16720 = 1.0;
                                break;
                            }
                            float4 _7529 = float4(_7578, _7582, float(_336._m29[_16634]._m4 + _7493), _7584);
                            float _7531 = _1770.sample_compare(_1770Smplr, _7529.xy, uint(rint(_7529.z)), _7584);
                            float _16719;
                            if (_336._m29[_16634]._m6 > 0.0)
                            {
                                _16719 = mix(1.0, _7531, fast::clamp(_7602 / _336._m29[_16634]._m6, 0.0, 1.0));
                            }
                            else
                            {
                                _16719 = _7531;
                            }
                            _16720 = _16719;
                            break;
                        } while(false);
                        _16730 = _16717 * _16720;
                    }
                    else
                    {
                        _16730 = _16717;
                    }
                    float3 _7624 = (_336._m29[_16634]._m1.xyz * _336._m29[_16634]._m1.w) * _336._m13;
                    _17395 = _16635 + ((powr(fast::max(mix(float3(dot(_7624, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _7624, float3(_336._m14)), float3(0.0)), float3(2.2000000476837158203125)) * _16715) * _16730);
                }
                _16649 = mix(_16632, _3489._m9, _4147);
                _16648 = mix(_16633, _3489._m10 + _16635, _4147);
                _16647 = _16638 * (1.0 - _4109);
            }
            else
            {
                _16649 = _16632;
                _16648 = _16633;
                _16647 = _16638;
            }
            float _4087 = 1.0 - (in.m_3431 * _336._m16);
            float4 _3644 = out.m_3483;
            float3 _7658 = powr(fast::max((powr(fast::max(_3644.xyz, float3(0.0)), float3(2.2000000476837158203125)) * ((_16649 * _4087) + _16648)) + _16647, float3(0.0)), float3(0.4545454680919647216796875));
            out.m_3483.x = _7658.x;
            out.m_3483.y = _7658.y;
            out.m_3483.z = _7658.z;
            if (_1039._m31 > 0.0)
            {
                float3 _16700;
                do
                {
                    float _7689 = 1.0 - _4109;
                    if (_7689 <= 0.0)
                    {
                        _16700 = out.m_3483.xyz;
                        break;
                    }
                    float3 _7700 = float3(_3489._m6, 2.0);
                    float4 _7701 = _1014.sample(_1014Smplr, _7700.xy, uint(rint(_7700.z)));
                    float3x3 _7714 = transpose(float3x3(_336._m2[0].xyz, _336._m2[1].xyz, _336._m2[2].xyz));
                    float3 _7721 = _7714 * reflect(-_3494, _16657);
                    float _7805 = _7721.z;
                    float _7831 = fast::max(dot(_7721, _336._m31.xyz), 0.0);
                    float _7835 = 1.0 - abs(_7805);
                    float _16697;
                    do
                    {
                        if (_336._m7.z <= 0.0)
                        {
                            _16697 = 0.0;
                            break;
                        }
                        float3 _7890 = fast::normalize(_7721);
                        float _7892 = _7890.z;
                        float _16696;
                        if (_7892 > 0.0)
                        {
                            float3 _7956 = -(_7714 * _336._m2[3].xyz);
                            float _7896 = _7956.z;
                            _16696 = fast::clamp((fast::max(_336._m35 - _7896, 0.0) + (_336._m37 * exp((-fast::max(fast::max(_7896, _336._m35) - _336._m35, 0.0)) / _336._m37))) / (_7892 * _336._m7.y), 0.0, 1.0);
                        }
                        else
                        {
                            _16696 = 1.0;
                        }
                        _16697 = ((_336._m6.w * _336._m34) * (1.0 - smoothstep(0.0, _336._m7.z, _7892))) * mix(_16696, 1.0, _336._m36);
                        break;
                    } while(false);
                    float3 _16699;
                    _16699 = float3(0.0);
                    for (int _16698 = 0; _16698 < _336._m27; )
                    {
                        float3 _8020 = (_336._m29[_16698]._m1.xyz * _336._m29[_16698]._m1.w) * _336._m13;
                        _16699 += (powr(fast::max(mix(float3(dot(_8020, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _8020, float3(_336._m14)), float3(0.0)), float3(2.2000000476837158203125)) * fast::max(_336._m29[_16698]._m0.z, 0.0));
                        _16698++;
                        continue;
                    }
                    float3 _7738 = mix(_16699 * float3(0.1500000059604644775390625, 0.1599999964237213134765625, 0.0900000035762786865234375), powr(fast::max(mix((_909.sample(_909Smplr, float3(-_7721.x, _7721.y, _7805), level(fast::clamp(7.0 - log2(_16653.w + 1.0), 0.0, 6.0))).xyz * _336._m30.xyz) + (_336._m33.xyz * ((((((_7831 * _7831) * _7831) * _7831) * _7835) * _7835) + (0.5 * powr(_7831, 64.0)))), _336._m6.xyz, float3(fast::max(_16697, _336._m6.w * _336._m30.w))), float3(0.0)), float3(2.2000000476837158203125)), float3(smoothstep(-0.100000001490116119384765625, 0.100000001490116119384765625, _7805)));
                    float _7751 = 1.0 - fast::clamp(dot(_16657, _3494), 0.0, 1.0);
                    float _7754 = _7751 * _7751;
                    float3 _7761 = fast::clamp(powr(fast::max(_7701.xyz, float3(0.0)), float3(2.2000000476837158203125)) * _1039._m31, float3(0.0), float3(1.0));
                    _16700 = powr(fast::max(powr(fast::max(out.m_3483.xyz, float3(0.0)), float3(2.2000000476837158203125)) + (((((_7761 + ((float3(1.0) - _7761) * ((_7754 * _7754) * _7751))) * mix(float3(dot(_7738, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _7738, float3(0.1500000059604644775390625))) * powr(_7701.w, 4.0)) * _4087) * _7689), float3(0.0)), float3(0.4545454680919647216796875));
                    break;
                } while(false);
                out.m_3483.x = _16700.x;
                out.m_3483.y = _16700.y;
                out.m_3483.z = _16700.z;
            }
            float4 _3676 = out.m_3483;
            float _8056 = _336._m6.w * _336._m34;
            float3 _8130 = transpose(float3x3(_336._m2[0].xyz, _336._m2[1].xyz, _336._m2[2].xyz)) * _336._m2[3].xyz;
            float3 _8131 = -_8130;
            float _8083 = _8131.z;
            float _8087 = fast::min(_8083, _3489._m0.z);
            float _8091 = fast::max(_8083, _3489._m0.z);
            float _8094 = _8091 - _8087;
            float _16706;
            if (_8094 > 1.0)
            {
                _16706 = ((fast::min(_8091, _336._m35) - fast::min(_8087, _336._m35)) + (_336._m37 * (exp((-fast::max(fast::max(_8087, _336._m35) - _336._m35, 0.0)) / _336._m37) - exp((-fast::max(fast::max(_8091, _336._m35) - _336._m35, 0.0)) / _336._m37)))) / _8094;
            }
            else
            {
                _16706 = exp((-fast::max((0.5 * (_8087 + _8091)) - _336._m35, 0.0)) / _336._m37);
            }
            float3 _3689 = mix(_3676.xyz, _336._m6.xyz, float3(_8056 * smoothstep(_336._m7.x, fast::max(_336._m7.y, _336._m7.x + 1.0), _3499 * mix(_16706, 1.0, _336._m36))));
            out.m_3483.x = _3689.x;
            out.m_3483.y = _3689.y;
            out.m_3483.z = _3689.z;
            float _16711;
            do
            {
                if (_336._m6.w <= 0.0)
                {
                    _16711 = 0.0;
                    break;
                }
                float _16707;
                do
                {
                    if (_336._m28.y <= 0.0)
                    {
                        _16707 = 0.0;
                        break;
                    }
                    _16707 = smoothstep(_336._m28.x, fast::max(_336._m28.y, _336._m28.x + 1.0), distance(_8131, _3489._m0));
                    break;
                } while(false);
                float _16710;
                do
                {
                    if (_336._m7.w <= 0.0)
                    {
                        _16710 = 0.0;
                        break;
                    }
                    float _16709;
                    _16709 = 0.0;
                    for (int _16708 = 0; _16708 < 16; )
                    {
                        float2 _8298 = mix(_8131.xy, _3489._m0.xy, float2((float(_16708) + 0.5) * 0.0625));
                        float2 _8309 = fast::min(_8298 - _336._m8.xy, _336._m8.zw - _8298);
                        _16709 += (1.0 - smoothstep(0.0, _336._m7.w, fast::min(_8309.x, _8309.y)));
                        _16708++;
                        continue;
                    }
                    _16710 = 1.0 - exp(-(((_16709 * 0.375) * distance(_8131.xy, _3489._m0.xy)) / _336._m7.w));
                    break;
                } while(false);
                _16711 = _336._m6.w * fast::max(_16707, _16710);
                break;
            } while(false);
            if (_16711 > 0.0)
            {
                float4 _3705 = out.m_3483;
                float3 _8349 = fast::normalize(_3489._m0 + _8130);
                float4 _8383 = _909.sample(_909Smplr, float3(-_8349.x, _8349.yz));
                float _8406 = fast::max(dot(_8349, _336._m31.xyz), 0.0);
                float _8410 = 1.0 - abs(_8349.z);
                float _16713;
                do
                {
                    if (_336._m7.z <= 0.0)
                    {
                        _16713 = 0.0;
                        break;
                    }
                    float3 _8465 = fast::normalize(_8349);
                    float _8467 = _8465.z;
                    float _16712;
                    if (_8467 > 0.0)
                    {
                        _16712 = fast::clamp((fast::max(_336._m35 - _8083, 0.0) + (_336._m37 * exp((-fast::max(fast::max(_8083, _336._m35) - _336._m35, 0.0)) / _336._m37))) / (_8467 * _336._m7.y), 0.0, 1.0);
                    }
                    else
                    {
                        _16712 = 1.0;
                    }
                    _16713 = (_8056 * (1.0 - smoothstep(0.0, _336._m7.z, _8467))) * mix(_16712, 1.0, _336._m36);
                    break;
                } while(false);
                float3 _3713 = mix(_3705.xyz, mix((_8383.xyz * _336._m30.xyz) + (_336._m33.xyz * ((((((_8406 * _8406) * _8406) * _8406) * _8410) * _8410) + (0.5 * powr(_8406, 64.0)))), _336._m6.xyz, float3(fast::max(_16713, _336._m6.w * _336._m30.w))), float3(_16711));
                out.m_3483.x = _3713.x;
                out.m_3483.y = _3713.y;
                out.m_3483.z = _3713.z;
            }
        }
        else
        {
            float4 _15693;
            if ((_1039._m14 & 33554432) == 33554432)
            {
                float3 _8597 = transpose(float3x3(_336._m2[0].xyz, _336._m2[1].xyz, _336._m2[2].xyz)) * _336._m2[3].xyz;
                float3 _8598 = -_8597;
                float3 _8553 = fast::normalize(_3489._m0 + _8597);
                float3 _8558 = faceforward(fast::normalize(_3489._m1), _8553, _3489._m1);
                float _8563 = fast::clamp(1.0 + dot(_8558, _8553), 0.0, 1.0);
                float3 _8566 = reflect(_8553, _8558);
                float4 _8614 = _909.sample(_909Smplr, float3(-_8566.x, _8566.yz));
                float _8637 = fast::max(dot(_8566, _336._m31.xyz), 0.0);
                float _8641 = 1.0 - abs(_8566.z);
                float _15692;
                do
                {
                    if (_336._m7.z <= 0.0)
                    {
                        _15692 = 0.0;
                        break;
                    }
                    float3 _8696 = fast::normalize(_8566);
                    float _8698 = _8696.z;
                    float _15691;
                    if (_8698 > 0.0)
                    {
                        float _8702 = _8598.z;
                        _15691 = fast::clamp((fast::max(_336._m35 - _8702, 0.0) + (_336._m37 * exp((-fast::max(fast::max(_8702, _336._m35) - _336._m35, 0.0)) / _336._m37))) / (_8698 * _336._m7.y), 0.0, 1.0);
                    }
                    else
                    {
                        _15691 = 1.0;
                    }
                    _15692 = ((_336._m6.w * _336._m34) * (1.0 - smoothstep(0.0, _336._m7.z, _8698))) * mix(_15691, 1.0, _336._m36);
                    break;
                } while(false);
                float3 _8625 = mix((_8614.xyz * _336._m30.xyz) + (_336._m33.xyz * ((((((_8637 * _8637) * _8637) * _8637) * _8641) * _8641) + (0.5 * powr(_8637, 64.0)))), _336._m6.xyz, float3(fast::max(_15692, _336._m6.w * _336._m30.w)));
                _15693 = float4(_8625, mix(0.07999999821186065673828125, 1.0, (((_8563 * _8563) * _8563) * _8563) * _8563)) * _3489._m8;
            }
            else
            {
                float4 _15690;
                do
                {
                    if ((_1039._m14 & 2048) == 2048)
                    {
                        _15690 = mix(_1176.sample(_1176Smplr, _3489._m6), _1180.sample(_1180Smplr, _3489._m6), float4(_1039._m21));
                        break;
                    }
                    _15690 = _1176.sample(_1176Smplr, _3489._m6);
                    break;
                } while(false);
                _15693 = _15690 * _3489._m8;
            }
            float4 _15696;
            if (_336._m26 == 2)
            {
                float3 _15694;
                do
                {
                    int3 _8860 = clamp(int3(floor(((_3489._m0 - _336._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_336._m5._m3.xyz) - int3(1));
                    int _8887 = (((((_8860.z * int(_336._m5._m3.y)) + _8860.y) * int(_336._m5._m3.x)) + _8860.x) * 2) + 1;
                    if (_1389._m0[_8887] < 3)
                    {
                        _15694 = float3(0.0, 0.20000000298023223876953125, 1.0);
                        break;
                    }
                    else
                    {
                        if (_1389._m0[_8887] < 6)
                        {
                            _15694 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                            break;
                        }
                        else
                        {
                            if (_1389._m0[_8887] < 9)
                            {
                                _15694 = float3(1.0, 0.60000002384185791015625, 0.0);
                                break;
                            }
                        }
                    }
                    _15694 = float3(1.0, 0.100000001490116119384765625, 0.0);
                    break;
                } while(false);
                float3 _8809 = _15694 * (0.5 + dot(_15693.xyz, float3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625)));
                float4 _15390 = _15693;
                _15390.x = _8809.x;
                _15390.y = _8809.y;
                _15390.z = _8809.z;
                _15696 = _15390;
            }
            else
            {
                _15696 = _15693;
            }
            out.m_3483 = _15696;
            if ((_1039._m14 & 65536) == 65536)
            {
                float _8924 = fast::clamp((_3499 - _336._m17) * 0.0078125, 0.0, 1.0);
                float3 _15896;
                float3 _15897;
                float3 _15902;
                if (_8924 < 1.0)
                {
                    float4 _15824;
                    float3 _15825;
                    if ((_1039._m14 & 131072) == 131072)
                    {
                        _15825 = fast::normalize(_3489._m3);
                        _15824 = float4(_15696.xyz, powr(1.0 + _1039._m11, 4.0));
                    }
                    else
                    {
                        float3 _9056 = float3(_3489._m6, 1.0);
                        float3 _9067 = float3(_1039._m9, _1039._m9, 1.0);
                        float3 _9092 = float3(_3489._m6, 2.0);
                        float4 _9093 = _1014.sample(_1014Smplr, _9092.xy, uint(rint(_9092.z)));
                        float3 _9098 = _9093.xyz * _1039._m10;
                        float4 _15396;
                        _15396.x = _9098.x;
                        _15396.y = _9098.y;
                        _15396.z = _9098.z;
                        float2 _9125;
                        _9125.x = _1014.calculate_clamped_lod(_1014Smplr, _3489._m6);
                        _9125.y = _1014.calculate_unclamped_lod(_1014Smplr, _3489._m6);
                        float _9147 = powr(1.0 + (_1039._m11 * _9093.w), 4.0);
                        _15825 = fast::normalize(float3x3(_3489._m4, _3489._m5, _3489._m3) * (((_1014.sample(_1014Smplr, _9056.xy, uint(rint(_9056.z))).xyz * 2.0) - float3(1.0)) * _9067));
                        _15824 = float4(_15396.xyz * powr((_9147 + 8.0) / (powr(1.0 + _1039._m11, 4.0) + 8.0), 0.4545454680919647216796875), _9147 * fast::min(1.0 / (1.0 + (_9147 * ((1.0 / fast::clamp(length(((_1014.sample(_1014Smplr, _9056.xy, uint(rint(_9056.z)), level(0.0)).xyz * 2.0) - float3(1.0)) * _9067), 0.0, 1.0)) - 1.0))), 1.0 / (1.0 + (_9147 * ((1.0 / fast::clamp(length(((_1014.sample(_1014Smplr, _9056.xy, uint(rint(_9056.z)), level(fast::max(1.0, _9125.x))).xyz * 2.0) - float3(1.0)) * _9067), 0.0, 1.0)) - 1.0)))));
                    }
                    float3 _9218 = powr(fast::max(_15824.xyz, float3(0.0)), float3(2.2000000476837158203125));
                    float4 _15411;
                    _15411.x = _9218.x;
                    _15411.y = _9218.y;
                    _15411.z = _9218.z;
                    float _9226 = fract(sin(dot(_3489._m0, float3(12.98980045318603515625, 78.233001708984375, 45.16400146484375))) * 43758.546875) * 6.28318500518798828125;
                    float _8936 = sin(_9226);
                    float _8938 = cos(_9226);
                    float3 _9341 = fast::normalize(_3489._m1);
                    float _9362 = 0.5 * _9341.z;
                    float4 _9400 = _1478.sample(_1478Smplr, _3489._m7);
                    float4 _9407 = _1478.sample(_1478Smplr, _3489._m7);
                    float _9372 = fast::max(0.25, _9400.y) * (1.0 - (_9407.x * _336._m16));
                    float3 _15827;
                    _15827 = float3(0.0);
                    for (int _15826 = 0; _15826 < _336._m27; )
                    {
                        float3 _9460 = (_336._m29[_15826]._m1.xyz * _336._m29[_15826]._m1.w) * _336._m13;
                        _15827 += (powr(fast::max(mix(float3(dot(_9460, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _9460, float3(_336._m14)), float3(0.0)), float3(2.2000000476837158203125)) * fast::max(_336._m29[_15826]._m0.z, 0.0));
                        _15826++;
                        continue;
                    }
                    float3 _9395 = (powr(fast::max((powr(float3(2.0) + _909.sample(_909Smplr, _9341, level(6.0)).xyz, float3(2.0)) * float3(_336._m12)) * _9372, float3(0.0)), float3(2.2000000476837158203125)) * mix(0.5, 1.0, 0.5 + _9362)) + (((_15827 * float3(0.1500000059604644775390625, 0.1599999964237213134765625, 0.0900000035762786865234375)) * powr(fast::max(float3(_9372), float3(0.0)), float3(2.2000000476837158203125))) * (0.5 - _9362));
                    float3 _15839;
                    float3 _15842;
                    if (_336._m23 == 0)
                    {
                        int3 _9501 = clamp(int3(floor(((_3489._m0 - _336._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_336._m5._m3.xyz) - int3(1));
                        int _9522 = ((((_9501.z * int(_336._m5._m3.y)) + _9501.y) * int(_336._m5._m3.x)) + _9501.x) * 2;
                        int _9528 = _9522 + 1;
                        float3 _15840;
                        float3 _15843;
                        _15843 = float3(0.0);
                        _15840 = float3(0.0);
                        float3 _16461;
                        float3 _16462;
                        for (int _15828 = 0; _15828 < _1389._m0[_9528]; _15843 = _16462, _15840 = _16461, _15828++)
                        {
                            int _9271 = _1389._m0[_9522] + _15828;
                            do
                            {
                                float3 _9565 = _2852._m1[_1406._m0[_9271]]._m0.xyz - _3489._m0;
                                float _9574 = fast::clamp(1.0 - (length(_9565) / _2852._m1[_1406._m0[_9271]]._m0.w), 0.0, 1.0);
                                if (_9574 <= 0.0)
                                {
                                    _16462 = _15843;
                                    _16461 = _15840;
                                    break;
                                }
                                float3 _9588 = fast::normalize(_336._m2 * float4(_9565, 0.0)).xyz;
                                float _9603 = dot(_9588, _15825);
                                float _16309;
                                if ((((_1039._m7 & 112) != int(0u)) || ((_1039._m7 & 8) != int(0u))) || (_1039._m14 != 0))
                                {
                                    _16309 = abs(_9603);
                                }
                                else
                                {
                                    _16309 = fast::max(0.0, _9603);
                                }
                                if ((_9574 * _16309) <= 0.0)
                                {
                                    _16462 = _15843;
                                    _16461 = _15840;
                                    break;
                                }
                                float3 _9675 = (_2852._m1[_1406._m0[_9271]]._m1.xyz * _2852._m1[_1406._m0[_9271]]._m1.w) * _336._m13;
                                float3 _9688 = powr(fast::max(mix(float3(dot(_9675, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _9675, float3(_336._m14)) * _9574, float3(0.0)), float3(2.2000000476837158203125));
                                float _16367;
                                do
                                {
                                    if (_2852._m1[_1406._m0[_9271]]._m2.x < 0.0)
                                    {
                                        _16367 = 1.0;
                                        break;
                                    }
                                    float2 _9751 = float2(int2(_2200.get_width(), _2200.get_height()));
                                    float2 _9758 = _2852._m1[_1406._m0[_9271]]._m2 / _9751;
                                    float3 _9768 = _3489._m0 - _2852._m1[_1406._m0[_9271]]._m0.xyz;
                                    float _9780 = ((_2852._m1[_1406._m0[_9271]]._m0.w * 3.0) * (length(_9768) / _2852._m1[_1406._m0[_9271]]._m0.w)) * 0.004999999888241291046142578125;
                                    float3 _9802 = (_3489._m0 + ((_3489._m1 * _9780) * (1.0 - fast::max(dot(_3489._m1, fast::normalize(-_9768)), 0.0)))) - _2852._m1[_1406._m0[_9271]]._m0.xyz;
                                    float _9808 = length(_9802) / _2852._m1[_1406._m0[_9271]]._m0.w;
                                    float3 _9939 = abs(_9802);
                                    float _9941 = _9939.x;
                                    float _9943 = _9939.y;
                                    bool _9944 = _9941 >= _9943;
                                    bool _9952;
                                    if (_9944)
                                    {
                                        _9952 = _9941 >= _9939.z;
                                    }
                                    else
                                    {
                                        _9952 = _9944;
                                    }
                                    int _16312;
                                    if (_9952)
                                    {
                                        _16312 = (_9802.x > 0.0) ? 0 : 1;
                                    }
                                    else
                                    {
                                        bool _9978 = _9943 >= _9941;
                                        bool _9986;
                                        if (_9978)
                                        {
                                            _9986 = _9943 >= _9939.z;
                                        }
                                        else
                                        {
                                            _9986 = _9978;
                                        }
                                        int _16314;
                                        if (_9986)
                                        {
                                            _16314 = (_9802.y > 0.0) ? 2 : 3;
                                        }
                                        else
                                        {
                                            _16314 = (_9802.z > 0.0) ? 4 : 5;
                                        }
                                        _16312 = _16314;
                                    }
                                    float3 _16317;
                                    float3 _16322;
                                    if (_16312 == 0)
                                    {
                                        _16322 = float3(0.0, -1.0, 0.0);
                                        _16317 = float3(0.0, 0.0, -1.0);
                                    }
                                    else
                                    {
                                        float3 _16318;
                                        float3 _16323;
                                        if (_16312 == 1)
                                        {
                                            _16323 = float3(0.0, -1.0, 0.0);
                                            _16318 = float3(0.0, 0.0, 1.0);
                                        }
                                        else
                                        {
                                            float3 _16319;
                                            float3 _16324;
                                            if (_16312 == 2)
                                            {
                                                _16324 = float3(0.0, 0.0, 1.0);
                                                _16319 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                bool _10050 = _16312 == 3;
                                                float3 _16320;
                                                if (_10050)
                                                {
                                                    _16320 = float3(1.0, 0.0, 0.0);
                                                }
                                                else
                                                {
                                                    _16320 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_16312 == 4));
                                                }
                                                _16324 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_10050));
                                                _16319 = _16320;
                                            }
                                            _16323 = _16324;
                                            _16318 = _16319;
                                        }
                                        _16322 = _16323;
                                        _16317 = _16318;
                                    }
                                    float2 _9820 = float2(0.5) / _9751;
                                    float2 _9823 = _9758 + _9820;
                                    float2 _9829 = (_9758 + float2(0.03125)) - _9820;
                                    float _9836 = _9574 * fast::clamp(1.0 - (_3499 * 0.00048828125), 0.0, 1.0);
                                    int _16327;
                                    if (_9836 > 0.300000011920928955078125)
                                    {
                                        _16327 = 1;
                                    }
                                    else
                                    {
                                        _16327 = (_9836 > 0.100000001490116119384765625) ? 2 : 4;
                                    }
                                    int _9849 = max(1, (_336._m18 / _16327));
                                    float _16329;
                                    _16329 = 0.0;
                                    float _9923;
                                    for (int _16328 = 0; _16328 < _9849; _16329 = _9923, _16328++)
                                    {
                                        float3 _9895 = _9802 + (((_16317 * ((_8938 * _2467[_16328].x) - (_8936 * _2467[_16328].y))) - (_16322 * ((_8936 * _2467[_16328].x) + (_8938 * _2467[_16328].y)))) * _9780);
                                        float3 _10067 = abs(_9895);
                                        float _10069 = _10067.x;
                                        float _10071 = _10067.y;
                                        bool _10072 = _10069 >= _10071;
                                        bool _10080;
                                        if (_10072)
                                        {
                                            _10080 = _10069 >= _10067.z;
                                        }
                                        else
                                        {
                                            _10080 = _10072;
                                        }
                                        float _16330;
                                        float _16335;
                                        float _16340;
                                        int _16345;
                                        if (_10080)
                                        {
                                            bool _10086 = _9895.x > 0.0;
                                            float _16331;
                                            if (_10086)
                                            {
                                                _16331 = -_9895.z;
                                            }
                                            else
                                            {
                                                _16331 = _9895.z;
                                            }
                                            _16345 = _10086 ? 0 : 1;
                                            _16340 = _10069;
                                            _16335 = -_9895.y;
                                            _16330 = _16331;
                                        }
                                        else
                                        {
                                            bool _10106 = _10071 >= _10069;
                                            bool _10114;
                                            if (_10106)
                                            {
                                                _10114 = _10071 >= _10067.z;
                                            }
                                            else
                                            {
                                                _10114 = _10106;
                                            }
                                            float _16332;
                                            float _16337;
                                            float _16342;
                                            int _16347;
                                            if (_10114)
                                            {
                                                bool _10120 = _9895.y > 0.0;
                                                float _16338;
                                                if (_10120)
                                                {
                                                    _16338 = _9895.z;
                                                }
                                                else
                                                {
                                                    _16338 = -_9895.z;
                                                }
                                                _16347 = _10120 ? 2 : 3;
                                                _16342 = _10071;
                                                _16337 = _16338;
                                                _16332 = _9895.x;
                                            }
                                            else
                                            {
                                                bool _10138 = _9895.z > 0.0;
                                                float _16334;
                                                if (_10138)
                                                {
                                                    _16334 = _9895.x;
                                                }
                                                else
                                                {
                                                    _16334 = -_9895.x;
                                                }
                                                _16347 = _10138 ? 4 : 5;
                                                _16342 = _10067.z;
                                                _16337 = -_9895.y;
                                                _16332 = _16334;
                                            }
                                            _16345 = _16347;
                                            _16340 = _16342;
                                            _16335 = _16337;
                                            _16330 = _16332;
                                        }
                                        float2 _10163 = (float2(_16330, _16335) / float2(2.0 * _16340)) + float2(0.5);
                                        _10163.y = 1.0 - _10163.y;
                                        float3 _9919 = float3(fast::clamp(_9758 + (_10163 * float2(0.03125)), _9823, _9829), _9808);
                                        float _16350;
                                        do
                                        {
                                            if (_16345 == 0)
                                            {
                                                _16350 = _2200.sample_compare(_2200Smplr, _9919.xy, _9808);
                                                break;
                                            }
                                            else
                                            {
                                                if (_16345 == 1)
                                                {
                                                    _16350 = _2211.sample_compare(_2211Smplr, _9919.xy, _9808);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_16345 == 2)
                                                    {
                                                        _16350 = _2222.sample_compare(_2222Smplr, _9919.xy, _9808);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_16345 == 3)
                                                        {
                                                            _16350 = _2233.sample_compare(_2233Smplr, _9919.xy, _9808);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            if (_16345 == 4)
                                                            {
                                                                _16350 = _2244.sample_compare(_2244Smplr, _9919.xy, _9808);
                                                                break;
                                                            }
                                                            else
                                                            {
                                                                _16350 = _2251.sample_compare(_2251Smplr, _9919.xy, _9808);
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
                                        _9923 = _16329 + _16350;
                                    }
                                    _16367 = _16329 / float(_9849);
                                    break;
                                } while(false);
                                if (_16367 <= 0.0)
                                {
                                    _16462 = _15843;
                                    _16461 = _15840;
                                    break;
                                }
                                _16462 = _15843 + ((_9688 * _16309) * _16367);
                                _16461 = _15840 + (((_9688 * _16367) * _15411.xyz) * powr(fast::max(0.0, dot(fast::normalize(_9588 + _3494), _15825)), _15824.w));
                                break;
                            } while(false);
                        }
                        _15842 = _15843;
                        _15839 = _15840;
                    }
                    else
                    {
                        _15842 = float3(0.0);
                        _15839 = float3(0.0);
                    }
                    float3 _15838;
                    float3 _15841;
                    _15841 = _15842;
                    _15838 = _15839;
                    spvUnsafeArray<uint4, 4> _9239;
                    float3 _17215;
                    float3 _17216;
                    for (int _15829 = 0; _15829 < _2882._m0; _15841 = _17216, _15838 = _17215, _15829++)
                    {
                        _9239[0] = _2889._m0[0u];
                        _9239[1] = _2889._m0[1u];
                        _9239[2] = _2889._m0[2u];
                        _9239[3] = _2889._m0[3u];
                        if ((_9239[_15829 >> 7][(_15829 >> 5) & 3] & (1u << uint(_15829 & 31))) != 0u)
                        {
                            float3 _16281;
                            float3 _16282;
                            do
                            {
                                float3 _10289 = _2882._m1[_15829]._m0.xyz - _3489._m0;
                                float _10298 = fast::clamp(1.0 - (length(_10289) / _2882._m1[_15829]._m0.w), 0.0, 1.0);
                                if (_10298 <= 0.0)
                                {
                                    _16282 = _15841;
                                    _16281 = _15838;
                                    break;
                                }
                                float3 _10312 = fast::normalize(_336._m2 * float4(_10289, 0.0)).xyz;
                                float _10327 = dot(_10312, _15825);
                                float _16129;
                                if ((((_1039._m7 & 112) != int(0u)) || ((_1039._m7 & 8) != int(0u))) || (_1039._m14 != 0))
                                {
                                    _16129 = abs(_10327);
                                }
                                else
                                {
                                    _16129 = fast::max(0.0, _10327);
                                }
                                if ((_10298 * _16129) <= 0.0)
                                {
                                    _16282 = _15841;
                                    _16281 = _15838;
                                    break;
                                }
                                float3 _10399 = (_2882._m1[_15829]._m1.xyz * _2882._m1[_15829]._m1.w) * _336._m13;
                                float3 _10412 = powr(fast::max(mix(float3(dot(_10399, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _10399, float3(_336._m14)) * _10298, float3(0.0)), float3(2.2000000476837158203125));
                                float _16187;
                                do
                                {
                                    if (_2882._m1[_15829]._m2.x < 0.0)
                                    {
                                        _16187 = 1.0;
                                        break;
                                    }
                                    float2 _10475 = float2(int2(_2200.get_width(), _2200.get_height()));
                                    float2 _10482 = _2882._m1[_15829]._m2 / _10475;
                                    float3 _10492 = _3489._m0 - _2882._m1[_15829]._m0.xyz;
                                    float _10504 = ((_2882._m1[_15829]._m0.w * 3.0) * (length(_10492) / _2882._m1[_15829]._m0.w)) * 0.004999999888241291046142578125;
                                    float3 _10526 = (_3489._m0 + ((_3489._m1 * _10504) * (1.0 - fast::max(dot(_3489._m1, fast::normalize(-_10492)), 0.0)))) - _2882._m1[_15829]._m0.xyz;
                                    float _10532 = length(_10526) / _2882._m1[_15829]._m0.w;
                                    float3 _10663 = abs(_10526);
                                    float _10665 = _10663.x;
                                    float _10667 = _10663.y;
                                    bool _10668 = _10665 >= _10667;
                                    bool _10676;
                                    if (_10668)
                                    {
                                        _10676 = _10665 >= _10663.z;
                                    }
                                    else
                                    {
                                        _10676 = _10668;
                                    }
                                    int _16132;
                                    if (_10676)
                                    {
                                        _16132 = (_10526.x > 0.0) ? 0 : 1;
                                    }
                                    else
                                    {
                                        bool _10702 = _10667 >= _10665;
                                        bool _10710;
                                        if (_10702)
                                        {
                                            _10710 = _10667 >= _10663.z;
                                        }
                                        else
                                        {
                                            _10710 = _10702;
                                        }
                                        int _16134;
                                        if (_10710)
                                        {
                                            _16134 = (_10526.y > 0.0) ? 2 : 3;
                                        }
                                        else
                                        {
                                            _16134 = (_10526.z > 0.0) ? 4 : 5;
                                        }
                                        _16132 = _16134;
                                    }
                                    float3 _16137;
                                    float3 _16142;
                                    if (_16132 == 0)
                                    {
                                        _16142 = float3(0.0, -1.0, 0.0);
                                        _16137 = float3(0.0, 0.0, -1.0);
                                    }
                                    else
                                    {
                                        float3 _16138;
                                        float3 _16143;
                                        if (_16132 == 1)
                                        {
                                            _16143 = float3(0.0, -1.0, 0.0);
                                            _16138 = float3(0.0, 0.0, 1.0);
                                        }
                                        else
                                        {
                                            float3 _16139;
                                            float3 _16144;
                                            if (_16132 == 2)
                                            {
                                                _16144 = float3(0.0, 0.0, 1.0);
                                                _16139 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                bool _10774 = _16132 == 3;
                                                float3 _16140;
                                                if (_10774)
                                                {
                                                    _16140 = float3(1.0, 0.0, 0.0);
                                                }
                                                else
                                                {
                                                    _16140 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_16132 == 4));
                                                }
                                                _16144 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_10774));
                                                _16139 = _16140;
                                            }
                                            _16143 = _16144;
                                            _16138 = _16139;
                                        }
                                        _16142 = _16143;
                                        _16137 = _16138;
                                    }
                                    float2 _10544 = float2(0.5) / _10475;
                                    float2 _10547 = _10482 + _10544;
                                    float2 _10553 = (_10482 + float2(0.03125)) - _10544;
                                    float _10560 = _10298 * fast::clamp(1.0 - (_3499 * 0.00048828125), 0.0, 1.0);
                                    int _16147;
                                    if (_10560 > 0.300000011920928955078125)
                                    {
                                        _16147 = 1;
                                    }
                                    else
                                    {
                                        _16147 = (_10560 > 0.100000001490116119384765625) ? 2 : 4;
                                    }
                                    int _10573 = max(1, (_336._m18 / _16147));
                                    float _16149;
                                    _16149 = 0.0;
                                    float _10647;
                                    for (int _16148 = 0; _16148 < _10573; _16149 = _10647, _16148++)
                                    {
                                        float3 _10619 = _10526 + (((_16137 * ((_8938 * _2467[_16148].x) - (_8936 * _2467[_16148].y))) - (_16142 * ((_8936 * _2467[_16148].x) + (_8938 * _2467[_16148].y)))) * _10504);
                                        float3 _10791 = abs(_10619);
                                        float _10793 = _10791.x;
                                        float _10795 = _10791.y;
                                        bool _10796 = _10793 >= _10795;
                                        bool _10804;
                                        if (_10796)
                                        {
                                            _10804 = _10793 >= _10791.z;
                                        }
                                        else
                                        {
                                            _10804 = _10796;
                                        }
                                        float _16150;
                                        float _16155;
                                        float _16160;
                                        int _16165;
                                        if (_10804)
                                        {
                                            bool _10810 = _10619.x > 0.0;
                                            float _16151;
                                            if (_10810)
                                            {
                                                _16151 = -_10619.z;
                                            }
                                            else
                                            {
                                                _16151 = _10619.z;
                                            }
                                            _16165 = _10810 ? 0 : 1;
                                            _16160 = _10793;
                                            _16155 = -_10619.y;
                                            _16150 = _16151;
                                        }
                                        else
                                        {
                                            bool _10830 = _10795 >= _10793;
                                            bool _10838;
                                            if (_10830)
                                            {
                                                _10838 = _10795 >= _10791.z;
                                            }
                                            else
                                            {
                                                _10838 = _10830;
                                            }
                                            float _16152;
                                            float _16157;
                                            float _16162;
                                            int _16167;
                                            if (_10838)
                                            {
                                                bool _10844 = _10619.y > 0.0;
                                                float _16158;
                                                if (_10844)
                                                {
                                                    _16158 = _10619.z;
                                                }
                                                else
                                                {
                                                    _16158 = -_10619.z;
                                                }
                                                _16167 = _10844 ? 2 : 3;
                                                _16162 = _10795;
                                                _16157 = _16158;
                                                _16152 = _10619.x;
                                            }
                                            else
                                            {
                                                bool _10862 = _10619.z > 0.0;
                                                float _16154;
                                                if (_10862)
                                                {
                                                    _16154 = _10619.x;
                                                }
                                                else
                                                {
                                                    _16154 = -_10619.x;
                                                }
                                                _16167 = _10862 ? 4 : 5;
                                                _16162 = _10791.z;
                                                _16157 = -_10619.y;
                                                _16152 = _16154;
                                            }
                                            _16165 = _16167;
                                            _16160 = _16162;
                                            _16155 = _16157;
                                            _16150 = _16152;
                                        }
                                        float2 _10887 = (float2(_16150, _16155) / float2(2.0 * _16160)) + float2(0.5);
                                        _10887.y = 1.0 - _10887.y;
                                        float3 _10643 = float3(fast::clamp(_10482 + (_10887 * float2(0.03125)), _10547, _10553), _10532);
                                        float _16170;
                                        do
                                        {
                                            if (_16165 == 0)
                                            {
                                                _16170 = _2200.sample_compare(_2200Smplr, _10643.xy, _10532);
                                                break;
                                            }
                                            else
                                            {
                                                if (_16165 == 1)
                                                {
                                                    _16170 = _2211.sample_compare(_2211Smplr, _10643.xy, _10532);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_16165 == 2)
                                                    {
                                                        _16170 = _2222.sample_compare(_2222Smplr, _10643.xy, _10532);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_16165 == 3)
                                                        {
                                                            _16170 = _2233.sample_compare(_2233Smplr, _10643.xy, _10532);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            if (_16165 == 4)
                                                            {
                                                                _16170 = _2244.sample_compare(_2244Smplr, _10643.xy, _10532);
                                                                break;
                                                            }
                                                            else
                                                            {
                                                                _16170 = _2251.sample_compare(_2251Smplr, _10643.xy, _10532);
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
                                        _10647 = _16149 + _16170;
                                    }
                                    _16187 = _16149 / float(_10573);
                                    break;
                                } while(false);
                                if (_16187 <= 0.0)
                                {
                                    _16282 = _15841;
                                    _16281 = _15838;
                                    break;
                                }
                                _16282 = _15841 + ((_10412 * _16129) * _16187);
                                _16281 = _15838 + (((_10412 * _16187) * _15411.xyz) * powr(fast::max(0.0, dot(fast::normalize(_10312 + _3494), _15825)), _15824.w));
                                break;
                            } while(false);
                            _17216 = _16282;
                            _17215 = _16281;
                        }
                        else
                        {
                            _17216 = _15841;
                            _17215 = _15838;
                        }
                    }
                    float3 _15892;
                    do
                    {
                        float4 _11063 = _1463.sample(_1463Smplr, _3489._m7);
                        float3 _11071 = ((_11063.xyz * 2.0) - float3(1.0)) * _336._m15;
                        float _10989 = length(_11071);
                        if (_10989 == 0.0)
                        {
                            _15892 = _15841;
                            break;
                        }
                        float _11015 = _10989 * ((dot(_3489._m3, fast::normalize(float3x3(_336._m2[0].xyz, _336._m2[1].xyz, _336._m2[2].xyz) * _11071)) < (-0.25)) ? 0.25 : 1.0);
                        if (_11015 == 0.0)
                        {
                            _15892 = _15841;
                            break;
                        }
                        float3 _11031 = (_3489._m0 * 0.0500000007450580596923828125) + float3(float(_336._m11) * 0.0005000000237487256526947021484375);
                        float3 _11086 = floor(_11031);
                        float3 _11089 = _11031 - _11086;
                        float3 _11097 = (_11089 * _11089) * (float3(3.0) - (_11089 * 2.0));
                        float3 _11171 = fract(_11086 * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11180 = _11171 + float3(dot(_11171, _11171.yxz + float3(19.1900005340576171875)));
                        float _11182 = _11180.x;
                        float _11184 = _11180.y;
                        float _11187 = _11180.z;
                        float3 _11214 = fract((_11086 + float3(1.0, 0.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11223 = _11214 + float3(dot(_11214, _11214.yxz + float3(19.1900005340576171875)));
                        float _11225 = _11223.x;
                        float _11227 = _11223.y;
                        float _11230 = _11223.z;
                        float _11111 = _11097.x;
                        float3 _11257 = fract((_11086 + float3(0.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11266 = _11257 + float3(dot(_11257, _11257.yxz + float3(19.1900005340576171875)));
                        float _11268 = _11266.x;
                        float _11270 = _11266.y;
                        float _11273 = _11266.z;
                        float3 _11300 = fract((_11086 + float3(1.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11309 = _11300 + float3(dot(_11300, _11300.yxz + float3(19.1900005340576171875)));
                        float _11311 = _11309.x;
                        float _11313 = _11309.y;
                        float _11316 = _11309.z;
                        float _11129 = _11097.z;
                        float3 _11343 = fract((_11086 + float3(0.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11352 = _11343 + float3(dot(_11343, _11343.yxz + float3(19.1900005340576171875)));
                        float _11354 = _11352.x;
                        float _11356 = _11352.y;
                        float _11359 = _11352.z;
                        float3 _11386 = fract((_11086 + float3(1.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11395 = _11386 + float3(dot(_11386, _11386.yxz + float3(19.1900005340576171875)));
                        float _11397 = _11395.x;
                        float _11399 = _11395.y;
                        float _11402 = _11395.z;
                        float3 _11429 = fract((_11086 + float3(0.0, 1.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11438 = _11429 + float3(dot(_11429, _11429.yxz + float3(19.1900005340576171875)));
                        float _11440 = _11438.x;
                        float _11442 = _11438.y;
                        float _11445 = _11438.z;
                        float3 _11472 = fract((_11086 + float3(1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11481 = _11472 + float3(dot(_11472, _11472.yxz + float3(19.1900005340576171875)));
                        float _11483 = _11481.x;
                        float _11485 = _11481.y;
                        float _11488 = _11481.z;
                        float _11166 = mix(mix(mix(dot(_11089, float3(-1.0) + (fract(float3((_11182 + _11184) * _11187, (_11182 + _11187) * _11184, (_11184 + _11187) * _11182)) * 2.0)), dot(_11089 - float3(1.0, 0.0, 0.0), float3(-1.0) + (fract(float3((_11225 + _11227) * _11230, (_11225 + _11230) * _11227, (_11227 + _11230) * _11225)) * 2.0)), _11111), mix(dot(_11089 - float3(0.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_11268 + _11270) * _11273, (_11268 + _11273) * _11270, (_11270 + _11273) * _11268)) * 2.0)), dot(_11089 - float3(1.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_11311 + _11313) * _11316, (_11311 + _11316) * _11313, (_11313 + _11316) * _11311)) * 2.0)), _11111), _11129), mix(mix(dot(_11089 - float3(0.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_11354 + _11356) * _11359, (_11354 + _11359) * _11356, (_11356 + _11359) * _11354)) * 2.0)), dot(_11089 - float3(1.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_11397 + _11399) * _11402, (_11397 + _11402) * _11399, (_11399 + _11402) * _11397)) * 2.0)), _11111), mix(dot(_11089 - float3(0.0, 1.0, 1.0), float3(-1.0) + (fract(float3((_11440 + _11442) * _11445, (_11440 + _11445) * _11442, (_11442 + _11445) * _11440)) * 2.0)), dot(_11089 - float3(1.0), float3(-1.0) + (fract(float3((_11483 + _11485) * _11488, (_11483 + _11488) * _11485, (_11485 + _11488) * _11483)) * 2.0)), _11111), _11129), _11097.y);
                        _15892 = _15841 + fast::max(float3(0.0), ((_9395 + _15841) * _11015) * fast::clamp(powr(1.019999980926513671875 - abs(_11166), 5.0), 0.0, 1.0));
                        break;
                    } while(false);
                    bool _11533 = (_1039._m7 & 112) != int(0u);
                    bool _11537 = (_1039._m7 & 8) != int(0u);
                    bool _11540 = _1039._m14 != 0;
                    float3 _15894;
                    float3 _15895;
                    _15895 = _15892;
                    _15894 = _15838;
                    float3 _17229;
                    float3 _17230;
                    float _17375;
                    float _16042;
                    for (int _15893 = 0; _15893 < _336._m27; _16042 = _17375, _15895 = _17230, _15894 = _17229, _15893++)
                    {
                        float3 _11560 = fast::normalize(_336._m2 * float4(_336._m29[_15893]._m0.xyz, 0.0)).xyz;
                        float _11564 = dot(_11560, _15825);
                        float _16010;
                        if ((_11533 || _11537) || _11540)
                        {
                            _16010 = abs(_11564);
                        }
                        else
                        {
                            _16010 = fast::max(0.0, _11564);
                        }
                        if (_16010 <= 0.0)
                        {
                            _17375 = _16042;
                            _17230 = _15895;
                            _17229 = _15894;
                            continue;
                        }
                        float _16058;
                        if (_336._m29[_15893]._m5 > 0.0)
                        {
                            float _11679 = mix(1.0, _1655.sample(_1655Smplr, (((_3489._m0.xy + (_336._m41.xy * (_336._m41.z - _3489._m0.z))) - _336._m40.xy) * _336._m40.zw), level(0.0)).x, _336._m29[_15893]._m5 * fast::clamp(1.0 - ((_3489._m0.z - _336._m41.z) * _336._m41.w), 0.0, 1.0));
                            if (_11679 <= 0.0)
                            {
                                _17375 = _16042;
                                _17230 = _15895;
                                _17229 = _15894;
                                continue;
                            }
                            _16058 = _11679;
                        }
                        else
                        {
                            _16058 = 1.0;
                        }
                        float _16037;
                        do
                        {
                            if (_336._m29[_15893]._m3 == 0)
                            {
                                _16037 = 1.0;
                                break;
                            }
                            float2 _11731 = float2(1.0) / float2(int3(_1770.get_width(), _1770.get_height(), _1770.get_array_size()).xy);
                            bool _16029;
                            float _16038;
                            int _16013 = 0;
                            for (;;)
                            {
                                if (_16013 < _336._m29[_15893]._m3)
                                {
                                    int _11814 = _16013 / 4;
                                    int _11816 = spvSMod(_16013, 4);
                                    float4 _11832 = _336._m29[_15893]._m7[_16013] * float4(_3489._m0 + (_9341 * _336._m29[_15893]._m2[_11814][_11816]), 1.0);
                                    float _11835 = _11832.x * 0.5;
                                    float _11836 = _11835 + 0.5;
                                    float _11839 = _11832.y * 0.5;
                                    float _11840 = 0.5 - _11839;
                                    float _11842 = _11832.z;
                                    float3 _11843 = float3(_11836, _11840, _11842);
                                    float _11859 = _11731.x * 2.0;
                                    float _11860 = fast::min(fast::min(_11836, _11840), fast::min(0.5 - _11835, _11839 + 0.5)) - _11859;
                                    if ((isunordered(_11860, 0.0) || _11860 < 0.0))
                                    {
                                        _16013++;
                                        continue;
                                    }
                                    float _11908 = float(_336._m29[_15893]._m4 + _16013);
                                    int _16014;
                                    float _16015;
                                    _16015 = 0.0;
                                    _16014 = -1;
                                    float _16036;
                                    for (; _16014 <= 1; _16015 = _16036, _16014++)
                                    {
                                        _16036 = _16015;
                                        for (int _16034 = -1; _16034 <= 1; )
                                        {
                                            float4 _11935 = float4(_11843.xy + (float2(float(_16014), float(_16034)) * _11731), _11908, _11842);
                                            _16036 += _1770.sample_compare(_1770Smplr, _11935.xy, uint(rint(_11935.z)), _11842);
                                            _16034++;
                                            continue;
                                        }
                                    }
                                    float _11949 = _16015 * 0.111111111938953399658203125;
                                    int _11880 = _16013 + 1;
                                    bool _11886 = _336._m29[_15893]._m6 > 0.0;
                                    float _16016;
                                    if ((_11880 == _336._m29[_15893]._m3) && _11886)
                                    {
                                        _16016 = mix(1.0, _11949, fast::clamp(_11860 / _336._m29[_15893]._m6, 0.0, 1.0));
                                    }
                                    else
                                    {
                                        _16016 = _11949;
                                    }
                                    float _11756 = _11860 * 10.0;
                                    bool _11758 = _11756 < 1.0;
                                    bool _11765;
                                    if (_11758)
                                    {
                                        _11765 = _11880 < _336._m29[_15893]._m3;
                                    }
                                    else
                                    {
                                        _11765 = _11758;
                                    }
                                    float _16026;
                                    if (_11765)
                                    {
                                        float4 _11974 = _336._m29[_15893]._m7[_11880] * float4(_3489._m0 + (_9341 * _336._m29[_15893]._m2[_11880 / 4][spvSMod(_11880, 4)]), 1.0);
                                        float _11977 = _11974.x * 0.5;
                                        float _11978 = _11977 + 0.5;
                                        float _11981 = _11974.y * 0.5;
                                        float _11982 = 0.5 - _11981;
                                        float _11984 = _11974.z;
                                        float3 _11985 = float3(_11978, _11982, _11984);
                                        float _12002 = fast::min(fast::min(_11978, _11982), fast::min(0.5 - _11977, _11981 + 0.5)) - _11859;
                                        float _16027;
                                        if (_12002 >= 0.0)
                                        {
                                            float _12050 = float(_336._m29[_15893]._m4 + _11880);
                                            int _16021;
                                            float _16022;
                                            _16022 = 0.0;
                                            _16021 = -1;
                                            float _16033;
                                            for (; _16021 <= 1; _16022 = _16033, _16021++)
                                            {
                                                _16033 = _16022;
                                                for (int _16031 = -1; _16031 <= 1; )
                                                {
                                                    float4 _12077 = float4(_11985.xy + (float2(float(_16021), float(_16031)) * _11731), _12050, _11984);
                                                    _16033 += _1770.sample_compare(_1770Smplr, _12077.xy, uint(rint(_12077.z)), _11984);
                                                    _16031++;
                                                    continue;
                                                }
                                            }
                                            float _12091 = _16022 * 0.111111111938953399658203125;
                                            float _16023;
                                            if (((_16013 + 2) == _336._m29[_15893]._m3) && _11886)
                                            {
                                                _16023 = mix(1.0, _12091, fast::clamp(_12002 / _336._m29[_15893]._m6, 0.0, 1.0));
                                            }
                                            else
                                            {
                                                _16023 = _12091;
                                            }
                                            _16027 = mix(_16023, _16016, _11756);
                                        }
                                        else
                                        {
                                            float _16028;
                                            if (_11886)
                                            {
                                                _16028 = mix(1.0, _16016, _11756);
                                            }
                                            else
                                            {
                                                _16028 = _16016;
                                            }
                                            _16027 = _16028;
                                        }
                                        _16026 = _16027;
                                    }
                                    else
                                    {
                                        _16026 = _16016;
                                    }
                                    _16038 = _16026;
                                    _16029 = true;
                                    break;
                                }
                                else
                                {
                                    _16038 = _16042;
                                    _16029 = false;
                                    break;
                                }
                            }
                            if (_16029)
                            {
                                _16037 = _16038;
                                break;
                            }
                            _16037 = 1.0;
                            break;
                        } while(false);
                        float _11606 = _16058 * _16037;
                        if (_11606 <= 0.0)
                        {
                            _17375 = _16037;
                            _17230 = _15895;
                            _17229 = _15894;
                            continue;
                        }
                        float3 _12111 = (_336._m29[_15893]._m1.xyz * _336._m29[_15893]._m1.w) * _336._m13;
                        float3 _12124 = powr(fast::max(mix(float3(dot(_12111, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _12111, float3(_336._m14)), float3(0.0)), float3(2.2000000476837158203125));
                        _17375 = _16037;
                        _17230 = _15895 + ((_12124 * _16010) * _11606);
                        _17229 = _15894 + (((_12124 * _11606) * _15411.xyz) * powr(fast::max(0.0, dot(fast::normalize(_11560 + _3494), _15825)), _15824.w));
                    }
                    _15902 = _15894;
                    _15897 = _15895;
                    _15896 = _9395;
                }
                else
                {
                    _15902 = float3(0.0);
                    _15897 = float3(0.0);
                    _15896 = float3(0.0);
                }
                float3 _15911;
                float3 _15912;
                float3 _15913;
                if (_8924 > 0.0)
                {
                    float3 _8962 = float3(_8924);
                    bool _12176;
                    if (_3509)
                    {
                        _12176 = (_1039._m7 & 120) == 0;
                    }
                    else
                    {
                        _12176 = _3509;
                    }
                    float3 _12179 = fast::normalize(_3489._m1);
                    float3 _15899;
                    _15899 = float3(0.0);
                    float3 _17231;
                    for (int _15898 = 0; _15898 < _336._m27; _15899 = _17231, _15898++)
                    {
                        float _12192 = dot(_336._m29[_15898]._m0.xyz, _12179);
                        float _15988;
                        if (_12176)
                        {
                            _15988 = fast::max(0.0, _12192);
                        }
                        else
                        {
                            _15988 = abs(_12192);
                        }
                        if (_15988 <= 0.0)
                        {
                            _17231 = _15899;
                            continue;
                        }
                        float _15990;
                        if (_336._m29[_15898]._m5 > 0.0)
                        {
                            _15990 = mix(1.0, _1655.sample(_1655Smplr, (((_3489._m0.xy + (_336._m41.xy * (_336._m41.z - _3489._m0.z))) - _336._m40.xy) * _336._m40.zw), level(0.0)).x, _336._m29[_15898]._m5 * fast::clamp(1.0 - ((_3489._m0.z - _336._m41.z) * _336._m41.w), 0.0, 1.0));
                        }
                        else
                        {
                            _15990 = 1.0;
                        }
                        float _16003;
                        if (_15990 > 0.0)
                        {
                            float _15993;
                            do
                            {
                                int _12308 = _336._m29[_15898]._m3 - 1;
                                if (_12308 < 0)
                                {
                                    _15993 = 1.0;
                                    break;
                                }
                                float4 _12389 = _336._m29[_15898]._m7[_12308] * float4(_3489._m0 + (_12179 * _336._m29[_15898]._m2[_12308 / 4][spvSMod(_12308, 4)]), 1.0);
                                float _12392 = _12389.x * 0.5;
                                float _12393 = _12392 + 0.5;
                                float _12396 = _12389.y * 0.5;
                                float _12397 = 0.5 - _12396;
                                float _12399 = _12389.z;
                                float _12417 = fast::min(fast::min(_12393, _12397), fast::min(0.5 - _12392, _12396 + 0.5)) - ((float2(1.0) / float2(int3(_1770.get_width(), _1770.get_height(), _1770.get_array_size()).xy)).x * 2.0);
                                if ((isunordered(_12417, 0.0) || _12417 < 0.0))
                                {
                                    _15993 = 1.0;
                                    break;
                                }
                                float4 _12344 = float4(_12393, _12397, float(_336._m29[_15898]._m4 + _12308), _12399);
                                float _12346 = _1770.sample_compare(_1770Smplr, _12344.xy, uint(rint(_12344.z)), _12399);
                                float _15992;
                                if (_336._m29[_15898]._m6 > 0.0)
                                {
                                    _15992 = mix(1.0, _12346, fast::clamp(_12417 / _336._m29[_15898]._m6, 0.0, 1.0));
                                }
                                else
                                {
                                    _15992 = _12346;
                                }
                                _15993 = _15992;
                                break;
                            } while(false);
                            _16003 = _15990 * _15993;
                        }
                        else
                        {
                            _16003 = _15990;
                        }
                        float3 _12439 = (_336._m29[_15898]._m1.xyz * _336._m29[_15898]._m1.w) * _336._m13;
                        _17231 = _15899 + ((powr(fast::max(mix(float3(dot(_12439, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _12439, float3(_336._m14)), float3(0.0)), float3(2.2000000476837158203125)) * _15988) * _16003);
                    }
                    _15913 = mix(_15896, _3489._m9, _8962);
                    _15912 = mix(_15897, _3489._m10 + _15899, _8962);
                    _15911 = _15902 * (1.0 - _8924);
                }
                else
                {
                    _15913 = _15896;
                    _15912 = _15897;
                    _15911 = _15902;
                }
                float4 _3799 = out.m_3483;
                float3 _12473 = powr(fast::max((powr(fast::max(_3799.xyz, float3(0.0)), float3(2.2000000476837158203125)) * mix(float3(1.0), (_15913 * (1.0 - (in.m_3431 * _336._m16))) + _15912, float3(_1039._m19))) + (_15911 * _1039._m19), float3(0.0)), float3(0.4545454680919647216796875));
                out.m_3483.x = _12473.x;
                out.m_3483.y = _12473.y;
                out.m_3483.z = _12473.z;
            }
            if ((_1039._m14 & 262144) == 262144)
            {
                float4 _3825 = out.m_3483;
                float3 _3827 = _3825.xyz + (_15696.xyz * _1039._m20);
                out.m_3483.x = _3827.x;
                out.m_3483.y = _3827.y;
                out.m_3483.z = _3827.z;
            }
            float4 _3835 = out.m_3483;
            float4 _15986;
            do
            {
                float _12606 = _336._m6.w * _336._m34;
                float3 _12680 = transpose(float3x3(_336._m2[0].xyz, _336._m2[1].xyz, _336._m2[2].xyz)) * _336._m2[3].xyz;
                float3 _12681 = -_12680;
                float _12633 = _12681.z;
                float _12637 = fast::min(_12633, _3489._m0.z);
                float _12641 = fast::max(_12633, _3489._m0.z);
                float _12644 = _12641 - _12637;
                float _15963;
                if (_12644 > 1.0)
                {
                    _15963 = ((fast::min(_12641, _336._m35) - fast::min(_12637, _336._m35)) + (_336._m37 * (exp((-fast::max(fast::max(_12637, _336._m35) - _336._m35, 0.0)) / _336._m37) - exp((-fast::max(fast::max(_12641, _336._m35) - _336._m35, 0.0)) / _336._m37)))) / _12644;
                }
                else
                {
                    _15963 = exp((-fast::max((0.5 * (_12637 + _12641)) - _336._m35, 0.0)) / _336._m37);
                }
                float _12620 = _12606 * smoothstep(_336._m7.x, fast::max(_336._m7.y, _336._m7.x + 1.0), _3499 * mix(_15963, 1.0, _336._m36));
                float _15968;
                do
                {
                    if (_336._m6.w <= 0.0)
                    {
                        _15968 = 0.0;
                        break;
                    }
                    float _15964;
                    do
                    {
                        if (_336._m28.y <= 0.0)
                        {
                            _15964 = 0.0;
                            break;
                        }
                        _15964 = smoothstep(_336._m28.x, fast::max(_336._m28.y, _336._m28.x + 1.0), distance(_12681, _3489._m0));
                        break;
                    } while(false);
                    float _15967;
                    do
                    {
                        if (_336._m7.w <= 0.0)
                        {
                            _15967 = 0.0;
                            break;
                        }
                        float _15966;
                        _15966 = 0.0;
                        for (int _15965 = 0; _15965 < 16; )
                        {
                            float2 _12848 = mix(_12681.xy, _3489._m0.xy, float2((float(_15965) + 0.5) * 0.0625));
                            float2 _12859 = fast::min(_12848 - _336._m8.xy, _336._m8.zw - _12848);
                            _15966 += (1.0 - smoothstep(0.0, _336._m7.w, fast::min(_12859.x, _12859.y)));
                            _15965++;
                            continue;
                        }
                        _15967 = 1.0 - exp(-(((_15966 * 0.375) * distance(_12681.xy, _3489._m0.xy)) / _336._m7.w));
                        break;
                    } while(false);
                    _15968 = _336._m6.w * fast::max(_15964, _15967);
                    break;
                } while(false);
                float _15975;
                if ((_1039._m14 & 16777216) == 16777216)
                {
                    _15975 = 1.0 - smoothstep(_1039._m24, _1039._m25, _3499);
                }
                else
                {
                    _15975 = 1.0;
                }
                if ((_1039._m14 & 67108864) == 67108864)
                {
                    float3 _12515 = mix(_3835.xyz, _336._m6.xyz, float3(_12620));
                    float4 _15647;
                    _15647.x = _12515.x;
                    _15647.y = _12515.y;
                    _15647.z = _12515.z;
                    float3 _12899 = fast::normalize(_3489._m0 + _12680);
                    float4 _12933 = _909.sample(_909Smplr, float3(-_12899.x, _12899.yz));
                    float _12956 = fast::max(dot(_12899, _336._m31.xyz), 0.0);
                    float _12960 = 1.0 - abs(_12899.z);
                    float _15981;
                    do
                    {
                        if (_336._m7.z <= 0.0)
                        {
                            _15981 = 0.0;
                            break;
                        }
                        float3 _13015 = fast::normalize(_12899);
                        float _13017 = _13015.z;
                        float _15980;
                        if (_13017 > 0.0)
                        {
                            _15980 = fast::clamp((fast::max(_336._m35 - _12633, 0.0) + (_336._m37 * exp((-fast::max(fast::max(_12633, _336._m35) - _336._m35, 0.0)) / _336._m37))) / (_13017 * _336._m7.y), 0.0, 1.0);
                        }
                        else
                        {
                            _15980 = 1.0;
                        }
                        _15981 = (_12606 * (1.0 - smoothstep(0.0, _336._m7.z, _13017))) * mix(_15980, 1.0, _336._m36);
                        break;
                    } while(false);
                    _15986 = float4(mix(_15647.xyz, mix((_12933.xyz * _336._m30.xyz) + (_336._m33.xyz * ((((((_12956 * _12956) * _12956) * _12956) * _12960) * _12960) + (0.5 * powr(_12956, 64.0)))), _336._m6.xyz, float3(fast::max(_15981, _336._m6.w * _336._m30.w))), float3(_15968)), _3835.w * _15975);
                    break;
                }
                float4 _15987;
                if (_1039._m26 < 0.0)
                {
                    if (_15975 < 0.5)
                    {
                        discard_fragment();
                    }
                    float3 _12556 = mix(_3835.xyz, _336._m6.xyz, float3(_12620));
                    float4 _15669 = _3835;
                    _15669.x = _12556.x;
                    _15669.y = _12556.y;
                    _15669.z = _12556.z;
                    float3 _13100 = fast::normalize(_3489._m0 + _12680);
                    float4 _13134 = _909.sample(_909Smplr, float3(-_13100.x, _13100.yz));
                    float _13157 = fast::max(dot(_13100, _336._m31.xyz), 0.0);
                    float _13161 = 1.0 - abs(_13100.z);
                    float _15977;
                    do
                    {
                        if (_336._m7.z <= 0.0)
                        {
                            _15977 = 0.0;
                            break;
                        }
                        float3 _13216 = fast::normalize(_13100);
                        float _13218 = _13216.z;
                        float _15976;
                        if (_13218 > 0.0)
                        {
                            _15976 = fast::clamp((fast::max(_336._m35 - _12633, 0.0) + (_336._m37 * exp((-fast::max(fast::max(_12633, _336._m35) - _336._m35, 0.0)) / _336._m37))) / (_13218 * _336._m7.y), 0.0, 1.0);
                        }
                        else
                        {
                            _15976 = 1.0;
                        }
                        _15977 = (_12606 * (1.0 - smoothstep(0.0, _336._m7.z, _13218))) * mix(_15976, 1.0, _336._m36);
                        break;
                    } while(false);
                    float3 _12569 = mix(_15669.xyz, mix((_13134.xyz * _336._m30.xyz) + (_336._m33.xyz * ((((((_13157 * _13157) * _13157) * _13157) * _13161) * _13161) + (0.5 * powr(_13157, 64.0)))), _336._m6.xyz, float3(fast::max(_15977, _336._m6.w * _336._m30.w))), float3(_15968));
                    float4 _15682 = _15669;
                    _15682.x = _12569.x;
                    _15682.y = _12569.y;
                    _15682.z = _12569.z;
                    _15987 = _15682;
                }
                else
                {
                    _15987 = mix(float4(_1039._m26, _1039._m26, _1039._m26, _1039._m27), _3835, float4(((1.0 - _12620) * (1.0 - _15968)) * _15975));
                }
                _15986 = _15987;
                break;
            } while(false);
            out.m_3483 = _15986;
        }
        if (_336._m26 == 1)
        {
            float3 _16714;
            do
            {
                int3 _13345 = clamp(int3(floor(((_3489._m0 - _336._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_336._m5._m3.xyz) - int3(1));
                int _13372 = (((((_13345.z * int(_336._m5._m3.y)) + _13345.y) * int(_336._m5._m3.x)) + _13345.x) * 2) + 1;
                if (_1389._m0[_13372] < 3)
                {
                    _16714 = float3(0.0, 0.20000000298023223876953125, 1.0);
                    break;
                }
                else
                {
                    if (_1389._m0[_13372] < 6)
                    {
                        _16714 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                        break;
                    }
                    else
                    {
                        if (_1389._m0[_13372] < 9)
                        {
                            _16714 = float3(1.0, 0.60000002384185791015625, 0.0);
                            break;
                        }
                    }
                }
                _16714 = float3(1.0, 0.100000001490116119384765625, 0.0);
                break;
            } while(false);
            out.m_3483.x = _16714.x;
            out.m_3483.y = _16714.y;
            out.m_3483.z = _16714.z;
        }
        break;
    } while(false);
    return out;
}


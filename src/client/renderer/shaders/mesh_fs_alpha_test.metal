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

struct _1386
{
    int _m0[1];
};

struct _1403
{
    int _m0[1];
};

struct _2847
{
    float4 _m0;
    float4 _m1;
    float2 _m2;
};

struct _2849
{
    int _m0;
    _2847 _m1[1];
};

struct _2879
{
    int _m0;
    _2847 _m1[1];
};

struct _2886
{
    uint4 _m0[4];
    float _m1;
};

constant float _15649 = {};
constant float3 _15658 = {};
constant float4 _15683 = {};
constant float4 _17584 = {};

constant spvUnsafeArray<float2, 16> _2466 = spvUnsafeArray<float2, 16>({ float2(0.2770744860172271728515625, 0.69514548778533935546875), float2(-0.59327852725982666015625, -0.1203283965587615966796875), float2(0.449474990367889404296875, 0.246909797191619873046875), float2(-0.1460638940334320068359375, -0.5679666996002197265625), float2(0.64004981517791748046875, -0.407194793224334716796875), float2(-0.3631913959980010986328125, 0.79357779026031494140625), float2(0.124885700643062591552734375, -0.897523820400238037109375), float2(-0.7720317840576171875, 0.443845808506011962890625), float2(0.88518059253692626953125, 0.1653372943401336669921875), float2(-0.52380120754241943359375, -0.726029574871063232421875), float2(0.3642682135105133056640625, 0.596805393695831298828125), float2(-0.833170115947723388671875, -0.33283460140228271484375), float2(0.552725970745086669921875, -0.698580920696258544921875), float2(-0.24071229994297027587890625, 0.3153156936168670654296875), float2(0.72694051265716552734375, -0.14306400716304779052734375), float2(-0.64446747303009033203125, 0.64446747303009033203125) });

struct main0_out
{
    float4 m_3458 [[color(0)]];
    float m_3414 [[color(1)]];
};

struct main0_in
{
    float3 m_3464_m0 [[user(locn0)]];
    float3 m_3464_m1 [[user(locn1)]];
    float3 m_3464_m2 [[user(locn2)]];
    float3 m_3464_m3 [[user(locn3)]];
    float3 m_3464_m4 [[user(locn4)]];
    float3 m_3464_m5 [[user(locn5)]];
    float2 m_3464_m6 [[user(locn6)]];
    float3 m_3464_m7 [[user(locn7)]];
    float4 m_3464_m8 [[user(locn8)]];
    float3 m_3464_m9 [[user(locn9)]];
    float3 m_3464_m10 [[user(locn10)]];
    float m_3464_m11 [[user(locn11)]];
    float m_3299 [[user(locn13)]];
};

fragment main0_out main0(main0_in in [[stage_in]], constant _333& _335 [[buffer(0)]], constant _2886& _2888 [[buffer(1)]], constant _1036& _1038 [[buffer(2)]], const device _2849& _2851 [[buffer(3)]], const device _2879& _2881 [[buffer(4)]], const device _1386& _1388 [[buffer(5)]], const device _1403& _1405 [[buffer(6)]], texture2d_array<float> _1013 [[texture(0)]], depth2d<float> _2199 [[texture(1)]], depth2d<float> _2210 [[texture(2)]], depth2d<float> _2221 [[texture(3)]], depth2d<float> _2232 [[texture(4)]], depth2d<float> _2243 [[texture(5)]], depth2d<float> _2250 [[texture(6)]], texture3d<float> _1462 [[texture(7)]], texture3d<float> _1477 [[texture(8)]], texturecube<float> _908 [[texture(9)]], texture2d<float> _1175 [[texture(10)]], texture2d<float> _1179 [[texture(11)]], depth2d_array<float> _1769 [[texture(12)]], texture2d<float> _1654 [[texture(13)]], sampler _1013Smplr [[sampler(0)]], sampler _2199Smplr [[sampler(1)]], sampler _2210Smplr [[sampler(2)]], sampler _2221Smplr [[sampler(3)]], sampler _2232Smplr [[sampler(4)]], sampler _2243Smplr [[sampler(5)]], sampler _2250Smplr [[sampler(6)]], sampler _1462Smplr [[sampler(7)]], sampler _1477Smplr [[sampler(8)]], sampler _908Smplr [[sampler(9)]], sampler _1175Smplr [[sampler(10)]], sampler _1179Smplr [[sampler(11)]], sampler _1769Smplr [[sampler(12)]], sampler _1654Smplr [[sampler(13)]], float4 gl_FragCoord [[position]])
{
    main0_out out = {};
    _259 _3464 = {};
    _3464._m0 = in.m_3464_m0;
    _3464._m1 = in.m_3464_m1;
    _3464._m2 = in.m_3464_m2;
    _3464._m3 = in.m_3464_m3;
    _3464._m4 = in.m_3464_m4;
    _3464._m5 = in.m_3464_m5;
    _3464._m6 = in.m_3464_m6;
    _3464._m7 = in.m_3464_m7;
    _3464._m8 = in.m_3464_m8;
    _3464._m9 = in.m_3464_m9;
    _3464._m10 = in.m_3464_m10;
    _3464._m11 = in.m_3464_m11;
    do
    {
        out.m_3414 = gl_FragCoord.z;
        bool _3421 = _2888._m1 > 0.0;
        bool _3431;
        if (_3421)
        {
            _3431 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy, float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) < _2888._m1;
        }
        else
        {
            _3431 = _3421;
        }
        if (_3431)
        {
            discard_fragment();
        }
        bool _3437 = _2888._m1 < 0.0;
        bool _3448;
        if (_3437)
        {
            _3448 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy, float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) >= (1.0 + _2888._m1);
        }
        else
        {
            _3448 = _3437;
        }
        if (_3448)
        {
            discard_fragment();
        }
        if (_335._m25 != 0)
        {
            out.m_3458 = float4(1.0);
            break;
        }
        float3 _3469 = fast::normalize(-_3464._m2);
        float _3474 = length(_3464._m2);
        bool _3484 = _1038._m14 == 0;
        if (_3484)
        {
            float3 _3937 = float3(_3464._m6, 0.0);
            float4 _3938 = _1013.sample(_1013Smplr, _3937.xy, uint(rint(_3937.z)));
            if ((_1038._m7 & 1024) == 1024)
            {
                if (_3938.w < _1038._m8)
                {
                    discard_fragment();
                }
            }
            float4 _16427;
            do
            {
                if (int3(_1013.get_width(), _1013.get_height(), _1013.get_array_size()).z < 4)
                {
                    _16427 = float4(0.0);
                    break;
                }
                float3 _3955 = float3(_3464._m6, 3.0);
                _16427 = _1013.sample(_1013Smplr, _3955.xy, uint(rint(_3955.z)));
                break;
            } while(false);
            float3 _3519 = _3938.xyz * (1.0 - _16427.w);
            _3938.x = _3519.x;
            _3938.y = _3519.y;
            _3938.z = _3519.z;
            float3 _3538 = _3938.xyz + ((_1038._m34[0] * _16427.x).xyz * _16427.w);
            float4 _15019 = _3938;
            _15019.x = _3538.x;
            _15019.y = _3538.y;
            _15019.z = _3538.z;
            float3 _3557 = _15019.xyz + ((_1038._m34[1] * _16427.y).xyz * _16427.w);
            float4 _15027 = _15019;
            _15027.x = _3557.x;
            _15027.y = _3557.y;
            _15027.z = _3557.z;
            float3 _3576 = _15027.xyz + ((_1038._m34[2] * _16427.z).xyz * _16427.w);
            float4 _15035 = _15027;
            _15035.x = _3576.x;
            _15035.y = _3576.y;
            _15035.z = _3576.z;
            float4 _16432;
            if (_335._m26 == 2)
            {
                float3 _16430;
                do
                {
                    int3 _4018 = clamp(int3(floor(((_3464._m0 - _335._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_335._m5._m3.xyz) - int3(1));
                    int _4045 = (((((_4018.z * int(_335._m5._m3.y)) + _4018.y) * int(_335._m5._m3.x)) + _4018.x) * 2) + 1;
                    if (_1388._m0[_4045] < 3)
                    {
                        _16430 = float3(0.0, 0.20000000298023223876953125, 1.0);
                        break;
                    }
                    else
                    {
                        if (_1388._m0[_4045] < 6)
                        {
                            _16430 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                            break;
                        }
                        else
                        {
                            if (_1388._m0[_4045] < 9)
                            {
                                _16430 = float3(1.0, 0.60000002384185791015625, 0.0);
                                break;
                            }
                        }
                    }
                    _16430 = float3(1.0, 0.100000001490116119384765625, 0.0);
                    break;
                } while(false);
                float3 _3967 = _16430 * (0.5 + dot(_15035.xyz, float3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625)));
                float4 _15044 = _15035;
                _15044.x = _3967.x;
                _15044.y = _3967.y;
                _15044.z = _3967.z;
                _16432 = _15044;
            }
            else
            {
                _16432 = _15035;
            }
            out.m_3458 = _16432 * _3464._m8;
            float _4082 = fast::clamp((_3474 - _335._m17) * 0.0078125, 0.0, 1.0);
            float3 _16570;
            float3 _16571;
            float3 _16576;
            float4 _16591;
            float3 _16595;
            if (_4082 < 1.0)
            {
                float4 _16498;
                float3 _16499;
                if ((_1038._m14 & 131072) == 131072)
                {
                    _16499 = fast::normalize(_3464._m3);
                    _16498 = float4(_16432.xyz, powr(1.0 + _1038._m11, 4.0));
                }
                else
                {
                    float3 _4214 = float3(_3464._m6, 1.0);
                    float3 _4225 = float3(_1038._m9, _1038._m9, 1.0);
                    float3 _4250 = float3(_3464._m6, 2.0);
                    float4 _4251 = _1013.sample(_1013Smplr, _4250.xy, uint(rint(_4250.z)));
                    float3 _4256 = _4251.xyz * _1038._m10;
                    float4 _15050;
                    _15050.x = _4256.x;
                    _15050.y = _4256.y;
                    _15050.z = _4256.z;
                    float2 _4283;
                    _4283.x = _1013.calculate_clamped_lod(_1013Smplr, _3464._m6);
                    _4283.y = _1013.calculate_unclamped_lod(_1013Smplr, _3464._m6);
                    float _4305 = powr(1.0 + (_1038._m11 * _4251.w), 4.0);
                    _16499 = fast::normalize(float3x3(_3464._m4, _3464._m5, _3464._m3) * (((_1013.sample(_1013Smplr, _4214.xy, uint(rint(_4214.z))).xyz * 2.0) - float3(1.0)) * _4225));
                    _16498 = float4(_15050.xyz * powr((_4305 + 8.0) / (powr(1.0 + _1038._m11, 4.0) + 8.0), 0.4545454680919647216796875), _4305 * fast::min(1.0 / (1.0 + (_4305 * ((1.0 / fast::clamp(length(((_1013.sample(_1013Smplr, _4214.xy, uint(rint(_4214.z)), level(0.0)).xyz * 2.0) - float3(1.0)) * _4225), 0.0, 1.0)) - 1.0))), 1.0 / (1.0 + (_4305 * ((1.0 / fast::clamp(length(((_1013.sample(_1013Smplr, _4214.xy, uint(rint(_4214.z)), level(fast::max(1.0, _4283.x))).xyz * 2.0) - float3(1.0)) * _4225), 0.0, 1.0)) - 1.0)))));
                }
                float3 _4376 = powr(fast::max(_16498.xyz, float3(0.0)), float3(2.2000000476837158203125));
                float4 _15065 = _16498;
                _15065.x = _4376.x;
                _15065.y = _4376.y;
                _15065.z = _4376.z;
                float _4384 = fract(sin(dot(_3464._m0, float3(12.98980045318603515625, 78.233001708984375, 45.16400146484375))) * 43758.546875) * 6.28318500518798828125;
                float _4094 = sin(_4384);
                float _4096 = cos(_4384);
                float3 _4499 = fast::normalize(_3464._m1);
                float _4520 = 0.5 * _4499.z;
                float4 _4558 = _1477.sample(_1477Smplr, _3464._m7);
                float4 _4565 = _1477.sample(_1477Smplr, _3464._m7);
                float _4530 = fast::max(0.25, _4558.y) * (1.0 - (_4565.x * _335._m16));
                float3 _16501;
                _16501 = float3(0.0);
                for (int _16500 = 0; _16500 < _335._m27; )
                {
                    float3 _4618 = (_335._m29[_16500]._m1.xyz * _335._m29[_16500]._m1.w) * _335._m13;
                    _16501 += (powr(fast::max(mix(float3(dot(_4618, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _4618, float3(_335._m14)), float3(0.0)), float3(2.2000000476837158203125)) * fast::max(_335._m29[_16500]._m0.z, 0.0));
                    _16500++;
                    continue;
                }
                float3 _4553 = (powr(fast::max((powr(float3(2.0) + _908.sample(_908Smplr, _4499, level(6.0)).xyz, float3(2.0)) * float3(_335._m12)) * _4530, float3(0.0)), float3(2.2000000476837158203125)) * mix(0.5, 1.0, 0.5 + _4520)) + (((_16501 * float3(0.1500000059604644775390625, 0.1599999964237213134765625, 0.0900000035762786865234375)) * powr(fast::max(float3(_4530), float3(0.0)), float3(2.2000000476837158203125))) * (0.5 - _4520));
                float3 _16513;
                float3 _16516;
                if (_335._m23 == 0)
                {
                    int3 _4659 = clamp(int3(floor(((_3464._m0 - _335._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_335._m5._m3.xyz) - int3(1));
                    int _4680 = ((((_4659.z * int(_335._m5._m3.y)) + _4659.y) * int(_335._m5._m3.x)) + _4659.x) * 2;
                    int _4686 = _4680 + 1;
                    float3 _16514;
                    float3 _16517;
                    _16517 = float3(0.0);
                    _16514 = float3(0.0);
                    float3 _17124;
                    float3 _17125;
                    for (int _16502 = 0; _16502 < _1388._m0[_4686]; _16517 = _17125, _16514 = _17124, _16502++)
                    {
                        int _4429 = _1388._m0[_4680] + _16502;
                        do
                        {
                            float3 _4723 = _2851._m1[_1405._m0[_4429]]._m0.xyz - _3464._m0;
                            float _4732 = fast::clamp(1.0 - (length(_4723) / _2851._m1[_1405._m0[_4429]]._m0.w), 0.0, 1.0);
                            if (_4732 <= 0.0)
                            {
                                _17125 = _16517;
                                _17124 = _16514;
                                break;
                            }
                            float3 _4746 = fast::normalize(_335._m2 * float4(_4723, 0.0)).xyz;
                            float _4761 = dot(_4746, _16499);
                            float _16972;
                            if ((((_1038._m7 & 112) != int(0u)) || ((_1038._m7 & 8) != int(0u))) || (_1038._m14 != 0))
                            {
                                _16972 = abs(_4761);
                            }
                            else
                            {
                                _16972 = fast::max(0.0, _4761);
                            }
                            if ((_4732 * _16972) <= 0.0)
                            {
                                _17125 = _16517;
                                _17124 = _16514;
                                break;
                            }
                            float3 _4833 = (_2851._m1[_1405._m0[_4429]]._m1.xyz * _2851._m1[_1405._m0[_4429]]._m1.w) * _335._m13;
                            float3 _4846 = powr(fast::max(mix(float3(dot(_4833, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _4833, float3(_335._m14)) * _4732, float3(0.0)), float3(2.2000000476837158203125));
                            float _17030;
                            do
                            {
                                if (_2851._m1[_1405._m0[_4429]]._m2.x < 0.0)
                                {
                                    _17030 = 1.0;
                                    break;
                                }
                                float2 _4909 = float2(int2(_2199.get_width(), _2199.get_height()));
                                float2 _4916 = _2851._m1[_1405._m0[_4429]]._m2 / _4909;
                                float3 _4926 = _3464._m0 - _2851._m1[_1405._m0[_4429]]._m0.xyz;
                                float _4938 = ((_2851._m1[_1405._m0[_4429]]._m0.w * 3.0) * (length(_4926) / _2851._m1[_1405._m0[_4429]]._m0.w)) * 0.004999999888241291046142578125;
                                float3 _4960 = (_3464._m0 + ((_3464._m1 * _4938) * (1.0 - fast::max(dot(_3464._m1, fast::normalize(-_4926)), 0.0)))) - _2851._m1[_1405._m0[_4429]]._m0.xyz;
                                float _4966 = length(_4960) / _2851._m1[_1405._m0[_4429]]._m0.w;
                                float3 _5097 = abs(_4960);
                                float _5099 = _5097.x;
                                float _5101 = _5097.y;
                                bool _5102 = _5099 >= _5101;
                                bool _5110;
                                if (_5102)
                                {
                                    _5110 = _5099 >= _5097.z;
                                }
                                else
                                {
                                    _5110 = _5102;
                                }
                                int _16975;
                                if (_5110)
                                {
                                    _16975 = (_4960.x > 0.0) ? 0 : 1;
                                }
                                else
                                {
                                    bool _5136 = _5101 >= _5099;
                                    bool _5144;
                                    if (_5136)
                                    {
                                        _5144 = _5101 >= _5097.z;
                                    }
                                    else
                                    {
                                        _5144 = _5136;
                                    }
                                    int _16977;
                                    if (_5144)
                                    {
                                        _16977 = (_4960.y > 0.0) ? 2 : 3;
                                    }
                                    else
                                    {
                                        _16977 = (_4960.z > 0.0) ? 4 : 5;
                                    }
                                    _16975 = _16977;
                                }
                                float3 _16980;
                                float3 _16985;
                                if (_16975 == 0)
                                {
                                    _16985 = float3(0.0, -1.0, 0.0);
                                    _16980 = float3(0.0, 0.0, -1.0);
                                }
                                else
                                {
                                    float3 _16981;
                                    float3 _16986;
                                    if (_16975 == 1)
                                    {
                                        _16986 = float3(0.0, -1.0, 0.0);
                                        _16981 = float3(0.0, 0.0, 1.0);
                                    }
                                    else
                                    {
                                        float3 _16982;
                                        float3 _16987;
                                        if (_16975 == 2)
                                        {
                                            _16987 = float3(0.0, 0.0, 1.0);
                                            _16982 = float3(1.0, 0.0, 0.0);
                                        }
                                        else
                                        {
                                            bool _5208 = _16975 == 3;
                                            float3 _16983;
                                            if (_5208)
                                            {
                                                _16983 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                _16983 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_16975 == 4));
                                            }
                                            _16987 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_5208));
                                            _16982 = _16983;
                                        }
                                        _16986 = _16987;
                                        _16981 = _16982;
                                    }
                                    _16985 = _16986;
                                    _16980 = _16981;
                                }
                                float2 _4978 = float2(0.5) / _4909;
                                float2 _4981 = _4916 + _4978;
                                float2 _4987 = (_4916 + float2(0.03125)) - _4978;
                                float _4994 = _4732 * fast::clamp(1.0 - (_3474 * 0.00048828125), 0.0, 1.0);
                                int _16990;
                                if (_4994 > 0.300000011920928955078125)
                                {
                                    _16990 = 1;
                                }
                                else
                                {
                                    _16990 = (_4994 > 0.100000001490116119384765625) ? 2 : 4;
                                }
                                int _5007 = max(1, (_335._m18 / _16990));
                                float _16992;
                                _16992 = 0.0;
                                float _5081;
                                for (int _16991 = 0; _16991 < _5007; _16992 = _5081, _16991++)
                                {
                                    float3 _5053 = _4960 + (((_16980 * ((_4096 * _2466[_16991].x) - (_4094 * _2466[_16991].y))) - (_16985 * ((_4094 * _2466[_16991].x) + (_4096 * _2466[_16991].y)))) * _4938);
                                    float3 _5225 = abs(_5053);
                                    float _5227 = _5225.x;
                                    float _5229 = _5225.y;
                                    bool _5230 = _5227 >= _5229;
                                    bool _5238;
                                    if (_5230)
                                    {
                                        _5238 = _5227 >= _5225.z;
                                    }
                                    else
                                    {
                                        _5238 = _5230;
                                    }
                                    float _16993;
                                    float _16998;
                                    float _17003;
                                    int _17008;
                                    if (_5238)
                                    {
                                        bool _5244 = _5053.x > 0.0;
                                        float _16994;
                                        if (_5244)
                                        {
                                            _16994 = -_5053.z;
                                        }
                                        else
                                        {
                                            _16994 = _5053.z;
                                        }
                                        _17008 = _5244 ? 0 : 1;
                                        _17003 = _5227;
                                        _16998 = -_5053.y;
                                        _16993 = _16994;
                                    }
                                    else
                                    {
                                        bool _5264 = _5229 >= _5227;
                                        bool _5272;
                                        if (_5264)
                                        {
                                            _5272 = _5229 >= _5225.z;
                                        }
                                        else
                                        {
                                            _5272 = _5264;
                                        }
                                        float _16995;
                                        float _17000;
                                        float _17005;
                                        int _17010;
                                        if (_5272)
                                        {
                                            bool _5278 = _5053.y > 0.0;
                                            float _17001;
                                            if (_5278)
                                            {
                                                _17001 = _5053.z;
                                            }
                                            else
                                            {
                                                _17001 = -_5053.z;
                                            }
                                            _17010 = _5278 ? 2 : 3;
                                            _17005 = _5229;
                                            _17000 = _17001;
                                            _16995 = _5053.x;
                                        }
                                        else
                                        {
                                            bool _5296 = _5053.z > 0.0;
                                            float _16997;
                                            if (_5296)
                                            {
                                                _16997 = _5053.x;
                                            }
                                            else
                                            {
                                                _16997 = -_5053.x;
                                            }
                                            _17010 = _5296 ? 4 : 5;
                                            _17005 = _5225.z;
                                            _17000 = -_5053.y;
                                            _16995 = _16997;
                                        }
                                        _17008 = _17010;
                                        _17003 = _17005;
                                        _16998 = _17000;
                                        _16993 = _16995;
                                    }
                                    float2 _5321 = (float2(_16993, _16998) / float2(2.0 * _17003)) + float2(0.5);
                                    _5321.y = 1.0 - _5321.y;
                                    float3 _5077 = float3(fast::clamp(_4916 + (_5321 * float2(0.03125)), _4981, _4987), _4966);
                                    float _17013;
                                    do
                                    {
                                        if (_17008 == 0)
                                        {
                                            _17013 = _2199.sample_compare(_2199Smplr, _5077.xy, _4966);
                                            break;
                                        }
                                        else
                                        {
                                            if (_17008 == 1)
                                            {
                                                _17013 = _2210.sample_compare(_2210Smplr, _5077.xy, _4966);
                                                break;
                                            }
                                            else
                                            {
                                                if (_17008 == 2)
                                                {
                                                    _17013 = _2221.sample_compare(_2221Smplr, _5077.xy, _4966);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_17008 == 3)
                                                    {
                                                        _17013 = _2232.sample_compare(_2232Smplr, _5077.xy, _4966);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_17008 == 4)
                                                        {
                                                            _17013 = _2243.sample_compare(_2243Smplr, _5077.xy, _4966);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            _17013 = _2250.sample_compare(_2250Smplr, _5077.xy, _4966);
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
                                    _5081 = _16992 + _17013;
                                }
                                _17030 = _16992 / float(_5007);
                                break;
                            } while(false);
                            if (_17030 <= 0.0)
                            {
                                _17125 = _16517;
                                _17124 = _16514;
                                break;
                            }
                            _17125 = _16517 + ((_4846 * _16972) * _17030);
                            _17124 = _16514 + (((_4846 * _17030) * _15065.xyz) * powr(fast::max(0.0, dot(fast::normalize(_4746 + _3469), _16499)), _16498.w));
                            break;
                        } while(false);
                    }
                    _16516 = _16517;
                    _16513 = _16514;
                }
                else
                {
                    _16516 = float3(0.0);
                    _16513 = float3(0.0);
                }
                float3 _16512;
                float3 _16515;
                _16515 = _16516;
                _16512 = _16513;
                spvUnsafeArray<uint4, 4> _4397;
                float3 _17317;
                float3 _17318;
                for (int _16503 = 0; _16503 < _2881._m0; _16515 = _17318, _16512 = _17317, _16503++)
                {
                    _4397[0] = _2888._m0[0u];
                    _4397[1] = _2888._m0[1u];
                    _4397[2] = _2888._m0[2u];
                    _4397[3] = _2888._m0[3u];
                    if ((_4397[_16503 >> 7][(_16503 >> 5) & 3] & (1u << uint(_16503 & 31))) != 0u)
                    {
                        float3 _16944;
                        float3 _16945;
                        do
                        {
                            float3 _5447 = _2881._m1[_16503]._m0.xyz - _3464._m0;
                            float _5456 = fast::clamp(1.0 - (length(_5447) / _2881._m1[_16503]._m0.w), 0.0, 1.0);
                            if (_5456 <= 0.0)
                            {
                                _16945 = _16515;
                                _16944 = _16512;
                                break;
                            }
                            float3 _5470 = fast::normalize(_335._m2 * float4(_5447, 0.0)).xyz;
                            float _5485 = dot(_5470, _16499);
                            float _16792;
                            if ((((_1038._m7 & 112) != int(0u)) || ((_1038._m7 & 8) != int(0u))) || (_1038._m14 != 0))
                            {
                                _16792 = abs(_5485);
                            }
                            else
                            {
                                _16792 = fast::max(0.0, _5485);
                            }
                            if ((_5456 * _16792) <= 0.0)
                            {
                                _16945 = _16515;
                                _16944 = _16512;
                                break;
                            }
                            float3 _5557 = (_2881._m1[_16503]._m1.xyz * _2881._m1[_16503]._m1.w) * _335._m13;
                            float3 _5570 = powr(fast::max(mix(float3(dot(_5557, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _5557, float3(_335._m14)) * _5456, float3(0.0)), float3(2.2000000476837158203125));
                            float _16850;
                            do
                            {
                                if (_2881._m1[_16503]._m2.x < 0.0)
                                {
                                    _16850 = 1.0;
                                    break;
                                }
                                float2 _5633 = float2(int2(_2199.get_width(), _2199.get_height()));
                                float2 _5640 = _2881._m1[_16503]._m2 / _5633;
                                float3 _5650 = _3464._m0 - _2881._m1[_16503]._m0.xyz;
                                float _5662 = ((_2881._m1[_16503]._m0.w * 3.0) * (length(_5650) / _2881._m1[_16503]._m0.w)) * 0.004999999888241291046142578125;
                                float3 _5684 = (_3464._m0 + ((_3464._m1 * _5662) * (1.0 - fast::max(dot(_3464._m1, fast::normalize(-_5650)), 0.0)))) - _2881._m1[_16503]._m0.xyz;
                                float _5690 = length(_5684) / _2881._m1[_16503]._m0.w;
                                float3 _5821 = abs(_5684);
                                float _5823 = _5821.x;
                                float _5825 = _5821.y;
                                bool _5826 = _5823 >= _5825;
                                bool _5834;
                                if (_5826)
                                {
                                    _5834 = _5823 >= _5821.z;
                                }
                                else
                                {
                                    _5834 = _5826;
                                }
                                int _16795;
                                if (_5834)
                                {
                                    _16795 = (_5684.x > 0.0) ? 0 : 1;
                                }
                                else
                                {
                                    bool _5860 = _5825 >= _5823;
                                    bool _5868;
                                    if (_5860)
                                    {
                                        _5868 = _5825 >= _5821.z;
                                    }
                                    else
                                    {
                                        _5868 = _5860;
                                    }
                                    int _16797;
                                    if (_5868)
                                    {
                                        _16797 = (_5684.y > 0.0) ? 2 : 3;
                                    }
                                    else
                                    {
                                        _16797 = (_5684.z > 0.0) ? 4 : 5;
                                    }
                                    _16795 = _16797;
                                }
                                float3 _16800;
                                float3 _16805;
                                if (_16795 == 0)
                                {
                                    _16805 = float3(0.0, -1.0, 0.0);
                                    _16800 = float3(0.0, 0.0, -1.0);
                                }
                                else
                                {
                                    float3 _16801;
                                    float3 _16806;
                                    if (_16795 == 1)
                                    {
                                        _16806 = float3(0.0, -1.0, 0.0);
                                        _16801 = float3(0.0, 0.0, 1.0);
                                    }
                                    else
                                    {
                                        float3 _16802;
                                        float3 _16807;
                                        if (_16795 == 2)
                                        {
                                            _16807 = float3(0.0, 0.0, 1.0);
                                            _16802 = float3(1.0, 0.0, 0.0);
                                        }
                                        else
                                        {
                                            bool _5932 = _16795 == 3;
                                            float3 _16803;
                                            if (_5932)
                                            {
                                                _16803 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                _16803 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_16795 == 4));
                                            }
                                            _16807 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_5932));
                                            _16802 = _16803;
                                        }
                                        _16806 = _16807;
                                        _16801 = _16802;
                                    }
                                    _16805 = _16806;
                                    _16800 = _16801;
                                }
                                float2 _5702 = float2(0.5) / _5633;
                                float2 _5705 = _5640 + _5702;
                                float2 _5711 = (_5640 + float2(0.03125)) - _5702;
                                float _5718 = _5456 * fast::clamp(1.0 - (_3474 * 0.00048828125), 0.0, 1.0);
                                int _16810;
                                if (_5718 > 0.300000011920928955078125)
                                {
                                    _16810 = 1;
                                }
                                else
                                {
                                    _16810 = (_5718 > 0.100000001490116119384765625) ? 2 : 4;
                                }
                                int _5731 = max(1, (_335._m18 / _16810));
                                float _16812;
                                _16812 = 0.0;
                                float _5805;
                                for (int _16811 = 0; _16811 < _5731; _16812 = _5805, _16811++)
                                {
                                    float3 _5777 = _5684 + (((_16800 * ((_4096 * _2466[_16811].x) - (_4094 * _2466[_16811].y))) - (_16805 * ((_4094 * _2466[_16811].x) + (_4096 * _2466[_16811].y)))) * _5662);
                                    float3 _5949 = abs(_5777);
                                    float _5951 = _5949.x;
                                    float _5953 = _5949.y;
                                    bool _5954 = _5951 >= _5953;
                                    bool _5962;
                                    if (_5954)
                                    {
                                        _5962 = _5951 >= _5949.z;
                                    }
                                    else
                                    {
                                        _5962 = _5954;
                                    }
                                    float _16813;
                                    float _16818;
                                    float _16823;
                                    int _16828;
                                    if (_5962)
                                    {
                                        bool _5968 = _5777.x > 0.0;
                                        float _16814;
                                        if (_5968)
                                        {
                                            _16814 = -_5777.z;
                                        }
                                        else
                                        {
                                            _16814 = _5777.z;
                                        }
                                        _16828 = _5968 ? 0 : 1;
                                        _16823 = _5951;
                                        _16818 = -_5777.y;
                                        _16813 = _16814;
                                    }
                                    else
                                    {
                                        bool _5988 = _5953 >= _5951;
                                        bool _5996;
                                        if (_5988)
                                        {
                                            _5996 = _5953 >= _5949.z;
                                        }
                                        else
                                        {
                                            _5996 = _5988;
                                        }
                                        float _16815;
                                        float _16820;
                                        float _16825;
                                        int _16830;
                                        if (_5996)
                                        {
                                            bool _6002 = _5777.y > 0.0;
                                            float _16821;
                                            if (_6002)
                                            {
                                                _16821 = _5777.z;
                                            }
                                            else
                                            {
                                                _16821 = -_5777.z;
                                            }
                                            _16830 = _6002 ? 2 : 3;
                                            _16825 = _5953;
                                            _16820 = _16821;
                                            _16815 = _5777.x;
                                        }
                                        else
                                        {
                                            bool _6020 = _5777.z > 0.0;
                                            float _16817;
                                            if (_6020)
                                            {
                                                _16817 = _5777.x;
                                            }
                                            else
                                            {
                                                _16817 = -_5777.x;
                                            }
                                            _16830 = _6020 ? 4 : 5;
                                            _16825 = _5949.z;
                                            _16820 = -_5777.y;
                                            _16815 = _16817;
                                        }
                                        _16828 = _16830;
                                        _16823 = _16825;
                                        _16818 = _16820;
                                        _16813 = _16815;
                                    }
                                    float2 _6045 = (float2(_16813, _16818) / float2(2.0 * _16823)) + float2(0.5);
                                    _6045.y = 1.0 - _6045.y;
                                    float3 _5801 = float3(fast::clamp(_5640 + (_6045 * float2(0.03125)), _5705, _5711), _5690);
                                    float _16833;
                                    do
                                    {
                                        if (_16828 == 0)
                                        {
                                            _16833 = _2199.sample_compare(_2199Smplr, _5801.xy, _5690);
                                            break;
                                        }
                                        else
                                        {
                                            if (_16828 == 1)
                                            {
                                                _16833 = _2210.sample_compare(_2210Smplr, _5801.xy, _5690);
                                                break;
                                            }
                                            else
                                            {
                                                if (_16828 == 2)
                                                {
                                                    _16833 = _2221.sample_compare(_2221Smplr, _5801.xy, _5690);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_16828 == 3)
                                                    {
                                                        _16833 = _2232.sample_compare(_2232Smplr, _5801.xy, _5690);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_16828 == 4)
                                                        {
                                                            _16833 = _2243.sample_compare(_2243Smplr, _5801.xy, _5690);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            _16833 = _2250.sample_compare(_2250Smplr, _5801.xy, _5690);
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
                                    _5805 = _16812 + _16833;
                                }
                                _16850 = _16812 / float(_5731);
                                break;
                            } while(false);
                            if (_16850 <= 0.0)
                            {
                                _16945 = _16515;
                                _16944 = _16512;
                                break;
                            }
                            _16945 = _16515 + ((_5570 * _16792) * _16850);
                            _16944 = _16512 + (((_5570 * _16850) * _15065.xyz) * powr(fast::max(0.0, dot(fast::normalize(_5470 + _3469), _16499)), _16498.w));
                            break;
                        } while(false);
                        _17318 = _16945;
                        _17317 = _16944;
                    }
                    else
                    {
                        _17318 = _16515;
                        _17317 = _16512;
                    }
                }
                float3 _16566;
                do
                {
                    float4 _6221 = _1462.sample(_1462Smplr, _3464._m7);
                    float3 _6229 = ((_6221.xyz * 2.0) - float3(1.0)) * _335._m15;
                    float _6147 = length(_6229);
                    if (_6147 == 0.0)
                    {
                        _16566 = _16515;
                        break;
                    }
                    float _6173 = _6147 * ((dot(_3464._m3, fast::normalize(float3x3(_335._m2[0].xyz, _335._m2[1].xyz, _335._m2[2].xyz) * _6229)) < (-0.25)) ? 0.25 : 1.0);
                    if (_6173 == 0.0)
                    {
                        _16566 = _16515;
                        break;
                    }
                    float3 _6189 = (_3464._m0 * 0.0500000007450580596923828125) + float3(float(_335._m11) * 0.0005000000237487256526947021484375);
                    float3 _6244 = floor(_6189);
                    float3 _6247 = _6189 - _6244;
                    float3 _6255 = (_6247 * _6247) * (float3(3.0) - (_6247 * 2.0));
                    float3 _6329 = fract(_6244 * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6338 = _6329 + float3(dot(_6329, _6329.yxz + float3(19.1900005340576171875)));
                    float _6340 = _6338.x;
                    float _6342 = _6338.y;
                    float _6345 = _6338.z;
                    float3 _6372 = fract((_6244 + float3(1.0, 0.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6381 = _6372 + float3(dot(_6372, _6372.yxz + float3(19.1900005340576171875)));
                    float _6383 = _6381.x;
                    float _6385 = _6381.y;
                    float _6388 = _6381.z;
                    float _6269 = _6255.x;
                    float3 _6415 = fract((_6244 + float3(0.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6424 = _6415 + float3(dot(_6415, _6415.yxz + float3(19.1900005340576171875)));
                    float _6426 = _6424.x;
                    float _6428 = _6424.y;
                    float _6431 = _6424.z;
                    float3 _6458 = fract((_6244 + float3(1.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6467 = _6458 + float3(dot(_6458, _6458.yxz + float3(19.1900005340576171875)));
                    float _6469 = _6467.x;
                    float _6471 = _6467.y;
                    float _6474 = _6467.z;
                    float _6287 = _6255.z;
                    float3 _6501 = fract((_6244 + float3(0.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6510 = _6501 + float3(dot(_6501, _6501.yxz + float3(19.1900005340576171875)));
                    float _6512 = _6510.x;
                    float _6514 = _6510.y;
                    float _6517 = _6510.z;
                    float3 _6544 = fract((_6244 + float3(1.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6553 = _6544 + float3(dot(_6544, _6544.yxz + float3(19.1900005340576171875)));
                    float _6555 = _6553.x;
                    float _6557 = _6553.y;
                    float _6560 = _6553.z;
                    float3 _6587 = fract((_6244 + float3(0.0, 1.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6596 = _6587 + float3(dot(_6587, _6587.yxz + float3(19.1900005340576171875)));
                    float _6598 = _6596.x;
                    float _6600 = _6596.y;
                    float _6603 = _6596.z;
                    float3 _6630 = fract((_6244 + float3(1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6639 = _6630 + float3(dot(_6630, _6630.yxz + float3(19.1900005340576171875)));
                    float _6641 = _6639.x;
                    float _6643 = _6639.y;
                    float _6646 = _6639.z;
                    float _6324 = mix(mix(mix(dot(_6247, float3(-1.0) + (fract(float3((_6340 + _6342) * _6345, (_6340 + _6345) * _6342, (_6342 + _6345) * _6340)) * 2.0)), dot(_6247 - float3(1.0, 0.0, 0.0), float3(-1.0) + (fract(float3((_6383 + _6385) * _6388, (_6383 + _6388) * _6385, (_6385 + _6388) * _6383)) * 2.0)), _6269), mix(dot(_6247 - float3(0.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_6426 + _6428) * _6431, (_6426 + _6431) * _6428, (_6428 + _6431) * _6426)) * 2.0)), dot(_6247 - float3(1.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_6469 + _6471) * _6474, (_6469 + _6474) * _6471, (_6471 + _6474) * _6469)) * 2.0)), _6269), _6287), mix(mix(dot(_6247 - float3(0.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_6512 + _6514) * _6517, (_6512 + _6517) * _6514, (_6514 + _6517) * _6512)) * 2.0)), dot(_6247 - float3(1.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_6555 + _6557) * _6560, (_6555 + _6560) * _6557, (_6557 + _6560) * _6555)) * 2.0)), _6269), mix(dot(_6247 - float3(0.0, 1.0, 1.0), float3(-1.0) + (fract(float3((_6598 + _6600) * _6603, (_6598 + _6603) * _6600, (_6600 + _6603) * _6598)) * 2.0)), dot(_6247 - float3(1.0), float3(-1.0) + (fract(float3((_6641 + _6643) * _6646, (_6641 + _6646) * _6643, (_6643 + _6646) * _6641)) * 2.0)), _6269), _6287), _6255.y);
                    _16566 = _16515 + fast::max(float3(0.0), ((_4553 + _16515) * _6173) * fast::clamp(powr(1.019999980926513671875 - abs(_6324), 5.0), 0.0, 1.0));
                    break;
                } while(false);
                bool _6691 = (_1038._m7 & 112) != int(0u);
                bool _6695 = (_1038._m7 & 8) != int(0u);
                bool _6698 = _1038._m14 != 0;
                float3 _16568;
                float3 _16569;
                _16569 = _16566;
                _16568 = _16512;
                float3 _17331;
                float3 _17332;
                float _17477;
                float _16707;
                for (int _16567 = 0; _16567 < _335._m27; _16707 = _17477, _16569 = _17332, _16568 = _17331, _16567++)
                {
                    float3 _6718 = fast::normalize(_335._m2 * float4(_335._m29[_16567]._m0.xyz, 0.0)).xyz;
                    float _6722 = dot(_6718, _16499);
                    float _16675;
                    if ((_6691 || _6695) || _6698)
                    {
                        _16675 = abs(_6722);
                    }
                    else
                    {
                        _16675 = fast::max(0.0, _6722);
                    }
                    if (_16675 <= 0.0)
                    {
                        _17477 = _16707;
                        _17332 = _16569;
                        _17331 = _16568;
                        continue;
                    }
                    float _16721;
                    if (_335._m29[_16567]._m5 > 0.0)
                    {
                        float _6837 = mix(1.0, _1654.sample(_1654Smplr, (((_3464._m0.xy + (_335._m41.xy * (_335._m41.z - _3464._m0.z))) - _335._m40.xy) * _335._m40.zw), level(0.0)).x, _335._m29[_16567]._m5 * fast::clamp(1.0 - ((_3464._m0.z - _335._m41.z) * _335._m41.w), 0.0, 1.0));
                        if (_6837 <= 0.0)
                        {
                            _17477 = _16707;
                            _17332 = _16569;
                            _17331 = _16568;
                            continue;
                        }
                        _16721 = _6837;
                    }
                    else
                    {
                        _16721 = 1.0;
                    }
                    float _16702;
                    do
                    {
                        if (_335._m29[_16567]._m3 == 0)
                        {
                            _16702 = 1.0;
                            break;
                        }
                        float2 _6889 = float2(1.0) / float2(int3(_1769.get_width(), _1769.get_height(), _1769.get_array_size()).xy);
                        bool _16694;
                        float _16703;
                        int _16678 = 0;
                        for (;;)
                        {
                            if (_16678 < _335._m29[_16567]._m3)
                            {
                                int _6972 = _16678 / 4;
                                int _6974 = spvSMod(_16678, 4);
                                float4 _6990 = _335._m29[_16567]._m7[_16678] * float4(_3464._m0 + (_4499 * _335._m29[_16567]._m2[_6972][_6974]), 1.0);
                                float _6993 = _6990.x * 0.5;
                                float _6994 = _6993 + 0.5;
                                float _6997 = _6990.y * 0.5;
                                float _6998 = 0.5 - _6997;
                                float _7000 = _6990.z;
                                float3 _7001 = float3(_6994, _6998, _7000);
                                float _7017 = _6889.x * 2.0;
                                float _7018 = fast::min(fast::min(_6994, _6998), fast::min(0.5 - _6993, _6997 + 0.5)) - _7017;
                                if ((isunordered(_7018, 0.0) || _7018 < 0.0))
                                {
                                    _16678++;
                                    continue;
                                }
                                float _7066 = float(_335._m29[_16567]._m4 + _16678);
                                int _16679;
                                float _16680;
                                _16680 = 0.0;
                                _16679 = -1;
                                float _16701;
                                for (; _16679 <= 1; _16680 = _16701, _16679++)
                                {
                                    _16701 = _16680;
                                    for (int _16699 = -1; _16699 <= 1; )
                                    {
                                        float4 _7093 = float4(_7001.xy + (float2(float(_16679), float(_16699)) * _6889), _7066, _7000);
                                        _16701 += _1769.sample_compare(_1769Smplr, _7093.xy, uint(rint(_7093.z)), _7000);
                                        _16699++;
                                        continue;
                                    }
                                }
                                float _7107 = _16680 * 0.111111111938953399658203125;
                                int _7038 = _16678 + 1;
                                bool _7044 = _335._m29[_16567]._m6 > 0.0;
                                float _16681;
                                if ((_7038 == _335._m29[_16567]._m3) && _7044)
                                {
                                    _16681 = mix(1.0, _7107, fast::clamp(_7018 / _335._m29[_16567]._m6, 0.0, 1.0));
                                }
                                else
                                {
                                    _16681 = _7107;
                                }
                                float _6914 = _7018 * 10.0;
                                bool _6916 = _6914 < 1.0;
                                bool _6923;
                                if (_6916)
                                {
                                    _6923 = _7038 < _335._m29[_16567]._m3;
                                }
                                else
                                {
                                    _6923 = _6916;
                                }
                                float _16691;
                                if (_6923)
                                {
                                    float4 _7132 = _335._m29[_16567]._m7[_7038] * float4(_3464._m0 + (_4499 * _335._m29[_16567]._m2[_7038 / 4][spvSMod(_7038, 4)]), 1.0);
                                    float _7135 = _7132.x * 0.5;
                                    float _7136 = _7135 + 0.5;
                                    float _7139 = _7132.y * 0.5;
                                    float _7140 = 0.5 - _7139;
                                    float _7142 = _7132.z;
                                    float3 _7143 = float3(_7136, _7140, _7142);
                                    float _7160 = fast::min(fast::min(_7136, _7140), fast::min(0.5 - _7135, _7139 + 0.5)) - _7017;
                                    float _16692;
                                    if (_7160 >= 0.0)
                                    {
                                        float _7208 = float(_335._m29[_16567]._m4 + _7038);
                                        int _16686;
                                        float _16687;
                                        _16687 = 0.0;
                                        _16686 = -1;
                                        float _16698;
                                        for (; _16686 <= 1; _16687 = _16698, _16686++)
                                        {
                                            _16698 = _16687;
                                            for (int _16696 = -1; _16696 <= 1; )
                                            {
                                                float4 _7235 = float4(_7143.xy + (float2(float(_16686), float(_16696)) * _6889), _7208, _7142);
                                                _16698 += _1769.sample_compare(_1769Smplr, _7235.xy, uint(rint(_7235.z)), _7142);
                                                _16696++;
                                                continue;
                                            }
                                        }
                                        float _7249 = _16687 * 0.111111111938953399658203125;
                                        float _16688;
                                        if (((_16678 + 2) == _335._m29[_16567]._m3) && _7044)
                                        {
                                            _16688 = mix(1.0, _7249, fast::clamp(_7160 / _335._m29[_16567]._m6, 0.0, 1.0));
                                        }
                                        else
                                        {
                                            _16688 = _7249;
                                        }
                                        _16692 = mix(_16688, _16681, _6914);
                                    }
                                    else
                                    {
                                        float _16693;
                                        if (_7044)
                                        {
                                            _16693 = mix(1.0, _16681, _6914);
                                        }
                                        else
                                        {
                                            _16693 = _16681;
                                        }
                                        _16692 = _16693;
                                    }
                                    _16691 = _16692;
                                }
                                else
                                {
                                    _16691 = _16681;
                                }
                                _16703 = _16691;
                                _16694 = true;
                                break;
                            }
                            else
                            {
                                _16703 = _16707;
                                _16694 = false;
                                break;
                            }
                        }
                        if (_16694)
                        {
                            _16702 = _16703;
                            break;
                        }
                        _16702 = 1.0;
                        break;
                    } while(false);
                    float _6764 = _16721 * _16702;
                    if (_6764 <= 0.0)
                    {
                        _17477 = _16702;
                        _17332 = _16569;
                        _17331 = _16568;
                        continue;
                    }
                    float3 _7269 = (_335._m29[_16567]._m1.xyz * _335._m29[_16567]._m1.w) * _335._m13;
                    float3 _7282 = powr(fast::max(mix(float3(dot(_7269, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _7269, float3(_335._m14)), float3(0.0)), float3(2.2000000476837158203125));
                    _17477 = _16702;
                    _17332 = _16569 + ((_7282 * _16675) * _6764);
                    _17331 = _16568 + (((_7282 * _6764) * _15065.xyz) * powr(fast::max(0.0, dot(fast::normalize(_6718 + _3469), _16499)), _16498.w));
                }
                _16595 = _16499;
                _16591 = _15065;
                _16576 = _16568;
                _16571 = _16569;
                _16570 = _4553;
            }
            else
            {
                _16595 = _15658;
                _16591 = _15683;
                _16576 = float3(0.0);
                _16571 = float3(0.0);
                _16570 = float3(0.0);
            }
            float3 _16585;
            float3 _16586;
            float3 _16587;
            if (_4082 > 0.0)
            {
                float3 _4120 = float3(_4082);
                bool _7334;
                if (_3484)
                {
                    _7334 = (_1038._m7 & 120) == 0;
                }
                else
                {
                    _7334 = _3484;
                }
                float3 _7337 = fast::normalize(_3464._m1);
                float3 _16573;
                _16573 = float3(0.0);
                float3 _17333;
                for (int _16572 = 0; _16572 < _335._m27; _16573 = _17333, _16572++)
                {
                    float _7350 = dot(_335._m29[_16572]._m0.xyz, _7337);
                    float _16653;
                    if (_7334)
                    {
                        _16653 = fast::max(0.0, _7350);
                    }
                    else
                    {
                        _16653 = abs(_7350);
                    }
                    if (_16653 <= 0.0)
                    {
                        _17333 = _16573;
                        continue;
                    }
                    float _16655;
                    if (_335._m29[_16572]._m5 > 0.0)
                    {
                        _16655 = mix(1.0, _1654.sample(_1654Smplr, (((_3464._m0.xy + (_335._m41.xy * (_335._m41.z - _3464._m0.z))) - _335._m40.xy) * _335._m40.zw), level(0.0)).x, _335._m29[_16572]._m5 * fast::clamp(1.0 - ((_3464._m0.z - _335._m41.z) * _335._m41.w), 0.0, 1.0));
                    }
                    else
                    {
                        _16655 = 1.0;
                    }
                    float _16668;
                    if (_16655 > 0.0)
                    {
                        float _16658;
                        do
                        {
                            int _7466 = _335._m29[_16572]._m3 - 1;
                            if (_7466 < 0)
                            {
                                _16658 = 1.0;
                                break;
                            }
                            float4 _7547 = _335._m29[_16572]._m7[_7466] * float4(_3464._m0 + (_7337 * _335._m29[_16572]._m2[_7466 / 4][spvSMod(_7466, 4)]), 1.0);
                            float _7550 = _7547.x * 0.5;
                            float _7551 = _7550 + 0.5;
                            float _7554 = _7547.y * 0.5;
                            float _7555 = 0.5 - _7554;
                            float _7557 = _7547.z;
                            float _7575 = fast::min(fast::min(_7551, _7555), fast::min(0.5 - _7550, _7554 + 0.5)) - ((float2(1.0) / float2(int3(_1769.get_width(), _1769.get_height(), _1769.get_array_size()).xy)).x * 2.0);
                            if ((isunordered(_7575, 0.0) || _7575 < 0.0))
                            {
                                _16658 = 1.0;
                                break;
                            }
                            float4 _7502 = float4(_7551, _7555, float(_335._m29[_16572]._m4 + _7466), _7557);
                            float _7504 = _1769.sample_compare(_1769Smplr, _7502.xy, uint(rint(_7502.z)), _7557);
                            float _16657;
                            if (_335._m29[_16572]._m6 > 0.0)
                            {
                                _16657 = mix(1.0, _7504, fast::clamp(_7575 / _335._m29[_16572]._m6, 0.0, 1.0));
                            }
                            else
                            {
                                _16657 = _7504;
                            }
                            _16658 = _16657;
                            break;
                        } while(false);
                        _16668 = _16655 * _16658;
                    }
                    else
                    {
                        _16668 = _16655;
                    }
                    float3 _7597 = (_335._m29[_16572]._m1.xyz * _335._m29[_16572]._m1.w) * _335._m13;
                    _17333 = _16573 + ((powr(fast::max(mix(float3(dot(_7597, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _7597, float3(_335._m14)), float3(0.0)), float3(2.2000000476837158203125)) * _16653) * _16668);
                }
                _16587 = mix(_16570, _3464._m9, _4120);
                _16586 = mix(_16571, _3464._m10 + _16573, _4120);
                _16585 = _16576 * (1.0 - _4082);
            }
            else
            {
                _16587 = _16570;
                _16586 = _16571;
                _16585 = _16576;
            }
            float4 _3619 = out.m_3458;
            float3 _7631 = powr(fast::max((powr(fast::max(_3619.xyz, float3(0.0)), float3(2.2000000476837158203125)) * ((_16587 * (1.0 - (in.m_3299 * _335._m16))) + _16586)) + _16585, float3(0.0)), float3(0.4545454680919647216796875));
            out.m_3458.x = _7631.x;
            out.m_3458.y = _7631.y;
            out.m_3458.z = _7631.z;
            if (_1038._m31 > 0.0)
            {
                float3 _16638;
                do
                {
                    float _7659 = 1.0 - _4082;
                    if (_7659 <= 0.0)
                    {
                        _16638 = out.m_3458.xyz;
                        break;
                    }
                    float3x3 _7674 = transpose(float3x3(_335._m2[0].xyz, _335._m2[1].xyz, _335._m2[2].xyz));
                    float3 _7681 = _7674 * reflect(-_3469, _16595);
                    float _7751 = _7681.z;
                    float _7777 = fast::max(dot(_7681, _335._m31.xyz), 0.0);
                    float _7781 = 1.0 - abs(_7751);
                    float _16635;
                    do
                    {
                        if (_335._m7.z <= 0.0)
                        {
                            _16635 = 0.0;
                            break;
                        }
                        float3 _7836 = fast::normalize(_7681);
                        float _7838 = _7836.z;
                        float _16634;
                        if (_7838 > 0.0)
                        {
                            float3 _7902 = -(_7674 * _335._m2[3].xyz);
                            float _7842 = _7902.z;
                            _16634 = fast::clamp((fast::max(_335._m35 - _7842, 0.0) + (_335._m37 * exp((-fast::max(fast::max(_7842, _335._m35) - _335._m35, 0.0)) / _335._m37))) / (_7838 * _335._m7.y), 0.0, 1.0);
                        }
                        else
                        {
                            _16634 = 1.0;
                        }
                        _16635 = ((_335._m6.w * _335._m34) * (1.0 - smoothstep(0.0, _335._m7.z, _7838))) * mix(_16634, 1.0, _335._m36);
                        break;
                    } while(false);
                    float3 _16637;
                    _16637 = float3(0.0);
                    for (int _16636 = 0; _16636 < _335._m27; )
                    {
                        float3 _7966 = (_335._m29[_16636]._m1.xyz * _335._m29[_16636]._m1.w) * _335._m13;
                        _16637 += (powr(fast::max(mix(float3(dot(_7966, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _7966, float3(_335._m14)), float3(0.0)), float3(2.2000000476837158203125)) * fast::max(_335._m29[_16636]._m0.z, 0.0));
                        _16636++;
                        continue;
                    }
                    float _7705 = 1.0 - fast::clamp(dot(_16595, _3469), 0.0, 1.0);
                    float _7708 = _7705 * _7705;
                    float3 _7712 = fast::min(_16591.xyz, float3(1.0));
                    float3 _7988 = fast::max(powr(fast::max(out.m_3458.xyz, float3(0.0)), float3(2.2000000476837158203125)) + ((((_7712 + ((float3(1.0) - _7712) * ((_7708 * _7708) * _7705))) * mix(_16637 * float3(0.1500000059604644775390625, 0.1599999964237213134765625, 0.0900000035762786865234375), powr(fast::max(mix((_908.sample(_908Smplr, float3(-_7681.x, _7681.y, _7751), level(fast::clamp(7.0 - log2(_16591.w + 1.0), 0.0, 6.0))).xyz * _335._m30.xyz) + (_335._m33.xyz * ((((((_7777 * _7777) * _7777) * _7777) * _7781) * _7781) + (0.5 * powr(_7777, 64.0)))), _335._m6.xyz, float3(fast::max(_16635, _335._m6.w * _335._m30.w))), float3(0.0)), float3(2.2000000476837158203125)), float3(smoothstep(-0.100000001490116119384765625, 0.100000001490116119384765625, _7751)))) * _1038._m31) * _7659), float3(0.0));
                    _16638 = powr(_7988, float3(0.4545454680919647216796875));
                    break;
                } while(false);
                out.m_3458.x = _16638.x;
                out.m_3458.y = _16638.y;
                out.m_3458.z = _16638.z;
            }
            float4 _3649 = out.m_3458;
            float _7997 = _335._m6.w * _335._m34;
            float3 _8071 = transpose(float3x3(_335._m2[0].xyz, _335._m2[1].xyz, _335._m2[2].xyz)) * _335._m2[3].xyz;
            float3 _8072 = -_8071;
            float _8024 = _8072.z;
            float _8028 = fast::min(_8024, _3464._m0.z);
            float _8032 = fast::max(_8024, _3464._m0.z);
            float _8035 = _8032 - _8028;
            float _16644;
            if (_8035 > 1.0)
            {
                _16644 = ((fast::min(_8032, _335._m35) - fast::min(_8028, _335._m35)) + (_335._m37 * (exp((-fast::max(fast::max(_8028, _335._m35) - _335._m35, 0.0)) / _335._m37) - exp((-fast::max(fast::max(_8032, _335._m35) - _335._m35, 0.0)) / _335._m37)))) / _8035;
            }
            else
            {
                _16644 = exp((-fast::max((0.5 * (_8028 + _8032)) - _335._m35, 0.0)) / _335._m37);
            }
            float3 _3662 = mix(_3649.xyz, _335._m6.xyz, float3(_7997 * smoothstep(_335._m7.x, fast::max(_335._m7.y, _335._m7.x + 1.0), _3474 * mix(_16644, 1.0, _335._m36))));
            out.m_3458.x = _3662.x;
            out.m_3458.y = _3662.y;
            out.m_3458.z = _3662.z;
            float _16649;
            do
            {
                if (_335._m6.w <= 0.0)
                {
                    _16649 = 0.0;
                    break;
                }
                float _16645;
                do
                {
                    if (_335._m28.y <= 0.0)
                    {
                        _16645 = 0.0;
                        break;
                    }
                    _16645 = smoothstep(_335._m28.x, fast::max(_335._m28.y, _335._m28.x + 1.0), distance(_8072, _3464._m0));
                    break;
                } while(false);
                float _16648;
                do
                {
                    if (_335._m7.w <= 0.0)
                    {
                        _16648 = 0.0;
                        break;
                    }
                    float _16647;
                    _16647 = 0.0;
                    for (int _16646 = 0; _16646 < 16; )
                    {
                        float2 _8239 = mix(_8072.xy, _3464._m0.xy, float2((float(_16646) + 0.5) * 0.0625));
                        float2 _8250 = fast::min(_8239 - _335._m8.xy, _335._m8.zw - _8239);
                        _16647 += (1.0 - smoothstep(0.0, _335._m7.w, fast::min(_8250.x, _8250.y)));
                        _16646++;
                        continue;
                    }
                    _16648 = 1.0 - exp(-(((_16647 * 0.375) * distance(_8072.xy, _3464._m0.xy)) / _335._m7.w));
                    break;
                } while(false);
                _16649 = _335._m6.w * fast::max(_16645, _16648);
                break;
            } while(false);
            if (_16649 > 0.0)
            {
                float4 _3678 = out.m_3458;
                float3 _8290 = fast::normalize(_3464._m0 + _8071);
                float4 _8324 = _908.sample(_908Smplr, float3(-_8290.x, _8290.yz));
                float _8347 = fast::max(dot(_8290, _335._m31.xyz), 0.0);
                float _8351 = 1.0 - abs(_8290.z);
                float _16651;
                do
                {
                    if (_335._m7.z <= 0.0)
                    {
                        _16651 = 0.0;
                        break;
                    }
                    float3 _8406 = fast::normalize(_8290);
                    float _8408 = _8406.z;
                    float _16650;
                    if (_8408 > 0.0)
                    {
                        _16650 = fast::clamp((fast::max(_335._m35 - _8024, 0.0) + (_335._m37 * exp((-fast::max(fast::max(_8024, _335._m35) - _335._m35, 0.0)) / _335._m37))) / (_8408 * _335._m7.y), 0.0, 1.0);
                    }
                    else
                    {
                        _16650 = 1.0;
                    }
                    _16651 = (_7997 * (1.0 - smoothstep(0.0, _335._m7.z, _8408))) * mix(_16650, 1.0, _335._m36);
                    break;
                } while(false);
                float3 _3686 = mix(_3678.xyz, mix((_8324.xyz * _335._m30.xyz) + (_335._m33.xyz * ((((((_8347 * _8347) * _8347) * _8347) * _8351) * _8351) + (0.5 * powr(_8347, 64.0)))), _335._m6.xyz, float3(fast::max(_16651, _335._m6.w * _335._m30.w))), float3(_16649));
                out.m_3458.x = _3686.x;
                out.m_3458.y = _3686.y;
                out.m_3458.z = _3686.z;
            }
        }
        else
        {
            float4 _15631;
            if ((_1038._m14 & 33554432) == 33554432)
            {
                float3 _8538 = transpose(float3x3(_335._m2[0].xyz, _335._m2[1].xyz, _335._m2[2].xyz)) * _335._m2[3].xyz;
                float3 _8539 = -_8538;
                float3 _8494 = fast::normalize(_3464._m0 + _8538);
                float3 _8499 = faceforward(fast::normalize(_3464._m1), _8494, _3464._m1);
                float _8504 = fast::clamp(1.0 + dot(_8499, _8494), 0.0, 1.0);
                float3 _8507 = reflect(_8494, _8499);
                float4 _8555 = _908.sample(_908Smplr, float3(-_8507.x, _8507.yz));
                float _8578 = fast::max(dot(_8507, _335._m31.xyz), 0.0);
                float _8582 = 1.0 - abs(_8507.z);
                float _15630;
                do
                {
                    if (_335._m7.z <= 0.0)
                    {
                        _15630 = 0.0;
                        break;
                    }
                    float3 _8637 = fast::normalize(_8507);
                    float _8639 = _8637.z;
                    float _15629;
                    if (_8639 > 0.0)
                    {
                        float _8643 = _8539.z;
                        _15629 = fast::clamp((fast::max(_335._m35 - _8643, 0.0) + (_335._m37 * exp((-fast::max(fast::max(_8643, _335._m35) - _335._m35, 0.0)) / _335._m37))) / (_8639 * _335._m7.y), 0.0, 1.0);
                    }
                    else
                    {
                        _15629 = 1.0;
                    }
                    _15630 = ((_335._m6.w * _335._m34) * (1.0 - smoothstep(0.0, _335._m7.z, _8639))) * mix(_15629, 1.0, _335._m36);
                    break;
                } while(false);
                float3 _8566 = mix((_8555.xyz * _335._m30.xyz) + (_335._m33.xyz * ((((((_8578 * _8578) * _8578) * _8578) * _8582) * _8582) + (0.5 * powr(_8578, 64.0)))), _335._m6.xyz, float3(fast::max(_15630, _335._m6.w * _335._m30.w)));
                _15631 = float4(_8566, mix(0.07999999821186065673828125, 1.0, (((_8504 * _8504) * _8504) * _8504) * _8504)) * _3464._m8;
            }
            else
            {
                float4 _15628;
                do
                {
                    if ((_1038._m14 & 2048) == 2048)
                    {
                        _15628 = mix(_1175.sample(_1175Smplr, _3464._m6), _1179.sample(_1179Smplr, _3464._m6), float4(_1038._m21));
                        break;
                    }
                    _15628 = _1175.sample(_1175Smplr, _3464._m6);
                    break;
                } while(false);
                _15631 = _15628 * _3464._m8;
            }
            float4 _15634;
            if (_335._m26 == 2)
            {
                float3 _15632;
                do
                {
                    int3 _8801 = clamp(int3(floor(((_3464._m0 - _335._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_335._m5._m3.xyz) - int3(1));
                    int _8828 = (((((_8801.z * int(_335._m5._m3.y)) + _8801.y) * int(_335._m5._m3.x)) + _8801.x) * 2) + 1;
                    if (_1388._m0[_8828] < 3)
                    {
                        _15632 = float3(0.0, 0.20000000298023223876953125, 1.0);
                        break;
                    }
                    else
                    {
                        if (_1388._m0[_8828] < 6)
                        {
                            _15632 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                            break;
                        }
                        else
                        {
                            if (_1388._m0[_8828] < 9)
                            {
                                _15632 = float3(1.0, 0.60000002384185791015625, 0.0);
                                break;
                            }
                        }
                    }
                    _15632 = float3(1.0, 0.100000001490116119384765625, 0.0);
                    break;
                } while(false);
                float3 _8750 = _15632 * (0.5 + dot(_15631.xyz, float3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625)));
                float4 _15328 = _15631;
                _15328.x = _8750.x;
                _15328.y = _8750.y;
                _15328.z = _8750.z;
                _15634 = _15328;
            }
            else
            {
                _15634 = _15631;
            }
            out.m_3458 = _15634;
            if ((_1038._m14 & 65536) == 65536)
            {
                float _8865 = fast::clamp((_3474 - _335._m17) * 0.0078125, 0.0, 1.0);
                float3 _15834;
                float3 _15835;
                float3 _15840;
                if (_8865 < 1.0)
                {
                    float4 _15762;
                    float3 _15763;
                    if ((_1038._m14 & 131072) == 131072)
                    {
                        _15763 = fast::normalize(_3464._m3);
                        _15762 = float4(_15634.xyz, powr(1.0 + _1038._m11, 4.0));
                    }
                    else
                    {
                        float3 _8997 = float3(_3464._m6, 1.0);
                        float3 _9008 = float3(_1038._m9, _1038._m9, 1.0);
                        float3 _9033 = float3(_3464._m6, 2.0);
                        float4 _9034 = _1013.sample(_1013Smplr, _9033.xy, uint(rint(_9033.z)));
                        float3 _9039 = _9034.xyz * _1038._m10;
                        float4 _15334;
                        _15334.x = _9039.x;
                        _15334.y = _9039.y;
                        _15334.z = _9039.z;
                        float2 _9066;
                        _9066.x = _1013.calculate_clamped_lod(_1013Smplr, _3464._m6);
                        _9066.y = _1013.calculate_unclamped_lod(_1013Smplr, _3464._m6);
                        float _9088 = powr(1.0 + (_1038._m11 * _9034.w), 4.0);
                        _15763 = fast::normalize(float3x3(_3464._m4, _3464._m5, _3464._m3) * (((_1013.sample(_1013Smplr, _8997.xy, uint(rint(_8997.z))).xyz * 2.0) - float3(1.0)) * _9008));
                        _15762 = float4(_15334.xyz * powr((_9088 + 8.0) / (powr(1.0 + _1038._m11, 4.0) + 8.0), 0.4545454680919647216796875), _9088 * fast::min(1.0 / (1.0 + (_9088 * ((1.0 / fast::clamp(length(((_1013.sample(_1013Smplr, _8997.xy, uint(rint(_8997.z)), level(0.0)).xyz * 2.0) - float3(1.0)) * _9008), 0.0, 1.0)) - 1.0))), 1.0 / (1.0 + (_9088 * ((1.0 / fast::clamp(length(((_1013.sample(_1013Smplr, _8997.xy, uint(rint(_8997.z)), level(fast::max(1.0, _9066.x))).xyz * 2.0) - float3(1.0)) * _9008), 0.0, 1.0)) - 1.0)))));
                    }
                    float3 _9159 = powr(fast::max(_15762.xyz, float3(0.0)), float3(2.2000000476837158203125));
                    float4 _15349;
                    _15349.x = _9159.x;
                    _15349.y = _9159.y;
                    _15349.z = _9159.z;
                    float _9167 = fract(sin(dot(_3464._m0, float3(12.98980045318603515625, 78.233001708984375, 45.16400146484375))) * 43758.546875) * 6.28318500518798828125;
                    float _8877 = sin(_9167);
                    float _8879 = cos(_9167);
                    float3 _9282 = fast::normalize(_3464._m1);
                    float _9303 = 0.5 * _9282.z;
                    float4 _9341 = _1477.sample(_1477Smplr, _3464._m7);
                    float4 _9348 = _1477.sample(_1477Smplr, _3464._m7);
                    float _9313 = fast::max(0.25, _9341.y) * (1.0 - (_9348.x * _335._m16));
                    float3 _15765;
                    _15765 = float3(0.0);
                    for (int _15764 = 0; _15764 < _335._m27; )
                    {
                        float3 _9401 = (_335._m29[_15764]._m1.xyz * _335._m29[_15764]._m1.w) * _335._m13;
                        _15765 += (powr(fast::max(mix(float3(dot(_9401, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _9401, float3(_335._m14)), float3(0.0)), float3(2.2000000476837158203125)) * fast::max(_335._m29[_15764]._m0.z, 0.0));
                        _15764++;
                        continue;
                    }
                    float3 _9336 = (powr(fast::max((powr(float3(2.0) + _908.sample(_908Smplr, _9282, level(6.0)).xyz, float3(2.0)) * float3(_335._m12)) * _9313, float3(0.0)), float3(2.2000000476837158203125)) * mix(0.5, 1.0, 0.5 + _9303)) + (((_15765 * float3(0.1500000059604644775390625, 0.1599999964237213134765625, 0.0900000035762786865234375)) * powr(fast::max(float3(_9313), float3(0.0)), float3(2.2000000476837158203125))) * (0.5 - _9303));
                    float3 _15777;
                    float3 _15780;
                    if (_335._m23 == 0)
                    {
                        int3 _9442 = clamp(int3(floor(((_3464._m0 - _335._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_335._m5._m3.xyz) - int3(1));
                        int _9463 = ((((_9442.z * int(_335._m5._m3.y)) + _9442.y) * int(_335._m5._m3.x)) + _9442.x) * 2;
                        int _9469 = _9463 + 1;
                        float3 _15778;
                        float3 _15781;
                        _15781 = float3(0.0);
                        _15778 = float3(0.0);
                        float3 _16399;
                        float3 _16400;
                        for (int _15766 = 0; _15766 < _1388._m0[_9469]; _15781 = _16400, _15778 = _16399, _15766++)
                        {
                            int _9212 = _1388._m0[_9463] + _15766;
                            do
                            {
                                float3 _9506 = _2851._m1[_1405._m0[_9212]]._m0.xyz - _3464._m0;
                                float _9515 = fast::clamp(1.0 - (length(_9506) / _2851._m1[_1405._m0[_9212]]._m0.w), 0.0, 1.0);
                                if (_9515 <= 0.0)
                                {
                                    _16400 = _15781;
                                    _16399 = _15778;
                                    break;
                                }
                                float3 _9529 = fast::normalize(_335._m2 * float4(_9506, 0.0)).xyz;
                                float _9544 = dot(_9529, _15763);
                                float _16247;
                                if ((((_1038._m7 & 112) != int(0u)) || ((_1038._m7 & 8) != int(0u))) || (_1038._m14 != 0))
                                {
                                    _16247 = abs(_9544);
                                }
                                else
                                {
                                    _16247 = fast::max(0.0, _9544);
                                }
                                if ((_9515 * _16247) <= 0.0)
                                {
                                    _16400 = _15781;
                                    _16399 = _15778;
                                    break;
                                }
                                float3 _9616 = (_2851._m1[_1405._m0[_9212]]._m1.xyz * _2851._m1[_1405._m0[_9212]]._m1.w) * _335._m13;
                                float3 _9629 = powr(fast::max(mix(float3(dot(_9616, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _9616, float3(_335._m14)) * _9515, float3(0.0)), float3(2.2000000476837158203125));
                                float _16305;
                                do
                                {
                                    if (_2851._m1[_1405._m0[_9212]]._m2.x < 0.0)
                                    {
                                        _16305 = 1.0;
                                        break;
                                    }
                                    float2 _9692 = float2(int2(_2199.get_width(), _2199.get_height()));
                                    float2 _9699 = _2851._m1[_1405._m0[_9212]]._m2 / _9692;
                                    float3 _9709 = _3464._m0 - _2851._m1[_1405._m0[_9212]]._m0.xyz;
                                    float _9721 = ((_2851._m1[_1405._m0[_9212]]._m0.w * 3.0) * (length(_9709) / _2851._m1[_1405._m0[_9212]]._m0.w)) * 0.004999999888241291046142578125;
                                    float3 _9743 = (_3464._m0 + ((_3464._m1 * _9721) * (1.0 - fast::max(dot(_3464._m1, fast::normalize(-_9709)), 0.0)))) - _2851._m1[_1405._m0[_9212]]._m0.xyz;
                                    float _9749 = length(_9743) / _2851._m1[_1405._m0[_9212]]._m0.w;
                                    float3 _9880 = abs(_9743);
                                    float _9882 = _9880.x;
                                    float _9884 = _9880.y;
                                    bool _9885 = _9882 >= _9884;
                                    bool _9893;
                                    if (_9885)
                                    {
                                        _9893 = _9882 >= _9880.z;
                                    }
                                    else
                                    {
                                        _9893 = _9885;
                                    }
                                    int _16250;
                                    if (_9893)
                                    {
                                        _16250 = (_9743.x > 0.0) ? 0 : 1;
                                    }
                                    else
                                    {
                                        bool _9919 = _9884 >= _9882;
                                        bool _9927;
                                        if (_9919)
                                        {
                                            _9927 = _9884 >= _9880.z;
                                        }
                                        else
                                        {
                                            _9927 = _9919;
                                        }
                                        int _16252;
                                        if (_9927)
                                        {
                                            _16252 = (_9743.y > 0.0) ? 2 : 3;
                                        }
                                        else
                                        {
                                            _16252 = (_9743.z > 0.0) ? 4 : 5;
                                        }
                                        _16250 = _16252;
                                    }
                                    float3 _16255;
                                    float3 _16260;
                                    if (_16250 == 0)
                                    {
                                        _16260 = float3(0.0, -1.0, 0.0);
                                        _16255 = float3(0.0, 0.0, -1.0);
                                    }
                                    else
                                    {
                                        float3 _16256;
                                        float3 _16261;
                                        if (_16250 == 1)
                                        {
                                            _16261 = float3(0.0, -1.0, 0.0);
                                            _16256 = float3(0.0, 0.0, 1.0);
                                        }
                                        else
                                        {
                                            float3 _16257;
                                            float3 _16262;
                                            if (_16250 == 2)
                                            {
                                                _16262 = float3(0.0, 0.0, 1.0);
                                                _16257 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                bool _9991 = _16250 == 3;
                                                float3 _16258;
                                                if (_9991)
                                                {
                                                    _16258 = float3(1.0, 0.0, 0.0);
                                                }
                                                else
                                                {
                                                    _16258 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_16250 == 4));
                                                }
                                                _16262 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_9991));
                                                _16257 = _16258;
                                            }
                                            _16261 = _16262;
                                            _16256 = _16257;
                                        }
                                        _16260 = _16261;
                                        _16255 = _16256;
                                    }
                                    float2 _9761 = float2(0.5) / _9692;
                                    float2 _9764 = _9699 + _9761;
                                    float2 _9770 = (_9699 + float2(0.03125)) - _9761;
                                    float _9777 = _9515 * fast::clamp(1.0 - (_3474 * 0.00048828125), 0.0, 1.0);
                                    int _16265;
                                    if (_9777 > 0.300000011920928955078125)
                                    {
                                        _16265 = 1;
                                    }
                                    else
                                    {
                                        _16265 = (_9777 > 0.100000001490116119384765625) ? 2 : 4;
                                    }
                                    int _9790 = max(1, (_335._m18 / _16265));
                                    float _16267;
                                    _16267 = 0.0;
                                    float _9864;
                                    for (int _16266 = 0; _16266 < _9790; _16267 = _9864, _16266++)
                                    {
                                        float3 _9836 = _9743 + (((_16255 * ((_8879 * _2466[_16266].x) - (_8877 * _2466[_16266].y))) - (_16260 * ((_8877 * _2466[_16266].x) + (_8879 * _2466[_16266].y)))) * _9721);
                                        float3 _10008 = abs(_9836);
                                        float _10010 = _10008.x;
                                        float _10012 = _10008.y;
                                        bool _10013 = _10010 >= _10012;
                                        bool _10021;
                                        if (_10013)
                                        {
                                            _10021 = _10010 >= _10008.z;
                                        }
                                        else
                                        {
                                            _10021 = _10013;
                                        }
                                        float _16268;
                                        float _16273;
                                        float _16278;
                                        int _16283;
                                        if (_10021)
                                        {
                                            bool _10027 = _9836.x > 0.0;
                                            float _16269;
                                            if (_10027)
                                            {
                                                _16269 = -_9836.z;
                                            }
                                            else
                                            {
                                                _16269 = _9836.z;
                                            }
                                            _16283 = _10027 ? 0 : 1;
                                            _16278 = _10010;
                                            _16273 = -_9836.y;
                                            _16268 = _16269;
                                        }
                                        else
                                        {
                                            bool _10047 = _10012 >= _10010;
                                            bool _10055;
                                            if (_10047)
                                            {
                                                _10055 = _10012 >= _10008.z;
                                            }
                                            else
                                            {
                                                _10055 = _10047;
                                            }
                                            float _16270;
                                            float _16275;
                                            float _16280;
                                            int _16285;
                                            if (_10055)
                                            {
                                                bool _10061 = _9836.y > 0.0;
                                                float _16276;
                                                if (_10061)
                                                {
                                                    _16276 = _9836.z;
                                                }
                                                else
                                                {
                                                    _16276 = -_9836.z;
                                                }
                                                _16285 = _10061 ? 2 : 3;
                                                _16280 = _10012;
                                                _16275 = _16276;
                                                _16270 = _9836.x;
                                            }
                                            else
                                            {
                                                bool _10079 = _9836.z > 0.0;
                                                float _16272;
                                                if (_10079)
                                                {
                                                    _16272 = _9836.x;
                                                }
                                                else
                                                {
                                                    _16272 = -_9836.x;
                                                }
                                                _16285 = _10079 ? 4 : 5;
                                                _16280 = _10008.z;
                                                _16275 = -_9836.y;
                                                _16270 = _16272;
                                            }
                                            _16283 = _16285;
                                            _16278 = _16280;
                                            _16273 = _16275;
                                            _16268 = _16270;
                                        }
                                        float2 _10104 = (float2(_16268, _16273) / float2(2.0 * _16278)) + float2(0.5);
                                        _10104.y = 1.0 - _10104.y;
                                        float3 _9860 = float3(fast::clamp(_9699 + (_10104 * float2(0.03125)), _9764, _9770), _9749);
                                        float _16288;
                                        do
                                        {
                                            if (_16283 == 0)
                                            {
                                                _16288 = _2199.sample_compare(_2199Smplr, _9860.xy, _9749);
                                                break;
                                            }
                                            else
                                            {
                                                if (_16283 == 1)
                                                {
                                                    _16288 = _2210.sample_compare(_2210Smplr, _9860.xy, _9749);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_16283 == 2)
                                                    {
                                                        _16288 = _2221.sample_compare(_2221Smplr, _9860.xy, _9749);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_16283 == 3)
                                                        {
                                                            _16288 = _2232.sample_compare(_2232Smplr, _9860.xy, _9749);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            if (_16283 == 4)
                                                            {
                                                                _16288 = _2243.sample_compare(_2243Smplr, _9860.xy, _9749);
                                                                break;
                                                            }
                                                            else
                                                            {
                                                                _16288 = _2250.sample_compare(_2250Smplr, _9860.xy, _9749);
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
                                        _9864 = _16267 + _16288;
                                    }
                                    _16305 = _16267 / float(_9790);
                                    break;
                                } while(false);
                                if (_16305 <= 0.0)
                                {
                                    _16400 = _15781;
                                    _16399 = _15778;
                                    break;
                                }
                                _16400 = _15781 + ((_9629 * _16247) * _16305);
                                _16399 = _15778 + (((_9629 * _16305) * _15349.xyz) * powr(fast::max(0.0, dot(fast::normalize(_9529 + _3469), _15763)), _15762.w));
                                break;
                            } while(false);
                        }
                        _15780 = _15781;
                        _15777 = _15778;
                    }
                    else
                    {
                        _15780 = float3(0.0);
                        _15777 = float3(0.0);
                    }
                    float3 _15776;
                    float3 _15779;
                    _15779 = _15780;
                    _15776 = _15777;
                    spvUnsafeArray<uint4, 4> _9180;
                    float3 _17153;
                    float3 _17154;
                    for (int _15767 = 0; _15767 < _2881._m0; _15779 = _17154, _15776 = _17153, _15767++)
                    {
                        _9180[0] = _2888._m0[0u];
                        _9180[1] = _2888._m0[1u];
                        _9180[2] = _2888._m0[2u];
                        _9180[3] = _2888._m0[3u];
                        if ((_9180[_15767 >> 7][(_15767 >> 5) & 3] & (1u << uint(_15767 & 31))) != 0u)
                        {
                            float3 _16219;
                            float3 _16220;
                            do
                            {
                                float3 _10230 = _2881._m1[_15767]._m0.xyz - _3464._m0;
                                float _10239 = fast::clamp(1.0 - (length(_10230) / _2881._m1[_15767]._m0.w), 0.0, 1.0);
                                if (_10239 <= 0.0)
                                {
                                    _16220 = _15779;
                                    _16219 = _15776;
                                    break;
                                }
                                float3 _10253 = fast::normalize(_335._m2 * float4(_10230, 0.0)).xyz;
                                float _10268 = dot(_10253, _15763);
                                float _16067;
                                if ((((_1038._m7 & 112) != int(0u)) || ((_1038._m7 & 8) != int(0u))) || (_1038._m14 != 0))
                                {
                                    _16067 = abs(_10268);
                                }
                                else
                                {
                                    _16067 = fast::max(0.0, _10268);
                                }
                                if ((_10239 * _16067) <= 0.0)
                                {
                                    _16220 = _15779;
                                    _16219 = _15776;
                                    break;
                                }
                                float3 _10340 = (_2881._m1[_15767]._m1.xyz * _2881._m1[_15767]._m1.w) * _335._m13;
                                float3 _10353 = powr(fast::max(mix(float3(dot(_10340, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _10340, float3(_335._m14)) * _10239, float3(0.0)), float3(2.2000000476837158203125));
                                float _16125;
                                do
                                {
                                    if (_2881._m1[_15767]._m2.x < 0.0)
                                    {
                                        _16125 = 1.0;
                                        break;
                                    }
                                    float2 _10416 = float2(int2(_2199.get_width(), _2199.get_height()));
                                    float2 _10423 = _2881._m1[_15767]._m2 / _10416;
                                    float3 _10433 = _3464._m0 - _2881._m1[_15767]._m0.xyz;
                                    float _10445 = ((_2881._m1[_15767]._m0.w * 3.0) * (length(_10433) / _2881._m1[_15767]._m0.w)) * 0.004999999888241291046142578125;
                                    float3 _10467 = (_3464._m0 + ((_3464._m1 * _10445) * (1.0 - fast::max(dot(_3464._m1, fast::normalize(-_10433)), 0.0)))) - _2881._m1[_15767]._m0.xyz;
                                    float _10473 = length(_10467) / _2881._m1[_15767]._m0.w;
                                    float3 _10604 = abs(_10467);
                                    float _10606 = _10604.x;
                                    float _10608 = _10604.y;
                                    bool _10609 = _10606 >= _10608;
                                    bool _10617;
                                    if (_10609)
                                    {
                                        _10617 = _10606 >= _10604.z;
                                    }
                                    else
                                    {
                                        _10617 = _10609;
                                    }
                                    int _16070;
                                    if (_10617)
                                    {
                                        _16070 = (_10467.x > 0.0) ? 0 : 1;
                                    }
                                    else
                                    {
                                        bool _10643 = _10608 >= _10606;
                                        bool _10651;
                                        if (_10643)
                                        {
                                            _10651 = _10608 >= _10604.z;
                                        }
                                        else
                                        {
                                            _10651 = _10643;
                                        }
                                        int _16072;
                                        if (_10651)
                                        {
                                            _16072 = (_10467.y > 0.0) ? 2 : 3;
                                        }
                                        else
                                        {
                                            _16072 = (_10467.z > 0.0) ? 4 : 5;
                                        }
                                        _16070 = _16072;
                                    }
                                    float3 _16075;
                                    float3 _16080;
                                    if (_16070 == 0)
                                    {
                                        _16080 = float3(0.0, -1.0, 0.0);
                                        _16075 = float3(0.0, 0.0, -1.0);
                                    }
                                    else
                                    {
                                        float3 _16076;
                                        float3 _16081;
                                        if (_16070 == 1)
                                        {
                                            _16081 = float3(0.0, -1.0, 0.0);
                                            _16076 = float3(0.0, 0.0, 1.0);
                                        }
                                        else
                                        {
                                            float3 _16077;
                                            float3 _16082;
                                            if (_16070 == 2)
                                            {
                                                _16082 = float3(0.0, 0.0, 1.0);
                                                _16077 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                bool _10715 = _16070 == 3;
                                                float3 _16078;
                                                if (_10715)
                                                {
                                                    _16078 = float3(1.0, 0.0, 0.0);
                                                }
                                                else
                                                {
                                                    _16078 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_16070 == 4));
                                                }
                                                _16082 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_10715));
                                                _16077 = _16078;
                                            }
                                            _16081 = _16082;
                                            _16076 = _16077;
                                        }
                                        _16080 = _16081;
                                        _16075 = _16076;
                                    }
                                    float2 _10485 = float2(0.5) / _10416;
                                    float2 _10488 = _10423 + _10485;
                                    float2 _10494 = (_10423 + float2(0.03125)) - _10485;
                                    float _10501 = _10239 * fast::clamp(1.0 - (_3474 * 0.00048828125), 0.0, 1.0);
                                    int _16085;
                                    if (_10501 > 0.300000011920928955078125)
                                    {
                                        _16085 = 1;
                                    }
                                    else
                                    {
                                        _16085 = (_10501 > 0.100000001490116119384765625) ? 2 : 4;
                                    }
                                    int _10514 = max(1, (_335._m18 / _16085));
                                    float _16087;
                                    _16087 = 0.0;
                                    float _10588;
                                    for (int _16086 = 0; _16086 < _10514; _16087 = _10588, _16086++)
                                    {
                                        float3 _10560 = _10467 + (((_16075 * ((_8879 * _2466[_16086].x) - (_8877 * _2466[_16086].y))) - (_16080 * ((_8877 * _2466[_16086].x) + (_8879 * _2466[_16086].y)))) * _10445);
                                        float3 _10732 = abs(_10560);
                                        float _10734 = _10732.x;
                                        float _10736 = _10732.y;
                                        bool _10737 = _10734 >= _10736;
                                        bool _10745;
                                        if (_10737)
                                        {
                                            _10745 = _10734 >= _10732.z;
                                        }
                                        else
                                        {
                                            _10745 = _10737;
                                        }
                                        float _16088;
                                        float _16093;
                                        float _16098;
                                        int _16103;
                                        if (_10745)
                                        {
                                            bool _10751 = _10560.x > 0.0;
                                            float _16089;
                                            if (_10751)
                                            {
                                                _16089 = -_10560.z;
                                            }
                                            else
                                            {
                                                _16089 = _10560.z;
                                            }
                                            _16103 = _10751 ? 0 : 1;
                                            _16098 = _10734;
                                            _16093 = -_10560.y;
                                            _16088 = _16089;
                                        }
                                        else
                                        {
                                            bool _10771 = _10736 >= _10734;
                                            bool _10779;
                                            if (_10771)
                                            {
                                                _10779 = _10736 >= _10732.z;
                                            }
                                            else
                                            {
                                                _10779 = _10771;
                                            }
                                            float _16090;
                                            float _16095;
                                            float _16100;
                                            int _16105;
                                            if (_10779)
                                            {
                                                bool _10785 = _10560.y > 0.0;
                                                float _16096;
                                                if (_10785)
                                                {
                                                    _16096 = _10560.z;
                                                }
                                                else
                                                {
                                                    _16096 = -_10560.z;
                                                }
                                                _16105 = _10785 ? 2 : 3;
                                                _16100 = _10736;
                                                _16095 = _16096;
                                                _16090 = _10560.x;
                                            }
                                            else
                                            {
                                                bool _10803 = _10560.z > 0.0;
                                                float _16092;
                                                if (_10803)
                                                {
                                                    _16092 = _10560.x;
                                                }
                                                else
                                                {
                                                    _16092 = -_10560.x;
                                                }
                                                _16105 = _10803 ? 4 : 5;
                                                _16100 = _10732.z;
                                                _16095 = -_10560.y;
                                                _16090 = _16092;
                                            }
                                            _16103 = _16105;
                                            _16098 = _16100;
                                            _16093 = _16095;
                                            _16088 = _16090;
                                        }
                                        float2 _10828 = (float2(_16088, _16093) / float2(2.0 * _16098)) + float2(0.5);
                                        _10828.y = 1.0 - _10828.y;
                                        float3 _10584 = float3(fast::clamp(_10423 + (_10828 * float2(0.03125)), _10488, _10494), _10473);
                                        float _16108;
                                        do
                                        {
                                            if (_16103 == 0)
                                            {
                                                _16108 = _2199.sample_compare(_2199Smplr, _10584.xy, _10473);
                                                break;
                                            }
                                            else
                                            {
                                                if (_16103 == 1)
                                                {
                                                    _16108 = _2210.sample_compare(_2210Smplr, _10584.xy, _10473);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_16103 == 2)
                                                    {
                                                        _16108 = _2221.sample_compare(_2221Smplr, _10584.xy, _10473);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_16103 == 3)
                                                        {
                                                            _16108 = _2232.sample_compare(_2232Smplr, _10584.xy, _10473);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            if (_16103 == 4)
                                                            {
                                                                _16108 = _2243.sample_compare(_2243Smplr, _10584.xy, _10473);
                                                                break;
                                                            }
                                                            else
                                                            {
                                                                _16108 = _2250.sample_compare(_2250Smplr, _10584.xy, _10473);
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
                                        _10588 = _16087 + _16108;
                                    }
                                    _16125 = _16087 / float(_10514);
                                    break;
                                } while(false);
                                if (_16125 <= 0.0)
                                {
                                    _16220 = _15779;
                                    _16219 = _15776;
                                    break;
                                }
                                _16220 = _15779 + ((_10353 * _16067) * _16125);
                                _16219 = _15776 + (((_10353 * _16125) * _15349.xyz) * powr(fast::max(0.0, dot(fast::normalize(_10253 + _3469), _15763)), _15762.w));
                                break;
                            } while(false);
                            _17154 = _16220;
                            _17153 = _16219;
                        }
                        else
                        {
                            _17154 = _15779;
                            _17153 = _15776;
                        }
                    }
                    float3 _15830;
                    do
                    {
                        float4 _11004 = _1462.sample(_1462Smplr, _3464._m7);
                        float3 _11012 = ((_11004.xyz * 2.0) - float3(1.0)) * _335._m15;
                        float _10930 = length(_11012);
                        if (_10930 == 0.0)
                        {
                            _15830 = _15779;
                            break;
                        }
                        float _10956 = _10930 * ((dot(_3464._m3, fast::normalize(float3x3(_335._m2[0].xyz, _335._m2[1].xyz, _335._m2[2].xyz) * _11012)) < (-0.25)) ? 0.25 : 1.0);
                        if (_10956 == 0.0)
                        {
                            _15830 = _15779;
                            break;
                        }
                        float3 _10972 = (_3464._m0 * 0.0500000007450580596923828125) + float3(float(_335._m11) * 0.0005000000237487256526947021484375);
                        float3 _11027 = floor(_10972);
                        float3 _11030 = _10972 - _11027;
                        float3 _11038 = (_11030 * _11030) * (float3(3.0) - (_11030 * 2.0));
                        float3 _11112 = fract(_11027 * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11121 = _11112 + float3(dot(_11112, _11112.yxz + float3(19.1900005340576171875)));
                        float _11123 = _11121.x;
                        float _11125 = _11121.y;
                        float _11128 = _11121.z;
                        float3 _11155 = fract((_11027 + float3(1.0, 0.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11164 = _11155 + float3(dot(_11155, _11155.yxz + float3(19.1900005340576171875)));
                        float _11166 = _11164.x;
                        float _11168 = _11164.y;
                        float _11171 = _11164.z;
                        float _11052 = _11038.x;
                        float3 _11198 = fract((_11027 + float3(0.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11207 = _11198 + float3(dot(_11198, _11198.yxz + float3(19.1900005340576171875)));
                        float _11209 = _11207.x;
                        float _11211 = _11207.y;
                        float _11214 = _11207.z;
                        float3 _11241 = fract((_11027 + float3(1.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11250 = _11241 + float3(dot(_11241, _11241.yxz + float3(19.1900005340576171875)));
                        float _11252 = _11250.x;
                        float _11254 = _11250.y;
                        float _11257 = _11250.z;
                        float _11070 = _11038.z;
                        float3 _11284 = fract((_11027 + float3(0.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11293 = _11284 + float3(dot(_11284, _11284.yxz + float3(19.1900005340576171875)));
                        float _11295 = _11293.x;
                        float _11297 = _11293.y;
                        float _11300 = _11293.z;
                        float3 _11327 = fract((_11027 + float3(1.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11336 = _11327 + float3(dot(_11327, _11327.yxz + float3(19.1900005340576171875)));
                        float _11338 = _11336.x;
                        float _11340 = _11336.y;
                        float _11343 = _11336.z;
                        float3 _11370 = fract((_11027 + float3(0.0, 1.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11379 = _11370 + float3(dot(_11370, _11370.yxz + float3(19.1900005340576171875)));
                        float _11381 = _11379.x;
                        float _11383 = _11379.y;
                        float _11386 = _11379.z;
                        float3 _11413 = fract((_11027 + float3(1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11422 = _11413 + float3(dot(_11413, _11413.yxz + float3(19.1900005340576171875)));
                        float _11424 = _11422.x;
                        float _11426 = _11422.y;
                        float _11429 = _11422.z;
                        float _11107 = mix(mix(mix(dot(_11030, float3(-1.0) + (fract(float3((_11123 + _11125) * _11128, (_11123 + _11128) * _11125, (_11125 + _11128) * _11123)) * 2.0)), dot(_11030 - float3(1.0, 0.0, 0.0), float3(-1.0) + (fract(float3((_11166 + _11168) * _11171, (_11166 + _11171) * _11168, (_11168 + _11171) * _11166)) * 2.0)), _11052), mix(dot(_11030 - float3(0.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_11209 + _11211) * _11214, (_11209 + _11214) * _11211, (_11211 + _11214) * _11209)) * 2.0)), dot(_11030 - float3(1.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_11252 + _11254) * _11257, (_11252 + _11257) * _11254, (_11254 + _11257) * _11252)) * 2.0)), _11052), _11070), mix(mix(dot(_11030 - float3(0.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_11295 + _11297) * _11300, (_11295 + _11300) * _11297, (_11297 + _11300) * _11295)) * 2.0)), dot(_11030 - float3(1.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_11338 + _11340) * _11343, (_11338 + _11343) * _11340, (_11340 + _11343) * _11338)) * 2.0)), _11052), mix(dot(_11030 - float3(0.0, 1.0, 1.0), float3(-1.0) + (fract(float3((_11381 + _11383) * _11386, (_11381 + _11386) * _11383, (_11383 + _11386) * _11381)) * 2.0)), dot(_11030 - float3(1.0), float3(-1.0) + (fract(float3((_11424 + _11426) * _11429, (_11424 + _11429) * _11426, (_11426 + _11429) * _11424)) * 2.0)), _11052), _11070), _11038.y);
                        _15830 = _15779 + fast::max(float3(0.0), ((_9336 + _15779) * _10956) * fast::clamp(powr(1.019999980926513671875 - abs(_11107), 5.0), 0.0, 1.0));
                        break;
                    } while(false);
                    bool _11474 = (_1038._m7 & 112) != int(0u);
                    bool _11478 = (_1038._m7 & 8) != int(0u);
                    bool _11481 = _1038._m14 != 0;
                    float3 _15832;
                    float3 _15833;
                    _15833 = _15830;
                    _15832 = _15776;
                    float3 _17167;
                    float3 _17168;
                    float _17313;
                    float _15980;
                    for (int _15831 = 0; _15831 < _335._m27; _15980 = _17313, _15833 = _17168, _15832 = _17167, _15831++)
                    {
                        float3 _11501 = fast::normalize(_335._m2 * float4(_335._m29[_15831]._m0.xyz, 0.0)).xyz;
                        float _11505 = dot(_11501, _15763);
                        float _15948;
                        if ((_11474 || _11478) || _11481)
                        {
                            _15948 = abs(_11505);
                        }
                        else
                        {
                            _15948 = fast::max(0.0, _11505);
                        }
                        if (_15948 <= 0.0)
                        {
                            _17313 = _15980;
                            _17168 = _15833;
                            _17167 = _15832;
                            continue;
                        }
                        float _15996;
                        if (_335._m29[_15831]._m5 > 0.0)
                        {
                            float _11620 = mix(1.0, _1654.sample(_1654Smplr, (((_3464._m0.xy + (_335._m41.xy * (_335._m41.z - _3464._m0.z))) - _335._m40.xy) * _335._m40.zw), level(0.0)).x, _335._m29[_15831]._m5 * fast::clamp(1.0 - ((_3464._m0.z - _335._m41.z) * _335._m41.w), 0.0, 1.0));
                            if (_11620 <= 0.0)
                            {
                                _17313 = _15980;
                                _17168 = _15833;
                                _17167 = _15832;
                                continue;
                            }
                            _15996 = _11620;
                        }
                        else
                        {
                            _15996 = 1.0;
                        }
                        float _15975;
                        do
                        {
                            if (_335._m29[_15831]._m3 == 0)
                            {
                                _15975 = 1.0;
                                break;
                            }
                            float2 _11672 = float2(1.0) / float2(int3(_1769.get_width(), _1769.get_height(), _1769.get_array_size()).xy);
                            bool _15967;
                            float _15976;
                            int _15951 = 0;
                            for (;;)
                            {
                                if (_15951 < _335._m29[_15831]._m3)
                                {
                                    int _11755 = _15951 / 4;
                                    int _11757 = spvSMod(_15951, 4);
                                    float4 _11773 = _335._m29[_15831]._m7[_15951] * float4(_3464._m0 + (_9282 * _335._m29[_15831]._m2[_11755][_11757]), 1.0);
                                    float _11776 = _11773.x * 0.5;
                                    float _11777 = _11776 + 0.5;
                                    float _11780 = _11773.y * 0.5;
                                    float _11781 = 0.5 - _11780;
                                    float _11783 = _11773.z;
                                    float3 _11784 = float3(_11777, _11781, _11783);
                                    float _11800 = _11672.x * 2.0;
                                    float _11801 = fast::min(fast::min(_11777, _11781), fast::min(0.5 - _11776, _11780 + 0.5)) - _11800;
                                    if ((isunordered(_11801, 0.0) || _11801 < 0.0))
                                    {
                                        _15951++;
                                        continue;
                                    }
                                    float _11849 = float(_335._m29[_15831]._m4 + _15951);
                                    int _15952;
                                    float _15953;
                                    _15953 = 0.0;
                                    _15952 = -1;
                                    float _15974;
                                    for (; _15952 <= 1; _15953 = _15974, _15952++)
                                    {
                                        _15974 = _15953;
                                        for (int _15972 = -1; _15972 <= 1; )
                                        {
                                            float4 _11876 = float4(_11784.xy + (float2(float(_15952), float(_15972)) * _11672), _11849, _11783);
                                            _15974 += _1769.sample_compare(_1769Smplr, _11876.xy, uint(rint(_11876.z)), _11783);
                                            _15972++;
                                            continue;
                                        }
                                    }
                                    float _11890 = _15953 * 0.111111111938953399658203125;
                                    int _11821 = _15951 + 1;
                                    bool _11827 = _335._m29[_15831]._m6 > 0.0;
                                    float _15954;
                                    if ((_11821 == _335._m29[_15831]._m3) && _11827)
                                    {
                                        _15954 = mix(1.0, _11890, fast::clamp(_11801 / _335._m29[_15831]._m6, 0.0, 1.0));
                                    }
                                    else
                                    {
                                        _15954 = _11890;
                                    }
                                    float _11697 = _11801 * 10.0;
                                    bool _11699 = _11697 < 1.0;
                                    bool _11706;
                                    if (_11699)
                                    {
                                        _11706 = _11821 < _335._m29[_15831]._m3;
                                    }
                                    else
                                    {
                                        _11706 = _11699;
                                    }
                                    float _15964;
                                    if (_11706)
                                    {
                                        float4 _11915 = _335._m29[_15831]._m7[_11821] * float4(_3464._m0 + (_9282 * _335._m29[_15831]._m2[_11821 / 4][spvSMod(_11821, 4)]), 1.0);
                                        float _11918 = _11915.x * 0.5;
                                        float _11919 = _11918 + 0.5;
                                        float _11922 = _11915.y * 0.5;
                                        float _11923 = 0.5 - _11922;
                                        float _11925 = _11915.z;
                                        float3 _11926 = float3(_11919, _11923, _11925);
                                        float _11943 = fast::min(fast::min(_11919, _11923), fast::min(0.5 - _11918, _11922 + 0.5)) - _11800;
                                        float _15965;
                                        if (_11943 >= 0.0)
                                        {
                                            float _11991 = float(_335._m29[_15831]._m4 + _11821);
                                            int _15959;
                                            float _15960;
                                            _15960 = 0.0;
                                            _15959 = -1;
                                            float _15971;
                                            for (; _15959 <= 1; _15960 = _15971, _15959++)
                                            {
                                                _15971 = _15960;
                                                for (int _15969 = -1; _15969 <= 1; )
                                                {
                                                    float4 _12018 = float4(_11926.xy + (float2(float(_15959), float(_15969)) * _11672), _11991, _11925);
                                                    _15971 += _1769.sample_compare(_1769Smplr, _12018.xy, uint(rint(_12018.z)), _11925);
                                                    _15969++;
                                                    continue;
                                                }
                                            }
                                            float _12032 = _15960 * 0.111111111938953399658203125;
                                            float _15961;
                                            if (((_15951 + 2) == _335._m29[_15831]._m3) && _11827)
                                            {
                                                _15961 = mix(1.0, _12032, fast::clamp(_11943 / _335._m29[_15831]._m6, 0.0, 1.0));
                                            }
                                            else
                                            {
                                                _15961 = _12032;
                                            }
                                            _15965 = mix(_15961, _15954, _11697);
                                        }
                                        else
                                        {
                                            float _15966;
                                            if (_11827)
                                            {
                                                _15966 = mix(1.0, _15954, _11697);
                                            }
                                            else
                                            {
                                                _15966 = _15954;
                                            }
                                            _15965 = _15966;
                                        }
                                        _15964 = _15965;
                                    }
                                    else
                                    {
                                        _15964 = _15954;
                                    }
                                    _15976 = _15964;
                                    _15967 = true;
                                    break;
                                }
                                else
                                {
                                    _15976 = _15980;
                                    _15967 = false;
                                    break;
                                }
                            }
                            if (_15967)
                            {
                                _15975 = _15976;
                                break;
                            }
                            _15975 = 1.0;
                            break;
                        } while(false);
                        float _11547 = _15996 * _15975;
                        if (_11547 <= 0.0)
                        {
                            _17313 = _15975;
                            _17168 = _15833;
                            _17167 = _15832;
                            continue;
                        }
                        float3 _12052 = (_335._m29[_15831]._m1.xyz * _335._m29[_15831]._m1.w) * _335._m13;
                        float3 _12065 = powr(fast::max(mix(float3(dot(_12052, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _12052, float3(_335._m14)), float3(0.0)), float3(2.2000000476837158203125));
                        _17313 = _15975;
                        _17168 = _15833 + ((_12065 * _15948) * _11547);
                        _17167 = _15832 + (((_12065 * _11547) * _15349.xyz) * powr(fast::max(0.0, dot(fast::normalize(_11501 + _3469), _15763)), _15762.w));
                    }
                    _15840 = _15832;
                    _15835 = _15833;
                    _15834 = _9336;
                }
                else
                {
                    _15840 = float3(0.0);
                    _15835 = float3(0.0);
                    _15834 = float3(0.0);
                }
                float3 _15849;
                float3 _15850;
                float3 _15851;
                if (_8865 > 0.0)
                {
                    float3 _8903 = float3(_8865);
                    bool _12117;
                    if (_3484)
                    {
                        _12117 = (_1038._m7 & 120) == 0;
                    }
                    else
                    {
                        _12117 = _3484;
                    }
                    float3 _12120 = fast::normalize(_3464._m1);
                    float3 _15837;
                    _15837 = float3(0.0);
                    float3 _17169;
                    for (int _15836 = 0; _15836 < _335._m27; _15837 = _17169, _15836++)
                    {
                        float _12133 = dot(_335._m29[_15836]._m0.xyz, _12120);
                        float _15926;
                        if (_12117)
                        {
                            _15926 = fast::max(0.0, _12133);
                        }
                        else
                        {
                            _15926 = abs(_12133);
                        }
                        if (_15926 <= 0.0)
                        {
                            _17169 = _15837;
                            continue;
                        }
                        float _15928;
                        if (_335._m29[_15836]._m5 > 0.0)
                        {
                            _15928 = mix(1.0, _1654.sample(_1654Smplr, (((_3464._m0.xy + (_335._m41.xy * (_335._m41.z - _3464._m0.z))) - _335._m40.xy) * _335._m40.zw), level(0.0)).x, _335._m29[_15836]._m5 * fast::clamp(1.0 - ((_3464._m0.z - _335._m41.z) * _335._m41.w), 0.0, 1.0));
                        }
                        else
                        {
                            _15928 = 1.0;
                        }
                        float _15941;
                        if (_15928 > 0.0)
                        {
                            float _15931;
                            do
                            {
                                int _12249 = _335._m29[_15836]._m3 - 1;
                                if (_12249 < 0)
                                {
                                    _15931 = 1.0;
                                    break;
                                }
                                float4 _12330 = _335._m29[_15836]._m7[_12249] * float4(_3464._m0 + (_12120 * _335._m29[_15836]._m2[_12249 / 4][spvSMod(_12249, 4)]), 1.0);
                                float _12333 = _12330.x * 0.5;
                                float _12334 = _12333 + 0.5;
                                float _12337 = _12330.y * 0.5;
                                float _12338 = 0.5 - _12337;
                                float _12340 = _12330.z;
                                float _12358 = fast::min(fast::min(_12334, _12338), fast::min(0.5 - _12333, _12337 + 0.5)) - ((float2(1.0) / float2(int3(_1769.get_width(), _1769.get_height(), _1769.get_array_size()).xy)).x * 2.0);
                                if ((isunordered(_12358, 0.0) || _12358 < 0.0))
                                {
                                    _15931 = 1.0;
                                    break;
                                }
                                float4 _12285 = float4(_12334, _12338, float(_335._m29[_15836]._m4 + _12249), _12340);
                                float _12287 = _1769.sample_compare(_1769Smplr, _12285.xy, uint(rint(_12285.z)), _12340);
                                float _15930;
                                if (_335._m29[_15836]._m6 > 0.0)
                                {
                                    _15930 = mix(1.0, _12287, fast::clamp(_12358 / _335._m29[_15836]._m6, 0.0, 1.0));
                                }
                                else
                                {
                                    _15930 = _12287;
                                }
                                _15931 = _15930;
                                break;
                            } while(false);
                            _15941 = _15928 * _15931;
                        }
                        else
                        {
                            _15941 = _15928;
                        }
                        float3 _12380 = (_335._m29[_15836]._m1.xyz * _335._m29[_15836]._m1.w) * _335._m13;
                        _17169 = _15837 + ((powr(fast::max(mix(float3(dot(_12380, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _12380, float3(_335._m14)), float3(0.0)), float3(2.2000000476837158203125)) * _15926) * _15941);
                    }
                    _15851 = mix(_15834, _3464._m9, _8903);
                    _15850 = mix(_15835, _3464._m10 + _15837, _8903);
                    _15849 = _15840 * (1.0 - _8865);
                }
                else
                {
                    _15851 = _15834;
                    _15850 = _15835;
                    _15849 = _15840;
                }
                float4 _3772 = out.m_3458;
                float3 _12414 = powr(fast::max((powr(fast::max(_3772.xyz, float3(0.0)), float3(2.2000000476837158203125)) * mix(float3(1.0), (_15851 * (1.0 - (in.m_3299 * _335._m16))) + _15850, float3(_1038._m19))) + (_15849 * _1038._m19), float3(0.0)), float3(0.4545454680919647216796875));
                out.m_3458.x = _12414.x;
                out.m_3458.y = _12414.y;
                out.m_3458.z = _12414.z;
            }
            if ((_1038._m14 & 262144) == 262144)
            {
                float4 _3798 = out.m_3458;
                float3 _3800 = _3798.xyz + (_15634.xyz * _1038._m20);
                out.m_3458.x = _3800.x;
                out.m_3458.y = _3800.y;
                out.m_3458.z = _3800.z;
            }
            float4 _3808 = out.m_3458;
            float4 _15924;
            do
            {
                float _12547 = _335._m6.w * _335._m34;
                float3 _12621 = transpose(float3x3(_335._m2[0].xyz, _335._m2[1].xyz, _335._m2[2].xyz)) * _335._m2[3].xyz;
                float3 _12622 = -_12621;
                float _12574 = _12622.z;
                float _12578 = fast::min(_12574, _3464._m0.z);
                float _12582 = fast::max(_12574, _3464._m0.z);
                float _12585 = _12582 - _12578;
                float _15901;
                if (_12585 > 1.0)
                {
                    _15901 = ((fast::min(_12582, _335._m35) - fast::min(_12578, _335._m35)) + (_335._m37 * (exp((-fast::max(fast::max(_12578, _335._m35) - _335._m35, 0.0)) / _335._m37) - exp((-fast::max(fast::max(_12582, _335._m35) - _335._m35, 0.0)) / _335._m37)))) / _12585;
                }
                else
                {
                    _15901 = exp((-fast::max((0.5 * (_12578 + _12582)) - _335._m35, 0.0)) / _335._m37);
                }
                float _12561 = _12547 * smoothstep(_335._m7.x, fast::max(_335._m7.y, _335._m7.x + 1.0), _3474 * mix(_15901, 1.0, _335._m36));
                float _15906;
                do
                {
                    if (_335._m6.w <= 0.0)
                    {
                        _15906 = 0.0;
                        break;
                    }
                    float _15902;
                    do
                    {
                        if (_335._m28.y <= 0.0)
                        {
                            _15902 = 0.0;
                            break;
                        }
                        _15902 = smoothstep(_335._m28.x, fast::max(_335._m28.y, _335._m28.x + 1.0), distance(_12622, _3464._m0));
                        break;
                    } while(false);
                    float _15905;
                    do
                    {
                        if (_335._m7.w <= 0.0)
                        {
                            _15905 = 0.0;
                            break;
                        }
                        float _15904;
                        _15904 = 0.0;
                        for (int _15903 = 0; _15903 < 16; )
                        {
                            float2 _12789 = mix(_12622.xy, _3464._m0.xy, float2((float(_15903) + 0.5) * 0.0625));
                            float2 _12800 = fast::min(_12789 - _335._m8.xy, _335._m8.zw - _12789);
                            _15904 += (1.0 - smoothstep(0.0, _335._m7.w, fast::min(_12800.x, _12800.y)));
                            _15903++;
                            continue;
                        }
                        _15905 = 1.0 - exp(-(((_15904 * 0.375) * distance(_12622.xy, _3464._m0.xy)) / _335._m7.w));
                        break;
                    } while(false);
                    _15906 = _335._m6.w * fast::max(_15902, _15905);
                    break;
                } while(false);
                float _15913;
                if ((_1038._m14 & 16777216) == 16777216)
                {
                    _15913 = 1.0 - smoothstep(_1038._m24, _1038._m25, _3474);
                }
                else
                {
                    _15913 = 1.0;
                }
                if ((_1038._m14 & 67108864) == 67108864)
                {
                    float3 _12456 = mix(_3808.xyz, _335._m6.xyz, float3(_12561));
                    float4 _15585;
                    _15585.x = _12456.x;
                    _15585.y = _12456.y;
                    _15585.z = _12456.z;
                    float3 _12840 = fast::normalize(_3464._m0 + _12621);
                    float4 _12874 = _908.sample(_908Smplr, float3(-_12840.x, _12840.yz));
                    float _12897 = fast::max(dot(_12840, _335._m31.xyz), 0.0);
                    float _12901 = 1.0 - abs(_12840.z);
                    float _15919;
                    do
                    {
                        if (_335._m7.z <= 0.0)
                        {
                            _15919 = 0.0;
                            break;
                        }
                        float3 _12956 = fast::normalize(_12840);
                        float _12958 = _12956.z;
                        float _15918;
                        if (_12958 > 0.0)
                        {
                            _15918 = fast::clamp((fast::max(_335._m35 - _12574, 0.0) + (_335._m37 * exp((-fast::max(fast::max(_12574, _335._m35) - _335._m35, 0.0)) / _335._m37))) / (_12958 * _335._m7.y), 0.0, 1.0);
                        }
                        else
                        {
                            _15918 = 1.0;
                        }
                        _15919 = (_12547 * (1.0 - smoothstep(0.0, _335._m7.z, _12958))) * mix(_15918, 1.0, _335._m36);
                        break;
                    } while(false);
                    _15924 = float4(mix(_15585.xyz, mix((_12874.xyz * _335._m30.xyz) + (_335._m33.xyz * ((((((_12897 * _12897) * _12897) * _12897) * _12901) * _12901) + (0.5 * powr(_12897, 64.0)))), _335._m6.xyz, float3(fast::max(_15919, _335._m6.w * _335._m30.w))), float3(_15906)), _3808.w * _15913);
                    break;
                }
                float4 _15925;
                if (_1038._m26 < 0.0)
                {
                    if (_15913 < 0.5)
                    {
                        discard_fragment();
                    }
                    float3 _12497 = mix(_3808.xyz, _335._m6.xyz, float3(_12561));
                    float4 _15607 = _3808;
                    _15607.x = _12497.x;
                    _15607.y = _12497.y;
                    _15607.z = _12497.z;
                    float3 _13041 = fast::normalize(_3464._m0 + _12621);
                    float4 _13075 = _908.sample(_908Smplr, float3(-_13041.x, _13041.yz));
                    float _13098 = fast::max(dot(_13041, _335._m31.xyz), 0.0);
                    float _13102 = 1.0 - abs(_13041.z);
                    float _15915;
                    do
                    {
                        if (_335._m7.z <= 0.0)
                        {
                            _15915 = 0.0;
                            break;
                        }
                        float3 _13157 = fast::normalize(_13041);
                        float _13159 = _13157.z;
                        float _15914;
                        if (_13159 > 0.0)
                        {
                            _15914 = fast::clamp((fast::max(_335._m35 - _12574, 0.0) + (_335._m37 * exp((-fast::max(fast::max(_12574, _335._m35) - _335._m35, 0.0)) / _335._m37))) / (_13159 * _335._m7.y), 0.0, 1.0);
                        }
                        else
                        {
                            _15914 = 1.0;
                        }
                        _15915 = (_12547 * (1.0 - smoothstep(0.0, _335._m7.z, _13159))) * mix(_15914, 1.0, _335._m36);
                        break;
                    } while(false);
                    float3 _12510 = mix(_15607.xyz, mix((_13075.xyz * _335._m30.xyz) + (_335._m33.xyz * ((((((_13098 * _13098) * _13098) * _13098) * _13102) * _13102) + (0.5 * powr(_13098, 64.0)))), _335._m6.xyz, float3(fast::max(_15915, _335._m6.w * _335._m30.w))), float3(_15906));
                    float4 _15620 = _15607;
                    _15620.x = _12510.x;
                    _15620.y = _12510.y;
                    _15620.z = _12510.z;
                    _15925 = _15620;
                }
                else
                {
                    _15925 = mix(float4(_1038._m26, _1038._m26, _1038._m26, _1038._m27), _3808, float4(((1.0 - _12561) * (1.0 - _15906)) * _15913));
                }
                _15924 = _15925;
                break;
            } while(false);
            out.m_3458 = _15924;
        }
        if (_335._m26 == 1)
        {
            float3 _16652;
            do
            {
                int3 _13286 = clamp(int3(floor(((_3464._m0 - _335._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_335._m5._m3.xyz) - int3(1));
                int _13313 = (((((_13286.z * int(_335._m5._m3.y)) + _13286.y) * int(_335._m5._m3.x)) + _13286.x) * 2) + 1;
                if (_1388._m0[_13313] < 3)
                {
                    _16652 = float3(0.0, 0.20000000298023223876953125, 1.0);
                    break;
                }
                else
                {
                    if (_1388._m0[_13313] < 6)
                    {
                        _16652 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                        break;
                    }
                    else
                    {
                        if (_1388._m0[_13313] < 9)
                        {
                            _16652 = float3(1.0, 0.60000002384185791015625, 0.0);
                            break;
                        }
                    }
                }
                _16652 = float3(1.0, 0.100000001490116119384765625, 0.0);
                break;
            } while(false);
            out.m_3458.x = _16652.x;
            out.m_3458.y = _16652.y;
            out.m_3458.z = _16652.z;
        }
        break;
    } while(false);
    return out;
}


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

constant float _15646 = {};
constant float3 _15655 = {};
constant float4 _15680 = {};
constant float4 _17581 = {};

constant spvUnsafeArray<float2, 16> _2466 = spvUnsafeArray<float2, 16>({ float2(0.2770744860172271728515625, 0.69514548778533935546875), float2(-0.59327852725982666015625, -0.1203283965587615966796875), float2(0.449474990367889404296875, 0.246909797191619873046875), float2(-0.1460638940334320068359375, -0.5679666996002197265625), float2(0.64004981517791748046875, -0.407194793224334716796875), float2(-0.3631913959980010986328125, 0.79357779026031494140625), float2(0.124885700643062591552734375, -0.897523820400238037109375), float2(-0.7720317840576171875, 0.443845808506011962890625), float2(0.88518059253692626953125, 0.1653372943401336669921875), float2(-0.52380120754241943359375, -0.726029574871063232421875), float2(0.3642682135105133056640625, 0.596805393695831298828125), float2(-0.833170115947723388671875, -0.33283460140228271484375), float2(0.552725970745086669921875, -0.698580920696258544921875), float2(-0.24071229994297027587890625, 0.3153156936168670654296875), float2(0.72694051265716552734375, -0.14306400716304779052734375), float2(-0.64446747303009033203125, 0.64446747303009033203125) });

struct main0_out
{
    float4 m_3455 [[color(0)]];
    float m_3414 [[color(1)]];
};

struct main0_in
{
    float3 m_3461_m0 [[user(locn0)]];
    float3 m_3461_m1 [[user(locn1)]];
    float3 m_3461_m2 [[user(locn2)]];
    float3 m_3461_m3 [[user(locn3)]];
    float3 m_3461_m4 [[user(locn4)]];
    float3 m_3461_m5 [[user(locn5)]];
    float2 m_3461_m6 [[user(locn6)]];
    float3 m_3461_m7 [[user(locn7)]];
    float4 m_3461_m8 [[user(locn8)]];
    float3 m_3461_m9 [[user(locn9)]];
    float3 m_3461_m10 [[user(locn10)]];
    float m_3461_m11 [[user(locn11)]];
    float m_3419 [[user(locn12), flat]];
    float m_3299 [[user(locn13)]];
};

fragment main0_out main0(main0_in in [[stage_in]], constant _333& _335 [[buffer(0)]], constant _2886& _2888 [[buffer(1)]], constant _1036& _1038 [[buffer(2)]], const device _2849& _2851 [[buffer(3)]], const device _2879& _2881 [[buffer(4)]], const device _1386& _1388 [[buffer(5)]], const device _1403& _1405 [[buffer(6)]], texture2d_array<float> _1013 [[texture(0)]], depth2d<float> _2199 [[texture(1)]], depth2d<float> _2210 [[texture(2)]], depth2d<float> _2221 [[texture(3)]], depth2d<float> _2232 [[texture(4)]], depth2d<float> _2243 [[texture(5)]], depth2d<float> _2250 [[texture(6)]], texture3d<float> _1462 [[texture(7)]], texture3d<float> _1477 [[texture(8)]], texturecube<float> _908 [[texture(9)]], texture2d<float> _1175 [[texture(10)]], texture2d<float> _1179 [[texture(11)]], depth2d_array<float> _1769 [[texture(12)]], texture2d<float> _1654 [[texture(13)]], sampler _1013Smplr [[sampler(0)]], sampler _2199Smplr [[sampler(1)]], sampler _2210Smplr [[sampler(2)]], sampler _2221Smplr [[sampler(3)]], sampler _2232Smplr [[sampler(4)]], sampler _2243Smplr [[sampler(5)]], sampler _2250Smplr [[sampler(6)]], sampler _1462Smplr [[sampler(7)]], sampler _1477Smplr [[sampler(8)]], sampler _908Smplr [[sampler(9)]], sampler _1175Smplr [[sampler(10)]], sampler _1179Smplr [[sampler(11)]], sampler _1769Smplr [[sampler(12)]], sampler _1654Smplr [[sampler(13)]], float4 gl_FragCoord [[position]])
{
    main0_out out = {};
    _259 _3461 = {};
    _3461._m0 = in.m_3461_m0;
    _3461._m1 = in.m_3461_m1;
    _3461._m2 = in.m_3461_m2;
    _3461._m3 = in.m_3461_m3;
    _3461._m4 = in.m_3461_m4;
    _3461._m5 = in.m_3461_m5;
    _3461._m6 = in.m_3461_m6;
    _3461._m7 = in.m_3461_m7;
    _3461._m8 = in.m_3461_m8;
    _3461._m9 = in.m_3461_m9;
    _3461._m10 = in.m_3461_m10;
    _3461._m11 = in.m_3461_m11;
    do
    {
        out.m_3414 = gl_FragCoord.z;
        bool _3421 = in.m_3419 > 0.0;
        bool _3430;
        if (_3421)
        {
            _3430 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy, float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) < in.m_3419;
        }
        else
        {
            _3430 = _3421;
        }
        if (_3430)
        {
            discard_fragment();
        }
        bool _3435 = in.m_3419 < 0.0;
        bool _3445;
        if (_3435)
        {
            _3445 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy, float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) >= (1.0 + in.m_3419);
        }
        else
        {
            _3445 = _3435;
        }
        if (_3445)
        {
            discard_fragment();
        }
        if (_335._m25 != 0)
        {
            out.m_3455 = float4(1.0);
            break;
        }
        float3 _3466 = fast::normalize(-_3461._m2);
        float _3471 = length(_3461._m2);
        bool _3481 = _1038._m14 == 0;
        if (_3481)
        {
            float3 _3934 = float3(_3461._m6, 0.0);
            float4 _3935 = _1013.sample(_1013Smplr, _3934.xy, uint(rint(_3934.z)));
            if ((_1038._m7 & 1024) == 1024)
            {
                if (_3935.w < _1038._m8)
                {
                    discard_fragment();
                }
            }
            float4 _16424;
            do
            {
                if (int3(_1013.get_width(), _1013.get_height(), _1013.get_array_size()).z < 4)
                {
                    _16424 = float4(0.0);
                    break;
                }
                float3 _3952 = float3(_3461._m6, 3.0);
                _16424 = _1013.sample(_1013Smplr, _3952.xy, uint(rint(_3952.z)));
                break;
            } while(false);
            float3 _3516 = _3935.xyz * (1.0 - _16424.w);
            _3935.x = _3516.x;
            _3935.y = _3516.y;
            _3935.z = _3516.z;
            float3 _3535 = _3935.xyz + ((_1038._m34[0] * _16424.x).xyz * _16424.w);
            float4 _15016 = _3935;
            _15016.x = _3535.x;
            _15016.y = _3535.y;
            _15016.z = _3535.z;
            float3 _3554 = _15016.xyz + ((_1038._m34[1] * _16424.y).xyz * _16424.w);
            float4 _15024 = _15016;
            _15024.x = _3554.x;
            _15024.y = _3554.y;
            _15024.z = _3554.z;
            float3 _3573 = _15024.xyz + ((_1038._m34[2] * _16424.z).xyz * _16424.w);
            float4 _15032 = _15024;
            _15032.x = _3573.x;
            _15032.y = _3573.y;
            _15032.z = _3573.z;
            float4 _16429;
            if (_335._m26 == 2)
            {
                float3 _16427;
                do
                {
                    int3 _4015 = clamp(int3(floor(((_3461._m0 - _335._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_335._m5._m3.xyz) - int3(1));
                    int _4042 = (((((_4015.z * int(_335._m5._m3.y)) + _4015.y) * int(_335._m5._m3.x)) + _4015.x) * 2) + 1;
                    if (_1388._m0[_4042] < 3)
                    {
                        _16427 = float3(0.0, 0.20000000298023223876953125, 1.0);
                        break;
                    }
                    else
                    {
                        if (_1388._m0[_4042] < 6)
                        {
                            _16427 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                            break;
                        }
                        else
                        {
                            if (_1388._m0[_4042] < 9)
                            {
                                _16427 = float3(1.0, 0.60000002384185791015625, 0.0);
                                break;
                            }
                        }
                    }
                    _16427 = float3(1.0, 0.100000001490116119384765625, 0.0);
                    break;
                } while(false);
                float3 _3964 = _16427 * (0.5 + dot(_15032.xyz, float3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625)));
                float4 _15041 = _15032;
                _15041.x = _3964.x;
                _15041.y = _3964.y;
                _15041.z = _3964.z;
                _16429 = _15041;
            }
            else
            {
                _16429 = _15032;
            }
            out.m_3455 = _16429 * _3461._m8;
            float _4079 = fast::clamp((_3471 - _335._m17) * 0.0078125, 0.0, 1.0);
            float3 _16567;
            float3 _16568;
            float3 _16573;
            float4 _16588;
            float3 _16592;
            if (_4079 < 1.0)
            {
                float4 _16495;
                float3 _16496;
                if ((_1038._m14 & 131072) == 131072)
                {
                    _16496 = fast::normalize(_3461._m3);
                    _16495 = float4(_16429.xyz, powr(1.0 + _1038._m11, 4.0));
                }
                else
                {
                    float3 _4211 = float3(_3461._m6, 1.0);
                    float3 _4222 = float3(_1038._m9, _1038._m9, 1.0);
                    float3 _4247 = float3(_3461._m6, 2.0);
                    float4 _4248 = _1013.sample(_1013Smplr, _4247.xy, uint(rint(_4247.z)));
                    float3 _4253 = _4248.xyz * _1038._m10;
                    float4 _15047;
                    _15047.x = _4253.x;
                    _15047.y = _4253.y;
                    _15047.z = _4253.z;
                    float2 _4280;
                    _4280.x = _1013.calculate_clamped_lod(_1013Smplr, _3461._m6);
                    _4280.y = _1013.calculate_unclamped_lod(_1013Smplr, _3461._m6);
                    float _4302 = powr(1.0 + (_1038._m11 * _4248.w), 4.0);
                    _16496 = fast::normalize(float3x3(_3461._m4, _3461._m5, _3461._m3) * (((_1013.sample(_1013Smplr, _4211.xy, uint(rint(_4211.z))).xyz * 2.0) - float3(1.0)) * _4222));
                    _16495 = float4(_15047.xyz * powr((_4302 + 8.0) / (powr(1.0 + _1038._m11, 4.0) + 8.0), 0.4545454680919647216796875), _4302 * fast::min(1.0 / (1.0 + (_4302 * ((1.0 / fast::clamp(length(((_1013.sample(_1013Smplr, _4211.xy, uint(rint(_4211.z)), level(0.0)).xyz * 2.0) - float3(1.0)) * _4222), 0.0, 1.0)) - 1.0))), 1.0 / (1.0 + (_4302 * ((1.0 / fast::clamp(length(((_1013.sample(_1013Smplr, _4211.xy, uint(rint(_4211.z)), level(fast::max(1.0, _4280.x))).xyz * 2.0) - float3(1.0)) * _4222), 0.0, 1.0)) - 1.0)))));
                }
                float3 _4373 = powr(fast::max(_16495.xyz, float3(0.0)), float3(2.2000000476837158203125));
                float4 _15062 = _16495;
                _15062.x = _4373.x;
                _15062.y = _4373.y;
                _15062.z = _4373.z;
                float _4381 = fract(sin(dot(_3461._m0, float3(12.98980045318603515625, 78.233001708984375, 45.16400146484375))) * 43758.546875) * 6.28318500518798828125;
                float _4091 = sin(_4381);
                float _4093 = cos(_4381);
                float3 _4496 = fast::normalize(_3461._m1);
                float _4517 = 0.5 * _4496.z;
                float4 _4555 = _1477.sample(_1477Smplr, _3461._m7);
                float4 _4562 = _1477.sample(_1477Smplr, _3461._m7);
                float _4527 = fast::max(0.25, _4555.y) * (1.0 - (_4562.x * _335._m16));
                float3 _16498;
                _16498 = float3(0.0);
                for (int _16497 = 0; _16497 < _335._m27; )
                {
                    float3 _4615 = (_335._m29[_16497]._m1.xyz * _335._m29[_16497]._m1.w) * _335._m13;
                    _16498 += (powr(fast::max(mix(float3(dot(_4615, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _4615, float3(_335._m14)), float3(0.0)), float3(2.2000000476837158203125)) * fast::max(_335._m29[_16497]._m0.z, 0.0));
                    _16497++;
                    continue;
                }
                float3 _4550 = (powr(fast::max((powr(float3(2.0) + _908.sample(_908Smplr, _4496, level(6.0)).xyz, float3(2.0)) * float3(_335._m12)) * _4527, float3(0.0)), float3(2.2000000476837158203125)) * mix(0.5, 1.0, 0.5 + _4517)) + (((_16498 * float3(0.1500000059604644775390625, 0.1599999964237213134765625, 0.0900000035762786865234375)) * powr(fast::max(float3(_4527), float3(0.0)), float3(2.2000000476837158203125))) * (0.5 - _4517));
                float3 _16510;
                float3 _16513;
                if (_335._m23 == 0)
                {
                    int3 _4656 = clamp(int3(floor(((_3461._m0 - _335._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_335._m5._m3.xyz) - int3(1));
                    int _4677 = ((((_4656.z * int(_335._m5._m3.y)) + _4656.y) * int(_335._m5._m3.x)) + _4656.x) * 2;
                    int _4683 = _4677 + 1;
                    float3 _16511;
                    float3 _16514;
                    _16514 = float3(0.0);
                    _16511 = float3(0.0);
                    float3 _17121;
                    float3 _17122;
                    for (int _16499 = 0; _16499 < _1388._m0[_4683]; _16514 = _17122, _16511 = _17121, _16499++)
                    {
                        int _4426 = _1388._m0[_4677] + _16499;
                        do
                        {
                            float3 _4720 = _2851._m1[_1405._m0[_4426]]._m0.xyz - _3461._m0;
                            float _4729 = fast::clamp(1.0 - (length(_4720) / _2851._m1[_1405._m0[_4426]]._m0.w), 0.0, 1.0);
                            if (_4729 <= 0.0)
                            {
                                _17122 = _16514;
                                _17121 = _16511;
                                break;
                            }
                            float3 _4743 = fast::normalize(_335._m2 * float4(_4720, 0.0)).xyz;
                            float _4758 = dot(_4743, _16496);
                            float _16969;
                            if ((((_1038._m7 & 112) != int(0u)) || ((_1038._m7 & 8) != int(0u))) || (_1038._m14 != 0))
                            {
                                _16969 = abs(_4758);
                            }
                            else
                            {
                                _16969 = fast::max(0.0, _4758);
                            }
                            if ((_4729 * _16969) <= 0.0)
                            {
                                _17122 = _16514;
                                _17121 = _16511;
                                break;
                            }
                            float3 _4830 = (_2851._m1[_1405._m0[_4426]]._m1.xyz * _2851._m1[_1405._m0[_4426]]._m1.w) * _335._m13;
                            float3 _4843 = powr(fast::max(mix(float3(dot(_4830, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _4830, float3(_335._m14)) * _4729, float3(0.0)), float3(2.2000000476837158203125));
                            float _17027;
                            do
                            {
                                if (_2851._m1[_1405._m0[_4426]]._m2.x < 0.0)
                                {
                                    _17027 = 1.0;
                                    break;
                                }
                                float2 _4906 = float2(int2(_2199.get_width(), _2199.get_height()));
                                float2 _4913 = _2851._m1[_1405._m0[_4426]]._m2 / _4906;
                                float3 _4923 = _3461._m0 - _2851._m1[_1405._m0[_4426]]._m0.xyz;
                                float _4935 = ((_2851._m1[_1405._m0[_4426]]._m0.w * 3.0) * (length(_4923) / _2851._m1[_1405._m0[_4426]]._m0.w)) * 0.004999999888241291046142578125;
                                float3 _4957 = (_3461._m0 + ((_3461._m1 * _4935) * (1.0 - fast::max(dot(_3461._m1, fast::normalize(-_4923)), 0.0)))) - _2851._m1[_1405._m0[_4426]]._m0.xyz;
                                float _4963 = length(_4957) / _2851._m1[_1405._m0[_4426]]._m0.w;
                                float3 _5094 = abs(_4957);
                                float _5096 = _5094.x;
                                float _5098 = _5094.y;
                                bool _5099 = _5096 >= _5098;
                                bool _5107;
                                if (_5099)
                                {
                                    _5107 = _5096 >= _5094.z;
                                }
                                else
                                {
                                    _5107 = _5099;
                                }
                                int _16972;
                                if (_5107)
                                {
                                    _16972 = (_4957.x > 0.0) ? 0 : 1;
                                }
                                else
                                {
                                    bool _5133 = _5098 >= _5096;
                                    bool _5141;
                                    if (_5133)
                                    {
                                        _5141 = _5098 >= _5094.z;
                                    }
                                    else
                                    {
                                        _5141 = _5133;
                                    }
                                    int _16974;
                                    if (_5141)
                                    {
                                        _16974 = (_4957.y > 0.0) ? 2 : 3;
                                    }
                                    else
                                    {
                                        _16974 = (_4957.z > 0.0) ? 4 : 5;
                                    }
                                    _16972 = _16974;
                                }
                                float3 _16977;
                                float3 _16982;
                                if (_16972 == 0)
                                {
                                    _16982 = float3(0.0, -1.0, 0.0);
                                    _16977 = float3(0.0, 0.0, -1.0);
                                }
                                else
                                {
                                    float3 _16978;
                                    float3 _16983;
                                    if (_16972 == 1)
                                    {
                                        _16983 = float3(0.0, -1.0, 0.0);
                                        _16978 = float3(0.0, 0.0, 1.0);
                                    }
                                    else
                                    {
                                        float3 _16979;
                                        float3 _16984;
                                        if (_16972 == 2)
                                        {
                                            _16984 = float3(0.0, 0.0, 1.0);
                                            _16979 = float3(1.0, 0.0, 0.0);
                                        }
                                        else
                                        {
                                            bool _5205 = _16972 == 3;
                                            float3 _16980;
                                            if (_5205)
                                            {
                                                _16980 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                _16980 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_16972 == 4));
                                            }
                                            _16984 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_5205));
                                            _16979 = _16980;
                                        }
                                        _16983 = _16984;
                                        _16978 = _16979;
                                    }
                                    _16982 = _16983;
                                    _16977 = _16978;
                                }
                                float2 _4975 = float2(0.5) / _4906;
                                float2 _4978 = _4913 + _4975;
                                float2 _4984 = (_4913 + float2(0.03125)) - _4975;
                                float _4991 = _4729 * fast::clamp(1.0 - (_3471 * 0.00048828125), 0.0, 1.0);
                                int _16987;
                                if (_4991 > 0.300000011920928955078125)
                                {
                                    _16987 = 1;
                                }
                                else
                                {
                                    _16987 = (_4991 > 0.100000001490116119384765625) ? 2 : 4;
                                }
                                int _5004 = max(1, (_335._m18 / _16987));
                                float _16989;
                                _16989 = 0.0;
                                float _5078;
                                for (int _16988 = 0; _16988 < _5004; _16989 = _5078, _16988++)
                                {
                                    float3 _5050 = _4957 + (((_16977 * ((_4093 * _2466[_16988].x) - (_4091 * _2466[_16988].y))) - (_16982 * ((_4091 * _2466[_16988].x) + (_4093 * _2466[_16988].y)))) * _4935);
                                    float3 _5222 = abs(_5050);
                                    float _5224 = _5222.x;
                                    float _5226 = _5222.y;
                                    bool _5227 = _5224 >= _5226;
                                    bool _5235;
                                    if (_5227)
                                    {
                                        _5235 = _5224 >= _5222.z;
                                    }
                                    else
                                    {
                                        _5235 = _5227;
                                    }
                                    float _16990;
                                    float _16995;
                                    float _17000;
                                    int _17005;
                                    if (_5235)
                                    {
                                        bool _5241 = _5050.x > 0.0;
                                        float _16991;
                                        if (_5241)
                                        {
                                            _16991 = -_5050.z;
                                        }
                                        else
                                        {
                                            _16991 = _5050.z;
                                        }
                                        _17005 = _5241 ? 0 : 1;
                                        _17000 = _5224;
                                        _16995 = -_5050.y;
                                        _16990 = _16991;
                                    }
                                    else
                                    {
                                        bool _5261 = _5226 >= _5224;
                                        bool _5269;
                                        if (_5261)
                                        {
                                            _5269 = _5226 >= _5222.z;
                                        }
                                        else
                                        {
                                            _5269 = _5261;
                                        }
                                        float _16992;
                                        float _16997;
                                        float _17002;
                                        int _17007;
                                        if (_5269)
                                        {
                                            bool _5275 = _5050.y > 0.0;
                                            float _16998;
                                            if (_5275)
                                            {
                                                _16998 = _5050.z;
                                            }
                                            else
                                            {
                                                _16998 = -_5050.z;
                                            }
                                            _17007 = _5275 ? 2 : 3;
                                            _17002 = _5226;
                                            _16997 = _16998;
                                            _16992 = _5050.x;
                                        }
                                        else
                                        {
                                            bool _5293 = _5050.z > 0.0;
                                            float _16994;
                                            if (_5293)
                                            {
                                                _16994 = _5050.x;
                                            }
                                            else
                                            {
                                                _16994 = -_5050.x;
                                            }
                                            _17007 = _5293 ? 4 : 5;
                                            _17002 = _5222.z;
                                            _16997 = -_5050.y;
                                            _16992 = _16994;
                                        }
                                        _17005 = _17007;
                                        _17000 = _17002;
                                        _16995 = _16997;
                                        _16990 = _16992;
                                    }
                                    float2 _5318 = (float2(_16990, _16995) / float2(2.0 * _17000)) + float2(0.5);
                                    _5318.y = 1.0 - _5318.y;
                                    float3 _5074 = float3(fast::clamp(_4913 + (_5318 * float2(0.03125)), _4978, _4984), _4963);
                                    float _17010;
                                    do
                                    {
                                        if (_17005 == 0)
                                        {
                                            _17010 = _2199.sample_compare(_2199Smplr, _5074.xy, _4963);
                                            break;
                                        }
                                        else
                                        {
                                            if (_17005 == 1)
                                            {
                                                _17010 = _2210.sample_compare(_2210Smplr, _5074.xy, _4963);
                                                break;
                                            }
                                            else
                                            {
                                                if (_17005 == 2)
                                                {
                                                    _17010 = _2221.sample_compare(_2221Smplr, _5074.xy, _4963);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_17005 == 3)
                                                    {
                                                        _17010 = _2232.sample_compare(_2232Smplr, _5074.xy, _4963);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_17005 == 4)
                                                        {
                                                            _17010 = _2243.sample_compare(_2243Smplr, _5074.xy, _4963);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            _17010 = _2250.sample_compare(_2250Smplr, _5074.xy, _4963);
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
                                    _5078 = _16989 + _17010;
                                }
                                _17027 = _16989 / float(_5004);
                                break;
                            } while(false);
                            if (_17027 <= 0.0)
                            {
                                _17122 = _16514;
                                _17121 = _16511;
                                break;
                            }
                            _17122 = _16514 + ((_4843 * _16969) * _17027);
                            _17121 = _16511 + (((_4843 * _17027) * _15062.xyz) * powr(fast::max(0.0, dot(fast::normalize(_4743 + _3466), _16496)), _16495.w));
                            break;
                        } while(false);
                    }
                    _16513 = _16514;
                    _16510 = _16511;
                }
                else
                {
                    _16513 = float3(0.0);
                    _16510 = float3(0.0);
                }
                float3 _16509;
                float3 _16512;
                _16512 = _16513;
                _16509 = _16510;
                spvUnsafeArray<uint4, 4> _4394;
                float3 _17314;
                float3 _17315;
                for (int _16500 = 0; _16500 < _2881._m0; _16512 = _17315, _16509 = _17314, _16500++)
                {
                    _4394[0] = _2888._m0[0u];
                    _4394[1] = _2888._m0[1u];
                    _4394[2] = _2888._m0[2u];
                    _4394[3] = _2888._m0[3u];
                    if ((_4394[_16500 >> 7][(_16500 >> 5) & 3] & (1u << uint(_16500 & 31))) != 0u)
                    {
                        float3 _16941;
                        float3 _16942;
                        do
                        {
                            float3 _5444 = _2881._m1[_16500]._m0.xyz - _3461._m0;
                            float _5453 = fast::clamp(1.0 - (length(_5444) / _2881._m1[_16500]._m0.w), 0.0, 1.0);
                            if (_5453 <= 0.0)
                            {
                                _16942 = _16512;
                                _16941 = _16509;
                                break;
                            }
                            float3 _5467 = fast::normalize(_335._m2 * float4(_5444, 0.0)).xyz;
                            float _5482 = dot(_5467, _16496);
                            float _16789;
                            if ((((_1038._m7 & 112) != int(0u)) || ((_1038._m7 & 8) != int(0u))) || (_1038._m14 != 0))
                            {
                                _16789 = abs(_5482);
                            }
                            else
                            {
                                _16789 = fast::max(0.0, _5482);
                            }
                            if ((_5453 * _16789) <= 0.0)
                            {
                                _16942 = _16512;
                                _16941 = _16509;
                                break;
                            }
                            float3 _5554 = (_2881._m1[_16500]._m1.xyz * _2881._m1[_16500]._m1.w) * _335._m13;
                            float3 _5567 = powr(fast::max(mix(float3(dot(_5554, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _5554, float3(_335._m14)) * _5453, float3(0.0)), float3(2.2000000476837158203125));
                            float _16847;
                            do
                            {
                                if (_2881._m1[_16500]._m2.x < 0.0)
                                {
                                    _16847 = 1.0;
                                    break;
                                }
                                float2 _5630 = float2(int2(_2199.get_width(), _2199.get_height()));
                                float2 _5637 = _2881._m1[_16500]._m2 / _5630;
                                float3 _5647 = _3461._m0 - _2881._m1[_16500]._m0.xyz;
                                float _5659 = ((_2881._m1[_16500]._m0.w * 3.0) * (length(_5647) / _2881._m1[_16500]._m0.w)) * 0.004999999888241291046142578125;
                                float3 _5681 = (_3461._m0 + ((_3461._m1 * _5659) * (1.0 - fast::max(dot(_3461._m1, fast::normalize(-_5647)), 0.0)))) - _2881._m1[_16500]._m0.xyz;
                                float _5687 = length(_5681) / _2881._m1[_16500]._m0.w;
                                float3 _5818 = abs(_5681);
                                float _5820 = _5818.x;
                                float _5822 = _5818.y;
                                bool _5823 = _5820 >= _5822;
                                bool _5831;
                                if (_5823)
                                {
                                    _5831 = _5820 >= _5818.z;
                                }
                                else
                                {
                                    _5831 = _5823;
                                }
                                int _16792;
                                if (_5831)
                                {
                                    _16792 = (_5681.x > 0.0) ? 0 : 1;
                                }
                                else
                                {
                                    bool _5857 = _5822 >= _5820;
                                    bool _5865;
                                    if (_5857)
                                    {
                                        _5865 = _5822 >= _5818.z;
                                    }
                                    else
                                    {
                                        _5865 = _5857;
                                    }
                                    int _16794;
                                    if (_5865)
                                    {
                                        _16794 = (_5681.y > 0.0) ? 2 : 3;
                                    }
                                    else
                                    {
                                        _16794 = (_5681.z > 0.0) ? 4 : 5;
                                    }
                                    _16792 = _16794;
                                }
                                float3 _16797;
                                float3 _16802;
                                if (_16792 == 0)
                                {
                                    _16802 = float3(0.0, -1.0, 0.0);
                                    _16797 = float3(0.0, 0.0, -1.0);
                                }
                                else
                                {
                                    float3 _16798;
                                    float3 _16803;
                                    if (_16792 == 1)
                                    {
                                        _16803 = float3(0.0, -1.0, 0.0);
                                        _16798 = float3(0.0, 0.0, 1.0);
                                    }
                                    else
                                    {
                                        float3 _16799;
                                        float3 _16804;
                                        if (_16792 == 2)
                                        {
                                            _16804 = float3(0.0, 0.0, 1.0);
                                            _16799 = float3(1.0, 0.0, 0.0);
                                        }
                                        else
                                        {
                                            bool _5929 = _16792 == 3;
                                            float3 _16800;
                                            if (_5929)
                                            {
                                                _16800 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                _16800 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_16792 == 4));
                                            }
                                            _16804 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_5929));
                                            _16799 = _16800;
                                        }
                                        _16803 = _16804;
                                        _16798 = _16799;
                                    }
                                    _16802 = _16803;
                                    _16797 = _16798;
                                }
                                float2 _5699 = float2(0.5) / _5630;
                                float2 _5702 = _5637 + _5699;
                                float2 _5708 = (_5637 + float2(0.03125)) - _5699;
                                float _5715 = _5453 * fast::clamp(1.0 - (_3471 * 0.00048828125), 0.0, 1.0);
                                int _16807;
                                if (_5715 > 0.300000011920928955078125)
                                {
                                    _16807 = 1;
                                }
                                else
                                {
                                    _16807 = (_5715 > 0.100000001490116119384765625) ? 2 : 4;
                                }
                                int _5728 = max(1, (_335._m18 / _16807));
                                float _16809;
                                _16809 = 0.0;
                                float _5802;
                                for (int _16808 = 0; _16808 < _5728; _16809 = _5802, _16808++)
                                {
                                    float3 _5774 = _5681 + (((_16797 * ((_4093 * _2466[_16808].x) - (_4091 * _2466[_16808].y))) - (_16802 * ((_4091 * _2466[_16808].x) + (_4093 * _2466[_16808].y)))) * _5659);
                                    float3 _5946 = abs(_5774);
                                    float _5948 = _5946.x;
                                    float _5950 = _5946.y;
                                    bool _5951 = _5948 >= _5950;
                                    bool _5959;
                                    if (_5951)
                                    {
                                        _5959 = _5948 >= _5946.z;
                                    }
                                    else
                                    {
                                        _5959 = _5951;
                                    }
                                    float _16810;
                                    float _16815;
                                    float _16820;
                                    int _16825;
                                    if (_5959)
                                    {
                                        bool _5965 = _5774.x > 0.0;
                                        float _16811;
                                        if (_5965)
                                        {
                                            _16811 = -_5774.z;
                                        }
                                        else
                                        {
                                            _16811 = _5774.z;
                                        }
                                        _16825 = _5965 ? 0 : 1;
                                        _16820 = _5948;
                                        _16815 = -_5774.y;
                                        _16810 = _16811;
                                    }
                                    else
                                    {
                                        bool _5985 = _5950 >= _5948;
                                        bool _5993;
                                        if (_5985)
                                        {
                                            _5993 = _5950 >= _5946.z;
                                        }
                                        else
                                        {
                                            _5993 = _5985;
                                        }
                                        float _16812;
                                        float _16817;
                                        float _16822;
                                        int _16827;
                                        if (_5993)
                                        {
                                            bool _5999 = _5774.y > 0.0;
                                            float _16818;
                                            if (_5999)
                                            {
                                                _16818 = _5774.z;
                                            }
                                            else
                                            {
                                                _16818 = -_5774.z;
                                            }
                                            _16827 = _5999 ? 2 : 3;
                                            _16822 = _5950;
                                            _16817 = _16818;
                                            _16812 = _5774.x;
                                        }
                                        else
                                        {
                                            bool _6017 = _5774.z > 0.0;
                                            float _16814;
                                            if (_6017)
                                            {
                                                _16814 = _5774.x;
                                            }
                                            else
                                            {
                                                _16814 = -_5774.x;
                                            }
                                            _16827 = _6017 ? 4 : 5;
                                            _16822 = _5946.z;
                                            _16817 = -_5774.y;
                                            _16812 = _16814;
                                        }
                                        _16825 = _16827;
                                        _16820 = _16822;
                                        _16815 = _16817;
                                        _16810 = _16812;
                                    }
                                    float2 _6042 = (float2(_16810, _16815) / float2(2.0 * _16820)) + float2(0.5);
                                    _6042.y = 1.0 - _6042.y;
                                    float3 _5798 = float3(fast::clamp(_5637 + (_6042 * float2(0.03125)), _5702, _5708), _5687);
                                    float _16830;
                                    do
                                    {
                                        if (_16825 == 0)
                                        {
                                            _16830 = _2199.sample_compare(_2199Smplr, _5798.xy, _5687);
                                            break;
                                        }
                                        else
                                        {
                                            if (_16825 == 1)
                                            {
                                                _16830 = _2210.sample_compare(_2210Smplr, _5798.xy, _5687);
                                                break;
                                            }
                                            else
                                            {
                                                if (_16825 == 2)
                                                {
                                                    _16830 = _2221.sample_compare(_2221Smplr, _5798.xy, _5687);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_16825 == 3)
                                                    {
                                                        _16830 = _2232.sample_compare(_2232Smplr, _5798.xy, _5687);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_16825 == 4)
                                                        {
                                                            _16830 = _2243.sample_compare(_2243Smplr, _5798.xy, _5687);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            _16830 = _2250.sample_compare(_2250Smplr, _5798.xy, _5687);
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
                                    _5802 = _16809 + _16830;
                                }
                                _16847 = _16809 / float(_5728);
                                break;
                            } while(false);
                            if (_16847 <= 0.0)
                            {
                                _16942 = _16512;
                                _16941 = _16509;
                                break;
                            }
                            _16942 = _16512 + ((_5567 * _16789) * _16847);
                            _16941 = _16509 + (((_5567 * _16847) * _15062.xyz) * powr(fast::max(0.0, dot(fast::normalize(_5467 + _3466), _16496)), _16495.w));
                            break;
                        } while(false);
                        _17315 = _16942;
                        _17314 = _16941;
                    }
                    else
                    {
                        _17315 = _16512;
                        _17314 = _16509;
                    }
                }
                float3 _16563;
                do
                {
                    float4 _6218 = _1462.sample(_1462Smplr, _3461._m7);
                    float3 _6226 = ((_6218.xyz * 2.0) - float3(1.0)) * _335._m15;
                    float _6144 = length(_6226);
                    if (_6144 == 0.0)
                    {
                        _16563 = _16512;
                        break;
                    }
                    float _6170 = _6144 * ((dot(_3461._m3, fast::normalize(float3x3(_335._m2[0].xyz, _335._m2[1].xyz, _335._m2[2].xyz) * _6226)) < (-0.25)) ? 0.25 : 1.0);
                    if (_6170 == 0.0)
                    {
                        _16563 = _16512;
                        break;
                    }
                    float3 _6186 = (_3461._m0 * 0.0500000007450580596923828125) + float3(float(_335._m11) * 0.0005000000237487256526947021484375);
                    float3 _6241 = floor(_6186);
                    float3 _6244 = _6186 - _6241;
                    float3 _6252 = (_6244 * _6244) * (float3(3.0) - (_6244 * 2.0));
                    float3 _6326 = fract(_6241 * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6335 = _6326 + float3(dot(_6326, _6326.yxz + float3(19.1900005340576171875)));
                    float _6337 = _6335.x;
                    float _6339 = _6335.y;
                    float _6342 = _6335.z;
                    float3 _6369 = fract((_6241 + float3(1.0, 0.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6378 = _6369 + float3(dot(_6369, _6369.yxz + float3(19.1900005340576171875)));
                    float _6380 = _6378.x;
                    float _6382 = _6378.y;
                    float _6385 = _6378.z;
                    float _6266 = _6252.x;
                    float3 _6412 = fract((_6241 + float3(0.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6421 = _6412 + float3(dot(_6412, _6412.yxz + float3(19.1900005340576171875)));
                    float _6423 = _6421.x;
                    float _6425 = _6421.y;
                    float _6428 = _6421.z;
                    float3 _6455 = fract((_6241 + float3(1.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6464 = _6455 + float3(dot(_6455, _6455.yxz + float3(19.1900005340576171875)));
                    float _6466 = _6464.x;
                    float _6468 = _6464.y;
                    float _6471 = _6464.z;
                    float _6284 = _6252.z;
                    float3 _6498 = fract((_6241 + float3(0.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6507 = _6498 + float3(dot(_6498, _6498.yxz + float3(19.1900005340576171875)));
                    float _6509 = _6507.x;
                    float _6511 = _6507.y;
                    float _6514 = _6507.z;
                    float3 _6541 = fract((_6241 + float3(1.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6550 = _6541 + float3(dot(_6541, _6541.yxz + float3(19.1900005340576171875)));
                    float _6552 = _6550.x;
                    float _6554 = _6550.y;
                    float _6557 = _6550.z;
                    float3 _6584 = fract((_6241 + float3(0.0, 1.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6593 = _6584 + float3(dot(_6584, _6584.yxz + float3(19.1900005340576171875)));
                    float _6595 = _6593.x;
                    float _6597 = _6593.y;
                    float _6600 = _6593.z;
                    float3 _6627 = fract((_6241 + float3(1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6636 = _6627 + float3(dot(_6627, _6627.yxz + float3(19.1900005340576171875)));
                    float _6638 = _6636.x;
                    float _6640 = _6636.y;
                    float _6643 = _6636.z;
                    float _6321 = mix(mix(mix(dot(_6244, float3(-1.0) + (fract(float3((_6337 + _6339) * _6342, (_6337 + _6342) * _6339, (_6339 + _6342) * _6337)) * 2.0)), dot(_6244 - float3(1.0, 0.0, 0.0), float3(-1.0) + (fract(float3((_6380 + _6382) * _6385, (_6380 + _6385) * _6382, (_6382 + _6385) * _6380)) * 2.0)), _6266), mix(dot(_6244 - float3(0.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_6423 + _6425) * _6428, (_6423 + _6428) * _6425, (_6425 + _6428) * _6423)) * 2.0)), dot(_6244 - float3(1.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_6466 + _6468) * _6471, (_6466 + _6471) * _6468, (_6468 + _6471) * _6466)) * 2.0)), _6266), _6284), mix(mix(dot(_6244 - float3(0.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_6509 + _6511) * _6514, (_6509 + _6514) * _6511, (_6511 + _6514) * _6509)) * 2.0)), dot(_6244 - float3(1.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_6552 + _6554) * _6557, (_6552 + _6557) * _6554, (_6554 + _6557) * _6552)) * 2.0)), _6266), mix(dot(_6244 - float3(0.0, 1.0, 1.0), float3(-1.0) + (fract(float3((_6595 + _6597) * _6600, (_6595 + _6600) * _6597, (_6597 + _6600) * _6595)) * 2.0)), dot(_6244 - float3(1.0), float3(-1.0) + (fract(float3((_6638 + _6640) * _6643, (_6638 + _6643) * _6640, (_6640 + _6643) * _6638)) * 2.0)), _6266), _6284), _6252.y);
                    _16563 = _16512 + fast::max(float3(0.0), ((_4550 + _16512) * _6170) * fast::clamp(powr(1.019999980926513671875 - abs(_6321), 5.0), 0.0, 1.0));
                    break;
                } while(false);
                bool _6688 = (_1038._m7 & 112) != int(0u);
                bool _6692 = (_1038._m7 & 8) != int(0u);
                bool _6695 = _1038._m14 != 0;
                float3 _16565;
                float3 _16566;
                _16566 = _16563;
                _16565 = _16509;
                float3 _17328;
                float3 _17329;
                float _17474;
                float _16704;
                for (int _16564 = 0; _16564 < _335._m27; _16704 = _17474, _16566 = _17329, _16565 = _17328, _16564++)
                {
                    float3 _6715 = fast::normalize(_335._m2 * float4(_335._m29[_16564]._m0.xyz, 0.0)).xyz;
                    float _6719 = dot(_6715, _16496);
                    float _16672;
                    if ((_6688 || _6692) || _6695)
                    {
                        _16672 = abs(_6719);
                    }
                    else
                    {
                        _16672 = fast::max(0.0, _6719);
                    }
                    if (_16672 <= 0.0)
                    {
                        _17474 = _16704;
                        _17329 = _16566;
                        _17328 = _16565;
                        continue;
                    }
                    float _16718;
                    if (_335._m29[_16564]._m5 > 0.0)
                    {
                        float _6834 = mix(1.0, _1654.sample(_1654Smplr, (((_3461._m0.xy + (_335._m41.xy * (_335._m41.z - _3461._m0.z))) - _335._m40.xy) * _335._m40.zw), level(0.0)).x, _335._m29[_16564]._m5 * fast::clamp(1.0 - ((_3461._m0.z - _335._m41.z) * _335._m41.w), 0.0, 1.0));
                        if (_6834 <= 0.0)
                        {
                            _17474 = _16704;
                            _17329 = _16566;
                            _17328 = _16565;
                            continue;
                        }
                        _16718 = _6834;
                    }
                    else
                    {
                        _16718 = 1.0;
                    }
                    float _16699;
                    do
                    {
                        if (_335._m29[_16564]._m3 == 0)
                        {
                            _16699 = 1.0;
                            break;
                        }
                        float2 _6886 = float2(1.0) / float2(int3(_1769.get_width(), _1769.get_height(), _1769.get_array_size()).xy);
                        bool _16691;
                        float _16700;
                        int _16675 = 0;
                        for (;;)
                        {
                            if (_16675 < _335._m29[_16564]._m3)
                            {
                                int _6969 = _16675 / 4;
                                int _6971 = spvSMod(_16675, 4);
                                float4 _6987 = _335._m29[_16564]._m7[_16675] * float4(_3461._m0 + (_4496 * _335._m29[_16564]._m2[_6969][_6971]), 1.0);
                                float _6990 = _6987.x * 0.5;
                                float _6991 = _6990 + 0.5;
                                float _6994 = _6987.y * 0.5;
                                float _6995 = 0.5 - _6994;
                                float _6997 = _6987.z;
                                float3 _6998 = float3(_6991, _6995, _6997);
                                float _7014 = _6886.x * 2.0;
                                float _7015 = fast::min(fast::min(_6991, _6995), fast::min(0.5 - _6990, _6994 + 0.5)) - _7014;
                                if ((isunordered(_7015, 0.0) || _7015 < 0.0))
                                {
                                    _16675++;
                                    continue;
                                }
                                float _7063 = float(_335._m29[_16564]._m4 + _16675);
                                int _16676;
                                float _16677;
                                _16677 = 0.0;
                                _16676 = -1;
                                float _16698;
                                for (; _16676 <= 1; _16677 = _16698, _16676++)
                                {
                                    _16698 = _16677;
                                    for (int _16696 = -1; _16696 <= 1; )
                                    {
                                        float4 _7090 = float4(_6998.xy + (float2(float(_16676), float(_16696)) * _6886), _7063, _6997);
                                        _16698 += _1769.sample_compare(_1769Smplr, _7090.xy, uint(rint(_7090.z)), _6997);
                                        _16696++;
                                        continue;
                                    }
                                }
                                float _7104 = _16677 * 0.111111111938953399658203125;
                                int _7035 = _16675 + 1;
                                bool _7041 = _335._m29[_16564]._m6 > 0.0;
                                float _16678;
                                if ((_7035 == _335._m29[_16564]._m3) && _7041)
                                {
                                    _16678 = mix(1.0, _7104, fast::clamp(_7015 / _335._m29[_16564]._m6, 0.0, 1.0));
                                }
                                else
                                {
                                    _16678 = _7104;
                                }
                                float _6911 = _7015 * 10.0;
                                bool _6913 = _6911 < 1.0;
                                bool _6920;
                                if (_6913)
                                {
                                    _6920 = _7035 < _335._m29[_16564]._m3;
                                }
                                else
                                {
                                    _6920 = _6913;
                                }
                                float _16688;
                                if (_6920)
                                {
                                    float4 _7129 = _335._m29[_16564]._m7[_7035] * float4(_3461._m0 + (_4496 * _335._m29[_16564]._m2[_7035 / 4][spvSMod(_7035, 4)]), 1.0);
                                    float _7132 = _7129.x * 0.5;
                                    float _7133 = _7132 + 0.5;
                                    float _7136 = _7129.y * 0.5;
                                    float _7137 = 0.5 - _7136;
                                    float _7139 = _7129.z;
                                    float3 _7140 = float3(_7133, _7137, _7139);
                                    float _7157 = fast::min(fast::min(_7133, _7137), fast::min(0.5 - _7132, _7136 + 0.5)) - _7014;
                                    float _16689;
                                    if (_7157 >= 0.0)
                                    {
                                        float _7205 = float(_335._m29[_16564]._m4 + _7035);
                                        int _16683;
                                        float _16684;
                                        _16684 = 0.0;
                                        _16683 = -1;
                                        float _16695;
                                        for (; _16683 <= 1; _16684 = _16695, _16683++)
                                        {
                                            _16695 = _16684;
                                            for (int _16693 = -1; _16693 <= 1; )
                                            {
                                                float4 _7232 = float4(_7140.xy + (float2(float(_16683), float(_16693)) * _6886), _7205, _7139);
                                                _16695 += _1769.sample_compare(_1769Smplr, _7232.xy, uint(rint(_7232.z)), _7139);
                                                _16693++;
                                                continue;
                                            }
                                        }
                                        float _7246 = _16684 * 0.111111111938953399658203125;
                                        float _16685;
                                        if (((_16675 + 2) == _335._m29[_16564]._m3) && _7041)
                                        {
                                            _16685 = mix(1.0, _7246, fast::clamp(_7157 / _335._m29[_16564]._m6, 0.0, 1.0));
                                        }
                                        else
                                        {
                                            _16685 = _7246;
                                        }
                                        _16689 = mix(_16685, _16678, _6911);
                                    }
                                    else
                                    {
                                        float _16690;
                                        if (_7041)
                                        {
                                            _16690 = mix(1.0, _16678, _6911);
                                        }
                                        else
                                        {
                                            _16690 = _16678;
                                        }
                                        _16689 = _16690;
                                    }
                                    _16688 = _16689;
                                }
                                else
                                {
                                    _16688 = _16678;
                                }
                                _16700 = _16688;
                                _16691 = true;
                                break;
                            }
                            else
                            {
                                _16700 = _16704;
                                _16691 = false;
                                break;
                            }
                        }
                        if (_16691)
                        {
                            _16699 = _16700;
                            break;
                        }
                        _16699 = 1.0;
                        break;
                    } while(false);
                    float _6761 = _16718 * _16699;
                    if (_6761 <= 0.0)
                    {
                        _17474 = _16699;
                        _17329 = _16566;
                        _17328 = _16565;
                        continue;
                    }
                    float3 _7266 = (_335._m29[_16564]._m1.xyz * _335._m29[_16564]._m1.w) * _335._m13;
                    float3 _7279 = powr(fast::max(mix(float3(dot(_7266, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _7266, float3(_335._m14)), float3(0.0)), float3(2.2000000476837158203125));
                    _17474 = _16699;
                    _17329 = _16566 + ((_7279 * _16672) * _6761);
                    _17328 = _16565 + (((_7279 * _6761) * _15062.xyz) * powr(fast::max(0.0, dot(fast::normalize(_6715 + _3466), _16496)), _16495.w));
                }
                _16592 = _16496;
                _16588 = _15062;
                _16573 = _16565;
                _16568 = _16566;
                _16567 = _4550;
            }
            else
            {
                _16592 = _15655;
                _16588 = _15680;
                _16573 = float3(0.0);
                _16568 = float3(0.0);
                _16567 = float3(0.0);
            }
            float3 _16582;
            float3 _16583;
            float3 _16584;
            if (_4079 > 0.0)
            {
                float3 _4117 = float3(_4079);
                bool _7331;
                if (_3481)
                {
                    _7331 = (_1038._m7 & 120) == 0;
                }
                else
                {
                    _7331 = _3481;
                }
                float3 _7334 = fast::normalize(_3461._m1);
                float3 _16570;
                _16570 = float3(0.0);
                float3 _17330;
                for (int _16569 = 0; _16569 < _335._m27; _16570 = _17330, _16569++)
                {
                    float _7347 = dot(_335._m29[_16569]._m0.xyz, _7334);
                    float _16650;
                    if (_7331)
                    {
                        _16650 = fast::max(0.0, _7347);
                    }
                    else
                    {
                        _16650 = abs(_7347);
                    }
                    if (_16650 <= 0.0)
                    {
                        _17330 = _16570;
                        continue;
                    }
                    float _16652;
                    if (_335._m29[_16569]._m5 > 0.0)
                    {
                        _16652 = mix(1.0, _1654.sample(_1654Smplr, (((_3461._m0.xy + (_335._m41.xy * (_335._m41.z - _3461._m0.z))) - _335._m40.xy) * _335._m40.zw), level(0.0)).x, _335._m29[_16569]._m5 * fast::clamp(1.0 - ((_3461._m0.z - _335._m41.z) * _335._m41.w), 0.0, 1.0));
                    }
                    else
                    {
                        _16652 = 1.0;
                    }
                    float _16665;
                    if (_16652 > 0.0)
                    {
                        float _16655;
                        do
                        {
                            int _7463 = _335._m29[_16569]._m3 - 1;
                            if (_7463 < 0)
                            {
                                _16655 = 1.0;
                                break;
                            }
                            float4 _7544 = _335._m29[_16569]._m7[_7463] * float4(_3461._m0 + (_7334 * _335._m29[_16569]._m2[_7463 / 4][spvSMod(_7463, 4)]), 1.0);
                            float _7547 = _7544.x * 0.5;
                            float _7548 = _7547 + 0.5;
                            float _7551 = _7544.y * 0.5;
                            float _7552 = 0.5 - _7551;
                            float _7554 = _7544.z;
                            float _7572 = fast::min(fast::min(_7548, _7552), fast::min(0.5 - _7547, _7551 + 0.5)) - ((float2(1.0) / float2(int3(_1769.get_width(), _1769.get_height(), _1769.get_array_size()).xy)).x * 2.0);
                            if ((isunordered(_7572, 0.0) || _7572 < 0.0))
                            {
                                _16655 = 1.0;
                                break;
                            }
                            float4 _7499 = float4(_7548, _7552, float(_335._m29[_16569]._m4 + _7463), _7554);
                            float _7501 = _1769.sample_compare(_1769Smplr, _7499.xy, uint(rint(_7499.z)), _7554);
                            float _16654;
                            if (_335._m29[_16569]._m6 > 0.0)
                            {
                                _16654 = mix(1.0, _7501, fast::clamp(_7572 / _335._m29[_16569]._m6, 0.0, 1.0));
                            }
                            else
                            {
                                _16654 = _7501;
                            }
                            _16655 = _16654;
                            break;
                        } while(false);
                        _16665 = _16652 * _16655;
                    }
                    else
                    {
                        _16665 = _16652;
                    }
                    float3 _7594 = (_335._m29[_16569]._m1.xyz * _335._m29[_16569]._m1.w) * _335._m13;
                    _17330 = _16570 + ((powr(fast::max(mix(float3(dot(_7594, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _7594, float3(_335._m14)), float3(0.0)), float3(2.2000000476837158203125)) * _16650) * _16665);
                }
                _16584 = mix(_16567, _3461._m9, _4117);
                _16583 = mix(_16568, _3461._m10 + _16570, _4117);
                _16582 = _16573 * (1.0 - _4079);
            }
            else
            {
                _16584 = _16567;
                _16583 = _16568;
                _16582 = _16573;
            }
            float4 _3616 = out.m_3455;
            float3 _7628 = powr(fast::max((powr(fast::max(_3616.xyz, float3(0.0)), float3(2.2000000476837158203125)) * ((_16584 * (1.0 - (in.m_3299 * _335._m16))) + _16583)) + _16582, float3(0.0)), float3(0.4545454680919647216796875));
            out.m_3455.x = _7628.x;
            out.m_3455.y = _7628.y;
            out.m_3455.z = _7628.z;
            if (_1038._m31 > 0.0)
            {
                float3 _16635;
                do
                {
                    float _7656 = 1.0 - _4079;
                    if (_7656 <= 0.0)
                    {
                        _16635 = out.m_3455.xyz;
                        break;
                    }
                    float3x3 _7671 = transpose(float3x3(_335._m2[0].xyz, _335._m2[1].xyz, _335._m2[2].xyz));
                    float3 _7678 = _7671 * reflect(-_3466, _16592);
                    float _7748 = _7678.z;
                    float _7774 = fast::max(dot(_7678, _335._m31.xyz), 0.0);
                    float _7778 = 1.0 - abs(_7748);
                    float _16632;
                    do
                    {
                        if (_335._m7.z <= 0.0)
                        {
                            _16632 = 0.0;
                            break;
                        }
                        float3 _7833 = fast::normalize(_7678);
                        float _7835 = _7833.z;
                        float _16631;
                        if (_7835 > 0.0)
                        {
                            float3 _7899 = -(_7671 * _335._m2[3].xyz);
                            float _7839 = _7899.z;
                            _16631 = fast::clamp((fast::max(_335._m35 - _7839, 0.0) + (_335._m37 * exp((-fast::max(fast::max(_7839, _335._m35) - _335._m35, 0.0)) / _335._m37))) / (_7835 * _335._m7.y), 0.0, 1.0);
                        }
                        else
                        {
                            _16631 = 1.0;
                        }
                        _16632 = ((_335._m6.w * _335._m34) * (1.0 - smoothstep(0.0, _335._m7.z, _7835))) * mix(_16631, 1.0, _335._m36);
                        break;
                    } while(false);
                    float3 _16634;
                    _16634 = float3(0.0);
                    for (int _16633 = 0; _16633 < _335._m27; )
                    {
                        float3 _7963 = (_335._m29[_16633]._m1.xyz * _335._m29[_16633]._m1.w) * _335._m13;
                        _16634 += (powr(fast::max(mix(float3(dot(_7963, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _7963, float3(_335._m14)), float3(0.0)), float3(2.2000000476837158203125)) * fast::max(_335._m29[_16633]._m0.z, 0.0));
                        _16633++;
                        continue;
                    }
                    float _7702 = 1.0 - fast::clamp(dot(_16592, _3466), 0.0, 1.0);
                    float _7705 = _7702 * _7702;
                    float3 _7709 = fast::min(_16588.xyz, float3(1.0));
                    float3 _7985 = fast::max(powr(fast::max(out.m_3455.xyz, float3(0.0)), float3(2.2000000476837158203125)) + ((((_7709 + ((float3(1.0) - _7709) * ((_7705 * _7705) * _7702))) * mix(_16634 * float3(0.1500000059604644775390625, 0.1599999964237213134765625, 0.0900000035762786865234375), powr(fast::max(mix((_908.sample(_908Smplr, float3(-_7678.x, _7678.y, _7748), level(fast::clamp(7.0 - log2(_16588.w + 1.0), 0.0, 6.0))).xyz * _335._m30.xyz) + (_335._m33.xyz * ((((((_7774 * _7774) * _7774) * _7774) * _7778) * _7778) + (0.5 * powr(_7774, 64.0)))), _335._m6.xyz, float3(fast::max(_16632, _335._m6.w * _335._m30.w))), float3(0.0)), float3(2.2000000476837158203125)), float3(smoothstep(-0.100000001490116119384765625, 0.100000001490116119384765625, _7748)))) * _1038._m31) * _7656), float3(0.0));
                    _16635 = powr(_7985, float3(0.4545454680919647216796875));
                    break;
                } while(false);
                out.m_3455.x = _16635.x;
                out.m_3455.y = _16635.y;
                out.m_3455.z = _16635.z;
            }
            float4 _3646 = out.m_3455;
            float _7994 = _335._m6.w * _335._m34;
            float3 _8068 = transpose(float3x3(_335._m2[0].xyz, _335._m2[1].xyz, _335._m2[2].xyz)) * _335._m2[3].xyz;
            float3 _8069 = -_8068;
            float _8021 = _8069.z;
            float _8025 = fast::min(_8021, _3461._m0.z);
            float _8029 = fast::max(_8021, _3461._m0.z);
            float _8032 = _8029 - _8025;
            float _16641;
            if (_8032 > 1.0)
            {
                _16641 = ((fast::min(_8029, _335._m35) - fast::min(_8025, _335._m35)) + (_335._m37 * (exp((-fast::max(fast::max(_8025, _335._m35) - _335._m35, 0.0)) / _335._m37) - exp((-fast::max(fast::max(_8029, _335._m35) - _335._m35, 0.0)) / _335._m37)))) / _8032;
            }
            else
            {
                _16641 = exp((-fast::max((0.5 * (_8025 + _8029)) - _335._m35, 0.0)) / _335._m37);
            }
            float3 _3659 = mix(_3646.xyz, _335._m6.xyz, float3(_7994 * smoothstep(_335._m7.x, fast::max(_335._m7.y, _335._m7.x + 1.0), _3471 * mix(_16641, 1.0, _335._m36))));
            out.m_3455.x = _3659.x;
            out.m_3455.y = _3659.y;
            out.m_3455.z = _3659.z;
            float _16646;
            do
            {
                if (_335._m6.w <= 0.0)
                {
                    _16646 = 0.0;
                    break;
                }
                float _16642;
                do
                {
                    if (_335._m28.y <= 0.0)
                    {
                        _16642 = 0.0;
                        break;
                    }
                    _16642 = smoothstep(_335._m28.x, fast::max(_335._m28.y, _335._m28.x + 1.0), distance(_8069, _3461._m0));
                    break;
                } while(false);
                float _16645;
                do
                {
                    if (_335._m7.w <= 0.0)
                    {
                        _16645 = 0.0;
                        break;
                    }
                    float _16644;
                    _16644 = 0.0;
                    for (int _16643 = 0; _16643 < 16; )
                    {
                        float2 _8236 = mix(_8069.xy, _3461._m0.xy, float2((float(_16643) + 0.5) * 0.0625));
                        float2 _8247 = fast::min(_8236 - _335._m8.xy, _335._m8.zw - _8236);
                        _16644 += (1.0 - smoothstep(0.0, _335._m7.w, fast::min(_8247.x, _8247.y)));
                        _16643++;
                        continue;
                    }
                    _16645 = 1.0 - exp(-(((_16644 * 0.375) * distance(_8069.xy, _3461._m0.xy)) / _335._m7.w));
                    break;
                } while(false);
                _16646 = _335._m6.w * fast::max(_16642, _16645);
                break;
            } while(false);
            if (_16646 > 0.0)
            {
                float4 _3675 = out.m_3455;
                float3 _8287 = fast::normalize(_3461._m0 + _8068);
                float4 _8321 = _908.sample(_908Smplr, float3(-_8287.x, _8287.yz));
                float _8344 = fast::max(dot(_8287, _335._m31.xyz), 0.0);
                float _8348 = 1.0 - abs(_8287.z);
                float _16648;
                do
                {
                    if (_335._m7.z <= 0.0)
                    {
                        _16648 = 0.0;
                        break;
                    }
                    float3 _8403 = fast::normalize(_8287);
                    float _8405 = _8403.z;
                    float _16647;
                    if (_8405 > 0.0)
                    {
                        _16647 = fast::clamp((fast::max(_335._m35 - _8021, 0.0) + (_335._m37 * exp((-fast::max(fast::max(_8021, _335._m35) - _335._m35, 0.0)) / _335._m37))) / (_8405 * _335._m7.y), 0.0, 1.0);
                    }
                    else
                    {
                        _16647 = 1.0;
                    }
                    _16648 = (_7994 * (1.0 - smoothstep(0.0, _335._m7.z, _8405))) * mix(_16647, 1.0, _335._m36);
                    break;
                } while(false);
                float3 _3683 = mix(_3675.xyz, mix((_8321.xyz * _335._m30.xyz) + (_335._m33.xyz * ((((((_8344 * _8344) * _8344) * _8344) * _8348) * _8348) + (0.5 * powr(_8344, 64.0)))), _335._m6.xyz, float3(fast::max(_16648, _335._m6.w * _335._m30.w))), float3(_16646));
                out.m_3455.x = _3683.x;
                out.m_3455.y = _3683.y;
                out.m_3455.z = _3683.z;
            }
        }
        else
        {
            float4 _15628;
            if ((_1038._m14 & 33554432) == 33554432)
            {
                float3 _8535 = transpose(float3x3(_335._m2[0].xyz, _335._m2[1].xyz, _335._m2[2].xyz)) * _335._m2[3].xyz;
                float3 _8536 = -_8535;
                float3 _8491 = fast::normalize(_3461._m0 + _8535);
                float3 _8496 = faceforward(fast::normalize(_3461._m1), _8491, _3461._m1);
                float _8501 = fast::clamp(1.0 + dot(_8496, _8491), 0.0, 1.0);
                float3 _8504 = reflect(_8491, _8496);
                float4 _8552 = _908.sample(_908Smplr, float3(-_8504.x, _8504.yz));
                float _8575 = fast::max(dot(_8504, _335._m31.xyz), 0.0);
                float _8579 = 1.0 - abs(_8504.z);
                float _15627;
                do
                {
                    if (_335._m7.z <= 0.0)
                    {
                        _15627 = 0.0;
                        break;
                    }
                    float3 _8634 = fast::normalize(_8504);
                    float _8636 = _8634.z;
                    float _15626;
                    if (_8636 > 0.0)
                    {
                        float _8640 = _8536.z;
                        _15626 = fast::clamp((fast::max(_335._m35 - _8640, 0.0) + (_335._m37 * exp((-fast::max(fast::max(_8640, _335._m35) - _335._m35, 0.0)) / _335._m37))) / (_8636 * _335._m7.y), 0.0, 1.0);
                    }
                    else
                    {
                        _15626 = 1.0;
                    }
                    _15627 = ((_335._m6.w * _335._m34) * (1.0 - smoothstep(0.0, _335._m7.z, _8636))) * mix(_15626, 1.0, _335._m36);
                    break;
                } while(false);
                float3 _8563 = mix((_8552.xyz * _335._m30.xyz) + (_335._m33.xyz * ((((((_8575 * _8575) * _8575) * _8575) * _8579) * _8579) + (0.5 * powr(_8575, 64.0)))), _335._m6.xyz, float3(fast::max(_15627, _335._m6.w * _335._m30.w)));
                _15628 = float4(_8563, mix(0.07999999821186065673828125, 1.0, (((_8501 * _8501) * _8501) * _8501) * _8501)) * _3461._m8;
            }
            else
            {
                float4 _15625;
                do
                {
                    if ((_1038._m14 & 2048) == 2048)
                    {
                        _15625 = mix(_1175.sample(_1175Smplr, _3461._m6), _1179.sample(_1179Smplr, _3461._m6), float4(_1038._m21));
                        break;
                    }
                    _15625 = _1175.sample(_1175Smplr, _3461._m6);
                    break;
                } while(false);
                _15628 = _15625 * _3461._m8;
            }
            float4 _15631;
            if (_335._m26 == 2)
            {
                float3 _15629;
                do
                {
                    int3 _8798 = clamp(int3(floor(((_3461._m0 - _335._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_335._m5._m3.xyz) - int3(1));
                    int _8825 = (((((_8798.z * int(_335._m5._m3.y)) + _8798.y) * int(_335._m5._m3.x)) + _8798.x) * 2) + 1;
                    if (_1388._m0[_8825] < 3)
                    {
                        _15629 = float3(0.0, 0.20000000298023223876953125, 1.0);
                        break;
                    }
                    else
                    {
                        if (_1388._m0[_8825] < 6)
                        {
                            _15629 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                            break;
                        }
                        else
                        {
                            if (_1388._m0[_8825] < 9)
                            {
                                _15629 = float3(1.0, 0.60000002384185791015625, 0.0);
                                break;
                            }
                        }
                    }
                    _15629 = float3(1.0, 0.100000001490116119384765625, 0.0);
                    break;
                } while(false);
                float3 _8747 = _15629 * (0.5 + dot(_15628.xyz, float3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625)));
                float4 _15325 = _15628;
                _15325.x = _8747.x;
                _15325.y = _8747.y;
                _15325.z = _8747.z;
                _15631 = _15325;
            }
            else
            {
                _15631 = _15628;
            }
            out.m_3455 = _15631;
            if ((_1038._m14 & 65536) == 65536)
            {
                float _8862 = fast::clamp((_3471 - _335._m17) * 0.0078125, 0.0, 1.0);
                float3 _15831;
                float3 _15832;
                float3 _15837;
                if (_8862 < 1.0)
                {
                    float4 _15759;
                    float3 _15760;
                    if ((_1038._m14 & 131072) == 131072)
                    {
                        _15760 = fast::normalize(_3461._m3);
                        _15759 = float4(_15631.xyz, powr(1.0 + _1038._m11, 4.0));
                    }
                    else
                    {
                        float3 _8994 = float3(_3461._m6, 1.0);
                        float3 _9005 = float3(_1038._m9, _1038._m9, 1.0);
                        float3 _9030 = float3(_3461._m6, 2.0);
                        float4 _9031 = _1013.sample(_1013Smplr, _9030.xy, uint(rint(_9030.z)));
                        float3 _9036 = _9031.xyz * _1038._m10;
                        float4 _15331;
                        _15331.x = _9036.x;
                        _15331.y = _9036.y;
                        _15331.z = _9036.z;
                        float2 _9063;
                        _9063.x = _1013.calculate_clamped_lod(_1013Smplr, _3461._m6);
                        _9063.y = _1013.calculate_unclamped_lod(_1013Smplr, _3461._m6);
                        float _9085 = powr(1.0 + (_1038._m11 * _9031.w), 4.0);
                        _15760 = fast::normalize(float3x3(_3461._m4, _3461._m5, _3461._m3) * (((_1013.sample(_1013Smplr, _8994.xy, uint(rint(_8994.z))).xyz * 2.0) - float3(1.0)) * _9005));
                        _15759 = float4(_15331.xyz * powr((_9085 + 8.0) / (powr(1.0 + _1038._m11, 4.0) + 8.0), 0.4545454680919647216796875), _9085 * fast::min(1.0 / (1.0 + (_9085 * ((1.0 / fast::clamp(length(((_1013.sample(_1013Smplr, _8994.xy, uint(rint(_8994.z)), level(0.0)).xyz * 2.0) - float3(1.0)) * _9005), 0.0, 1.0)) - 1.0))), 1.0 / (1.0 + (_9085 * ((1.0 / fast::clamp(length(((_1013.sample(_1013Smplr, _8994.xy, uint(rint(_8994.z)), level(fast::max(1.0, _9063.x))).xyz * 2.0) - float3(1.0)) * _9005), 0.0, 1.0)) - 1.0)))));
                    }
                    float3 _9156 = powr(fast::max(_15759.xyz, float3(0.0)), float3(2.2000000476837158203125));
                    float4 _15346;
                    _15346.x = _9156.x;
                    _15346.y = _9156.y;
                    _15346.z = _9156.z;
                    float _9164 = fract(sin(dot(_3461._m0, float3(12.98980045318603515625, 78.233001708984375, 45.16400146484375))) * 43758.546875) * 6.28318500518798828125;
                    float _8874 = sin(_9164);
                    float _8876 = cos(_9164);
                    float3 _9279 = fast::normalize(_3461._m1);
                    float _9300 = 0.5 * _9279.z;
                    float4 _9338 = _1477.sample(_1477Smplr, _3461._m7);
                    float4 _9345 = _1477.sample(_1477Smplr, _3461._m7);
                    float _9310 = fast::max(0.25, _9338.y) * (1.0 - (_9345.x * _335._m16));
                    float3 _15762;
                    _15762 = float3(0.0);
                    for (int _15761 = 0; _15761 < _335._m27; )
                    {
                        float3 _9398 = (_335._m29[_15761]._m1.xyz * _335._m29[_15761]._m1.w) * _335._m13;
                        _15762 += (powr(fast::max(mix(float3(dot(_9398, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _9398, float3(_335._m14)), float3(0.0)), float3(2.2000000476837158203125)) * fast::max(_335._m29[_15761]._m0.z, 0.0));
                        _15761++;
                        continue;
                    }
                    float3 _9333 = (powr(fast::max((powr(float3(2.0) + _908.sample(_908Smplr, _9279, level(6.0)).xyz, float3(2.0)) * float3(_335._m12)) * _9310, float3(0.0)), float3(2.2000000476837158203125)) * mix(0.5, 1.0, 0.5 + _9300)) + (((_15762 * float3(0.1500000059604644775390625, 0.1599999964237213134765625, 0.0900000035762786865234375)) * powr(fast::max(float3(_9310), float3(0.0)), float3(2.2000000476837158203125))) * (0.5 - _9300));
                    float3 _15774;
                    float3 _15777;
                    if (_335._m23 == 0)
                    {
                        int3 _9439 = clamp(int3(floor(((_3461._m0 - _335._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_335._m5._m3.xyz) - int3(1));
                        int _9460 = ((((_9439.z * int(_335._m5._m3.y)) + _9439.y) * int(_335._m5._m3.x)) + _9439.x) * 2;
                        int _9466 = _9460 + 1;
                        float3 _15775;
                        float3 _15778;
                        _15778 = float3(0.0);
                        _15775 = float3(0.0);
                        float3 _16396;
                        float3 _16397;
                        for (int _15763 = 0; _15763 < _1388._m0[_9466]; _15778 = _16397, _15775 = _16396, _15763++)
                        {
                            int _9209 = _1388._m0[_9460] + _15763;
                            do
                            {
                                float3 _9503 = _2851._m1[_1405._m0[_9209]]._m0.xyz - _3461._m0;
                                float _9512 = fast::clamp(1.0 - (length(_9503) / _2851._m1[_1405._m0[_9209]]._m0.w), 0.0, 1.0);
                                if (_9512 <= 0.0)
                                {
                                    _16397 = _15778;
                                    _16396 = _15775;
                                    break;
                                }
                                float3 _9526 = fast::normalize(_335._m2 * float4(_9503, 0.0)).xyz;
                                float _9541 = dot(_9526, _15760);
                                float _16244;
                                if ((((_1038._m7 & 112) != int(0u)) || ((_1038._m7 & 8) != int(0u))) || (_1038._m14 != 0))
                                {
                                    _16244 = abs(_9541);
                                }
                                else
                                {
                                    _16244 = fast::max(0.0, _9541);
                                }
                                if ((_9512 * _16244) <= 0.0)
                                {
                                    _16397 = _15778;
                                    _16396 = _15775;
                                    break;
                                }
                                float3 _9613 = (_2851._m1[_1405._m0[_9209]]._m1.xyz * _2851._m1[_1405._m0[_9209]]._m1.w) * _335._m13;
                                float3 _9626 = powr(fast::max(mix(float3(dot(_9613, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _9613, float3(_335._m14)) * _9512, float3(0.0)), float3(2.2000000476837158203125));
                                float _16302;
                                do
                                {
                                    if (_2851._m1[_1405._m0[_9209]]._m2.x < 0.0)
                                    {
                                        _16302 = 1.0;
                                        break;
                                    }
                                    float2 _9689 = float2(int2(_2199.get_width(), _2199.get_height()));
                                    float2 _9696 = _2851._m1[_1405._m0[_9209]]._m2 / _9689;
                                    float3 _9706 = _3461._m0 - _2851._m1[_1405._m0[_9209]]._m0.xyz;
                                    float _9718 = ((_2851._m1[_1405._m0[_9209]]._m0.w * 3.0) * (length(_9706) / _2851._m1[_1405._m0[_9209]]._m0.w)) * 0.004999999888241291046142578125;
                                    float3 _9740 = (_3461._m0 + ((_3461._m1 * _9718) * (1.0 - fast::max(dot(_3461._m1, fast::normalize(-_9706)), 0.0)))) - _2851._m1[_1405._m0[_9209]]._m0.xyz;
                                    float _9746 = length(_9740) / _2851._m1[_1405._m0[_9209]]._m0.w;
                                    float3 _9877 = abs(_9740);
                                    float _9879 = _9877.x;
                                    float _9881 = _9877.y;
                                    bool _9882 = _9879 >= _9881;
                                    bool _9890;
                                    if (_9882)
                                    {
                                        _9890 = _9879 >= _9877.z;
                                    }
                                    else
                                    {
                                        _9890 = _9882;
                                    }
                                    int _16247;
                                    if (_9890)
                                    {
                                        _16247 = (_9740.x > 0.0) ? 0 : 1;
                                    }
                                    else
                                    {
                                        bool _9916 = _9881 >= _9879;
                                        bool _9924;
                                        if (_9916)
                                        {
                                            _9924 = _9881 >= _9877.z;
                                        }
                                        else
                                        {
                                            _9924 = _9916;
                                        }
                                        int _16249;
                                        if (_9924)
                                        {
                                            _16249 = (_9740.y > 0.0) ? 2 : 3;
                                        }
                                        else
                                        {
                                            _16249 = (_9740.z > 0.0) ? 4 : 5;
                                        }
                                        _16247 = _16249;
                                    }
                                    float3 _16252;
                                    float3 _16257;
                                    if (_16247 == 0)
                                    {
                                        _16257 = float3(0.0, -1.0, 0.0);
                                        _16252 = float3(0.0, 0.0, -1.0);
                                    }
                                    else
                                    {
                                        float3 _16253;
                                        float3 _16258;
                                        if (_16247 == 1)
                                        {
                                            _16258 = float3(0.0, -1.0, 0.0);
                                            _16253 = float3(0.0, 0.0, 1.0);
                                        }
                                        else
                                        {
                                            float3 _16254;
                                            float3 _16259;
                                            if (_16247 == 2)
                                            {
                                                _16259 = float3(0.0, 0.0, 1.0);
                                                _16254 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                bool _9988 = _16247 == 3;
                                                float3 _16255;
                                                if (_9988)
                                                {
                                                    _16255 = float3(1.0, 0.0, 0.0);
                                                }
                                                else
                                                {
                                                    _16255 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_16247 == 4));
                                                }
                                                _16259 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_9988));
                                                _16254 = _16255;
                                            }
                                            _16258 = _16259;
                                            _16253 = _16254;
                                        }
                                        _16257 = _16258;
                                        _16252 = _16253;
                                    }
                                    float2 _9758 = float2(0.5) / _9689;
                                    float2 _9761 = _9696 + _9758;
                                    float2 _9767 = (_9696 + float2(0.03125)) - _9758;
                                    float _9774 = _9512 * fast::clamp(1.0 - (_3471 * 0.00048828125), 0.0, 1.0);
                                    int _16262;
                                    if (_9774 > 0.300000011920928955078125)
                                    {
                                        _16262 = 1;
                                    }
                                    else
                                    {
                                        _16262 = (_9774 > 0.100000001490116119384765625) ? 2 : 4;
                                    }
                                    int _9787 = max(1, (_335._m18 / _16262));
                                    float _16264;
                                    _16264 = 0.0;
                                    float _9861;
                                    for (int _16263 = 0; _16263 < _9787; _16264 = _9861, _16263++)
                                    {
                                        float3 _9833 = _9740 + (((_16252 * ((_8876 * _2466[_16263].x) - (_8874 * _2466[_16263].y))) - (_16257 * ((_8874 * _2466[_16263].x) + (_8876 * _2466[_16263].y)))) * _9718);
                                        float3 _10005 = abs(_9833);
                                        float _10007 = _10005.x;
                                        float _10009 = _10005.y;
                                        bool _10010 = _10007 >= _10009;
                                        bool _10018;
                                        if (_10010)
                                        {
                                            _10018 = _10007 >= _10005.z;
                                        }
                                        else
                                        {
                                            _10018 = _10010;
                                        }
                                        float _16265;
                                        float _16270;
                                        float _16275;
                                        int _16280;
                                        if (_10018)
                                        {
                                            bool _10024 = _9833.x > 0.0;
                                            float _16266;
                                            if (_10024)
                                            {
                                                _16266 = -_9833.z;
                                            }
                                            else
                                            {
                                                _16266 = _9833.z;
                                            }
                                            _16280 = _10024 ? 0 : 1;
                                            _16275 = _10007;
                                            _16270 = -_9833.y;
                                            _16265 = _16266;
                                        }
                                        else
                                        {
                                            bool _10044 = _10009 >= _10007;
                                            bool _10052;
                                            if (_10044)
                                            {
                                                _10052 = _10009 >= _10005.z;
                                            }
                                            else
                                            {
                                                _10052 = _10044;
                                            }
                                            float _16267;
                                            float _16272;
                                            float _16277;
                                            int _16282;
                                            if (_10052)
                                            {
                                                bool _10058 = _9833.y > 0.0;
                                                float _16273;
                                                if (_10058)
                                                {
                                                    _16273 = _9833.z;
                                                }
                                                else
                                                {
                                                    _16273 = -_9833.z;
                                                }
                                                _16282 = _10058 ? 2 : 3;
                                                _16277 = _10009;
                                                _16272 = _16273;
                                                _16267 = _9833.x;
                                            }
                                            else
                                            {
                                                bool _10076 = _9833.z > 0.0;
                                                float _16269;
                                                if (_10076)
                                                {
                                                    _16269 = _9833.x;
                                                }
                                                else
                                                {
                                                    _16269 = -_9833.x;
                                                }
                                                _16282 = _10076 ? 4 : 5;
                                                _16277 = _10005.z;
                                                _16272 = -_9833.y;
                                                _16267 = _16269;
                                            }
                                            _16280 = _16282;
                                            _16275 = _16277;
                                            _16270 = _16272;
                                            _16265 = _16267;
                                        }
                                        float2 _10101 = (float2(_16265, _16270) / float2(2.0 * _16275)) + float2(0.5);
                                        _10101.y = 1.0 - _10101.y;
                                        float3 _9857 = float3(fast::clamp(_9696 + (_10101 * float2(0.03125)), _9761, _9767), _9746);
                                        float _16285;
                                        do
                                        {
                                            if (_16280 == 0)
                                            {
                                                _16285 = _2199.sample_compare(_2199Smplr, _9857.xy, _9746);
                                                break;
                                            }
                                            else
                                            {
                                                if (_16280 == 1)
                                                {
                                                    _16285 = _2210.sample_compare(_2210Smplr, _9857.xy, _9746);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_16280 == 2)
                                                    {
                                                        _16285 = _2221.sample_compare(_2221Smplr, _9857.xy, _9746);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_16280 == 3)
                                                        {
                                                            _16285 = _2232.sample_compare(_2232Smplr, _9857.xy, _9746);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            if (_16280 == 4)
                                                            {
                                                                _16285 = _2243.sample_compare(_2243Smplr, _9857.xy, _9746);
                                                                break;
                                                            }
                                                            else
                                                            {
                                                                _16285 = _2250.sample_compare(_2250Smplr, _9857.xy, _9746);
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
                                        _9861 = _16264 + _16285;
                                    }
                                    _16302 = _16264 / float(_9787);
                                    break;
                                } while(false);
                                if (_16302 <= 0.0)
                                {
                                    _16397 = _15778;
                                    _16396 = _15775;
                                    break;
                                }
                                _16397 = _15778 + ((_9626 * _16244) * _16302);
                                _16396 = _15775 + (((_9626 * _16302) * _15346.xyz) * powr(fast::max(0.0, dot(fast::normalize(_9526 + _3466), _15760)), _15759.w));
                                break;
                            } while(false);
                        }
                        _15777 = _15778;
                        _15774 = _15775;
                    }
                    else
                    {
                        _15777 = float3(0.0);
                        _15774 = float3(0.0);
                    }
                    float3 _15773;
                    float3 _15776;
                    _15776 = _15777;
                    _15773 = _15774;
                    spvUnsafeArray<uint4, 4> _9177;
                    float3 _17150;
                    float3 _17151;
                    for (int _15764 = 0; _15764 < _2881._m0; _15776 = _17151, _15773 = _17150, _15764++)
                    {
                        _9177[0] = _2888._m0[0u];
                        _9177[1] = _2888._m0[1u];
                        _9177[2] = _2888._m0[2u];
                        _9177[3] = _2888._m0[3u];
                        if ((_9177[_15764 >> 7][(_15764 >> 5) & 3] & (1u << uint(_15764 & 31))) != 0u)
                        {
                            float3 _16216;
                            float3 _16217;
                            do
                            {
                                float3 _10227 = _2881._m1[_15764]._m0.xyz - _3461._m0;
                                float _10236 = fast::clamp(1.0 - (length(_10227) / _2881._m1[_15764]._m0.w), 0.0, 1.0);
                                if (_10236 <= 0.0)
                                {
                                    _16217 = _15776;
                                    _16216 = _15773;
                                    break;
                                }
                                float3 _10250 = fast::normalize(_335._m2 * float4(_10227, 0.0)).xyz;
                                float _10265 = dot(_10250, _15760);
                                float _16064;
                                if ((((_1038._m7 & 112) != int(0u)) || ((_1038._m7 & 8) != int(0u))) || (_1038._m14 != 0))
                                {
                                    _16064 = abs(_10265);
                                }
                                else
                                {
                                    _16064 = fast::max(0.0, _10265);
                                }
                                if ((_10236 * _16064) <= 0.0)
                                {
                                    _16217 = _15776;
                                    _16216 = _15773;
                                    break;
                                }
                                float3 _10337 = (_2881._m1[_15764]._m1.xyz * _2881._m1[_15764]._m1.w) * _335._m13;
                                float3 _10350 = powr(fast::max(mix(float3(dot(_10337, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _10337, float3(_335._m14)) * _10236, float3(0.0)), float3(2.2000000476837158203125));
                                float _16122;
                                do
                                {
                                    if (_2881._m1[_15764]._m2.x < 0.0)
                                    {
                                        _16122 = 1.0;
                                        break;
                                    }
                                    float2 _10413 = float2(int2(_2199.get_width(), _2199.get_height()));
                                    float2 _10420 = _2881._m1[_15764]._m2 / _10413;
                                    float3 _10430 = _3461._m0 - _2881._m1[_15764]._m0.xyz;
                                    float _10442 = ((_2881._m1[_15764]._m0.w * 3.0) * (length(_10430) / _2881._m1[_15764]._m0.w)) * 0.004999999888241291046142578125;
                                    float3 _10464 = (_3461._m0 + ((_3461._m1 * _10442) * (1.0 - fast::max(dot(_3461._m1, fast::normalize(-_10430)), 0.0)))) - _2881._m1[_15764]._m0.xyz;
                                    float _10470 = length(_10464) / _2881._m1[_15764]._m0.w;
                                    float3 _10601 = abs(_10464);
                                    float _10603 = _10601.x;
                                    float _10605 = _10601.y;
                                    bool _10606 = _10603 >= _10605;
                                    bool _10614;
                                    if (_10606)
                                    {
                                        _10614 = _10603 >= _10601.z;
                                    }
                                    else
                                    {
                                        _10614 = _10606;
                                    }
                                    int _16067;
                                    if (_10614)
                                    {
                                        _16067 = (_10464.x > 0.0) ? 0 : 1;
                                    }
                                    else
                                    {
                                        bool _10640 = _10605 >= _10603;
                                        bool _10648;
                                        if (_10640)
                                        {
                                            _10648 = _10605 >= _10601.z;
                                        }
                                        else
                                        {
                                            _10648 = _10640;
                                        }
                                        int _16069;
                                        if (_10648)
                                        {
                                            _16069 = (_10464.y > 0.0) ? 2 : 3;
                                        }
                                        else
                                        {
                                            _16069 = (_10464.z > 0.0) ? 4 : 5;
                                        }
                                        _16067 = _16069;
                                    }
                                    float3 _16072;
                                    float3 _16077;
                                    if (_16067 == 0)
                                    {
                                        _16077 = float3(0.0, -1.0, 0.0);
                                        _16072 = float3(0.0, 0.0, -1.0);
                                    }
                                    else
                                    {
                                        float3 _16073;
                                        float3 _16078;
                                        if (_16067 == 1)
                                        {
                                            _16078 = float3(0.0, -1.0, 0.0);
                                            _16073 = float3(0.0, 0.0, 1.0);
                                        }
                                        else
                                        {
                                            float3 _16074;
                                            float3 _16079;
                                            if (_16067 == 2)
                                            {
                                                _16079 = float3(0.0, 0.0, 1.0);
                                                _16074 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                bool _10712 = _16067 == 3;
                                                float3 _16075;
                                                if (_10712)
                                                {
                                                    _16075 = float3(1.0, 0.0, 0.0);
                                                }
                                                else
                                                {
                                                    _16075 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_16067 == 4));
                                                }
                                                _16079 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_10712));
                                                _16074 = _16075;
                                            }
                                            _16078 = _16079;
                                            _16073 = _16074;
                                        }
                                        _16077 = _16078;
                                        _16072 = _16073;
                                    }
                                    float2 _10482 = float2(0.5) / _10413;
                                    float2 _10485 = _10420 + _10482;
                                    float2 _10491 = (_10420 + float2(0.03125)) - _10482;
                                    float _10498 = _10236 * fast::clamp(1.0 - (_3471 * 0.00048828125), 0.0, 1.0);
                                    int _16082;
                                    if (_10498 > 0.300000011920928955078125)
                                    {
                                        _16082 = 1;
                                    }
                                    else
                                    {
                                        _16082 = (_10498 > 0.100000001490116119384765625) ? 2 : 4;
                                    }
                                    int _10511 = max(1, (_335._m18 / _16082));
                                    float _16084;
                                    _16084 = 0.0;
                                    float _10585;
                                    for (int _16083 = 0; _16083 < _10511; _16084 = _10585, _16083++)
                                    {
                                        float3 _10557 = _10464 + (((_16072 * ((_8876 * _2466[_16083].x) - (_8874 * _2466[_16083].y))) - (_16077 * ((_8874 * _2466[_16083].x) + (_8876 * _2466[_16083].y)))) * _10442);
                                        float3 _10729 = abs(_10557);
                                        float _10731 = _10729.x;
                                        float _10733 = _10729.y;
                                        bool _10734 = _10731 >= _10733;
                                        bool _10742;
                                        if (_10734)
                                        {
                                            _10742 = _10731 >= _10729.z;
                                        }
                                        else
                                        {
                                            _10742 = _10734;
                                        }
                                        float _16085;
                                        float _16090;
                                        float _16095;
                                        int _16100;
                                        if (_10742)
                                        {
                                            bool _10748 = _10557.x > 0.0;
                                            float _16086;
                                            if (_10748)
                                            {
                                                _16086 = -_10557.z;
                                            }
                                            else
                                            {
                                                _16086 = _10557.z;
                                            }
                                            _16100 = _10748 ? 0 : 1;
                                            _16095 = _10731;
                                            _16090 = -_10557.y;
                                            _16085 = _16086;
                                        }
                                        else
                                        {
                                            bool _10768 = _10733 >= _10731;
                                            bool _10776;
                                            if (_10768)
                                            {
                                                _10776 = _10733 >= _10729.z;
                                            }
                                            else
                                            {
                                                _10776 = _10768;
                                            }
                                            float _16087;
                                            float _16092;
                                            float _16097;
                                            int _16102;
                                            if (_10776)
                                            {
                                                bool _10782 = _10557.y > 0.0;
                                                float _16093;
                                                if (_10782)
                                                {
                                                    _16093 = _10557.z;
                                                }
                                                else
                                                {
                                                    _16093 = -_10557.z;
                                                }
                                                _16102 = _10782 ? 2 : 3;
                                                _16097 = _10733;
                                                _16092 = _16093;
                                                _16087 = _10557.x;
                                            }
                                            else
                                            {
                                                bool _10800 = _10557.z > 0.0;
                                                float _16089;
                                                if (_10800)
                                                {
                                                    _16089 = _10557.x;
                                                }
                                                else
                                                {
                                                    _16089 = -_10557.x;
                                                }
                                                _16102 = _10800 ? 4 : 5;
                                                _16097 = _10729.z;
                                                _16092 = -_10557.y;
                                                _16087 = _16089;
                                            }
                                            _16100 = _16102;
                                            _16095 = _16097;
                                            _16090 = _16092;
                                            _16085 = _16087;
                                        }
                                        float2 _10825 = (float2(_16085, _16090) / float2(2.0 * _16095)) + float2(0.5);
                                        _10825.y = 1.0 - _10825.y;
                                        float3 _10581 = float3(fast::clamp(_10420 + (_10825 * float2(0.03125)), _10485, _10491), _10470);
                                        float _16105;
                                        do
                                        {
                                            if (_16100 == 0)
                                            {
                                                _16105 = _2199.sample_compare(_2199Smplr, _10581.xy, _10470);
                                                break;
                                            }
                                            else
                                            {
                                                if (_16100 == 1)
                                                {
                                                    _16105 = _2210.sample_compare(_2210Smplr, _10581.xy, _10470);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_16100 == 2)
                                                    {
                                                        _16105 = _2221.sample_compare(_2221Smplr, _10581.xy, _10470);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_16100 == 3)
                                                        {
                                                            _16105 = _2232.sample_compare(_2232Smplr, _10581.xy, _10470);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            if (_16100 == 4)
                                                            {
                                                                _16105 = _2243.sample_compare(_2243Smplr, _10581.xy, _10470);
                                                                break;
                                                            }
                                                            else
                                                            {
                                                                _16105 = _2250.sample_compare(_2250Smplr, _10581.xy, _10470);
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
                                        _10585 = _16084 + _16105;
                                    }
                                    _16122 = _16084 / float(_10511);
                                    break;
                                } while(false);
                                if (_16122 <= 0.0)
                                {
                                    _16217 = _15776;
                                    _16216 = _15773;
                                    break;
                                }
                                _16217 = _15776 + ((_10350 * _16064) * _16122);
                                _16216 = _15773 + (((_10350 * _16122) * _15346.xyz) * powr(fast::max(0.0, dot(fast::normalize(_10250 + _3466), _15760)), _15759.w));
                                break;
                            } while(false);
                            _17151 = _16217;
                            _17150 = _16216;
                        }
                        else
                        {
                            _17151 = _15776;
                            _17150 = _15773;
                        }
                    }
                    float3 _15827;
                    do
                    {
                        float4 _11001 = _1462.sample(_1462Smplr, _3461._m7);
                        float3 _11009 = ((_11001.xyz * 2.0) - float3(1.0)) * _335._m15;
                        float _10927 = length(_11009);
                        if (_10927 == 0.0)
                        {
                            _15827 = _15776;
                            break;
                        }
                        float _10953 = _10927 * ((dot(_3461._m3, fast::normalize(float3x3(_335._m2[0].xyz, _335._m2[1].xyz, _335._m2[2].xyz) * _11009)) < (-0.25)) ? 0.25 : 1.0);
                        if (_10953 == 0.0)
                        {
                            _15827 = _15776;
                            break;
                        }
                        float3 _10969 = (_3461._m0 * 0.0500000007450580596923828125) + float3(float(_335._m11) * 0.0005000000237487256526947021484375);
                        float3 _11024 = floor(_10969);
                        float3 _11027 = _10969 - _11024;
                        float3 _11035 = (_11027 * _11027) * (float3(3.0) - (_11027 * 2.0));
                        float3 _11109 = fract(_11024 * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11118 = _11109 + float3(dot(_11109, _11109.yxz + float3(19.1900005340576171875)));
                        float _11120 = _11118.x;
                        float _11122 = _11118.y;
                        float _11125 = _11118.z;
                        float3 _11152 = fract((_11024 + float3(1.0, 0.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11161 = _11152 + float3(dot(_11152, _11152.yxz + float3(19.1900005340576171875)));
                        float _11163 = _11161.x;
                        float _11165 = _11161.y;
                        float _11168 = _11161.z;
                        float _11049 = _11035.x;
                        float3 _11195 = fract((_11024 + float3(0.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11204 = _11195 + float3(dot(_11195, _11195.yxz + float3(19.1900005340576171875)));
                        float _11206 = _11204.x;
                        float _11208 = _11204.y;
                        float _11211 = _11204.z;
                        float3 _11238 = fract((_11024 + float3(1.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11247 = _11238 + float3(dot(_11238, _11238.yxz + float3(19.1900005340576171875)));
                        float _11249 = _11247.x;
                        float _11251 = _11247.y;
                        float _11254 = _11247.z;
                        float _11067 = _11035.z;
                        float3 _11281 = fract((_11024 + float3(0.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11290 = _11281 + float3(dot(_11281, _11281.yxz + float3(19.1900005340576171875)));
                        float _11292 = _11290.x;
                        float _11294 = _11290.y;
                        float _11297 = _11290.z;
                        float3 _11324 = fract((_11024 + float3(1.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11333 = _11324 + float3(dot(_11324, _11324.yxz + float3(19.1900005340576171875)));
                        float _11335 = _11333.x;
                        float _11337 = _11333.y;
                        float _11340 = _11333.z;
                        float3 _11367 = fract((_11024 + float3(0.0, 1.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11376 = _11367 + float3(dot(_11367, _11367.yxz + float3(19.1900005340576171875)));
                        float _11378 = _11376.x;
                        float _11380 = _11376.y;
                        float _11383 = _11376.z;
                        float3 _11410 = fract((_11024 + float3(1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11419 = _11410 + float3(dot(_11410, _11410.yxz + float3(19.1900005340576171875)));
                        float _11421 = _11419.x;
                        float _11423 = _11419.y;
                        float _11426 = _11419.z;
                        float _11104 = mix(mix(mix(dot(_11027, float3(-1.0) + (fract(float3((_11120 + _11122) * _11125, (_11120 + _11125) * _11122, (_11122 + _11125) * _11120)) * 2.0)), dot(_11027 - float3(1.0, 0.0, 0.0), float3(-1.0) + (fract(float3((_11163 + _11165) * _11168, (_11163 + _11168) * _11165, (_11165 + _11168) * _11163)) * 2.0)), _11049), mix(dot(_11027 - float3(0.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_11206 + _11208) * _11211, (_11206 + _11211) * _11208, (_11208 + _11211) * _11206)) * 2.0)), dot(_11027 - float3(1.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_11249 + _11251) * _11254, (_11249 + _11254) * _11251, (_11251 + _11254) * _11249)) * 2.0)), _11049), _11067), mix(mix(dot(_11027 - float3(0.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_11292 + _11294) * _11297, (_11292 + _11297) * _11294, (_11294 + _11297) * _11292)) * 2.0)), dot(_11027 - float3(1.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_11335 + _11337) * _11340, (_11335 + _11340) * _11337, (_11337 + _11340) * _11335)) * 2.0)), _11049), mix(dot(_11027 - float3(0.0, 1.0, 1.0), float3(-1.0) + (fract(float3((_11378 + _11380) * _11383, (_11378 + _11383) * _11380, (_11380 + _11383) * _11378)) * 2.0)), dot(_11027 - float3(1.0), float3(-1.0) + (fract(float3((_11421 + _11423) * _11426, (_11421 + _11426) * _11423, (_11423 + _11426) * _11421)) * 2.0)), _11049), _11067), _11035.y);
                        _15827 = _15776 + fast::max(float3(0.0), ((_9333 + _15776) * _10953) * fast::clamp(powr(1.019999980926513671875 - abs(_11104), 5.0), 0.0, 1.0));
                        break;
                    } while(false);
                    bool _11471 = (_1038._m7 & 112) != int(0u);
                    bool _11475 = (_1038._m7 & 8) != int(0u);
                    bool _11478 = _1038._m14 != 0;
                    float3 _15829;
                    float3 _15830;
                    _15830 = _15827;
                    _15829 = _15773;
                    float3 _17164;
                    float3 _17165;
                    float _17310;
                    float _15977;
                    for (int _15828 = 0; _15828 < _335._m27; _15977 = _17310, _15830 = _17165, _15829 = _17164, _15828++)
                    {
                        float3 _11498 = fast::normalize(_335._m2 * float4(_335._m29[_15828]._m0.xyz, 0.0)).xyz;
                        float _11502 = dot(_11498, _15760);
                        float _15945;
                        if ((_11471 || _11475) || _11478)
                        {
                            _15945 = abs(_11502);
                        }
                        else
                        {
                            _15945 = fast::max(0.0, _11502);
                        }
                        if (_15945 <= 0.0)
                        {
                            _17310 = _15977;
                            _17165 = _15830;
                            _17164 = _15829;
                            continue;
                        }
                        float _15993;
                        if (_335._m29[_15828]._m5 > 0.0)
                        {
                            float _11617 = mix(1.0, _1654.sample(_1654Smplr, (((_3461._m0.xy + (_335._m41.xy * (_335._m41.z - _3461._m0.z))) - _335._m40.xy) * _335._m40.zw), level(0.0)).x, _335._m29[_15828]._m5 * fast::clamp(1.0 - ((_3461._m0.z - _335._m41.z) * _335._m41.w), 0.0, 1.0));
                            if (_11617 <= 0.0)
                            {
                                _17310 = _15977;
                                _17165 = _15830;
                                _17164 = _15829;
                                continue;
                            }
                            _15993 = _11617;
                        }
                        else
                        {
                            _15993 = 1.0;
                        }
                        float _15972;
                        do
                        {
                            if (_335._m29[_15828]._m3 == 0)
                            {
                                _15972 = 1.0;
                                break;
                            }
                            float2 _11669 = float2(1.0) / float2(int3(_1769.get_width(), _1769.get_height(), _1769.get_array_size()).xy);
                            bool _15964;
                            float _15973;
                            int _15948 = 0;
                            for (;;)
                            {
                                if (_15948 < _335._m29[_15828]._m3)
                                {
                                    int _11752 = _15948 / 4;
                                    int _11754 = spvSMod(_15948, 4);
                                    float4 _11770 = _335._m29[_15828]._m7[_15948] * float4(_3461._m0 + (_9279 * _335._m29[_15828]._m2[_11752][_11754]), 1.0);
                                    float _11773 = _11770.x * 0.5;
                                    float _11774 = _11773 + 0.5;
                                    float _11777 = _11770.y * 0.5;
                                    float _11778 = 0.5 - _11777;
                                    float _11780 = _11770.z;
                                    float3 _11781 = float3(_11774, _11778, _11780);
                                    float _11797 = _11669.x * 2.0;
                                    float _11798 = fast::min(fast::min(_11774, _11778), fast::min(0.5 - _11773, _11777 + 0.5)) - _11797;
                                    if ((isunordered(_11798, 0.0) || _11798 < 0.0))
                                    {
                                        _15948++;
                                        continue;
                                    }
                                    float _11846 = float(_335._m29[_15828]._m4 + _15948);
                                    int _15949;
                                    float _15950;
                                    _15950 = 0.0;
                                    _15949 = -1;
                                    float _15971;
                                    for (; _15949 <= 1; _15950 = _15971, _15949++)
                                    {
                                        _15971 = _15950;
                                        for (int _15969 = -1; _15969 <= 1; )
                                        {
                                            float4 _11873 = float4(_11781.xy + (float2(float(_15949), float(_15969)) * _11669), _11846, _11780);
                                            _15971 += _1769.sample_compare(_1769Smplr, _11873.xy, uint(rint(_11873.z)), _11780);
                                            _15969++;
                                            continue;
                                        }
                                    }
                                    float _11887 = _15950 * 0.111111111938953399658203125;
                                    int _11818 = _15948 + 1;
                                    bool _11824 = _335._m29[_15828]._m6 > 0.0;
                                    float _15951;
                                    if ((_11818 == _335._m29[_15828]._m3) && _11824)
                                    {
                                        _15951 = mix(1.0, _11887, fast::clamp(_11798 / _335._m29[_15828]._m6, 0.0, 1.0));
                                    }
                                    else
                                    {
                                        _15951 = _11887;
                                    }
                                    float _11694 = _11798 * 10.0;
                                    bool _11696 = _11694 < 1.0;
                                    bool _11703;
                                    if (_11696)
                                    {
                                        _11703 = _11818 < _335._m29[_15828]._m3;
                                    }
                                    else
                                    {
                                        _11703 = _11696;
                                    }
                                    float _15961;
                                    if (_11703)
                                    {
                                        float4 _11912 = _335._m29[_15828]._m7[_11818] * float4(_3461._m0 + (_9279 * _335._m29[_15828]._m2[_11818 / 4][spvSMod(_11818, 4)]), 1.0);
                                        float _11915 = _11912.x * 0.5;
                                        float _11916 = _11915 + 0.5;
                                        float _11919 = _11912.y * 0.5;
                                        float _11920 = 0.5 - _11919;
                                        float _11922 = _11912.z;
                                        float3 _11923 = float3(_11916, _11920, _11922);
                                        float _11940 = fast::min(fast::min(_11916, _11920), fast::min(0.5 - _11915, _11919 + 0.5)) - _11797;
                                        float _15962;
                                        if (_11940 >= 0.0)
                                        {
                                            float _11988 = float(_335._m29[_15828]._m4 + _11818);
                                            int _15956;
                                            float _15957;
                                            _15957 = 0.0;
                                            _15956 = -1;
                                            float _15968;
                                            for (; _15956 <= 1; _15957 = _15968, _15956++)
                                            {
                                                _15968 = _15957;
                                                for (int _15966 = -1; _15966 <= 1; )
                                                {
                                                    float4 _12015 = float4(_11923.xy + (float2(float(_15956), float(_15966)) * _11669), _11988, _11922);
                                                    _15968 += _1769.sample_compare(_1769Smplr, _12015.xy, uint(rint(_12015.z)), _11922);
                                                    _15966++;
                                                    continue;
                                                }
                                            }
                                            float _12029 = _15957 * 0.111111111938953399658203125;
                                            float _15958;
                                            if (((_15948 + 2) == _335._m29[_15828]._m3) && _11824)
                                            {
                                                _15958 = mix(1.0, _12029, fast::clamp(_11940 / _335._m29[_15828]._m6, 0.0, 1.0));
                                            }
                                            else
                                            {
                                                _15958 = _12029;
                                            }
                                            _15962 = mix(_15958, _15951, _11694);
                                        }
                                        else
                                        {
                                            float _15963;
                                            if (_11824)
                                            {
                                                _15963 = mix(1.0, _15951, _11694);
                                            }
                                            else
                                            {
                                                _15963 = _15951;
                                            }
                                            _15962 = _15963;
                                        }
                                        _15961 = _15962;
                                    }
                                    else
                                    {
                                        _15961 = _15951;
                                    }
                                    _15973 = _15961;
                                    _15964 = true;
                                    break;
                                }
                                else
                                {
                                    _15973 = _15977;
                                    _15964 = false;
                                    break;
                                }
                            }
                            if (_15964)
                            {
                                _15972 = _15973;
                                break;
                            }
                            _15972 = 1.0;
                            break;
                        } while(false);
                        float _11544 = _15993 * _15972;
                        if (_11544 <= 0.0)
                        {
                            _17310 = _15972;
                            _17165 = _15830;
                            _17164 = _15829;
                            continue;
                        }
                        float3 _12049 = (_335._m29[_15828]._m1.xyz * _335._m29[_15828]._m1.w) * _335._m13;
                        float3 _12062 = powr(fast::max(mix(float3(dot(_12049, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _12049, float3(_335._m14)), float3(0.0)), float3(2.2000000476837158203125));
                        _17310 = _15972;
                        _17165 = _15830 + ((_12062 * _15945) * _11544);
                        _17164 = _15829 + (((_12062 * _11544) * _15346.xyz) * powr(fast::max(0.0, dot(fast::normalize(_11498 + _3466), _15760)), _15759.w));
                    }
                    _15837 = _15829;
                    _15832 = _15830;
                    _15831 = _9333;
                }
                else
                {
                    _15837 = float3(0.0);
                    _15832 = float3(0.0);
                    _15831 = float3(0.0);
                }
                float3 _15846;
                float3 _15847;
                float3 _15848;
                if (_8862 > 0.0)
                {
                    float3 _8900 = float3(_8862);
                    bool _12114;
                    if (_3481)
                    {
                        _12114 = (_1038._m7 & 120) == 0;
                    }
                    else
                    {
                        _12114 = _3481;
                    }
                    float3 _12117 = fast::normalize(_3461._m1);
                    float3 _15834;
                    _15834 = float3(0.0);
                    float3 _17166;
                    for (int _15833 = 0; _15833 < _335._m27; _15834 = _17166, _15833++)
                    {
                        float _12130 = dot(_335._m29[_15833]._m0.xyz, _12117);
                        float _15923;
                        if (_12114)
                        {
                            _15923 = fast::max(0.0, _12130);
                        }
                        else
                        {
                            _15923 = abs(_12130);
                        }
                        if (_15923 <= 0.0)
                        {
                            _17166 = _15834;
                            continue;
                        }
                        float _15925;
                        if (_335._m29[_15833]._m5 > 0.0)
                        {
                            _15925 = mix(1.0, _1654.sample(_1654Smplr, (((_3461._m0.xy + (_335._m41.xy * (_335._m41.z - _3461._m0.z))) - _335._m40.xy) * _335._m40.zw), level(0.0)).x, _335._m29[_15833]._m5 * fast::clamp(1.0 - ((_3461._m0.z - _335._m41.z) * _335._m41.w), 0.0, 1.0));
                        }
                        else
                        {
                            _15925 = 1.0;
                        }
                        float _15938;
                        if (_15925 > 0.0)
                        {
                            float _15928;
                            do
                            {
                                int _12246 = _335._m29[_15833]._m3 - 1;
                                if (_12246 < 0)
                                {
                                    _15928 = 1.0;
                                    break;
                                }
                                float4 _12327 = _335._m29[_15833]._m7[_12246] * float4(_3461._m0 + (_12117 * _335._m29[_15833]._m2[_12246 / 4][spvSMod(_12246, 4)]), 1.0);
                                float _12330 = _12327.x * 0.5;
                                float _12331 = _12330 + 0.5;
                                float _12334 = _12327.y * 0.5;
                                float _12335 = 0.5 - _12334;
                                float _12337 = _12327.z;
                                float _12355 = fast::min(fast::min(_12331, _12335), fast::min(0.5 - _12330, _12334 + 0.5)) - ((float2(1.0) / float2(int3(_1769.get_width(), _1769.get_height(), _1769.get_array_size()).xy)).x * 2.0);
                                if ((isunordered(_12355, 0.0) || _12355 < 0.0))
                                {
                                    _15928 = 1.0;
                                    break;
                                }
                                float4 _12282 = float4(_12331, _12335, float(_335._m29[_15833]._m4 + _12246), _12337);
                                float _12284 = _1769.sample_compare(_1769Smplr, _12282.xy, uint(rint(_12282.z)), _12337);
                                float _15927;
                                if (_335._m29[_15833]._m6 > 0.0)
                                {
                                    _15927 = mix(1.0, _12284, fast::clamp(_12355 / _335._m29[_15833]._m6, 0.0, 1.0));
                                }
                                else
                                {
                                    _15927 = _12284;
                                }
                                _15928 = _15927;
                                break;
                            } while(false);
                            _15938 = _15925 * _15928;
                        }
                        else
                        {
                            _15938 = _15925;
                        }
                        float3 _12377 = (_335._m29[_15833]._m1.xyz * _335._m29[_15833]._m1.w) * _335._m13;
                        _17166 = _15834 + ((powr(fast::max(mix(float3(dot(_12377, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _12377, float3(_335._m14)), float3(0.0)), float3(2.2000000476837158203125)) * _15923) * _15938);
                    }
                    _15848 = mix(_15831, _3461._m9, _8900);
                    _15847 = mix(_15832, _3461._m10 + _15834, _8900);
                    _15846 = _15837 * (1.0 - _8862);
                }
                else
                {
                    _15848 = _15831;
                    _15847 = _15832;
                    _15846 = _15837;
                }
                float4 _3769 = out.m_3455;
                float3 _12411 = powr(fast::max((powr(fast::max(_3769.xyz, float3(0.0)), float3(2.2000000476837158203125)) * mix(float3(1.0), (_15848 * (1.0 - (in.m_3299 * _335._m16))) + _15847, float3(_1038._m19))) + (_15846 * _1038._m19), float3(0.0)), float3(0.4545454680919647216796875));
                out.m_3455.x = _12411.x;
                out.m_3455.y = _12411.y;
                out.m_3455.z = _12411.z;
            }
            if ((_1038._m14 & 262144) == 262144)
            {
                float4 _3795 = out.m_3455;
                float3 _3797 = _3795.xyz + (_15631.xyz * _1038._m20);
                out.m_3455.x = _3797.x;
                out.m_3455.y = _3797.y;
                out.m_3455.z = _3797.z;
            }
            float4 _3805 = out.m_3455;
            float4 _15921;
            do
            {
                float _12544 = _335._m6.w * _335._m34;
                float3 _12618 = transpose(float3x3(_335._m2[0].xyz, _335._m2[1].xyz, _335._m2[2].xyz)) * _335._m2[3].xyz;
                float3 _12619 = -_12618;
                float _12571 = _12619.z;
                float _12575 = fast::min(_12571, _3461._m0.z);
                float _12579 = fast::max(_12571, _3461._m0.z);
                float _12582 = _12579 - _12575;
                float _15898;
                if (_12582 > 1.0)
                {
                    _15898 = ((fast::min(_12579, _335._m35) - fast::min(_12575, _335._m35)) + (_335._m37 * (exp((-fast::max(fast::max(_12575, _335._m35) - _335._m35, 0.0)) / _335._m37) - exp((-fast::max(fast::max(_12579, _335._m35) - _335._m35, 0.0)) / _335._m37)))) / _12582;
                }
                else
                {
                    _15898 = exp((-fast::max((0.5 * (_12575 + _12579)) - _335._m35, 0.0)) / _335._m37);
                }
                float _12558 = _12544 * smoothstep(_335._m7.x, fast::max(_335._m7.y, _335._m7.x + 1.0), _3471 * mix(_15898, 1.0, _335._m36));
                float _15903;
                do
                {
                    if (_335._m6.w <= 0.0)
                    {
                        _15903 = 0.0;
                        break;
                    }
                    float _15899;
                    do
                    {
                        if (_335._m28.y <= 0.0)
                        {
                            _15899 = 0.0;
                            break;
                        }
                        _15899 = smoothstep(_335._m28.x, fast::max(_335._m28.y, _335._m28.x + 1.0), distance(_12619, _3461._m0));
                        break;
                    } while(false);
                    float _15902;
                    do
                    {
                        if (_335._m7.w <= 0.0)
                        {
                            _15902 = 0.0;
                            break;
                        }
                        float _15901;
                        _15901 = 0.0;
                        for (int _15900 = 0; _15900 < 16; )
                        {
                            float2 _12786 = mix(_12619.xy, _3461._m0.xy, float2((float(_15900) + 0.5) * 0.0625));
                            float2 _12797 = fast::min(_12786 - _335._m8.xy, _335._m8.zw - _12786);
                            _15901 += (1.0 - smoothstep(0.0, _335._m7.w, fast::min(_12797.x, _12797.y)));
                            _15900++;
                            continue;
                        }
                        _15902 = 1.0 - exp(-(((_15901 * 0.375) * distance(_12619.xy, _3461._m0.xy)) / _335._m7.w));
                        break;
                    } while(false);
                    _15903 = _335._m6.w * fast::max(_15899, _15902);
                    break;
                } while(false);
                float _15910;
                if ((_1038._m14 & 16777216) == 16777216)
                {
                    _15910 = 1.0 - smoothstep(_1038._m24, _1038._m25, _3471);
                }
                else
                {
                    _15910 = 1.0;
                }
                if ((_1038._m14 & 67108864) == 67108864)
                {
                    float3 _12453 = mix(_3805.xyz, _335._m6.xyz, float3(_12558));
                    float4 _15582;
                    _15582.x = _12453.x;
                    _15582.y = _12453.y;
                    _15582.z = _12453.z;
                    float3 _12837 = fast::normalize(_3461._m0 + _12618);
                    float4 _12871 = _908.sample(_908Smplr, float3(-_12837.x, _12837.yz));
                    float _12894 = fast::max(dot(_12837, _335._m31.xyz), 0.0);
                    float _12898 = 1.0 - abs(_12837.z);
                    float _15916;
                    do
                    {
                        if (_335._m7.z <= 0.0)
                        {
                            _15916 = 0.0;
                            break;
                        }
                        float3 _12953 = fast::normalize(_12837);
                        float _12955 = _12953.z;
                        float _15915;
                        if (_12955 > 0.0)
                        {
                            _15915 = fast::clamp((fast::max(_335._m35 - _12571, 0.0) + (_335._m37 * exp((-fast::max(fast::max(_12571, _335._m35) - _335._m35, 0.0)) / _335._m37))) / (_12955 * _335._m7.y), 0.0, 1.0);
                        }
                        else
                        {
                            _15915 = 1.0;
                        }
                        _15916 = (_12544 * (1.0 - smoothstep(0.0, _335._m7.z, _12955))) * mix(_15915, 1.0, _335._m36);
                        break;
                    } while(false);
                    _15921 = float4(mix(_15582.xyz, mix((_12871.xyz * _335._m30.xyz) + (_335._m33.xyz * ((((((_12894 * _12894) * _12894) * _12894) * _12898) * _12898) + (0.5 * powr(_12894, 64.0)))), _335._m6.xyz, float3(fast::max(_15916, _335._m6.w * _335._m30.w))), float3(_15903)), _3805.w * _15910);
                    break;
                }
                float4 _15922;
                if (_1038._m26 < 0.0)
                {
                    if (_15910 < 0.5)
                    {
                        discard_fragment();
                    }
                    float3 _12494 = mix(_3805.xyz, _335._m6.xyz, float3(_12558));
                    float4 _15604 = _3805;
                    _15604.x = _12494.x;
                    _15604.y = _12494.y;
                    _15604.z = _12494.z;
                    float3 _13038 = fast::normalize(_3461._m0 + _12618);
                    float4 _13072 = _908.sample(_908Smplr, float3(-_13038.x, _13038.yz));
                    float _13095 = fast::max(dot(_13038, _335._m31.xyz), 0.0);
                    float _13099 = 1.0 - abs(_13038.z);
                    float _15912;
                    do
                    {
                        if (_335._m7.z <= 0.0)
                        {
                            _15912 = 0.0;
                            break;
                        }
                        float3 _13154 = fast::normalize(_13038);
                        float _13156 = _13154.z;
                        float _15911;
                        if (_13156 > 0.0)
                        {
                            _15911 = fast::clamp((fast::max(_335._m35 - _12571, 0.0) + (_335._m37 * exp((-fast::max(fast::max(_12571, _335._m35) - _335._m35, 0.0)) / _335._m37))) / (_13156 * _335._m7.y), 0.0, 1.0);
                        }
                        else
                        {
                            _15911 = 1.0;
                        }
                        _15912 = (_12544 * (1.0 - smoothstep(0.0, _335._m7.z, _13156))) * mix(_15911, 1.0, _335._m36);
                        break;
                    } while(false);
                    float3 _12507 = mix(_15604.xyz, mix((_13072.xyz * _335._m30.xyz) + (_335._m33.xyz * ((((((_13095 * _13095) * _13095) * _13095) * _13099) * _13099) + (0.5 * powr(_13095, 64.0)))), _335._m6.xyz, float3(fast::max(_15912, _335._m6.w * _335._m30.w))), float3(_15903));
                    float4 _15617 = _15604;
                    _15617.x = _12507.x;
                    _15617.y = _12507.y;
                    _15617.z = _12507.z;
                    _15922 = _15617;
                }
                else
                {
                    _15922 = mix(float4(_1038._m26, _1038._m26, _1038._m26, _1038._m27), _3805, float4(((1.0 - _12558) * (1.0 - _15903)) * _15910));
                }
                _15921 = _15922;
                break;
            } while(false);
            out.m_3455 = _15921;
        }
        if (_335._m26 == 1)
        {
            float3 _16649;
            do
            {
                int3 _13283 = clamp(int3(floor(((_3461._m0 - _335._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_335._m5._m3.xyz) - int3(1));
                int _13310 = (((((_13283.z * int(_335._m5._m3.y)) + _13283.y) * int(_335._m5._m3.x)) + _13283.x) * 2) + 1;
                if (_1388._m0[_13310] < 3)
                {
                    _16649 = float3(0.0, 0.20000000298023223876953125, 1.0);
                    break;
                }
                else
                {
                    if (_1388._m0[_13310] < 6)
                    {
                        _16649 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                        break;
                    }
                    else
                    {
                        if (_1388._m0[_13310] < 9)
                        {
                            _16649 = float3(1.0, 0.60000002384185791015625, 0.0);
                            break;
                        }
                    }
                }
                _16649 = float3(1.0, 0.100000001490116119384765625, 0.0);
                break;
            } while(false);
            out.m_3455.x = _16649.x;
            out.m_3455.y = _16649.y;
            out.m_3455.z = _16649.z;
        }
        break;
    } while(false);
    return out;
}


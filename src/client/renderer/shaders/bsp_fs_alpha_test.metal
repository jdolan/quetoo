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

struct _273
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

struct _345
{
    float4 _m0;
    float4 _m1;
    float4 _m2;
    float4 _m3;
};

struct _350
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

struct _352
{
    int4 _m0;
    float4x4 _m1;
    float4x4 _m2;
    float4x4 _m3;
    float4x4 _m4;
    _345 _m5;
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
    _350 _m29[2];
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

struct _1053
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
    int _m31;
    float4 _m32[2];
};

struct _1410
{
    int _m0[1];
};

struct _1427
{
    int _m0[1];
};

struct _3054
{
    float4 _m0;
    float4 _m1;
    float2 _m2;
};

struct _3056
{
    int _m0;
    _3054 _m1[1];
};

struct _3086
{
    int _m0;
    _3054 _m1[1];
};

struct _3093
{
    float4x4 _m0;
    uint4 _m1[4];
    int _m2;
    int _m3;
};

constant float _18043 = {};
constant float3 _18047 = {};
constant float4 _18057 = {};
constant float4 _20526 = {};

constant spvUnsafeArray<float2, 16> _2503 = spvUnsafeArray<float2, 16>({ float2(0.2770744860172271728515625, 0.69514548778533935546875), float2(-0.59327852725982666015625, -0.1203283965587615966796875), float2(0.449474990367889404296875, 0.246909797191619873046875), float2(-0.1460638940334320068359375, -0.5679666996002197265625), float2(0.64004981517791748046875, -0.407194793224334716796875), float2(-0.3631913959980010986328125, 0.79357779026031494140625), float2(0.124885700643062591552734375, -0.897523820400238037109375), float2(-0.7720317840576171875, 0.443845808506011962890625), float2(0.88518059253692626953125, 0.1653372943401336669921875), float2(-0.52380120754241943359375, -0.726029574871063232421875), float2(0.3642682135105133056640625, 0.596805393695831298828125), float2(-0.833170115947723388671875, -0.33283460140228271484375), float2(0.552725970745086669921875, -0.698580920696258544921875), float2(-0.24071229994297027587890625, 0.3153156936168670654296875), float2(0.72694051265716552734375, -0.14306400716304779052734375), float2(-0.64446747303009033203125, 0.64446747303009033203125) });

struct main0_out
{
    float4 m_3910 [[color(0)]];
    float m_3898 [[color(1)]];
};

struct main0_in
{
    float3 m_3976_m0 [[user(locn0)]];
    float3 m_3976_m1 [[user(locn1)]];
    float3 m_3976_m2 [[user(locn2)]];
    float3 m_3976_m3 [[user(locn3)]];
    float3 m_3976_m4 [[user(locn4)]];
    float3 m_3976_m5 [[user(locn5)]];
    float2 m_3976_m6 [[user(locn6)]];
    float3 m_3976_m7 [[user(locn7)]];
    float4 m_3976_m8 [[user(locn8)]];
    float3 m_3976_m9 [[user(locn9)]];
    float3 m_3976_m10 [[user(locn10)]];
    float m_3976_m11 [[user(locn11)]];
};

fragment main0_out main0(main0_in in [[stage_in]], constant _352& _354 [[buffer(0)]], constant _3093& _3095 [[buffer(1)]], constant _1053& _1055 [[buffer(2)]], const device _3056& _3058 [[buffer(3)]], const device _3086& _3088 [[buffer(4)]], const device _1410& _1412 [[buffer(5)]], const device _1427& _1429 [[buffer(6)]], texture2d_array<float> _1031 [[texture(0)]], depth2d<float> _2236 [[texture(1)]], depth2d<float> _2247 [[texture(2)]], depth2d<float> _2258 [[texture(3)]], depth2d<float> _2269 [[texture(4)]], depth2d<float> _2280 [[texture(5)]], depth2d<float> _2287 [[texture(6)]], texture3d<float> _1486 [[texture(7)]], texture3d<float> _1501 [[texture(8)]], texturecube<float> _926 [[texture(9)]], texture2d<float> _1217 [[texture(10)]], texture2d<float> _1221 [[texture(11)]], texture2d<float> _4271 [[texture(12)]], texture2d_array<float> _3957 [[texture(13)]], depth2d_array<float> _1794 [[texture(14)]], texture2d<float> _1678 [[texture(15)]], sampler _1031Smplr [[sampler(0)]], sampler _2236Smplr [[sampler(1)]], sampler _2247Smplr [[sampler(2)]], sampler _2258Smplr [[sampler(3)]], sampler _2269Smplr [[sampler(4)]], sampler _2280Smplr [[sampler(5)]], sampler _2287Smplr [[sampler(6)]], sampler _1486Smplr [[sampler(7)]], sampler _1501Smplr [[sampler(8)]], sampler _926Smplr [[sampler(9)]], sampler _1217Smplr [[sampler(10)]], sampler _1221Smplr [[sampler(11)]], sampler _4271Smplr [[sampler(12)]], sampler _3957Smplr [[sampler(13)]], sampler _1794Smplr [[sampler(14)]], sampler _1678Smplr [[sampler(15)]], float4 gl_FragCoord [[position]])
{
    main0_out out = {};
    _273 _3976 = {};
    _3976._m0 = in.m_3976_m0;
    _3976._m1 = in.m_3976_m1;
    _3976._m2 = in.m_3976_m2;
    _3976._m3 = in.m_3976_m3;
    _3976._m4 = in.m_3976_m4;
    _3976._m5 = in.m_3976_m5;
    _3976._m6 = in.m_3976_m6;
    _3976._m7 = in.m_3976_m7;
    _3976._m8 = in.m_3976_m8;
    _3976._m9 = in.m_3976_m9;
    _3976._m10 = in.m_3976_m10;
    _3976._m11 = in.m_3976_m11;
    do
    {
        out.m_3898 = gl_FragCoord.z;
        if (_354._m25 != 0)
        {
            out.m_3910 = float4(1.0);
            break;
        }
        bool _3915 = _1055._m14 == 0;
        bool _3923;
        if (_3915)
        {
            _3923 = (_1055._m7 & 24576) != 0;
        }
        else
        {
            _3923 = _3915;
        }
        bool _3930;
        if (_3923)
        {
            _3930 = (_1055._m7 & 112) == 0;
        }
        else
        {
            _3930 = _3923;
        }
        bool _3936;
        if (_3930)
        {
            _3936 = _3095._m2 >= 0;
        }
        else
        {
            _3936 = _3930;
        }
        if (_3936)
        {
            float2 _3947 = gl_FragCoord.xy / float2(_354._m0.zw);
            float2 _20054;
            if (_3095._m3 != 0)
            {
                float2 _17408 = _3947;
                _17408.x = 1.0 - _3947.x;
                _20054 = _17408;
            }
            else
            {
                _20054 = _3947;
            }
            float3 _3965 = float3(_20054, float(_3095._m2));
            out.m_3910 = float4(_3957.sample(_3957Smplr, _3965.xy, uint(rint(_3965.z))).xyz, 1.0);
            break;
        }
        float _4646;
        float3 _3981 = fast::normalize(-_3976._m2);
        float _3986 = length(_3976._m2);
        float2 _3993;
        _3993.x = _1031.calculate_clamped_lod(_1031Smplr, _3976._m6);
        _3993.y = _1031.calculate_unclamped_lod(_1031Smplr, _3976._m6);
        float2 _18095;
        do
        {
            _4646 = _1055._m12;
            if (_4646 == 0.0)
            {
                _18095 = _3976._m6;
                break;
            }
            float _4845 = 1.0 - fast::clamp((_3986 - _354._m17) * 0.001953125, 0.0, 1.0);
            if (_4845 <= 0.0)
            {
                _18095 = _3976._m6;
                break;
            }
            float3 _4678 = fast::normalize(_3981 * float3x3(_3976._m4, _3976._m5, _3976._m3));
            float2 _4691 = ((_4678.xy / float2(fast::max(_4678.z, 0.100000001490116119384765625))) * _4646) * _4646;
            float _4697 = length(_4691) / exp2(_3993.y);
            float _4701 = fast::clamp((_4697 - 0.5) * 0.666666686534881591796875, 0.0, 1.0) * _4845;
            if (_4701 <= 0.0)
            {
                _18095 = _3976._m6;
                break;
            }
            float _4721 = fast::clamp(ceil(((_4697 * _4701) * 2.0) * _354._m20), 1.0, 64.0 * _354._m20);
            float2 _4731 = (_4691 * _4701) * (float2(1.0) / float2(int3(_1031.get_width(), _1031.get_height(), _1031.get_array_size()).xy));
            float2 _4734 = _4731 / float2(_4721);
            float _4736 = 1.0 / _4721;
            float2 _4746 = _3976._m6 + (_4731 * (1.0 - _1055._m13));
            float3 _4870 = float3(_4746, 1.0);
            float _4863 = 1.0 - _1031.sample(_1031Smplr, _4870.xy, uint(rint(_4870.z)), level(_3993.y)).w;
            float _18081;
            float _18082;
            float _18085;
            float _18087;
            float2 _18091;
            float2 _18093;
            float2 _18093_copy;
            _18093 = _4746;
            _18091 = _4746;
            _18087 = 0.0;
            _18085 = _4863;
            _18082 = _4863;
            _18081 = 0.0;
            for (int _18080 = 0; (_18080 < int(_4721)) && (_18081 < _18082); )
            {
                float2 _4770 = _18093 - _4734;
                float3 _4888 = float3(_4770, 1.0);
                _18093_copy = _18093;
                _18093 = _4770;
                _18091 = _18093_copy;
                _18087 = _18081;
                _18085 = _18082;
                _18082 = 1.0 - _1031.sample(_1031Smplr, _4888.xy, uint(rint(_4888.z)), level(_3993.y)).w;
                _18081 += _4736;
                _18080++;
                continue;
            }
            float _18084;
            float _18086;
            float _18088;
            float _18089;
            float2 _18090;
            float2 _18092;
            _18092 = _18093;
            _18090 = _18091;
            _18089 = _18081;
            _18088 = _18082;
            _18086 = _18087;
            _18084 = _18085;
            for (int _18083 = 0; _18083 < _354._m22; )
            {
                float2 _4791 = _18090 + _18092;
                float2 _4792 = _4791 * 0.5;
                float _4795 = _18086 + _18089;
                float _4796 = _4795 * 0.5;
                float3 _4906 = float3(_4792, 1.0);
                float _4899 = 1.0 - _1031.sample(_1031Smplr, _4906.xy, uint(rint(_4906.z)), level(_3993.y)).w;
                bool _4803 = _4796 < _4899;
                bool2 _20528 = bool2(_4803);
                _18092 = select(_4792, _18092, _20528);
                _18090 = select(_18090, _4792, _20528);
                _18089 = _4803 ? _18089 : _4796;
                _18088 = _4803 ? _18088 : _4899;
                _18086 = _4803 ? _4796 : _18086;
                _18084 = _4803 ? _4899 : _18084;
                _18083++;
                continue;
            }
            float _4819 = _18084 - _18086;
            _18095 = mix(_18090, _18092, float2(fast::clamp(_4819 / fast::max(_4819 - (_18088 - _18089), 9.9999997473787516355514526367188e-06), 0.0, 1.0)));
            break;
        } while(false);
        if (_3915)
        {
            float3 _4916 = float3(_18095, 0.0);
            float4 _4917 = _1031.sample(_1031Smplr, _4916.xy, uint(rint(_4916.z)));
            if ((_1055._m7 & 1024) == 1024)
            {
                if (_4917.w < _1055._m8)
                {
                    discard_fragment();
                }
            }
            float4 _19227;
            if (_354._m26 == 2)
            {
                float3 _19225;
                do
                {
                    int3 _4977 = clamp(int3(floor(((_3976._m0 - _354._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_354._m5._m3.xyz) - int3(1));
                    int _5004 = (((((_4977.z * int(_354._m5._m3.y)) + _4977.y) * int(_354._m5._m3.x)) + _4977.x) * 2) + 1;
                    if (_1412._m0[_5004] < 3)
                    {
                        _19225 = float3(0.0, 0.20000000298023223876953125, 1.0);
                        break;
                    }
                    else
                    {
                        if (_1412._m0[_5004] < 6)
                        {
                            _19225 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                            break;
                        }
                        else
                        {
                            if (_1412._m0[_5004] < 9)
                            {
                                _19225 = float3(1.0, 0.60000002384185791015625, 0.0);
                                break;
                            }
                        }
                    }
                    _19225 = float3(1.0, 0.100000001490116119384765625, 0.0);
                    break;
                } while(false);
                float3 _4926 = _19225 * (0.5 + dot(_4917.xyz, float3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625)));
                float4 _17415 = _4917;
                _17415.x = _4926.x;
                _17415.y = _4926.y;
                _17415.z = _4926.z;
                _19227 = _17415;
            }
            else
            {
                _19227 = _4917;
            }
            out.m_3910 = _19227;
            out.m_3910 *= _3976._m8;
            float _5023 = _3986 - _354._m17;
            float _5025 = fast::clamp(_5023 * 0.0078125, 0.0, 1.0);
            float3 _19357;
            float3 _19358;
            float3 _19363;
            float4 _19378;
            float3 _19382;
            if (_5025 < 1.0)
            {
                float4 _19284;
                float3 _19285;
                if ((_1055._m14 & 131072) == 131072)
                {
                    _19285 = fast::normalize(_3976._m3);
                    _19284 = float4(_19227.xyz, powr(1.0 + _1055._m11, 4.0));
                }
                else
                {
                    float3 _5157 = float3(_18095, 1.0);
                    float4 _5158 = _1031.sample(_1031Smplr, _5157.xy, uint(rint(_5157.z)));
                    float3 _5168 = float3(_1055._m9, _1055._m9, 1.0);
                    float3 _5193 = float3(_18095, 2.0);
                    float4 _5194 = _1031.sample(_1031Smplr, _5193.xy, uint(rint(_5193.z)));
                    float3 _5199 = _5194.xyz * _1055._m10;
                    float4 _17421;
                    _17421.x = _5199.x;
                    _17421.y = _5199.y;
                    _17421.z = _5199.z;
                    float2 _5226;
                    _5226.x = _1031.calculate_clamped_lod(_1031Smplr, _18095);
                    _5226.y = _1031.calculate_unclamped_lod(_1031Smplr, _18095);
                    float _5248 = powr(1.0 + (_1055._m11 * _5194.w), 4.0);
                    float4 _19283;
                    if ((_1055._m7 & 65536) != int(0u))
                    {
                        float3 _5266 = _17421.xyz * powr((_5248 + 8.0) / (powr(1.0 + _1055._m11, 4.0) + 8.0), 0.4545454680919647216796875);
                        float4 _17428;
                        _17428.x = _5266.x;
                        _17428.y = _5266.y;
                        _17428.z = _5266.z;
                        _19283 = _17428;
                    }
                    else
                    {
                        _19283 = _17421;
                    }
                    float4 _17434 = _19283;
                    _17434.w = _5248 * fast::min(1.0 / (1.0 + (_5248 * ((1.0 / fast::clamp(length(((_1031.sample(_1031Smplr, _5157.xy, uint(rint(_5157.z)), level(0.0)).xyz * 2.0) - float3(1.0)) * _5168), 0.0, 1.0)) - 1.0))), 1.0 / (1.0 + (_5248 * ((1.0 / fast::clamp(length(((_1031.sample(_1031Smplr, _5157.xy, uint(rint(_5157.z)), level(fast::max(1.0, _5226.x))).xyz * 2.0) - float3(1.0)) * _5168), 0.0, 1.0)) - 1.0))));
                    _19285 = fast::normalize(float3x3(_3976._m4, _3976._m5, _3976._m3) * (((_5158.xyz * 2.0) - float3(1.0)) * _5168));
                    _19284 = _17434;
                }
                float3 _5325 = powr(fast::max(_19284.xyz, float3(0.0)), float3(2.2000000476837158203125));
                float4 _17436 = _19284;
                _17436.x = _5325.x;
                _17436.y = _5325.y;
                _17436.z = _5325.z;
                float _5333 = fract(sin(dot(_3976._m0, float3(12.98980045318603515625, 78.233001708984375, 45.16400146484375))) * 43758.546875) * 6.28318500518798828125;
                float _5037 = sin(_5333);
                float _5039 = cos(_5333);
                float3 _5448 = fast::normalize(_3976._m1);
                float _5469 = 0.5 * _5448.z;
                float4 _5507 = _1501.sample(_1501Smplr, _3976._m7);
                float4 _5514 = _1501.sample(_1501Smplr, _3976._m7);
                float _5479 = fast::max(0.25, _5507.y) * (1.0 - (_5514.x * _354._m16));
                float3 _19288;
                _19288 = float3(0.0);
                for (int _19287 = 0; _19287 < _354._m27; )
                {
                    float3 _5567 = (_354._m29[_19287]._m1.xyz * _354._m29[_19287]._m1.w) * _354._m13;
                    _19288 += (powr(fast::max(mix(float3(dot(_5567, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _5567, float3(_354._m14)), float3(0.0)), float3(2.2000000476837158203125)) * fast::max(_354._m29[_19287]._m0.z, 0.0));
                    _19287++;
                    continue;
                }
                float3 _5502 = (powr(fast::max((powr(float3(2.0) + _926.sample(_926Smplr, _5448, level(6.0)).xyz, float3(2.0)) * float3(_354._m12)) * _5479, float3(0.0)), float3(2.2000000476837158203125)) * mix(0.5, 1.0, 0.5 + _5469)) + (((_19288 * float3(0.1500000059604644775390625, 0.1599999964237213134765625, 0.0900000035762786865234375)) * powr(fast::max(float3(_5479), float3(0.0)), float3(2.2000000476837158203125))) * (0.5 - _5469));
                float3 _19300;
                float3 _19303;
                if (_354._m23 == 0)
                {
                    int3 _5608 = clamp(int3(floor(((_3976._m0 - _354._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_354._m5._m3.xyz) - int3(1));
                    int _5629 = ((((_5608.z * int(_354._m5._m3.y)) + _5608.y) * int(_354._m5._m3.x)) + _5608.x) * 2;
                    int _5635 = _5629 + 1;
                    float3 _19301;
                    float3 _19304;
                    _19304 = float3(0.0);
                    _19301 = float3(0.0);
                    float3 _20022;
                    float3 _20023;
                    for (int _19289 = 0; _19289 < _1412._m0[_5635]; _19304 = _20023, _19301 = _20022, _19289++)
                    {
                        int _5378 = _1412._m0[_5629] + _19289;
                        do
                        {
                            float3 _5675 = _3058._m1[_1429._m0[_5378]]._m0.xyz - _3976._m0;
                            float _5684 = fast::clamp(1.0 - (length(_5675) / _3058._m1[_1429._m0[_5378]]._m0.w), 0.0, 1.0);
                            if (_5684 <= 0.0)
                            {
                                _20023 = _19304;
                                _20022 = _19301;
                                break;
                            }
                            float3 _5698 = fast::normalize(_354._m2 * float4(_5675, 0.0)).xyz;
                            bool _5709 = _1055._m14 != 0;
                            float _5713 = dot(_5698, _19285);
                            float _19838;
                            if ((((_1055._m7 & 112) != int(0u)) || ((_1055._m7 & 8) != int(0u))) || _5709)
                            {
                                _19838 = abs(_5713);
                            }
                            else
                            {
                                _19838 = fast::max(0.0, _5713);
                            }
                            if ((_5684 * _19838) <= 0.0)
                            {
                                _20023 = _19304;
                                _20022 = _19301;
                                break;
                            }
                            float3 _5805 = (_3058._m1[_1429._m0[_5378]]._m1.xyz * _3058._m1[_1429._m0[_5378]]._m1.w) * _354._m13;
                            float3 _5818 = powr(fast::max(mix(float3(dot(_5805, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _5805, float3(_354._m14)) * _5684, float3(0.0)), float3(2.2000000476837158203125));
                            float _19896;
                            do
                            {
                                if (_3058._m1[_1429._m0[_5378]]._m2.x < 0.0)
                                {
                                    _19896 = 1.0;
                                    break;
                                }
                                float2 _5881 = float2(int2(_2236.get_width(), _2236.get_height()));
                                float2 _5888 = _3058._m1[_1429._m0[_5378]]._m2 / _5881;
                                float3 _5898 = _3976._m0 - _3058._m1[_1429._m0[_5378]]._m0.xyz;
                                float _5910 = ((_3058._m1[_1429._m0[_5378]]._m0.w * 3.0) * (length(_5898) / _3058._m1[_1429._m0[_5378]]._m0.w)) * 0.004999999888241291046142578125;
                                float3 _5932 = (_3976._m0 + ((_3976._m1 * _5910) * (1.0 - fast::max(dot(_3976._m1, fast::normalize(-_5898)), 0.0)))) - _3058._m1[_1429._m0[_5378]]._m0.xyz;
                                float _5938 = length(_5932) / _3058._m1[_1429._m0[_5378]]._m0.w;
                                float3 _6069 = abs(_5932);
                                float _6071 = _6069.x;
                                float _6073 = _6069.y;
                                bool _6074 = _6071 >= _6073;
                                bool _6082;
                                if (_6074)
                                {
                                    _6082 = _6071 >= _6069.z;
                                }
                                else
                                {
                                    _6082 = _6074;
                                }
                                int _19841;
                                if (_6082)
                                {
                                    _19841 = (_5932.x > 0.0) ? 0 : 1;
                                }
                                else
                                {
                                    bool _6108 = _6073 >= _6071;
                                    bool _6116;
                                    if (_6108)
                                    {
                                        _6116 = _6073 >= _6069.z;
                                    }
                                    else
                                    {
                                        _6116 = _6108;
                                    }
                                    int _19843;
                                    if (_6116)
                                    {
                                        _19843 = (_5932.y > 0.0) ? 2 : 3;
                                    }
                                    else
                                    {
                                        _19843 = (_5932.z > 0.0) ? 4 : 5;
                                    }
                                    _19841 = _19843;
                                }
                                float3 _19846;
                                float3 _19851;
                                if (_19841 == 0)
                                {
                                    _19851 = float3(0.0, -1.0, 0.0);
                                    _19846 = float3(0.0, 0.0, -1.0);
                                }
                                else
                                {
                                    float3 _19847;
                                    float3 _19852;
                                    if (_19841 == 1)
                                    {
                                        _19852 = float3(0.0, -1.0, 0.0);
                                        _19847 = float3(0.0, 0.0, 1.0);
                                    }
                                    else
                                    {
                                        float3 _19848;
                                        float3 _19853;
                                        if (_19841 == 2)
                                        {
                                            _19853 = float3(0.0, 0.0, 1.0);
                                            _19848 = float3(1.0, 0.0, 0.0);
                                        }
                                        else
                                        {
                                            bool _6180 = _19841 == 3;
                                            float3 _19849;
                                            if (_6180)
                                            {
                                                _19849 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                _19849 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_19841 == 4));
                                            }
                                            _19853 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_6180));
                                            _19848 = _19849;
                                        }
                                        _19852 = _19853;
                                        _19847 = _19848;
                                    }
                                    _19851 = _19852;
                                    _19846 = _19847;
                                }
                                float2 _5950 = float2(0.5) / _5881;
                                float2 _5953 = _5888 + _5950;
                                float2 _5959 = (_5888 + float2(0.03125)) - _5950;
                                float _5966 = _5684 * fast::clamp(1.0 - (_3986 * 0.00048828125), 0.0, 1.0);
                                int _19856;
                                if (_5966 > 0.300000011920928955078125)
                                {
                                    _19856 = 1;
                                }
                                else
                                {
                                    _19856 = (_5966 > 0.100000001490116119384765625) ? 2 : 4;
                                }
                                int _5979 = max(1, (_354._m18 / _19856));
                                float _19858;
                                _19858 = 0.0;
                                float _6053;
                                for (int _19857 = 0; _19857 < _5979; _19858 = _6053, _19857++)
                                {
                                    float3 _6025 = _5932 + (((_19846 * ((_5039 * _2503[_19857].x) - (_5037 * _2503[_19857].y))) - (_19851 * ((_5037 * _2503[_19857].x) + (_5039 * _2503[_19857].y)))) * _5910);
                                    float3 _6197 = abs(_6025);
                                    float _6199 = _6197.x;
                                    float _6201 = _6197.y;
                                    bool _6202 = _6199 >= _6201;
                                    bool _6210;
                                    if (_6202)
                                    {
                                        _6210 = _6199 >= _6197.z;
                                    }
                                    else
                                    {
                                        _6210 = _6202;
                                    }
                                    float _19859;
                                    float _19864;
                                    float _19869;
                                    int _19874;
                                    if (_6210)
                                    {
                                        bool _6216 = _6025.x > 0.0;
                                        float _19860;
                                        if (_6216)
                                        {
                                            _19860 = -_6025.z;
                                        }
                                        else
                                        {
                                            _19860 = _6025.z;
                                        }
                                        _19874 = _6216 ? 0 : 1;
                                        _19869 = _6199;
                                        _19864 = -_6025.y;
                                        _19859 = _19860;
                                    }
                                    else
                                    {
                                        bool _6236 = _6201 >= _6199;
                                        bool _6244;
                                        if (_6236)
                                        {
                                            _6244 = _6201 >= _6197.z;
                                        }
                                        else
                                        {
                                            _6244 = _6236;
                                        }
                                        float _19861;
                                        float _19866;
                                        float _19871;
                                        int _19876;
                                        if (_6244)
                                        {
                                            bool _6250 = _6025.y > 0.0;
                                            float _19867;
                                            if (_6250)
                                            {
                                                _19867 = _6025.z;
                                            }
                                            else
                                            {
                                                _19867 = -_6025.z;
                                            }
                                            _19876 = _6250 ? 2 : 3;
                                            _19871 = _6201;
                                            _19866 = _19867;
                                            _19861 = _6025.x;
                                        }
                                        else
                                        {
                                            bool _6268 = _6025.z > 0.0;
                                            float _19863;
                                            if (_6268)
                                            {
                                                _19863 = _6025.x;
                                            }
                                            else
                                            {
                                                _19863 = -_6025.x;
                                            }
                                            _19876 = _6268 ? 4 : 5;
                                            _19871 = _6197.z;
                                            _19866 = -_6025.y;
                                            _19861 = _19863;
                                        }
                                        _19874 = _19876;
                                        _19869 = _19871;
                                        _19864 = _19866;
                                        _19859 = _19861;
                                    }
                                    float2 _6293 = (float2(_19859, _19864) / float2(2.0 * _19869)) + float2(0.5);
                                    _6293.y = 1.0 - _6293.y;
                                    float3 _6049 = float3(fast::clamp(_5888 + (_6293 * float2(0.03125)), _5953, _5959), _5938);
                                    float _19879;
                                    do
                                    {
                                        if (_19874 == 0)
                                        {
                                            _19879 = _2236.sample_compare(_2236Smplr, _6049.xy, _5938);
                                            break;
                                        }
                                        else
                                        {
                                            if (_19874 == 1)
                                            {
                                                _19879 = _2247.sample_compare(_2247Smplr, _6049.xy, _5938);
                                                break;
                                            }
                                            else
                                            {
                                                if (_19874 == 2)
                                                {
                                                    _19879 = _2258.sample_compare(_2258Smplr, _6049.xy, _5938);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_19874 == 3)
                                                    {
                                                        _19879 = _2269.sample_compare(_2269Smplr, _6049.xy, _5938);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_19874 == 4)
                                                        {
                                                            _19879 = _2280.sample_compare(_2280Smplr, _6049.xy, _5938);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            _19879 = _2287.sample_compare(_2287Smplr, _6049.xy, _5938);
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
                                    _6053 = _19858 + _19879;
                                }
                                _19896 = _19858 / float(_5979);
                                break;
                            } while(false);
                            if (_19896 <= 0.0)
                            {
                                _20023 = _19304;
                                _20022 = _19301;
                                break;
                            }
                            bool _5746 = !_5709;
                            bool _5752;
                            if (_5746)
                            {
                                _5752 = _354._m19 != 0;
                            }
                            else
                            {
                                _5752 = _5746;
                            }
                            float _20009;
                            if (_5752)
                            {
                                float _19976;
                                do
                                {
                                    float3 _6387 = fast::normalize(float3(dot(_5698, _3976._m4), dot(_5698, _3976._m5), dot(_5698, _3976._m3)));
                                    float2 _6400 = ((_6387.xy / float2(fast::max(_6387.z, 0.100000001490116119384765625))) * _4646) * _4646;
                                    float _6406 = length(_6400) / exp2(_3993.y);
                                    float _6508 = fast::clamp((_6406 - 0.5) * 0.666666686534881591796875, 0.0, 1.0);
                                    if (_6508 <= 0.0)
                                    {
                                        _19976 = 1.0;
                                        break;
                                    }
                                    float3 _6515 = float3(_18095, 1.0);
                                    float4 _6517 = _1031.sample(_1031Smplr, _6515.xy, uint(rint(_6515.z)), level(_3993.y));
                                    float _6518 = _6517.w;
                                    float _6419 = 1.0 - _6518;
                                    float _6422 = _6508 * _6419;
                                    float _6439 = fast::clamp(ceil(((_6406 * _6422) * 2.0) * _354._m21), 1.0, 16.0 * _354._m21);
                                    float3 _6456 = float3((_6400 * _6422) * (float2(1.0) / float2(int3(_1031.get_width(), _1031.get_height(), _1031.get_array_size()).xy)), _6419) / float3(_6439);
                                    float _19971;
                                    float3 _19974;
                                    _19974 = float3(_18095, _6518);
                                    _19971 = 0.0;
                                    int _19970 = 0;
                                    for (;;)
                                    {
                                        bool _6468 = _19970 < int(_6439);
                                        bool _6474;
                                        if (_6468)
                                        {
                                            _6474 = (_19971 * 32.0) < 1.0;
                                        }
                                        else
                                        {
                                            _6474 = _6468;
                                        }
                                        if (_6474)
                                        {
                                            float3 _6478 = _19974 + _6456;
                                            float3 _6525 = float3(_6478.xy, 1.0);
                                            _19974 = _6478;
                                            _19971 = fast::max(_19971, _1031.sample(_1031Smplr, _6525.xy, uint(rint(_6525.z)), level(_3993.y)).w - _6478.z);
                                            _19970++;
                                            continue;
                                        }
                                        else
                                        {
                                            break;
                                        }
                                    }
                                    _19976 = fast::clamp(1.0 - (_19971 * 32.0), 0.0, 1.0);
                                    break;
                                } while(false);
                                float _5759 = _19896 * _19976;
                                if (_5759 <= 0.0)
                                {
                                    _20023 = _19304;
                                    _20022 = _19301;
                                    break;
                                }
                                _20009 = _5759;
                            }
                            else
                            {
                                _20009 = _19896;
                            }
                            _20023 = _19304 + ((_5818 * _19838) * _20009);
                            _20022 = _19301 + (((_5818 * _20009) * _17436.xyz) * powr(fast::max(0.0, dot(fast::normalize(_5698 + _3981), _19285)), _19284.w));
                            break;
                        } while(false);
                    }
                    _19303 = _19304;
                    _19300 = _19301;
                }
                else
                {
                    _19303 = float3(0.0);
                    _19300 = float3(0.0);
                }
                float3 _19299;
                float3 _19302;
                _19302 = _19303;
                _19299 = _19300;
                spvUnsafeArray<uint4, 4> _5346;
                float3 _20243;
                float3 _20244;
                for (int _19290 = 0; _19290 < _3088._m0; _19302 = _20244, _19299 = _20243, _19290++)
                {
                    _5346[0] = _3095._m1[0u];
                    _5346[1] = _3095._m1[1u];
                    _5346[2] = _3095._m1[2u];
                    _5346[3] = _3095._m1[3u];
                    if ((_5346[_19290 >> 7][(_19290 >> 5) & 3] & (1u << uint(_19290 & 31))) != 0u)
                    {
                        float3 _19805;
                        float3 _19806;
                        do
                        {
                            float3 _6601 = _3088._m1[_19290]._m0.xyz - _3976._m0;
                            float _6610 = fast::clamp(1.0 - (length(_6601) / _3088._m1[_19290]._m0.w), 0.0, 1.0);
                            if (_6610 <= 0.0)
                            {
                                _19806 = _19302;
                                _19805 = _19299;
                                break;
                            }
                            float3 _6624 = fast::normalize(_354._m2 * float4(_6601, 0.0)).xyz;
                            bool _6635 = _1055._m14 != 0;
                            float _6639 = dot(_6624, _19285);
                            float _19621;
                            if ((((_1055._m7 & 112) != int(0u)) || ((_1055._m7 & 8) != int(0u))) || _6635)
                            {
                                _19621 = abs(_6639);
                            }
                            else
                            {
                                _19621 = fast::max(0.0, _6639);
                            }
                            if ((_6610 * _19621) <= 0.0)
                            {
                                _19806 = _19302;
                                _19805 = _19299;
                                break;
                            }
                            float3 _6731 = (_3088._m1[_19290]._m1.xyz * _3088._m1[_19290]._m1.w) * _354._m13;
                            float3 _6744 = powr(fast::max(mix(float3(dot(_6731, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _6731, float3(_354._m14)) * _6610, float3(0.0)), float3(2.2000000476837158203125));
                            float _19679;
                            do
                            {
                                if (_3088._m1[_19290]._m2.x < 0.0)
                                {
                                    _19679 = 1.0;
                                    break;
                                }
                                float2 _6807 = float2(int2(_2236.get_width(), _2236.get_height()));
                                float2 _6814 = _3088._m1[_19290]._m2 / _6807;
                                float3 _6824 = _3976._m0 - _3088._m1[_19290]._m0.xyz;
                                float _6836 = ((_3088._m1[_19290]._m0.w * 3.0) * (length(_6824) / _3088._m1[_19290]._m0.w)) * 0.004999999888241291046142578125;
                                float3 _6858 = (_3976._m0 + ((_3976._m1 * _6836) * (1.0 - fast::max(dot(_3976._m1, fast::normalize(-_6824)), 0.0)))) - _3088._m1[_19290]._m0.xyz;
                                float _6864 = length(_6858) / _3088._m1[_19290]._m0.w;
                                float3 _6995 = abs(_6858);
                                float _6997 = _6995.x;
                                float _6999 = _6995.y;
                                bool _7000 = _6997 >= _6999;
                                bool _7008;
                                if (_7000)
                                {
                                    _7008 = _6997 >= _6995.z;
                                }
                                else
                                {
                                    _7008 = _7000;
                                }
                                int _19624;
                                if (_7008)
                                {
                                    _19624 = (_6858.x > 0.0) ? 0 : 1;
                                }
                                else
                                {
                                    bool _7034 = _6999 >= _6997;
                                    bool _7042;
                                    if (_7034)
                                    {
                                        _7042 = _6999 >= _6995.z;
                                    }
                                    else
                                    {
                                        _7042 = _7034;
                                    }
                                    int _19626;
                                    if (_7042)
                                    {
                                        _19626 = (_6858.y > 0.0) ? 2 : 3;
                                    }
                                    else
                                    {
                                        _19626 = (_6858.z > 0.0) ? 4 : 5;
                                    }
                                    _19624 = _19626;
                                }
                                float3 _19629;
                                float3 _19634;
                                if (_19624 == 0)
                                {
                                    _19634 = float3(0.0, -1.0, 0.0);
                                    _19629 = float3(0.0, 0.0, -1.0);
                                }
                                else
                                {
                                    float3 _19630;
                                    float3 _19635;
                                    if (_19624 == 1)
                                    {
                                        _19635 = float3(0.0, -1.0, 0.0);
                                        _19630 = float3(0.0, 0.0, 1.0);
                                    }
                                    else
                                    {
                                        float3 _19631;
                                        float3 _19636;
                                        if (_19624 == 2)
                                        {
                                            _19636 = float3(0.0, 0.0, 1.0);
                                            _19631 = float3(1.0, 0.0, 0.0);
                                        }
                                        else
                                        {
                                            bool _7106 = _19624 == 3;
                                            float3 _19632;
                                            if (_7106)
                                            {
                                                _19632 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                _19632 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_19624 == 4));
                                            }
                                            _19636 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_7106));
                                            _19631 = _19632;
                                        }
                                        _19635 = _19636;
                                        _19630 = _19631;
                                    }
                                    _19634 = _19635;
                                    _19629 = _19630;
                                }
                                float2 _6876 = float2(0.5) / _6807;
                                float2 _6879 = _6814 + _6876;
                                float2 _6885 = (_6814 + float2(0.03125)) - _6876;
                                float _6892 = _6610 * fast::clamp(1.0 - (_3986 * 0.00048828125), 0.0, 1.0);
                                int _19639;
                                if (_6892 > 0.300000011920928955078125)
                                {
                                    _19639 = 1;
                                }
                                else
                                {
                                    _19639 = (_6892 > 0.100000001490116119384765625) ? 2 : 4;
                                }
                                int _6905 = max(1, (_354._m18 / _19639));
                                float _19641;
                                _19641 = 0.0;
                                float _6979;
                                for (int _19640 = 0; _19640 < _6905; _19641 = _6979, _19640++)
                                {
                                    float3 _6951 = _6858 + (((_19629 * ((_5039 * _2503[_19640].x) - (_5037 * _2503[_19640].y))) - (_19634 * ((_5037 * _2503[_19640].x) + (_5039 * _2503[_19640].y)))) * _6836);
                                    float3 _7123 = abs(_6951);
                                    float _7125 = _7123.x;
                                    float _7127 = _7123.y;
                                    bool _7128 = _7125 >= _7127;
                                    bool _7136;
                                    if (_7128)
                                    {
                                        _7136 = _7125 >= _7123.z;
                                    }
                                    else
                                    {
                                        _7136 = _7128;
                                    }
                                    float _19642;
                                    float _19647;
                                    float _19652;
                                    int _19657;
                                    if (_7136)
                                    {
                                        bool _7142 = _6951.x > 0.0;
                                        float _19643;
                                        if (_7142)
                                        {
                                            _19643 = -_6951.z;
                                        }
                                        else
                                        {
                                            _19643 = _6951.z;
                                        }
                                        _19657 = _7142 ? 0 : 1;
                                        _19652 = _7125;
                                        _19647 = -_6951.y;
                                        _19642 = _19643;
                                    }
                                    else
                                    {
                                        bool _7162 = _7127 >= _7125;
                                        bool _7170;
                                        if (_7162)
                                        {
                                            _7170 = _7127 >= _7123.z;
                                        }
                                        else
                                        {
                                            _7170 = _7162;
                                        }
                                        float _19644;
                                        float _19649;
                                        float _19654;
                                        int _19659;
                                        if (_7170)
                                        {
                                            bool _7176 = _6951.y > 0.0;
                                            float _19650;
                                            if (_7176)
                                            {
                                                _19650 = _6951.z;
                                            }
                                            else
                                            {
                                                _19650 = -_6951.z;
                                            }
                                            _19659 = _7176 ? 2 : 3;
                                            _19654 = _7127;
                                            _19649 = _19650;
                                            _19644 = _6951.x;
                                        }
                                        else
                                        {
                                            bool _7194 = _6951.z > 0.0;
                                            float _19646;
                                            if (_7194)
                                            {
                                                _19646 = _6951.x;
                                            }
                                            else
                                            {
                                                _19646 = -_6951.x;
                                            }
                                            _19659 = _7194 ? 4 : 5;
                                            _19654 = _7123.z;
                                            _19649 = -_6951.y;
                                            _19644 = _19646;
                                        }
                                        _19657 = _19659;
                                        _19652 = _19654;
                                        _19647 = _19649;
                                        _19642 = _19644;
                                    }
                                    float2 _7219 = (float2(_19642, _19647) / float2(2.0 * _19652)) + float2(0.5);
                                    _7219.y = 1.0 - _7219.y;
                                    float3 _6975 = float3(fast::clamp(_6814 + (_7219 * float2(0.03125)), _6879, _6885), _6864);
                                    float _19662;
                                    do
                                    {
                                        if (_19657 == 0)
                                        {
                                            _19662 = _2236.sample_compare(_2236Smplr, _6975.xy, _6864);
                                            break;
                                        }
                                        else
                                        {
                                            if (_19657 == 1)
                                            {
                                                _19662 = _2247.sample_compare(_2247Smplr, _6975.xy, _6864);
                                                break;
                                            }
                                            else
                                            {
                                                if (_19657 == 2)
                                                {
                                                    _19662 = _2258.sample_compare(_2258Smplr, _6975.xy, _6864);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_19657 == 3)
                                                    {
                                                        _19662 = _2269.sample_compare(_2269Smplr, _6975.xy, _6864);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_19657 == 4)
                                                        {
                                                            _19662 = _2280.sample_compare(_2280Smplr, _6975.xy, _6864);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            _19662 = _2287.sample_compare(_2287Smplr, _6975.xy, _6864);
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
                                    _6979 = _19641 + _19662;
                                }
                                _19679 = _19641 / float(_6905);
                                break;
                            } while(false);
                            if (_19679 <= 0.0)
                            {
                                _19806 = _19302;
                                _19805 = _19299;
                                break;
                            }
                            bool _6672 = !_6635;
                            bool _6678;
                            if (_6672)
                            {
                                _6678 = _354._m19 != 0;
                            }
                            else
                            {
                                _6678 = _6672;
                            }
                            float _19792;
                            if (_6678)
                            {
                                float _19759;
                                do
                                {
                                    float3 _7313 = fast::normalize(float3(dot(_6624, _3976._m4), dot(_6624, _3976._m5), dot(_6624, _3976._m3)));
                                    float2 _7326 = ((_7313.xy / float2(fast::max(_7313.z, 0.100000001490116119384765625))) * _4646) * _4646;
                                    float _7332 = length(_7326) / exp2(_3993.y);
                                    float _7434 = fast::clamp((_7332 - 0.5) * 0.666666686534881591796875, 0.0, 1.0);
                                    if (_7434 <= 0.0)
                                    {
                                        _19759 = 1.0;
                                        break;
                                    }
                                    float3 _7441 = float3(_18095, 1.0);
                                    float4 _7443 = _1031.sample(_1031Smplr, _7441.xy, uint(rint(_7441.z)), level(_3993.y));
                                    float _7444 = _7443.w;
                                    float _7345 = 1.0 - _7444;
                                    float _7348 = _7434 * _7345;
                                    float _7365 = fast::clamp(ceil(((_7332 * _7348) * 2.0) * _354._m21), 1.0, 16.0 * _354._m21);
                                    float3 _7382 = float3((_7326 * _7348) * (float2(1.0) / float2(int3(_1031.get_width(), _1031.get_height(), _1031.get_array_size()).xy)), _7345) / float3(_7365);
                                    float _19754;
                                    float3 _19757;
                                    _19757 = float3(_18095, _7444);
                                    _19754 = 0.0;
                                    int _19753 = 0;
                                    for (;;)
                                    {
                                        bool _7394 = _19753 < int(_7365);
                                        bool _7400;
                                        if (_7394)
                                        {
                                            _7400 = (_19754 * 32.0) < 1.0;
                                        }
                                        else
                                        {
                                            _7400 = _7394;
                                        }
                                        if (_7400)
                                        {
                                            float3 _7404 = _19757 + _7382;
                                            float3 _7451 = float3(_7404.xy, 1.0);
                                            _19757 = _7404;
                                            _19754 = fast::max(_19754, _1031.sample(_1031Smplr, _7451.xy, uint(rint(_7451.z)), level(_3993.y)).w - _7404.z);
                                            _19753++;
                                            continue;
                                        }
                                        else
                                        {
                                            break;
                                        }
                                    }
                                    _19759 = fast::clamp(1.0 - (_19754 * 32.0), 0.0, 1.0);
                                    break;
                                } while(false);
                                float _6685 = _19679 * _19759;
                                if (_6685 <= 0.0)
                                {
                                    _19806 = _19302;
                                    _19805 = _19299;
                                    break;
                                }
                                _19792 = _6685;
                            }
                            else
                            {
                                _19792 = _19679;
                            }
                            _19806 = _19302 + ((_6744 * _19621) * _19792);
                            _19805 = _19299 + (((_6744 * _19792) * _17436.xyz) * powr(fast::max(0.0, dot(fast::normalize(_6624 + _3981), _19285)), _19284.w));
                            break;
                        } while(false);
                        _20244 = _19806;
                        _20243 = _19805;
                    }
                    else
                    {
                        _20244 = _19302;
                        _20243 = _19299;
                    }
                }
                float3 _19353;
                do
                {
                    float4 _7574 = _1486.sample(_1486Smplr, _3976._m7);
                    float3 _7582 = ((_7574.xyz * 2.0) - float3(1.0)) * _354._m15;
                    float _7500 = length(_7582);
                    if (_7500 == 0.0)
                    {
                        _19353 = _19302;
                        break;
                    }
                    float _7526 = _7500 * ((dot(_3976._m3, fast::normalize(float3x3(_354._m2[0].xyz, _354._m2[1].xyz, _354._m2[2].xyz) * _7582)) < (-0.25)) ? 0.25 : 1.0);
                    if (_7526 == 0.0)
                    {
                        _19353 = _19302;
                        break;
                    }
                    float3 _7542 = (_3976._m0 * 0.0500000007450580596923828125) + float3(float(_354._m11) * 0.0005000000237487256526947021484375);
                    float3 _7597 = floor(_7542);
                    float3 _7600 = _7542 - _7597;
                    float3 _7608 = (_7600 * _7600) * (float3(3.0) - (_7600 * 2.0));
                    float3 _7682 = fract(_7597 * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _7691 = _7682 + float3(dot(_7682, _7682.yxz + float3(19.1900005340576171875)));
                    float _7693 = _7691.x;
                    float _7695 = _7691.y;
                    float _7698 = _7691.z;
                    float3 _7725 = fract((_7597 + float3(1.0, 0.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _7734 = _7725 + float3(dot(_7725, _7725.yxz + float3(19.1900005340576171875)));
                    float _7736 = _7734.x;
                    float _7738 = _7734.y;
                    float _7741 = _7734.z;
                    float _7622 = _7608.x;
                    float3 _7768 = fract((_7597 + float3(0.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _7777 = _7768 + float3(dot(_7768, _7768.yxz + float3(19.1900005340576171875)));
                    float _7779 = _7777.x;
                    float _7781 = _7777.y;
                    float _7784 = _7777.z;
                    float3 _7811 = fract((_7597 + float3(1.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _7820 = _7811 + float3(dot(_7811, _7811.yxz + float3(19.1900005340576171875)));
                    float _7822 = _7820.x;
                    float _7824 = _7820.y;
                    float _7827 = _7820.z;
                    float _7640 = _7608.z;
                    float3 _7854 = fract((_7597 + float3(0.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _7863 = _7854 + float3(dot(_7854, _7854.yxz + float3(19.1900005340576171875)));
                    float _7865 = _7863.x;
                    float _7867 = _7863.y;
                    float _7870 = _7863.z;
                    float3 _7897 = fract((_7597 + float3(1.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _7906 = _7897 + float3(dot(_7897, _7897.yxz + float3(19.1900005340576171875)));
                    float _7908 = _7906.x;
                    float _7910 = _7906.y;
                    float _7913 = _7906.z;
                    float3 _7940 = fract((_7597 + float3(0.0, 1.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _7949 = _7940 + float3(dot(_7940, _7940.yxz + float3(19.1900005340576171875)));
                    float _7951 = _7949.x;
                    float _7953 = _7949.y;
                    float _7956 = _7949.z;
                    float3 _7983 = fract((_7597 + float3(1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _7992 = _7983 + float3(dot(_7983, _7983.yxz + float3(19.1900005340576171875)));
                    float _7994 = _7992.x;
                    float _7996 = _7992.y;
                    float _7999 = _7992.z;
                    float _7677 = mix(mix(mix(dot(_7600, float3(-1.0) + (fract(float3((_7693 + _7695) * _7698, (_7693 + _7698) * _7695, (_7695 + _7698) * _7693)) * 2.0)), dot(_7600 - float3(1.0, 0.0, 0.0), float3(-1.0) + (fract(float3((_7736 + _7738) * _7741, (_7736 + _7741) * _7738, (_7738 + _7741) * _7736)) * 2.0)), _7622), mix(dot(_7600 - float3(0.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_7779 + _7781) * _7784, (_7779 + _7784) * _7781, (_7781 + _7784) * _7779)) * 2.0)), dot(_7600 - float3(1.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_7822 + _7824) * _7827, (_7822 + _7827) * _7824, (_7824 + _7827) * _7822)) * 2.0)), _7622), _7640), mix(mix(dot(_7600 - float3(0.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_7865 + _7867) * _7870, (_7865 + _7870) * _7867, (_7867 + _7870) * _7865)) * 2.0)), dot(_7600 - float3(1.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_7908 + _7910) * _7913, (_7908 + _7913) * _7910, (_7910 + _7913) * _7908)) * 2.0)), _7622), mix(dot(_7600 - float3(0.0, 1.0, 1.0), float3(-1.0) + (fract(float3((_7951 + _7953) * _7956, (_7951 + _7956) * _7953, (_7953 + _7956) * _7951)) * 2.0)), dot(_7600 - float3(1.0), float3(-1.0) + (fract(float3((_7994 + _7996) * _7999, (_7994 + _7999) * _7996, (_7996 + _7999) * _7994)) * 2.0)), _7622), _7640), _7608.y);
                    _19353 = _19302 + fast::max(float3(0.0), ((_5502 + _19302) * _7526) * fast::clamp(powr(1.019999980926513671875 - abs(_7677), 5.0), 0.0, 1.0));
                    break;
                } while(false);
                bool _8049 = (_1055._m7 & 112) != int(0u);
                bool _8053 = (_1055._m7 & 8) != int(0u);
                bool _8056 = _1055._m14 != 0;
                float _8194 = 1.0 - fast::clamp(_5023 * 0.001953125, 0.0, 1.0);
                float3 _19355;
                float3 _19356;
                _19356 = _19353;
                _19355 = _19299;
                float3 _20257;
                float3 _20258;
                float _20413;
                float _19494;
                for (int _19354 = 0; _19354 < _354._m27; _19494 = _20413, _19356 = _20258, _19355 = _20257, _19354++)
                {
                    float3 _8078 = fast::normalize(_354._m2 * float4(_354._m29[_19354]._m0.xyz, 0.0)).xyz;
                    float _8082 = dot(_8078, _19285);
                    float _19462;
                    if ((_8049 || _8053) || _8056)
                    {
                        _19462 = abs(_8082);
                    }
                    else
                    {
                        _19462 = fast::max(0.0, _8082);
                    }
                    if (_19462 <= 0.0)
                    {
                        _20413 = _19494;
                        _20258 = _19356;
                        _20257 = _19355;
                        continue;
                    }
                    float _19513;
                    if (_354._m29[_19354]._m5 > 0.0)
                    {
                        float _8238 = mix(1.0, _1678.sample(_1678Smplr, (((_3976._m0.xy + (_354._m41.xy * (_354._m41.z - _3976._m0.z))) - _354._m40.xy) * _354._m40.zw), level(0.0)).x, _354._m29[_19354]._m5 * fast::clamp(1.0 - ((_3976._m0.z - _354._m41.z) * _354._m41.w), 0.0, 1.0));
                        if (_8238 <= 0.0)
                        {
                            _20413 = _19494;
                            _20258 = _19356;
                            _20257 = _19355;
                            continue;
                        }
                        _19513 = _8238;
                    }
                    else
                    {
                        _19513 = 1.0;
                    }
                    float _19489;
                    do
                    {
                        if (_354._m29[_19354]._m3 == 0)
                        {
                            _19489 = 1.0;
                            break;
                        }
                        float2 _8290 = float2(1.0) / float2(int3(_1794.get_width(), _1794.get_height(), _1794.get_array_size()).xy);
                        bool _19481;
                        float _19490;
                        int _19465 = 0;
                        for (;;)
                        {
                            if (_19465 < _354._m29[_19354]._m3)
                            {
                                int _8373 = _19465 / 4;
                                int _8375 = spvSMod(_19465, 4);
                                float4 _8391 = _354._m29[_19354]._m7[_19465] * float4(_3976._m0 + (_5448 * _354._m29[_19354]._m2[_8373][_8375]), 1.0);
                                float _8394 = _8391.x * 0.5;
                                float _8395 = _8394 + 0.5;
                                float _8398 = _8391.y * 0.5;
                                float _8399 = 0.5 - _8398;
                                float _8401 = _8391.z;
                                float3 _8402 = float3(_8395, _8399, _8401);
                                float _8418 = _8290.x * 2.0;
                                float _8419 = fast::min(fast::min(_8395, _8399), fast::min(0.5 - _8394, _8398 + 0.5)) - _8418;
                                if ((isunordered(_8419, 0.0) || _8419 < 0.0))
                                {
                                    _19465++;
                                    continue;
                                }
                                float _8467 = float(_354._m29[_19354]._m4 + _19465);
                                int _19466;
                                float _19467;
                                _19467 = 0.0;
                                _19466 = -1;
                                float _19488;
                                for (; _19466 <= 1; _19467 = _19488, _19466++)
                                {
                                    _19488 = _19467;
                                    for (int _19486 = -1; _19486 <= 1; )
                                    {
                                        float4 _8494 = float4(_8402.xy + (float2(float(_19466), float(_19486)) * _8290), _8467, _8401);
                                        _19488 += _1794.sample_compare(_1794Smplr, _8494.xy, uint(rint(_8494.z)), _8401);
                                        _19486++;
                                        continue;
                                    }
                                }
                                float _8508 = _19467 * 0.111111111938953399658203125;
                                int _8439 = _19465 + 1;
                                bool _8445 = _354._m29[_19354]._m6 > 0.0;
                                float _19468;
                                if ((_8439 == _354._m29[_19354]._m3) && _8445)
                                {
                                    _19468 = mix(1.0, _8508, fast::clamp(_8419 / _354._m29[_19354]._m6, 0.0, 1.0));
                                }
                                else
                                {
                                    _19468 = _8508;
                                }
                                float _8315 = _8419 * 10.0;
                                bool _8317 = _8315 < 1.0;
                                bool _8324;
                                if (_8317)
                                {
                                    _8324 = _8439 < _354._m29[_19354]._m3;
                                }
                                else
                                {
                                    _8324 = _8317;
                                }
                                float _19478;
                                if (_8324)
                                {
                                    float4 _8533 = _354._m29[_19354]._m7[_8439] * float4(_3976._m0 + (_5448 * _354._m29[_19354]._m2[_8439 / 4][spvSMod(_8439, 4)]), 1.0);
                                    float _8536 = _8533.x * 0.5;
                                    float _8537 = _8536 + 0.5;
                                    float _8540 = _8533.y * 0.5;
                                    float _8541 = 0.5 - _8540;
                                    float _8543 = _8533.z;
                                    float3 _8544 = float3(_8537, _8541, _8543);
                                    float _8561 = fast::min(fast::min(_8537, _8541), fast::min(0.5 - _8536, _8540 + 0.5)) - _8418;
                                    float _19479;
                                    if (_8561 >= 0.0)
                                    {
                                        float _8609 = float(_354._m29[_19354]._m4 + _8439);
                                        int _19473;
                                        float _19474;
                                        _19474 = 0.0;
                                        _19473 = -1;
                                        float _19485;
                                        for (; _19473 <= 1; _19474 = _19485, _19473++)
                                        {
                                            _19485 = _19474;
                                            for (int _19483 = -1; _19483 <= 1; )
                                            {
                                                float4 _8636 = float4(_8544.xy + (float2(float(_19473), float(_19483)) * _8290), _8609, _8543);
                                                _19485 += _1794.sample_compare(_1794Smplr, _8636.xy, uint(rint(_8636.z)), _8543);
                                                _19483++;
                                                continue;
                                            }
                                        }
                                        float _8650 = _19474 * 0.111111111938953399658203125;
                                        float _19475;
                                        if (((_19465 + 2) == _354._m29[_19354]._m3) && _8445)
                                        {
                                            _19475 = mix(1.0, _8650, fast::clamp(_8561 / _354._m29[_19354]._m6, 0.0, 1.0));
                                        }
                                        else
                                        {
                                            _19475 = _8650;
                                        }
                                        _19479 = mix(_19475, _19468, _8315);
                                    }
                                    else
                                    {
                                        float _19480;
                                        if (_8445)
                                        {
                                            _19480 = mix(1.0, _19468, _8315);
                                        }
                                        else
                                        {
                                            _19480 = _19468;
                                        }
                                        _19479 = _19480;
                                    }
                                    _19478 = _19479;
                                }
                                else
                                {
                                    _19478 = _19468;
                                }
                                _19490 = _19478;
                                _19481 = true;
                                break;
                            }
                            else
                            {
                                _19490 = _19494;
                                _19481 = false;
                                break;
                            }
                        }
                        if (_19481)
                        {
                            _19489 = _19490;
                            break;
                        }
                        _19489 = 1.0;
                        break;
                    } while(false);
                    float _8124 = _19513 * _19489;
                    if (_8124 <= 0.0)
                    {
                        _20413 = _19489;
                        _20258 = _19356;
                        _20257 = _19355;
                        continue;
                    }
                    bool _8130 = !_8056;
                    bool _8136;
                    if (_8130)
                    {
                        _8136 = _354._m19 != 0;
                    }
                    else
                    {
                        _8136 = _8130;
                    }
                    bool _8142;
                    if (_8136)
                    {
                        _8142 = _4646 != 0.0;
                    }
                    else
                    {
                        _8142 = _8136;
                    }
                    float _19611;
                    if (_8142 && (_8194 > 0.0))
                    {
                        float _19566;
                        do
                        {
                            float3 _8688 = fast::normalize(float3(dot(_8078, _3976._m4), dot(_8078, _3976._m5), dot(_8078, _3976._m3)));
                            float2 _8701 = ((_8688.xy / float2(fast::max(_8688.z, 0.100000001490116119384765625))) * _4646) * _4646;
                            float _8707 = length(_8701) / exp2(_3993.y);
                            float _8809 = fast::clamp((_8707 - 0.5) * 0.666666686534881591796875, 0.0, 1.0);
                            if (_8809 <= 0.0)
                            {
                                _19566 = 1.0;
                                break;
                            }
                            float3 _8816 = float3(_18095, 1.0);
                            float4 _8818 = _1031.sample(_1031Smplr, _8816.xy, uint(rint(_8816.z)), level(_3993.y));
                            float _8819 = _8818.w;
                            float _8720 = 1.0 - _8819;
                            float _8723 = _8809 * _8720;
                            float _8740 = fast::clamp(ceil(((_8707 * _8723) * 2.0) * _354._m21), 1.0, 16.0 * _354._m21);
                            float3 _8757 = float3((_8701 * _8723) * (float2(1.0) / float2(int3(_1031.get_width(), _1031.get_height(), _1031.get_array_size()).xy)), _8720) / float3(_8740);
                            float _19561;
                            float3 _19564;
                            _19564 = float3(_18095, _8819);
                            _19561 = 0.0;
                            int _19560 = 0;
                            for (;;)
                            {
                                bool _8769 = _19560 < int(_8740);
                                bool _8775;
                                if (_8769)
                                {
                                    _8775 = (_19561 * 32.0) < 1.0;
                                }
                                else
                                {
                                    _8775 = _8769;
                                }
                                if (_8775)
                                {
                                    float3 _8779 = _19564 + _8757;
                                    float3 _8826 = float3(_8779.xy, 1.0);
                                    _19564 = _8779;
                                    _19561 = fast::max(_19561, _1031.sample(_1031Smplr, _8826.xy, uint(rint(_8826.z)), level(_3993.y)).w - _8779.z);
                                    _19560++;
                                    continue;
                                }
                                else
                                {
                                    break;
                                }
                            }
                            _19566 = fast::clamp(1.0 - (_19561 * 32.0), 0.0, 1.0);
                            break;
                        } while(false);
                        float _8154 = _8124 * mix(1.0, _19566, _8194);
                        if (_8154 <= 0.0)
                        {
                            _20413 = _19489;
                            _20258 = _19356;
                            _20257 = _19355;
                            continue;
                        }
                        _19611 = _8154;
                    }
                    else
                    {
                        _19611 = _8124;
                    }
                    float3 _8849 = (_354._m29[_19354]._m1.xyz * _354._m29[_19354]._m1.w) * _354._m13;
                    float3 _8862 = powr(fast::max(mix(float3(dot(_8849, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _8849, float3(_354._m14)), float3(0.0)), float3(2.2000000476837158203125));
                    _20413 = _19489;
                    _20258 = _19356 + ((_8862 * _19462) * _19611);
                    _20257 = _19355 + (((_8862 * _19611) * _17436.xyz) * powr(fast::max(0.0, dot(fast::normalize(_8078 + _3981), _19285)), _19284.w));
                }
                _19382 = _19285;
                _19378 = _17436;
                _19363 = _19355;
                _19358 = _19356;
                _19357 = _5502;
            }
            else
            {
                _19382 = _18047;
                _19378 = _18057;
                _19363 = float3(0.0);
                _19358 = float3(0.0);
                _19357 = float3(0.0);
            }
            float3 _19372;
            float3 _19373;
            float3 _19374;
            if (_5025 > 0.0)
            {
                float3 _5063 = float3(_5025);
                bool _8914;
                if (_3915)
                {
                    _8914 = (_1055._m7 & 120) == 0;
                }
                else
                {
                    _8914 = _3915;
                }
                float3 _8917 = fast::normalize(_3976._m1);
                float3 _19360;
                _19360 = float3(0.0);
                float3 _20259;
                for (int _19359 = 0; _19359 < _354._m27; _19360 = _20259, _19359++)
                {
                    float _8930 = dot(_354._m29[_19359]._m0.xyz, _8917);
                    float _19440;
                    if (_8914)
                    {
                        _19440 = fast::max(0.0, _8930);
                    }
                    else
                    {
                        _19440 = abs(_8930);
                    }
                    if (_19440 <= 0.0)
                    {
                        _20259 = _19360;
                        continue;
                    }
                    float _19442;
                    if (_354._m29[_19359]._m5 > 0.0)
                    {
                        _19442 = mix(1.0, _1678.sample(_1678Smplr, (((_3976._m0.xy + (_354._m41.xy * (_354._m41.z - _3976._m0.z))) - _354._m40.xy) * _354._m40.zw), level(0.0)).x, _354._m29[_19359]._m5 * fast::clamp(1.0 - ((_3976._m0.z - _354._m41.z) * _354._m41.w), 0.0, 1.0));
                    }
                    else
                    {
                        _19442 = 1.0;
                    }
                    float _19455;
                    if (_19442 > 0.0)
                    {
                        float _19445;
                        do
                        {
                            int _9046 = _354._m29[_19359]._m3 - 1;
                            if (_9046 < 0)
                            {
                                _19445 = 1.0;
                                break;
                            }
                            float4 _9127 = _354._m29[_19359]._m7[_9046] * float4(_3976._m0 + (_8917 * _354._m29[_19359]._m2[_9046 / 4][spvSMod(_9046, 4)]), 1.0);
                            float _9130 = _9127.x * 0.5;
                            float _9131 = _9130 + 0.5;
                            float _9134 = _9127.y * 0.5;
                            float _9135 = 0.5 - _9134;
                            float _9137 = _9127.z;
                            float _9155 = fast::min(fast::min(_9131, _9135), fast::min(0.5 - _9130, _9134 + 0.5)) - ((float2(1.0) / float2(int3(_1794.get_width(), _1794.get_height(), _1794.get_array_size()).xy)).x * 2.0);
                            if ((isunordered(_9155, 0.0) || _9155 < 0.0))
                            {
                                _19445 = 1.0;
                                break;
                            }
                            float4 _9082 = float4(_9131, _9135, float(_354._m29[_19359]._m4 + _9046), _9137);
                            float _9084 = _1794.sample_compare(_1794Smplr, _9082.xy, uint(rint(_9082.z)), _9137);
                            float _19444;
                            if (_354._m29[_19359]._m6 > 0.0)
                            {
                                _19444 = mix(1.0, _9084, fast::clamp(_9155 / _354._m29[_19359]._m6, 0.0, 1.0));
                            }
                            else
                            {
                                _19444 = _9084;
                            }
                            _19445 = _19444;
                            break;
                        } while(false);
                        _19455 = _19442 * _19445;
                    }
                    else
                    {
                        _19455 = _19442;
                    }
                    float3 _9177 = (_354._m29[_19359]._m1.xyz * _354._m29[_19359]._m1.w) * _354._m13;
                    _20259 = _19360 + ((powr(fast::max(mix(float3(dot(_9177, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _9177, float3(_354._m14)), float3(0.0)), float3(2.2000000476837158203125)) * _19440) * _19455);
                }
                _19374 = mix(_19357, _3976._m9, _5063);
                _19373 = mix(_19358, _3976._m10 + _19360, _5063);
                _19372 = _19363 * (1.0 - _5025);
            }
            else
            {
                _19374 = _19357;
                _19373 = _19358;
                _19372 = _19363;
            }
            float4 _4066 = out.m_3910;
            float3 _9211 = powr(fast::max((powr(fast::max(_4066.xyz, float3(0.0)), float3(2.2000000476837158203125)) * (_19374 + _19373)) + _19372, float3(0.0)), float3(0.4545454680919647216796875));
            out.m_3910.x = _9211.x;
            out.m_3910.y = _9211.y;
            out.m_3910.z = _9211.z;
            if ((_1055._m7 & 65536) != int(0u))
            {
                float4 _9216 = _1501.sample(_1501Smplr, _3976._m7);
                float3 _19425;
                do
                {
                    float _9248 = 1.0 - _5025;
                    if (_9248 <= 0.0)
                    {
                        _19425 = out.m_3910.xyz;
                        break;
                    }
                    float3 _9259 = float3(_18095, 2.0);
                    float4 _9260 = _1031.sample(_1031Smplr, _9259.xy, uint(rint(_9259.z)));
                    float3x3 _9273 = transpose(float3x3(_354._m2[0].xyz, _354._m2[1].xyz, _354._m2[2].xyz));
                    float3 _9280 = _9273 * reflect(-_3981, _19382);
                    float _9362 = _9280.z;
                    float _9388 = fast::max(dot(_9280, _354._m31.xyz), 0.0);
                    float _9392 = 1.0 - abs(_9362);
                    float _19422;
                    do
                    {
                        if (_354._m7.z <= 0.0)
                        {
                            _19422 = 0.0;
                            break;
                        }
                        float3 _9447 = fast::normalize(_9280);
                        float _9449 = _9447.z;
                        float _19421;
                        if (_9449 > 0.0)
                        {
                            float3 _9513 = -(_9273 * _354._m2[3].xyz);
                            float _9453 = _9513.z;
                            _19421 = fast::clamp((fast::max(_354._m35 - _9453, 0.0) + (_354._m37 * exp((-fast::max(fast::max(_9453, _354._m35) - _354._m35, 0.0)) / _354._m37))) / (_9449 * _354._m7.y), 0.0, 1.0);
                        }
                        else
                        {
                            _19421 = 1.0;
                        }
                        _19422 = ((_354._m6.w * _354._m34) * (1.0 - smoothstep(0.0, _354._m7.z, _9449))) * mix(_19421, 1.0, _354._m36);
                        break;
                    } while(false);
                    float3 _19424;
                    _19424 = float3(0.0);
                    for (int _19423 = 0; _19423 < _354._m27; )
                    {
                        float3 _9577 = (_354._m29[_19423]._m1.xyz * _354._m29[_19423]._m1.w) * _354._m13;
                        _19424 += (powr(fast::max(mix(float3(dot(_9577, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _9577, float3(_354._m14)), float3(0.0)), float3(2.2000000476837158203125)) * fast::max(_354._m29[_19423]._m0.z, 0.0));
                        _19423++;
                        continue;
                    }
                    float3 _9297 = mix(_19424 * float3(0.1500000059604644775390625, 0.1599999964237213134765625, 0.0900000035762786865234375), powr(fast::max(mix((_926.sample(_926Smplr, float3(-_9280.x, _9280.y, _9362), level(fast::clamp(7.0 - log2(_19378.w + 1.0), 0.0, 6.0))).xyz * _354._m30.xyz) + (_354._m33.xyz * ((((((_9388 * _9388) * _9388) * _9388) * _9392) * _9392) + (0.5 * powr(_9388, 64.0)))), _354._m6.xyz, float3(fast::max(_19422, _354._m6.w * _354._m30.w))), float3(0.0)), float3(2.2000000476837158203125)), float3(smoothstep(-0.100000001490116119384765625, 0.100000001490116119384765625, _9362)));
                    float _9310 = 1.0 - fast::clamp(dot(_19382, _3981), 0.0, 1.0);
                    float _9313 = _9310 * _9310;
                    float3 _9318 = fast::clamp(powr(fast::max(_9260.xyz, float3(0.0)), float3(2.2000000476837158203125)) * 2.0, float3(0.0), float3(1.0));
                    _19425 = powr(fast::max(powr(fast::max(out.m_3910.xyz, float3(0.0)), float3(2.2000000476837158203125)) + (((((_9318 + ((float3(1.0) - _9318) * ((_9313 * _9313) * _9310))) * mix(float3(dot(_9297, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _9297, float3(0.1500000059604644775390625))) * powr(_9260.w, 4.0)) * (1.0 - (_9216.x * _354._m16))) * _9248), float3(0.0)), float3(0.4545454680919647216796875));
                    break;
                } while(false);
                out.m_3910.x = _19425.x;
                out.m_3910.y = _19425.y;
                out.m_3910.z = _19425.z;
            }
            float _9613 = _354._m6.w * _354._m34;
            float3 _9687 = transpose(float3x3(_354._m2[0].xyz, _354._m2[1].xyz, _354._m2[2].xyz)) * _354._m2[3].xyz;
            float3 _9688 = -_9687;
            float _9640 = _9688.z;
            float _9644 = fast::min(_9640, _3976._m0.z);
            float _9648 = fast::max(_9640, _3976._m0.z);
            float _9651 = _9648 - _9644;
            float _19431;
            if (_9651 > 1.0)
            {
                _19431 = ((fast::min(_9648, _354._m35) - fast::min(_9644, _354._m35)) + (_354._m37 * (exp((-fast::max(fast::max(_9644, _354._m35) - _354._m35, 0.0)) / _354._m37) - exp((-fast::max(fast::max(_9648, _354._m35) - _354._m35, 0.0)) / _354._m37)))) / _9651;
            }
            else
            {
                _19431 = exp((-fast::max((0.5 * (_9644 + _9648)) - _354._m35, 0.0)) / _354._m37);
            }
            float4 _4110 = out.m_3910;
            float3 _4117 = mix(_4110.xyz, _354._m6.xyz, float3(_9613 * smoothstep(_354._m7.x, fast::max(_354._m7.y, _354._m7.x + 1.0), _3986 * mix(_19431, 1.0, _354._m36))));
            out.m_3910.x = _4117.x;
            out.m_3910.y = _4117.y;
            out.m_3910.z = _4117.z;
            float _19436;
            do
            {
                if (_354._m6.w <= 0.0)
                {
                    _19436 = 0.0;
                    break;
                }
                float _19432;
                do
                {
                    if (_354._m28.y <= 0.0)
                    {
                        _19432 = 0.0;
                        break;
                    }
                    _19432 = smoothstep(_354._m28.x, fast::max(_354._m28.y, _354._m28.x + 1.0), distance(_9688, _3976._m0));
                    break;
                } while(false);
                float _19435;
                do
                {
                    if (_354._m7.w <= 0.0)
                    {
                        _19435 = 0.0;
                        break;
                    }
                    float _19434;
                    _19434 = 0.0;
                    for (int _19433 = 0; _19433 < 16; )
                    {
                        float2 _9855 = mix(_9688.xy, _3976._m0.xy, float2((float(_19433) + 0.5) * 0.0625));
                        float2 _9866 = fast::min(_9855 - _354._m8.xy, _354._m8.zw - _9855);
                        _19434 += (1.0 - smoothstep(0.0, _354._m7.w, fast::min(_9866.x, _9866.y)));
                        _19433++;
                        continue;
                    }
                    _19435 = 1.0 - exp(-(((_19434 * 0.375) * distance(_9688.xy, _3976._m0.xy)) / _354._m7.w));
                    break;
                } while(false);
                _19436 = _354._m6.w * fast::max(_19432, _19435);
                break;
            } while(false);
            if (_19436 > 0.0)
            {
                float4 _4133 = out.m_3910;
                float3 _9906 = fast::normalize(_3976._m0 + _9687);
                float4 _9940 = _926.sample(_926Smplr, float3(-_9906.x, _9906.yz));
                float _9963 = fast::max(dot(_9906, _354._m31.xyz), 0.0);
                float _9967 = 1.0 - abs(_9906.z);
                float _19438;
                do
                {
                    if (_354._m7.z <= 0.0)
                    {
                        _19438 = 0.0;
                        break;
                    }
                    float3 _10022 = fast::normalize(_9906);
                    float _10024 = _10022.z;
                    float _19437;
                    if (_10024 > 0.0)
                    {
                        _19437 = fast::clamp((fast::max(_354._m35 - _9640, 0.0) + (_354._m37 * exp((-fast::max(fast::max(_9640, _354._m35) - _354._m35, 0.0)) / _354._m37))) / (_10024 * _354._m7.y), 0.0, 1.0);
                    }
                    else
                    {
                        _19437 = 1.0;
                    }
                    _19438 = (_9613 * (1.0 - smoothstep(0.0, _354._m7.z, _10024))) * mix(_19437, 1.0, _354._m36);
                    break;
                } while(false);
                float3 _4141 = mix(_4133.xyz, mix((_9940.xyz * _354._m30.xyz) + (_354._m33.xyz * ((((((_9963 * _9963) * _9963) * _9963) * _9967) * _9967) + (0.5 * powr(_9963, 64.0)))), _354._m6.xyz, float3(fast::max(_19438, _354._m6.w * _354._m30.w))), float3(_19436));
                out.m_3910.x = _4141.x;
                out.m_3910.y = _4141.y;
                out.m_3910.z = _4141.z;
            }
        }
        else
        {
            bool _4154 = (_1055._m14 & 6291456) != 0;
            bool _4160;
            if (_4154)
            {
                _4160 = _3095._m2 >= 0;
            }
            else
            {
                _4160 = _4154;
            }
            bool _4168;
            if (_4160)
            {
                _4168 = _3095._m3 != 0;
            }
            else
            {
                _4168 = _4160;
            }
            float2 _18098;
            if (_4160)
            {
                _18098 = gl_FragCoord.xy / float2(_354._m0.zw);
            }
            else
            {
                _18098 = _18095;
            }
            float2 _18105;
            if (_4168)
            {
                float2 _17697 = _18098;
                _17697.x = 1.0 - _18098.x;
                _18105 = _17697;
            }
            else
            {
                _18105 = _18098;
            }
            bool _4200;
            if (_4160)
            {
                _4200 = (_1055._m14 & 16384) == 16384;
            }
            else
            {
                _4200 = _4160;
            }
            float2 _18106;
            if (_4200)
            {
                float3 _4206 = fast::normalize(_3976._m3);
                float3 _10109 = float3(_18095, 1.0);
                float4 _10110 = _1031.sample(_1031Smplr, _10109.xy, uint(rint(_10109.z)));
                float2 _4238 = (fast::normalize(float3x3(_3976._m4, _3976._m5, _4206) * (((_10110.xyz * 2.0) - float3(1.0)) * float3(_1055._m9, _1055._m9, 1.0))) - _4206).xy * _1055._m23;
                float _4241 = -_4238.y;
                float2 _17700 = _4238;
                _17700.y = _4241;
                float2 _18102;
                if (_4168)
                {
                    _18102 = float2(-_4238.x, _4241);
                }
                else
                {
                    _18102 = _17700;
                }
                _18106 = _18105 + _18102;
            }
            else
            {
                _18106 = _18105;
            }
            float2 _18111;
            if ((_1055._m14 & 32768) == 32768)
            {
                float4 _4284 = _4271.sample(_4271Smplr, (select(_18106, _3976._m6, bool2(_4160)) + float2((float(_354._m11) * _1055._m6.x) * 0.00012500000593718141317367553710938)));
                float2 _4290 = (_4284.xy - float2(0.5)) * _1055._m6.y;
                float2 _18112;
                if (_4160)
                {
                    float2 _4297 = dfdx(_3976._m6);
                    float2 _4301 = dfdy(_3976._m6);
                    float _4304 = _4297.x;
                    float _4306 = _4301.y;
                    float _4309 = _4301.x;
                    float _4311 = _4297.y;
                    float _4313 = (_4304 * _4306) - (_4309 * _4311);
                    float2 _18113;
                    if (abs(_4313) > 9.9999999600419720025001879548654e-13)
                    {
                        float _4324 = _4290.x;
                        float _4329 = _4290.y;
                        float2 _4346 = float2((_4306 * _4324) - (_4309 * _4329), (_4304 * _4329) - (_4311 * _4324)) / float2(_4313);
                        float2 _18109;
                        if (_4168)
                        {
                            float2 _17718 = _4346;
                            _17718.x = -_4346.x;
                            _18109 = _17718;
                        }
                        else
                        {
                            _18109 = _4346;
                        }
                        _18113 = _18106 + (_18109 / float2(_354._m0.zw));
                    }
                    else
                    {
                        _18113 = _18106;
                    }
                    _18112 = _18113;
                }
                else
                {
                    _18112 = _18106 + _4290;
                }
                _18111 = _18112;
            }
            else
            {
                _18111 = _18106;
            }
            float4 _18117;
            if (_4160)
            {
                float3 _4376 = float3(_18111, float(_3095._m2));
                _18117 = float4(_3957.sample(_3957Smplr, _4376.xy, uint(rint(_4376.z))).xyz, 1.0);
            }
            else
            {
                float4 _18118;
                if ((_1055._m14 & 33554432) == 33554432)
                {
                    float3 _10180 = transpose(float3x3(_354._m2[0].xyz, _354._m2[1].xyz, _354._m2[2].xyz)) * _354._m2[3].xyz;
                    float3 _10181 = -_10180;
                    float3 _10136 = fast::normalize(_3976._m0 + _10180);
                    float3 _10141 = faceforward(fast::normalize(_3976._m1), _10136, _3976._m1);
                    float _10146 = fast::clamp(1.0 + dot(_10141, _10136), 0.0, 1.0);
                    float3 _10149 = reflect(_10136, _10141);
                    float4 _10197 = _926.sample(_926Smplr, float3(-_10149.x, _10149.yz));
                    float _10220 = fast::max(dot(_10149, _354._m31.xyz), 0.0);
                    float _10224 = 1.0 - abs(_10149.z);
                    float _18116;
                    do
                    {
                        if (_354._m7.z <= 0.0)
                        {
                            _18116 = 0.0;
                            break;
                        }
                        float3 _10279 = fast::normalize(_10149);
                        float _10281 = _10279.z;
                        float _18115;
                        if (_10281 > 0.0)
                        {
                            float _10285 = _10181.z;
                            _18115 = fast::clamp((fast::max(_354._m35 - _10285, 0.0) + (_354._m37 * exp((-fast::max(fast::max(_10285, _354._m35) - _354._m35, 0.0)) / _354._m37))) / (_10281 * _354._m7.y), 0.0, 1.0);
                        }
                        else
                        {
                            _18115 = 1.0;
                        }
                        _18116 = ((_354._m6.w * _354._m34) * (1.0 - smoothstep(0.0, _354._m7.z, _10281))) * mix(_18115, 1.0, _354._m36);
                        break;
                    } while(false);
                    float3 _10208 = mix((_10197.xyz * _354._m30.xyz) + (_354._m33.xyz * ((((((_10220 * _10220) * _10220) * _10220) * _10224) * _10224) + (0.5 * powr(_10220, 64.0)))), _354._m6.xyz, float3(fast::max(_18116, _354._m6.w * _354._m30.w)));
                    _18118 = float4(_10208, mix(0.07999999821186065673828125, 1.0, (((_10146 * _10146) * _10146) * _10146) * _10146));
                }
                else
                {
                    float4 _18114;
                    do
                    {
                        if ((_1055._m14 & 2048) == 2048)
                        {
                            _18114 = mix(_1217.sample(_1217Smplr, _18111), _1221.sample(_1221Smplr, _18111), float4(_1055._m21));
                            break;
                        }
                        _18114 = _1217.sample(_1217Smplr, _18111);
                        break;
                    } while(false);
                    _18118 = _18114;
                }
                _18117 = _18118;
            }
            float4 _4409 = _18117 * _3976._m8;
            float4 _18121;
            if (_354._m26 == 2)
            {
                float3 _18119;
                do
                {
                    int3 _10443 = clamp(int3(floor(((_3976._m0 - _354._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_354._m5._m3.xyz) - int3(1));
                    int _10470 = (((((_10443.z * int(_354._m5._m3.y)) + _10443.y) * int(_354._m5._m3.x)) + _10443.x) * 2) + 1;
                    if (_1412._m0[_10470] < 3)
                    {
                        _18119 = float3(0.0, 0.20000000298023223876953125, 1.0);
                        break;
                    }
                    else
                    {
                        if (_1412._m0[_10470] < 6)
                        {
                            _18119 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                            break;
                        }
                        else
                        {
                            if (_1412._m0[_10470] < 9)
                            {
                                _18119 = float3(1.0, 0.60000002384185791015625, 0.0);
                                break;
                            }
                        }
                    }
                    _18119 = float3(1.0, 0.100000001490116119384765625, 0.0);
                    break;
                } while(false);
                float3 _10392 = _18119 * (0.5 + dot(_4409.xyz, float3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625)));
                float4 _17730 = _4409;
                _17730.x = _10392.x;
                _17730.y = _10392.y;
                _17730.z = _10392.z;
                _18121 = _17730;
            }
            else
            {
                _18121 = _4409;
            }
            out.m_3910 = _18121;
            if ((_1055._m14 & 65536) == 65536)
            {
                float _10489 = _3986 - _354._m17;
                float _10491 = fast::clamp(_10489 * 0.0078125, 0.0, 1.0);
                float3 _18502;
                float3 _18503;
                float3 _18508;
                if (_10491 < 1.0)
                {
                    float4 _18429;
                    float3 _18430;
                    if ((_1055._m14 & 131072) == 131072)
                    {
                        _18430 = fast::normalize(_3976._m3);
                        _18429 = float4(_18121.xyz, powr(1.0 + _1055._m11, 4.0));
                    }
                    else
                    {
                        float3 _10623 = float3(_18095, 1.0);
                        float4 _10624 = _1031.sample(_1031Smplr, _10623.xy, uint(rint(_10623.z)));
                        float3 _10634 = float3(_1055._m9, _1055._m9, 1.0);
                        float3 _10659 = float3(_18095, 2.0);
                        float4 _10660 = _1031.sample(_1031Smplr, _10659.xy, uint(rint(_10659.z)));
                        float3 _10665 = _10660.xyz * _1055._m10;
                        float4 _17736;
                        _17736.x = _10665.x;
                        _17736.y = _10665.y;
                        _17736.z = _10665.z;
                        float2 _10692;
                        _10692.x = _1031.calculate_clamped_lod(_1031Smplr, _18095);
                        _10692.y = _1031.calculate_unclamped_lod(_1031Smplr, _18095);
                        float _10714 = powr(1.0 + (_1055._m11 * _10660.w), 4.0);
                        float4 _18428;
                        if ((_1055._m7 & 65536) != int(0u))
                        {
                            float3 _10732 = _17736.xyz * powr((_10714 + 8.0) / (powr(1.0 + _1055._m11, 4.0) + 8.0), 0.4545454680919647216796875);
                            float4 _17743;
                            _17743.x = _10732.x;
                            _17743.y = _10732.y;
                            _17743.z = _10732.z;
                            _18428 = _17743;
                        }
                        else
                        {
                            _18428 = _17736;
                        }
                        float4 _17749 = _18428;
                        _17749.w = _10714 * fast::min(1.0 / (1.0 + (_10714 * ((1.0 / fast::clamp(length(((_1031.sample(_1031Smplr, _10623.xy, uint(rint(_10623.z)), level(0.0)).xyz * 2.0) - float3(1.0)) * _10634), 0.0, 1.0)) - 1.0))), 1.0 / (1.0 + (_10714 * ((1.0 / fast::clamp(length(((_1031.sample(_1031Smplr, _10623.xy, uint(rint(_10623.z)), level(fast::max(1.0, _10692.x))).xyz * 2.0) - float3(1.0)) * _10634), 0.0, 1.0)) - 1.0))));
                        _18430 = fast::normalize(float3x3(_3976._m4, _3976._m5, _3976._m3) * (((_10624.xyz * 2.0) - float3(1.0)) * _10634));
                        _18429 = _17749;
                    }
                    float3 _10791 = powr(fast::max(_18429.xyz, float3(0.0)), float3(2.2000000476837158203125));
                    float4 _17751;
                    _17751.x = _10791.x;
                    _17751.y = _10791.y;
                    _17751.z = _10791.z;
                    float _10799 = fract(sin(dot(_3976._m0, float3(12.98980045318603515625, 78.233001708984375, 45.16400146484375))) * 43758.546875) * 6.28318500518798828125;
                    float _10503 = sin(_10799);
                    float _10505 = cos(_10799);
                    float3 _10914 = fast::normalize(_3976._m1);
                    float _10935 = 0.5 * _10914.z;
                    float4 _10973 = _1501.sample(_1501Smplr, _3976._m7);
                    float4 _10980 = _1501.sample(_1501Smplr, _3976._m7);
                    float _10945 = fast::max(0.25, _10973.y) * (1.0 - (_10980.x * _354._m16));
                    float3 _18433;
                    _18433 = float3(0.0);
                    for (int _18432 = 0; _18432 < _354._m27; )
                    {
                        float3 _11033 = (_354._m29[_18432]._m1.xyz * _354._m29[_18432]._m1.w) * _354._m13;
                        _18433 += (powr(fast::max(mix(float3(dot(_11033, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _11033, float3(_354._m14)), float3(0.0)), float3(2.2000000476837158203125)) * fast::max(_354._m29[_18432]._m0.z, 0.0));
                        _18432++;
                        continue;
                    }
                    float3 _10968 = (powr(fast::max((powr(float3(2.0) + _926.sample(_926Smplr, _10914, level(6.0)).xyz, float3(2.0)) * float3(_354._m12)) * _10945, float3(0.0)), float3(2.2000000476837158203125)) * mix(0.5, 1.0, 0.5 + _10935)) + (((_18433 * float3(0.1500000059604644775390625, 0.1599999964237213134765625, 0.0900000035762786865234375)) * powr(fast::max(float3(_10945), float3(0.0)), float3(2.2000000476837158203125))) * (0.5 - _10935));
                    float3 _18445;
                    float3 _18448;
                    if (_354._m23 == 0)
                    {
                        int3 _11074 = clamp(int3(floor(((_3976._m0 - _354._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_354._m5._m3.xyz) - int3(1));
                        int _11095 = ((((_11074.z * int(_354._m5._m3.y)) + _11074.y) * int(_354._m5._m3.x)) + _11074.x) * 2;
                        int _11101 = _11095 + 1;
                        float3 _18446;
                        float3 _18449;
                        _18449 = float3(0.0);
                        _18446 = float3(0.0);
                        float3 _19192;
                        float3 _19193;
                        for (int _18434 = 0; _18434 < _1412._m0[_11101]; _18449 = _19193, _18446 = _19192, _18434++)
                        {
                            int _10844 = _1412._m0[_11095] + _18434;
                            do
                            {
                                float3 _11141 = _3058._m1[_1429._m0[_10844]]._m0.xyz - _3976._m0;
                                float _11150 = fast::clamp(1.0 - (length(_11141) / _3058._m1[_1429._m0[_10844]]._m0.w), 0.0, 1.0);
                                if (_11150 <= 0.0)
                                {
                                    _19193 = _18449;
                                    _19192 = _18446;
                                    break;
                                }
                                float3 _11164 = fast::normalize(_354._m2 * float4(_11141, 0.0)).xyz;
                                bool _11175 = _1055._m14 != 0;
                                float _11179 = dot(_11164, _18430);
                                float _19008;
                                if ((((_1055._m7 & 112) != int(0u)) || ((_1055._m7 & 8) != int(0u))) || _11175)
                                {
                                    _19008 = abs(_11179);
                                }
                                else
                                {
                                    _19008 = fast::max(0.0, _11179);
                                }
                                if ((_11150 * _19008) <= 0.0)
                                {
                                    _19193 = _18449;
                                    _19192 = _18446;
                                    break;
                                }
                                float3 _11271 = (_3058._m1[_1429._m0[_10844]]._m1.xyz * _3058._m1[_1429._m0[_10844]]._m1.w) * _354._m13;
                                float3 _11284 = powr(fast::max(mix(float3(dot(_11271, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _11271, float3(_354._m14)) * _11150, float3(0.0)), float3(2.2000000476837158203125));
                                float _19066;
                                do
                                {
                                    if (_3058._m1[_1429._m0[_10844]]._m2.x < 0.0)
                                    {
                                        _19066 = 1.0;
                                        break;
                                    }
                                    float2 _11347 = float2(int2(_2236.get_width(), _2236.get_height()));
                                    float2 _11354 = _3058._m1[_1429._m0[_10844]]._m2 / _11347;
                                    float3 _11364 = _3976._m0 - _3058._m1[_1429._m0[_10844]]._m0.xyz;
                                    float _11376 = ((_3058._m1[_1429._m0[_10844]]._m0.w * 3.0) * (length(_11364) / _3058._m1[_1429._m0[_10844]]._m0.w)) * 0.004999999888241291046142578125;
                                    float3 _11398 = (_3976._m0 + ((_3976._m1 * _11376) * (1.0 - fast::max(dot(_3976._m1, fast::normalize(-_11364)), 0.0)))) - _3058._m1[_1429._m0[_10844]]._m0.xyz;
                                    float _11404 = length(_11398) / _3058._m1[_1429._m0[_10844]]._m0.w;
                                    float3 _11535 = abs(_11398);
                                    float _11537 = _11535.x;
                                    float _11539 = _11535.y;
                                    bool _11540 = _11537 >= _11539;
                                    bool _11548;
                                    if (_11540)
                                    {
                                        _11548 = _11537 >= _11535.z;
                                    }
                                    else
                                    {
                                        _11548 = _11540;
                                    }
                                    int _19011;
                                    if (_11548)
                                    {
                                        _19011 = (_11398.x > 0.0) ? 0 : 1;
                                    }
                                    else
                                    {
                                        bool _11574 = _11539 >= _11537;
                                        bool _11582;
                                        if (_11574)
                                        {
                                            _11582 = _11539 >= _11535.z;
                                        }
                                        else
                                        {
                                            _11582 = _11574;
                                        }
                                        int _19013;
                                        if (_11582)
                                        {
                                            _19013 = (_11398.y > 0.0) ? 2 : 3;
                                        }
                                        else
                                        {
                                            _19013 = (_11398.z > 0.0) ? 4 : 5;
                                        }
                                        _19011 = _19013;
                                    }
                                    float3 _19016;
                                    float3 _19021;
                                    if (_19011 == 0)
                                    {
                                        _19021 = float3(0.0, -1.0, 0.0);
                                        _19016 = float3(0.0, 0.0, -1.0);
                                    }
                                    else
                                    {
                                        float3 _19017;
                                        float3 _19022;
                                        if (_19011 == 1)
                                        {
                                            _19022 = float3(0.0, -1.0, 0.0);
                                            _19017 = float3(0.0, 0.0, 1.0);
                                        }
                                        else
                                        {
                                            float3 _19018;
                                            float3 _19023;
                                            if (_19011 == 2)
                                            {
                                                _19023 = float3(0.0, 0.0, 1.0);
                                                _19018 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                bool _11646 = _19011 == 3;
                                                float3 _19019;
                                                if (_11646)
                                                {
                                                    _19019 = float3(1.0, 0.0, 0.0);
                                                }
                                                else
                                                {
                                                    _19019 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_19011 == 4));
                                                }
                                                _19023 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_11646));
                                                _19018 = _19019;
                                            }
                                            _19022 = _19023;
                                            _19017 = _19018;
                                        }
                                        _19021 = _19022;
                                        _19016 = _19017;
                                    }
                                    float2 _11416 = float2(0.5) / _11347;
                                    float2 _11419 = _11354 + _11416;
                                    float2 _11425 = (_11354 + float2(0.03125)) - _11416;
                                    float _11432 = _11150 * fast::clamp(1.0 - (_3986 * 0.00048828125), 0.0, 1.0);
                                    int _19026;
                                    if (_11432 > 0.300000011920928955078125)
                                    {
                                        _19026 = 1;
                                    }
                                    else
                                    {
                                        _19026 = (_11432 > 0.100000001490116119384765625) ? 2 : 4;
                                    }
                                    int _11445 = max(1, (_354._m18 / _19026));
                                    float _19028;
                                    _19028 = 0.0;
                                    float _11519;
                                    for (int _19027 = 0; _19027 < _11445; _19028 = _11519, _19027++)
                                    {
                                        float3 _11491 = _11398 + (((_19016 * ((_10505 * _2503[_19027].x) - (_10503 * _2503[_19027].y))) - (_19021 * ((_10503 * _2503[_19027].x) + (_10505 * _2503[_19027].y)))) * _11376);
                                        float3 _11663 = abs(_11491);
                                        float _11665 = _11663.x;
                                        float _11667 = _11663.y;
                                        bool _11668 = _11665 >= _11667;
                                        bool _11676;
                                        if (_11668)
                                        {
                                            _11676 = _11665 >= _11663.z;
                                        }
                                        else
                                        {
                                            _11676 = _11668;
                                        }
                                        float _19029;
                                        float _19034;
                                        float _19039;
                                        int _19044;
                                        if (_11676)
                                        {
                                            bool _11682 = _11491.x > 0.0;
                                            float _19030;
                                            if (_11682)
                                            {
                                                _19030 = -_11491.z;
                                            }
                                            else
                                            {
                                                _19030 = _11491.z;
                                            }
                                            _19044 = _11682 ? 0 : 1;
                                            _19039 = _11665;
                                            _19034 = -_11491.y;
                                            _19029 = _19030;
                                        }
                                        else
                                        {
                                            bool _11702 = _11667 >= _11665;
                                            bool _11710;
                                            if (_11702)
                                            {
                                                _11710 = _11667 >= _11663.z;
                                            }
                                            else
                                            {
                                                _11710 = _11702;
                                            }
                                            float _19031;
                                            float _19036;
                                            float _19041;
                                            int _19046;
                                            if (_11710)
                                            {
                                                bool _11716 = _11491.y > 0.0;
                                                float _19037;
                                                if (_11716)
                                                {
                                                    _19037 = _11491.z;
                                                }
                                                else
                                                {
                                                    _19037 = -_11491.z;
                                                }
                                                _19046 = _11716 ? 2 : 3;
                                                _19041 = _11667;
                                                _19036 = _19037;
                                                _19031 = _11491.x;
                                            }
                                            else
                                            {
                                                bool _11734 = _11491.z > 0.0;
                                                float _19033;
                                                if (_11734)
                                                {
                                                    _19033 = _11491.x;
                                                }
                                                else
                                                {
                                                    _19033 = -_11491.x;
                                                }
                                                _19046 = _11734 ? 4 : 5;
                                                _19041 = _11663.z;
                                                _19036 = -_11491.y;
                                                _19031 = _19033;
                                            }
                                            _19044 = _19046;
                                            _19039 = _19041;
                                            _19034 = _19036;
                                            _19029 = _19031;
                                        }
                                        float2 _11759 = (float2(_19029, _19034) / float2(2.0 * _19039)) + float2(0.5);
                                        _11759.y = 1.0 - _11759.y;
                                        float3 _11515 = float3(fast::clamp(_11354 + (_11759 * float2(0.03125)), _11419, _11425), _11404);
                                        float _19049;
                                        do
                                        {
                                            if (_19044 == 0)
                                            {
                                                _19049 = _2236.sample_compare(_2236Smplr, _11515.xy, _11404);
                                                break;
                                            }
                                            else
                                            {
                                                if (_19044 == 1)
                                                {
                                                    _19049 = _2247.sample_compare(_2247Smplr, _11515.xy, _11404);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_19044 == 2)
                                                    {
                                                        _19049 = _2258.sample_compare(_2258Smplr, _11515.xy, _11404);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_19044 == 3)
                                                        {
                                                            _19049 = _2269.sample_compare(_2269Smplr, _11515.xy, _11404);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            if (_19044 == 4)
                                                            {
                                                                _19049 = _2280.sample_compare(_2280Smplr, _11515.xy, _11404);
                                                                break;
                                                            }
                                                            else
                                                            {
                                                                _19049 = _2287.sample_compare(_2287Smplr, _11515.xy, _11404);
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
                                        _11519 = _19028 + _19049;
                                    }
                                    _19066 = _19028 / float(_11445);
                                    break;
                                } while(false);
                                if (_19066 <= 0.0)
                                {
                                    _19193 = _18449;
                                    _19192 = _18446;
                                    break;
                                }
                                bool _11212 = !_11175;
                                bool _11218;
                                if (_11212)
                                {
                                    _11218 = _354._m19 != 0;
                                }
                                else
                                {
                                    _11218 = _11212;
                                }
                                float _19179;
                                if (_11218)
                                {
                                    float _19146;
                                    do
                                    {
                                        float3 _11853 = fast::normalize(float3(dot(_11164, _3976._m4), dot(_11164, _3976._m5), dot(_11164, _3976._m3)));
                                        float2 _11866 = ((_11853.xy / float2(fast::max(_11853.z, 0.100000001490116119384765625))) * _4646) * _4646;
                                        float _11872 = length(_11866) / exp2(_3993.y);
                                        float _11974 = fast::clamp((_11872 - 0.5) * 0.666666686534881591796875, 0.0, 1.0);
                                        if (_11974 <= 0.0)
                                        {
                                            _19146 = 1.0;
                                            break;
                                        }
                                        float3 _11981 = float3(_18095, 1.0);
                                        float4 _11983 = _1031.sample(_1031Smplr, _11981.xy, uint(rint(_11981.z)), level(_3993.y));
                                        float _11984 = _11983.w;
                                        float _11885 = 1.0 - _11984;
                                        float _11888 = _11974 * _11885;
                                        float _11905 = fast::clamp(ceil(((_11872 * _11888) * 2.0) * _354._m21), 1.0, 16.0 * _354._m21);
                                        float3 _11922 = float3((_11866 * _11888) * (float2(1.0) / float2(int3(_1031.get_width(), _1031.get_height(), _1031.get_array_size()).xy)), _11885) / float3(_11905);
                                        float _19141;
                                        float3 _19144;
                                        _19144 = float3(_18095, _11984);
                                        _19141 = 0.0;
                                        int _19140 = 0;
                                        for (;;)
                                        {
                                            bool _11934 = _19140 < int(_11905);
                                            bool _11940;
                                            if (_11934)
                                            {
                                                _11940 = (_19141 * 32.0) < 1.0;
                                            }
                                            else
                                            {
                                                _11940 = _11934;
                                            }
                                            if (_11940)
                                            {
                                                float3 _11944 = _19144 + _11922;
                                                float3 _11991 = float3(_11944.xy, 1.0);
                                                _19144 = _11944;
                                                _19141 = fast::max(_19141, _1031.sample(_1031Smplr, _11991.xy, uint(rint(_11991.z)), level(_3993.y)).w - _11944.z);
                                                _19140++;
                                                continue;
                                            }
                                            else
                                            {
                                                break;
                                            }
                                        }
                                        _19146 = fast::clamp(1.0 - (_19141 * 32.0), 0.0, 1.0);
                                        break;
                                    } while(false);
                                    float _11225 = _19066 * _19146;
                                    if (_11225 <= 0.0)
                                    {
                                        _19193 = _18449;
                                        _19192 = _18446;
                                        break;
                                    }
                                    _19179 = _11225;
                                }
                                else
                                {
                                    _19179 = _19066;
                                }
                                _19193 = _18449 + ((_11284 * _19008) * _19179);
                                _19192 = _18446 + (((_11284 * _19179) * _17751.xyz) * powr(fast::max(0.0, dot(fast::normalize(_11164 + _3981), _18430)), _18429.w));
                                break;
                            } while(false);
                        }
                        _18448 = _18449;
                        _18445 = _18446;
                    }
                    else
                    {
                        _18448 = float3(0.0);
                        _18445 = float3(0.0);
                    }
                    float3 _18444;
                    float3 _18447;
                    _18447 = _18448;
                    _18444 = _18445;
                    spvUnsafeArray<uint4, 4> _10812;
                    float3 _20063;
                    float3 _20064;
                    for (int _18435 = 0; _18435 < _3088._m0; _18447 = _20064, _18444 = _20063, _18435++)
                    {
                        _10812[0] = _3095._m1[0u];
                        _10812[1] = _3095._m1[1u];
                        _10812[2] = _3095._m1[2u];
                        _10812[3] = _3095._m1[3u];
                        if ((_10812[_18435 >> 7][(_18435 >> 5) & 3] & (1u << uint(_18435 & 31))) != 0u)
                        {
                            float3 _18975;
                            float3 _18976;
                            do
                            {
                                float3 _12067 = _3088._m1[_18435]._m0.xyz - _3976._m0;
                                float _12076 = fast::clamp(1.0 - (length(_12067) / _3088._m1[_18435]._m0.w), 0.0, 1.0);
                                if (_12076 <= 0.0)
                                {
                                    _18976 = _18447;
                                    _18975 = _18444;
                                    break;
                                }
                                float3 _12090 = fast::normalize(_354._m2 * float4(_12067, 0.0)).xyz;
                                bool _12101 = _1055._m14 != 0;
                                float _12105 = dot(_12090, _18430);
                                float _18791;
                                if ((((_1055._m7 & 112) != int(0u)) || ((_1055._m7 & 8) != int(0u))) || _12101)
                                {
                                    _18791 = abs(_12105);
                                }
                                else
                                {
                                    _18791 = fast::max(0.0, _12105);
                                }
                                if ((_12076 * _18791) <= 0.0)
                                {
                                    _18976 = _18447;
                                    _18975 = _18444;
                                    break;
                                }
                                float3 _12197 = (_3088._m1[_18435]._m1.xyz * _3088._m1[_18435]._m1.w) * _354._m13;
                                float3 _12210 = powr(fast::max(mix(float3(dot(_12197, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _12197, float3(_354._m14)) * _12076, float3(0.0)), float3(2.2000000476837158203125));
                                float _18849;
                                do
                                {
                                    if (_3088._m1[_18435]._m2.x < 0.0)
                                    {
                                        _18849 = 1.0;
                                        break;
                                    }
                                    float2 _12273 = float2(int2(_2236.get_width(), _2236.get_height()));
                                    float2 _12280 = _3088._m1[_18435]._m2 / _12273;
                                    float3 _12290 = _3976._m0 - _3088._m1[_18435]._m0.xyz;
                                    float _12302 = ((_3088._m1[_18435]._m0.w * 3.0) * (length(_12290) / _3088._m1[_18435]._m0.w)) * 0.004999999888241291046142578125;
                                    float3 _12324 = (_3976._m0 + ((_3976._m1 * _12302) * (1.0 - fast::max(dot(_3976._m1, fast::normalize(-_12290)), 0.0)))) - _3088._m1[_18435]._m0.xyz;
                                    float _12330 = length(_12324) / _3088._m1[_18435]._m0.w;
                                    float3 _12461 = abs(_12324);
                                    float _12463 = _12461.x;
                                    float _12465 = _12461.y;
                                    bool _12466 = _12463 >= _12465;
                                    bool _12474;
                                    if (_12466)
                                    {
                                        _12474 = _12463 >= _12461.z;
                                    }
                                    else
                                    {
                                        _12474 = _12466;
                                    }
                                    int _18794;
                                    if (_12474)
                                    {
                                        _18794 = (_12324.x > 0.0) ? 0 : 1;
                                    }
                                    else
                                    {
                                        bool _12500 = _12465 >= _12463;
                                        bool _12508;
                                        if (_12500)
                                        {
                                            _12508 = _12465 >= _12461.z;
                                        }
                                        else
                                        {
                                            _12508 = _12500;
                                        }
                                        int _18796;
                                        if (_12508)
                                        {
                                            _18796 = (_12324.y > 0.0) ? 2 : 3;
                                        }
                                        else
                                        {
                                            _18796 = (_12324.z > 0.0) ? 4 : 5;
                                        }
                                        _18794 = _18796;
                                    }
                                    float3 _18799;
                                    float3 _18804;
                                    if (_18794 == 0)
                                    {
                                        _18804 = float3(0.0, -1.0, 0.0);
                                        _18799 = float3(0.0, 0.0, -1.0);
                                    }
                                    else
                                    {
                                        float3 _18800;
                                        float3 _18805;
                                        if (_18794 == 1)
                                        {
                                            _18805 = float3(0.0, -1.0, 0.0);
                                            _18800 = float3(0.0, 0.0, 1.0);
                                        }
                                        else
                                        {
                                            float3 _18801;
                                            float3 _18806;
                                            if (_18794 == 2)
                                            {
                                                _18806 = float3(0.0, 0.0, 1.0);
                                                _18801 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                bool _12572 = _18794 == 3;
                                                float3 _18802;
                                                if (_12572)
                                                {
                                                    _18802 = float3(1.0, 0.0, 0.0);
                                                }
                                                else
                                                {
                                                    _18802 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_18794 == 4));
                                                }
                                                _18806 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_12572));
                                                _18801 = _18802;
                                            }
                                            _18805 = _18806;
                                            _18800 = _18801;
                                        }
                                        _18804 = _18805;
                                        _18799 = _18800;
                                    }
                                    float2 _12342 = float2(0.5) / _12273;
                                    float2 _12345 = _12280 + _12342;
                                    float2 _12351 = (_12280 + float2(0.03125)) - _12342;
                                    float _12358 = _12076 * fast::clamp(1.0 - (_3986 * 0.00048828125), 0.0, 1.0);
                                    int _18809;
                                    if (_12358 > 0.300000011920928955078125)
                                    {
                                        _18809 = 1;
                                    }
                                    else
                                    {
                                        _18809 = (_12358 > 0.100000001490116119384765625) ? 2 : 4;
                                    }
                                    int _12371 = max(1, (_354._m18 / _18809));
                                    float _18811;
                                    _18811 = 0.0;
                                    float _12445;
                                    for (int _18810 = 0; _18810 < _12371; _18811 = _12445, _18810++)
                                    {
                                        float3 _12417 = _12324 + (((_18799 * ((_10505 * _2503[_18810].x) - (_10503 * _2503[_18810].y))) - (_18804 * ((_10503 * _2503[_18810].x) + (_10505 * _2503[_18810].y)))) * _12302);
                                        float3 _12589 = abs(_12417);
                                        float _12591 = _12589.x;
                                        float _12593 = _12589.y;
                                        bool _12594 = _12591 >= _12593;
                                        bool _12602;
                                        if (_12594)
                                        {
                                            _12602 = _12591 >= _12589.z;
                                        }
                                        else
                                        {
                                            _12602 = _12594;
                                        }
                                        float _18812;
                                        float _18817;
                                        float _18822;
                                        int _18827;
                                        if (_12602)
                                        {
                                            bool _12608 = _12417.x > 0.0;
                                            float _18813;
                                            if (_12608)
                                            {
                                                _18813 = -_12417.z;
                                            }
                                            else
                                            {
                                                _18813 = _12417.z;
                                            }
                                            _18827 = _12608 ? 0 : 1;
                                            _18822 = _12591;
                                            _18817 = -_12417.y;
                                            _18812 = _18813;
                                        }
                                        else
                                        {
                                            bool _12628 = _12593 >= _12591;
                                            bool _12636;
                                            if (_12628)
                                            {
                                                _12636 = _12593 >= _12589.z;
                                            }
                                            else
                                            {
                                                _12636 = _12628;
                                            }
                                            float _18814;
                                            float _18819;
                                            float _18824;
                                            int _18829;
                                            if (_12636)
                                            {
                                                bool _12642 = _12417.y > 0.0;
                                                float _18820;
                                                if (_12642)
                                                {
                                                    _18820 = _12417.z;
                                                }
                                                else
                                                {
                                                    _18820 = -_12417.z;
                                                }
                                                _18829 = _12642 ? 2 : 3;
                                                _18824 = _12593;
                                                _18819 = _18820;
                                                _18814 = _12417.x;
                                            }
                                            else
                                            {
                                                bool _12660 = _12417.z > 0.0;
                                                float _18816;
                                                if (_12660)
                                                {
                                                    _18816 = _12417.x;
                                                }
                                                else
                                                {
                                                    _18816 = -_12417.x;
                                                }
                                                _18829 = _12660 ? 4 : 5;
                                                _18824 = _12589.z;
                                                _18819 = -_12417.y;
                                                _18814 = _18816;
                                            }
                                            _18827 = _18829;
                                            _18822 = _18824;
                                            _18817 = _18819;
                                            _18812 = _18814;
                                        }
                                        float2 _12685 = (float2(_18812, _18817) / float2(2.0 * _18822)) + float2(0.5);
                                        _12685.y = 1.0 - _12685.y;
                                        float3 _12441 = float3(fast::clamp(_12280 + (_12685 * float2(0.03125)), _12345, _12351), _12330);
                                        float _18832;
                                        do
                                        {
                                            if (_18827 == 0)
                                            {
                                                _18832 = _2236.sample_compare(_2236Smplr, _12441.xy, _12330);
                                                break;
                                            }
                                            else
                                            {
                                                if (_18827 == 1)
                                                {
                                                    _18832 = _2247.sample_compare(_2247Smplr, _12441.xy, _12330);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_18827 == 2)
                                                    {
                                                        _18832 = _2258.sample_compare(_2258Smplr, _12441.xy, _12330);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_18827 == 3)
                                                        {
                                                            _18832 = _2269.sample_compare(_2269Smplr, _12441.xy, _12330);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            if (_18827 == 4)
                                                            {
                                                                _18832 = _2280.sample_compare(_2280Smplr, _12441.xy, _12330);
                                                                break;
                                                            }
                                                            else
                                                            {
                                                                _18832 = _2287.sample_compare(_2287Smplr, _12441.xy, _12330);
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
                                        _12445 = _18811 + _18832;
                                    }
                                    _18849 = _18811 / float(_12371);
                                    break;
                                } while(false);
                                if (_18849 <= 0.0)
                                {
                                    _18976 = _18447;
                                    _18975 = _18444;
                                    break;
                                }
                                bool _12138 = !_12101;
                                bool _12144;
                                if (_12138)
                                {
                                    _12144 = _354._m19 != 0;
                                }
                                else
                                {
                                    _12144 = _12138;
                                }
                                float _18962;
                                if (_12144)
                                {
                                    float _18929;
                                    do
                                    {
                                        float3 _12779 = fast::normalize(float3(dot(_12090, _3976._m4), dot(_12090, _3976._m5), dot(_12090, _3976._m3)));
                                        float2 _12792 = ((_12779.xy / float2(fast::max(_12779.z, 0.100000001490116119384765625))) * _4646) * _4646;
                                        float _12798 = length(_12792) / exp2(_3993.y);
                                        float _12900 = fast::clamp((_12798 - 0.5) * 0.666666686534881591796875, 0.0, 1.0);
                                        if (_12900 <= 0.0)
                                        {
                                            _18929 = 1.0;
                                            break;
                                        }
                                        float3 _12907 = float3(_18095, 1.0);
                                        float4 _12909 = _1031.sample(_1031Smplr, _12907.xy, uint(rint(_12907.z)), level(_3993.y));
                                        float _12910 = _12909.w;
                                        float _12811 = 1.0 - _12910;
                                        float _12814 = _12900 * _12811;
                                        float _12831 = fast::clamp(ceil(((_12798 * _12814) * 2.0) * _354._m21), 1.0, 16.0 * _354._m21);
                                        float3 _12848 = float3((_12792 * _12814) * (float2(1.0) / float2(int3(_1031.get_width(), _1031.get_height(), _1031.get_array_size()).xy)), _12811) / float3(_12831);
                                        float _18924;
                                        float3 _18927;
                                        _18927 = float3(_18095, _12910);
                                        _18924 = 0.0;
                                        int _18923 = 0;
                                        for (;;)
                                        {
                                            bool _12860 = _18923 < int(_12831);
                                            bool _12866;
                                            if (_12860)
                                            {
                                                _12866 = (_18924 * 32.0) < 1.0;
                                            }
                                            else
                                            {
                                                _12866 = _12860;
                                            }
                                            if (_12866)
                                            {
                                                float3 _12870 = _18927 + _12848;
                                                float3 _12917 = float3(_12870.xy, 1.0);
                                                _18927 = _12870;
                                                _18924 = fast::max(_18924, _1031.sample(_1031Smplr, _12917.xy, uint(rint(_12917.z)), level(_3993.y)).w - _12870.z);
                                                _18923++;
                                                continue;
                                            }
                                            else
                                            {
                                                break;
                                            }
                                        }
                                        _18929 = fast::clamp(1.0 - (_18924 * 32.0), 0.0, 1.0);
                                        break;
                                    } while(false);
                                    float _12151 = _18849 * _18929;
                                    if (_12151 <= 0.0)
                                    {
                                        _18976 = _18447;
                                        _18975 = _18444;
                                        break;
                                    }
                                    _18962 = _12151;
                                }
                                else
                                {
                                    _18962 = _18849;
                                }
                                _18976 = _18447 + ((_12210 * _18791) * _18962);
                                _18975 = _18444 + (((_12210 * _18962) * _17751.xyz) * powr(fast::max(0.0, dot(fast::normalize(_12090 + _3981), _18430)), _18429.w));
                                break;
                            } while(false);
                            _20064 = _18976;
                            _20063 = _18975;
                        }
                        else
                        {
                            _20064 = _18447;
                            _20063 = _18444;
                        }
                    }
                    float3 _18498;
                    do
                    {
                        float4 _13040 = _1486.sample(_1486Smplr, _3976._m7);
                        float3 _13048 = ((_13040.xyz * 2.0) - float3(1.0)) * _354._m15;
                        float _12966 = length(_13048);
                        if (_12966 == 0.0)
                        {
                            _18498 = _18447;
                            break;
                        }
                        float _12992 = _12966 * ((dot(_3976._m3, fast::normalize(float3x3(_354._m2[0].xyz, _354._m2[1].xyz, _354._m2[2].xyz) * _13048)) < (-0.25)) ? 0.25 : 1.0);
                        if (_12992 == 0.0)
                        {
                            _18498 = _18447;
                            break;
                        }
                        float3 _13008 = (_3976._m0 * 0.0500000007450580596923828125) + float3(float(_354._m11) * 0.0005000000237487256526947021484375);
                        float3 _13063 = floor(_13008);
                        float3 _13066 = _13008 - _13063;
                        float3 _13074 = (_13066 * _13066) * (float3(3.0) - (_13066 * 2.0));
                        float3 _13148 = fract(_13063 * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _13157 = _13148 + float3(dot(_13148, _13148.yxz + float3(19.1900005340576171875)));
                        float _13159 = _13157.x;
                        float _13161 = _13157.y;
                        float _13164 = _13157.z;
                        float3 _13191 = fract((_13063 + float3(1.0, 0.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _13200 = _13191 + float3(dot(_13191, _13191.yxz + float3(19.1900005340576171875)));
                        float _13202 = _13200.x;
                        float _13204 = _13200.y;
                        float _13207 = _13200.z;
                        float _13088 = _13074.x;
                        float3 _13234 = fract((_13063 + float3(0.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _13243 = _13234 + float3(dot(_13234, _13234.yxz + float3(19.1900005340576171875)));
                        float _13245 = _13243.x;
                        float _13247 = _13243.y;
                        float _13250 = _13243.z;
                        float3 _13277 = fract((_13063 + float3(1.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _13286 = _13277 + float3(dot(_13277, _13277.yxz + float3(19.1900005340576171875)));
                        float _13288 = _13286.x;
                        float _13290 = _13286.y;
                        float _13293 = _13286.z;
                        float _13106 = _13074.z;
                        float3 _13320 = fract((_13063 + float3(0.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _13329 = _13320 + float3(dot(_13320, _13320.yxz + float3(19.1900005340576171875)));
                        float _13331 = _13329.x;
                        float _13333 = _13329.y;
                        float _13336 = _13329.z;
                        float3 _13363 = fract((_13063 + float3(1.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _13372 = _13363 + float3(dot(_13363, _13363.yxz + float3(19.1900005340576171875)));
                        float _13374 = _13372.x;
                        float _13376 = _13372.y;
                        float _13379 = _13372.z;
                        float3 _13406 = fract((_13063 + float3(0.0, 1.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _13415 = _13406 + float3(dot(_13406, _13406.yxz + float3(19.1900005340576171875)));
                        float _13417 = _13415.x;
                        float _13419 = _13415.y;
                        float _13422 = _13415.z;
                        float3 _13449 = fract((_13063 + float3(1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _13458 = _13449 + float3(dot(_13449, _13449.yxz + float3(19.1900005340576171875)));
                        float _13460 = _13458.x;
                        float _13462 = _13458.y;
                        float _13465 = _13458.z;
                        float _13143 = mix(mix(mix(dot(_13066, float3(-1.0) + (fract(float3((_13159 + _13161) * _13164, (_13159 + _13164) * _13161, (_13161 + _13164) * _13159)) * 2.0)), dot(_13066 - float3(1.0, 0.0, 0.0), float3(-1.0) + (fract(float3((_13202 + _13204) * _13207, (_13202 + _13207) * _13204, (_13204 + _13207) * _13202)) * 2.0)), _13088), mix(dot(_13066 - float3(0.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_13245 + _13247) * _13250, (_13245 + _13250) * _13247, (_13247 + _13250) * _13245)) * 2.0)), dot(_13066 - float3(1.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_13288 + _13290) * _13293, (_13288 + _13293) * _13290, (_13290 + _13293) * _13288)) * 2.0)), _13088), _13106), mix(mix(dot(_13066 - float3(0.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_13331 + _13333) * _13336, (_13331 + _13336) * _13333, (_13333 + _13336) * _13331)) * 2.0)), dot(_13066 - float3(1.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_13374 + _13376) * _13379, (_13374 + _13379) * _13376, (_13376 + _13379) * _13374)) * 2.0)), _13088), mix(dot(_13066 - float3(0.0, 1.0, 1.0), float3(-1.0) + (fract(float3((_13417 + _13419) * _13422, (_13417 + _13422) * _13419, (_13419 + _13422) * _13417)) * 2.0)), dot(_13066 - float3(1.0), float3(-1.0) + (fract(float3((_13460 + _13462) * _13465, (_13460 + _13465) * _13462, (_13462 + _13465) * _13460)) * 2.0)), _13088), _13106), _13074.y);
                        _18498 = _18447 + fast::max(float3(0.0), ((_10968 + _18447) * _12992) * fast::clamp(powr(1.019999980926513671875 - abs(_13143), 5.0), 0.0, 1.0));
                        break;
                    } while(false);
                    bool _13515 = (_1055._m7 & 112) != int(0u);
                    bool _13519 = (_1055._m7 & 8) != int(0u);
                    bool _13522 = _1055._m14 != 0;
                    float _13660 = 1.0 - fast::clamp(_10489 * 0.001953125, 0.0, 1.0);
                    float3 _18500;
                    float3 _18501;
                    _18501 = _18498;
                    _18500 = _18444;
                    float3 _20077;
                    float3 _20078;
                    float _20233;
                    float _18648;
                    for (int _18499 = 0; _18499 < _354._m27; _18648 = _20233, _18501 = _20078, _18500 = _20077, _18499++)
                    {
                        float3 _13544 = fast::normalize(_354._m2 * float4(_354._m29[_18499]._m0.xyz, 0.0)).xyz;
                        float _13548 = dot(_13544, _18430);
                        float _18616;
                        if ((_13515 || _13519) || _13522)
                        {
                            _18616 = abs(_13548);
                        }
                        else
                        {
                            _18616 = fast::max(0.0, _13548);
                        }
                        if (_18616 <= 0.0)
                        {
                            _20233 = _18648;
                            _20078 = _18501;
                            _20077 = _18500;
                            continue;
                        }
                        float _18683;
                        if (_354._m29[_18499]._m5 > 0.0)
                        {
                            float _13704 = mix(1.0, _1678.sample(_1678Smplr, (((_3976._m0.xy + (_354._m41.xy * (_354._m41.z - _3976._m0.z))) - _354._m40.xy) * _354._m40.zw), level(0.0)).x, _354._m29[_18499]._m5 * fast::clamp(1.0 - ((_3976._m0.z - _354._m41.z) * _354._m41.w), 0.0, 1.0));
                            if (_13704 <= 0.0)
                            {
                                _20233 = _18648;
                                _20078 = _18501;
                                _20077 = _18500;
                                continue;
                            }
                            _18683 = _13704;
                        }
                        else
                        {
                            _18683 = 1.0;
                        }
                        float _18643;
                        do
                        {
                            if (_354._m29[_18499]._m3 == 0)
                            {
                                _18643 = 1.0;
                                break;
                            }
                            float2 _13756 = float2(1.0) / float2(int3(_1794.get_width(), _1794.get_height(), _1794.get_array_size()).xy);
                            bool _18635;
                            float _18644;
                            int _18619 = 0;
                            for (;;)
                            {
                                if (_18619 < _354._m29[_18499]._m3)
                                {
                                    int _13839 = _18619 / 4;
                                    int _13841 = spvSMod(_18619, 4);
                                    float4 _13857 = _354._m29[_18499]._m7[_18619] * float4(_3976._m0 + (_10914 * _354._m29[_18499]._m2[_13839][_13841]), 1.0);
                                    float _13860 = _13857.x * 0.5;
                                    float _13861 = _13860 + 0.5;
                                    float _13864 = _13857.y * 0.5;
                                    float _13865 = 0.5 - _13864;
                                    float _13867 = _13857.z;
                                    float3 _13868 = float3(_13861, _13865, _13867);
                                    float _13884 = _13756.x * 2.0;
                                    float _13885 = fast::min(fast::min(_13861, _13865), fast::min(0.5 - _13860, _13864 + 0.5)) - _13884;
                                    if ((isunordered(_13885, 0.0) || _13885 < 0.0))
                                    {
                                        _18619++;
                                        continue;
                                    }
                                    float _13933 = float(_354._m29[_18499]._m4 + _18619);
                                    int _18620;
                                    float _18621;
                                    _18621 = 0.0;
                                    _18620 = -1;
                                    float _18642;
                                    for (; _18620 <= 1; _18621 = _18642, _18620++)
                                    {
                                        _18642 = _18621;
                                        for (int _18640 = -1; _18640 <= 1; )
                                        {
                                            float4 _13960 = float4(_13868.xy + (float2(float(_18620), float(_18640)) * _13756), _13933, _13867);
                                            _18642 += _1794.sample_compare(_1794Smplr, _13960.xy, uint(rint(_13960.z)), _13867);
                                            _18640++;
                                            continue;
                                        }
                                    }
                                    float _13974 = _18621 * 0.111111111938953399658203125;
                                    int _13905 = _18619 + 1;
                                    bool _13911 = _354._m29[_18499]._m6 > 0.0;
                                    float _18622;
                                    if ((_13905 == _354._m29[_18499]._m3) && _13911)
                                    {
                                        _18622 = mix(1.0, _13974, fast::clamp(_13885 / _354._m29[_18499]._m6, 0.0, 1.0));
                                    }
                                    else
                                    {
                                        _18622 = _13974;
                                    }
                                    float _13781 = _13885 * 10.0;
                                    bool _13783 = _13781 < 1.0;
                                    bool _13790;
                                    if (_13783)
                                    {
                                        _13790 = _13905 < _354._m29[_18499]._m3;
                                    }
                                    else
                                    {
                                        _13790 = _13783;
                                    }
                                    float _18632;
                                    if (_13790)
                                    {
                                        float4 _13999 = _354._m29[_18499]._m7[_13905] * float4(_3976._m0 + (_10914 * _354._m29[_18499]._m2[_13905 / 4][spvSMod(_13905, 4)]), 1.0);
                                        float _14002 = _13999.x * 0.5;
                                        float _14003 = _14002 + 0.5;
                                        float _14006 = _13999.y * 0.5;
                                        float _14007 = 0.5 - _14006;
                                        float _14009 = _13999.z;
                                        float3 _14010 = float3(_14003, _14007, _14009);
                                        float _14027 = fast::min(fast::min(_14003, _14007), fast::min(0.5 - _14002, _14006 + 0.5)) - _13884;
                                        float _18633;
                                        if (_14027 >= 0.0)
                                        {
                                            float _14075 = float(_354._m29[_18499]._m4 + _13905);
                                            int _18627;
                                            float _18628;
                                            _18628 = 0.0;
                                            _18627 = -1;
                                            float _18639;
                                            for (; _18627 <= 1; _18628 = _18639, _18627++)
                                            {
                                                _18639 = _18628;
                                                for (int _18637 = -1; _18637 <= 1; )
                                                {
                                                    float4 _14102 = float4(_14010.xy + (float2(float(_18627), float(_18637)) * _13756), _14075, _14009);
                                                    _18639 += _1794.sample_compare(_1794Smplr, _14102.xy, uint(rint(_14102.z)), _14009);
                                                    _18637++;
                                                    continue;
                                                }
                                            }
                                            float _14116 = _18628 * 0.111111111938953399658203125;
                                            float _18629;
                                            if (((_18619 + 2) == _354._m29[_18499]._m3) && _13911)
                                            {
                                                _18629 = mix(1.0, _14116, fast::clamp(_14027 / _354._m29[_18499]._m6, 0.0, 1.0));
                                            }
                                            else
                                            {
                                                _18629 = _14116;
                                            }
                                            _18633 = mix(_18629, _18622, _13781);
                                        }
                                        else
                                        {
                                            float _18634;
                                            if (_13911)
                                            {
                                                _18634 = mix(1.0, _18622, _13781);
                                            }
                                            else
                                            {
                                                _18634 = _18622;
                                            }
                                            _18633 = _18634;
                                        }
                                        _18632 = _18633;
                                    }
                                    else
                                    {
                                        _18632 = _18622;
                                    }
                                    _18644 = _18632;
                                    _18635 = true;
                                    break;
                                }
                                else
                                {
                                    _18644 = _18648;
                                    _18635 = false;
                                    break;
                                }
                            }
                            if (_18635)
                            {
                                _18643 = _18644;
                                break;
                            }
                            _18643 = 1.0;
                            break;
                        } while(false);
                        float _13590 = _18683 * _18643;
                        if (_13590 <= 0.0)
                        {
                            _20233 = _18643;
                            _20078 = _18501;
                            _20077 = _18500;
                            continue;
                        }
                        bool _13596 = !_13522;
                        bool _13602;
                        if (_13596)
                        {
                            _13602 = _354._m19 != 0;
                        }
                        else
                        {
                            _13602 = _13596;
                        }
                        bool _13608;
                        if (_13602)
                        {
                            _13608 = _4646 != 0.0;
                        }
                        else
                        {
                            _13608 = _13602;
                        }
                        float _18781;
                        if (_13608 && (_13660 > 0.0))
                        {
                            float _18736;
                            do
                            {
                                float3 _14154 = fast::normalize(float3(dot(_13544, _3976._m4), dot(_13544, _3976._m5), dot(_13544, _3976._m3)));
                                float2 _14167 = ((_14154.xy / float2(fast::max(_14154.z, 0.100000001490116119384765625))) * _4646) * _4646;
                                float _14173 = length(_14167) / exp2(_3993.y);
                                float _14275 = fast::clamp((_14173 - 0.5) * 0.666666686534881591796875, 0.0, 1.0);
                                if (_14275 <= 0.0)
                                {
                                    _18736 = 1.0;
                                    break;
                                }
                                float3 _14282 = float3(_18095, 1.0);
                                float4 _14284 = _1031.sample(_1031Smplr, _14282.xy, uint(rint(_14282.z)), level(_3993.y));
                                float _14285 = _14284.w;
                                float _14186 = 1.0 - _14285;
                                float _14189 = _14275 * _14186;
                                float _14206 = fast::clamp(ceil(((_14173 * _14189) * 2.0) * _354._m21), 1.0, 16.0 * _354._m21);
                                float3 _14223 = float3((_14167 * _14189) * (float2(1.0) / float2(int3(_1031.get_width(), _1031.get_height(), _1031.get_array_size()).xy)), _14186) / float3(_14206);
                                float _18731;
                                float3 _18734;
                                _18734 = float3(_18095, _14285);
                                _18731 = 0.0;
                                int _18730 = 0;
                                for (;;)
                                {
                                    bool _14235 = _18730 < int(_14206);
                                    bool _14241;
                                    if (_14235)
                                    {
                                        _14241 = (_18731 * 32.0) < 1.0;
                                    }
                                    else
                                    {
                                        _14241 = _14235;
                                    }
                                    if (_14241)
                                    {
                                        float3 _14245 = _18734 + _14223;
                                        float3 _14292 = float3(_14245.xy, 1.0);
                                        _18734 = _14245;
                                        _18731 = fast::max(_18731, _1031.sample(_1031Smplr, _14292.xy, uint(rint(_14292.z)), level(_3993.y)).w - _14245.z);
                                        _18730++;
                                        continue;
                                    }
                                    else
                                    {
                                        break;
                                    }
                                }
                                _18736 = fast::clamp(1.0 - (_18731 * 32.0), 0.0, 1.0);
                                break;
                            } while(false);
                            float _13620 = _13590 * mix(1.0, _18736, _13660);
                            if (_13620 <= 0.0)
                            {
                                _20233 = _18643;
                                _20078 = _18501;
                                _20077 = _18500;
                                continue;
                            }
                            _18781 = _13620;
                        }
                        else
                        {
                            _18781 = _13590;
                        }
                        float3 _14315 = (_354._m29[_18499]._m1.xyz * _354._m29[_18499]._m1.w) * _354._m13;
                        float3 _14328 = powr(fast::max(mix(float3(dot(_14315, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _14315, float3(_354._m14)), float3(0.0)), float3(2.2000000476837158203125));
                        _20233 = _18643;
                        _20078 = _18501 + ((_14328 * _18616) * _18781);
                        _20077 = _18500 + (((_14328 * _18781) * _17751.xyz) * powr(fast::max(0.0, dot(fast::normalize(_13544 + _3981), _18430)), _18429.w));
                    }
                    _18508 = _18500;
                    _18503 = _18501;
                    _18502 = _10968;
                }
                else
                {
                    _18508 = float3(0.0);
                    _18503 = float3(0.0);
                    _18502 = float3(0.0);
                }
                float3 _18517;
                float3 _18518;
                float3 _18519;
                if (_10491 > 0.0)
                {
                    float3 _10529 = float3(_10491);
                    bool _14380;
                    if (_3915)
                    {
                        _14380 = (_1055._m7 & 120) == 0;
                    }
                    else
                    {
                        _14380 = _3915;
                    }
                    float3 _14383 = fast::normalize(_3976._m1);
                    float3 _18505;
                    _18505 = float3(0.0);
                    float3 _20079;
                    for (int _18504 = 0; _18504 < _354._m27; _18505 = _20079, _18504++)
                    {
                        float _14396 = dot(_354._m29[_18504]._m0.xyz, _14383);
                        float _18594;
                        if (_14380)
                        {
                            _18594 = fast::max(0.0, _14396);
                        }
                        else
                        {
                            _18594 = abs(_14396);
                        }
                        if (_18594 <= 0.0)
                        {
                            _20079 = _18505;
                            continue;
                        }
                        float _18596;
                        if (_354._m29[_18504]._m5 > 0.0)
                        {
                            _18596 = mix(1.0, _1678.sample(_1678Smplr, (((_3976._m0.xy + (_354._m41.xy * (_354._m41.z - _3976._m0.z))) - _354._m40.xy) * _354._m40.zw), level(0.0)).x, _354._m29[_18504]._m5 * fast::clamp(1.0 - ((_3976._m0.z - _354._m41.z) * _354._m41.w), 0.0, 1.0));
                        }
                        else
                        {
                            _18596 = 1.0;
                        }
                        float _18609;
                        if (_18596 > 0.0)
                        {
                            float _18599;
                            do
                            {
                                int _14512 = _354._m29[_18504]._m3 - 1;
                                if (_14512 < 0)
                                {
                                    _18599 = 1.0;
                                    break;
                                }
                                float4 _14593 = _354._m29[_18504]._m7[_14512] * float4(_3976._m0 + (_14383 * _354._m29[_18504]._m2[_14512 / 4][spvSMod(_14512, 4)]), 1.0);
                                float _14596 = _14593.x * 0.5;
                                float _14597 = _14596 + 0.5;
                                float _14600 = _14593.y * 0.5;
                                float _14601 = 0.5 - _14600;
                                float _14603 = _14593.z;
                                float _14621 = fast::min(fast::min(_14597, _14601), fast::min(0.5 - _14596, _14600 + 0.5)) - ((float2(1.0) / float2(int3(_1794.get_width(), _1794.get_height(), _1794.get_array_size()).xy)).x * 2.0);
                                if ((isunordered(_14621, 0.0) || _14621 < 0.0))
                                {
                                    _18599 = 1.0;
                                    break;
                                }
                                float4 _14548 = float4(_14597, _14601, float(_354._m29[_18504]._m4 + _14512), _14603);
                                float _14550 = _1794.sample_compare(_1794Smplr, _14548.xy, uint(rint(_14548.z)), _14603);
                                float _18598;
                                if (_354._m29[_18504]._m6 > 0.0)
                                {
                                    _18598 = mix(1.0, _14550, fast::clamp(_14621 / _354._m29[_18504]._m6, 0.0, 1.0));
                                }
                                else
                                {
                                    _18598 = _14550;
                                }
                                _18599 = _18598;
                                break;
                            } while(false);
                            _18609 = _18596 * _18599;
                        }
                        else
                        {
                            _18609 = _18596;
                        }
                        float3 _14643 = (_354._m29[_18504]._m1.xyz * _354._m29[_18504]._m1.w) * _354._m13;
                        _20079 = _18505 + ((powr(fast::max(mix(float3(dot(_14643, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _14643, float3(_354._m14)), float3(0.0)), float3(2.2000000476837158203125)) * _18594) * _18609);
                    }
                    _18519 = mix(_18502, _3976._m9, _10529);
                    _18518 = mix(_18503, _3976._m10 + _18505, _10529);
                    _18517 = _18508 * (1.0 - _10491);
                }
                else
                {
                    _18519 = _18502;
                    _18518 = _18503;
                    _18517 = _18508;
                }
                float4 _4460 = out.m_3910;
                float3 _14677 = powr(fast::max((powr(fast::max(_4460.xyz, float3(0.0)), float3(2.2000000476837158203125)) * mix(float3(1.0), _18519 + _18518, float3(_1055._m19))) + (_18517 * _1055._m19), float3(0.0)), float3(0.4545454680919647216796875));
                out.m_3910.x = _14677.x;
                out.m_3910.y = _14677.y;
                out.m_3910.z = _14677.z;
            }
            if ((_1055._m14 & 262144) == 262144)
            {
                float4 _4485 = out.m_3910;
                float3 _4487 = _4485.xyz + (_18121.xyz * _1055._m20);
                out.m_3910.x = _4487.x;
                out.m_3910.y = _4487.y;
                out.m_3910.z = _4487.z;
            }
            float4 _4495 = out.m_3910;
            float4 _18592;
            do
            {
                float _14810 = _354._m6.w * _354._m34;
                float3 _14884 = transpose(float3x3(_354._m2[0].xyz, _354._m2[1].xyz, _354._m2[2].xyz)) * _354._m2[3].xyz;
                float3 _14885 = -_14884;
                float _14837 = _14885.z;
                float _14841 = fast::min(_14837, _3976._m0.z);
                float _14845 = fast::max(_14837, _3976._m0.z);
                float _14848 = _14845 - _14841;
                float _18569;
                if (_14848 > 1.0)
                {
                    _18569 = ((fast::min(_14845, _354._m35) - fast::min(_14841, _354._m35)) + (_354._m37 * (exp((-fast::max(fast::max(_14841, _354._m35) - _354._m35, 0.0)) / _354._m37) - exp((-fast::max(fast::max(_14845, _354._m35) - _354._m35, 0.0)) / _354._m37)))) / _14848;
                }
                else
                {
                    _18569 = exp((-fast::max((0.5 * (_14841 + _14845)) - _354._m35, 0.0)) / _354._m37);
                }
                float _14824 = _14810 * smoothstep(_354._m7.x, fast::max(_354._m7.y, _354._m7.x + 1.0), _3986 * mix(_18569, 1.0, _354._m36));
                float _18574;
                do
                {
                    if (_354._m6.w <= 0.0)
                    {
                        _18574 = 0.0;
                        break;
                    }
                    float _18570;
                    do
                    {
                        if (_354._m28.y <= 0.0)
                        {
                            _18570 = 0.0;
                            break;
                        }
                        _18570 = smoothstep(_354._m28.x, fast::max(_354._m28.y, _354._m28.x + 1.0), distance(_14885, _3976._m0));
                        break;
                    } while(false);
                    float _18573;
                    do
                    {
                        if (_354._m7.w <= 0.0)
                        {
                            _18573 = 0.0;
                            break;
                        }
                        float _18572;
                        _18572 = 0.0;
                        for (int _18571 = 0; _18571 < 16; )
                        {
                            float2 _15052 = mix(_14885.xy, _3976._m0.xy, float2((float(_18571) + 0.5) * 0.0625));
                            float2 _15063 = fast::min(_15052 - _354._m8.xy, _354._m8.zw - _15052);
                            _18572 += (1.0 - smoothstep(0.0, _354._m7.w, fast::min(_15063.x, _15063.y)));
                            _18571++;
                            continue;
                        }
                        _18573 = 1.0 - exp(-(((_18572 * 0.375) * distance(_14885.xy, _3976._m0.xy)) / _354._m7.w));
                        break;
                    } while(false);
                    _18574 = _354._m6.w * fast::max(_18570, _18573);
                    break;
                } while(false);
                float _18581;
                if ((_1055._m14 & 16777216) == 16777216)
                {
                    _18581 = 1.0 - smoothstep(_1055._m24, _1055._m25, _3986);
                }
                else
                {
                    _18581 = 1.0;
                }
                if ((_1055._m14 & 67108864) == 67108864)
                {
                    float3 _14719 = mix(_4495.xyz, _354._m6.xyz, float3(_14824));
                    float4 _17993;
                    _17993.x = _14719.x;
                    _17993.y = _14719.y;
                    _17993.z = _14719.z;
                    float3 _15103 = fast::normalize(_3976._m0 + _14884);
                    float4 _15137 = _926.sample(_926Smplr, float3(-_15103.x, _15103.yz));
                    float _15160 = fast::max(dot(_15103, _354._m31.xyz), 0.0);
                    float _15164 = 1.0 - abs(_15103.z);
                    float _18587;
                    do
                    {
                        if (_354._m7.z <= 0.0)
                        {
                            _18587 = 0.0;
                            break;
                        }
                        float3 _15219 = fast::normalize(_15103);
                        float _15221 = _15219.z;
                        float _18586;
                        if (_15221 > 0.0)
                        {
                            _18586 = fast::clamp((fast::max(_354._m35 - _14837, 0.0) + (_354._m37 * exp((-fast::max(fast::max(_14837, _354._m35) - _354._m35, 0.0)) / _354._m37))) / (_15221 * _354._m7.y), 0.0, 1.0);
                        }
                        else
                        {
                            _18586 = 1.0;
                        }
                        _18587 = (_14810 * (1.0 - smoothstep(0.0, _354._m7.z, _15221))) * mix(_18586, 1.0, _354._m36);
                        break;
                    } while(false);
                    _18592 = float4(mix(_17993.xyz, mix((_15137.xyz * _354._m30.xyz) + (_354._m33.xyz * ((((((_15160 * _15160) * _15160) * _15160) * _15164) * _15164) + (0.5 * powr(_15160, 64.0)))), _354._m6.xyz, float3(fast::max(_18587, _354._m6.w * _354._m30.w))), float3(_18574)), _4495.w * _18581);
                    break;
                }
                float4 _18593;
                if (_1055._m26 < 0.0)
                {
                    if (_18581 < 0.5)
                    {
                        discard_fragment();
                    }
                    float3 _14760 = mix(_4495.xyz, _354._m6.xyz, float3(_14824));
                    float4 _18015 = _4495;
                    _18015.x = _14760.x;
                    _18015.y = _14760.y;
                    _18015.z = _14760.z;
                    float3 _15304 = fast::normalize(_3976._m0 + _14884);
                    float4 _15338 = _926.sample(_926Smplr, float3(-_15304.x, _15304.yz));
                    float _15361 = fast::max(dot(_15304, _354._m31.xyz), 0.0);
                    float _15365 = 1.0 - abs(_15304.z);
                    float _18583;
                    do
                    {
                        if (_354._m7.z <= 0.0)
                        {
                            _18583 = 0.0;
                            break;
                        }
                        float3 _15420 = fast::normalize(_15304);
                        float _15422 = _15420.z;
                        float _18582;
                        if (_15422 > 0.0)
                        {
                            _18582 = fast::clamp((fast::max(_354._m35 - _14837, 0.0) + (_354._m37 * exp((-fast::max(fast::max(_14837, _354._m35) - _354._m35, 0.0)) / _354._m37))) / (_15422 * _354._m7.y), 0.0, 1.0);
                        }
                        else
                        {
                            _18582 = 1.0;
                        }
                        _18583 = (_14810 * (1.0 - smoothstep(0.0, _354._m7.z, _15422))) * mix(_18582, 1.0, _354._m36);
                        break;
                    } while(false);
                    float3 _14773 = mix(_18015.xyz, mix((_15338.xyz * _354._m30.xyz) + (_354._m33.xyz * ((((((_15361 * _15361) * _15361) * _15361) * _15365) * _15365) + (0.5 * powr(_15361, 64.0)))), _354._m6.xyz, float3(fast::max(_18583, _354._m6.w * _354._m30.w))), float3(_18574));
                    float4 _18028 = _18015;
                    _18028.x = _14773.x;
                    _18028.y = _14773.y;
                    _18028.z = _14773.z;
                    _18593 = _18028;
                }
                else
                {
                    _18593 = mix(float4(_1055._m26, _1055._m26, _1055._m26, _1055._m27), _4495, float4(((1.0 - _14824) * (1.0 - _18574)) * _18581));
                }
                _18592 = _18593;
                break;
            } while(false);
            out.m_3910 = _18592;
        }
        if (_354._m26 == 1)
        {
            float3 _19439;
            do
            {
                int3 _15549 = clamp(int3(floor(((_3976._m0 - _354._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_354._m5._m3.xyz) - int3(1));
                int _15576 = (((((_15549.z * int(_354._m5._m3.y)) + _15549.y) * int(_354._m5._m3.x)) + _15549.x) * 2) + 1;
                if (_1412._m0[_15576] < 3)
                {
                    _19439 = float3(0.0, 0.20000000298023223876953125, 1.0);
                    break;
                }
                else
                {
                    if (_1412._m0[_15576] < 6)
                    {
                        _19439 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                        break;
                    }
                    else
                    {
                        if (_1412._m0[_15576] < 9)
                        {
                            _19439 = float3(1.0, 0.60000002384185791015625, 0.0);
                            break;
                        }
                    }
                }
                _19439 = float3(1.0, 0.100000001490116119384765625, 0.0);
                break;
            } while(false);
            out.m_3910.x = _19439.x;
            out.m_3910.y = _19439.y;
            out.m_3910.z = _19439.z;
        }
        break;
    } while(false);
    return out;
}


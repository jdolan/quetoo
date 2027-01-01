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
    float _m31;
    int _m32;
    float4 _m33[2];
};

struct _1398
{
    int _m0[1];
};

struct _1415
{
    int _m0[1];
};

struct _3042
{
    float4 _m0;
    float4 _m1;
    float2 _m2;
};

struct _3044
{
    int _m0;
    _3042 _m1[1];
};

struct _3074
{
    int _m0;
    _3042 _m1[1];
};

struct _3081
{
    float4x4 _m0;
    uint4 _m1[4];
    int _m2;
    int _m3;
};

constant float _18001 = {};
constant float3 _18005 = {};
constant float4 _18015 = {};
constant float4 _20462 = {};

constant spvUnsafeArray<float2, 16> _2491 = spvUnsafeArray<float2, 16>({ float2(0.2770744860172271728515625, 0.69514548778533935546875), float2(-0.59327852725982666015625, -0.1203283965587615966796875), float2(0.449474990367889404296875, 0.246909797191619873046875), float2(-0.1460638940334320068359375, -0.5679666996002197265625), float2(0.64004981517791748046875, -0.407194793224334716796875), float2(-0.3631913959980010986328125, 0.79357779026031494140625), float2(0.124885700643062591552734375, -0.897523820400238037109375), float2(-0.7720317840576171875, 0.443845808506011962890625), float2(0.88518059253692626953125, 0.1653372943401336669921875), float2(-0.52380120754241943359375, -0.726029574871063232421875), float2(0.3642682135105133056640625, 0.596805393695831298828125), float2(-0.833170115947723388671875, -0.33283460140228271484375), float2(0.552725970745086669921875, -0.698580920696258544921875), float2(-0.24071229994297027587890625, 0.3153156936168670654296875), float2(0.72694051265716552734375, -0.14306400716304779052734375), float2(-0.64446747303009033203125, 0.64446747303009033203125) });

struct main0_out
{
    float4 m_3900 [[color(0)]];
    float m_3888 [[color(1)]];
};

struct main0_in
{
    float3 m_3966_m0 [[user(locn0)]];
    float3 m_3966_m1 [[user(locn1)]];
    float3 m_3966_m2 [[user(locn2)]];
    float3 m_3966_m3 [[user(locn3)]];
    float3 m_3966_m4 [[user(locn4)]];
    float3 m_3966_m5 [[user(locn5)]];
    float2 m_3966_m6 [[user(locn6)]];
    float3 m_3966_m7 [[user(locn7)]];
    float4 m_3966_m8 [[user(locn8)]];
    float3 m_3966_m9 [[user(locn9)]];
    float3 m_3966_m10 [[user(locn10)]];
    float m_3966_m11 [[user(locn11)]];
};

fragment main0_out main0(main0_in in [[stage_in]], constant _352& _354 [[buffer(0)]], constant _3081& _3083 [[buffer(1)]], constant _1053& _1055 [[buffer(2)]], const device _3044& _3046 [[buffer(3)]], const device _3074& _3076 [[buffer(4)]], const device _1398& _1400 [[buffer(5)]], const device _1415& _1417 [[buffer(6)]], texture2d_array<float> _1031 [[texture(0)]], depth2d<float> _2224 [[texture(1)]], depth2d<float> _2235 [[texture(2)]], depth2d<float> _2246 [[texture(3)]], depth2d<float> _2257 [[texture(4)]], depth2d<float> _2268 [[texture(5)]], depth2d<float> _2275 [[texture(6)]], texture3d<float> _1474 [[texture(7)]], texture3d<float> _1489 [[texture(8)]], texturecube<float> _926 [[texture(9)]], texture2d<float> _1210 [[texture(10)]], texture2d<float> _1214 [[texture(11)]], texture2d<float> _4245 [[texture(12)]], texture2d_array<float> _3947 [[texture(13)]], depth2d_array<float> _1782 [[texture(14)]], texture2d<float> _1666 [[texture(15)]], sampler _1031Smplr [[sampler(0)]], sampler _2224Smplr [[sampler(1)]], sampler _2235Smplr [[sampler(2)]], sampler _2246Smplr [[sampler(3)]], sampler _2257Smplr [[sampler(4)]], sampler _2268Smplr [[sampler(5)]], sampler _2275Smplr [[sampler(6)]], sampler _1474Smplr [[sampler(7)]], sampler _1489Smplr [[sampler(8)]], sampler _926Smplr [[sampler(9)]], sampler _1210Smplr [[sampler(10)]], sampler _1214Smplr [[sampler(11)]], sampler _4245Smplr [[sampler(12)]], sampler _3947Smplr [[sampler(13)]], sampler _1782Smplr [[sampler(14)]], sampler _1666Smplr [[sampler(15)]], float4 gl_FragCoord [[position]])
{
    main0_out out = {};
    _273 _3966 = {};
    _3966._m0 = in.m_3966_m0;
    _3966._m1 = in.m_3966_m1;
    _3966._m2 = in.m_3966_m2;
    _3966._m3 = in.m_3966_m3;
    _3966._m4 = in.m_3966_m4;
    _3966._m5 = in.m_3966_m5;
    _3966._m6 = in.m_3966_m6;
    _3966._m7 = in.m_3966_m7;
    _3966._m8 = in.m_3966_m8;
    _3966._m9 = in.m_3966_m9;
    _3966._m10 = in.m_3966_m10;
    _3966._m11 = in.m_3966_m11;
    do
    {
        out.m_3888 = gl_FragCoord.z;
        if (_354._m25 != 0)
        {
            out.m_3900 = float4(1.0);
            break;
        }
        bool _3905 = _1055._m14 == 0;
        bool _3913;
        if (_3905)
        {
            _3913 = (_1055._m7 & 24576) != 0;
        }
        else
        {
            _3913 = _3905;
        }
        bool _3920;
        if (_3913)
        {
            _3920 = (_1055._m7 & 112) == 0;
        }
        else
        {
            _3920 = _3913;
        }
        bool _3926;
        if (_3920)
        {
            _3926 = _3083._m2 >= 0;
        }
        else
        {
            _3926 = _3920;
        }
        if (_3926)
        {
            float2 _3937 = gl_FragCoord.xy / float2(_354._m0.zw);
            float2 _19988;
            if (_3083._m3 != 0)
            {
                float2 _17367 = _3937;
                _17367.x = 1.0 - _3937.x;
                _19988 = _17367;
            }
            else
            {
                _19988 = _3937;
            }
            float3 _3955 = float3(_19988, float(_3083._m2));
            out.m_3900 = float4(_3947.sample(_3947Smplr, _3955.xy, uint(rint(_3955.z))).xyz, 1.0);
            break;
        }
        float _4621;
        float3 _3971 = fast::normalize(-_3966._m2);
        float _3976 = length(_3966._m2);
        float2 _3983;
        _3983.x = _1031.calculate_clamped_lod(_1031Smplr, _3966._m6);
        _3983.y = _1031.calculate_unclamped_lod(_1031Smplr, _3966._m6);
        float2 _18053;
        do
        {
            _4621 = _1055._m12;
            if (_4621 == 0.0)
            {
                _18053 = _3966._m6;
                break;
            }
            float _4820 = 1.0 - fast::clamp((_3976 - _354._m17) * 0.001953125, 0.0, 1.0);
            if (_4820 <= 0.0)
            {
                _18053 = _3966._m6;
                break;
            }
            float3 _4653 = fast::normalize(_3971 * float3x3(_3966._m4, _3966._m5, _3966._m3));
            float2 _4666 = ((_4653.xy / float2(fast::max(_4653.z, 0.100000001490116119384765625))) * _4621) * _4621;
            float _4672 = length(_4666) / exp2(_3983.y);
            float _4676 = fast::clamp((_4672 - 0.5) * 0.666666686534881591796875, 0.0, 1.0) * _4820;
            if (_4676 <= 0.0)
            {
                _18053 = _3966._m6;
                break;
            }
            float _4696 = fast::clamp(ceil(((_4672 * _4676) * 2.0) * _354._m20), 1.0, 64.0 * _354._m20);
            float2 _4706 = (_4666 * _4676) * (float2(1.0) / float2(int3(_1031.get_width(), _1031.get_height(), _1031.get_array_size()).xy));
            float2 _4709 = _4706 / float2(_4696);
            float _4711 = 1.0 / _4696;
            float2 _4721 = _3966._m6 + (_4706 * (1.0 - _1055._m13));
            float3 _4845 = float3(_4721, 1.0);
            float _4838 = 1.0 - _1031.sample(_1031Smplr, _4845.xy, uint(rint(_4845.z)), level(_3983.y)).w;
            float _18039;
            float _18040;
            float _18043;
            float _18045;
            float2 _18049;
            float2 _18051;
            float2 _18051_copy;
            _18051 = _4721;
            _18049 = _4721;
            _18045 = 0.0;
            _18043 = _4838;
            _18040 = _4838;
            _18039 = 0.0;
            for (int _18038 = 0; (_18038 < int(_4696)) && (_18039 < _18040); )
            {
                float2 _4745 = _18051 - _4709;
                float3 _4863 = float3(_4745, 1.0);
                _18051_copy = _18051;
                _18051 = _4745;
                _18049 = _18051_copy;
                _18045 = _18039;
                _18043 = _18040;
                _18040 = 1.0 - _1031.sample(_1031Smplr, _4863.xy, uint(rint(_4863.z)), level(_3983.y)).w;
                _18039 += _4711;
                _18038++;
                continue;
            }
            float _18042;
            float _18044;
            float _18046;
            float _18047;
            float2 _18048;
            float2 _18050;
            _18050 = _18051;
            _18048 = _18049;
            _18047 = _18039;
            _18046 = _18040;
            _18044 = _18045;
            _18042 = _18043;
            for (int _18041 = 0; _18041 < _354._m22; )
            {
                float2 _4766 = _18048 + _18050;
                float2 _4767 = _4766 * 0.5;
                float _4770 = _18044 + _18047;
                float _4771 = _4770 * 0.5;
                float3 _4881 = float3(_4767, 1.0);
                float _4874 = 1.0 - _1031.sample(_1031Smplr, _4881.xy, uint(rint(_4881.z)), level(_3983.y)).w;
                bool _4778 = _4771 < _4874;
                bool2 _20464 = bool2(_4778);
                _18050 = select(_4767, _18050, _20464);
                _18048 = select(_18048, _4767, _20464);
                _18047 = _4778 ? _18047 : _4771;
                _18046 = _4778 ? _18046 : _4874;
                _18044 = _4778 ? _4771 : _18044;
                _18042 = _4778 ? _4874 : _18042;
                _18041++;
                continue;
            }
            float _4794 = _18042 - _18044;
            _18053 = mix(_18048, _18050, float2(fast::clamp(_4794 / fast::max(_4794 - (_18046 - _18047), 9.9999997473787516355514526367188e-06), 0.0, 1.0)));
            break;
        } while(false);
        if (_3905)
        {
            float3 _4891 = float3(_18053, 0.0);
            float4 _4892 = _1031.sample(_1031Smplr, _4891.xy, uint(rint(_4891.z)));
            float4 _19181;
            if (_354._m26 == 2)
            {
                float3 _19179;
                do
                {
                    int3 _4952 = clamp(int3(floor(((_3966._m0 - _354._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_354._m5._m3.xyz) - int3(1));
                    int _4979 = (((((_4952.z * int(_354._m5._m3.y)) + _4952.y) * int(_354._m5._m3.x)) + _4952.x) * 2) + 1;
                    if (_1400._m0[_4979] < 3)
                    {
                        _19179 = float3(0.0, 0.20000000298023223876953125, 1.0);
                        break;
                    }
                    else
                    {
                        if (_1400._m0[_4979] < 6)
                        {
                            _19179 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                            break;
                        }
                        else
                        {
                            if (_1400._m0[_4979] < 9)
                            {
                                _19179 = float3(1.0, 0.60000002384185791015625, 0.0);
                                break;
                            }
                        }
                    }
                    _19179 = float3(1.0, 0.100000001490116119384765625, 0.0);
                    break;
                } while(false);
                float3 _4901 = _19179 * (0.5 + dot(_4892.xyz, float3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625)));
                float4 _17373 = _4892;
                _17373.x = _4901.x;
                _17373.y = _4901.y;
                _17373.z = _4901.z;
                _19181 = _17373;
            }
            else
            {
                _19181 = _4892;
            }
            out.m_3900 = _19181;
            out.m_3900 *= _3966._m8;
            float _4998 = _3976 - _354._m17;
            float _5000 = fast::clamp(_4998 * 0.0078125, 0.0, 1.0);
            float3 _19293;
            float3 _19294;
            float3 _19299;
            float4 _19314;
            float3 _19318;
            if (_5000 < 1.0)
            {
                float4 _19221;
                float3 _19222;
                if ((_1055._m14 & 131072) == 131072)
                {
                    _19222 = fast::normalize(_3966._m3);
                    _19221 = float4(_19181.xyz, powr(1.0 + _1055._m11, 4.0));
                }
                else
                {
                    float3 _5132 = float3(_18053, 1.0);
                    float3 _5143 = float3(_1055._m9, _1055._m9, 1.0);
                    float3 _5168 = float3(_18053, 2.0);
                    float4 _5169 = _1031.sample(_1031Smplr, _5168.xy, uint(rint(_5168.z)));
                    float3 _5174 = _5169.xyz * _1055._m10;
                    float4 _17379;
                    _17379.x = _5174.x;
                    _17379.y = _5174.y;
                    _17379.z = _5174.z;
                    float2 _5201;
                    _5201.x = _1031.calculate_clamped_lod(_1031Smplr, _18053);
                    _5201.y = _1031.calculate_unclamped_lod(_1031Smplr, _18053);
                    float _5223 = powr(1.0 + (_1055._m11 * _5169.w), 4.0);
                    _19222 = fast::normalize(float3x3(_3966._m4, _3966._m5, _3966._m3) * (((_1031.sample(_1031Smplr, _5132.xy, uint(rint(_5132.z))).xyz * 2.0) - float3(1.0)) * _5143));
                    _19221 = float4(_17379.xyz * powr((_5223 + 8.0) / (powr(1.0 + _1055._m11, 4.0) + 8.0), 0.4545454680919647216796875), _5223 * fast::min(1.0 / (1.0 + (_5223 * ((1.0 / fast::clamp(length(((_1031.sample(_1031Smplr, _5132.xy, uint(rint(_5132.z)), level(0.0)).xyz * 2.0) - float3(1.0)) * _5143), 0.0, 1.0)) - 1.0))), 1.0 / (1.0 + (_5223 * ((1.0 / fast::clamp(length(((_1031.sample(_1031Smplr, _5132.xy, uint(rint(_5132.z)), level(fast::max(1.0, _5201.x))).xyz * 2.0) - float3(1.0)) * _5143), 0.0, 1.0)) - 1.0)))));
                }
                float3 _5294 = powr(fast::max(_19221.xyz, float3(0.0)), float3(2.2000000476837158203125));
                float4 _17394 = _19221;
                _17394.x = _5294.x;
                _17394.y = _5294.y;
                _17394.z = _5294.z;
                float _5302 = fract(sin(dot(_3966._m0, float3(12.98980045318603515625, 78.233001708984375, 45.16400146484375))) * 43758.546875) * 6.28318500518798828125;
                float _5012 = sin(_5302);
                float _5014 = cos(_5302);
                float3 _5417 = fast::normalize(_3966._m1);
                float _5438 = 0.5 * _5417.z;
                float4 _5476 = _1489.sample(_1489Smplr, _3966._m7);
                float4 _5483 = _1489.sample(_1489Smplr, _3966._m7);
                float _5448 = fast::max(0.25, _5476.y) * (1.0 - (_5483.x * _354._m16));
                float3 _19224;
                _19224 = float3(0.0);
                for (int _19223 = 0; _19223 < _354._m27; )
                {
                    float3 _5536 = (_354._m29[_19223]._m1.xyz * _354._m29[_19223]._m1.w) * _354._m13;
                    _19224 += (powr(fast::max(mix(float3(dot(_5536, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _5536, float3(_354._m14)), float3(0.0)), float3(2.2000000476837158203125)) * fast::max(_354._m29[_19223]._m0.z, 0.0));
                    _19223++;
                    continue;
                }
                float3 _5471 = (powr(fast::max((powr(float3(2.0) + _926.sample(_926Smplr, _5417, level(6.0)).xyz, float3(2.0)) * float3(_354._m12)) * _5448, float3(0.0)), float3(2.2000000476837158203125)) * mix(0.5, 1.0, 0.5 + _5438)) + (((_19224 * float3(0.1500000059604644775390625, 0.1599999964237213134765625, 0.0900000035762786865234375)) * powr(fast::max(float3(_5448), float3(0.0)), float3(2.2000000476837158203125))) * (0.5 - _5438));
                float3 _19236;
                float3 _19239;
                if (_354._m23 == 0)
                {
                    int3 _5577 = clamp(int3(floor(((_3966._m0 - _354._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_354._m5._m3.xyz) - int3(1));
                    int _5598 = ((((_5577.z * int(_354._m5._m3.y)) + _5577.y) * int(_354._m5._m3.x)) + _5577.x) * 2;
                    int _5604 = _5598 + 1;
                    float3 _19237;
                    float3 _19240;
                    _19240 = float3(0.0);
                    _19237 = float3(0.0);
                    float3 _19956;
                    float3 _19957;
                    for (int _19225 = 0; _19225 < _1400._m0[_5604]; _19240 = _19957, _19237 = _19956, _19225++)
                    {
                        int _5347 = _1400._m0[_5598] + _19225;
                        do
                        {
                            float3 _5644 = _3046._m1[_1417._m0[_5347]]._m0.xyz - _3966._m0;
                            float _5653 = fast::clamp(1.0 - (length(_5644) / _3046._m1[_1417._m0[_5347]]._m0.w), 0.0, 1.0);
                            if (_5653 <= 0.0)
                            {
                                _19957 = _19240;
                                _19956 = _19237;
                                break;
                            }
                            float3 _5667 = fast::normalize(_354._m2 * float4(_5644, 0.0)).xyz;
                            bool _5678 = _1055._m14 != 0;
                            float _5682 = dot(_5667, _19222);
                            float _19772;
                            if ((((_1055._m7 & 112) != int(0u)) || ((_1055._m7 & 8) != int(0u))) || _5678)
                            {
                                _19772 = abs(_5682);
                            }
                            else
                            {
                                _19772 = fast::max(0.0, _5682);
                            }
                            if ((_5653 * _19772) <= 0.0)
                            {
                                _19957 = _19240;
                                _19956 = _19237;
                                break;
                            }
                            float3 _5774 = (_3046._m1[_1417._m0[_5347]]._m1.xyz * _3046._m1[_1417._m0[_5347]]._m1.w) * _354._m13;
                            float3 _5787 = powr(fast::max(mix(float3(dot(_5774, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _5774, float3(_354._m14)) * _5653, float3(0.0)), float3(2.2000000476837158203125));
                            float _19830;
                            do
                            {
                                if (_3046._m1[_1417._m0[_5347]]._m2.x < 0.0)
                                {
                                    _19830 = 1.0;
                                    break;
                                }
                                float2 _5850 = float2(int2(_2224.get_width(), _2224.get_height()));
                                float2 _5857 = _3046._m1[_1417._m0[_5347]]._m2 / _5850;
                                float3 _5867 = _3966._m0 - _3046._m1[_1417._m0[_5347]]._m0.xyz;
                                float _5879 = ((_3046._m1[_1417._m0[_5347]]._m0.w * 3.0) * (length(_5867) / _3046._m1[_1417._m0[_5347]]._m0.w)) * 0.004999999888241291046142578125;
                                float3 _5901 = (_3966._m0 + ((_3966._m1 * _5879) * (1.0 - fast::max(dot(_3966._m1, fast::normalize(-_5867)), 0.0)))) - _3046._m1[_1417._m0[_5347]]._m0.xyz;
                                float _5907 = length(_5901) / _3046._m1[_1417._m0[_5347]]._m0.w;
                                float3 _6038 = abs(_5901);
                                float _6040 = _6038.x;
                                float _6042 = _6038.y;
                                bool _6043 = _6040 >= _6042;
                                bool _6051;
                                if (_6043)
                                {
                                    _6051 = _6040 >= _6038.z;
                                }
                                else
                                {
                                    _6051 = _6043;
                                }
                                int _19775;
                                if (_6051)
                                {
                                    _19775 = (_5901.x > 0.0) ? 0 : 1;
                                }
                                else
                                {
                                    bool _6077 = _6042 >= _6040;
                                    bool _6085;
                                    if (_6077)
                                    {
                                        _6085 = _6042 >= _6038.z;
                                    }
                                    else
                                    {
                                        _6085 = _6077;
                                    }
                                    int _19777;
                                    if (_6085)
                                    {
                                        _19777 = (_5901.y > 0.0) ? 2 : 3;
                                    }
                                    else
                                    {
                                        _19777 = (_5901.z > 0.0) ? 4 : 5;
                                    }
                                    _19775 = _19777;
                                }
                                float3 _19780;
                                float3 _19785;
                                if (_19775 == 0)
                                {
                                    _19785 = float3(0.0, -1.0, 0.0);
                                    _19780 = float3(0.0, 0.0, -1.0);
                                }
                                else
                                {
                                    float3 _19781;
                                    float3 _19786;
                                    if (_19775 == 1)
                                    {
                                        _19786 = float3(0.0, -1.0, 0.0);
                                        _19781 = float3(0.0, 0.0, 1.0);
                                    }
                                    else
                                    {
                                        float3 _19782;
                                        float3 _19787;
                                        if (_19775 == 2)
                                        {
                                            _19787 = float3(0.0, 0.0, 1.0);
                                            _19782 = float3(1.0, 0.0, 0.0);
                                        }
                                        else
                                        {
                                            bool _6149 = _19775 == 3;
                                            float3 _19783;
                                            if (_6149)
                                            {
                                                _19783 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                _19783 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_19775 == 4));
                                            }
                                            _19787 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_6149));
                                            _19782 = _19783;
                                        }
                                        _19786 = _19787;
                                        _19781 = _19782;
                                    }
                                    _19785 = _19786;
                                    _19780 = _19781;
                                }
                                float2 _5919 = float2(0.5) / _5850;
                                float2 _5922 = _5857 + _5919;
                                float2 _5928 = (_5857 + float2(0.03125)) - _5919;
                                float _5935 = _5653 * fast::clamp(1.0 - (_3976 * 0.00048828125), 0.0, 1.0);
                                int _19790;
                                if (_5935 > 0.300000011920928955078125)
                                {
                                    _19790 = 1;
                                }
                                else
                                {
                                    _19790 = (_5935 > 0.100000001490116119384765625) ? 2 : 4;
                                }
                                int _5948 = max(1, (_354._m18 / _19790));
                                float _19792;
                                _19792 = 0.0;
                                float _6022;
                                for (int _19791 = 0; _19791 < _5948; _19792 = _6022, _19791++)
                                {
                                    float3 _5994 = _5901 + (((_19780 * ((_5014 * _2491[_19791].x) - (_5012 * _2491[_19791].y))) - (_19785 * ((_5012 * _2491[_19791].x) + (_5014 * _2491[_19791].y)))) * _5879);
                                    float3 _6166 = abs(_5994);
                                    float _6168 = _6166.x;
                                    float _6170 = _6166.y;
                                    bool _6171 = _6168 >= _6170;
                                    bool _6179;
                                    if (_6171)
                                    {
                                        _6179 = _6168 >= _6166.z;
                                    }
                                    else
                                    {
                                        _6179 = _6171;
                                    }
                                    float _19793;
                                    float _19798;
                                    float _19803;
                                    int _19808;
                                    if (_6179)
                                    {
                                        bool _6185 = _5994.x > 0.0;
                                        float _19794;
                                        if (_6185)
                                        {
                                            _19794 = -_5994.z;
                                        }
                                        else
                                        {
                                            _19794 = _5994.z;
                                        }
                                        _19808 = _6185 ? 0 : 1;
                                        _19803 = _6168;
                                        _19798 = -_5994.y;
                                        _19793 = _19794;
                                    }
                                    else
                                    {
                                        bool _6205 = _6170 >= _6168;
                                        bool _6213;
                                        if (_6205)
                                        {
                                            _6213 = _6170 >= _6166.z;
                                        }
                                        else
                                        {
                                            _6213 = _6205;
                                        }
                                        float _19795;
                                        float _19800;
                                        float _19805;
                                        int _19810;
                                        if (_6213)
                                        {
                                            bool _6219 = _5994.y > 0.0;
                                            float _19801;
                                            if (_6219)
                                            {
                                                _19801 = _5994.z;
                                            }
                                            else
                                            {
                                                _19801 = -_5994.z;
                                            }
                                            _19810 = _6219 ? 2 : 3;
                                            _19805 = _6170;
                                            _19800 = _19801;
                                            _19795 = _5994.x;
                                        }
                                        else
                                        {
                                            bool _6237 = _5994.z > 0.0;
                                            float _19797;
                                            if (_6237)
                                            {
                                                _19797 = _5994.x;
                                            }
                                            else
                                            {
                                                _19797 = -_5994.x;
                                            }
                                            _19810 = _6237 ? 4 : 5;
                                            _19805 = _6166.z;
                                            _19800 = -_5994.y;
                                            _19795 = _19797;
                                        }
                                        _19808 = _19810;
                                        _19803 = _19805;
                                        _19798 = _19800;
                                        _19793 = _19795;
                                    }
                                    float2 _6262 = (float2(_19793, _19798) / float2(2.0 * _19803)) + float2(0.5);
                                    _6262.y = 1.0 - _6262.y;
                                    float3 _6018 = float3(fast::clamp(_5857 + (_6262 * float2(0.03125)), _5922, _5928), _5907);
                                    float _19813;
                                    do
                                    {
                                        if (_19808 == 0)
                                        {
                                            _19813 = _2224.sample_compare(_2224Smplr, _6018.xy, _5907);
                                            break;
                                        }
                                        else
                                        {
                                            if (_19808 == 1)
                                            {
                                                _19813 = _2235.sample_compare(_2235Smplr, _6018.xy, _5907);
                                                break;
                                            }
                                            else
                                            {
                                                if (_19808 == 2)
                                                {
                                                    _19813 = _2246.sample_compare(_2246Smplr, _6018.xy, _5907);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_19808 == 3)
                                                    {
                                                        _19813 = _2257.sample_compare(_2257Smplr, _6018.xy, _5907);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_19808 == 4)
                                                        {
                                                            _19813 = _2268.sample_compare(_2268Smplr, _6018.xy, _5907);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            _19813 = _2275.sample_compare(_2275Smplr, _6018.xy, _5907);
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
                                    _6022 = _19792 + _19813;
                                }
                                _19830 = _19792 / float(_5948);
                                break;
                            } while(false);
                            if (_19830 <= 0.0)
                            {
                                _19957 = _19240;
                                _19956 = _19237;
                                break;
                            }
                            bool _5715 = !_5678;
                            bool _5721;
                            if (_5715)
                            {
                                _5721 = _354._m19 != 0;
                            }
                            else
                            {
                                _5721 = _5715;
                            }
                            float _19943;
                            if (_5721)
                            {
                                float _19910;
                                do
                                {
                                    float3 _6356 = fast::normalize(float3(dot(_5667, _3966._m4), dot(_5667, _3966._m5), dot(_5667, _3966._m3)));
                                    float2 _6369 = ((_6356.xy / float2(fast::max(_6356.z, 0.100000001490116119384765625))) * _4621) * _4621;
                                    float _6375 = length(_6369) / exp2(_3983.y);
                                    float _6477 = fast::clamp((_6375 - 0.5) * 0.666666686534881591796875, 0.0, 1.0);
                                    if (_6477 <= 0.0)
                                    {
                                        _19910 = 1.0;
                                        break;
                                    }
                                    float3 _6484 = float3(_18053, 1.0);
                                    float4 _6486 = _1031.sample(_1031Smplr, _6484.xy, uint(rint(_6484.z)), level(_3983.y));
                                    float _6487 = _6486.w;
                                    float _6388 = 1.0 - _6487;
                                    float _6391 = _6477 * _6388;
                                    float _6408 = fast::clamp(ceil(((_6375 * _6391) * 2.0) * _354._m21), 1.0, 16.0 * _354._m21);
                                    float3 _6425 = float3((_6369 * _6391) * (float2(1.0) / float2(int3(_1031.get_width(), _1031.get_height(), _1031.get_array_size()).xy)), _6388) / float3(_6408);
                                    float _19905;
                                    float3 _19908;
                                    _19908 = float3(_18053, _6487);
                                    _19905 = 0.0;
                                    int _19904 = 0;
                                    for (;;)
                                    {
                                        bool _6437 = _19904 < int(_6408);
                                        bool _6443;
                                        if (_6437)
                                        {
                                            _6443 = (_19905 * 32.0) < 1.0;
                                        }
                                        else
                                        {
                                            _6443 = _6437;
                                        }
                                        if (_6443)
                                        {
                                            float3 _6447 = _19908 + _6425;
                                            float3 _6494 = float3(_6447.xy, 1.0);
                                            _19908 = _6447;
                                            _19905 = fast::max(_19905, _1031.sample(_1031Smplr, _6494.xy, uint(rint(_6494.z)), level(_3983.y)).w - _6447.z);
                                            _19904++;
                                            continue;
                                        }
                                        else
                                        {
                                            break;
                                        }
                                    }
                                    _19910 = fast::clamp(1.0 - (_19905 * 32.0), 0.0, 1.0);
                                    break;
                                } while(false);
                                float _5728 = _19830 * _19910;
                                if (_5728 <= 0.0)
                                {
                                    _19957 = _19240;
                                    _19956 = _19237;
                                    break;
                                }
                                _19943 = _5728;
                            }
                            else
                            {
                                _19943 = _19830;
                            }
                            _19957 = _19240 + ((_5787 * _19772) * _19943);
                            _19956 = _19237 + (((_5787 * _19943) * _17394.xyz) * powr(fast::max(0.0, dot(fast::normalize(_5667 + _3971), _19222)), _19221.w));
                            break;
                        } while(false);
                    }
                    _19239 = _19240;
                    _19236 = _19237;
                }
                else
                {
                    _19239 = float3(0.0);
                    _19236 = float3(0.0);
                }
                float3 _19235;
                float3 _19238;
                _19238 = _19239;
                _19235 = _19236;
                spvUnsafeArray<uint4, 4> _5315;
                float3 _20177;
                float3 _20178;
                for (int _19226 = 0; _19226 < _3076._m0; _19238 = _20178, _19235 = _20177, _19226++)
                {
                    _5315[0] = _3083._m1[0u];
                    _5315[1] = _3083._m1[1u];
                    _5315[2] = _3083._m1[2u];
                    _5315[3] = _3083._m1[3u];
                    if ((_5315[_19226 >> 7][(_19226 >> 5) & 3] & (1u << uint(_19226 & 31))) != 0u)
                    {
                        float3 _19739;
                        float3 _19740;
                        do
                        {
                            float3 _6570 = _3076._m1[_19226]._m0.xyz - _3966._m0;
                            float _6579 = fast::clamp(1.0 - (length(_6570) / _3076._m1[_19226]._m0.w), 0.0, 1.0);
                            if (_6579 <= 0.0)
                            {
                                _19740 = _19238;
                                _19739 = _19235;
                                break;
                            }
                            float3 _6593 = fast::normalize(_354._m2 * float4(_6570, 0.0)).xyz;
                            bool _6604 = _1055._m14 != 0;
                            float _6608 = dot(_6593, _19222);
                            float _19555;
                            if ((((_1055._m7 & 112) != int(0u)) || ((_1055._m7 & 8) != int(0u))) || _6604)
                            {
                                _19555 = abs(_6608);
                            }
                            else
                            {
                                _19555 = fast::max(0.0, _6608);
                            }
                            if ((_6579 * _19555) <= 0.0)
                            {
                                _19740 = _19238;
                                _19739 = _19235;
                                break;
                            }
                            float3 _6700 = (_3076._m1[_19226]._m1.xyz * _3076._m1[_19226]._m1.w) * _354._m13;
                            float3 _6713 = powr(fast::max(mix(float3(dot(_6700, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _6700, float3(_354._m14)) * _6579, float3(0.0)), float3(2.2000000476837158203125));
                            float _19613;
                            do
                            {
                                if (_3076._m1[_19226]._m2.x < 0.0)
                                {
                                    _19613 = 1.0;
                                    break;
                                }
                                float2 _6776 = float2(int2(_2224.get_width(), _2224.get_height()));
                                float2 _6783 = _3076._m1[_19226]._m2 / _6776;
                                float3 _6793 = _3966._m0 - _3076._m1[_19226]._m0.xyz;
                                float _6805 = ((_3076._m1[_19226]._m0.w * 3.0) * (length(_6793) / _3076._m1[_19226]._m0.w)) * 0.004999999888241291046142578125;
                                float3 _6827 = (_3966._m0 + ((_3966._m1 * _6805) * (1.0 - fast::max(dot(_3966._m1, fast::normalize(-_6793)), 0.0)))) - _3076._m1[_19226]._m0.xyz;
                                float _6833 = length(_6827) / _3076._m1[_19226]._m0.w;
                                float3 _6964 = abs(_6827);
                                float _6966 = _6964.x;
                                float _6968 = _6964.y;
                                bool _6969 = _6966 >= _6968;
                                bool _6977;
                                if (_6969)
                                {
                                    _6977 = _6966 >= _6964.z;
                                }
                                else
                                {
                                    _6977 = _6969;
                                }
                                int _19558;
                                if (_6977)
                                {
                                    _19558 = (_6827.x > 0.0) ? 0 : 1;
                                }
                                else
                                {
                                    bool _7003 = _6968 >= _6966;
                                    bool _7011;
                                    if (_7003)
                                    {
                                        _7011 = _6968 >= _6964.z;
                                    }
                                    else
                                    {
                                        _7011 = _7003;
                                    }
                                    int _19560;
                                    if (_7011)
                                    {
                                        _19560 = (_6827.y > 0.0) ? 2 : 3;
                                    }
                                    else
                                    {
                                        _19560 = (_6827.z > 0.0) ? 4 : 5;
                                    }
                                    _19558 = _19560;
                                }
                                float3 _19563;
                                float3 _19568;
                                if (_19558 == 0)
                                {
                                    _19568 = float3(0.0, -1.0, 0.0);
                                    _19563 = float3(0.0, 0.0, -1.0);
                                }
                                else
                                {
                                    float3 _19564;
                                    float3 _19569;
                                    if (_19558 == 1)
                                    {
                                        _19569 = float3(0.0, -1.0, 0.0);
                                        _19564 = float3(0.0, 0.0, 1.0);
                                    }
                                    else
                                    {
                                        float3 _19565;
                                        float3 _19570;
                                        if (_19558 == 2)
                                        {
                                            _19570 = float3(0.0, 0.0, 1.0);
                                            _19565 = float3(1.0, 0.0, 0.0);
                                        }
                                        else
                                        {
                                            bool _7075 = _19558 == 3;
                                            float3 _19566;
                                            if (_7075)
                                            {
                                                _19566 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                _19566 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_19558 == 4));
                                            }
                                            _19570 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_7075));
                                            _19565 = _19566;
                                        }
                                        _19569 = _19570;
                                        _19564 = _19565;
                                    }
                                    _19568 = _19569;
                                    _19563 = _19564;
                                }
                                float2 _6845 = float2(0.5) / _6776;
                                float2 _6848 = _6783 + _6845;
                                float2 _6854 = (_6783 + float2(0.03125)) - _6845;
                                float _6861 = _6579 * fast::clamp(1.0 - (_3976 * 0.00048828125), 0.0, 1.0);
                                int _19573;
                                if (_6861 > 0.300000011920928955078125)
                                {
                                    _19573 = 1;
                                }
                                else
                                {
                                    _19573 = (_6861 > 0.100000001490116119384765625) ? 2 : 4;
                                }
                                int _6874 = max(1, (_354._m18 / _19573));
                                float _19575;
                                _19575 = 0.0;
                                float _6948;
                                for (int _19574 = 0; _19574 < _6874; _19575 = _6948, _19574++)
                                {
                                    float3 _6920 = _6827 + (((_19563 * ((_5014 * _2491[_19574].x) - (_5012 * _2491[_19574].y))) - (_19568 * ((_5012 * _2491[_19574].x) + (_5014 * _2491[_19574].y)))) * _6805);
                                    float3 _7092 = abs(_6920);
                                    float _7094 = _7092.x;
                                    float _7096 = _7092.y;
                                    bool _7097 = _7094 >= _7096;
                                    bool _7105;
                                    if (_7097)
                                    {
                                        _7105 = _7094 >= _7092.z;
                                    }
                                    else
                                    {
                                        _7105 = _7097;
                                    }
                                    float _19576;
                                    float _19581;
                                    float _19586;
                                    int _19591;
                                    if (_7105)
                                    {
                                        bool _7111 = _6920.x > 0.0;
                                        float _19577;
                                        if (_7111)
                                        {
                                            _19577 = -_6920.z;
                                        }
                                        else
                                        {
                                            _19577 = _6920.z;
                                        }
                                        _19591 = _7111 ? 0 : 1;
                                        _19586 = _7094;
                                        _19581 = -_6920.y;
                                        _19576 = _19577;
                                    }
                                    else
                                    {
                                        bool _7131 = _7096 >= _7094;
                                        bool _7139;
                                        if (_7131)
                                        {
                                            _7139 = _7096 >= _7092.z;
                                        }
                                        else
                                        {
                                            _7139 = _7131;
                                        }
                                        float _19578;
                                        float _19583;
                                        float _19588;
                                        int _19593;
                                        if (_7139)
                                        {
                                            bool _7145 = _6920.y > 0.0;
                                            float _19584;
                                            if (_7145)
                                            {
                                                _19584 = _6920.z;
                                            }
                                            else
                                            {
                                                _19584 = -_6920.z;
                                            }
                                            _19593 = _7145 ? 2 : 3;
                                            _19588 = _7096;
                                            _19583 = _19584;
                                            _19578 = _6920.x;
                                        }
                                        else
                                        {
                                            bool _7163 = _6920.z > 0.0;
                                            float _19580;
                                            if (_7163)
                                            {
                                                _19580 = _6920.x;
                                            }
                                            else
                                            {
                                                _19580 = -_6920.x;
                                            }
                                            _19593 = _7163 ? 4 : 5;
                                            _19588 = _7092.z;
                                            _19583 = -_6920.y;
                                            _19578 = _19580;
                                        }
                                        _19591 = _19593;
                                        _19586 = _19588;
                                        _19581 = _19583;
                                        _19576 = _19578;
                                    }
                                    float2 _7188 = (float2(_19576, _19581) / float2(2.0 * _19586)) + float2(0.5);
                                    _7188.y = 1.0 - _7188.y;
                                    float3 _6944 = float3(fast::clamp(_6783 + (_7188 * float2(0.03125)), _6848, _6854), _6833);
                                    float _19596;
                                    do
                                    {
                                        if (_19591 == 0)
                                        {
                                            _19596 = _2224.sample_compare(_2224Smplr, _6944.xy, _6833);
                                            break;
                                        }
                                        else
                                        {
                                            if (_19591 == 1)
                                            {
                                                _19596 = _2235.sample_compare(_2235Smplr, _6944.xy, _6833);
                                                break;
                                            }
                                            else
                                            {
                                                if (_19591 == 2)
                                                {
                                                    _19596 = _2246.sample_compare(_2246Smplr, _6944.xy, _6833);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_19591 == 3)
                                                    {
                                                        _19596 = _2257.sample_compare(_2257Smplr, _6944.xy, _6833);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_19591 == 4)
                                                        {
                                                            _19596 = _2268.sample_compare(_2268Smplr, _6944.xy, _6833);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            _19596 = _2275.sample_compare(_2275Smplr, _6944.xy, _6833);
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
                                    _6948 = _19575 + _19596;
                                }
                                _19613 = _19575 / float(_6874);
                                break;
                            } while(false);
                            if (_19613 <= 0.0)
                            {
                                _19740 = _19238;
                                _19739 = _19235;
                                break;
                            }
                            bool _6641 = !_6604;
                            bool _6647;
                            if (_6641)
                            {
                                _6647 = _354._m19 != 0;
                            }
                            else
                            {
                                _6647 = _6641;
                            }
                            float _19726;
                            if (_6647)
                            {
                                float _19693;
                                do
                                {
                                    float3 _7282 = fast::normalize(float3(dot(_6593, _3966._m4), dot(_6593, _3966._m5), dot(_6593, _3966._m3)));
                                    float2 _7295 = ((_7282.xy / float2(fast::max(_7282.z, 0.100000001490116119384765625))) * _4621) * _4621;
                                    float _7301 = length(_7295) / exp2(_3983.y);
                                    float _7403 = fast::clamp((_7301 - 0.5) * 0.666666686534881591796875, 0.0, 1.0);
                                    if (_7403 <= 0.0)
                                    {
                                        _19693 = 1.0;
                                        break;
                                    }
                                    float3 _7410 = float3(_18053, 1.0);
                                    float4 _7412 = _1031.sample(_1031Smplr, _7410.xy, uint(rint(_7410.z)), level(_3983.y));
                                    float _7413 = _7412.w;
                                    float _7314 = 1.0 - _7413;
                                    float _7317 = _7403 * _7314;
                                    float _7334 = fast::clamp(ceil(((_7301 * _7317) * 2.0) * _354._m21), 1.0, 16.0 * _354._m21);
                                    float3 _7351 = float3((_7295 * _7317) * (float2(1.0) / float2(int3(_1031.get_width(), _1031.get_height(), _1031.get_array_size()).xy)), _7314) / float3(_7334);
                                    float _19688;
                                    float3 _19691;
                                    _19691 = float3(_18053, _7413);
                                    _19688 = 0.0;
                                    int _19687 = 0;
                                    for (;;)
                                    {
                                        bool _7363 = _19687 < int(_7334);
                                        bool _7369;
                                        if (_7363)
                                        {
                                            _7369 = (_19688 * 32.0) < 1.0;
                                        }
                                        else
                                        {
                                            _7369 = _7363;
                                        }
                                        if (_7369)
                                        {
                                            float3 _7373 = _19691 + _7351;
                                            float3 _7420 = float3(_7373.xy, 1.0);
                                            _19691 = _7373;
                                            _19688 = fast::max(_19688, _1031.sample(_1031Smplr, _7420.xy, uint(rint(_7420.z)), level(_3983.y)).w - _7373.z);
                                            _19687++;
                                            continue;
                                        }
                                        else
                                        {
                                            break;
                                        }
                                    }
                                    _19693 = fast::clamp(1.0 - (_19688 * 32.0), 0.0, 1.0);
                                    break;
                                } while(false);
                                float _6654 = _19613 * _19693;
                                if (_6654 <= 0.0)
                                {
                                    _19740 = _19238;
                                    _19739 = _19235;
                                    break;
                                }
                                _19726 = _6654;
                            }
                            else
                            {
                                _19726 = _19613;
                            }
                            _19740 = _19238 + ((_6713 * _19555) * _19726);
                            _19739 = _19235 + (((_6713 * _19726) * _17394.xyz) * powr(fast::max(0.0, dot(fast::normalize(_6593 + _3971), _19222)), _19221.w));
                            break;
                        } while(false);
                        _20178 = _19740;
                        _20177 = _19739;
                    }
                    else
                    {
                        _20178 = _19238;
                        _20177 = _19235;
                    }
                }
                float3 _19289;
                do
                {
                    float4 _7543 = _1474.sample(_1474Smplr, _3966._m7);
                    float3 _7551 = ((_7543.xyz * 2.0) - float3(1.0)) * _354._m15;
                    float _7469 = length(_7551);
                    if (_7469 == 0.0)
                    {
                        _19289 = _19238;
                        break;
                    }
                    float _7495 = _7469 * ((dot(_3966._m3, fast::normalize(float3x3(_354._m2[0].xyz, _354._m2[1].xyz, _354._m2[2].xyz) * _7551)) < (-0.25)) ? 0.25 : 1.0);
                    if (_7495 == 0.0)
                    {
                        _19289 = _19238;
                        break;
                    }
                    float3 _7511 = (_3966._m0 * 0.0500000007450580596923828125) + float3(float(_354._m11) * 0.0005000000237487256526947021484375);
                    float3 _7566 = floor(_7511);
                    float3 _7569 = _7511 - _7566;
                    float3 _7577 = (_7569 * _7569) * (float3(3.0) - (_7569 * 2.0));
                    float3 _7651 = fract(_7566 * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _7660 = _7651 + float3(dot(_7651, _7651.yxz + float3(19.1900005340576171875)));
                    float _7662 = _7660.x;
                    float _7664 = _7660.y;
                    float _7667 = _7660.z;
                    float3 _7694 = fract((_7566 + float3(1.0, 0.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _7703 = _7694 + float3(dot(_7694, _7694.yxz + float3(19.1900005340576171875)));
                    float _7705 = _7703.x;
                    float _7707 = _7703.y;
                    float _7710 = _7703.z;
                    float _7591 = _7577.x;
                    float3 _7737 = fract((_7566 + float3(0.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _7746 = _7737 + float3(dot(_7737, _7737.yxz + float3(19.1900005340576171875)));
                    float _7748 = _7746.x;
                    float _7750 = _7746.y;
                    float _7753 = _7746.z;
                    float3 _7780 = fract((_7566 + float3(1.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _7789 = _7780 + float3(dot(_7780, _7780.yxz + float3(19.1900005340576171875)));
                    float _7791 = _7789.x;
                    float _7793 = _7789.y;
                    float _7796 = _7789.z;
                    float _7609 = _7577.z;
                    float3 _7823 = fract((_7566 + float3(0.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _7832 = _7823 + float3(dot(_7823, _7823.yxz + float3(19.1900005340576171875)));
                    float _7834 = _7832.x;
                    float _7836 = _7832.y;
                    float _7839 = _7832.z;
                    float3 _7866 = fract((_7566 + float3(1.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _7875 = _7866 + float3(dot(_7866, _7866.yxz + float3(19.1900005340576171875)));
                    float _7877 = _7875.x;
                    float _7879 = _7875.y;
                    float _7882 = _7875.z;
                    float3 _7909 = fract((_7566 + float3(0.0, 1.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _7918 = _7909 + float3(dot(_7909, _7909.yxz + float3(19.1900005340576171875)));
                    float _7920 = _7918.x;
                    float _7922 = _7918.y;
                    float _7925 = _7918.z;
                    float3 _7952 = fract((_7566 + float3(1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _7961 = _7952 + float3(dot(_7952, _7952.yxz + float3(19.1900005340576171875)));
                    float _7963 = _7961.x;
                    float _7965 = _7961.y;
                    float _7968 = _7961.z;
                    float _7646 = mix(mix(mix(dot(_7569, float3(-1.0) + (fract(float3((_7662 + _7664) * _7667, (_7662 + _7667) * _7664, (_7664 + _7667) * _7662)) * 2.0)), dot(_7569 - float3(1.0, 0.0, 0.0), float3(-1.0) + (fract(float3((_7705 + _7707) * _7710, (_7705 + _7710) * _7707, (_7707 + _7710) * _7705)) * 2.0)), _7591), mix(dot(_7569 - float3(0.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_7748 + _7750) * _7753, (_7748 + _7753) * _7750, (_7750 + _7753) * _7748)) * 2.0)), dot(_7569 - float3(1.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_7791 + _7793) * _7796, (_7791 + _7796) * _7793, (_7793 + _7796) * _7791)) * 2.0)), _7591), _7609), mix(mix(dot(_7569 - float3(0.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_7834 + _7836) * _7839, (_7834 + _7839) * _7836, (_7836 + _7839) * _7834)) * 2.0)), dot(_7569 - float3(1.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_7877 + _7879) * _7882, (_7877 + _7882) * _7879, (_7879 + _7882) * _7877)) * 2.0)), _7591), mix(dot(_7569 - float3(0.0, 1.0, 1.0), float3(-1.0) + (fract(float3((_7920 + _7922) * _7925, (_7920 + _7925) * _7922, (_7922 + _7925) * _7920)) * 2.0)), dot(_7569 - float3(1.0), float3(-1.0) + (fract(float3((_7963 + _7965) * _7968, (_7963 + _7968) * _7965, (_7965 + _7968) * _7963)) * 2.0)), _7591), _7609), _7577.y);
                    _19289 = _19238 + fast::max(float3(0.0), ((_5471 + _19238) * _7495) * fast::clamp(powr(1.019999980926513671875 - abs(_7646), 5.0), 0.0, 1.0));
                    break;
                } while(false);
                bool _8018 = (_1055._m7 & 112) != int(0u);
                bool _8022 = (_1055._m7 & 8) != int(0u);
                bool _8025 = _1055._m14 != 0;
                float _8163 = 1.0 - fast::clamp(_4998 * 0.001953125, 0.0, 1.0);
                float3 _19291;
                float3 _19292;
                _19292 = _19289;
                _19291 = _19235;
                float3 _20191;
                float3 _20192;
                float _20347;
                float _19430;
                for (int _19290 = 0; _19290 < _354._m27; _19430 = _20347, _19292 = _20192, _19291 = _20191, _19290++)
                {
                    float3 _8047 = fast::normalize(_354._m2 * float4(_354._m29[_19290]._m0.xyz, 0.0)).xyz;
                    float _8051 = dot(_8047, _19222);
                    float _19398;
                    if ((_8018 || _8022) || _8025)
                    {
                        _19398 = abs(_8051);
                    }
                    else
                    {
                        _19398 = fast::max(0.0, _8051);
                    }
                    if (_19398 <= 0.0)
                    {
                        _20347 = _19430;
                        _20192 = _19292;
                        _20191 = _19291;
                        continue;
                    }
                    float _19447;
                    if (_354._m29[_19290]._m5 > 0.0)
                    {
                        float _8207 = mix(1.0, _1666.sample(_1666Smplr, (((_3966._m0.xy + (_354._m41.xy * (_354._m41.z - _3966._m0.z))) - _354._m40.xy) * _354._m40.zw), level(0.0)).x, _354._m29[_19290]._m5 * fast::clamp(1.0 - ((_3966._m0.z - _354._m41.z) * _354._m41.w), 0.0, 1.0));
                        if (_8207 <= 0.0)
                        {
                            _20347 = _19430;
                            _20192 = _19292;
                            _20191 = _19291;
                            continue;
                        }
                        _19447 = _8207;
                    }
                    else
                    {
                        _19447 = 1.0;
                    }
                    float _19425;
                    do
                    {
                        if (_354._m29[_19290]._m3 == 0)
                        {
                            _19425 = 1.0;
                            break;
                        }
                        float2 _8259 = float2(1.0) / float2(int3(_1782.get_width(), _1782.get_height(), _1782.get_array_size()).xy);
                        bool _19417;
                        float _19426;
                        int _19401 = 0;
                        for (;;)
                        {
                            if (_19401 < _354._m29[_19290]._m3)
                            {
                                int _8342 = _19401 / 4;
                                int _8344 = spvSMod(_19401, 4);
                                float4 _8360 = _354._m29[_19290]._m7[_19401] * float4(_3966._m0 + (_5417 * _354._m29[_19290]._m2[_8342][_8344]), 1.0);
                                float _8363 = _8360.x * 0.5;
                                float _8364 = _8363 + 0.5;
                                float _8367 = _8360.y * 0.5;
                                float _8368 = 0.5 - _8367;
                                float _8370 = _8360.z;
                                float3 _8371 = float3(_8364, _8368, _8370);
                                float _8387 = _8259.x * 2.0;
                                float _8388 = fast::min(fast::min(_8364, _8368), fast::min(0.5 - _8363, _8367 + 0.5)) - _8387;
                                if ((isunordered(_8388, 0.0) || _8388 < 0.0))
                                {
                                    _19401++;
                                    continue;
                                }
                                float _8436 = float(_354._m29[_19290]._m4 + _19401);
                                int _19402;
                                float _19403;
                                _19403 = 0.0;
                                _19402 = -1;
                                float _19424;
                                for (; _19402 <= 1; _19403 = _19424, _19402++)
                                {
                                    _19424 = _19403;
                                    for (int _19422 = -1; _19422 <= 1; )
                                    {
                                        float4 _8463 = float4(_8371.xy + (float2(float(_19402), float(_19422)) * _8259), _8436, _8370);
                                        _19424 += _1782.sample_compare(_1782Smplr, _8463.xy, uint(rint(_8463.z)), _8370);
                                        _19422++;
                                        continue;
                                    }
                                }
                                float _8477 = _19403 * 0.111111111938953399658203125;
                                int _8408 = _19401 + 1;
                                bool _8414 = _354._m29[_19290]._m6 > 0.0;
                                float _19404;
                                if ((_8408 == _354._m29[_19290]._m3) && _8414)
                                {
                                    _19404 = mix(1.0, _8477, fast::clamp(_8388 / _354._m29[_19290]._m6, 0.0, 1.0));
                                }
                                else
                                {
                                    _19404 = _8477;
                                }
                                float _8284 = _8388 * 10.0;
                                bool _8286 = _8284 < 1.0;
                                bool _8293;
                                if (_8286)
                                {
                                    _8293 = _8408 < _354._m29[_19290]._m3;
                                }
                                else
                                {
                                    _8293 = _8286;
                                }
                                float _19414;
                                if (_8293)
                                {
                                    float4 _8502 = _354._m29[_19290]._m7[_8408] * float4(_3966._m0 + (_5417 * _354._m29[_19290]._m2[_8408 / 4][spvSMod(_8408, 4)]), 1.0);
                                    float _8505 = _8502.x * 0.5;
                                    float _8506 = _8505 + 0.5;
                                    float _8509 = _8502.y * 0.5;
                                    float _8510 = 0.5 - _8509;
                                    float _8512 = _8502.z;
                                    float3 _8513 = float3(_8506, _8510, _8512);
                                    float _8530 = fast::min(fast::min(_8506, _8510), fast::min(0.5 - _8505, _8509 + 0.5)) - _8387;
                                    float _19415;
                                    if (_8530 >= 0.0)
                                    {
                                        float _8578 = float(_354._m29[_19290]._m4 + _8408);
                                        int _19409;
                                        float _19410;
                                        _19410 = 0.0;
                                        _19409 = -1;
                                        float _19421;
                                        for (; _19409 <= 1; _19410 = _19421, _19409++)
                                        {
                                            _19421 = _19410;
                                            for (int _19419 = -1; _19419 <= 1; )
                                            {
                                                float4 _8605 = float4(_8513.xy + (float2(float(_19409), float(_19419)) * _8259), _8578, _8512);
                                                _19421 += _1782.sample_compare(_1782Smplr, _8605.xy, uint(rint(_8605.z)), _8512);
                                                _19419++;
                                                continue;
                                            }
                                        }
                                        float _8619 = _19410 * 0.111111111938953399658203125;
                                        float _19411;
                                        if (((_19401 + 2) == _354._m29[_19290]._m3) && _8414)
                                        {
                                            _19411 = mix(1.0, _8619, fast::clamp(_8530 / _354._m29[_19290]._m6, 0.0, 1.0));
                                        }
                                        else
                                        {
                                            _19411 = _8619;
                                        }
                                        _19415 = mix(_19411, _19404, _8284);
                                    }
                                    else
                                    {
                                        float _19416;
                                        if (_8414)
                                        {
                                            _19416 = mix(1.0, _19404, _8284);
                                        }
                                        else
                                        {
                                            _19416 = _19404;
                                        }
                                        _19415 = _19416;
                                    }
                                    _19414 = _19415;
                                }
                                else
                                {
                                    _19414 = _19404;
                                }
                                _19426 = _19414;
                                _19417 = true;
                                break;
                            }
                            else
                            {
                                _19426 = _19430;
                                _19417 = false;
                                break;
                            }
                        }
                        if (_19417)
                        {
                            _19425 = _19426;
                            break;
                        }
                        _19425 = 1.0;
                        break;
                    } while(false);
                    float _8093 = _19447 * _19425;
                    if (_8093 <= 0.0)
                    {
                        _20347 = _19425;
                        _20192 = _19292;
                        _20191 = _19291;
                        continue;
                    }
                    bool _8099 = !_8025;
                    bool _8105;
                    if (_8099)
                    {
                        _8105 = _354._m19 != 0;
                    }
                    else
                    {
                        _8105 = _8099;
                    }
                    bool _8111;
                    if (_8105)
                    {
                        _8111 = _4621 != 0.0;
                    }
                    else
                    {
                        _8111 = _8105;
                    }
                    float _19545;
                    if (_8111 && (_8163 > 0.0))
                    {
                        float _19500;
                        do
                        {
                            float3 _8657 = fast::normalize(float3(dot(_8047, _3966._m4), dot(_8047, _3966._m5), dot(_8047, _3966._m3)));
                            float2 _8670 = ((_8657.xy / float2(fast::max(_8657.z, 0.100000001490116119384765625))) * _4621) * _4621;
                            float _8676 = length(_8670) / exp2(_3983.y);
                            float _8778 = fast::clamp((_8676 - 0.5) * 0.666666686534881591796875, 0.0, 1.0);
                            if (_8778 <= 0.0)
                            {
                                _19500 = 1.0;
                                break;
                            }
                            float3 _8785 = float3(_18053, 1.0);
                            float4 _8787 = _1031.sample(_1031Smplr, _8785.xy, uint(rint(_8785.z)), level(_3983.y));
                            float _8788 = _8787.w;
                            float _8689 = 1.0 - _8788;
                            float _8692 = _8778 * _8689;
                            float _8709 = fast::clamp(ceil(((_8676 * _8692) * 2.0) * _354._m21), 1.0, 16.0 * _354._m21);
                            float3 _8726 = float3((_8670 * _8692) * (float2(1.0) / float2(int3(_1031.get_width(), _1031.get_height(), _1031.get_array_size()).xy)), _8689) / float3(_8709);
                            float _19495;
                            float3 _19498;
                            _19498 = float3(_18053, _8788);
                            _19495 = 0.0;
                            int _19494 = 0;
                            for (;;)
                            {
                                bool _8738 = _19494 < int(_8709);
                                bool _8744;
                                if (_8738)
                                {
                                    _8744 = (_19495 * 32.0) < 1.0;
                                }
                                else
                                {
                                    _8744 = _8738;
                                }
                                if (_8744)
                                {
                                    float3 _8748 = _19498 + _8726;
                                    float3 _8795 = float3(_8748.xy, 1.0);
                                    _19498 = _8748;
                                    _19495 = fast::max(_19495, _1031.sample(_1031Smplr, _8795.xy, uint(rint(_8795.z)), level(_3983.y)).w - _8748.z);
                                    _19494++;
                                    continue;
                                }
                                else
                                {
                                    break;
                                }
                            }
                            _19500 = fast::clamp(1.0 - (_19495 * 32.0), 0.0, 1.0);
                            break;
                        } while(false);
                        float _8123 = _8093 * mix(1.0, _19500, _8163);
                        if (_8123 <= 0.0)
                        {
                            _20347 = _19425;
                            _20192 = _19292;
                            _20191 = _19291;
                            continue;
                        }
                        _19545 = _8123;
                    }
                    else
                    {
                        _19545 = _8093;
                    }
                    float3 _8818 = (_354._m29[_19290]._m1.xyz * _354._m29[_19290]._m1.w) * _354._m13;
                    float3 _8831 = powr(fast::max(mix(float3(dot(_8818, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _8818, float3(_354._m14)), float3(0.0)), float3(2.2000000476837158203125));
                    _20347 = _19425;
                    _20192 = _19292 + ((_8831 * _19398) * _19545);
                    _20191 = _19291 + (((_8831 * _19545) * _17394.xyz) * powr(fast::max(0.0, dot(fast::normalize(_8047 + _3971), _19222)), _19221.w));
                }
                _19318 = _19222;
                _19314 = _17394;
                _19299 = _19291;
                _19294 = _19292;
                _19293 = _5471;
            }
            else
            {
                _19318 = _18005;
                _19314 = _18015;
                _19299 = float3(0.0);
                _19294 = float3(0.0);
                _19293 = float3(0.0);
            }
            float3 _19308;
            float3 _19309;
            float3 _19310;
            if (_5000 > 0.0)
            {
                float3 _5038 = float3(_5000);
                bool _8883;
                if (_3905)
                {
                    _8883 = (_1055._m7 & 120) == 0;
                }
                else
                {
                    _8883 = _3905;
                }
                float3 _8886 = fast::normalize(_3966._m1);
                float3 _19296;
                _19296 = float3(0.0);
                float3 _20193;
                for (int _19295 = 0; _19295 < _354._m27; _19296 = _20193, _19295++)
                {
                    float _8899 = dot(_354._m29[_19295]._m0.xyz, _8886);
                    float _19376;
                    if (_8883)
                    {
                        _19376 = fast::max(0.0, _8899);
                    }
                    else
                    {
                        _19376 = abs(_8899);
                    }
                    if (_19376 <= 0.0)
                    {
                        _20193 = _19296;
                        continue;
                    }
                    float _19378;
                    if (_354._m29[_19295]._m5 > 0.0)
                    {
                        _19378 = mix(1.0, _1666.sample(_1666Smplr, (((_3966._m0.xy + (_354._m41.xy * (_354._m41.z - _3966._m0.z))) - _354._m40.xy) * _354._m40.zw), level(0.0)).x, _354._m29[_19295]._m5 * fast::clamp(1.0 - ((_3966._m0.z - _354._m41.z) * _354._m41.w), 0.0, 1.0));
                    }
                    else
                    {
                        _19378 = 1.0;
                    }
                    float _19391;
                    if (_19378 > 0.0)
                    {
                        float _19381;
                        do
                        {
                            int _9015 = _354._m29[_19295]._m3 - 1;
                            if (_9015 < 0)
                            {
                                _19381 = 1.0;
                                break;
                            }
                            float4 _9096 = _354._m29[_19295]._m7[_9015] * float4(_3966._m0 + (_8886 * _354._m29[_19295]._m2[_9015 / 4][spvSMod(_9015, 4)]), 1.0);
                            float _9099 = _9096.x * 0.5;
                            float _9100 = _9099 + 0.5;
                            float _9103 = _9096.y * 0.5;
                            float _9104 = 0.5 - _9103;
                            float _9106 = _9096.z;
                            float _9124 = fast::min(fast::min(_9100, _9104), fast::min(0.5 - _9099, _9103 + 0.5)) - ((float2(1.0) / float2(int3(_1782.get_width(), _1782.get_height(), _1782.get_array_size()).xy)).x * 2.0);
                            if ((isunordered(_9124, 0.0) || _9124 < 0.0))
                            {
                                _19381 = 1.0;
                                break;
                            }
                            float4 _9051 = float4(_9100, _9104, float(_354._m29[_19295]._m4 + _9015), _9106);
                            float _9053 = _1782.sample_compare(_1782Smplr, _9051.xy, uint(rint(_9051.z)), _9106);
                            float _19380;
                            if (_354._m29[_19295]._m6 > 0.0)
                            {
                                _19380 = mix(1.0, _9053, fast::clamp(_9124 / _354._m29[_19295]._m6, 0.0, 1.0));
                            }
                            else
                            {
                                _19380 = _9053;
                            }
                            _19381 = _19380;
                            break;
                        } while(false);
                        _19391 = _19378 * _19381;
                    }
                    else
                    {
                        _19391 = _19378;
                    }
                    float3 _9146 = (_354._m29[_19295]._m1.xyz * _354._m29[_19295]._m1.w) * _354._m13;
                    _20193 = _19296 + ((powr(fast::max(mix(float3(dot(_9146, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _9146, float3(_354._m14)), float3(0.0)), float3(2.2000000476837158203125)) * _19376) * _19391);
                }
                _19310 = mix(_19293, _3966._m9, _5038);
                _19309 = mix(_19294, _3966._m10 + _19296, _5038);
                _19308 = _19299 * (1.0 - _5000);
            }
            else
            {
                _19310 = _19293;
                _19309 = _19294;
                _19308 = _19299;
            }
            float4 _4041 = out.m_3900;
            float3 _9180 = powr(fast::max((powr(fast::max(_4041.xyz, float3(0.0)), float3(2.2000000476837158203125)) * (_19310 + _19309)) + _19308, float3(0.0)), float3(0.4545454680919647216796875));
            out.m_3900.x = _9180.x;
            out.m_3900.y = _9180.y;
            out.m_3900.z = _9180.z;
            if (_1055._m31 > 0.0)
            {
                float4 _9185 = _1489.sample(_1489Smplr, _3966._m7);
                float3 _19361;
                do
                {
                    float _9217 = 1.0 - _5000;
                    if (_9217 <= 0.0)
                    {
                        _19361 = out.m_3900.xyz;
                        break;
                    }
                    float3 _9228 = float3(_18053, 2.0);
                    float4 _9229 = _1031.sample(_1031Smplr, _9228.xy, uint(rint(_9228.z)));
                    float3x3 _9242 = transpose(float3x3(_354._m2[0].xyz, _354._m2[1].xyz, _354._m2[2].xyz));
                    float3 _9249 = _9242 * reflect(-_3971, _19318);
                    float _9333 = _9249.z;
                    float _9359 = fast::max(dot(_9249, _354._m31.xyz), 0.0);
                    float _9363 = 1.0 - abs(_9333);
                    float _19358;
                    do
                    {
                        if (_354._m7.z <= 0.0)
                        {
                            _19358 = 0.0;
                            break;
                        }
                        float3 _9418 = fast::normalize(_9249);
                        float _9420 = _9418.z;
                        float _19357;
                        if (_9420 > 0.0)
                        {
                            float3 _9484 = -(_9242 * _354._m2[3].xyz);
                            float _9424 = _9484.z;
                            _19357 = fast::clamp((fast::max(_354._m35 - _9424, 0.0) + (_354._m37 * exp((-fast::max(fast::max(_9424, _354._m35) - _354._m35, 0.0)) / _354._m37))) / (_9420 * _354._m7.y), 0.0, 1.0);
                        }
                        else
                        {
                            _19357 = 1.0;
                        }
                        _19358 = ((_354._m6.w * _354._m34) * (1.0 - smoothstep(0.0, _354._m7.z, _9420))) * mix(_19357, 1.0, _354._m36);
                        break;
                    } while(false);
                    float3 _19360;
                    _19360 = float3(0.0);
                    for (int _19359 = 0; _19359 < _354._m27; )
                    {
                        float3 _9548 = (_354._m29[_19359]._m1.xyz * _354._m29[_19359]._m1.w) * _354._m13;
                        _19360 += (powr(fast::max(mix(float3(dot(_9548, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _9548, float3(_354._m14)), float3(0.0)), float3(2.2000000476837158203125)) * fast::max(_354._m29[_19359]._m0.z, 0.0));
                        _19359++;
                        continue;
                    }
                    float3 _9266 = mix(_19360 * float3(0.1500000059604644775390625, 0.1599999964237213134765625, 0.0900000035762786865234375), powr(fast::max(mix((_926.sample(_926Smplr, float3(-_9249.x, _9249.y, _9333), level(fast::clamp(7.0 - log2(_19314.w + 1.0), 0.0, 6.0))).xyz * _354._m30.xyz) + (_354._m33.xyz * ((((((_9359 * _9359) * _9359) * _9359) * _9363) * _9363) + (0.5 * powr(_9359, 64.0)))), _354._m6.xyz, float3(fast::max(_19358, _354._m6.w * _354._m30.w))), float3(0.0)), float3(2.2000000476837158203125)), float3(smoothstep(-0.100000001490116119384765625, 0.100000001490116119384765625, _9333)));
                    float _9279 = 1.0 - fast::clamp(dot(_19318, _3971), 0.0, 1.0);
                    float _9282 = _9279 * _9279;
                    float3 _9289 = fast::clamp(powr(fast::max(_9229.xyz, float3(0.0)), float3(2.2000000476837158203125)) * _1055._m31, float3(0.0), float3(1.0));
                    _19361 = powr(fast::max(powr(fast::max(out.m_3900.xyz, float3(0.0)), float3(2.2000000476837158203125)) + (((((_9289 + ((float3(1.0) - _9289) * ((_9282 * _9282) * _9279))) * mix(float3(dot(_9266, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _9266, float3(0.1500000059604644775390625))) * powr(_9229.w, 4.0)) * (1.0 - (_9185.x * _354._m16))) * _9217), float3(0.0)), float3(0.4545454680919647216796875));
                    break;
                } while(false);
                out.m_3900.x = _19361.x;
                out.m_3900.y = _19361.y;
                out.m_3900.z = _19361.z;
            }
            float _9584 = _354._m6.w * _354._m34;
            float3 _9658 = transpose(float3x3(_354._m2[0].xyz, _354._m2[1].xyz, _354._m2[2].xyz)) * _354._m2[3].xyz;
            float3 _9659 = -_9658;
            float _9611 = _9659.z;
            float _9615 = fast::min(_9611, _3966._m0.z);
            float _9619 = fast::max(_9611, _3966._m0.z);
            float _9622 = _9619 - _9615;
            float _19367;
            if (_9622 > 1.0)
            {
                _19367 = ((fast::min(_9619, _354._m35) - fast::min(_9615, _354._m35)) + (_354._m37 * (exp((-fast::max(fast::max(_9615, _354._m35) - _354._m35, 0.0)) / _354._m37) - exp((-fast::max(fast::max(_9619, _354._m35) - _354._m35, 0.0)) / _354._m37)))) / _9622;
            }
            else
            {
                _19367 = exp((-fast::max((0.5 * (_9615 + _9619)) - _354._m35, 0.0)) / _354._m37);
            }
            float4 _4084 = out.m_3900;
            float3 _4091 = mix(_4084.xyz, _354._m6.xyz, float3(_9584 * smoothstep(_354._m7.x, fast::max(_354._m7.y, _354._m7.x + 1.0), _3976 * mix(_19367, 1.0, _354._m36))));
            out.m_3900.x = _4091.x;
            out.m_3900.y = _4091.y;
            out.m_3900.z = _4091.z;
            float _19372;
            do
            {
                if (_354._m6.w <= 0.0)
                {
                    _19372 = 0.0;
                    break;
                }
                float _19368;
                do
                {
                    if (_354._m28.y <= 0.0)
                    {
                        _19368 = 0.0;
                        break;
                    }
                    _19368 = smoothstep(_354._m28.x, fast::max(_354._m28.y, _354._m28.x + 1.0), distance(_9659, _3966._m0));
                    break;
                } while(false);
                float _19371;
                do
                {
                    if (_354._m7.w <= 0.0)
                    {
                        _19371 = 0.0;
                        break;
                    }
                    float _19370;
                    _19370 = 0.0;
                    for (int _19369 = 0; _19369 < 16; )
                    {
                        float2 _9826 = mix(_9659.xy, _3966._m0.xy, float2((float(_19369) + 0.5) * 0.0625));
                        float2 _9837 = fast::min(_9826 - _354._m8.xy, _354._m8.zw - _9826);
                        _19370 += (1.0 - smoothstep(0.0, _354._m7.w, fast::min(_9837.x, _9837.y)));
                        _19369++;
                        continue;
                    }
                    _19371 = 1.0 - exp(-(((_19370 * 0.375) * distance(_9659.xy, _3966._m0.xy)) / _354._m7.w));
                    break;
                } while(false);
                _19372 = _354._m6.w * fast::max(_19368, _19371);
                break;
            } while(false);
            if (_19372 > 0.0)
            {
                float4 _4107 = out.m_3900;
                float3 _9877 = fast::normalize(_3966._m0 + _9658);
                float4 _9911 = _926.sample(_926Smplr, float3(-_9877.x, _9877.yz));
                float _9934 = fast::max(dot(_9877, _354._m31.xyz), 0.0);
                float _9938 = 1.0 - abs(_9877.z);
                float _19374;
                do
                {
                    if (_354._m7.z <= 0.0)
                    {
                        _19374 = 0.0;
                        break;
                    }
                    float3 _9993 = fast::normalize(_9877);
                    float _9995 = _9993.z;
                    float _19373;
                    if (_9995 > 0.0)
                    {
                        _19373 = fast::clamp((fast::max(_354._m35 - _9611, 0.0) + (_354._m37 * exp((-fast::max(fast::max(_9611, _354._m35) - _354._m35, 0.0)) / _354._m37))) / (_9995 * _354._m7.y), 0.0, 1.0);
                    }
                    else
                    {
                        _19373 = 1.0;
                    }
                    _19374 = (_9584 * (1.0 - smoothstep(0.0, _354._m7.z, _9995))) * mix(_19373, 1.0, _354._m36);
                    break;
                } while(false);
                float3 _4115 = mix(_4107.xyz, mix((_9911.xyz * _354._m30.xyz) + (_354._m33.xyz * ((((((_9934 * _9934) * _9934) * _9934) * _9938) * _9938) + (0.5 * powr(_9934, 64.0)))), _354._m6.xyz, float3(fast::max(_19374, _354._m6.w * _354._m30.w))), float3(_19372));
                out.m_3900.x = _4115.x;
                out.m_3900.y = _4115.y;
                out.m_3900.z = _4115.z;
            }
        }
        else
        {
            bool _4128 = (_1055._m14 & 6291456) != 0;
            bool _4134;
            if (_4128)
            {
                _4134 = _3083._m2 >= 0;
            }
            else
            {
                _4134 = _4128;
            }
            bool _4142;
            if (_4134)
            {
                _4142 = _3083._m3 != 0;
            }
            else
            {
                _4142 = _4134;
            }
            float2 _18056;
            if (_4134)
            {
                _18056 = gl_FragCoord.xy / float2(_354._m0.zw);
            }
            else
            {
                _18056 = _18053;
            }
            float2 _18063;
            if (_4142)
            {
                float2 _17655 = _18056;
                _17655.x = 1.0 - _18056.x;
                _18063 = _17655;
            }
            else
            {
                _18063 = _18056;
            }
            bool _4174;
            if (_4134)
            {
                _4174 = (_1055._m14 & 16384) == 16384;
            }
            else
            {
                _4174 = _4134;
            }
            float2 _18064;
            if (_4174)
            {
                float3 _4180 = fast::normalize(_3966._m3);
                float3 _10080 = float3(_18053, 1.0);
                float4 _10081 = _1031.sample(_1031Smplr, _10080.xy, uint(rint(_10080.z)));
                float2 _4212 = (fast::normalize(float3x3(_3966._m4, _3966._m5, _4180) * (((_10081.xyz * 2.0) - float3(1.0)) * float3(_1055._m9, _1055._m9, 1.0))) - _4180).xy * _1055._m23;
                float _4215 = -_4212.y;
                float2 _17658 = _4212;
                _17658.y = _4215;
                float2 _18060;
                if (_4142)
                {
                    _18060 = float2(-_4212.x, _4215);
                }
                else
                {
                    _18060 = _17658;
                }
                _18064 = _18063 + _18060;
            }
            else
            {
                _18064 = _18063;
            }
            float2 _18069;
            if ((_1055._m14 & 32768) == 32768)
            {
                float4 _4258 = _4245.sample(_4245Smplr, (select(_18064, _3966._m6, bool2(_4134)) + float2((float(_354._m11) * _1055._m6.x) * 0.00012500000593718141317367553710938)));
                float2 _4264 = (_4258.xy - float2(0.5)) * _1055._m6.y;
                float2 _18070;
                if (_4134)
                {
                    float2 _4271 = dfdx(_3966._m6);
                    float2 _4275 = dfdy(_3966._m6);
                    float _4278 = _4271.x;
                    float _4280 = _4275.y;
                    float _4283 = _4275.x;
                    float _4285 = _4271.y;
                    float _4287 = (_4278 * _4280) - (_4283 * _4285);
                    float2 _18071;
                    if (abs(_4287) > 9.9999999600419720025001879548654e-13)
                    {
                        float _4298 = _4264.x;
                        float _4303 = _4264.y;
                        float2 _4320 = float2((_4280 * _4298) - (_4283 * _4303), (_4278 * _4303) - (_4285 * _4298)) / float2(_4287);
                        float2 _18067;
                        if (_4142)
                        {
                            float2 _17676 = _4320;
                            _17676.x = -_4320.x;
                            _18067 = _17676;
                        }
                        else
                        {
                            _18067 = _4320;
                        }
                        _18071 = _18064 + (_18067 / float2(_354._m0.zw));
                    }
                    else
                    {
                        _18071 = _18064;
                    }
                    _18070 = _18071;
                }
                else
                {
                    _18070 = _18064 + _4264;
                }
                _18069 = _18070;
            }
            else
            {
                _18069 = _18064;
            }
            float4 _18075;
            if (_4134)
            {
                float3 _4350 = float3(_18069, float(_3083._m2));
                _18075 = float4(_3947.sample(_3947Smplr, _4350.xy, uint(rint(_4350.z))).xyz, 1.0);
            }
            else
            {
                float4 _18076;
                if ((_1055._m14 & 33554432) == 33554432)
                {
                    float3 _10151 = transpose(float3x3(_354._m2[0].xyz, _354._m2[1].xyz, _354._m2[2].xyz)) * _354._m2[3].xyz;
                    float3 _10152 = -_10151;
                    float3 _10107 = fast::normalize(_3966._m0 + _10151);
                    float3 _10112 = faceforward(fast::normalize(_3966._m1), _10107, _3966._m1);
                    float _10117 = fast::clamp(1.0 + dot(_10112, _10107), 0.0, 1.0);
                    float3 _10120 = reflect(_10107, _10112);
                    float4 _10168 = _926.sample(_926Smplr, float3(-_10120.x, _10120.yz));
                    float _10191 = fast::max(dot(_10120, _354._m31.xyz), 0.0);
                    float _10195 = 1.0 - abs(_10120.z);
                    float _18074;
                    do
                    {
                        if (_354._m7.z <= 0.0)
                        {
                            _18074 = 0.0;
                            break;
                        }
                        float3 _10250 = fast::normalize(_10120);
                        float _10252 = _10250.z;
                        float _18073;
                        if (_10252 > 0.0)
                        {
                            float _10256 = _10152.z;
                            _18073 = fast::clamp((fast::max(_354._m35 - _10256, 0.0) + (_354._m37 * exp((-fast::max(fast::max(_10256, _354._m35) - _354._m35, 0.0)) / _354._m37))) / (_10252 * _354._m7.y), 0.0, 1.0);
                        }
                        else
                        {
                            _18073 = 1.0;
                        }
                        _18074 = ((_354._m6.w * _354._m34) * (1.0 - smoothstep(0.0, _354._m7.z, _10252))) * mix(_18073, 1.0, _354._m36);
                        break;
                    } while(false);
                    float3 _10179 = mix((_10168.xyz * _354._m30.xyz) + (_354._m33.xyz * ((((((_10191 * _10191) * _10191) * _10191) * _10195) * _10195) + (0.5 * powr(_10191, 64.0)))), _354._m6.xyz, float3(fast::max(_18074, _354._m6.w * _354._m30.w)));
                    _18076 = float4(_10179, mix(0.07999999821186065673828125, 1.0, (((_10117 * _10117) * _10117) * _10117) * _10117));
                }
                else
                {
                    float4 _18072;
                    do
                    {
                        if ((_1055._m14 & 2048) == 2048)
                        {
                            _18072 = mix(_1210.sample(_1210Smplr, _18069), _1214.sample(_1214Smplr, _18069), float4(_1055._m21));
                            break;
                        }
                        _18072 = _1210.sample(_1210Smplr, _18069);
                        break;
                    } while(false);
                    _18076 = _18072;
                }
                _18075 = _18076;
            }
            float4 _4383 = _18075 * _3966._m8;
            float4 _18079;
            if (_354._m26 == 2)
            {
                float3 _18077;
                do
                {
                    int3 _10414 = clamp(int3(floor(((_3966._m0 - _354._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_354._m5._m3.xyz) - int3(1));
                    int _10441 = (((((_10414.z * int(_354._m5._m3.y)) + _10414.y) * int(_354._m5._m3.x)) + _10414.x) * 2) + 1;
                    if (_1400._m0[_10441] < 3)
                    {
                        _18077 = float3(0.0, 0.20000000298023223876953125, 1.0);
                        break;
                    }
                    else
                    {
                        if (_1400._m0[_10441] < 6)
                        {
                            _18077 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                            break;
                        }
                        else
                        {
                            if (_1400._m0[_10441] < 9)
                            {
                                _18077 = float3(1.0, 0.60000002384185791015625, 0.0);
                                break;
                            }
                        }
                    }
                    _18077 = float3(1.0, 0.100000001490116119384765625, 0.0);
                    break;
                } while(false);
                float3 _10363 = _18077 * (0.5 + dot(_4383.xyz, float3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625)));
                float4 _17688 = _4383;
                _17688.x = _10363.x;
                _17688.y = _10363.y;
                _17688.z = _10363.z;
                _18079 = _17688;
            }
            else
            {
                _18079 = _4383;
            }
            out.m_3900 = _18079;
            if ((_1055._m14 & 65536) == 65536)
            {
                float _10460 = _3976 - _354._m17;
                float _10462 = fast::clamp(_10460 * 0.0078125, 0.0, 1.0);
                float3 _18458;
                float3 _18459;
                float3 _18464;
                if (_10462 < 1.0)
                {
                    float4 _18386;
                    float3 _18387;
                    if ((_1055._m14 & 131072) == 131072)
                    {
                        _18387 = fast::normalize(_3966._m3);
                        _18386 = float4(_18079.xyz, powr(1.0 + _1055._m11, 4.0));
                    }
                    else
                    {
                        float3 _10594 = float3(_18053, 1.0);
                        float3 _10605 = float3(_1055._m9, _1055._m9, 1.0);
                        float3 _10630 = float3(_18053, 2.0);
                        float4 _10631 = _1031.sample(_1031Smplr, _10630.xy, uint(rint(_10630.z)));
                        float3 _10636 = _10631.xyz * _1055._m10;
                        float4 _17694;
                        _17694.x = _10636.x;
                        _17694.y = _10636.y;
                        _17694.z = _10636.z;
                        float2 _10663;
                        _10663.x = _1031.calculate_clamped_lod(_1031Smplr, _18053);
                        _10663.y = _1031.calculate_unclamped_lod(_1031Smplr, _18053);
                        float _10685 = powr(1.0 + (_1055._m11 * _10631.w), 4.0);
                        _18387 = fast::normalize(float3x3(_3966._m4, _3966._m5, _3966._m3) * (((_1031.sample(_1031Smplr, _10594.xy, uint(rint(_10594.z))).xyz * 2.0) - float3(1.0)) * _10605));
                        _18386 = float4(_17694.xyz * powr((_10685 + 8.0) / (powr(1.0 + _1055._m11, 4.0) + 8.0), 0.4545454680919647216796875), _10685 * fast::min(1.0 / (1.0 + (_10685 * ((1.0 / fast::clamp(length(((_1031.sample(_1031Smplr, _10594.xy, uint(rint(_10594.z)), level(0.0)).xyz * 2.0) - float3(1.0)) * _10605), 0.0, 1.0)) - 1.0))), 1.0 / (1.0 + (_10685 * ((1.0 / fast::clamp(length(((_1031.sample(_1031Smplr, _10594.xy, uint(rint(_10594.z)), level(fast::max(1.0, _10663.x))).xyz * 2.0) - float3(1.0)) * _10605), 0.0, 1.0)) - 1.0)))));
                    }
                    float3 _10756 = powr(fast::max(_18386.xyz, float3(0.0)), float3(2.2000000476837158203125));
                    float4 _17709;
                    _17709.x = _10756.x;
                    _17709.y = _10756.y;
                    _17709.z = _10756.z;
                    float _10764 = fract(sin(dot(_3966._m0, float3(12.98980045318603515625, 78.233001708984375, 45.16400146484375))) * 43758.546875) * 6.28318500518798828125;
                    float _10474 = sin(_10764);
                    float _10476 = cos(_10764);
                    float3 _10879 = fast::normalize(_3966._m1);
                    float _10900 = 0.5 * _10879.z;
                    float4 _10938 = _1489.sample(_1489Smplr, _3966._m7);
                    float4 _10945 = _1489.sample(_1489Smplr, _3966._m7);
                    float _10910 = fast::max(0.25, _10938.y) * (1.0 - (_10945.x * _354._m16));
                    float3 _18389;
                    _18389 = float3(0.0);
                    for (int _18388 = 0; _18388 < _354._m27; )
                    {
                        float3 _10998 = (_354._m29[_18388]._m1.xyz * _354._m29[_18388]._m1.w) * _354._m13;
                        _18389 += (powr(fast::max(mix(float3(dot(_10998, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _10998, float3(_354._m14)), float3(0.0)), float3(2.2000000476837158203125)) * fast::max(_354._m29[_18388]._m0.z, 0.0));
                        _18388++;
                        continue;
                    }
                    float3 _10933 = (powr(fast::max((powr(float3(2.0) + _926.sample(_926Smplr, _10879, level(6.0)).xyz, float3(2.0)) * float3(_354._m12)) * _10910, float3(0.0)), float3(2.2000000476837158203125)) * mix(0.5, 1.0, 0.5 + _10900)) + (((_18389 * float3(0.1500000059604644775390625, 0.1599999964237213134765625, 0.0900000035762786865234375)) * powr(fast::max(float3(_10910), float3(0.0)), float3(2.2000000476837158203125))) * (0.5 - _10900));
                    float3 _18401;
                    float3 _18404;
                    if (_354._m23 == 0)
                    {
                        int3 _11039 = clamp(int3(floor(((_3966._m0 - _354._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_354._m5._m3.xyz) - int3(1));
                        int _11060 = ((((_11039.z * int(_354._m5._m3.y)) + _11039.y) * int(_354._m5._m3.x)) + _11039.x) * 2;
                        int _11066 = _11060 + 1;
                        float3 _18402;
                        float3 _18405;
                        _18405 = float3(0.0);
                        _18402 = float3(0.0);
                        float3 _19147;
                        float3 _19148;
                        for (int _18390 = 0; _18390 < _1400._m0[_11066]; _18405 = _19148, _18402 = _19147, _18390++)
                        {
                            int _10809 = _1400._m0[_11060] + _18390;
                            do
                            {
                                float3 _11106 = _3046._m1[_1417._m0[_10809]]._m0.xyz - _3966._m0;
                                float _11115 = fast::clamp(1.0 - (length(_11106) / _3046._m1[_1417._m0[_10809]]._m0.w), 0.0, 1.0);
                                if (_11115 <= 0.0)
                                {
                                    _19148 = _18405;
                                    _19147 = _18402;
                                    break;
                                }
                                float3 _11129 = fast::normalize(_354._m2 * float4(_11106, 0.0)).xyz;
                                bool _11140 = _1055._m14 != 0;
                                float _11144 = dot(_11129, _18387);
                                float _18963;
                                if ((((_1055._m7 & 112) != int(0u)) || ((_1055._m7 & 8) != int(0u))) || _11140)
                                {
                                    _18963 = abs(_11144);
                                }
                                else
                                {
                                    _18963 = fast::max(0.0, _11144);
                                }
                                if ((_11115 * _18963) <= 0.0)
                                {
                                    _19148 = _18405;
                                    _19147 = _18402;
                                    break;
                                }
                                float3 _11236 = (_3046._m1[_1417._m0[_10809]]._m1.xyz * _3046._m1[_1417._m0[_10809]]._m1.w) * _354._m13;
                                float3 _11249 = powr(fast::max(mix(float3(dot(_11236, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _11236, float3(_354._m14)) * _11115, float3(0.0)), float3(2.2000000476837158203125));
                                float _19021;
                                do
                                {
                                    if (_3046._m1[_1417._m0[_10809]]._m2.x < 0.0)
                                    {
                                        _19021 = 1.0;
                                        break;
                                    }
                                    float2 _11312 = float2(int2(_2224.get_width(), _2224.get_height()));
                                    float2 _11319 = _3046._m1[_1417._m0[_10809]]._m2 / _11312;
                                    float3 _11329 = _3966._m0 - _3046._m1[_1417._m0[_10809]]._m0.xyz;
                                    float _11341 = ((_3046._m1[_1417._m0[_10809]]._m0.w * 3.0) * (length(_11329) / _3046._m1[_1417._m0[_10809]]._m0.w)) * 0.004999999888241291046142578125;
                                    float3 _11363 = (_3966._m0 + ((_3966._m1 * _11341) * (1.0 - fast::max(dot(_3966._m1, fast::normalize(-_11329)), 0.0)))) - _3046._m1[_1417._m0[_10809]]._m0.xyz;
                                    float _11369 = length(_11363) / _3046._m1[_1417._m0[_10809]]._m0.w;
                                    float3 _11500 = abs(_11363);
                                    float _11502 = _11500.x;
                                    float _11504 = _11500.y;
                                    bool _11505 = _11502 >= _11504;
                                    bool _11513;
                                    if (_11505)
                                    {
                                        _11513 = _11502 >= _11500.z;
                                    }
                                    else
                                    {
                                        _11513 = _11505;
                                    }
                                    int _18966;
                                    if (_11513)
                                    {
                                        _18966 = (_11363.x > 0.0) ? 0 : 1;
                                    }
                                    else
                                    {
                                        bool _11539 = _11504 >= _11502;
                                        bool _11547;
                                        if (_11539)
                                        {
                                            _11547 = _11504 >= _11500.z;
                                        }
                                        else
                                        {
                                            _11547 = _11539;
                                        }
                                        int _18968;
                                        if (_11547)
                                        {
                                            _18968 = (_11363.y > 0.0) ? 2 : 3;
                                        }
                                        else
                                        {
                                            _18968 = (_11363.z > 0.0) ? 4 : 5;
                                        }
                                        _18966 = _18968;
                                    }
                                    float3 _18971;
                                    float3 _18976;
                                    if (_18966 == 0)
                                    {
                                        _18976 = float3(0.0, -1.0, 0.0);
                                        _18971 = float3(0.0, 0.0, -1.0);
                                    }
                                    else
                                    {
                                        float3 _18972;
                                        float3 _18977;
                                        if (_18966 == 1)
                                        {
                                            _18977 = float3(0.0, -1.0, 0.0);
                                            _18972 = float3(0.0, 0.0, 1.0);
                                        }
                                        else
                                        {
                                            float3 _18973;
                                            float3 _18978;
                                            if (_18966 == 2)
                                            {
                                                _18978 = float3(0.0, 0.0, 1.0);
                                                _18973 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                bool _11611 = _18966 == 3;
                                                float3 _18974;
                                                if (_11611)
                                                {
                                                    _18974 = float3(1.0, 0.0, 0.0);
                                                }
                                                else
                                                {
                                                    _18974 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_18966 == 4));
                                                }
                                                _18978 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_11611));
                                                _18973 = _18974;
                                            }
                                            _18977 = _18978;
                                            _18972 = _18973;
                                        }
                                        _18976 = _18977;
                                        _18971 = _18972;
                                    }
                                    float2 _11381 = float2(0.5) / _11312;
                                    float2 _11384 = _11319 + _11381;
                                    float2 _11390 = (_11319 + float2(0.03125)) - _11381;
                                    float _11397 = _11115 * fast::clamp(1.0 - (_3976 * 0.00048828125), 0.0, 1.0);
                                    int _18981;
                                    if (_11397 > 0.300000011920928955078125)
                                    {
                                        _18981 = 1;
                                    }
                                    else
                                    {
                                        _18981 = (_11397 > 0.100000001490116119384765625) ? 2 : 4;
                                    }
                                    int _11410 = max(1, (_354._m18 / _18981));
                                    float _18983;
                                    _18983 = 0.0;
                                    float _11484;
                                    for (int _18982 = 0; _18982 < _11410; _18983 = _11484, _18982++)
                                    {
                                        float3 _11456 = _11363 + (((_18971 * ((_10476 * _2491[_18982].x) - (_10474 * _2491[_18982].y))) - (_18976 * ((_10474 * _2491[_18982].x) + (_10476 * _2491[_18982].y)))) * _11341);
                                        float3 _11628 = abs(_11456);
                                        float _11630 = _11628.x;
                                        float _11632 = _11628.y;
                                        bool _11633 = _11630 >= _11632;
                                        bool _11641;
                                        if (_11633)
                                        {
                                            _11641 = _11630 >= _11628.z;
                                        }
                                        else
                                        {
                                            _11641 = _11633;
                                        }
                                        float _18984;
                                        float _18989;
                                        float _18994;
                                        int _18999;
                                        if (_11641)
                                        {
                                            bool _11647 = _11456.x > 0.0;
                                            float _18985;
                                            if (_11647)
                                            {
                                                _18985 = -_11456.z;
                                            }
                                            else
                                            {
                                                _18985 = _11456.z;
                                            }
                                            _18999 = _11647 ? 0 : 1;
                                            _18994 = _11630;
                                            _18989 = -_11456.y;
                                            _18984 = _18985;
                                        }
                                        else
                                        {
                                            bool _11667 = _11632 >= _11630;
                                            bool _11675;
                                            if (_11667)
                                            {
                                                _11675 = _11632 >= _11628.z;
                                            }
                                            else
                                            {
                                                _11675 = _11667;
                                            }
                                            float _18986;
                                            float _18991;
                                            float _18996;
                                            int _19001;
                                            if (_11675)
                                            {
                                                bool _11681 = _11456.y > 0.0;
                                                float _18992;
                                                if (_11681)
                                                {
                                                    _18992 = _11456.z;
                                                }
                                                else
                                                {
                                                    _18992 = -_11456.z;
                                                }
                                                _19001 = _11681 ? 2 : 3;
                                                _18996 = _11632;
                                                _18991 = _18992;
                                                _18986 = _11456.x;
                                            }
                                            else
                                            {
                                                bool _11699 = _11456.z > 0.0;
                                                float _18988;
                                                if (_11699)
                                                {
                                                    _18988 = _11456.x;
                                                }
                                                else
                                                {
                                                    _18988 = -_11456.x;
                                                }
                                                _19001 = _11699 ? 4 : 5;
                                                _18996 = _11628.z;
                                                _18991 = -_11456.y;
                                                _18986 = _18988;
                                            }
                                            _18999 = _19001;
                                            _18994 = _18996;
                                            _18989 = _18991;
                                            _18984 = _18986;
                                        }
                                        float2 _11724 = (float2(_18984, _18989) / float2(2.0 * _18994)) + float2(0.5);
                                        _11724.y = 1.0 - _11724.y;
                                        float3 _11480 = float3(fast::clamp(_11319 + (_11724 * float2(0.03125)), _11384, _11390), _11369);
                                        float _19004;
                                        do
                                        {
                                            if (_18999 == 0)
                                            {
                                                _19004 = _2224.sample_compare(_2224Smplr, _11480.xy, _11369);
                                                break;
                                            }
                                            else
                                            {
                                                if (_18999 == 1)
                                                {
                                                    _19004 = _2235.sample_compare(_2235Smplr, _11480.xy, _11369);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_18999 == 2)
                                                    {
                                                        _19004 = _2246.sample_compare(_2246Smplr, _11480.xy, _11369);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_18999 == 3)
                                                        {
                                                            _19004 = _2257.sample_compare(_2257Smplr, _11480.xy, _11369);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            if (_18999 == 4)
                                                            {
                                                                _19004 = _2268.sample_compare(_2268Smplr, _11480.xy, _11369);
                                                                break;
                                                            }
                                                            else
                                                            {
                                                                _19004 = _2275.sample_compare(_2275Smplr, _11480.xy, _11369);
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
                                        _11484 = _18983 + _19004;
                                    }
                                    _19021 = _18983 / float(_11410);
                                    break;
                                } while(false);
                                if (_19021 <= 0.0)
                                {
                                    _19148 = _18405;
                                    _19147 = _18402;
                                    break;
                                }
                                bool _11177 = !_11140;
                                bool _11183;
                                if (_11177)
                                {
                                    _11183 = _354._m19 != 0;
                                }
                                else
                                {
                                    _11183 = _11177;
                                }
                                float _19134;
                                if (_11183)
                                {
                                    float _19101;
                                    do
                                    {
                                        float3 _11818 = fast::normalize(float3(dot(_11129, _3966._m4), dot(_11129, _3966._m5), dot(_11129, _3966._m3)));
                                        float2 _11831 = ((_11818.xy / float2(fast::max(_11818.z, 0.100000001490116119384765625))) * _4621) * _4621;
                                        float _11837 = length(_11831) / exp2(_3983.y);
                                        float _11939 = fast::clamp((_11837 - 0.5) * 0.666666686534881591796875, 0.0, 1.0);
                                        if (_11939 <= 0.0)
                                        {
                                            _19101 = 1.0;
                                            break;
                                        }
                                        float3 _11946 = float3(_18053, 1.0);
                                        float4 _11948 = _1031.sample(_1031Smplr, _11946.xy, uint(rint(_11946.z)), level(_3983.y));
                                        float _11949 = _11948.w;
                                        float _11850 = 1.0 - _11949;
                                        float _11853 = _11939 * _11850;
                                        float _11870 = fast::clamp(ceil(((_11837 * _11853) * 2.0) * _354._m21), 1.0, 16.0 * _354._m21);
                                        float3 _11887 = float3((_11831 * _11853) * (float2(1.0) / float2(int3(_1031.get_width(), _1031.get_height(), _1031.get_array_size()).xy)), _11850) / float3(_11870);
                                        float _19096;
                                        float3 _19099;
                                        _19099 = float3(_18053, _11949);
                                        _19096 = 0.0;
                                        int _19095 = 0;
                                        for (;;)
                                        {
                                            bool _11899 = _19095 < int(_11870);
                                            bool _11905;
                                            if (_11899)
                                            {
                                                _11905 = (_19096 * 32.0) < 1.0;
                                            }
                                            else
                                            {
                                                _11905 = _11899;
                                            }
                                            if (_11905)
                                            {
                                                float3 _11909 = _19099 + _11887;
                                                float3 _11956 = float3(_11909.xy, 1.0);
                                                _19099 = _11909;
                                                _19096 = fast::max(_19096, _1031.sample(_1031Smplr, _11956.xy, uint(rint(_11956.z)), level(_3983.y)).w - _11909.z);
                                                _19095++;
                                                continue;
                                            }
                                            else
                                            {
                                                break;
                                            }
                                        }
                                        _19101 = fast::clamp(1.0 - (_19096 * 32.0), 0.0, 1.0);
                                        break;
                                    } while(false);
                                    float _11190 = _19021 * _19101;
                                    if (_11190 <= 0.0)
                                    {
                                        _19148 = _18405;
                                        _19147 = _18402;
                                        break;
                                    }
                                    _19134 = _11190;
                                }
                                else
                                {
                                    _19134 = _19021;
                                }
                                _19148 = _18405 + ((_11249 * _18963) * _19134);
                                _19147 = _18402 + (((_11249 * _19134) * _17709.xyz) * powr(fast::max(0.0, dot(fast::normalize(_11129 + _3971), _18387)), _18386.w));
                                break;
                            } while(false);
                        }
                        _18404 = _18405;
                        _18401 = _18402;
                    }
                    else
                    {
                        _18404 = float3(0.0);
                        _18401 = float3(0.0);
                    }
                    float3 _18400;
                    float3 _18403;
                    _18403 = _18404;
                    _18400 = _18401;
                    spvUnsafeArray<uint4, 4> _10777;
                    float3 _19997;
                    float3 _19998;
                    for (int _18391 = 0; _18391 < _3076._m0; _18403 = _19998, _18400 = _19997, _18391++)
                    {
                        _10777[0] = _3083._m1[0u];
                        _10777[1] = _3083._m1[1u];
                        _10777[2] = _3083._m1[2u];
                        _10777[3] = _3083._m1[3u];
                        if ((_10777[_18391 >> 7][(_18391 >> 5) & 3] & (1u << uint(_18391 & 31))) != 0u)
                        {
                            float3 _18930;
                            float3 _18931;
                            do
                            {
                                float3 _12032 = _3076._m1[_18391]._m0.xyz - _3966._m0;
                                float _12041 = fast::clamp(1.0 - (length(_12032) / _3076._m1[_18391]._m0.w), 0.0, 1.0);
                                if (_12041 <= 0.0)
                                {
                                    _18931 = _18403;
                                    _18930 = _18400;
                                    break;
                                }
                                float3 _12055 = fast::normalize(_354._m2 * float4(_12032, 0.0)).xyz;
                                bool _12066 = _1055._m14 != 0;
                                float _12070 = dot(_12055, _18387);
                                float _18746;
                                if ((((_1055._m7 & 112) != int(0u)) || ((_1055._m7 & 8) != int(0u))) || _12066)
                                {
                                    _18746 = abs(_12070);
                                }
                                else
                                {
                                    _18746 = fast::max(0.0, _12070);
                                }
                                if ((_12041 * _18746) <= 0.0)
                                {
                                    _18931 = _18403;
                                    _18930 = _18400;
                                    break;
                                }
                                float3 _12162 = (_3076._m1[_18391]._m1.xyz * _3076._m1[_18391]._m1.w) * _354._m13;
                                float3 _12175 = powr(fast::max(mix(float3(dot(_12162, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _12162, float3(_354._m14)) * _12041, float3(0.0)), float3(2.2000000476837158203125));
                                float _18804;
                                do
                                {
                                    if (_3076._m1[_18391]._m2.x < 0.0)
                                    {
                                        _18804 = 1.0;
                                        break;
                                    }
                                    float2 _12238 = float2(int2(_2224.get_width(), _2224.get_height()));
                                    float2 _12245 = _3076._m1[_18391]._m2 / _12238;
                                    float3 _12255 = _3966._m0 - _3076._m1[_18391]._m0.xyz;
                                    float _12267 = ((_3076._m1[_18391]._m0.w * 3.0) * (length(_12255) / _3076._m1[_18391]._m0.w)) * 0.004999999888241291046142578125;
                                    float3 _12289 = (_3966._m0 + ((_3966._m1 * _12267) * (1.0 - fast::max(dot(_3966._m1, fast::normalize(-_12255)), 0.0)))) - _3076._m1[_18391]._m0.xyz;
                                    float _12295 = length(_12289) / _3076._m1[_18391]._m0.w;
                                    float3 _12426 = abs(_12289);
                                    float _12428 = _12426.x;
                                    float _12430 = _12426.y;
                                    bool _12431 = _12428 >= _12430;
                                    bool _12439;
                                    if (_12431)
                                    {
                                        _12439 = _12428 >= _12426.z;
                                    }
                                    else
                                    {
                                        _12439 = _12431;
                                    }
                                    int _18749;
                                    if (_12439)
                                    {
                                        _18749 = (_12289.x > 0.0) ? 0 : 1;
                                    }
                                    else
                                    {
                                        bool _12465 = _12430 >= _12428;
                                        bool _12473;
                                        if (_12465)
                                        {
                                            _12473 = _12430 >= _12426.z;
                                        }
                                        else
                                        {
                                            _12473 = _12465;
                                        }
                                        int _18751;
                                        if (_12473)
                                        {
                                            _18751 = (_12289.y > 0.0) ? 2 : 3;
                                        }
                                        else
                                        {
                                            _18751 = (_12289.z > 0.0) ? 4 : 5;
                                        }
                                        _18749 = _18751;
                                    }
                                    float3 _18754;
                                    float3 _18759;
                                    if (_18749 == 0)
                                    {
                                        _18759 = float3(0.0, -1.0, 0.0);
                                        _18754 = float3(0.0, 0.0, -1.0);
                                    }
                                    else
                                    {
                                        float3 _18755;
                                        float3 _18760;
                                        if (_18749 == 1)
                                        {
                                            _18760 = float3(0.0, -1.0, 0.0);
                                            _18755 = float3(0.0, 0.0, 1.0);
                                        }
                                        else
                                        {
                                            float3 _18756;
                                            float3 _18761;
                                            if (_18749 == 2)
                                            {
                                                _18761 = float3(0.0, 0.0, 1.0);
                                                _18756 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                bool _12537 = _18749 == 3;
                                                float3 _18757;
                                                if (_12537)
                                                {
                                                    _18757 = float3(1.0, 0.0, 0.0);
                                                }
                                                else
                                                {
                                                    _18757 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_18749 == 4));
                                                }
                                                _18761 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_12537));
                                                _18756 = _18757;
                                            }
                                            _18760 = _18761;
                                            _18755 = _18756;
                                        }
                                        _18759 = _18760;
                                        _18754 = _18755;
                                    }
                                    float2 _12307 = float2(0.5) / _12238;
                                    float2 _12310 = _12245 + _12307;
                                    float2 _12316 = (_12245 + float2(0.03125)) - _12307;
                                    float _12323 = _12041 * fast::clamp(1.0 - (_3976 * 0.00048828125), 0.0, 1.0);
                                    int _18764;
                                    if (_12323 > 0.300000011920928955078125)
                                    {
                                        _18764 = 1;
                                    }
                                    else
                                    {
                                        _18764 = (_12323 > 0.100000001490116119384765625) ? 2 : 4;
                                    }
                                    int _12336 = max(1, (_354._m18 / _18764));
                                    float _18766;
                                    _18766 = 0.0;
                                    float _12410;
                                    for (int _18765 = 0; _18765 < _12336; _18766 = _12410, _18765++)
                                    {
                                        float3 _12382 = _12289 + (((_18754 * ((_10476 * _2491[_18765].x) - (_10474 * _2491[_18765].y))) - (_18759 * ((_10474 * _2491[_18765].x) + (_10476 * _2491[_18765].y)))) * _12267);
                                        float3 _12554 = abs(_12382);
                                        float _12556 = _12554.x;
                                        float _12558 = _12554.y;
                                        bool _12559 = _12556 >= _12558;
                                        bool _12567;
                                        if (_12559)
                                        {
                                            _12567 = _12556 >= _12554.z;
                                        }
                                        else
                                        {
                                            _12567 = _12559;
                                        }
                                        float _18767;
                                        float _18772;
                                        float _18777;
                                        int _18782;
                                        if (_12567)
                                        {
                                            bool _12573 = _12382.x > 0.0;
                                            float _18768;
                                            if (_12573)
                                            {
                                                _18768 = -_12382.z;
                                            }
                                            else
                                            {
                                                _18768 = _12382.z;
                                            }
                                            _18782 = _12573 ? 0 : 1;
                                            _18777 = _12556;
                                            _18772 = -_12382.y;
                                            _18767 = _18768;
                                        }
                                        else
                                        {
                                            bool _12593 = _12558 >= _12556;
                                            bool _12601;
                                            if (_12593)
                                            {
                                                _12601 = _12558 >= _12554.z;
                                            }
                                            else
                                            {
                                                _12601 = _12593;
                                            }
                                            float _18769;
                                            float _18774;
                                            float _18779;
                                            int _18784;
                                            if (_12601)
                                            {
                                                bool _12607 = _12382.y > 0.0;
                                                float _18775;
                                                if (_12607)
                                                {
                                                    _18775 = _12382.z;
                                                }
                                                else
                                                {
                                                    _18775 = -_12382.z;
                                                }
                                                _18784 = _12607 ? 2 : 3;
                                                _18779 = _12558;
                                                _18774 = _18775;
                                                _18769 = _12382.x;
                                            }
                                            else
                                            {
                                                bool _12625 = _12382.z > 0.0;
                                                float _18771;
                                                if (_12625)
                                                {
                                                    _18771 = _12382.x;
                                                }
                                                else
                                                {
                                                    _18771 = -_12382.x;
                                                }
                                                _18784 = _12625 ? 4 : 5;
                                                _18779 = _12554.z;
                                                _18774 = -_12382.y;
                                                _18769 = _18771;
                                            }
                                            _18782 = _18784;
                                            _18777 = _18779;
                                            _18772 = _18774;
                                            _18767 = _18769;
                                        }
                                        float2 _12650 = (float2(_18767, _18772) / float2(2.0 * _18777)) + float2(0.5);
                                        _12650.y = 1.0 - _12650.y;
                                        float3 _12406 = float3(fast::clamp(_12245 + (_12650 * float2(0.03125)), _12310, _12316), _12295);
                                        float _18787;
                                        do
                                        {
                                            if (_18782 == 0)
                                            {
                                                _18787 = _2224.sample_compare(_2224Smplr, _12406.xy, _12295);
                                                break;
                                            }
                                            else
                                            {
                                                if (_18782 == 1)
                                                {
                                                    _18787 = _2235.sample_compare(_2235Smplr, _12406.xy, _12295);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_18782 == 2)
                                                    {
                                                        _18787 = _2246.sample_compare(_2246Smplr, _12406.xy, _12295);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_18782 == 3)
                                                        {
                                                            _18787 = _2257.sample_compare(_2257Smplr, _12406.xy, _12295);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            if (_18782 == 4)
                                                            {
                                                                _18787 = _2268.sample_compare(_2268Smplr, _12406.xy, _12295);
                                                                break;
                                                            }
                                                            else
                                                            {
                                                                _18787 = _2275.sample_compare(_2275Smplr, _12406.xy, _12295);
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
                                        _12410 = _18766 + _18787;
                                    }
                                    _18804 = _18766 / float(_12336);
                                    break;
                                } while(false);
                                if (_18804 <= 0.0)
                                {
                                    _18931 = _18403;
                                    _18930 = _18400;
                                    break;
                                }
                                bool _12103 = !_12066;
                                bool _12109;
                                if (_12103)
                                {
                                    _12109 = _354._m19 != 0;
                                }
                                else
                                {
                                    _12109 = _12103;
                                }
                                float _18917;
                                if (_12109)
                                {
                                    float _18884;
                                    do
                                    {
                                        float3 _12744 = fast::normalize(float3(dot(_12055, _3966._m4), dot(_12055, _3966._m5), dot(_12055, _3966._m3)));
                                        float2 _12757 = ((_12744.xy / float2(fast::max(_12744.z, 0.100000001490116119384765625))) * _4621) * _4621;
                                        float _12763 = length(_12757) / exp2(_3983.y);
                                        float _12865 = fast::clamp((_12763 - 0.5) * 0.666666686534881591796875, 0.0, 1.0);
                                        if (_12865 <= 0.0)
                                        {
                                            _18884 = 1.0;
                                            break;
                                        }
                                        float3 _12872 = float3(_18053, 1.0);
                                        float4 _12874 = _1031.sample(_1031Smplr, _12872.xy, uint(rint(_12872.z)), level(_3983.y));
                                        float _12875 = _12874.w;
                                        float _12776 = 1.0 - _12875;
                                        float _12779 = _12865 * _12776;
                                        float _12796 = fast::clamp(ceil(((_12763 * _12779) * 2.0) * _354._m21), 1.0, 16.0 * _354._m21);
                                        float3 _12813 = float3((_12757 * _12779) * (float2(1.0) / float2(int3(_1031.get_width(), _1031.get_height(), _1031.get_array_size()).xy)), _12776) / float3(_12796);
                                        float _18879;
                                        float3 _18882;
                                        _18882 = float3(_18053, _12875);
                                        _18879 = 0.0;
                                        int _18878 = 0;
                                        for (;;)
                                        {
                                            bool _12825 = _18878 < int(_12796);
                                            bool _12831;
                                            if (_12825)
                                            {
                                                _12831 = (_18879 * 32.0) < 1.0;
                                            }
                                            else
                                            {
                                                _12831 = _12825;
                                            }
                                            if (_12831)
                                            {
                                                float3 _12835 = _18882 + _12813;
                                                float3 _12882 = float3(_12835.xy, 1.0);
                                                _18882 = _12835;
                                                _18879 = fast::max(_18879, _1031.sample(_1031Smplr, _12882.xy, uint(rint(_12882.z)), level(_3983.y)).w - _12835.z);
                                                _18878++;
                                                continue;
                                            }
                                            else
                                            {
                                                break;
                                            }
                                        }
                                        _18884 = fast::clamp(1.0 - (_18879 * 32.0), 0.0, 1.0);
                                        break;
                                    } while(false);
                                    float _12116 = _18804 * _18884;
                                    if (_12116 <= 0.0)
                                    {
                                        _18931 = _18403;
                                        _18930 = _18400;
                                        break;
                                    }
                                    _18917 = _12116;
                                }
                                else
                                {
                                    _18917 = _18804;
                                }
                                _18931 = _18403 + ((_12175 * _18746) * _18917);
                                _18930 = _18400 + (((_12175 * _18917) * _17709.xyz) * powr(fast::max(0.0, dot(fast::normalize(_12055 + _3971), _18387)), _18386.w));
                                break;
                            } while(false);
                            _19998 = _18931;
                            _19997 = _18930;
                        }
                        else
                        {
                            _19998 = _18403;
                            _19997 = _18400;
                        }
                    }
                    float3 _18454;
                    do
                    {
                        float4 _13005 = _1474.sample(_1474Smplr, _3966._m7);
                        float3 _13013 = ((_13005.xyz * 2.0) - float3(1.0)) * _354._m15;
                        float _12931 = length(_13013);
                        if (_12931 == 0.0)
                        {
                            _18454 = _18403;
                            break;
                        }
                        float _12957 = _12931 * ((dot(_3966._m3, fast::normalize(float3x3(_354._m2[0].xyz, _354._m2[1].xyz, _354._m2[2].xyz) * _13013)) < (-0.25)) ? 0.25 : 1.0);
                        if (_12957 == 0.0)
                        {
                            _18454 = _18403;
                            break;
                        }
                        float3 _12973 = (_3966._m0 * 0.0500000007450580596923828125) + float3(float(_354._m11) * 0.0005000000237487256526947021484375);
                        float3 _13028 = floor(_12973);
                        float3 _13031 = _12973 - _13028;
                        float3 _13039 = (_13031 * _13031) * (float3(3.0) - (_13031 * 2.0));
                        float3 _13113 = fract(_13028 * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _13122 = _13113 + float3(dot(_13113, _13113.yxz + float3(19.1900005340576171875)));
                        float _13124 = _13122.x;
                        float _13126 = _13122.y;
                        float _13129 = _13122.z;
                        float3 _13156 = fract((_13028 + float3(1.0, 0.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _13165 = _13156 + float3(dot(_13156, _13156.yxz + float3(19.1900005340576171875)));
                        float _13167 = _13165.x;
                        float _13169 = _13165.y;
                        float _13172 = _13165.z;
                        float _13053 = _13039.x;
                        float3 _13199 = fract((_13028 + float3(0.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _13208 = _13199 + float3(dot(_13199, _13199.yxz + float3(19.1900005340576171875)));
                        float _13210 = _13208.x;
                        float _13212 = _13208.y;
                        float _13215 = _13208.z;
                        float3 _13242 = fract((_13028 + float3(1.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _13251 = _13242 + float3(dot(_13242, _13242.yxz + float3(19.1900005340576171875)));
                        float _13253 = _13251.x;
                        float _13255 = _13251.y;
                        float _13258 = _13251.z;
                        float _13071 = _13039.z;
                        float3 _13285 = fract((_13028 + float3(0.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _13294 = _13285 + float3(dot(_13285, _13285.yxz + float3(19.1900005340576171875)));
                        float _13296 = _13294.x;
                        float _13298 = _13294.y;
                        float _13301 = _13294.z;
                        float3 _13328 = fract((_13028 + float3(1.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _13337 = _13328 + float3(dot(_13328, _13328.yxz + float3(19.1900005340576171875)));
                        float _13339 = _13337.x;
                        float _13341 = _13337.y;
                        float _13344 = _13337.z;
                        float3 _13371 = fract((_13028 + float3(0.0, 1.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _13380 = _13371 + float3(dot(_13371, _13371.yxz + float3(19.1900005340576171875)));
                        float _13382 = _13380.x;
                        float _13384 = _13380.y;
                        float _13387 = _13380.z;
                        float3 _13414 = fract((_13028 + float3(1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _13423 = _13414 + float3(dot(_13414, _13414.yxz + float3(19.1900005340576171875)));
                        float _13425 = _13423.x;
                        float _13427 = _13423.y;
                        float _13430 = _13423.z;
                        float _13108 = mix(mix(mix(dot(_13031, float3(-1.0) + (fract(float3((_13124 + _13126) * _13129, (_13124 + _13129) * _13126, (_13126 + _13129) * _13124)) * 2.0)), dot(_13031 - float3(1.0, 0.0, 0.0), float3(-1.0) + (fract(float3((_13167 + _13169) * _13172, (_13167 + _13172) * _13169, (_13169 + _13172) * _13167)) * 2.0)), _13053), mix(dot(_13031 - float3(0.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_13210 + _13212) * _13215, (_13210 + _13215) * _13212, (_13212 + _13215) * _13210)) * 2.0)), dot(_13031 - float3(1.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_13253 + _13255) * _13258, (_13253 + _13258) * _13255, (_13255 + _13258) * _13253)) * 2.0)), _13053), _13071), mix(mix(dot(_13031 - float3(0.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_13296 + _13298) * _13301, (_13296 + _13301) * _13298, (_13298 + _13301) * _13296)) * 2.0)), dot(_13031 - float3(1.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_13339 + _13341) * _13344, (_13339 + _13344) * _13341, (_13341 + _13344) * _13339)) * 2.0)), _13053), mix(dot(_13031 - float3(0.0, 1.0, 1.0), float3(-1.0) + (fract(float3((_13382 + _13384) * _13387, (_13382 + _13387) * _13384, (_13384 + _13387) * _13382)) * 2.0)), dot(_13031 - float3(1.0), float3(-1.0) + (fract(float3((_13425 + _13427) * _13430, (_13425 + _13430) * _13427, (_13427 + _13430) * _13425)) * 2.0)), _13053), _13071), _13039.y);
                        _18454 = _18403 + fast::max(float3(0.0), ((_10933 + _18403) * _12957) * fast::clamp(powr(1.019999980926513671875 - abs(_13108), 5.0), 0.0, 1.0));
                        break;
                    } while(false);
                    bool _13480 = (_1055._m7 & 112) != int(0u);
                    bool _13484 = (_1055._m7 & 8) != int(0u);
                    bool _13487 = _1055._m14 != 0;
                    float _13625 = 1.0 - fast::clamp(_10460 * 0.001953125, 0.0, 1.0);
                    float3 _18456;
                    float3 _18457;
                    _18457 = _18454;
                    _18456 = _18400;
                    float3 _20011;
                    float3 _20012;
                    float _20167;
                    float _18604;
                    for (int _18455 = 0; _18455 < _354._m27; _18604 = _20167, _18457 = _20012, _18456 = _20011, _18455++)
                    {
                        float3 _13509 = fast::normalize(_354._m2 * float4(_354._m29[_18455]._m0.xyz, 0.0)).xyz;
                        float _13513 = dot(_13509, _18387);
                        float _18572;
                        if ((_13480 || _13484) || _13487)
                        {
                            _18572 = abs(_13513);
                        }
                        else
                        {
                            _18572 = fast::max(0.0, _13513);
                        }
                        if (_18572 <= 0.0)
                        {
                            _20167 = _18604;
                            _20012 = _18457;
                            _20011 = _18456;
                            continue;
                        }
                        float _18638;
                        if (_354._m29[_18455]._m5 > 0.0)
                        {
                            float _13669 = mix(1.0, _1666.sample(_1666Smplr, (((_3966._m0.xy + (_354._m41.xy * (_354._m41.z - _3966._m0.z))) - _354._m40.xy) * _354._m40.zw), level(0.0)).x, _354._m29[_18455]._m5 * fast::clamp(1.0 - ((_3966._m0.z - _354._m41.z) * _354._m41.w), 0.0, 1.0));
                            if (_13669 <= 0.0)
                            {
                                _20167 = _18604;
                                _20012 = _18457;
                                _20011 = _18456;
                                continue;
                            }
                            _18638 = _13669;
                        }
                        else
                        {
                            _18638 = 1.0;
                        }
                        float _18599;
                        do
                        {
                            if (_354._m29[_18455]._m3 == 0)
                            {
                                _18599 = 1.0;
                                break;
                            }
                            float2 _13721 = float2(1.0) / float2(int3(_1782.get_width(), _1782.get_height(), _1782.get_array_size()).xy);
                            bool _18591;
                            float _18600;
                            int _18575 = 0;
                            for (;;)
                            {
                                if (_18575 < _354._m29[_18455]._m3)
                                {
                                    int _13804 = _18575 / 4;
                                    int _13806 = spvSMod(_18575, 4);
                                    float4 _13822 = _354._m29[_18455]._m7[_18575] * float4(_3966._m0 + (_10879 * _354._m29[_18455]._m2[_13804][_13806]), 1.0);
                                    float _13825 = _13822.x * 0.5;
                                    float _13826 = _13825 + 0.5;
                                    float _13829 = _13822.y * 0.5;
                                    float _13830 = 0.5 - _13829;
                                    float _13832 = _13822.z;
                                    float3 _13833 = float3(_13826, _13830, _13832);
                                    float _13849 = _13721.x * 2.0;
                                    float _13850 = fast::min(fast::min(_13826, _13830), fast::min(0.5 - _13825, _13829 + 0.5)) - _13849;
                                    if ((isunordered(_13850, 0.0) || _13850 < 0.0))
                                    {
                                        _18575++;
                                        continue;
                                    }
                                    float _13898 = float(_354._m29[_18455]._m4 + _18575);
                                    int _18576;
                                    float _18577;
                                    _18577 = 0.0;
                                    _18576 = -1;
                                    float _18598;
                                    for (; _18576 <= 1; _18577 = _18598, _18576++)
                                    {
                                        _18598 = _18577;
                                        for (int _18596 = -1; _18596 <= 1; )
                                        {
                                            float4 _13925 = float4(_13833.xy + (float2(float(_18576), float(_18596)) * _13721), _13898, _13832);
                                            _18598 += _1782.sample_compare(_1782Smplr, _13925.xy, uint(rint(_13925.z)), _13832);
                                            _18596++;
                                            continue;
                                        }
                                    }
                                    float _13939 = _18577 * 0.111111111938953399658203125;
                                    int _13870 = _18575 + 1;
                                    bool _13876 = _354._m29[_18455]._m6 > 0.0;
                                    float _18578;
                                    if ((_13870 == _354._m29[_18455]._m3) && _13876)
                                    {
                                        _18578 = mix(1.0, _13939, fast::clamp(_13850 / _354._m29[_18455]._m6, 0.0, 1.0));
                                    }
                                    else
                                    {
                                        _18578 = _13939;
                                    }
                                    float _13746 = _13850 * 10.0;
                                    bool _13748 = _13746 < 1.0;
                                    bool _13755;
                                    if (_13748)
                                    {
                                        _13755 = _13870 < _354._m29[_18455]._m3;
                                    }
                                    else
                                    {
                                        _13755 = _13748;
                                    }
                                    float _18588;
                                    if (_13755)
                                    {
                                        float4 _13964 = _354._m29[_18455]._m7[_13870] * float4(_3966._m0 + (_10879 * _354._m29[_18455]._m2[_13870 / 4][spvSMod(_13870, 4)]), 1.0);
                                        float _13967 = _13964.x * 0.5;
                                        float _13968 = _13967 + 0.5;
                                        float _13971 = _13964.y * 0.5;
                                        float _13972 = 0.5 - _13971;
                                        float _13974 = _13964.z;
                                        float3 _13975 = float3(_13968, _13972, _13974);
                                        float _13992 = fast::min(fast::min(_13968, _13972), fast::min(0.5 - _13967, _13971 + 0.5)) - _13849;
                                        float _18589;
                                        if (_13992 >= 0.0)
                                        {
                                            float _14040 = float(_354._m29[_18455]._m4 + _13870);
                                            int _18583;
                                            float _18584;
                                            _18584 = 0.0;
                                            _18583 = -1;
                                            float _18595;
                                            for (; _18583 <= 1; _18584 = _18595, _18583++)
                                            {
                                                _18595 = _18584;
                                                for (int _18593 = -1; _18593 <= 1; )
                                                {
                                                    float4 _14067 = float4(_13975.xy + (float2(float(_18583), float(_18593)) * _13721), _14040, _13974);
                                                    _18595 += _1782.sample_compare(_1782Smplr, _14067.xy, uint(rint(_14067.z)), _13974);
                                                    _18593++;
                                                    continue;
                                                }
                                            }
                                            float _14081 = _18584 * 0.111111111938953399658203125;
                                            float _18585;
                                            if (((_18575 + 2) == _354._m29[_18455]._m3) && _13876)
                                            {
                                                _18585 = mix(1.0, _14081, fast::clamp(_13992 / _354._m29[_18455]._m6, 0.0, 1.0));
                                            }
                                            else
                                            {
                                                _18585 = _14081;
                                            }
                                            _18589 = mix(_18585, _18578, _13746);
                                        }
                                        else
                                        {
                                            float _18590;
                                            if (_13876)
                                            {
                                                _18590 = mix(1.0, _18578, _13746);
                                            }
                                            else
                                            {
                                                _18590 = _18578;
                                            }
                                            _18589 = _18590;
                                        }
                                        _18588 = _18589;
                                    }
                                    else
                                    {
                                        _18588 = _18578;
                                    }
                                    _18600 = _18588;
                                    _18591 = true;
                                    break;
                                }
                                else
                                {
                                    _18600 = _18604;
                                    _18591 = false;
                                    break;
                                }
                            }
                            if (_18591)
                            {
                                _18599 = _18600;
                                break;
                            }
                            _18599 = 1.0;
                            break;
                        } while(false);
                        float _13555 = _18638 * _18599;
                        if (_13555 <= 0.0)
                        {
                            _20167 = _18599;
                            _20012 = _18457;
                            _20011 = _18456;
                            continue;
                        }
                        bool _13561 = !_13487;
                        bool _13567;
                        if (_13561)
                        {
                            _13567 = _354._m19 != 0;
                        }
                        else
                        {
                            _13567 = _13561;
                        }
                        bool _13573;
                        if (_13567)
                        {
                            _13573 = _4621 != 0.0;
                        }
                        else
                        {
                            _13573 = _13567;
                        }
                        float _18736;
                        if (_13573 && (_13625 > 0.0))
                        {
                            float _18691;
                            do
                            {
                                float3 _14119 = fast::normalize(float3(dot(_13509, _3966._m4), dot(_13509, _3966._m5), dot(_13509, _3966._m3)));
                                float2 _14132 = ((_14119.xy / float2(fast::max(_14119.z, 0.100000001490116119384765625))) * _4621) * _4621;
                                float _14138 = length(_14132) / exp2(_3983.y);
                                float _14240 = fast::clamp((_14138 - 0.5) * 0.666666686534881591796875, 0.0, 1.0);
                                if (_14240 <= 0.0)
                                {
                                    _18691 = 1.0;
                                    break;
                                }
                                float3 _14247 = float3(_18053, 1.0);
                                float4 _14249 = _1031.sample(_1031Smplr, _14247.xy, uint(rint(_14247.z)), level(_3983.y));
                                float _14250 = _14249.w;
                                float _14151 = 1.0 - _14250;
                                float _14154 = _14240 * _14151;
                                float _14171 = fast::clamp(ceil(((_14138 * _14154) * 2.0) * _354._m21), 1.0, 16.0 * _354._m21);
                                float3 _14188 = float3((_14132 * _14154) * (float2(1.0) / float2(int3(_1031.get_width(), _1031.get_height(), _1031.get_array_size()).xy)), _14151) / float3(_14171);
                                float _18686;
                                float3 _18689;
                                _18689 = float3(_18053, _14250);
                                _18686 = 0.0;
                                int _18685 = 0;
                                for (;;)
                                {
                                    bool _14200 = _18685 < int(_14171);
                                    bool _14206;
                                    if (_14200)
                                    {
                                        _14206 = (_18686 * 32.0) < 1.0;
                                    }
                                    else
                                    {
                                        _14206 = _14200;
                                    }
                                    if (_14206)
                                    {
                                        float3 _14210 = _18689 + _14188;
                                        float3 _14257 = float3(_14210.xy, 1.0);
                                        _18689 = _14210;
                                        _18686 = fast::max(_18686, _1031.sample(_1031Smplr, _14257.xy, uint(rint(_14257.z)), level(_3983.y)).w - _14210.z);
                                        _18685++;
                                        continue;
                                    }
                                    else
                                    {
                                        break;
                                    }
                                }
                                _18691 = fast::clamp(1.0 - (_18686 * 32.0), 0.0, 1.0);
                                break;
                            } while(false);
                            float _13585 = _13555 * mix(1.0, _18691, _13625);
                            if (_13585 <= 0.0)
                            {
                                _20167 = _18599;
                                _20012 = _18457;
                                _20011 = _18456;
                                continue;
                            }
                            _18736 = _13585;
                        }
                        else
                        {
                            _18736 = _13555;
                        }
                        float3 _14280 = (_354._m29[_18455]._m1.xyz * _354._m29[_18455]._m1.w) * _354._m13;
                        float3 _14293 = powr(fast::max(mix(float3(dot(_14280, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _14280, float3(_354._m14)), float3(0.0)), float3(2.2000000476837158203125));
                        _20167 = _18599;
                        _20012 = _18457 + ((_14293 * _18572) * _18736);
                        _20011 = _18456 + (((_14293 * _18736) * _17709.xyz) * powr(fast::max(0.0, dot(fast::normalize(_13509 + _3971), _18387)), _18386.w));
                    }
                    _18464 = _18456;
                    _18459 = _18457;
                    _18458 = _10933;
                }
                else
                {
                    _18464 = float3(0.0);
                    _18459 = float3(0.0);
                    _18458 = float3(0.0);
                }
                float3 _18473;
                float3 _18474;
                float3 _18475;
                if (_10462 > 0.0)
                {
                    float3 _10500 = float3(_10462);
                    bool _14345;
                    if (_3905)
                    {
                        _14345 = (_1055._m7 & 120) == 0;
                    }
                    else
                    {
                        _14345 = _3905;
                    }
                    float3 _14348 = fast::normalize(_3966._m1);
                    float3 _18461;
                    _18461 = float3(0.0);
                    float3 _20013;
                    for (int _18460 = 0; _18460 < _354._m27; _18461 = _20013, _18460++)
                    {
                        float _14361 = dot(_354._m29[_18460]._m0.xyz, _14348);
                        float _18550;
                        if (_14345)
                        {
                            _18550 = fast::max(0.0, _14361);
                        }
                        else
                        {
                            _18550 = abs(_14361);
                        }
                        if (_18550 <= 0.0)
                        {
                            _20013 = _18461;
                            continue;
                        }
                        float _18552;
                        if (_354._m29[_18460]._m5 > 0.0)
                        {
                            _18552 = mix(1.0, _1666.sample(_1666Smplr, (((_3966._m0.xy + (_354._m41.xy * (_354._m41.z - _3966._m0.z))) - _354._m40.xy) * _354._m40.zw), level(0.0)).x, _354._m29[_18460]._m5 * fast::clamp(1.0 - ((_3966._m0.z - _354._m41.z) * _354._m41.w), 0.0, 1.0));
                        }
                        else
                        {
                            _18552 = 1.0;
                        }
                        float _18565;
                        if (_18552 > 0.0)
                        {
                            float _18555;
                            do
                            {
                                int _14477 = _354._m29[_18460]._m3 - 1;
                                if (_14477 < 0)
                                {
                                    _18555 = 1.0;
                                    break;
                                }
                                float4 _14558 = _354._m29[_18460]._m7[_14477] * float4(_3966._m0 + (_14348 * _354._m29[_18460]._m2[_14477 / 4][spvSMod(_14477, 4)]), 1.0);
                                float _14561 = _14558.x * 0.5;
                                float _14562 = _14561 + 0.5;
                                float _14565 = _14558.y * 0.5;
                                float _14566 = 0.5 - _14565;
                                float _14568 = _14558.z;
                                float _14586 = fast::min(fast::min(_14562, _14566), fast::min(0.5 - _14561, _14565 + 0.5)) - ((float2(1.0) / float2(int3(_1782.get_width(), _1782.get_height(), _1782.get_array_size()).xy)).x * 2.0);
                                if ((isunordered(_14586, 0.0) || _14586 < 0.0))
                                {
                                    _18555 = 1.0;
                                    break;
                                }
                                float4 _14513 = float4(_14562, _14566, float(_354._m29[_18460]._m4 + _14477), _14568);
                                float _14515 = _1782.sample_compare(_1782Smplr, _14513.xy, uint(rint(_14513.z)), _14568);
                                float _18554;
                                if (_354._m29[_18460]._m6 > 0.0)
                                {
                                    _18554 = mix(1.0, _14515, fast::clamp(_14586 / _354._m29[_18460]._m6, 0.0, 1.0));
                                }
                                else
                                {
                                    _18554 = _14515;
                                }
                                _18555 = _18554;
                                break;
                            } while(false);
                            _18565 = _18552 * _18555;
                        }
                        else
                        {
                            _18565 = _18552;
                        }
                        float3 _14608 = (_354._m29[_18460]._m1.xyz * _354._m29[_18460]._m1.w) * _354._m13;
                        _20013 = _18461 + ((powr(fast::max(mix(float3(dot(_14608, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _14608, float3(_354._m14)), float3(0.0)), float3(2.2000000476837158203125)) * _18550) * _18565);
                    }
                    _18475 = mix(_18458, _3966._m9, _10500);
                    _18474 = mix(_18459, _3966._m10 + _18461, _10500);
                    _18473 = _18464 * (1.0 - _10462);
                }
                else
                {
                    _18475 = _18458;
                    _18474 = _18459;
                    _18473 = _18464;
                }
                float4 _4435 = out.m_3900;
                float3 _14642 = powr(fast::max((powr(fast::max(_4435.xyz, float3(0.0)), float3(2.2000000476837158203125)) * mix(float3(1.0), _18475 + _18474, float3(_1055._m19))) + (_18473 * _1055._m19), float3(0.0)), float3(0.4545454680919647216796875));
                out.m_3900.x = _14642.x;
                out.m_3900.y = _14642.y;
                out.m_3900.z = _14642.z;
            }
            if ((_1055._m14 & 262144) == 262144)
            {
                float4 _4460 = out.m_3900;
                float3 _4462 = _4460.xyz + (_18079.xyz * _1055._m20);
                out.m_3900.x = _4462.x;
                out.m_3900.y = _4462.y;
                out.m_3900.z = _4462.z;
            }
            float4 _4470 = out.m_3900;
            float4 _18548;
            do
            {
                float _14770 = _354._m6.w * _354._m34;
                float3 _14844 = transpose(float3x3(_354._m2[0].xyz, _354._m2[1].xyz, _354._m2[2].xyz)) * _354._m2[3].xyz;
                float3 _14845 = -_14844;
                float _14797 = _14845.z;
                float _14801 = fast::min(_14797, _3966._m0.z);
                float _14805 = fast::max(_14797, _3966._m0.z);
                float _14808 = _14805 - _14801;
                float _18525;
                if (_14808 > 1.0)
                {
                    _18525 = ((fast::min(_14805, _354._m35) - fast::min(_14801, _354._m35)) + (_354._m37 * (exp((-fast::max(fast::max(_14801, _354._m35) - _354._m35, 0.0)) / _354._m37) - exp((-fast::max(fast::max(_14805, _354._m35) - _354._m35, 0.0)) / _354._m37)))) / _14808;
                }
                else
                {
                    _18525 = exp((-fast::max((0.5 * (_14801 + _14805)) - _354._m35, 0.0)) / _354._m37);
                }
                float _14784 = _14770 * smoothstep(_354._m7.x, fast::max(_354._m7.y, _354._m7.x + 1.0), _3976 * mix(_18525, 1.0, _354._m36));
                float _18530;
                do
                {
                    if (_354._m6.w <= 0.0)
                    {
                        _18530 = 0.0;
                        break;
                    }
                    float _18526;
                    do
                    {
                        if (_354._m28.y <= 0.0)
                        {
                            _18526 = 0.0;
                            break;
                        }
                        _18526 = smoothstep(_354._m28.x, fast::max(_354._m28.y, _354._m28.x + 1.0), distance(_14845, _3966._m0));
                        break;
                    } while(false);
                    float _18529;
                    do
                    {
                        if (_354._m7.w <= 0.0)
                        {
                            _18529 = 0.0;
                            break;
                        }
                        float _18528;
                        _18528 = 0.0;
                        for (int _18527 = 0; _18527 < 16; )
                        {
                            float2 _15012 = mix(_14845.xy, _3966._m0.xy, float2((float(_18527) + 0.5) * 0.0625));
                            float2 _15023 = fast::min(_15012 - _354._m8.xy, _354._m8.zw - _15012);
                            _18528 += (1.0 - smoothstep(0.0, _354._m7.w, fast::min(_15023.x, _15023.y)));
                            _18527++;
                            continue;
                        }
                        _18529 = 1.0 - exp(-(((_18528 * 0.375) * distance(_14845.xy, _3966._m0.xy)) / _354._m7.w));
                        break;
                    } while(false);
                    _18530 = _354._m6.w * fast::max(_18526, _18529);
                    break;
                } while(false);
                float _18537;
                if ((_1055._m14 & 16777216) == 16777216)
                {
                    _18537 = 1.0 - smoothstep(_1055._m24, _1055._m25, _3976);
                }
                else
                {
                    _18537 = 1.0;
                }
                if ((_1055._m14 & 67108864) == 67108864)
                {
                    float3 _14684 = mix(_4470.xyz, _354._m6.xyz, float3(_14784));
                    float4 _17951;
                    _17951.x = _14684.x;
                    _17951.y = _14684.y;
                    _17951.z = _14684.z;
                    float3 _15063 = fast::normalize(_3966._m0 + _14844);
                    float4 _15097 = _926.sample(_926Smplr, float3(-_15063.x, _15063.yz));
                    float _15120 = fast::max(dot(_15063, _354._m31.xyz), 0.0);
                    float _15124 = 1.0 - abs(_15063.z);
                    float _18543;
                    do
                    {
                        if (_354._m7.z <= 0.0)
                        {
                            _18543 = 0.0;
                            break;
                        }
                        float3 _15179 = fast::normalize(_15063);
                        float _15181 = _15179.z;
                        float _18542;
                        if (_15181 > 0.0)
                        {
                            _18542 = fast::clamp((fast::max(_354._m35 - _14797, 0.0) + (_354._m37 * exp((-fast::max(fast::max(_14797, _354._m35) - _354._m35, 0.0)) / _354._m37))) / (_15181 * _354._m7.y), 0.0, 1.0);
                        }
                        else
                        {
                            _18542 = 1.0;
                        }
                        _18543 = (_14770 * (1.0 - smoothstep(0.0, _354._m7.z, _15181))) * mix(_18542, 1.0, _354._m36);
                        break;
                    } while(false);
                    _18548 = float4(mix(_17951.xyz, mix((_15097.xyz * _354._m30.xyz) + (_354._m33.xyz * ((((((_15120 * _15120) * _15120) * _15120) * _15124) * _15124) + (0.5 * powr(_15120, 64.0)))), _354._m6.xyz, float3(fast::max(_18543, _354._m6.w * _354._m30.w))), float3(_18530)), _4470.w * _18537);
                    break;
                }
                float4 _18549;
                if (_1055._m26 < 0.0)
                {
                    float3 _14721 = mix(_4470.xyz, _354._m6.xyz, float3(_14784));
                    float4 _17973 = _4470;
                    _17973.x = _14721.x;
                    _17973.y = _14721.y;
                    _17973.z = _14721.z;
                    float3 _15264 = fast::normalize(_3966._m0 + _14844);
                    float4 _15298 = _926.sample(_926Smplr, float3(-_15264.x, _15264.yz));
                    float _15321 = fast::max(dot(_15264, _354._m31.xyz), 0.0);
                    float _15325 = 1.0 - abs(_15264.z);
                    float _18539;
                    do
                    {
                        if (_354._m7.z <= 0.0)
                        {
                            _18539 = 0.0;
                            break;
                        }
                        float3 _15380 = fast::normalize(_15264);
                        float _15382 = _15380.z;
                        float _18538;
                        if (_15382 > 0.0)
                        {
                            _18538 = fast::clamp((fast::max(_354._m35 - _14797, 0.0) + (_354._m37 * exp((-fast::max(fast::max(_14797, _354._m35) - _354._m35, 0.0)) / _354._m37))) / (_15382 * _354._m7.y), 0.0, 1.0);
                        }
                        else
                        {
                            _18538 = 1.0;
                        }
                        _18539 = (_14770 * (1.0 - smoothstep(0.0, _354._m7.z, _15382))) * mix(_18538, 1.0, _354._m36);
                        break;
                    } while(false);
                    float3 _14734 = mix(_17973.xyz, mix((_15298.xyz * _354._m30.xyz) + (_354._m33.xyz * ((((((_15321 * _15321) * _15321) * _15321) * _15325) * _15325) + (0.5 * powr(_15321, 64.0)))), _354._m6.xyz, float3(fast::max(_18539, _354._m6.w * _354._m30.w))), float3(_18530));
                    float4 _17986 = _17973;
                    _17986.x = _14734.x;
                    _17986.y = _14734.y;
                    _17986.z = _14734.z;
                    _18549 = _17986;
                }
                else
                {
                    _18549 = mix(float4(_1055._m26, _1055._m26, _1055._m26, _1055._m27), _4470, float4(((1.0 - _14784) * (1.0 - _18530)) * _18537));
                }
                _18548 = _18549;
                break;
            } while(false);
            out.m_3900 = _18548;
        }
        if (_354._m26 == 1)
        {
            float3 _19375;
            do
            {
                int3 _15509 = clamp(int3(floor(((_3966._m0 - _354._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_354._m5._m3.xyz) - int3(1));
                int _15536 = (((((_15509.z * int(_354._m5._m3.y)) + _15509.y) * int(_354._m5._m3.x)) + _15509.x) * 2) + 1;
                if (_1400._m0[_15536] < 3)
                {
                    _19375 = float3(0.0, 0.20000000298023223876953125, 1.0);
                    break;
                }
                else
                {
                    if (_1400._m0[_15536] < 6)
                    {
                        _19375 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                        break;
                    }
                    else
                    {
                        if (_1400._m0[_15536] < 9)
                        {
                            _19375 = float3(1.0, 0.60000002384185791015625, 0.0);
                            break;
                        }
                    }
                }
                _19375 = float3(1.0, 0.100000001490116119384765625, 0.0);
                break;
            } while(false);
            out.m_3900.x = _19375.x;
            out.m_3900.y = _19375.y;
            out.m_3900.z = _19375.z;
        }
        break;
    } while(false);
    return out;
}


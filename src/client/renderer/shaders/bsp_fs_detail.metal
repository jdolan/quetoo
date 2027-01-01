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

struct _297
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

struct _373
{
    float4 _m0;
    float4 _m1;
    float4 _m2;
    float4 _m3;
};

struct _378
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

struct _380
{
    int4 _m0;
    float4x4 _m1;
    float4x4 _m2;
    float4x4 _m3;
    float4x4 _m4;
    _373 _m5;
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
    _378 _m29[2];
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

struct _1081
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
};

struct _1395
{
    int _m0[1];
};

struct _1412
{
    int _m0[1];
};

struct _4271
{
    float4 _m0;
    float4 _m1;
    float2 _m2;
};

struct _4273
{
    int _m0;
    _4271 _m1[1];
};

struct _4303
{
    int _m0;
    _4271 _m1[1];
};

struct _4310
{
    float4x4 _m0;
    uint4 _m1[4];
    int _m2;
    int _m3;
};

constant float _36974 = {};
constant float3 _36978 = {};
constant float4 _36988 = {};
constant float4 _40049 = {};

constant spvUnsafeArray<float2, 16> _3661 = spvUnsafeArray<float2, 16>({ float2(0.2770744860172271728515625, 0.69514548778533935546875), float2(-0.59327852725982666015625, -0.1203283965587615966796875), float2(0.449474990367889404296875, 0.246909797191619873046875), float2(-0.1460638940334320068359375, -0.5679666996002197265625), float2(0.64004981517791748046875, -0.407194793224334716796875), float2(-0.3631913959980010986328125, 0.79357779026031494140625), float2(0.124885700643062591552734375, -0.897523820400238037109375), float2(-0.7720317840576171875, 0.443845808506011962890625), float2(0.88518059253692626953125, 0.1653372943401336669921875), float2(-0.52380120754241943359375, -0.726029574871063232421875), float2(0.3642682135105133056640625, 0.596805393695831298828125), float2(-0.833170115947723388671875, -0.33283460140228271484375), float2(0.552725970745086669921875, -0.698580920696258544921875), float2(-0.24071229994297027587890625, 0.3153156936168670654296875), float2(0.72694051265716552734375, -0.14306400716304779052734375), float2(-0.64446747303009033203125, 0.64446747303009033203125) });

struct main0_out
{
    float4 m_5162 [[color(0)]];
    float m_5308 [[color(1)]];
};

struct main0_in
{
    float3 m_5130_m0 [[user(locn0)]];
    float3 m_5130_m1 [[user(locn1)]];
    float3 m_5130_m2 [[user(locn2)]];
    float3 m_5130_m3 [[user(locn3)]];
    float3 m_5130_m4 [[user(locn4)]];
    float3 m_5130_m5 [[user(locn5)]];
    float2 m_5130_m6 [[user(locn6)]];
    float3 m_5130_m7 [[user(locn7)]];
    float4 m_5130_m8 [[user(locn8)]];
    float3 m_5130_m9 [[user(locn9)]];
    float3 m_5130_m10 [[user(locn10)]];
    float m_5130_m11 [[user(locn11)]];
};

fragment main0_out main0(main0_in in [[stage_in]], constant _380& _382 [[buffer(0)]], constant _4310& _4312 [[buffer(1)]], constant _1081& _1083 [[buffer(2)]], const device _4273& _4275 [[buffer(3)]], const device _4303& _4305 [[buffer(4)]], const device _1395& _1397 [[buffer(5)]], const device _1412& _1414 [[buffer(6)]], texture2d_array<float> _1059 [[texture(0)]], depth2d<float> _3396 [[texture(1)]], depth2d<float> _3407 [[texture(2)]], depth2d<float> _3418 [[texture(3)]], depth2d<float> _3429 [[texture(4)]], depth2d<float> _3440 [[texture(5)]], depth2d<float> _3447 [[texture(6)]], texture3d<float> _1471 [[texture(7)]], texture3d<float> _1486 [[texture(8)]], texturecube<float> _954 [[texture(9)]], texture2d<float> _1207 [[texture(10)]], texture2d<float> _1211 [[texture(11)]], texture2d<float> _5127 [[texture(12)]], texture2d_array<float> _5364 [[texture(13)]], depth2d_array<float> _2956 [[texture(14)]], texture2d<float> _2840 [[texture(15)]], sampler _1059Smplr [[sampler(0)]], sampler _3396Smplr [[sampler(1)]], sampler _3407Smplr [[sampler(2)]], sampler _3418Smplr [[sampler(3)]], sampler _3429Smplr [[sampler(4)]], sampler _3440Smplr [[sampler(5)]], sampler _3447Smplr [[sampler(6)]], sampler _1471Smplr [[sampler(7)]], sampler _1486Smplr [[sampler(8)]], sampler _954Smplr [[sampler(9)]], sampler _1207Smplr [[sampler(10)]], sampler _1211Smplr [[sampler(11)]], sampler _5127Smplr [[sampler(12)]], sampler _5364Smplr [[sampler(13)]], sampler _2956Smplr [[sampler(14)]], sampler _2840Smplr [[sampler(15)]], float4 gl_FragCoord [[position]])
{
    main0_out out = {};
    _297 _5130 = {};
    _5130._m0 = in.m_5130_m0;
    _5130._m1 = in.m_5130_m1;
    _5130._m2 = in.m_5130_m2;
    _5130._m3 = in.m_5130_m3;
    _5130._m4 = in.m_5130_m4;
    _5130._m5 = in.m_5130_m5;
    _5130._m6 = in.m_5130_m6;
    _5130._m7 = in.m_5130_m7;
    _5130._m8 = in.m_5130_m8;
    _5130._m9 = in.m_5130_m9;
    _5130._m10 = in.m_5130_m10;
    _5130._m11 = in.m_5130_m11;
    do
    {
        out.m_5308 = gl_FragCoord.z;
        if (_382._m25 != 0)
        {
            out.m_5162 = float4(1.0);
            break;
        }
        bool _5322 = _1083._m13 == 0;
        bool _5330;
        if (_5322)
        {
            _5330 = (_1083._m7 & 24576) != 0;
        }
        else
        {
            _5330 = _5322;
        }
        bool _5337;
        if (_5330)
        {
            _5337 = (_1083._m7 & 112) == 0;
        }
        else
        {
            _5337 = _5330;
        }
        bool _5343;
        if (_5337)
        {
            _5343 = _4312._m2 >= 0;
        }
        else
        {
            _5343 = _5337;
        }
        if (_5343)
        {
            float2 _5354 = gl_FragCoord.xy / float2(_382._m0.zw);
            float2 _39227;
            if (_4312._m3 != 0)
            {
                float2 _33211 = _5354;
                _33211.x = 1.0 - _5354.x;
                _39227 = _33211;
            }
            else
            {
                _39227 = _5354;
            }
            float3 _5372 = float3(_39227, float(_4312._m2));
            out.m_5162 = float4(_5364.sample(_5364Smplr, _5372.xy, uint(rint(_5372.z))).xyz, 1.0);
            break;
        }
        float _5970;
        float3 _5383 = fast::normalize(-_5130._m2);
        float _5387 = length(_5130._m2);
        float2 _5392;
        _5392.x = _1059.calculate_clamped_lod(_1059Smplr, _5130._m6);
        _5392.y = _1059.calculate_unclamped_lod(_1059Smplr, _5130._m6);
        float2 _37026;
        do
        {
            _5970 = _1083._m11;
            if (_5970 == 0.0)
            {
                _37026 = _5130._m6;
                break;
            }
            float _6169 = 1.0 - fast::clamp((_5387 - _382._m17) * 0.001953125, 0.0, 1.0);
            if (_6169 <= 0.0)
            {
                _37026 = _5130._m6;
                break;
            }
            float3 _6002 = fast::normalize(_5383 * float3x3(_5130._m4, _5130._m5, _5130._m3));
            float2 _6015 = ((_6002.xy / float2(fast::max(_6002.z, 0.100000001490116119384765625))) * _5970) * _5970;
            float _6021 = length(_6015) / exp2(_5392.y);
            float _6025 = fast::clamp((_6021 - 0.5) * 0.666666686534881591796875, 0.0, 1.0) * _6169;
            if (_6025 <= 0.0)
            {
                _37026 = _5130._m6;
                break;
            }
            float _6045 = fast::clamp(ceil(((_6021 * _6025) * 2.0) * _382._m20), 1.0, 64.0 * _382._m20);
            float2 _6055 = (_6015 * _6025) * (float2(1.0) / float2(int3(_1059.get_width(), _1059.get_height(), _1059.get_array_size()).xy));
            float2 _6058 = _6055 / float2(_6045);
            float _6060 = 1.0 / _6045;
            float2 _6070 = _5130._m6 + (_6055 * (1.0 - _1083._m12));
            float3 _6194 = float3(_6070, 1.0);
            float _6187 = 1.0 - _1059.sample(_1059Smplr, _6194.xy, uint(rint(_6194.z)), level(_5392.y)).w;
            float _37012;
            float _37013;
            float _37016;
            float _37018;
            float2 _37022;
            float2 _37024;
            float2 _37024_copy;
            _37024 = _6070;
            _37022 = _6070;
            _37018 = 0.0;
            _37016 = _6187;
            _37013 = _6187;
            _37012 = 0.0;
            for (int _37011 = 0; (_37011 < int(_6045)) && (_37012 < _37013); )
            {
                float2 _6094 = _37024 - _6058;
                float3 _6212 = float3(_6094, 1.0);
                _37024_copy = _37024;
                _37024 = _6094;
                _37022 = _37024_copy;
                _37018 = _37012;
                _37016 = _37013;
                _37013 = 1.0 - _1059.sample(_1059Smplr, _6212.xy, uint(rint(_6212.z)), level(_5392.y)).w;
                _37012 += _6060;
                _37011++;
                continue;
            }
            float _37015;
            float _37017;
            float _37019;
            float _37020;
            float2 _37021;
            float2 _37023;
            _37023 = _37024;
            _37021 = _37022;
            _37020 = _37012;
            _37019 = _37013;
            _37017 = _37018;
            _37015 = _37016;
            for (int _37014 = 0; _37014 < _382._m22; )
            {
                float2 _6115 = _37021 + _37023;
                float2 _6116 = _6115 * 0.5;
                float _6119 = _37017 + _37020;
                float _6120 = _6119 * 0.5;
                float3 _6230 = float3(_6116, 1.0);
                float _6223 = 1.0 - _1059.sample(_1059Smplr, _6230.xy, uint(rint(_6230.z)), level(_5392.y)).w;
                bool _6127 = _6120 < _6223;
                bool2 _40051 = bool2(_6127);
                _37023 = select(_6116, _37023, _40051);
                _37021 = select(_37021, _6116, _40051);
                _37020 = _6127 ? _37020 : _6120;
                _37019 = _6127 ? _37019 : _6223;
                _37017 = _6127 ? _6120 : _37017;
                _37015 = _6127 ? _6223 : _37015;
                _37014++;
                continue;
            }
            float _6143 = _37015 - _37017;
            _37026 = mix(_37021, _37023, float2(fast::clamp(_6143 / fast::max(_6143 - (_37019 - _37020), 9.9999997473787516355514526367188e-06), 0.0, 1.0)));
            break;
        } while(false);
        if (_5322)
        {
            float3 _6240 = float3(_37026, 0.0);
            float4 _6241 = _1059.sample(_1059Smplr, _6240.xy, uint(rint(_6240.z)));
            float4 _38292;
            if (_382._m26 == 2)
            {
                float3 _38290;
                do
                {
                    int3 _6301 = clamp(int3(floor(((_5130._m0 - _382._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_382._m5._m3.xyz) - int3(1));
                    int _6328 = (((((_6301.z * int(_382._m5._m3.y)) + _6301.y) * int(_382._m5._m3.x)) + _6301.x) * 2) + 1;
                    if (_1397._m0[_6328] < 3)
                    {
                        _38290 = float3(0.0, 0.20000000298023223876953125, 1.0);
                        break;
                    }
                    else
                    {
                        if (_1397._m0[_6328] < 6)
                        {
                            _38290 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                            break;
                        }
                        else
                        {
                            if (_1397._m0[_6328] < 9)
                            {
                                _38290 = float3(1.0, 0.60000002384185791015625, 0.0);
                                break;
                            }
                        }
                    }
                    _38290 = float3(1.0, 0.100000001490116119384765625, 0.0);
                    break;
                } while(false);
                float3 _6250 = _38290 * (0.5 + dot(_6241.xyz, float3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625)));
                float4 _33217 = _6241;
                _33217.x = _6250.x;
                _33217.y = _6250.y;
                _33217.z = _6250.z;
                _38292 = _33217;
            }
            else
            {
                _38292 = _6241;
            }
            out.m_5162 = _38292;
            out.m_5162 *= _5130._m8;
            float _6347 = _5387 - _382._m17;
            float _6349 = fast::clamp(_6347 * 0.0078125, 0.0, 1.0);
            float3 _38395;
            float3 _38396;
            float3 _38401;
            float4 _38416;
            float3 _38420;
            if (_6349 < 1.0)
            {
                float4 _38323;
                float3 _38324;
                if ((_1083._m13 & 131072) == 131072)
                {
                    float _6426 = powr(1.0 + _1083._m10, 4.0);
                    _38324 = fast::normalize(_5130._m3);
                    _38323 = float4(_38292.xyz * powr(8.0 / (_6426 + 2.0), 0.4545454680919647216796875), _6426);
                }
                else
                {
                    float3 _6488 = float3(_37026, 1.0);
                    float3 _6499 = float3(_1083._m9, _1083._m9, 1.0);
                    float3 _6522 = float3(_37026, 2.0);
                    float4 _6523 = _1059.sample(_1059Smplr, _6522.xy, uint(rint(_6522.z)));
                    float2 _6544;
                    _6544.x = _1059.calculate_clamped_lod(_1059Smplr, _37026);
                    _6544.y = _1059.calculate_unclamped_lod(_1059Smplr, _37026);
                    float _6566 = powr(1.0 + (_1083._m10 * _6523.w), 4.0);
                    _38324 = fast::normalize(float3x3(_5130._m4, _5130._m5, _5130._m3) * (((_1059.sample(_1059Smplr, _6488.xy, uint(rint(_6488.z))).xyz * 2.0) - float3(1.0)) * _6499));
                    _38323 = float4(_6523.xyz, _6566 * fast::min(1.0 / (1.0 + (_6566 * ((1.0 / fast::clamp(length(((_1059.sample(_1059Smplr, _6488.xy, uint(rint(_6488.z)), level(0.0)).xyz * 2.0) - float3(1.0)) * _6499), 0.0, 1.0)) - 1.0))), 1.0 / (1.0 + (_6566 * ((1.0 / fast::clamp(length(((_1059.sample(_1059Smplr, _6488.xy, uint(rint(_6488.z)), level(fast::max(1.0, _6544.x))).xyz * 2.0) - float3(1.0)) * _6499), 0.0, 1.0)) - 1.0)))));
                }
                float3 _6622 = powr(fast::max(_38323.xyz, float3(0.0)), float3(2.2000000476837158203125));
                float _6475 = _6622.x;
                float4 _33224 = _38323;
                _33224.x = _6475;
                float _6477 = _6622.y;
                _33224.y = _6477;
                float _6479 = _6622.z;
                _33224.z = _6479;
                float _6630 = fract(sin(dot(_5130._m0, float3(12.98980045318603515625, 78.233001708984375, 45.16400146484375))) * 43758.546875) * 6.28318500518798828125;
                float _6361 = sin(_6630);
                float _6363 = cos(_6630);
                float3 _6745 = fast::normalize(_5130._m1);
                float _6766 = 0.5 * _6745.z;
                float4 _6804 = _1486.sample(_1486Smplr, _5130._m7);
                float4 _6811 = _1486.sample(_1486Smplr, _5130._m7);
                float _6776 = fast::max(0.25, _6804.y) * (1.0 - (_6811.x * _382._m16));
                float3 _38326;
                _38326 = float3(0.0);
                for (int _38325 = 0; _38325 < _382._m27; )
                {
                    float3 _6864 = (_382._m29[_38325]._m1.xyz * _382._m29[_38325]._m1.w) * _382._m13;
                    _38326 += (powr(fast::max(mix(float3(dot(_6864, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _6864, float3(_382._m14)), float3(0.0)), float3(2.2000000476837158203125)) * fast::max(_382._m29[_38325]._m0.z, 0.0));
                    _38325++;
                    continue;
                }
                float3 _6799 = (powr(fast::max((powr(float3(2.0) + _954.sample(_954Smplr, _6745, level(6.0)).xyz, float3(2.0)) * float3(_382._m12)) * _6776, float3(0.0)), float3(2.2000000476837158203125)) * mix(0.5, 1.0, 0.5 + _6766)) + (((_38326 * float3(0.1500000059604644775390625, 0.1599999964237213134765625, 0.0900000035762786865234375)) * powr(fast::max(float3(_6776), float3(0.0)), float3(2.2000000476837158203125))) * (0.5 - _6766));
                float3 _38338;
                float3 _38341;
                if (_382._m23 == 0)
                {
                    int3 _6905 = clamp(int3(floor(((_5130._m0 - _382._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_382._m5._m3.xyz) - int3(1));
                    int _6926 = ((((_6905.z * int(_382._m5._m3.y)) + _6905.y) * int(_382._m5._m3.x)) + _6905.x) * 2;
                    int _6932 = _6926 + 1;
                    float3 _38339;
                    float3 _38342;
                    _38342 = float3(0.0);
                    _38339 = float3(0.0);
                    float3 _39195;
                    float3 _39196;
                    for (int _38327 = 0; _38327 < _1397._m0[_6932]; _38342 = _39196, _38339 = _39195, _38327++)
                    {
                        int _6675 = _1397._m0[_6926] + _38327;
                        do
                        {
                            float3 _6972 = _4275._m1[_1414._m0[_6675]]._m0.xyz - _5130._m0;
                            float _6981 = fast::clamp(1.0 - (length(_6972) / _4275._m1[_1414._m0[_6675]]._m0.w), 0.0, 1.0);
                            if (_6981 <= 0.0)
                            {
                                _39196 = _38342;
                                _39195 = _38339;
                                break;
                            }
                            float3 _6995 = fast::normalize(_382._m2 * float4(_6972, 0.0)).xyz;
                            bool _7006 = _1083._m13 != 0;
                            float _7010 = dot(_6995, _38324);
                            float _39011;
                            if ((((_1083._m7 & 112) != int(0u)) || ((_1083._m7 & 8) != int(0u))) || _7006)
                            {
                                _39011 = abs(_7010);
                            }
                            else
                            {
                                _39011 = fast::max(0.0, _7010);
                            }
                            if ((_6981 * _39011) <= 0.0)
                            {
                                _39196 = _38342;
                                _39195 = _38339;
                                break;
                            }
                            float3 _7102 = (_4275._m1[_1414._m0[_6675]]._m1.xyz * _4275._m1[_1414._m0[_6675]]._m1.w) * _382._m13;
                            float3 _7115 = powr(fast::max(mix(float3(dot(_7102, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _7102, float3(_382._m14)) * _6981, float3(0.0)), float3(2.2000000476837158203125));
                            float _39069;
                            do
                            {
                                if (_4275._m1[_1414._m0[_6675]]._m2.x < 0.0)
                                {
                                    _39069 = 1.0;
                                    break;
                                }
                                float2 _7178 = float2(int2(_3396.get_width(), _3396.get_height()));
                                float2 _7185 = _4275._m1[_1414._m0[_6675]]._m2 / _7178;
                                float3 _7195 = _5130._m0 - _4275._m1[_1414._m0[_6675]]._m0.xyz;
                                float _7207 = ((_4275._m1[_1414._m0[_6675]]._m0.w * 3.0) * (length(_7195) / _4275._m1[_1414._m0[_6675]]._m0.w)) * 0.004999999888241291046142578125;
                                float3 _7229 = (_5130._m0 + ((_5130._m1 * _7207) * (1.0 - fast::max(dot(_5130._m1, fast::normalize(-_7195)), 0.0)))) - _4275._m1[_1414._m0[_6675]]._m0.xyz;
                                float _7235 = length(_7229) / _4275._m1[_1414._m0[_6675]]._m0.w;
                                float3 _7366 = abs(_7229);
                                float _7368 = _7366.x;
                                float _7370 = _7366.y;
                                bool _7371 = _7368 >= _7370;
                                bool _7379;
                                if (_7371)
                                {
                                    _7379 = _7368 >= _7366.z;
                                }
                                else
                                {
                                    _7379 = _7371;
                                }
                                int _39014;
                                if (_7379)
                                {
                                    _39014 = (_7229.x > 0.0) ? 0 : 1;
                                }
                                else
                                {
                                    bool _7405 = _7370 >= _7368;
                                    bool _7413;
                                    if (_7405)
                                    {
                                        _7413 = _7370 >= _7366.z;
                                    }
                                    else
                                    {
                                        _7413 = _7405;
                                    }
                                    int _39016;
                                    if (_7413)
                                    {
                                        _39016 = (_7229.y > 0.0) ? 2 : 3;
                                    }
                                    else
                                    {
                                        _39016 = (_7229.z > 0.0) ? 4 : 5;
                                    }
                                    _39014 = _39016;
                                }
                                float3 _39019;
                                float3 _39024;
                                if (_39014 == 0)
                                {
                                    _39024 = float3(0.0, -1.0, 0.0);
                                    _39019 = float3(0.0, 0.0, -1.0);
                                }
                                else
                                {
                                    float3 _39020;
                                    float3 _39025;
                                    if (_39014 == 1)
                                    {
                                        _39025 = float3(0.0, -1.0, 0.0);
                                        _39020 = float3(0.0, 0.0, 1.0);
                                    }
                                    else
                                    {
                                        float3 _39021;
                                        float3 _39026;
                                        if (_39014 == 2)
                                        {
                                            _39026 = float3(0.0, 0.0, 1.0);
                                            _39021 = float3(1.0, 0.0, 0.0);
                                        }
                                        else
                                        {
                                            bool _7477 = _39014 == 3;
                                            float3 _39022;
                                            if (_7477)
                                            {
                                                _39022 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                _39022 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_39014 == 4));
                                            }
                                            _39026 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_7477));
                                            _39021 = _39022;
                                        }
                                        _39025 = _39026;
                                        _39020 = _39021;
                                    }
                                    _39024 = _39025;
                                    _39019 = _39020;
                                }
                                float2 _7247 = float2(0.5) / _7178;
                                float2 _7250 = _7185 + _7247;
                                float2 _7256 = (_7185 + float2(0.03125)) - _7247;
                                float _7263 = _6981 * fast::clamp(1.0 - (_5387 * 0.00048828125), 0.0, 1.0);
                                int _39029;
                                if (_7263 > 0.300000011920928955078125)
                                {
                                    _39029 = 1;
                                }
                                else
                                {
                                    _39029 = (_7263 > 0.100000001490116119384765625) ? 2 : 4;
                                }
                                int _7276 = max(1, (_382._m18 / _39029));
                                float _39031;
                                _39031 = 0.0;
                                float _7350;
                                for (int _39030 = 0; _39030 < _7276; _39031 = _7350, _39030++)
                                {
                                    float3 _7322 = _7229 + (((_39019 * ((_6363 * _3661[_39030].x) - (_6361 * _3661[_39030].y))) - (_39024 * ((_6361 * _3661[_39030].x) + (_6363 * _3661[_39030].y)))) * _7207);
                                    float3 _7494 = abs(_7322);
                                    float _7496 = _7494.x;
                                    float _7498 = _7494.y;
                                    bool _7499 = _7496 >= _7498;
                                    bool _7507;
                                    if (_7499)
                                    {
                                        _7507 = _7496 >= _7494.z;
                                    }
                                    else
                                    {
                                        _7507 = _7499;
                                    }
                                    float _39032;
                                    float _39037;
                                    float _39042;
                                    int _39047;
                                    if (_7507)
                                    {
                                        bool _7513 = _7322.x > 0.0;
                                        float _39033;
                                        if (_7513)
                                        {
                                            _39033 = -_7322.z;
                                        }
                                        else
                                        {
                                            _39033 = _7322.z;
                                        }
                                        _39047 = _7513 ? 0 : 1;
                                        _39042 = _7496;
                                        _39037 = -_7322.y;
                                        _39032 = _39033;
                                    }
                                    else
                                    {
                                        bool _7533 = _7498 >= _7496;
                                        bool _7541;
                                        if (_7533)
                                        {
                                            _7541 = _7498 >= _7494.z;
                                        }
                                        else
                                        {
                                            _7541 = _7533;
                                        }
                                        float _39034;
                                        float _39039;
                                        float _39044;
                                        int _39049;
                                        if (_7541)
                                        {
                                            bool _7547 = _7322.y > 0.0;
                                            float _39040;
                                            if (_7547)
                                            {
                                                _39040 = _7322.z;
                                            }
                                            else
                                            {
                                                _39040 = -_7322.z;
                                            }
                                            _39049 = _7547 ? 2 : 3;
                                            _39044 = _7498;
                                            _39039 = _39040;
                                            _39034 = _7322.x;
                                        }
                                        else
                                        {
                                            bool _7565 = _7322.z > 0.0;
                                            float _39036;
                                            if (_7565)
                                            {
                                                _39036 = _7322.x;
                                            }
                                            else
                                            {
                                                _39036 = -_7322.x;
                                            }
                                            _39049 = _7565 ? 4 : 5;
                                            _39044 = _7494.z;
                                            _39039 = -_7322.y;
                                            _39034 = _39036;
                                        }
                                        _39047 = _39049;
                                        _39042 = _39044;
                                        _39037 = _39039;
                                        _39032 = _39034;
                                    }
                                    float2 _7590 = (float2(_39032, _39037) / float2(2.0 * _39042)) + float2(0.5);
                                    _7590.y = 1.0 - _7590.y;
                                    float3 _7346 = float3(fast::clamp(_7185 + (_7590 * float2(0.03125)), _7250, _7256), _7235);
                                    float _39052;
                                    do
                                    {
                                        if (_39047 == 0)
                                        {
                                            _39052 = _3396.sample_compare(_3396Smplr, _7346.xy, _7235);
                                            break;
                                        }
                                        else
                                        {
                                            if (_39047 == 1)
                                            {
                                                _39052 = _3407.sample_compare(_3407Smplr, _7346.xy, _7235);
                                                break;
                                            }
                                            else
                                            {
                                                if (_39047 == 2)
                                                {
                                                    _39052 = _3418.sample_compare(_3418Smplr, _7346.xy, _7235);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_39047 == 3)
                                                    {
                                                        _39052 = _3429.sample_compare(_3429Smplr, _7346.xy, _7235);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_39047 == 4)
                                                        {
                                                            _39052 = _3440.sample_compare(_3440Smplr, _7346.xy, _7235);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            _39052 = _3447.sample_compare(_3447Smplr, _7346.xy, _7235);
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
                                    _7350 = _39031 + _39052;
                                }
                                _39069 = _39031 / float(_7276);
                                break;
                            } while(false);
                            if (_39069 <= 0.0)
                            {
                                _39196 = _38342;
                                _39195 = _38339;
                                break;
                            }
                            bool _7043 = !_7006;
                            bool _7049;
                            if (_7043)
                            {
                                _7049 = _382._m19 != 0;
                            }
                            else
                            {
                                _7049 = _7043;
                            }
                            float _39182;
                            if (_7049)
                            {
                                float _39149;
                                do
                                {
                                    float3 _7684 = fast::normalize(float3(dot(_6995, _5130._m4), dot(_6995, _5130._m5), dot(_6995, _5130._m3)));
                                    float2 _7697 = ((_7684.xy / float2(fast::max(_7684.z, 0.100000001490116119384765625))) * _5970) * _5970;
                                    float _7703 = length(_7697) / exp2(_5392.y);
                                    float _7805 = fast::clamp((_7703 - 0.5) * 0.666666686534881591796875, 0.0, 1.0);
                                    if (_7805 <= 0.0)
                                    {
                                        _39149 = 1.0;
                                        break;
                                    }
                                    float3 _7812 = float3(_37026, 1.0);
                                    float4 _7814 = _1059.sample(_1059Smplr, _7812.xy, uint(rint(_7812.z)), level(_5392.y));
                                    float _7815 = _7814.w;
                                    float _7716 = 1.0 - _7815;
                                    float _7719 = _7805 * _7716;
                                    float _7736 = fast::clamp(ceil(((_7703 * _7719) * 2.0) * _382._m21), 1.0, 16.0 * _382._m21);
                                    float3 _7753 = float3((_7697 * _7719) * (float2(1.0) / float2(int3(_1059.get_width(), _1059.get_height(), _1059.get_array_size()).xy)), _7716) / float3(_7736);
                                    float _39144;
                                    float3 _39147;
                                    _39147 = float3(_37026, _7815);
                                    _39144 = 0.0;
                                    int _39143 = 0;
                                    for (;;)
                                    {
                                        bool _7765 = _39143 < int(_7736);
                                        bool _7771;
                                        if (_7765)
                                        {
                                            _7771 = (_39144 * 32.0) < 1.0;
                                        }
                                        else
                                        {
                                            _7771 = _7765;
                                        }
                                        if (_7771)
                                        {
                                            float3 _7775 = _39147 + _7753;
                                            float3 _7822 = float3(_7775.xy, 1.0);
                                            _39147 = _7775;
                                            _39144 = fast::max(_39144, _1059.sample(_1059Smplr, _7822.xy, uint(rint(_7822.z)), level(_5392.y)).w - _7775.z);
                                            _39143++;
                                            continue;
                                        }
                                        else
                                        {
                                            break;
                                        }
                                    }
                                    _39149 = fast::clamp(1.0 - (_39144 * 32.0), 0.0, 1.0);
                                    break;
                                } while(false);
                                float _7056 = _39069 * _39149;
                                if (_7056 <= 0.0)
                                {
                                    _39196 = _38342;
                                    _39195 = _38339;
                                    break;
                                }
                                _39182 = _7056;
                            }
                            else
                            {
                                _39182 = _39069;
                            }
                            float3 _7844 = fast::normalize(_6995 + _5383);
                            float _7849 = fast::max(0.0, dot(_7844, _5383));
                            float _7886 = 1.0 - fast::clamp(_7849, 0.0, 1.0);
                            float _7889 = _7886 * _7886;
                            _39196 = _38342 + ((_7115 * _39011) * _39182);
                            _39195 = _38339 + (((_7115 * _39182) * (_33224.xyz + (fast::max(float3(0.0), float3(fast::clamp(50.0 * fast::max(_6475, fast::max(_6477, _6479)), 0.0, 1.0)) - _33224.xyz) * ((_7889 * _7889) * _7886)))) * (((((_38323.w + 2.0) * 0.125) * powr(fast::max(0.0, dot(_7844, _38324)), _38323.w)) / fast::max(_7849 * _7849, 0.0199999995529651641845703125)) * fast::max(0.0, _7010)));
                            break;
                        } while(false);
                    }
                    _38341 = _38342;
                    _38338 = _38339;
                }
                else
                {
                    _38341 = float3(0.0);
                    _38338 = float3(0.0);
                }
                float3 _38337;
                float3 _38340;
                _38340 = _38341;
                _38337 = _38338;
                spvUnsafeArray<uint4, 4> _6643;
                float3 _39416;
                float3 _39417;
                for (int _38328 = 0; _38328 < _4305._m0; _38340 = _39417, _38337 = _39416, _38328++)
                {
                    _6643[0] = _4312._m1[0u];
                    _6643[1] = _4312._m1[1u];
                    _6643[2] = _4312._m1[2u];
                    _6643[3] = _4312._m1[3u];
                    if ((_6643[_38328 >> 7][(_38328 >> 5) & 3] & (1u << uint(_38328 & 31))) != 0u)
                    {
                        float3 _38978;
                        float3 _38979;
                        do
                        {
                            float3 _7958 = _4305._m1[_38328]._m0.xyz - _5130._m0;
                            float _7967 = fast::clamp(1.0 - (length(_7958) / _4305._m1[_38328]._m0.w), 0.0, 1.0);
                            if (_7967 <= 0.0)
                            {
                                _38979 = _38340;
                                _38978 = _38337;
                                break;
                            }
                            float3 _7981 = fast::normalize(_382._m2 * float4(_7958, 0.0)).xyz;
                            bool _7992 = _1083._m13 != 0;
                            float _7996 = dot(_7981, _38324);
                            float _38794;
                            if ((((_1083._m7 & 112) != int(0u)) || ((_1083._m7 & 8) != int(0u))) || _7992)
                            {
                                _38794 = abs(_7996);
                            }
                            else
                            {
                                _38794 = fast::max(0.0, _7996);
                            }
                            if ((_7967 * _38794) <= 0.0)
                            {
                                _38979 = _38340;
                                _38978 = _38337;
                                break;
                            }
                            float3 _8088 = (_4305._m1[_38328]._m1.xyz * _4305._m1[_38328]._m1.w) * _382._m13;
                            float3 _8101 = powr(fast::max(mix(float3(dot(_8088, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _8088, float3(_382._m14)) * _7967, float3(0.0)), float3(2.2000000476837158203125));
                            float _38852;
                            do
                            {
                                if (_4305._m1[_38328]._m2.x < 0.0)
                                {
                                    _38852 = 1.0;
                                    break;
                                }
                                float2 _8164 = float2(int2(_3396.get_width(), _3396.get_height()));
                                float2 _8171 = _4305._m1[_38328]._m2 / _8164;
                                float3 _8181 = _5130._m0 - _4305._m1[_38328]._m0.xyz;
                                float _8193 = ((_4305._m1[_38328]._m0.w * 3.0) * (length(_8181) / _4305._m1[_38328]._m0.w)) * 0.004999999888241291046142578125;
                                float3 _8215 = (_5130._m0 + ((_5130._m1 * _8193) * (1.0 - fast::max(dot(_5130._m1, fast::normalize(-_8181)), 0.0)))) - _4305._m1[_38328]._m0.xyz;
                                float _8221 = length(_8215) / _4305._m1[_38328]._m0.w;
                                float3 _8352 = abs(_8215);
                                float _8354 = _8352.x;
                                float _8356 = _8352.y;
                                bool _8357 = _8354 >= _8356;
                                bool _8365;
                                if (_8357)
                                {
                                    _8365 = _8354 >= _8352.z;
                                }
                                else
                                {
                                    _8365 = _8357;
                                }
                                int _38797;
                                if (_8365)
                                {
                                    _38797 = (_8215.x > 0.0) ? 0 : 1;
                                }
                                else
                                {
                                    bool _8391 = _8356 >= _8354;
                                    bool _8399;
                                    if (_8391)
                                    {
                                        _8399 = _8356 >= _8352.z;
                                    }
                                    else
                                    {
                                        _8399 = _8391;
                                    }
                                    int _38799;
                                    if (_8399)
                                    {
                                        _38799 = (_8215.y > 0.0) ? 2 : 3;
                                    }
                                    else
                                    {
                                        _38799 = (_8215.z > 0.0) ? 4 : 5;
                                    }
                                    _38797 = _38799;
                                }
                                float3 _38802;
                                float3 _38807;
                                if (_38797 == 0)
                                {
                                    _38807 = float3(0.0, -1.0, 0.0);
                                    _38802 = float3(0.0, 0.0, -1.0);
                                }
                                else
                                {
                                    float3 _38803;
                                    float3 _38808;
                                    if (_38797 == 1)
                                    {
                                        _38808 = float3(0.0, -1.0, 0.0);
                                        _38803 = float3(0.0, 0.0, 1.0);
                                    }
                                    else
                                    {
                                        float3 _38804;
                                        float3 _38809;
                                        if (_38797 == 2)
                                        {
                                            _38809 = float3(0.0, 0.0, 1.0);
                                            _38804 = float3(1.0, 0.0, 0.0);
                                        }
                                        else
                                        {
                                            bool _8463 = _38797 == 3;
                                            float3 _38805;
                                            if (_8463)
                                            {
                                                _38805 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                _38805 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_38797 == 4));
                                            }
                                            _38809 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_8463));
                                            _38804 = _38805;
                                        }
                                        _38808 = _38809;
                                        _38803 = _38804;
                                    }
                                    _38807 = _38808;
                                    _38802 = _38803;
                                }
                                float2 _8233 = float2(0.5) / _8164;
                                float2 _8236 = _8171 + _8233;
                                float2 _8242 = (_8171 + float2(0.03125)) - _8233;
                                float _8249 = _7967 * fast::clamp(1.0 - (_5387 * 0.00048828125), 0.0, 1.0);
                                int _38812;
                                if (_8249 > 0.300000011920928955078125)
                                {
                                    _38812 = 1;
                                }
                                else
                                {
                                    _38812 = (_8249 > 0.100000001490116119384765625) ? 2 : 4;
                                }
                                int _8262 = max(1, (_382._m18 / _38812));
                                float _38814;
                                _38814 = 0.0;
                                float _8336;
                                for (int _38813 = 0; _38813 < _8262; _38814 = _8336, _38813++)
                                {
                                    float3 _8308 = _8215 + (((_38802 * ((_6363 * _3661[_38813].x) - (_6361 * _3661[_38813].y))) - (_38807 * ((_6361 * _3661[_38813].x) + (_6363 * _3661[_38813].y)))) * _8193);
                                    float3 _8480 = abs(_8308);
                                    float _8482 = _8480.x;
                                    float _8484 = _8480.y;
                                    bool _8485 = _8482 >= _8484;
                                    bool _8493;
                                    if (_8485)
                                    {
                                        _8493 = _8482 >= _8480.z;
                                    }
                                    else
                                    {
                                        _8493 = _8485;
                                    }
                                    float _38815;
                                    float _38820;
                                    float _38825;
                                    int _38830;
                                    if (_8493)
                                    {
                                        bool _8499 = _8308.x > 0.0;
                                        float _38816;
                                        if (_8499)
                                        {
                                            _38816 = -_8308.z;
                                        }
                                        else
                                        {
                                            _38816 = _8308.z;
                                        }
                                        _38830 = _8499 ? 0 : 1;
                                        _38825 = _8482;
                                        _38820 = -_8308.y;
                                        _38815 = _38816;
                                    }
                                    else
                                    {
                                        bool _8519 = _8484 >= _8482;
                                        bool _8527;
                                        if (_8519)
                                        {
                                            _8527 = _8484 >= _8480.z;
                                        }
                                        else
                                        {
                                            _8527 = _8519;
                                        }
                                        float _38817;
                                        float _38822;
                                        float _38827;
                                        int _38832;
                                        if (_8527)
                                        {
                                            bool _8533 = _8308.y > 0.0;
                                            float _38823;
                                            if (_8533)
                                            {
                                                _38823 = _8308.z;
                                            }
                                            else
                                            {
                                                _38823 = -_8308.z;
                                            }
                                            _38832 = _8533 ? 2 : 3;
                                            _38827 = _8484;
                                            _38822 = _38823;
                                            _38817 = _8308.x;
                                        }
                                        else
                                        {
                                            bool _8551 = _8308.z > 0.0;
                                            float _38819;
                                            if (_8551)
                                            {
                                                _38819 = _8308.x;
                                            }
                                            else
                                            {
                                                _38819 = -_8308.x;
                                            }
                                            _38832 = _8551 ? 4 : 5;
                                            _38827 = _8480.z;
                                            _38822 = -_8308.y;
                                            _38817 = _38819;
                                        }
                                        _38830 = _38832;
                                        _38825 = _38827;
                                        _38820 = _38822;
                                        _38815 = _38817;
                                    }
                                    float2 _8576 = (float2(_38815, _38820) / float2(2.0 * _38825)) + float2(0.5);
                                    _8576.y = 1.0 - _8576.y;
                                    float3 _8332 = float3(fast::clamp(_8171 + (_8576 * float2(0.03125)), _8236, _8242), _8221);
                                    float _38835;
                                    do
                                    {
                                        if (_38830 == 0)
                                        {
                                            _38835 = _3396.sample_compare(_3396Smplr, _8332.xy, _8221);
                                            break;
                                        }
                                        else
                                        {
                                            if (_38830 == 1)
                                            {
                                                _38835 = _3407.sample_compare(_3407Smplr, _8332.xy, _8221);
                                                break;
                                            }
                                            else
                                            {
                                                if (_38830 == 2)
                                                {
                                                    _38835 = _3418.sample_compare(_3418Smplr, _8332.xy, _8221);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_38830 == 3)
                                                    {
                                                        _38835 = _3429.sample_compare(_3429Smplr, _8332.xy, _8221);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_38830 == 4)
                                                        {
                                                            _38835 = _3440.sample_compare(_3440Smplr, _8332.xy, _8221);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            _38835 = _3447.sample_compare(_3447Smplr, _8332.xy, _8221);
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
                                    _8336 = _38814 + _38835;
                                }
                                _38852 = _38814 / float(_8262);
                                break;
                            } while(false);
                            if (_38852 <= 0.0)
                            {
                                _38979 = _38340;
                                _38978 = _38337;
                                break;
                            }
                            bool _8029 = !_7992;
                            bool _8035;
                            if (_8029)
                            {
                                _8035 = _382._m19 != 0;
                            }
                            else
                            {
                                _8035 = _8029;
                            }
                            float _38965;
                            if (_8035)
                            {
                                float _38932;
                                do
                                {
                                    float3 _8670 = fast::normalize(float3(dot(_7981, _5130._m4), dot(_7981, _5130._m5), dot(_7981, _5130._m3)));
                                    float2 _8683 = ((_8670.xy / float2(fast::max(_8670.z, 0.100000001490116119384765625))) * _5970) * _5970;
                                    float _8689 = length(_8683) / exp2(_5392.y);
                                    float _8791 = fast::clamp((_8689 - 0.5) * 0.666666686534881591796875, 0.0, 1.0);
                                    if (_8791 <= 0.0)
                                    {
                                        _38932 = 1.0;
                                        break;
                                    }
                                    float3 _8798 = float3(_37026, 1.0);
                                    float4 _8800 = _1059.sample(_1059Smplr, _8798.xy, uint(rint(_8798.z)), level(_5392.y));
                                    float _8801 = _8800.w;
                                    float _8702 = 1.0 - _8801;
                                    float _8705 = _8791 * _8702;
                                    float _8722 = fast::clamp(ceil(((_8689 * _8705) * 2.0) * _382._m21), 1.0, 16.0 * _382._m21);
                                    float3 _8739 = float3((_8683 * _8705) * (float2(1.0) / float2(int3(_1059.get_width(), _1059.get_height(), _1059.get_array_size()).xy)), _8702) / float3(_8722);
                                    float _38927;
                                    float3 _38930;
                                    _38930 = float3(_37026, _8801);
                                    _38927 = 0.0;
                                    int _38926 = 0;
                                    for (;;)
                                    {
                                        bool _8751 = _38926 < int(_8722);
                                        bool _8757;
                                        if (_8751)
                                        {
                                            _8757 = (_38927 * 32.0) < 1.0;
                                        }
                                        else
                                        {
                                            _8757 = _8751;
                                        }
                                        if (_8757)
                                        {
                                            float3 _8761 = _38930 + _8739;
                                            float3 _8808 = float3(_8761.xy, 1.0);
                                            _38930 = _8761;
                                            _38927 = fast::max(_38927, _1059.sample(_1059Smplr, _8808.xy, uint(rint(_8808.z)), level(_5392.y)).w - _8761.z);
                                            _38926++;
                                            continue;
                                        }
                                        else
                                        {
                                            break;
                                        }
                                    }
                                    _38932 = fast::clamp(1.0 - (_38927 * 32.0), 0.0, 1.0);
                                    break;
                                } while(false);
                                float _8042 = _38852 * _38932;
                                if (_8042 <= 0.0)
                                {
                                    _38979 = _38340;
                                    _38978 = _38337;
                                    break;
                                }
                                _38965 = _8042;
                            }
                            else
                            {
                                _38965 = _38852;
                            }
                            float3 _8830 = fast::normalize(_7981 + _5383);
                            float _8835 = fast::max(0.0, dot(_8830, _5383));
                            float _8872 = 1.0 - fast::clamp(_8835, 0.0, 1.0);
                            float _8875 = _8872 * _8872;
                            _38979 = _38340 + ((_8101 * _38794) * _38965);
                            _38978 = _38337 + (((_8101 * _38965) * (_33224.xyz + (fast::max(float3(0.0), float3(fast::clamp(50.0 * fast::max(_6475, fast::max(_6477, _6479)), 0.0, 1.0)) - _33224.xyz) * ((_8875 * _8875) * _8872)))) * (((((_38323.w + 2.0) * 0.125) * powr(fast::max(0.0, dot(_8830, _38324)), _38323.w)) / fast::max(_8835 * _8835, 0.0199999995529651641845703125)) * fast::max(0.0, _7996)));
                            break;
                        } while(false);
                        _39417 = _38979;
                        _39416 = _38978;
                    }
                    else
                    {
                        _39417 = _38340;
                        _39416 = _38337;
                    }
                }
                float3 _38391;
                do
                {
                    float4 _8991 = _1471.sample(_1471Smplr, _5130._m7);
                    float3 _8999 = ((_8991.xyz * 2.0) - float3(1.0)) * _382._m15;
                    float _8917 = length(_8999);
                    if (_8917 == 0.0)
                    {
                        _38391 = _38340;
                        break;
                    }
                    float _8943 = _8917 * ((dot(_5130._m3, fast::normalize(float3x3(_382._m2[0].xyz, _382._m2[1].xyz, _382._m2[2].xyz) * _8999)) < (-0.25)) ? 0.25 : 1.0);
                    if (_8943 == 0.0)
                    {
                        _38391 = _38340;
                        break;
                    }
                    float3 _8959 = (_5130._m0 * 0.0500000007450580596923828125) + float3(float(_382._m11) * 0.0005000000237487256526947021484375);
                    float3 _9014 = floor(_8959);
                    float3 _9017 = _8959 - _9014;
                    float3 _9025 = (_9017 * _9017) * (float3(3.0) - (_9017 * 2.0));
                    float3 _9099 = fract(_9014 * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _9108 = _9099 + float3(dot(_9099, _9099.yxz + float3(19.1900005340576171875)));
                    float _9110 = _9108.x;
                    float _9112 = _9108.y;
                    float _9115 = _9108.z;
                    float3 _9142 = fract((_9014 + float3(1.0, 0.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _9151 = _9142 + float3(dot(_9142, _9142.yxz + float3(19.1900005340576171875)));
                    float _9153 = _9151.x;
                    float _9155 = _9151.y;
                    float _9158 = _9151.z;
                    float _9039 = _9025.x;
                    float3 _9185 = fract((_9014 + float3(0.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _9194 = _9185 + float3(dot(_9185, _9185.yxz + float3(19.1900005340576171875)));
                    float _9196 = _9194.x;
                    float _9198 = _9194.y;
                    float _9201 = _9194.z;
                    float3 _9228 = fract((_9014 + float3(1.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _9237 = _9228 + float3(dot(_9228, _9228.yxz + float3(19.1900005340576171875)));
                    float _9239 = _9237.x;
                    float _9241 = _9237.y;
                    float _9244 = _9237.z;
                    float _9057 = _9025.z;
                    float3 _9271 = fract((_9014 + float3(0.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _9280 = _9271 + float3(dot(_9271, _9271.yxz + float3(19.1900005340576171875)));
                    float _9282 = _9280.x;
                    float _9284 = _9280.y;
                    float _9287 = _9280.z;
                    float3 _9314 = fract((_9014 + float3(1.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _9323 = _9314 + float3(dot(_9314, _9314.yxz + float3(19.1900005340576171875)));
                    float _9325 = _9323.x;
                    float _9327 = _9323.y;
                    float _9330 = _9323.z;
                    float3 _9357 = fract((_9014 + float3(0.0, 1.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _9366 = _9357 + float3(dot(_9357, _9357.yxz + float3(19.1900005340576171875)));
                    float _9368 = _9366.x;
                    float _9370 = _9366.y;
                    float _9373 = _9366.z;
                    float3 _9400 = fract((_9014 + float3(1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _9409 = _9400 + float3(dot(_9400, _9400.yxz + float3(19.1900005340576171875)));
                    float _9411 = _9409.x;
                    float _9413 = _9409.y;
                    float _9416 = _9409.z;
                    float _9094 = mix(mix(mix(dot(_9017, float3(-1.0) + (fract(float3((_9110 + _9112) * _9115, (_9110 + _9115) * _9112, (_9112 + _9115) * _9110)) * 2.0)), dot(_9017 - float3(1.0, 0.0, 0.0), float3(-1.0) + (fract(float3((_9153 + _9155) * _9158, (_9153 + _9158) * _9155, (_9155 + _9158) * _9153)) * 2.0)), _9039), mix(dot(_9017 - float3(0.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_9196 + _9198) * _9201, (_9196 + _9201) * _9198, (_9198 + _9201) * _9196)) * 2.0)), dot(_9017 - float3(1.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_9239 + _9241) * _9244, (_9239 + _9244) * _9241, (_9241 + _9244) * _9239)) * 2.0)), _9039), _9057), mix(mix(dot(_9017 - float3(0.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_9282 + _9284) * _9287, (_9282 + _9287) * _9284, (_9284 + _9287) * _9282)) * 2.0)), dot(_9017 - float3(1.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_9325 + _9327) * _9330, (_9325 + _9330) * _9327, (_9327 + _9330) * _9325)) * 2.0)), _9039), mix(dot(_9017 - float3(0.0, 1.0, 1.0), float3(-1.0) + (fract(float3((_9368 + _9370) * _9373, (_9368 + _9373) * _9370, (_9370 + _9373) * _9368)) * 2.0)), dot(_9017 - float3(1.0), float3(-1.0) + (fract(float3((_9411 + _9413) * _9416, (_9411 + _9416) * _9413, (_9413 + _9416) * _9411)) * 2.0)), _9039), _9057), _9025.y);
                    _38391 = _38340 + fast::max(float3(0.0), ((_6799 + _38340) * _8943) * fast::clamp(powr(1.019999980926513671875 - abs(_9094), 5.0), 0.0, 1.0));
                    break;
                } while(false);
                bool _9466 = (_1083._m7 & 112) != int(0u);
                bool _9470 = (_1083._m7 & 8) != int(0u);
                bool _9473 = _1083._m13 != 0;
                float _9611 = 1.0 - fast::clamp(_6347 * 0.001953125, 0.0, 1.0);
                float3 _38393;
                float3 _38394;
                _38394 = _38391;
                _38393 = _38337;
                float3 _39430;
                float3 _39431;
                float _39594;
                float _38669;
                for (int _38392 = 0; _38392 < _382._m27; _38669 = _39594, _38394 = _39431, _38393 = _39430, _38392++)
                {
                    float3 _9495 = fast::normalize(_382._m2 * float4(_382._m29[_38392]._m0.xyz, 0.0)).xyz;
                    float _9499 = dot(_9495, _38324);
                    float _38637;
                    if ((_9466 || _9470) || _9473)
                    {
                        _38637 = abs(_9499);
                    }
                    else
                    {
                        _38637 = fast::max(0.0, _9499);
                    }
                    if (_38637 <= 0.0)
                    {
                        _39594 = _38669;
                        _39431 = _38394;
                        _39430 = _38393;
                        continue;
                    }
                    float _38686;
                    if (_382._m29[_38392]._m5 > 0.0)
                    {
                        float _9655 = mix(1.0, _2840.sample(_2840Smplr, (((_5130._m0.xy + (_382._m41.xy * (_382._m41.z - _5130._m0.z))) - _382._m40.xy) * _382._m40.zw), level(0.0)).x, _382._m29[_38392]._m5 * fast::clamp(1.0 - ((_5130._m0.z - _382._m41.z) * _382._m41.w), 0.0, 1.0));
                        if (_9655 <= 0.0)
                        {
                            _39594 = _38669;
                            _39431 = _38394;
                            _39430 = _38393;
                            continue;
                        }
                        _38686 = _9655;
                    }
                    else
                    {
                        _38686 = 1.0;
                    }
                    float _38664;
                    do
                    {
                        if (_382._m29[_38392]._m3 == 0)
                        {
                            _38664 = 1.0;
                            break;
                        }
                        float2 _9707 = float2(1.0) / float2(int3(_2956.get_width(), _2956.get_height(), _2956.get_array_size()).xy);
                        bool _38656;
                        float _38665;
                        int _38640 = 0;
                        for (;;)
                        {
                            if (_38640 < _382._m29[_38392]._m3)
                            {
                                int _9790 = _38640 / 4;
                                int _9792 = spvSMod(_38640, 4);
                                float4 _9808 = _382._m29[_38392]._m7[_38640] * float4(_5130._m0 + (_6745 * _382._m29[_38392]._m2[_9790][_9792]), 1.0);
                                float _9811 = _9808.x * 0.5;
                                float _9812 = _9811 + 0.5;
                                float _9815 = _9808.y * 0.5;
                                float _9816 = 0.5 - _9815;
                                float _9818 = _9808.z;
                                float3 _9819 = float3(_9812, _9816, _9818);
                                float _9835 = _9707.x * 2.0;
                                float _9836 = fast::min(fast::min(_9812, _9816), fast::min(0.5 - _9811, _9815 + 0.5)) - _9835;
                                if ((isunordered(_9836, 0.0) || _9836 < 0.0))
                                {
                                    _38640++;
                                    continue;
                                }
                                float _9884 = float(_382._m29[_38392]._m4 + _38640);
                                int _38641;
                                float _38642;
                                _38642 = 0.0;
                                _38641 = -1;
                                float _38663;
                                for (; _38641 <= 1; _38642 = _38663, _38641++)
                                {
                                    _38663 = _38642;
                                    for (int _38661 = -1; _38661 <= 1; )
                                    {
                                        float4 _9911 = float4(_9819.xy + (float2(float(_38641), float(_38661)) * _9707), _9884, _9818);
                                        _38663 += _2956.sample_compare(_2956Smplr, _9911.xy, uint(rint(_9911.z)), _9818);
                                        _38661++;
                                        continue;
                                    }
                                }
                                float _9925 = _38642 * 0.111111111938953399658203125;
                                int _9856 = _38640 + 1;
                                bool _9862 = _382._m29[_38392]._m6 > 0.0;
                                float _38643;
                                if ((_9856 == _382._m29[_38392]._m3) && _9862)
                                {
                                    _38643 = mix(1.0, _9925, fast::clamp(_9836 / _382._m29[_38392]._m6, 0.0, 1.0));
                                }
                                else
                                {
                                    _38643 = _9925;
                                }
                                float _9732 = _9836 * 10.0;
                                bool _9734 = _9732 < 1.0;
                                bool _9741;
                                if (_9734)
                                {
                                    _9741 = _9856 < _382._m29[_38392]._m3;
                                }
                                else
                                {
                                    _9741 = _9734;
                                }
                                float _38653;
                                if (_9741)
                                {
                                    float4 _9950 = _382._m29[_38392]._m7[_9856] * float4(_5130._m0 + (_6745 * _382._m29[_38392]._m2[_9856 / 4][spvSMod(_9856, 4)]), 1.0);
                                    float _9953 = _9950.x * 0.5;
                                    float _9954 = _9953 + 0.5;
                                    float _9957 = _9950.y * 0.5;
                                    float _9958 = 0.5 - _9957;
                                    float _9960 = _9950.z;
                                    float3 _9961 = float3(_9954, _9958, _9960);
                                    float _9978 = fast::min(fast::min(_9954, _9958), fast::min(0.5 - _9953, _9957 + 0.5)) - _9835;
                                    float _38654;
                                    if (_9978 >= 0.0)
                                    {
                                        float _10026 = float(_382._m29[_38392]._m4 + _9856);
                                        int _38648;
                                        float _38649;
                                        _38649 = 0.0;
                                        _38648 = -1;
                                        float _38660;
                                        for (; _38648 <= 1; _38649 = _38660, _38648++)
                                        {
                                            _38660 = _38649;
                                            for (int _38658 = -1; _38658 <= 1; )
                                            {
                                                float4 _10053 = float4(_9961.xy + (float2(float(_38648), float(_38658)) * _9707), _10026, _9960);
                                                _38660 += _2956.sample_compare(_2956Smplr, _10053.xy, uint(rint(_10053.z)), _9960);
                                                _38658++;
                                                continue;
                                            }
                                        }
                                        float _10067 = _38649 * 0.111111111938953399658203125;
                                        float _38650;
                                        if (((_38640 + 2) == _382._m29[_38392]._m3) && _9862)
                                        {
                                            _38650 = mix(1.0, _10067, fast::clamp(_9978 / _382._m29[_38392]._m6, 0.0, 1.0));
                                        }
                                        else
                                        {
                                            _38650 = _10067;
                                        }
                                        _38654 = mix(_38650, _38643, _9732);
                                    }
                                    else
                                    {
                                        float _38655;
                                        if (_9862)
                                        {
                                            _38655 = mix(1.0, _38643, _9732);
                                        }
                                        else
                                        {
                                            _38655 = _38643;
                                        }
                                        _38654 = _38655;
                                    }
                                    _38653 = _38654;
                                }
                                else
                                {
                                    _38653 = _38643;
                                }
                                _38665 = _38653;
                                _38656 = true;
                                break;
                            }
                            else
                            {
                                _38665 = _38669;
                                _38656 = false;
                                break;
                            }
                        }
                        if (_38656)
                        {
                            _38664 = _38665;
                            break;
                        }
                        _38664 = 1.0;
                        break;
                    } while(false);
                    float _9541 = _38686 * _38664;
                    if (_9541 <= 0.0)
                    {
                        _39594 = _38664;
                        _39431 = _38394;
                        _39430 = _38393;
                        continue;
                    }
                    bool _9547 = !_9473;
                    bool _9553;
                    if (_9547)
                    {
                        _9553 = _382._m19 != 0;
                    }
                    else
                    {
                        _9553 = _9547;
                    }
                    bool _9559;
                    if (_9553)
                    {
                        _9559 = _5970 != 0.0;
                    }
                    else
                    {
                        _9559 = _9553;
                    }
                    float _38784;
                    if (_9559 && (_9611 > 0.0))
                    {
                        float _38739;
                        do
                        {
                            float3 _10105 = fast::normalize(float3(dot(_9495, _5130._m4), dot(_9495, _5130._m5), dot(_9495, _5130._m3)));
                            float2 _10118 = ((_10105.xy / float2(fast::max(_10105.z, 0.100000001490116119384765625))) * _5970) * _5970;
                            float _10124 = length(_10118) / exp2(_5392.y);
                            float _10226 = fast::clamp((_10124 - 0.5) * 0.666666686534881591796875, 0.0, 1.0);
                            if (_10226 <= 0.0)
                            {
                                _38739 = 1.0;
                                break;
                            }
                            float3 _10233 = float3(_37026, 1.0);
                            float4 _10235 = _1059.sample(_1059Smplr, _10233.xy, uint(rint(_10233.z)), level(_5392.y));
                            float _10236 = _10235.w;
                            float _10137 = 1.0 - _10236;
                            float _10140 = _10226 * _10137;
                            float _10157 = fast::clamp(ceil(((_10124 * _10140) * 2.0) * _382._m21), 1.0, 16.0 * _382._m21);
                            float3 _10174 = float3((_10118 * _10140) * (float2(1.0) / float2(int3(_1059.get_width(), _1059.get_height(), _1059.get_array_size()).xy)), _10137) / float3(_10157);
                            float _38734;
                            float3 _38737;
                            _38737 = float3(_37026, _10236);
                            _38734 = 0.0;
                            int _38733 = 0;
                            for (;;)
                            {
                                bool _10186 = _38733 < int(_10157);
                                bool _10192;
                                if (_10186)
                                {
                                    _10192 = (_38734 * 32.0) < 1.0;
                                }
                                else
                                {
                                    _10192 = _10186;
                                }
                                if (_10192)
                                {
                                    float3 _10196 = _38737 + _10174;
                                    float3 _10243 = float3(_10196.xy, 1.0);
                                    _38737 = _10196;
                                    _38734 = fast::max(_38734, _1059.sample(_1059Smplr, _10243.xy, uint(rint(_10243.z)), level(_5392.y)).w - _10196.z);
                                    _38733++;
                                    continue;
                                }
                                else
                                {
                                    break;
                                }
                            }
                            _38739 = fast::clamp(1.0 - (_38734 * 32.0), 0.0, 1.0);
                            break;
                        } while(false);
                        float _9571 = _9541 * mix(1.0, _38739, _9611);
                        if (_9571 <= 0.0)
                        {
                            _39594 = _38664;
                            _39431 = _38394;
                            _39430 = _38393;
                            continue;
                        }
                        _38784 = _9571;
                    }
                    else
                    {
                        _38784 = _9541;
                    }
                    float3 _10266 = (_382._m29[_38392]._m1.xyz * _382._m29[_38392]._m1.w) * _382._m13;
                    float3 _10279 = powr(fast::max(mix(float3(dot(_10266, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _10266, float3(_382._m14)), float3(0.0)), float3(2.2000000476837158203125));
                    float3 _10298 = fast::normalize(_9495 + _5383);
                    float _10303 = fast::max(0.0, dot(_10298, _5383));
                    float _10340 = 1.0 - fast::clamp(_10303, 0.0, 1.0);
                    float _10343 = _10340 * _10340;
                    _39594 = _38664;
                    _39431 = _38394 + ((_10279 * _38637) * _38784);
                    _39430 = _38393 + (((_10279 * _38784) * (_33224.xyz + (fast::max(float3(0.0), float3(fast::clamp(50.0 * fast::max(_6475, fast::max(_6477, _6479)), 0.0, 1.0)) - _33224.xyz) * ((_10343 * _10343) * _10340)))) * (((((_38323.w + 2.0) * 0.125) * powr(fast::max(0.0, dot(_10298, _38324)), _38323.w)) / fast::max(_10303 * _10303, 0.0199999995529651641845703125)) * fast::max(0.0, _9499)));
                }
                _38420 = _38324;
                _38416 = _33224;
                _38401 = _38393;
                _38396 = _38394;
                _38395 = _6799;
            }
            else
            {
                _38420 = _36978;
                _38416 = _36988;
                _38401 = float3(0.0);
                _38396 = float3(0.0);
                _38395 = float3(0.0);
            }
            float3 _38410;
            float3 _38411;
            float3 _38412;
            if (_6349 > 0.0)
            {
                float3 _6387 = float3(_6349);
                bool _10391;
                if (_5322)
                {
                    _10391 = (_1083._m7 & 120) == 0;
                }
                else
                {
                    _10391 = _5322;
                }
                float3 _10394 = fast::normalize(_5130._m1);
                float3 _38398;
                _38398 = float3(0.0);
                float3 _39432;
                for (int _38397 = 0; _38397 < _382._m27; _38398 = _39432, _38397++)
                {
                    float _10407 = dot(_382._m29[_38397]._m0.xyz, _10394);
                    float _38615;
                    if (_10391)
                    {
                        _38615 = fast::max(0.0, _10407);
                    }
                    else
                    {
                        _38615 = abs(_10407);
                    }
                    if (_38615 <= 0.0)
                    {
                        _39432 = _38398;
                        continue;
                    }
                    float _38617;
                    if (_382._m29[_38397]._m5 > 0.0)
                    {
                        _38617 = mix(1.0, _2840.sample(_2840Smplr, (((_5130._m0.xy + (_382._m41.xy * (_382._m41.z - _5130._m0.z))) - _382._m40.xy) * _382._m40.zw), level(0.0)).x, _382._m29[_38397]._m5 * fast::clamp(1.0 - ((_5130._m0.z - _382._m41.z) * _382._m41.w), 0.0, 1.0));
                    }
                    else
                    {
                        _38617 = 1.0;
                    }
                    float _38630;
                    if (_38617 > 0.0)
                    {
                        float _38620;
                        do
                        {
                            int _10523 = _382._m29[_38397]._m3 - 1;
                            if (_10523 < 0)
                            {
                                _38620 = 1.0;
                                break;
                            }
                            float4 _10604 = _382._m29[_38397]._m7[_10523] * float4(_5130._m0 + (_10394 * _382._m29[_38397]._m2[_10523 / 4][spvSMod(_10523, 4)]), 1.0);
                            float _10607 = _10604.x * 0.5;
                            float _10608 = _10607 + 0.5;
                            float _10611 = _10604.y * 0.5;
                            float _10612 = 0.5 - _10611;
                            float _10614 = _10604.z;
                            float _10632 = fast::min(fast::min(_10608, _10612), fast::min(0.5 - _10607, _10611 + 0.5)) - ((float2(1.0) / float2(int3(_2956.get_width(), _2956.get_height(), _2956.get_array_size()).xy)).x * 2.0);
                            if ((isunordered(_10632, 0.0) || _10632 < 0.0))
                            {
                                _38620 = 1.0;
                                break;
                            }
                            float4 _10559 = float4(_10608, _10612, float(_382._m29[_38397]._m4 + _10523), _10614);
                            float _10561 = _2956.sample_compare(_2956Smplr, _10559.xy, uint(rint(_10559.z)), _10614);
                            float _38619;
                            if (_382._m29[_38397]._m6 > 0.0)
                            {
                                _38619 = mix(1.0, _10561, fast::clamp(_10632 / _382._m29[_38397]._m6, 0.0, 1.0));
                            }
                            else
                            {
                                _38619 = _10561;
                            }
                            _38620 = _38619;
                            break;
                        } while(false);
                        _38630 = _38617 * _38620;
                    }
                    else
                    {
                        _38630 = _38617;
                    }
                    float3 _10654 = (_382._m29[_38397]._m1.xyz * _382._m29[_38397]._m1.w) * _382._m13;
                    _39432 = _38398 + ((powr(fast::max(mix(float3(dot(_10654, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _10654, float3(_382._m14)), float3(0.0)), float3(2.2000000476837158203125)) * _38615) * _38630);
                }
                _38412 = mix(_38395, _5130._m9, _6387);
                _38411 = mix(_38396, _5130._m10 + _38398, _6387);
                _38410 = _38401 * (1.0 - _6349);
            }
            else
            {
                _38412 = _38395;
                _38411 = _38396;
                _38410 = _38401;
            }
            float3 _5448 = _38412 + _38411;
            float4 _5450 = out.m_5162;
            float3 _10688 = powr(fast::max((powr(fast::max(_5450.xyz, float3(0.0)), float3(2.2000000476837158203125)) * _5448) + _38410, float3(0.0)), float3(0.4545454680919647216796875));
            out.m_5162.x = _10688.x;
            out.m_5162.y = _10688.y;
            out.m_5162.z = _10688.z;
            if ((_1083._m7 & 65536) != int(0u))
            {
                float4 _10693 = _1486.sample(_1486Smplr, _5130._m7);
                float3 _38463;
                do
                {
                    float _10722 = 1.0 - _6349;
                    if (_10722 <= 0.0)
                    {
                        _38463 = out.m_5162.xyz;
                        break;
                    }
                    float3 _10733 = float3(_37026, 2.0);
                    float4 _10734 = _1059.sample(_1059Smplr, _10733.xy, uint(rint(_10733.z)));
                    float3x3 _10746 = transpose(float3x3(_382._m2[0].xyz, _382._m2[1].xyz, _382._m2[2].xyz));
                    float3 _10753 = _10746 * reflect(-_5383, _38420);
                    float _10819 = _10753.z;
                    float _10845 = fast::max(dot(_10753, _382._m31.xyz), 0.0);
                    float _10849 = 1.0 - abs(_10819);
                    float _38460;
                    do
                    {
                        if (_382._m7.z <= 0.0)
                        {
                            _38460 = 0.0;
                            break;
                        }
                        float3 _10904 = fast::normalize(_10753);
                        float _10906 = _10904.z;
                        float _38459;
                        if (_10906 > 0.0)
                        {
                            float3 _10970 = -(_10746 * _382._m2[3].xyz);
                            float _10910 = _10970.z;
                            _38459 = fast::clamp((fast::max(_382._m35 - _10910, 0.0) + (_382._m37 * exp((-fast::max(fast::max(_10910, _382._m35) - _382._m35, 0.0)) / _382._m37))) / (_10906 * _382._m7.y), 0.0, 1.0);
                        }
                        else
                        {
                            _38459 = 1.0;
                        }
                        _38460 = ((_382._m6.w * _382._m34) * (1.0 - smoothstep(0.0, _382._m7.z, _10906))) * mix(_38459, 1.0, _382._m36);
                        break;
                    } while(false);
                    float3 _38462;
                    _38462 = float3(0.0);
                    for (int _38461 = 0; _38461 < _382._m27; )
                    {
                        float3 _11034 = (_382._m29[_38461]._m1.xyz * _382._m29[_38461]._m1.w) * _382._m13;
                        _38462 += (powr(fast::max(mix(float3(dot(_11034, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _11034, float3(_382._m14)), float3(0.0)), float3(2.2000000476837158203125)) * fast::max(_382._m29[_38461]._m0.z, 0.0));
                        _38461++;
                        continue;
                    }
                    float3 _10770 = mix(_38462 * float3(0.1500000059604644775390625, 0.1599999964237213134765625, 0.0900000035762786865234375), powr(fast::max(mix((_954.sample(_954Smplr, float3(-_10753.x, _10753.y, _10819), level(fast::clamp(7.0 - log2(_38416.w + 1.0), 0.0, 6.0))).xyz * _382._m30.xyz) + (_382._m33.xyz * ((((((_10845 * _10845) * _10845) * _10845) * _10849) * _10849) + (0.5 * powr(_10845, 64.0)))), _382._m6.xyz, float3(fast::max(_38460, _382._m6.w * _382._m30.w))), float3(0.0)), float3(2.2000000476837158203125)), float3(smoothstep(-0.100000001490116119384765625, 0.100000001490116119384765625, _10819)));
                    float _11055 = 1.0 - fast::clamp(dot(_38420, _5383), 0.0, 1.0);
                    float _11058 = _11055 * _11055;
                    _38463 = powr(fast::max(powr(fast::max(out.m_5162.xyz, float3(0.0)), float3(2.2000000476837158203125)) + (((((_38416.xyz + (fast::max(float3(0.0), float3(fast::clamp(50.0 * fast::max(_38416.x, fast::max(_38416.y, _38416.z)), 0.0, 1.0)) - _38416.xyz) * ((_11058 * _11058) * _11055))) * mix(float3(dot(_10770, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _10770, float3(0.1500000059604644775390625))) * powr(_10734.w, 4.0)) * (1.0 - (_10693.x * _382._m16))) * _10722), float3(0.0)), float3(0.4545454680919647216796875));
                    break;
                } while(false);
                out.m_5162.x = _38463.x;
                out.m_5162.y = _38463.y;
                out.m_5162.z = _38463.z;
            }
            float _11099 = _382._m6.w * _382._m34;
            float3 _11173 = transpose(float3x3(_382._m2[0].xyz, _382._m2[1].xyz, _382._m2[2].xyz)) * _382._m2[3].xyz;
            float3 _11174 = -_11173;
            float _11126 = _11174.z;
            float _11130 = fast::min(_11126, _5130._m0.z);
            float _11134 = fast::max(_11126, _5130._m0.z);
            float _11137 = _11134 - _11130;
            float _38469;
            if (_11137 > 1.0)
            {
                _38469 = ((fast::min(_11134, _382._m35) - fast::min(_11130, _382._m35)) + (_382._m37 * (exp((-fast::max(fast::max(_11130, _382._m35) - _382._m35, 0.0)) / _382._m37) - exp((-fast::max(fast::max(_11134, _382._m35) - _382._m35, 0.0)) / _382._m37)))) / _11137;
            }
            else
            {
                _38469 = exp((-fast::max((0.5 * (_11130 + _11134)) - _382._m35, 0.0)) / _382._m37);
            }
            float _11113 = _11099 * smoothstep(_382._m7.x, fast::max(_382._m7.y, _382._m7.x + 1.0), _5387 * mix(_38469, 1.0, _382._m36));
            float4 _5495 = out.m_5162;
            float3 _5501 = float3(_11113);
            float3 _5502 = mix(_5495.xyz, _382._m6.xyz, _5501);
            out.m_5162.x = _5502.x;
            out.m_5162.y = _5502.y;
            out.m_5162.z = _5502.z;
            float _38474;
            do
            {
                if (_382._m6.w <= 0.0)
                {
                    _38474 = 0.0;
                    break;
                }
                float _38470;
                do
                {
                    if (_382._m28.y <= 0.0)
                    {
                        _38470 = 0.0;
                        break;
                    }
                    _38470 = smoothstep(_382._m28.x, fast::max(_382._m28.y, _382._m28.x + 1.0), distance(_11174, _5130._m0));
                    break;
                } while(false);
                float _38473;
                do
                {
                    if (_382._m7.w <= 0.0)
                    {
                        _38473 = 0.0;
                        break;
                    }
                    float _38472;
                    _38472 = 0.0;
                    for (int _38471 = 0; _38471 < 16; )
                    {
                        float2 _11341 = mix(_11174.xy, _5130._m0.xy, float2((float(_38471) + 0.5) * 0.0625));
                        float2 _11352 = fast::min(_11341 - _382._m8.xy, _382._m8.zw - _11341);
                        _38472 += (1.0 - smoothstep(0.0, _382._m7.w, fast::min(_11352.x, _11352.y)));
                        _38471++;
                        continue;
                    }
                    _38473 = 1.0 - exp(-(((_38472 * 0.375) * distance(_11174.xy, _5130._m0.xy)) / _382._m7.w));
                    break;
                } while(false);
                _38474 = _382._m6.w * fast::max(_38470, _38473);
                break;
            } while(false);
            bool _5515 = _38474 > 0.0;
            if (_5515)
            {
                float4 _5518 = out.m_5162;
                float3 _11392 = fast::normalize(_5130._m0 + _11173);
                float4 _11426 = _954.sample(_954Smplr, float3(-_11392.x, _11392.yz));
                float _11449 = fast::max(dot(_11392, _382._m31.xyz), 0.0);
                float _11453 = 1.0 - abs(_11392.z);
                float _38476;
                do
                {
                    if (_382._m7.z <= 0.0)
                    {
                        _38476 = 0.0;
                        break;
                    }
                    float3 _11508 = fast::normalize(_11392);
                    float _11510 = _11508.z;
                    float _38475;
                    if (_11510 > 0.0)
                    {
                        _38475 = fast::clamp((fast::max(_382._m35 - _11126, 0.0) + (_382._m37 * exp((-fast::max(fast::max(_11126, _382._m35) - _382._m35, 0.0)) / _382._m37))) / (_11510 * _382._m7.y), 0.0, 1.0);
                    }
                    else
                    {
                        _38475 = 1.0;
                    }
                    _38476 = (_11099 * (1.0 - smoothstep(0.0, _382._m7.z, _11510))) * mix(_38475, 1.0, _382._m36);
                    break;
                } while(false);
                float3 _5526 = mix(_5518.xyz, mix((_11426.xyz * _382._m30.xyz) + (_382._m33.xyz * ((((((_11449 * _11449) * _11449) * _11449) * _11453) * _11453) + (0.5 * powr(_11449, 64.0)))), _382._m6.xyz, float3(fast::max(_38476, _382._m6.w * _382._m30.w))), float3(_38474));
                out.m_5162.x = _5526.x;
                out.m_5162.y = _5526.y;
                out.m_5162.z = _5526.z;
            }
            if (_1083._m30 != 0)
            {
                do
                {
                    float _11609 = (1.0 - _11113) * (1.0 - _38474);
                    for (int _38477 = 0; _38477 < 2; _38477++)
                    {
                        if ((_1083._m30 & (1 << _38477)) == 0)
                        {
                            continue;
                        }
                        float4 _11632 = _5127.sample(_5127Smplr, (_5130._m6 * _1083._m31[_38477].xy));
                        float _38612;
                        if (_1083._m31[_38477].w > 0.0)
                        {
                            _38612 = 1.0 - smoothstep(_1083._m31[_38477].z, _1083._m31[_38477].w, _5387);
                        }
                        else
                        {
                            _38612 = 1.0;
                        }
                        float4 _11658 = out.m_5162;
                        float3 _11660 = _11658.xyz * (float3(1.0) - ((_11632.xyz * _5130._m8.xyz) * (_11609 * _38612)));
                        out.m_5162.x = _11660.x;
                        out.m_5162.y = _11660.y;
                        out.m_5162.z = _11660.z;
                    }
                    if ((_1083._m30 & 4) == 0)
                    {
                        break;
                    }
                    bool _11679 = _1083._m24 > 0.0;
                    bool _11687;
                    if (_11679)
                    {
                        _11687 = _5387 >= _1083._m24;
                    }
                    else
                    {
                        _11687 = _11679;
                    }
                    if (_11687)
                    {
                        break;
                    }
                    float2 _11923 = float2(_5130._m0.x - _1083._m27, _1083._m28 - _5130._m0.y) * _1083._m29;
                    float2 _11927 = fast::clamp(_11923, float2(0.0), float2(1.0));
                    float2 _11935 = (_11927 * float2(int2(_1211.get_width(), _1211.get_height()))) - float2(0.5);
                    int2 _11938 = int2(floor(_11935));
                    float2 _11940 = fract(_11935);
                    float4 _12646 = _1211.read(uint2(clamp(_11938, int2(0), int2(_1211.get_width(), _1211.get_height()) - int2(1))), 0);
                    float _12649 = _12646.z * 255.0;
                    bool _12650 = _12649 > 254.5;
                    bool _12657;
                    if (_12650)
                    {
                        _12657 = (_12646.x * 255.0) < 254.5;
                    }
                    else
                    {
                        _12657 = _12650;
                    }
                    float _38487;
                    if (_12657)
                    {
                        _38487 = _12646.x * 255.0;
                    }
                    else
                    {
                        _38487 = _12649;
                    }
                    float4 _38488;
                    if (_12657)
                    {
                        _38488 = float4(0.0, 0.0, 0.0, _12646.w);
                    }
                    else
                    {
                        _38488 = _12646;
                    }
                    float4 _12697 = _1211.read(uint2(clamp(_11938 + int2(1, 0), int2(0), int2(_1211.get_width(), _1211.get_height()) - int2(1))), 0);
                    float _12700 = _12697.z * 255.0;
                    bool _12701 = _12700 > 254.5;
                    bool _12708;
                    if (_12701)
                    {
                        _12708 = (_12697.x * 255.0) < 254.5;
                    }
                    else
                    {
                        _12708 = _12701;
                    }
                    float _38489;
                    if (_12708)
                    {
                        _38489 = _12697.x * 255.0;
                    }
                    else
                    {
                        _38489 = _12700;
                    }
                    float4 _38490;
                    if (_12708)
                    {
                        _38490 = float4(0.0, 0.0, 0.0, _12697.w);
                    }
                    else
                    {
                        _38490 = _12697;
                    }
                    float4 _12748 = _1211.read(uint2(clamp(_11938 + int2(0, 1), int2(0), int2(_1211.get_width(), _1211.get_height()) - int2(1))), 0);
                    float _12751 = _12748.z * 255.0;
                    bool _12752 = _12751 > 254.5;
                    bool _12759;
                    if (_12752)
                    {
                        _12759 = (_12748.x * 255.0) < 254.5;
                    }
                    else
                    {
                        _12759 = _12752;
                    }
                    float _38491;
                    if (_12759)
                    {
                        _38491 = _12748.x * 255.0;
                    }
                    else
                    {
                        _38491 = _12751;
                    }
                    float4 _38492;
                    if (_12759)
                    {
                        _38492 = float4(0.0, 0.0, 0.0, _12748.w);
                    }
                    else
                    {
                        _38492 = _12748;
                    }
                    float4 _12799 = _1211.read(uint2(clamp(_11938 + int2(1), int2(0), int2(_1211.get_width(), _1211.get_height()) - int2(1))), 0);
                    float _12802 = _12799.z * 255.0;
                    bool _12803 = _12802 > 254.5;
                    bool _12810;
                    if (_12803)
                    {
                        _12810 = (_12799.x * 255.0) < 254.5;
                    }
                    else
                    {
                        _12810 = _12803;
                    }
                    float _38493;
                    if (_12810)
                    {
                        _38493 = _12799.x * 255.0;
                    }
                    else
                    {
                        _38493 = _12802;
                    }
                    float4 _38494;
                    if (_12810)
                    {
                        _38494 = float4(0.0, 0.0, 0.0, _12799.w);
                    }
                    else
                    {
                        _38494 = _12799;
                    }
                    float _11963 = _11940.x;
                    float4 _11964 = float4(_11963);
                    float _11973 = _11940.y;
                    float4 _11975 = mix(mix(_38488, _38490, _11964), mix(_38492, _38494, _11964), float4(_11973));
                    float _12001 = mix(mix(float(_12657), float(_12708), _11963), mix(float(_12759), float(_12810), _11963), _11973);
                    float2 _12003 = _5130._m0.xy * 1.7000000476837158203125;
                    float2 _12848 = fract(_12003);
                    int2 _12851 = int2(floor(_12003));
                    float2 _12859 = (_12848 * _12848) * (float2(3.0) - (_12848 * 2.0));
                    uint2 _12904 = (uint2(_12851) * uint2(1664525u)) + uint2(1013904223u);
                    uint _12906 = _12904.y;
                    uint _12910 = _12904.x + (_12906 * 1664525u);
                    uint2 _39877 = uint2(_12910, _12906 + (_12910 * 1664525u));
                    uint2 _12923 = _39877 ^ (_39877 >> uint2(16u));
                    uint _12925 = _12923.y;
                    uint _12929 = _12923.x + (_12925 * 1664525u);
                    uint2 _39878 = uint2(_12929, _12925 + (_12929 * 1664525u));
                    uint2 _12942 = _39878 ^ (_39878 >> uint2(16u));
                    uint2 _12956 = (uint2(_12851 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _12958 = _12956.y;
                    uint _12962 = _12956.x + (_12958 * 1664525u);
                    uint2 _39879 = uint2(_12962, _12958 + (_12962 * 1664525u));
                    uint2 _12975 = _39879 ^ (_39879 >> uint2(16u));
                    uint _12977 = _12975.y;
                    uint _12981 = _12975.x + (_12977 * 1664525u);
                    uint2 _39880 = uint2(_12981, _12977 + (_12981 * 1664525u));
                    uint2 _12994 = _39880 ^ (_39880 >> uint2(16u));
                    uint2 _13008 = (uint2(_12851 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _13010 = _13008.y;
                    uint _13014 = _13008.x + (_13010 * 1664525u);
                    uint2 _39881 = uint2(_13014, _13010 + (_13014 * 1664525u));
                    uint2 _13027 = _39881 ^ (_39881 >> uint2(16u));
                    uint _13029 = _13027.y;
                    uint _13033 = _13027.x + (_13029 * 1664525u);
                    uint2 _39882 = uint2(_13033, _13029 + (_13033 * 1664525u));
                    uint2 _13046 = _39882 ^ (_39882 >> uint2(16u));
                    uint2 _13060 = (uint2(_12851 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _13062 = _13060.y;
                    uint _13066 = _13060.x + (_13062 * 1664525u);
                    uint2 _39883 = uint2(_13066, _13062 + (_13066 * 1664525u));
                    uint2 _13079 = _39883 ^ (_39883 >> uint2(16u));
                    uint _13081 = _13079.y;
                    uint _13085 = _13079.x + (_13081 * 1664525u);
                    uint2 _39884 = uint2(_13085, _13081 + (_13085 * 1664525u));
                    uint2 _13098 = _39884 ^ (_39884 >> uint2(16u));
                    float _12886 = _12859.x;
                    float2 _12010 = (_5130._m0.xy * 0.449999988079071044921875) + float2(17.0);
                    float2 _13118 = fract(_12010);
                    int2 _13121 = int2(floor(_12010));
                    float2 _13129 = (_13118 * _13118) * (float2(3.0) - (_13118 * 2.0));
                    uint2 _13174 = (uint2(_13121) * uint2(1664525u)) + uint2(1013904223u);
                    uint _13176 = _13174.y;
                    uint _13180 = _13174.x + (_13176 * 1664525u);
                    uint2 _39885 = uint2(_13180, _13176 + (_13180 * 1664525u));
                    uint2 _13193 = _39885 ^ (_39885 >> uint2(16u));
                    uint _13195 = _13193.y;
                    uint _13199 = _13193.x + (_13195 * 1664525u);
                    uint2 _39886 = uint2(_13199, _13195 + (_13199 * 1664525u));
                    uint2 _13212 = _39886 ^ (_39886 >> uint2(16u));
                    uint2 _13226 = (uint2(_13121 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _13228 = _13226.y;
                    uint _13232 = _13226.x + (_13228 * 1664525u);
                    uint2 _39887 = uint2(_13232, _13228 + (_13232 * 1664525u));
                    uint2 _13245 = _39887 ^ (_39887 >> uint2(16u));
                    uint _13247 = _13245.y;
                    uint _13251 = _13245.x + (_13247 * 1664525u);
                    uint2 _39888 = uint2(_13251, _13247 + (_13251 * 1664525u));
                    uint2 _13264 = _39888 ^ (_39888 >> uint2(16u));
                    uint2 _13278 = (uint2(_13121 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _13280 = _13278.y;
                    uint _13284 = _13278.x + (_13280 * 1664525u);
                    uint2 _39889 = uint2(_13284, _13280 + (_13284 * 1664525u));
                    uint2 _13297 = _39889 ^ (_39889 >> uint2(16u));
                    uint _13299 = _13297.y;
                    uint _13303 = _13297.x + (_13299 * 1664525u);
                    uint2 _39890 = uint2(_13303, _13299 + (_13303 * 1664525u));
                    uint2 _13316 = _39890 ^ (_39890 >> uint2(16u));
                    uint2 _13330 = (uint2(_13121 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _13332 = _13330.y;
                    uint _13336 = _13330.x + (_13332 * 1664525u);
                    uint2 _39891 = uint2(_13336, _13332 + (_13336 * 1664525u));
                    uint2 _13349 = _39891 ^ (_39891 >> uint2(16u));
                    uint _13351 = _13349.y;
                    uint _13355 = _13349.x + (_13351 * 1664525u);
                    uint2 _39892 = uint2(_13355, _13351 + (_13355 * 1664525u));
                    uint2 _13368 = _39892 ^ (_39892 >> uint2(16u));
                    float _13156 = _13129.x;
                    float _12014 = ((mix(mix(float((_12942.x ^ _12942.y) >> 8u) * 5.9604644775390625e-08, float((_12994.x ^ _12994.y) >> 8u) * 5.9604644775390625e-08, _12886), mix(float((_13046.x ^ _13046.y) >> 8u) * 5.9604644775390625e-08, float((_13098.x ^ _13098.y) >> 8u) * 5.9604644775390625e-08, _12886), _12859.y) - 0.5) * 0.5) + ((mix(mix(float((_13212.x ^ _13212.y) >> 8u) * 5.9604644775390625e-08, float((_13264.x ^ _13264.y) >> 8u) * 5.9604644775390625e-08, _13156), mix(float((_13316.x ^ _13316.y) >> 8u) * 5.9604644775390625e-08, float((_13368.x ^ _13368.y) >> 8u) * 5.9604644775390625e-08, _13156), _13129.y) - 0.5) * 0.89999997615814208984375);
                    float _12019 = ((_11975.z * 255.0) - 128.0) * 0.25;
                    float _12022 = _12019 + _12014;
                    float _12024 = fwidth(_12022);
                    float _12025 = fast::max(_12024, 0.0199999995529651641845703125);
                    float _12029 = _11975.x * 15.9375;
                    float _12034 = smoothstep(-_12025, _12025, _12022);
                    float2 _12038 = (_5130._m0.xy * 3.099999904632568359375) + float2(5.0);
                    float2 _13388 = fract(_12038);
                    int2 _13391 = int2(floor(_12038));
                    float2 _13399 = (_13388 * _13388) * (float2(3.0) - (_13388 * 2.0));
                    uint2 _13444 = (uint2(_13391) * uint2(1664525u)) + uint2(1013904223u);
                    uint _13446 = _13444.y;
                    uint _13450 = _13444.x + (_13446 * 1664525u);
                    uint2 _39893 = uint2(_13450, _13446 + (_13450 * 1664525u));
                    uint2 _13463 = _39893 ^ (_39893 >> uint2(16u));
                    uint _13465 = _13463.y;
                    uint _13469 = _13463.x + (_13465 * 1664525u);
                    uint2 _39894 = uint2(_13469, _13465 + (_13469 * 1664525u));
                    uint2 _13482 = _39894 ^ (_39894 >> uint2(16u));
                    uint2 _13496 = (uint2(_13391 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _13498 = _13496.y;
                    uint _13502 = _13496.x + (_13498 * 1664525u);
                    uint2 _39895 = uint2(_13502, _13498 + (_13502 * 1664525u));
                    uint2 _13515 = _39895 ^ (_39895 >> uint2(16u));
                    uint _13517 = _13515.y;
                    uint _13521 = _13515.x + (_13517 * 1664525u);
                    uint2 _39896 = uint2(_13521, _13517 + (_13521 * 1664525u));
                    uint2 _13534 = _39896 ^ (_39896 >> uint2(16u));
                    uint2 _13548 = (uint2(_13391 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _13550 = _13548.y;
                    uint _13554 = _13548.x + (_13550 * 1664525u);
                    uint2 _39897 = uint2(_13554, _13550 + (_13554 * 1664525u));
                    uint2 _13567 = _39897 ^ (_39897 >> uint2(16u));
                    uint _13569 = _13567.y;
                    uint _13573 = _13567.x + (_13569 * 1664525u);
                    uint2 _39898 = uint2(_13573, _13569 + (_13573 * 1664525u));
                    uint2 _13586 = _39898 ^ (_39898 >> uint2(16u));
                    uint2 _13600 = (uint2(_13391 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _13602 = _13600.y;
                    uint _13606 = _13600.x + (_13602 * 1664525u);
                    uint2 _39899 = uint2(_13606, _13602 + (_13606 * 1664525u));
                    uint2 _13619 = _39899 ^ (_39899 >> uint2(16u));
                    uint _13621 = _13619.y;
                    uint _13625 = _13619.x + (_13621 * 1664525u);
                    uint2 _39900 = uint2(_13625, _13621 + (_13625 * 1664525u));
                    uint2 _13638 = _39900 ^ (_39900 >> uint2(16u));
                    float _13426 = _13399.x;
                    float _13435 = mix(mix(float((_13482.x ^ _13482.y) >> 8u) * 5.9604644775390625e-08, float((_13534.x ^ _13534.y) >> 8u) * 5.9604644775390625e-08, _13426), mix(float((_13586.x ^ _13586.y) >> 8u) * 5.9604644775390625e-08, float((_13638.x ^ _13638.y) >> 8u) * 5.9604644775390625e-08, _13426), _13399.y);
                    float2 _12054 = (_5130._m0.xy * 0.89999997615814208984375) + float2(9.0);
                    float2 _13658 = fract(_12054);
                    int2 _13661 = int2(floor(_12054));
                    float2 _13669 = (_13658 * _13658) * (float2(3.0) - (_13658 * 2.0));
                    uint2 _13714 = (uint2(_13661) * uint2(1664525u)) + uint2(1013904223u);
                    uint _13716 = _13714.y;
                    uint _13720 = _13714.x + (_13716 * 1664525u);
                    uint2 _39901 = uint2(_13720, _13716 + (_13720 * 1664525u));
                    uint2 _13733 = _39901 ^ (_39901 >> uint2(16u));
                    uint _13735 = _13733.y;
                    uint _13739 = _13733.x + (_13735 * 1664525u);
                    uint2 _39902 = uint2(_13739, _13735 + (_13739 * 1664525u));
                    uint2 _13752 = _39902 ^ (_39902 >> uint2(16u));
                    uint2 _13766 = (uint2(_13661 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _13768 = _13766.y;
                    uint _13772 = _13766.x + (_13768 * 1664525u);
                    uint2 _39903 = uint2(_13772, _13768 + (_13772 * 1664525u));
                    uint2 _13785 = _39903 ^ (_39903 >> uint2(16u));
                    uint _13787 = _13785.y;
                    uint _13791 = _13785.x + (_13787 * 1664525u);
                    uint2 _39904 = uint2(_13791, _13787 + (_13791 * 1664525u));
                    uint2 _13804 = _39904 ^ (_39904 >> uint2(16u));
                    uint2 _13818 = (uint2(_13661 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _13820 = _13818.y;
                    uint _13824 = _13818.x + (_13820 * 1664525u);
                    uint2 _39905 = uint2(_13824, _13820 + (_13824 * 1664525u));
                    uint2 _13837 = _39905 ^ (_39905 >> uint2(16u));
                    uint _13839 = _13837.y;
                    uint _13843 = _13837.x + (_13839 * 1664525u);
                    uint2 _39906 = uint2(_13843, _13839 + (_13843 * 1664525u));
                    uint2 _13856 = _39906 ^ (_39906 >> uint2(16u));
                    uint2 _13870 = (uint2(_13661 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _13872 = _13870.y;
                    uint _13876 = _13870.x + (_13872 * 1664525u);
                    uint2 _39907 = uint2(_13876, _13872 + (_13876 * 1664525u));
                    uint2 _13889 = _39907 ^ (_39907 >> uint2(16u));
                    uint _13891 = _13889.y;
                    uint _13895 = _13889.x + (_13891 * 1664525u);
                    uint2 _39908 = uint2(_13895, _13891 + (_13895 * 1664525u));
                    uint2 _13908 = _39908 ^ (_39908 >> uint2(16u));
                    float _13696 = _13669.x;
                    float _12058 = (smoothstep((-2.400000095367431640625) + (1.60000002384185791015625 * _13435), (-0.20000000298023223876953125) + (0.60000002384185791015625 * _13435), _12022) * (1.0 - _12034)) * (0.300000011920928955078125 + (0.699999988079071044921875 * mix(mix(float((_13752.x ^ _13752.y) >> 8u) * 5.9604644775390625e-08, float((_13804.x ^ _13804.y) >> 8u) * 5.9604644775390625e-08, _13696), mix(float((_13856.x ^ _13856.y) >> 8u) * 5.9604644775390625e-08, float((_13908.x ^ _13908.y) >> 8u) * 5.9604644775390625e-08, _13696), _13669.y)));
                    float2 _12060 = _5130._m0.xy * 0.23299999535083770751953125;
                    float2 _13924 = dfdx(_12060);
                    float2 _13926 = dfdy(_12060);
                    float2 _13930 = float2(int2(_1207.get_width(), _1207.get_height()));
                    float _13934 = _13930.x;
                    float _13937 = floor((_13930.y / _13934) + 0.5);
                    float _13953 = (0.5 * exp2(log2(fast::max(fast::max(length(_13924), length(_13926)) * _13934, 1.0)))) / _13934;
                    float2 _13961 = fast::clamp(fract(_12060), float2(_13953), float2(1.0 - _13953));
                    float2 _13975 = float2(1.0, 1.0 / _13937);
                    float3 _13983 = _1207.sample(_1207Smplr, float2(_13961.x, _13961.y / _13937), gradient2d(_13924 * _13975, _13926 * _13975)).xyz;
                    float2 _12067 = float2(_5130._m0.y, -_5130._m0.x);
                    float2 _12070 = (_12067 * 0.06170000135898590087890625) + float2(0.310000002384185791015625);
                    float2 _13994 = dfdx(_12070);
                    float2 _13996 = dfdy(_12070);
                    float2 _14000 = float2(int2(_1207.get_width(), _1207.get_height()));
                    float _14004 = _14000.x;
                    float _14007 = floor((_14000.y / _14004) + 0.5);
                    float _14023 = (0.5 * exp2(log2(fast::max(fast::max(length(_13994), length(_13996)) * _14004, 1.0)))) / _14004;
                    float2 _14031 = fast::clamp(fract(_12070), float2(_14023), float2(1.0 - _14023));
                    float2 _14045 = float2(1.0, 1.0 / _14007);
                    float2 _12084 = float2(1.0) / float2(int2(_1211.get_width(), _1211.get_height()));
                    float2 _12089 = float2(_12084.x, 0.0);
                    float2 _12106 = float2(0.0, _12084.y);
                    float _12124 = floor((_11975.y * 255.0) + 0.5) * 0.012271846644580364227294921875;
                    float2 _12145 = (_5130._m0.xy * 0.10999999940395355224609375) + float2(3.0);
                    float2 _14068 = fract(_12145);
                    int2 _14071 = int2(floor(_12145));
                    float2 _14079 = (_14068 * _14068) * (float2(3.0) - (_14068 * 2.0));
                    uint2 _14124 = (uint2(_14071) * uint2(1664525u)) + uint2(1013904223u);
                    uint _14126 = _14124.y;
                    uint _14130 = _14124.x + (_14126 * 1664525u);
                    uint2 _39909 = uint2(_14130, _14126 + (_14130 * 1664525u));
                    uint2 _14143 = _39909 ^ (_39909 >> uint2(16u));
                    uint _14145 = _14143.y;
                    uint _14149 = _14143.x + (_14145 * 1664525u);
                    uint2 _39910 = uint2(_14149, _14145 + (_14149 * 1664525u));
                    uint2 _14162 = _39910 ^ (_39910 >> uint2(16u));
                    uint2 _14176 = (uint2(_14071 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _14178 = _14176.y;
                    uint _14182 = _14176.x + (_14178 * 1664525u);
                    uint2 _39911 = uint2(_14182, _14178 + (_14182 * 1664525u));
                    uint2 _14195 = _39911 ^ (_39911 >> uint2(16u));
                    uint _14197 = _14195.y;
                    uint _14201 = _14195.x + (_14197 * 1664525u);
                    uint2 _39912 = uint2(_14201, _14197 + (_14201 * 1664525u));
                    uint2 _14214 = _39912 ^ (_39912 >> uint2(16u));
                    uint2 _14228 = (uint2(_14071 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _14230 = _14228.y;
                    uint _14234 = _14228.x + (_14230 * 1664525u);
                    uint2 _39913 = uint2(_14234, _14230 + (_14234 * 1664525u));
                    uint2 _14247 = _39913 ^ (_39913 >> uint2(16u));
                    uint _14249 = _14247.y;
                    uint _14253 = _14247.x + (_14249 * 1664525u);
                    uint2 _39914 = uint2(_14253, _14249 + (_14253 * 1664525u));
                    uint2 _14266 = _39914 ^ (_39914 >> uint2(16u));
                    uint2 _14280 = (uint2(_14071 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _14282 = _14280.y;
                    uint _14286 = _14280.x + (_14282 * 1664525u);
                    uint2 _39915 = uint2(_14286, _14282 + (_14286 * 1664525u));
                    uint2 _14299 = _39915 ^ (_39915 >> uint2(16u));
                    uint _14301 = _14299.y;
                    uint _14305 = _14299.x + (_14301 * 1664525u);
                    uint2 _39916 = uint2(_14305, _14301 + (_14305 * 1664525u));
                    uint2 _14318 = _39916 ^ (_39916 >> uint2(16u));
                    float _14106 = _14079.x;
                    float _12149 = ((_12029 - _12019) * ((dot(float2(_1211.sample(_1211Smplr, (_11927 + _12089)).z - _1211.sample(_1211Smplr, (_11927 - _12089)).z, _1211.sample(_1211Smplr, (_11927 - _12106)).z - _1211.sample(_1211Smplr, (_11927 + _12106)).z), float2(-sin(_12124), cos(_12124))) > 0.0) ? (-1.0) : 1.0)) - (0.4000000059604644775390625 * (mix(mix(float((_14162.x ^ _14162.y) >> 8u) * 5.9604644775390625e-08, float((_14214.x ^ _14214.y) >> 8u) * 5.9604644775390625e-08, _14106), mix(float((_14266.x ^ _14266.y) >> 8u) * 5.9604644775390625e-08, float((_14318.x ^ _14318.y) >> 8u) * 5.9604644775390625e-08, _14106), _14079.y) - 0.5));
                    float _12152 = 1.0 - smoothstep(3.599999904632568359375, 5.0, _12029);
                    float2 _12166 = (_5130._m0.xy * 0.070000000298023223876953125) + float2(41.0);
                    float2 _14338 = fract(_12166);
                    int2 _14341 = int2(floor(_12166));
                    float2 _14349 = (_14338 * _14338) * (float2(3.0) - (_14338 * 2.0));
                    uint2 _14394 = (uint2(_14341) * uint2(1664525u)) + uint2(1013904223u);
                    uint _14396 = _14394.y;
                    uint _14400 = _14394.x + (_14396 * 1664525u);
                    uint2 _39917 = uint2(_14400, _14396 + (_14400 * 1664525u));
                    uint2 _14413 = _39917 ^ (_39917 >> uint2(16u));
                    uint _14415 = _14413.y;
                    uint _14419 = _14413.x + (_14415 * 1664525u);
                    uint2 _39918 = uint2(_14419, _14415 + (_14419 * 1664525u));
                    uint2 _14432 = _39918 ^ (_39918 >> uint2(16u));
                    uint2 _14446 = (uint2(_14341 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _14448 = _14446.y;
                    uint _14452 = _14446.x + (_14448 * 1664525u);
                    uint2 _39919 = uint2(_14452, _14448 + (_14452 * 1664525u));
                    uint2 _14465 = _39919 ^ (_39919 >> uint2(16u));
                    uint _14467 = _14465.y;
                    uint _14471 = _14465.x + (_14467 * 1664525u);
                    uint2 _39920 = uint2(_14471, _14467 + (_14471 * 1664525u));
                    uint2 _14484 = _39920 ^ (_39920 >> uint2(16u));
                    uint2 _14498 = (uint2(_14341 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _14500 = _14498.y;
                    uint _14504 = _14498.x + (_14500 * 1664525u);
                    uint2 _39921 = uint2(_14504, _14500 + (_14504 * 1664525u));
                    uint2 _14517 = _39921 ^ (_39921 >> uint2(16u));
                    uint _14519 = _14517.y;
                    uint _14523 = _14517.x + (_14519 * 1664525u);
                    uint2 _39922 = uint2(_14523, _14519 + (_14523 * 1664525u));
                    uint2 _14536 = _39922 ^ (_39922 >> uint2(16u));
                    uint2 _14550 = (uint2(_14341 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _14552 = _14550.y;
                    uint _14556 = _14550.x + (_14552 * 1664525u);
                    uint2 _39923 = uint2(_14556, _14552 + (_14556 * 1664525u));
                    uint2 _14569 = _39923 ^ (_39923 >> uint2(16u));
                    uint _14571 = _14569.y;
                    uint _14575 = _14569.x + (_14571 * 1664525u);
                    uint2 _39924 = uint2(_14575, _14571 + (_14575 * 1664525u));
                    uint2 _14588 = _39924 ^ (_39924 >> uint2(16u));
                    float _14376 = _14349.x;
                    float2 _12181 = (_5130._m0.xy * 0.800000011920928955078125) + float2(71.0);
                    float2 _14608 = fract(_12181);
                    int2 _14611 = int2(floor(_12181));
                    float2 _14619 = (_14608 * _14608) * (float2(3.0) - (_14608 * 2.0));
                    uint2 _14664 = (uint2(_14611) * uint2(1664525u)) + uint2(1013904223u);
                    uint _14666 = _14664.y;
                    uint _14670 = _14664.x + (_14666 * 1664525u);
                    uint2 _39925 = uint2(_14670, _14666 + (_14670 * 1664525u));
                    uint2 _14683 = _39925 ^ (_39925 >> uint2(16u));
                    uint _14685 = _14683.y;
                    uint _14689 = _14683.x + (_14685 * 1664525u);
                    uint2 _39926 = uint2(_14689, _14685 + (_14689 * 1664525u));
                    uint2 _14702 = _39926 ^ (_39926 >> uint2(16u));
                    uint2 _14716 = (uint2(_14611 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _14718 = _14716.y;
                    uint _14722 = _14716.x + (_14718 * 1664525u);
                    uint2 _39927 = uint2(_14722, _14718 + (_14722 * 1664525u));
                    uint2 _14735 = _39927 ^ (_39927 >> uint2(16u));
                    uint _14737 = _14735.y;
                    uint _14741 = _14735.x + (_14737 * 1664525u);
                    uint2 _39928 = uint2(_14741, _14737 + (_14741 * 1664525u));
                    uint2 _14754 = _39928 ^ (_39928 >> uint2(16u));
                    uint2 _14768 = (uint2(_14611 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _14770 = _14768.y;
                    uint _14774 = _14768.x + (_14770 * 1664525u);
                    uint2 _39929 = uint2(_14774, _14770 + (_14774 * 1664525u));
                    uint2 _14787 = _39929 ^ (_39929 >> uint2(16u));
                    uint _14789 = _14787.y;
                    uint _14793 = _14787.x + (_14789 * 1664525u);
                    uint2 _39930 = uint2(_14793, _14789 + (_14793 * 1664525u));
                    uint2 _14806 = _39930 ^ (_39930 >> uint2(16u));
                    uint2 _14820 = (uint2(_14611 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _14822 = _14820.y;
                    uint _14826 = _14820.x + (_14822 * 1664525u);
                    uint2 _39931 = uint2(_14826, _14822 + (_14826 * 1664525u));
                    uint2 _14839 = _39931 ^ (_39931 >> uint2(16u));
                    uint _14841 = _14839.y;
                    uint _14845 = _14839.x + (_14841 * 1664525u);
                    uint2 _39932 = uint2(_14845, _14841 + (_14845 * 1664525u));
                    uint2 _14858 = _39932 ^ (_39932 >> uint2(16u));
                    float _14646 = _14619.x;
                    float2 _12187 = (_5130._m0.xy * 0.12999999523162841796875) + float2(5.0);
                    float2 _14878 = fract(_12187);
                    int2 _14881 = int2(floor(_12187));
                    float2 _14889 = (_14878 * _14878) * (float2(3.0) - (_14878 * 2.0));
                    uint2 _14934 = (uint2(_14881) * uint2(1664525u)) + uint2(1013904223u);
                    uint _14936 = _14934.y;
                    uint _14940 = _14934.x + (_14936 * 1664525u);
                    uint2 _39933 = uint2(_14940, _14936 + (_14940 * 1664525u));
                    uint2 _14953 = _39933 ^ (_39933 >> uint2(16u));
                    uint _14955 = _14953.y;
                    uint _14959 = _14953.x + (_14955 * 1664525u);
                    uint2 _39934 = uint2(_14959, _14955 + (_14959 * 1664525u));
                    uint2 _14972 = _39934 ^ (_39934 >> uint2(16u));
                    uint2 _14986 = (uint2(_14881 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _14988 = _14986.y;
                    uint _14992 = _14986.x + (_14988 * 1664525u);
                    uint2 _39935 = uint2(_14992, _14988 + (_14992 * 1664525u));
                    uint2 _15005 = _39935 ^ (_39935 >> uint2(16u));
                    uint _15007 = _15005.y;
                    uint _15011 = _15005.x + (_15007 * 1664525u);
                    uint2 _39936 = uint2(_15011, _15007 + (_15011 * 1664525u));
                    uint2 _15024 = _39936 ^ (_39936 >> uint2(16u));
                    uint2 _15038 = (uint2(_14881 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _15040 = _15038.y;
                    uint _15044 = _15038.x + (_15040 * 1664525u);
                    uint2 _39937 = uint2(_15044, _15040 + (_15044 * 1664525u));
                    uint2 _15057 = _39937 ^ (_39937 >> uint2(16u));
                    uint _15059 = _15057.y;
                    uint _15063 = _15057.x + (_15059 * 1664525u);
                    uint2 _39938 = uint2(_15063, _15059 + (_15063 * 1664525u));
                    uint2 _15076 = _39938 ^ (_39938 >> uint2(16u));
                    uint2 _15090 = (uint2(_14881 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _15092 = _15090.y;
                    uint _15096 = _15090.x + (_15092 * 1664525u);
                    uint2 _39939 = uint2(_15096, _15092 + (_15096 * 1664525u));
                    uint2 _15109 = _39939 ^ (_39939 >> uint2(16u));
                    uint _15111 = _15109.y;
                    uint _15115 = _15109.x + (_15111 * 1664525u);
                    uint2 _39940 = uint2(_15115, _15111 + (_15115 * 1664525u));
                    uint2 _15128 = _39940 ^ (_39940 >> uint2(16u));
                    float _14916 = _14889.x;
                    float _12204 = ((((1.0 - smoothstep(0.25, 0.64999997615814208984375, abs(_12149))) * (1.0 - smoothstep(3.400000095367431640625, 3.7999999523162841796875, _12029))) * _12152) * _12034) * (smoothstep(0.449999988079071044921875, 0.699999988079071044921875, mix(mix(float((_14702.x ^ _14702.y) >> 8u) * 5.9604644775390625e-08, float((_14754.x ^ _14754.y) >> 8u) * 5.9604644775390625e-08, _14646), mix(float((_14806.x ^ _14806.y) >> 8u) * 5.9604644775390625e-08, float((_14858.x ^ _14858.y) >> 8u) * 5.9604644775390625e-08, _14646), _14619.y)) * smoothstep(0.300000011920928955078125, 0.60000002384185791015625, mix(mix(float((_14972.x ^ _14972.y) >> 8u) * 5.9604644775390625e-08, float((_15024.x ^ _15024.y) >> 8u) * 5.9604644775390625e-08, _14916), mix(float((_15076.x ^ _15076.y) >> 8u) * 5.9604644775390625e-08, float((_15128.x ^ _15128.y) >> 8u) * 5.9604644775390625e-08, _14916), _14889.y)));
                    float3 _12209 = (_13983 * (0.64999997615814208984375 + (0.699999988079071044921875 * dot(_1207.sample(_1207Smplr, float2(_14031.x, _14031.y / _14007), gradient2d(_13994 * _14045, _13996 * _14045)).xyz, float3(0.333000004291534423828125))))) * (1.0 - (0.12999999523162841796875 * (((fast::max(1.0 - smoothstep(0.0, 0.300000011920928955078125, abs(_12149 + 0.75)), 1.0 - smoothstep(0.0, 0.300000011920928955078125, abs(_12149 - 0.75))) * smoothstep(0.25, 0.64999997615814208984375, mix(mix(float((_14432.x ^ _14432.y) >> 8u) * 5.9604644775390625e-08, float((_14484.x ^ _14484.y) >> 8u) * 5.9604644775390625e-08, _14376), mix(float((_14536.x ^ _14536.y) >> 8u) * 5.9604644775390625e-08, float((_14588.x ^ _14588.y) >> 8u) * 5.9604644775390625e-08, _14376), _14349.y))) * _12152) * _12034)));
                    float3 _12216 = mix(_12209, _12209 * float3(0.7200000286102294921875, 0.800000011920928955078125, 0.5), float3(0.60000002384185791015625 * _12204));
                    float3 _12223 = mix(_12216, _12216 * float3(0.7200000286102294921875, 0.800000011920928955078125, 0.5), float3(_12058 * 0.89999997615814208984375));
                    float _12230 = _11923.x;
                    float _12231 = step(0.0, _12230);
                    float _12234 = step(_12230, 1.0);
                    float _12237 = _11923.y;
                    float _12238 = step(0.0, _12237);
                    float _12242 = step(_12237, 1.0);
                    float _12245 = fast::max(_12034 * 0.949999988079071044921875, _12058 * 0.550000011920928955078125) * (((_12231 * _12234) * _12238) * _12242);
                    float3 _38495;
                    float _38496;
                    if ((floor((float(int2(_1207.get_width(), _1207.get_height()).y) / float(int2(_1207.get_width(), _1207.get_height()).x)) + 0.5) > 2.5) && (_12001 > 0.00999999977648258209228515625))
                    {
                        float _12270 = ((mix(mix(_38487, _38489, _11963), mix(_38491, _38493, _11963), _11973) - 128.0) * 0.25) + (0.300000011920928955078125 * _12014);
                        float _12273 = fast::max(fwidth(_12270), 0.0199999995529651641845703125);
                        float _12298 = ((((smoothstep(-_12273, _12273, _12270) * smoothstep(0.0199999995529651641845703125, 0.25, _12001)) * _12231) * _12234) * _12238) * _12242;
                        float2 _12302 = (_5130._m0.xy * 0.85000002384185791015625) + float2(0.12999999523162841796875);
                        float2 _15144 = dfdx(_12302);
                        float2 _15146 = dfdy(_12302);
                        float2 _15150 = float2(int2(_1207.get_width(), _1207.get_height()));
                        float _15154 = _15150.x;
                        float _15157 = floor((_15150.y / _15154) + 0.5);
                        float _15173 = (0.5 * exp2(log2(fast::max(fast::max(length(_15144), length(_15146)) * _15154, 1.0)))) / _15154;
                        float2 _15181 = fast::clamp(fract(_12302), float2(_15173), float2(1.0 - _15173));
                        float2 _15195 = float2(1.0, 1.0 / _15157);
                        float2 _12312 = (_12067 * 0.23090000450611114501953125) + float2(0.4099999964237213134765625);
                        float2 _15214 = dfdx(_12312);
                        float2 _15216 = dfdy(_12312);
                        float2 _15220 = float2(int2(_1207.get_width(), _1207.get_height()));
                        float _15224 = _15220.x;
                        float _15227 = floor((_15220.y / _15224) + 0.5);
                        float _15243 = (0.5 * exp2(log2(fast::max(fast::max(length(_15214), length(_15216)) * _15224, 1.0)))) / _15224;
                        float2 _15251 = fast::clamp(fract(_12312), float2(_15243), float2(1.0 - _15243));
                        float2 _15265 = float2(1.0, 1.0 / _15227);
                        _38496 = fast::max(_12245 * (1.0 - _12298), _12298 * 0.9700000286102294921875);
                        _38495 = mix(_12223, (_1207.sample(_1207Smplr, float2(_15181.x, (_15181.y + 2.0) / _15157), gradient2d(_15144 * _15195, _15146 * _15195)).xyz * (0.699999988079071044921875 + (0.60000002384185791015625 * dot(_1207.sample(_1207Smplr, float2(_15251.x, (_15251.y + 2.0) / _15227), gradient2d(_15214 * _15265, _15216 * _15265)).xyz, float3(0.333000004291534423828125))))) / fast::max(_1083._m0.xyz, float3(0.0500000007450580596923828125)), float3(_12298));
                    }
                    else
                    {
                        _38496 = _12245;
                        _38495 = _12223;
                    }
                    float _12341 = _11975.w * 63.75;
                    float2 _12345 = (_5130._m0.xy * 0.699999988079071044921875) + float2(83.0);
                    float2 _15288 = fract(_12345);
                    int2 _15291 = int2(floor(_12345));
                    float2 _15299 = (_15288 * _15288) * (float2(3.0) - (_15288 * 2.0));
                    uint2 _15344 = (uint2(_15291) * uint2(1664525u)) + uint2(1013904223u);
                    uint _15346 = _15344.y;
                    uint _15350 = _15344.x + (_15346 * 1664525u);
                    uint2 _39941 = uint2(_15350, _15346 + (_15350 * 1664525u));
                    uint2 _15363 = _39941 ^ (_39941 >> uint2(16u));
                    uint _15365 = _15363.y;
                    uint _15369 = _15363.x + (_15365 * 1664525u);
                    uint2 _39942 = uint2(_15369, _15365 + (_15369 * 1664525u));
                    uint2 _15382 = _39942 ^ (_39942 >> uint2(16u));
                    uint2 _15396 = (uint2(_15291 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _15398 = _15396.y;
                    uint _15402 = _15396.x + (_15398 * 1664525u);
                    uint2 _39943 = uint2(_15402, _15398 + (_15402 * 1664525u));
                    uint2 _15415 = _39943 ^ (_39943 >> uint2(16u));
                    uint _15417 = _15415.y;
                    uint _15421 = _15415.x + (_15417 * 1664525u);
                    uint2 _39944 = uint2(_15421, _15417 + (_15421 * 1664525u));
                    uint2 _15434 = _39944 ^ (_39944 >> uint2(16u));
                    uint2 _15448 = (uint2(_15291 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _15450 = _15448.y;
                    uint _15454 = _15448.x + (_15450 * 1664525u);
                    uint2 _39945 = uint2(_15454, _15450 + (_15454 * 1664525u));
                    uint2 _15467 = _39945 ^ (_39945 >> uint2(16u));
                    uint _15469 = _15467.y;
                    uint _15473 = _15467.x + (_15469 * 1664525u);
                    uint2 _39946 = uint2(_15473, _15469 + (_15473 * 1664525u));
                    uint2 _15486 = _39946 ^ (_39946 >> uint2(16u));
                    uint2 _15500 = (uint2(_15291 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _15502 = _15500.y;
                    uint _15506 = _15500.x + (_15502 * 1664525u);
                    uint2 _39947 = uint2(_15506, _15502 + (_15506 * 1664525u));
                    uint2 _15519 = _39947 ^ (_39947 >> uint2(16u));
                    uint _15521 = _15519.y;
                    uint _15525 = _15519.x + (_15521 * 1664525u);
                    uint2 _39948 = uint2(_15525, _15521 + (_15525 * 1664525u));
                    uint2 _15538 = _39948 ^ (_39948 >> uint2(16u));
                    float _15326 = _15299.x;
                    float _12348 = (mix(mix(float((_15382.x ^ _15382.y) >> 8u) * 5.9604644775390625e-08, float((_15434.x ^ _15434.y) >> 8u) * 5.9604644775390625e-08, _15326), mix(float((_15486.x ^ _15486.y) >> 8u) * 5.9604644775390625e-08, float((_15538.x ^ _15538.y) >> 8u) * 5.9604644775390625e-08, _15326), _15299.y) - 0.5) * 1.60000002384185791015625;
                    float _12359 = (1.0 - smoothstep(1.0 + _12348, 3.0 + _12348, _12341)) * (1.0 - step(60.0, _12341));
                    float3 _12371 = fast::normalize(_5130._m1);
                    float2 _12375 = (_5130._m0.xy * 0.60000002384185791015625) + float2(23.0);
                    float2 _15558 = fract(_12375);
                    int2 _15561 = int2(floor(_12375));
                    float2 _15569 = (_15558 * _15558) * (float2(3.0) - (_15558 * 2.0));
                    uint2 _15614 = (uint2(_15561) * uint2(1664525u)) + uint2(1013904223u);
                    uint _15616 = _15614.y;
                    uint _15620 = _15614.x + (_15616 * 1664525u);
                    uint2 _39949 = uint2(_15620, _15616 + (_15620 * 1664525u));
                    uint2 _15633 = _39949 ^ (_39949 >> uint2(16u));
                    uint _15635 = _15633.y;
                    uint _15639 = _15633.x + (_15635 * 1664525u);
                    uint2 _39950 = uint2(_15639, _15635 + (_15639 * 1664525u));
                    uint2 _15652 = _39950 ^ (_39950 >> uint2(16u));
                    uint2 _15666 = (uint2(_15561 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _15668 = _15666.y;
                    uint _15672 = _15666.x + (_15668 * 1664525u);
                    uint2 _39951 = uint2(_15672, _15668 + (_15672 * 1664525u));
                    uint2 _15685 = _39951 ^ (_39951 >> uint2(16u));
                    uint _15687 = _15685.y;
                    uint _15691 = _15685.x + (_15687 * 1664525u);
                    uint2 _39952 = uint2(_15691, _15687 + (_15691 * 1664525u));
                    uint2 _15704 = _39952 ^ (_39952 >> uint2(16u));
                    uint2 _15718 = (uint2(_15561 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _15720 = _15718.y;
                    uint _15724 = _15718.x + (_15720 * 1664525u);
                    uint2 _39953 = uint2(_15724, _15720 + (_15724 * 1664525u));
                    uint2 _15737 = _39953 ^ (_39953 >> uint2(16u));
                    uint _15739 = _15737.y;
                    uint _15743 = _15737.x + (_15739 * 1664525u);
                    uint2 _39954 = uint2(_15743, _15739 + (_15743 * 1664525u));
                    uint2 _15756 = _39954 ^ (_39954 >> uint2(16u));
                    uint2 _15770 = (uint2(_15561 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _15772 = _15770.y;
                    uint _15776 = _15770.x + (_15772 * 1664525u);
                    uint2 _39955 = uint2(_15776, _15772 + (_15776 * 1664525u));
                    uint2 _15789 = _39955 ^ (_39955 >> uint2(16u));
                    uint _15791 = _15789.y;
                    uint _15795 = _15789.x + (_15791 * 1664525u);
                    uint2 _39956 = uint2(_15795, _15791 + (_15795 * 1664525u));
                    uint2 _15808 = _39956 ^ (_39956 >> uint2(16u));
                    float _15596 = _15569.x;
                    float2 _12382 = (_5130._m0.xy * 2.7000000476837158203125) + float2(5.0);
                    float2 _15828 = fract(_12382);
                    int2 _15831 = int2(floor(_12382));
                    float2 _15839 = (_15828 * _15828) * (float2(3.0) - (_15828 * 2.0));
                    uint2 _15884 = (uint2(_15831) * uint2(1664525u)) + uint2(1013904223u);
                    uint _15886 = _15884.y;
                    uint _15890 = _15884.x + (_15886 * 1664525u);
                    uint2 _39957 = uint2(_15890, _15886 + (_15890 * 1664525u));
                    uint2 _15903 = _39957 ^ (_39957 >> uint2(16u));
                    uint _15905 = _15903.y;
                    uint _15909 = _15903.x + (_15905 * 1664525u);
                    uint2 _39958 = uint2(_15909, _15905 + (_15909 * 1664525u));
                    uint2 _15922 = _39958 ^ (_39958 >> uint2(16u));
                    uint2 _15936 = (uint2(_15831 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _15938 = _15936.y;
                    uint _15942 = _15936.x + (_15938 * 1664525u);
                    uint2 _39959 = uint2(_15942, _15938 + (_15942 * 1664525u));
                    uint2 _15955 = _39959 ^ (_39959 >> uint2(16u));
                    uint _15957 = _15955.y;
                    uint _15961 = _15955.x + (_15957 * 1664525u);
                    uint2 _39960 = uint2(_15961, _15957 + (_15961 * 1664525u));
                    uint2 _15974 = _39960 ^ (_39960 >> uint2(16u));
                    uint2 _15988 = (uint2(_15831 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _15990 = _15988.y;
                    uint _15994 = _15988.x + (_15990 * 1664525u);
                    uint2 _39961 = uint2(_15994, _15990 + (_15994 * 1664525u));
                    uint2 _16007 = _39961 ^ (_39961 >> uint2(16u));
                    uint _16009 = _16007.y;
                    uint _16013 = _16007.x + (_16009 * 1664525u);
                    uint2 _39962 = uint2(_16013, _16009 + (_16013 * 1664525u));
                    uint2 _16026 = _39962 ^ (_39962 >> uint2(16u));
                    uint2 _16040 = (uint2(_15831 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _16042 = _16040.y;
                    uint _16046 = _16040.x + (_16042 * 1664525u);
                    uint2 _39963 = uint2(_16046, _16042 + (_16046 * 1664525u));
                    uint2 _16059 = _39963 ^ (_39963 >> uint2(16u));
                    uint _16061 = _16059.y;
                    uint _16065 = _16059.x + (_16061 * 1664525u);
                    uint2 _39964 = uint2(_16065, _16061 + (_16065 * 1664525u));
                    uint2 _16078 = _39964 ^ (_39964 >> uint2(16u));
                    float _15866 = _15839.x;
                    float2 _12390 = (_5130._m0.xy * 9.0) + float2(71.0);
                    float2 _16098 = fract(_12390);
                    int2 _16101 = int2(floor(_12390));
                    float2 _16109 = (_16098 * _16098) * (float2(3.0) - (_16098 * 2.0));
                    uint2 _16154 = (uint2(_16101) * uint2(1664525u)) + uint2(1013904223u);
                    uint _16156 = _16154.y;
                    uint _16160 = _16154.x + (_16156 * 1664525u);
                    uint2 _39965 = uint2(_16160, _16156 + (_16160 * 1664525u));
                    uint2 _16173 = _39965 ^ (_39965 >> uint2(16u));
                    uint _16175 = _16173.y;
                    uint _16179 = _16173.x + (_16175 * 1664525u);
                    uint2 _39966 = uint2(_16179, _16175 + (_16179 * 1664525u));
                    uint2 _16192 = _39966 ^ (_39966 >> uint2(16u));
                    uint2 _16206 = (uint2(_16101 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _16208 = _16206.y;
                    uint _16212 = _16206.x + (_16208 * 1664525u);
                    uint2 _39967 = uint2(_16212, _16208 + (_16212 * 1664525u));
                    uint2 _16225 = _39967 ^ (_39967 >> uint2(16u));
                    uint _16227 = _16225.y;
                    uint _16231 = _16225.x + (_16227 * 1664525u);
                    uint2 _39968 = uint2(_16231, _16227 + (_16231 * 1664525u));
                    uint2 _16244 = _39968 ^ (_39968 >> uint2(16u));
                    uint2 _16258 = (uint2(_16101 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _16260 = _16258.y;
                    uint _16264 = _16258.x + (_16260 * 1664525u);
                    uint2 _39969 = uint2(_16264, _16260 + (_16264 * 1664525u));
                    uint2 _16277 = _39969 ^ (_39969 >> uint2(16u));
                    uint _16279 = _16277.y;
                    uint _16283 = _16277.x + (_16279 * 1664525u);
                    uint2 _39970 = uint2(_16283, _16279 + (_16283 * 1664525u));
                    uint2 _16296 = _39970 ^ (_39970 >> uint2(16u));
                    uint2 _16310 = (uint2(_16101 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _16312 = _16310.y;
                    uint _16316 = _16310.x + (_16312 * 1664525u);
                    uint2 _39971 = uint2(_16316, _16312 + (_16316 * 1664525u));
                    uint2 _16329 = _39971 ^ (_39971 >> uint2(16u));
                    uint _16331 = _16329.y;
                    uint _16335 = _16329.x + (_16331 * 1664525u);
                    uint2 _39972 = uint2(_16335, _16331 + (_16335 * 1664525u));
                    uint2 _16348 = _39972 ^ (_39972 >> uint2(16u));
                    float _16136 = _16109.x;
                    float _12394 = (((mix(mix(float((_15652.x ^ _15652.y) >> 8u) * 5.9604644775390625e-08, float((_15704.x ^ _15704.y) >> 8u) * 5.9604644775390625e-08, _15596), mix(float((_15756.x ^ _15756.y) >> 8u) * 5.9604644775390625e-08, float((_15808.x ^ _15808.y) >> 8u) * 5.9604644775390625e-08, _15596), _15569.y) - 0.5) * 0.0500000007450580596923828125) + ((mix(mix(float((_15922.x ^ _15922.y) >> 8u) * 5.9604644775390625e-08, float((_15974.x ^ _15974.y) >> 8u) * 5.9604644775390625e-08, _15866), mix(float((_16026.x ^ _16026.y) >> 8u) * 5.9604644775390625e-08, float((_16078.x ^ _16078.y) >> 8u) * 5.9604644775390625e-08, _15866), _15839.y) - 0.5) * 0.039999999105930328369140625)) + ((mix(mix(float((_16192.x ^ _16192.y) >> 8u) * 5.9604644775390625e-08, float((_16244.x ^ _16244.y) >> 8u) * 5.9604644775390625e-08, _16136), mix(float((_16296.x ^ _16296.y) >> 8u) * 5.9604644775390625e-08, float((_16348.x ^ _16348.y) >> 8u) * 5.9604644775390625e-08, _16136), _16109.y) - 0.5) * 0.02999999932944774627685546875);
                    float _12397 = _12371.z;
                    float _12400 = smoothstep(0.819999992847442626953125, 0.699999988079071044921875, _12397 + fast::clamp(_12394, -0.0350000001490116119384765625, 0.0350000001490116119384765625));
                    float2 _12404 = powr(abs(_12371.xy), float2(4.0));
                    float2 _12413 = _12404 / float2((_12404.x + _12404.y) + 9.9999997473787516355514526367188e-05);
                    float _12419 = _12413.x;
                    float _12420 = mix(_5130._m0.y, _5130._m0.x, _12419);
                    float2 _12431 = float2(_5130._m0.xz);
                    float2 _12432 = _12431 * 0.20000000298023223876953125;
                    float2 _16364 = dfdx(_12432);
                    float2 _16366 = dfdy(_12432);
                    float2 _16370 = float2(int2(_1207.get_width(), _1207.get_height()));
                    float _16374 = _16370.x;
                    float _16377 = floor((_16370.y / _16374) + 0.5);
                    float _16393 = (0.5 * exp2(log2(fast::max(fast::max(length(_16364), length(_16366)) * _16374, 1.0)))) / _16374;
                    float2 _16401 = fast::clamp(fract(_12432), float2(_16393), float2(1.0 - _16393));
                    float2 _16415 = float2(1.0, 1.0 / _16377);
                    float2 _12438 = float2(_5130._m0.yz);
                    float2 _12439 = _12438 * 0.20000000298023223876953125;
                    float2 _16434 = dfdx(_12439);
                    float2 _16436 = dfdy(_12439);
                    float2 _16440 = float2(int2(_1207.get_width(), _1207.get_height()));
                    float _16444 = _16440.x;
                    float _16447 = floor((_16440.y / _16444) + 0.5);
                    float _16463 = (0.5 * exp2(log2(fast::max(fast::max(length(_16434), length(_16436)) * _16444, 1.0)))) / _16444;
                    float2 _16471 = fast::clamp(fract(_12439), float2(_16463), float2(1.0 - _16463));
                    float2 _16485 = float2(1.0, 1.0 / _16447);
                    float3 _12443 = float3(_12419);
                    float2 _12446 = _5130._m0.xy * 0.20000000298023223876953125;
                    float2 _16504 = dfdx(_12446);
                    float2 _16506 = dfdy(_12446);
                    float2 _16510 = float2(int2(_1207.get_width(), _1207.get_height()));
                    float _16514 = _16510.x;
                    float _16517 = floor((_16510.y / _16514) + 0.5);
                    float _16533 = (0.5 * exp2(log2(fast::max(fast::max(length(_16504), length(_16506)) * _16514, 1.0)))) / _16514;
                    float2 _16541 = fast::clamp(fract(_12446), float2(_16533), float2(1.0 - _16533));
                    float2 _16555 = float2(1.0, 1.0 / _16517);
                    float3 _12449 = float3(smoothstep(0.5, 0.800000011920928955078125, _12397));
                    float2 _12458 = (_12431 * 0.0430000014603137969970703125) + float2(0.37000000476837158203125);
                    float2 _16574 = dfdx(_12458);
                    float2 _16576 = dfdy(_12458);
                    float2 _16580 = float2(int2(_1207.get_width(), _1207.get_height()));
                    float _16584 = _16580.x;
                    float _16587 = floor((_16580.y / _16584) + 0.5);
                    float _16603 = (0.5 * exp2(log2(fast::max(fast::max(length(_16574), length(_16576)) * _16584, 1.0)))) / _16584;
                    float2 _16611 = fast::clamp(fract(_12458), float2(_16603), float2(1.0 - _16603));
                    float2 _16625 = float2(1.0, 1.0 / _16587);
                    float2 _12467 = (_12438 * 0.0430000014603137969970703125) + float2(0.37000000476837158203125);
                    float2 _16644 = dfdx(_12467);
                    float2 _16646 = dfdy(_12467);
                    float2 _16650 = float2(int2(_1207.get_width(), _1207.get_height()));
                    float _16654 = _16650.x;
                    float _16657 = floor((_16650.y / _16654) + 0.5);
                    float _16673 = (0.5 * exp2(log2(fast::max(fast::max(length(_16644), length(_16646)) * _16654, 1.0)))) / _16654;
                    float2 _16681 = fast::clamp(fract(_12467), float2(_16673), float2(1.0 - _16673));
                    float2 _16695 = float2(1.0, 1.0 / _16657);
                    float2 _12476 = (_5130._m0.xy * 0.0430000014603137969970703125) + float2(0.37000000476837158203125);
                    float2 _16714 = dfdx(_12476);
                    float2 _16716 = dfdy(_12476);
                    float2 _16720 = float2(int2(_1207.get_width(), _1207.get_height()));
                    float _16724 = _16720.x;
                    float _16727 = floor((_16720.y / _16724) + 0.5);
                    float _16743 = (0.5 * exp2(log2(fast::max(fast::max(length(_16714), length(_16716)) * _16724, 1.0)))) / _16724;
                    float2 _16751 = fast::clamp(fract(_12476), float2(_16743), float2(1.0 - _16743));
                    float2 _16765 = float2(1.0, 1.0 / _16727);
                    float2 _12484 = (_5130._m0.xy * 0.3499999940395355224609375) + float2(61.0);
                    float2 _16788 = fract(_12484);
                    int2 _16791 = int2(floor(_12484));
                    float2 _16799 = (_16788 * _16788) * (float2(3.0) - (_16788 * 2.0));
                    uint2 _16844 = (uint2(_16791) * uint2(1664525u)) + uint2(1013904223u);
                    uint _16846 = _16844.y;
                    uint _16850 = _16844.x + (_16846 * 1664525u);
                    uint2 _39973 = uint2(_16850, _16846 + (_16850 * 1664525u));
                    uint2 _16863 = _39973 ^ (_39973 >> uint2(16u));
                    uint _16865 = _16863.y;
                    uint _16869 = _16863.x + (_16865 * 1664525u);
                    uint2 _39974 = uint2(_16869, _16865 + (_16869 * 1664525u));
                    uint2 _16882 = _39974 ^ (_39974 >> uint2(16u));
                    uint2 _16896 = (uint2(_16791 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _16898 = _16896.y;
                    uint _16902 = _16896.x + (_16898 * 1664525u);
                    uint2 _39975 = uint2(_16902, _16898 + (_16902 * 1664525u));
                    uint2 _16915 = _39975 ^ (_39975 >> uint2(16u));
                    uint _16917 = _16915.y;
                    uint _16921 = _16915.x + (_16917 * 1664525u);
                    uint2 _39976 = uint2(_16921, _16917 + (_16921 * 1664525u));
                    uint2 _16934 = _39976 ^ (_39976 >> uint2(16u));
                    uint2 _16948 = (uint2(_16791 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _16950 = _16948.y;
                    uint _16954 = _16948.x + (_16950 * 1664525u);
                    uint2 _39977 = uint2(_16954, _16950 + (_16954 * 1664525u));
                    uint2 _16967 = _39977 ^ (_39977 >> uint2(16u));
                    uint _16969 = _16967.y;
                    uint _16973 = _16967.x + (_16969 * 1664525u);
                    uint2 _39978 = uint2(_16973, _16969 + (_16973 * 1664525u));
                    uint2 _16986 = _39978 ^ (_39978 >> uint2(16u));
                    uint2 _17000 = (uint2(_16791 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _17002 = _17000.y;
                    uint _17006 = _17000.x + (_17002 * 1664525u);
                    uint2 _39979 = uint2(_17006, _17002 + (_17006 * 1664525u));
                    uint2 _17019 = _39979 ^ (_39979 >> uint2(16u));
                    uint _17021 = _17019.y;
                    uint _17025 = _17019.x + (_17021 * 1664525u);
                    uint2 _39980 = uint2(_17025, _17021 + (_17025 * 1664525u));
                    uint2 _17038 = _39980 ^ (_39980 >> uint2(16u));
                    float _16826 = _16799.x;
                    float2 _12497 = (float2(_5130._m0.x + _5130._m0.y, _5130._m0.z) * 0.89999997615814208984375) + float2(37.0);
                    float2 _17058 = fract(_12497);
                    int2 _17061 = int2(floor(_12497));
                    float2 _17069 = (_17058 * _17058) * (float2(3.0) - (_17058 * 2.0));
                    uint2 _17114 = (uint2(_17061) * uint2(1664525u)) + uint2(1013904223u);
                    uint _17116 = _17114.y;
                    uint _17120 = _17114.x + (_17116 * 1664525u);
                    uint2 _39981 = uint2(_17120, _17116 + (_17120 * 1664525u));
                    uint2 _17133 = _39981 ^ (_39981 >> uint2(16u));
                    uint _17135 = _17133.y;
                    uint _17139 = _17133.x + (_17135 * 1664525u);
                    uint2 _39982 = uint2(_17139, _17135 + (_17139 * 1664525u));
                    uint2 _17152 = _39982 ^ (_39982 >> uint2(16u));
                    uint2 _17166 = (uint2(_17061 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _17168 = _17166.y;
                    uint _17172 = _17166.x + (_17168 * 1664525u);
                    uint2 _39983 = uint2(_17172, _17168 + (_17172 * 1664525u));
                    uint2 _17185 = _39983 ^ (_39983 >> uint2(16u));
                    uint _17187 = _17185.y;
                    uint _17191 = _17185.x + (_17187 * 1664525u);
                    uint2 _39984 = uint2(_17191, _17187 + (_17191 * 1664525u));
                    uint2 _17204 = _39984 ^ (_39984 >> uint2(16u));
                    uint2 _17218 = (uint2(_17061 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _17220 = _17218.y;
                    uint _17224 = _17218.x + (_17220 * 1664525u);
                    uint2 _39985 = uint2(_17224, _17220 + (_17224 * 1664525u));
                    uint2 _17237 = _39985 ^ (_39985 >> uint2(16u));
                    uint _17239 = _17237.y;
                    uint _17243 = _17237.x + (_17239 * 1664525u);
                    uint2 _39986 = uint2(_17243, _17239 + (_17243 * 1664525u));
                    uint2 _17256 = _39986 ^ (_39986 >> uint2(16u));
                    uint2 _17270 = (uint2(_17061 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _17272 = _17270.y;
                    uint _17276 = _17270.x + (_17272 * 1664525u);
                    uint2 _39987 = uint2(_17276, _17272 + (_17276 * 1664525u));
                    uint2 _17289 = _39987 ^ (_39987 >> uint2(16u));
                    uint _17291 = _17289.y;
                    uint _17295 = _17289.x + (_17291 * 1664525u);
                    uint2 _39988 = uint2(_17295, _17291 + (_17295 * 1664525u));
                    uint2 _17308 = _39988 ^ (_39988 >> uint2(16u));
                    float _17096 = _17069.x;
                    float2 _12520 = float2(_12420 * 0.17000000178813934326171875, _5130._m0.z * 0.0500000007450580596923828125) + float2(13.0);
                    float2 _17328 = fract(_12520);
                    int2 _17331 = int2(floor(_12520));
                    float2 _17339 = (_17328 * _17328) * (float2(3.0) - (_17328 * 2.0));
                    uint2 _17384 = (uint2(_17331) * uint2(1664525u)) + uint2(1013904223u);
                    uint _17386 = _17384.y;
                    uint _17390 = _17384.x + (_17386 * 1664525u);
                    uint2 _39989 = uint2(_17390, _17386 + (_17390 * 1664525u));
                    uint2 _17403 = _39989 ^ (_39989 >> uint2(16u));
                    uint _17405 = _17403.y;
                    uint _17409 = _17403.x + (_17405 * 1664525u);
                    uint2 _39990 = uint2(_17409, _17405 + (_17409 * 1664525u));
                    uint2 _17422 = _39990 ^ (_39990 >> uint2(16u));
                    uint2 _17436 = (uint2(_17331 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _17438 = _17436.y;
                    uint _17442 = _17436.x + (_17438 * 1664525u);
                    uint2 _39991 = uint2(_17442, _17438 + (_17442 * 1664525u));
                    uint2 _17455 = _39991 ^ (_39991 >> uint2(16u));
                    uint _17457 = _17455.y;
                    uint _17461 = _17455.x + (_17457 * 1664525u);
                    uint2 _39992 = uint2(_17461, _17457 + (_17461 * 1664525u));
                    uint2 _17474 = _39992 ^ (_39992 >> uint2(16u));
                    uint2 _17488 = (uint2(_17331 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _17490 = _17488.y;
                    uint _17494 = _17488.x + (_17490 * 1664525u);
                    uint2 _39993 = uint2(_17494, _17490 + (_17494 * 1664525u));
                    uint2 _17507 = _39993 ^ (_39993 >> uint2(16u));
                    uint _17509 = _17507.y;
                    uint _17513 = _17507.x + (_17509 * 1664525u);
                    uint2 _39994 = uint2(_17513, _17509 + (_17513 * 1664525u));
                    uint2 _17526 = _39994 ^ (_39994 >> uint2(16u));
                    uint2 _17540 = (uint2(_17331 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _17542 = _17540.y;
                    uint _17546 = _17540.x + (_17542 * 1664525u);
                    uint2 _39995 = uint2(_17546, _17542 + (_17546 * 1664525u));
                    uint2 _17559 = _39995 ^ (_39995 >> uint2(16u));
                    uint _17561 = _17559.y;
                    uint _17565 = _17559.x + (_17561 * 1664525u);
                    uint2 _39996 = uint2(_17565, _17561 + (_17565 * 1664525u));
                    uint2 _17578 = _39996 ^ (_39996 >> uint2(16u));
                    float _17366 = _17339.x;
                    float2 _12531 = float2(_12420 * 0.300000011920928955078125, 3.0);
                    float2 _17598 = fract(_12531);
                    int2 _17601 = int2(floor(_12531));
                    float2 _17609 = (_17598 * _17598) * (float2(3.0) - (_17598 * 2.0));
                    uint2 _17654 = (uint2(_17601) * uint2(1664525u)) + uint2(1013904223u);
                    uint _17656 = _17654.y;
                    uint _17660 = _17654.x + (_17656 * 1664525u);
                    uint2 _39997 = uint2(_17660, _17656 + (_17660 * 1664525u));
                    uint2 _17673 = _39997 ^ (_39997 >> uint2(16u));
                    uint _17675 = _17673.y;
                    uint _17679 = _17673.x + (_17675 * 1664525u);
                    uint2 _39998 = uint2(_17679, _17675 + (_17679 * 1664525u));
                    uint2 _17692 = _39998 ^ (_39998 >> uint2(16u));
                    uint2 _17706 = (uint2(_17601 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _17708 = _17706.y;
                    uint _17712 = _17706.x + (_17708 * 1664525u);
                    uint2 _39999 = uint2(_17712, _17708 + (_17712 * 1664525u));
                    uint2 _17725 = _39999 ^ (_39999 >> uint2(16u));
                    uint _17727 = _17725.y;
                    uint _17731 = _17725.x + (_17727 * 1664525u);
                    uint2 _40000 = uint2(_17731, _17727 + (_17731 * 1664525u));
                    uint2 _17744 = _40000 ^ (_40000 >> uint2(16u));
                    uint2 _17758 = (uint2(_17601 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _17760 = _17758.y;
                    uint _17764 = _17758.x + (_17760 * 1664525u);
                    uint2 _40001 = uint2(_17764, _17760 + (_17764 * 1664525u));
                    uint2 _17777 = _40001 ^ (_40001 >> uint2(16u));
                    uint _17779 = _17777.y;
                    uint _17783 = _17777.x + (_17779 * 1664525u);
                    uint2 _40002 = uint2(_17783, _17779 + (_17783 * 1664525u));
                    uint2 _17796 = _40002 ^ (_40002 >> uint2(16u));
                    uint2 _17810 = (uint2(_17601 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _17812 = _17810.y;
                    uint _17816 = _17810.x + (_17812 * 1664525u);
                    uint2 _40003 = uint2(_17816, _17812 + (_17816 * 1664525u));
                    uint2 _17829 = _40003 ^ (_40003 >> uint2(16u));
                    uint _17831 = _17829.y;
                    uint _17835 = _17829.x + (_17831 * 1664525u);
                    uint2 _40004 = uint2(_17835, _17831 + (_17835 * 1664525u));
                    uint2 _17848 = _40004 ^ (_40004 >> uint2(16u));
                    float _17636 = _17609.x;
                    float _12535 = fract(((_5130._m0.z * 0.20000000298023223876953125) + (2.0 * mix(mix(float((_17422.x ^ _17422.y) >> 8u) * 5.9604644775390625e-08, float((_17474.x ^ _17474.y) >> 8u) * 5.9604644775390625e-08, _17366), mix(float((_17526.x ^ _17526.y) >> 8u) * 5.9604644775390625e-08, float((_17578.x ^ _17578.y) >> 8u) * 5.9604644775390625e-08, _17366), _17339.y))) + (0.5 * mix(mix(float((_17692.x ^ _17692.y) >> 8u) * 5.9604644775390625e-08, float((_17744.x ^ _17744.y) >> 8u) * 5.9604644775390625e-08, _17636), mix(float((_17796.x ^ _17796.y) >> 8u) * 5.9604644775390625e-08, float((_17848.x ^ _17848.y) >> 8u) * 5.9604644775390625e-08, _17636), _17609.y)));
                    float2 _12544 = float2(_12420 * 0.3300000131130218505859375, _5130._m0.z * 0.2700000107288360595703125) + float2(29.0);
                    float2 _17868 = fract(_12544);
                    int2 _17871 = int2(floor(_12544));
                    float2 _17879 = (_17868 * _17868) * (float2(3.0) - (_17868 * 2.0));
                    uint2 _17924 = (uint2(_17871) * uint2(1664525u)) + uint2(1013904223u);
                    uint _17926 = _17924.y;
                    uint _17930 = _17924.x + (_17926 * 1664525u);
                    uint2 _40005 = uint2(_17930, _17926 + (_17930 * 1664525u));
                    uint2 _17943 = _40005 ^ (_40005 >> uint2(16u));
                    uint _17945 = _17943.y;
                    uint _17949 = _17943.x + (_17945 * 1664525u);
                    uint2 _40006 = uint2(_17949, _17945 + (_17949 * 1664525u));
                    uint2 _17962 = _40006 ^ (_40006 >> uint2(16u));
                    uint2 _17976 = (uint2(_17871 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _17978 = _17976.y;
                    uint _17982 = _17976.x + (_17978 * 1664525u);
                    uint2 _40007 = uint2(_17982, _17978 + (_17982 * 1664525u));
                    uint2 _17995 = _40007 ^ (_40007 >> uint2(16u));
                    uint _17997 = _17995.y;
                    uint _18001 = _17995.x + (_17997 * 1664525u);
                    uint2 _40008 = uint2(_18001, _17997 + (_18001 * 1664525u));
                    uint2 _18014 = _40008 ^ (_40008 >> uint2(16u));
                    uint2 _18028 = (uint2(_17871 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _18030 = _18028.y;
                    uint _18034 = _18028.x + (_18030 * 1664525u);
                    uint2 _40009 = uint2(_18034, _18030 + (_18034 * 1664525u));
                    uint2 _18047 = _40009 ^ (_40009 >> uint2(16u));
                    uint _18049 = _18047.y;
                    uint _18053 = _18047.x + (_18049 * 1664525u);
                    uint2 _40010 = uint2(_18053, _18049 + (_18053 * 1664525u));
                    uint2 _18066 = _40010 ^ (_40010 >> uint2(16u));
                    uint2 _18080 = (uint2(_17871 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _18082 = _18080.y;
                    uint _18086 = _18080.x + (_18082 * 1664525u);
                    uint2 _40011 = uint2(_18086, _18082 + (_18086 * 1664525u));
                    uint2 _18099 = _40011 ^ (_40011 >> uint2(16u));
                    uint _18101 = _18099.y;
                    uint _18105 = _18099.x + (_18101 * 1664525u);
                    uint2 _40012 = uint2(_18105, _18101 + (_18105 * 1664525u));
                    uint2 _18118 = _40012 ^ (_40012 >> uint2(16u));
                    float _17906 = _17879.x;
                    float2 _12572 = float2((_12420 * 0.800000011920928955078125) + (0.300000011920928955078125 * _5130._m0.z), _5130._m0.z * 0.3499999940395355224609375) + float2(91.0);
                    float2 _18138 = fract(_12572);
                    int2 _18141 = int2(floor(_12572));
                    float2 _18149 = (_18138 * _18138) * (float2(3.0) - (_18138 * 2.0));
                    uint2 _18194 = (uint2(_18141) * uint2(1664525u)) + uint2(1013904223u);
                    uint _18196 = _18194.y;
                    uint _18200 = _18194.x + (_18196 * 1664525u);
                    uint2 _40013 = uint2(_18200, _18196 + (_18200 * 1664525u));
                    uint2 _18213 = _40013 ^ (_40013 >> uint2(16u));
                    uint _18215 = _18213.y;
                    uint _18219 = _18213.x + (_18215 * 1664525u);
                    uint2 _40014 = uint2(_18219, _18215 + (_18219 * 1664525u));
                    uint2 _18232 = _40014 ^ (_40014 >> uint2(16u));
                    uint2 _18246 = (uint2(_18141 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _18248 = _18246.y;
                    uint _18252 = _18246.x + (_18248 * 1664525u);
                    uint2 _40015 = uint2(_18252, _18248 + (_18252 * 1664525u));
                    uint2 _18265 = _40015 ^ (_40015 >> uint2(16u));
                    uint _18267 = _18265.y;
                    uint _18271 = _18265.x + (_18267 * 1664525u);
                    uint2 _40016 = uint2(_18271, _18267 + (_18271 * 1664525u));
                    uint2 _18284 = _40016 ^ (_40016 >> uint2(16u));
                    uint2 _18298 = (uint2(_18141 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _18300 = _18298.y;
                    uint _18304 = _18298.x + (_18300 * 1664525u);
                    uint2 _40017 = uint2(_18304, _18300 + (_18304 * 1664525u));
                    uint2 _18317 = _40017 ^ (_40017 >> uint2(16u));
                    uint _18319 = _18317.y;
                    uint _18323 = _18317.x + (_18319 * 1664525u);
                    uint2 _40018 = uint2(_18323, _18319 + (_18323 * 1664525u));
                    uint2 _18336 = _40018 ^ (_40018 >> uint2(16u));
                    uint2 _18350 = (uint2(_18141 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _18352 = _18350.y;
                    uint _18356 = _18350.x + (_18352 * 1664525u);
                    uint2 _40019 = uint2(_18356, _18352 + (_18356 * 1664525u));
                    uint2 _18369 = _40019 ^ (_40019 >> uint2(16u));
                    uint _18371 = _18369.y;
                    uint _18375 = _18369.x + (_18371 * 1664525u);
                    uint2 _40020 = uint2(_18375, _18371 + (_18375 * 1664525u));
                    uint2 _18388 = _40020 ^ (_40020 >> uint2(16u));
                    float _18176 = _18149.x;
                    float2 _12586 = float2(_12420 * 2.099999904632568359375, _5130._m0.z * 1.2999999523162841796875) + float2(47.0);
                    float2 _18408 = fract(_12586);
                    int2 _18411 = int2(floor(_12586));
                    float2 _18419 = (_18408 * _18408) * (float2(3.0) - (_18408 * 2.0));
                    uint2 _18464 = (uint2(_18411) * uint2(1664525u)) + uint2(1013904223u);
                    uint _18466 = _18464.y;
                    uint _18470 = _18464.x + (_18466 * 1664525u);
                    uint2 _40021 = uint2(_18470, _18466 + (_18470 * 1664525u));
                    uint2 _18483 = _40021 ^ (_40021 >> uint2(16u));
                    uint _18485 = _18483.y;
                    uint _18489 = _18483.x + (_18485 * 1664525u);
                    uint2 _40022 = uint2(_18489, _18485 + (_18489 * 1664525u));
                    uint2 _18502 = _40022 ^ (_40022 >> uint2(16u));
                    uint2 _18516 = (uint2(_18411 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _18518 = _18516.y;
                    uint _18522 = _18516.x + (_18518 * 1664525u);
                    uint2 _40023 = uint2(_18522, _18518 + (_18522 * 1664525u));
                    uint2 _18535 = _40023 ^ (_40023 >> uint2(16u));
                    uint _18537 = _18535.y;
                    uint _18541 = _18535.x + (_18537 * 1664525u);
                    uint2 _40024 = uint2(_18541, _18537 + (_18541 * 1664525u));
                    uint2 _18554 = _40024 ^ (_40024 >> uint2(16u));
                    uint2 _18568 = (uint2(_18411 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _18570 = _18568.y;
                    uint _18574 = _18568.x + (_18570 * 1664525u);
                    uint2 _40025 = uint2(_18574, _18570 + (_18574 * 1664525u));
                    uint2 _18587 = _40025 ^ (_40025 >> uint2(16u));
                    uint _18589 = _18587.y;
                    uint _18593 = _18587.x + (_18589 * 1664525u);
                    uint2 _40026 = uint2(_18593, _18589 + (_18593 * 1664525u));
                    uint2 _18606 = _40026 ^ (_40026 >> uint2(16u));
                    uint2 _18620 = (uint2(_18411 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _18622 = _18620.y;
                    uint _18626 = _18620.x + (_18622 * 1664525u);
                    uint2 _40027 = uint2(_18626, _18622 + (_18626 * 1664525u));
                    uint2 _18639 = _40027 ^ (_40027 >> uint2(16u));
                    uint _18641 = _18639.y;
                    uint _18645 = _18639.x + (_18641 * 1664525u);
                    uint2 _40028 = uint2(_18645, _18641 + (_18645 * 1664525u));
                    uint2 _18658 = _40028 ^ (_40028 >> uint2(16u));
                    float _18446 = _18419.x;
                    float3 _12596 = ((float3(0.62000000476837158203125, 0.569999992847442626953125, 0.5) * (0.300000011920928955078125 + (1.5 * dot(mix(mix(_1207.sample(_1207Smplr, float2(_16401.x, (_16401.y + 1.0) / _16377), gradient2d(_16364 * _16415, _16366 * _16415)).xyz, _1207.sample(_1207Smplr, float2(_16471.x, (_16471.y + 1.0) / _16447), gradient2d(_16434 * _16485, _16436 * _16485)).xyz, _12443), _1207.sample(_1207Smplr, float2(_16541.x, (_16541.y + 1.0) / _16517), gradient2d(_16504 * _16555, _16506 * _16555)).xyz, _12449), float3(0.333000004291534423828125))))) * (0.64999997615814208984375 + (0.699999988079071044921875 * dot(mix(mix(_1207.sample(_1207Smplr, float2(_16611.x, (_16611.y + 1.0) / _16587), gradient2d(_16574 * _16625, _16576 * _16625)).xyz, _1207.sample(_1207Smplr, float2(_16681.x, (_16681.y + 1.0) / _16657), gradient2d(_16644 * _16695, _16646 * _16695)).xyz, _12443), _1207.sample(_1207Smplr, float2(_16751.x, (_16751.y + 1.0) / _16727), gradient2d(_16714 * _16765, _16716 * _16765)).xyz, _12449), float3(0.333000004291534423828125))))) * (1.0 - (0.5 * ((((smoothstep(0.0, 0.0500000007450580596923828125, _12535) * (1.0 - smoothstep(0.0500000007450580596923828125, 0.119999997317790985107421875, _12535))) * 0.550000011920928955078125) + (smoothstep(0.89999997615814208984375, 1.0, _12535) * 0.4000000059604644775390625)) * smoothstep(0.4000000059604644775390625, 0.62000000476837158203125, mix(mix(float((_17962.x ^ _17962.y) >> 8u) * 5.9604644775390625e-08, float((_18014.x ^ _18014.y) >> 8u) * 5.9604644775390625e-08, _17906), mix(float((_18066.x ^ _18066.y) >> 8u) * 5.9604644775390625e-08, float((_18118.x ^ _18118.y) >> 8u) * 5.9604644775390625e-08, _17906), _17879.y)))));
                    float _12601 = 0.550000011920928955078125 * fast::max(1.0 - smoothstep(0.0, 0.01200000010430812835693359375, abs(mix(mix(float((_18232.x ^ _18232.y) >> 8u) * 5.9604644775390625e-08, float((_18284.x ^ _18284.y) >> 8u) * 5.9604644775390625e-08, _18176), mix(float((_18336.x ^ _18336.y) >> 8u) * 5.9604644775390625e-08, float((_18388.x ^ _18388.y) >> 8u) * 5.9604644775390625e-08, _18176), _18149.y) - 0.5)), 0.60000002384185791015625 * (1.0 - smoothstep(0.0, 0.017999999225139617919921875, abs(mix(mix(float((_18502.x ^ _18502.y) >> 8u) * 5.9604644775390625e-08, float((_18554.x ^ _18554.y) >> 8u) * 5.9604644775390625e-08, _18446), mix(float((_18606.x ^ _18606.y) >> 8u) * 5.9604644775390625e-08, float((_18658.x ^ _18658.y) >> 8u) * 5.9604644775390625e-08, _18446), _18419.y) - 0.5))));
                    float _12606 = 0.4000000059604644775390625 * ((0.60000002384185791015625 * mix(mix(float((_16882.x ^ _16882.y) >> 8u) * 5.9604644775390625e-08, float((_16934.x ^ _16934.y) >> 8u) * 5.9604644775390625e-08, _16826), mix(float((_16986.x ^ _16986.y) >> 8u) * 5.9604644775390625e-08, float((_17038.x ^ _17038.y) >> 8u) * 5.9604644775390625e-08, _16826), _16799.y)) + (0.4000000059604644775390625 * mix(mix(float((_17152.x ^ _17152.y) >> 8u) * 5.9604644775390625e-08, float((_17204.x ^ _17204.y) >> 8u) * 5.9604644775390625e-08, _17096), mix(float((_17256.x ^ _17256.y) >> 8u) * 5.9604644775390625e-08, float((_17308.x ^ _17308.y) >> 8u) * 5.9604644775390625e-08, _17096), _17069.y)));
                    float4 _11708 = float4(mix(mix(_38495, _13983 * float3(0.300000011920928955078125, 0.2700000107288360595703125, 0.189999997615814208984375), float3(_12359)), ((_12596 * (1.0 - _12601)) * (0.800000011920928955078125 + _12606)) / fast::max(_1083._m0.xyz, float3(0.0500000007450580596923828125)), float3(_12400)), fast::max(fast::max(_38496, _12359 * 0.4000000059604644775390625), smoothstep(0.0500000007450580596923828125, 0.5, _12400))) * select(_5130._m8, _1083._m0, bool4((_1083._m30 & 8) != 0));
                    float4 _38514;
                    if (_11679)
                    {
                        float4 _35067 = _11708;
                        _35067.w = _11708.w * (1.0 - smoothstep(_1083._m23, _1083._m24, _5387));
                        _38514 = _35067;
                    }
                    else
                    {
                        _38514 = _11708;
                    }
                    if ((isunordered(_38514.w, 0.0040000001899898052215576171875) || _38514.w < 0.0040000001899898052215576171875))
                    {
                        break;
                    }
                    float3 _11756 = mix(powr(fast::max((powr(fast::max(_38514.xyz, float3(0.0)), float3(2.2000000476837158203125)) * mix(float3(1.0), _5448, float3(_1083._m18))) + (_38410 * _1083._m18), float3(0.0)), float3(0.4545454680919647216796875)), _382._m6.xyz, _5501);
                    float3 _38607;
                    if (_5515)
                    {
                        float3 _18691 = fast::normalize(_5130._m0 + _11173);
                        float4 _18725 = _954.sample(_954Smplr, float3(-_18691.x, _18691.yz));
                        float _18748 = fast::max(dot(_18691, _382._m31.xyz), 0.0);
                        float _18752 = 1.0 - abs(_18691.z);
                        float _38606;
                        do
                        {
                            if (_382._m7.z <= 0.0)
                            {
                                _38606 = 0.0;
                                break;
                            }
                            float3 _18807 = fast::normalize(_18691);
                            float _18809 = _18807.z;
                            float _38605;
                            if (_18809 > 0.0)
                            {
                                _38605 = fast::clamp((fast::max(_382._m35 - _11126, 0.0) + (_382._m37 * exp((-fast::max(fast::max(_11126, _382._m35) - _382._m35, 0.0)) / _382._m37))) / (_18809 * _382._m7.y), 0.0, 1.0);
                            }
                            else
                            {
                                _38605 = 1.0;
                            }
                            _38606 = (_11099 * (1.0 - smoothstep(0.0, _382._m7.z, _18809))) * mix(_38605, 1.0, _382._m36);
                            break;
                        } while(false);
                        _38607 = mix(_11756, mix((_18725.xyz * _382._m30.xyz) + (_382._m33.xyz * ((((((_18748 * _18748) * _18748) * _18748) * _18752) * _18752) + (0.5 * powr(_18748, 64.0)))), _382._m6.xyz, float3(fast::max(_38606, _382._m6.w * _382._m30.w))), float3(_38474));
                    }
                    else
                    {
                        _38607 = _11756;
                    }
                    float4 _11768 = out.m_5162;
                    float3 _11774 = mix(_11768.xyz, _38607, float3(_38514.w));
                    out.m_5162.x = _11774.x;
                    out.m_5162.y = _11774.y;
                    out.m_5162.z = _11774.z;
                    break;
                } while(false);
            }
        }
        else
        {
            bool _5549 = (_1083._m13 & 6291456) != 0;
            bool _5555;
            if (_5549)
            {
                _5555 = _4312._m2 >= 0;
            }
            else
            {
                _5555 = _5549;
            }
            bool _5563;
            if (_5555)
            {
                _5563 = _4312._m3 != 0;
            }
            else
            {
                _5563 = _5555;
            }
            float2 _37029;
            if (_5555)
            {
                _37029 = gl_FragCoord.xy / float2(_382._m0.zw);
            }
            else
            {
                _37029 = _37026;
            }
            float2 _37036;
            if (_5563)
            {
                float2 _35079 = _37029;
                _35079.x = 1.0 - _37029.x;
                _37036 = _35079;
            }
            else
            {
                _37036 = _37029;
            }
            bool _5595;
            if (_5555)
            {
                _5595 = (_1083._m13 & 16384) == 16384;
            }
            else
            {
                _5595 = _5555;
            }
            float2 _37037;
            if (_5595)
            {
                float3 _5601 = fast::normalize(_5130._m3);
                float3 _18894 = float3(_37026, 1.0);
                float4 _18895 = _1059.sample(_1059Smplr, _18894.xy, uint(rint(_18894.z)));
                float2 _5633 = (fast::normalize(float3x3(_5130._m4, _5130._m5, _5601) * (((_18895.xyz * 2.0) - float3(1.0)) * float3(_1083._m9, _1083._m9, 1.0))) - _5601).xy * _1083._m22;
                float _5636 = -_5633.y;
                float2 _35082 = _5633;
                _35082.y = _5636;
                float2 _37033;
                if (_5563)
                {
                    _37033 = float2(-_5633.x, _5636);
                }
                else
                {
                    _37033 = _35082;
                }
                _37037 = _37036 + _37033;
            }
            else
            {
                _37037 = _37036;
            }
            float4 _37058;
            if (_5555)
            {
                float3 _5658 = float3(_37037, float(_4312._m2));
                _37058 = float4(_5364.sample(_5364Smplr, _5658.xy, uint(rint(_5658.z))).xyz, 1.0);
            }
            else
            {
                float4 _37059;
                if ((_1083._m13 & 33554432) == 33554432)
                {
                    float3 _18965 = transpose(float3x3(_382._m2[0].xyz, _382._m2[1].xyz, _382._m2[2].xyz)) * _382._m2[3].xyz;
                    float3 _18966 = -_18965;
                    float3 _18921 = fast::normalize(_5130._m0 + _18965);
                    float3 _18926 = faceforward(fast::normalize(_5130._m1), _18921, _5130._m1);
                    float _18931 = fast::clamp(1.0 + dot(_18926, _18921), 0.0, 1.0);
                    float3 _18934 = reflect(_18921, _18926);
                    float4 _18982 = _954.sample(_954Smplr, float3(-_18934.x, _18934.yz));
                    float _19005 = fast::max(dot(_18934, _382._m31.xyz), 0.0);
                    float _19009 = 1.0 - abs(_18934.z);
                    float _37057;
                    do
                    {
                        if (_382._m7.z <= 0.0)
                        {
                            _37057 = 0.0;
                            break;
                        }
                        float3 _19064 = fast::normalize(_18934);
                        float _19066 = _19064.z;
                        float _37056;
                        if (_19066 > 0.0)
                        {
                            float _19070 = _18966.z;
                            _37056 = fast::clamp((fast::max(_382._m35 - _19070, 0.0) + (_382._m37 * exp((-fast::max(fast::max(_19070, _382._m35) - _382._m35, 0.0)) / _382._m37))) / (_19066 * _382._m7.y), 0.0, 1.0);
                        }
                        else
                        {
                            _37056 = 1.0;
                        }
                        _37057 = ((_382._m6.w * _382._m34) * (1.0 - smoothstep(0.0, _382._m7.z, _19066))) * mix(_37056, 1.0, _382._m36);
                        break;
                    } while(false);
                    float3 _18993 = mix((_18982.xyz * _382._m30.xyz) + (_382._m33.xyz * ((((((_19005 * _19005) * _19005) * _19005) * _19009) * _19009) + (0.5 * powr(_19005, 64.0)))), _382._m6.xyz, float3(fast::max(_37057, _382._m6.w * _382._m30.w)));
                    _37059 = float4(_18993, mix(0.07999999821186065673828125, 1.0, (((_18931 * _18931) * _18931) * _18931) * _18931));
                }
                else
                {
                    float4 _37060;
                    if ((_1083._m13 & 67108864) == 67108864)
                    {
                        bool _5692 = (_1083._m13 & 16777216) == 16777216;
                        bool _5700;
                        if (_5692)
                        {
                            _5700 = _5387 >= _1083._m24;
                        }
                        else
                        {
                            _5700 = _5692;
                        }
                        if (_5700)
                        {
                            out.m_5162 = float4(0.0);
                            break;
                        }
                        float2 _19284 = float2(_5130._m0.x - _1083._m27, _1083._m28 - _5130._m0.y) * _1083._m29;
                        float2 _19288 = fast::clamp(_19284, float2(0.0), float2(1.0));
                        float2 _19296 = (_19288 * float2(int2(_1211.get_width(), _1211.get_height()))) - float2(0.5);
                        int2 _19299 = int2(floor(_19296));
                        float2 _19301 = fract(_19296);
                        float4 _20007 = _1211.read(uint2(clamp(_19299, int2(0), int2(_1211.get_width(), _1211.get_height()) - int2(1))), 0);
                        float _20010 = _20007.z * 255.0;
                        bool _20011 = _20010 > 254.5;
                        bool _20018;
                        if (_20011)
                        {
                            _20018 = (_20007.x * 255.0) < 254.5;
                        }
                        else
                        {
                            _20018 = _20011;
                        }
                        float _37046;
                        if (_20018)
                        {
                            _37046 = _20007.x * 255.0;
                        }
                        else
                        {
                            _37046 = _20010;
                        }
                        float4 _37047;
                        if (_20018)
                        {
                            _37047 = float4(0.0, 0.0, 0.0, _20007.w);
                        }
                        else
                        {
                            _37047 = _20007;
                        }
                        float4 _20058 = _1211.read(uint2(clamp(_19299 + int2(1, 0), int2(0), int2(_1211.get_width(), _1211.get_height()) - int2(1))), 0);
                        float _20061 = _20058.z * 255.0;
                        bool _20062 = _20061 > 254.5;
                        bool _20069;
                        if (_20062)
                        {
                            _20069 = (_20058.x * 255.0) < 254.5;
                        }
                        else
                        {
                            _20069 = _20062;
                        }
                        float _37048;
                        if (_20069)
                        {
                            _37048 = _20058.x * 255.0;
                        }
                        else
                        {
                            _37048 = _20061;
                        }
                        float4 _37049;
                        if (_20069)
                        {
                            _37049 = float4(0.0, 0.0, 0.0, _20058.w);
                        }
                        else
                        {
                            _37049 = _20058;
                        }
                        float4 _20109 = _1211.read(uint2(clamp(_19299 + int2(0, 1), int2(0), int2(_1211.get_width(), _1211.get_height()) - int2(1))), 0);
                        float _20112 = _20109.z * 255.0;
                        bool _20113 = _20112 > 254.5;
                        bool _20120;
                        if (_20113)
                        {
                            _20120 = (_20109.x * 255.0) < 254.5;
                        }
                        else
                        {
                            _20120 = _20113;
                        }
                        float _37050;
                        if (_20120)
                        {
                            _37050 = _20109.x * 255.0;
                        }
                        else
                        {
                            _37050 = _20112;
                        }
                        float4 _37051;
                        if (_20120)
                        {
                            _37051 = float4(0.0, 0.0, 0.0, _20109.w);
                        }
                        else
                        {
                            _37051 = _20109;
                        }
                        float4 _20160 = _1211.read(uint2(clamp(_19299 + int2(1), int2(0), int2(_1211.get_width(), _1211.get_height()) - int2(1))), 0);
                        float _20163 = _20160.z * 255.0;
                        bool _20164 = _20163 > 254.5;
                        bool _20171;
                        if (_20164)
                        {
                            _20171 = (_20160.x * 255.0) < 254.5;
                        }
                        else
                        {
                            _20171 = _20164;
                        }
                        float _37052;
                        if (_20171)
                        {
                            _37052 = _20160.x * 255.0;
                        }
                        else
                        {
                            _37052 = _20163;
                        }
                        float4 _37053;
                        if (_20171)
                        {
                            _37053 = float4(0.0, 0.0, 0.0, _20160.w);
                        }
                        else
                        {
                            _37053 = _20160;
                        }
                        float _19324 = _19301.x;
                        float4 _19325 = float4(_19324);
                        float _19334 = _19301.y;
                        float4 _19336 = mix(mix(_37047, _37049, _19325), mix(_37051, _37053, _19325), float4(_19334));
                        float _19362 = mix(mix(float(_20018), float(_20069), _19324), mix(float(_20120), float(_20171), _19324), _19334);
                        float2 _19364 = _5130._m0.xy * 1.7000000476837158203125;
                        float2 _20209 = fract(_19364);
                        int2 _20212 = int2(floor(_19364));
                        float2 _20220 = (_20209 * _20209) * (float2(3.0) - (_20209 * 2.0));
                        uint2 _20265 = (uint2(_20212) * uint2(1664525u)) + uint2(1013904223u);
                        uint _20267 = _20265.y;
                        uint _20271 = _20265.x + (_20267 * 1664525u);
                        uint2 _39653 = uint2(_20271, _20267 + (_20271 * 1664525u));
                        uint2 _20284 = _39653 ^ (_39653 >> uint2(16u));
                        uint _20286 = _20284.y;
                        uint _20290 = _20284.x + (_20286 * 1664525u);
                        uint2 _39654 = uint2(_20290, _20286 + (_20290 * 1664525u));
                        uint2 _20303 = _39654 ^ (_39654 >> uint2(16u));
                        uint2 _20317 = (uint2(_20212 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _20319 = _20317.y;
                        uint _20323 = _20317.x + (_20319 * 1664525u);
                        uint2 _39655 = uint2(_20323, _20319 + (_20323 * 1664525u));
                        uint2 _20336 = _39655 ^ (_39655 >> uint2(16u));
                        uint _20338 = _20336.y;
                        uint _20342 = _20336.x + (_20338 * 1664525u);
                        uint2 _39656 = uint2(_20342, _20338 + (_20342 * 1664525u));
                        uint2 _20355 = _39656 ^ (_39656 >> uint2(16u));
                        uint2 _20369 = (uint2(_20212 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _20371 = _20369.y;
                        uint _20375 = _20369.x + (_20371 * 1664525u);
                        uint2 _39657 = uint2(_20375, _20371 + (_20375 * 1664525u));
                        uint2 _20388 = _39657 ^ (_39657 >> uint2(16u));
                        uint _20390 = _20388.y;
                        uint _20394 = _20388.x + (_20390 * 1664525u);
                        uint2 _39658 = uint2(_20394, _20390 + (_20394 * 1664525u));
                        uint2 _20407 = _39658 ^ (_39658 >> uint2(16u));
                        uint2 _20421 = (uint2(_20212 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _20423 = _20421.y;
                        uint _20427 = _20421.x + (_20423 * 1664525u);
                        uint2 _39659 = uint2(_20427, _20423 + (_20427 * 1664525u));
                        uint2 _20440 = _39659 ^ (_39659 >> uint2(16u));
                        uint _20442 = _20440.y;
                        uint _20446 = _20440.x + (_20442 * 1664525u);
                        uint2 _39660 = uint2(_20446, _20442 + (_20446 * 1664525u));
                        uint2 _20459 = _39660 ^ (_39660 >> uint2(16u));
                        float _20247 = _20220.x;
                        float2 _19371 = (_5130._m0.xy * 0.449999988079071044921875) + float2(17.0);
                        float2 _20479 = fract(_19371);
                        int2 _20482 = int2(floor(_19371));
                        float2 _20490 = (_20479 * _20479) * (float2(3.0) - (_20479 * 2.0));
                        uint2 _20535 = (uint2(_20482) * uint2(1664525u)) + uint2(1013904223u);
                        uint _20537 = _20535.y;
                        uint _20541 = _20535.x + (_20537 * 1664525u);
                        uint2 _39661 = uint2(_20541, _20537 + (_20541 * 1664525u));
                        uint2 _20554 = _39661 ^ (_39661 >> uint2(16u));
                        uint _20556 = _20554.y;
                        uint _20560 = _20554.x + (_20556 * 1664525u);
                        uint2 _39662 = uint2(_20560, _20556 + (_20560 * 1664525u));
                        uint2 _20573 = _39662 ^ (_39662 >> uint2(16u));
                        uint2 _20587 = (uint2(_20482 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _20589 = _20587.y;
                        uint _20593 = _20587.x + (_20589 * 1664525u);
                        uint2 _39663 = uint2(_20593, _20589 + (_20593 * 1664525u));
                        uint2 _20606 = _39663 ^ (_39663 >> uint2(16u));
                        uint _20608 = _20606.y;
                        uint _20612 = _20606.x + (_20608 * 1664525u);
                        uint2 _39664 = uint2(_20612, _20608 + (_20612 * 1664525u));
                        uint2 _20625 = _39664 ^ (_39664 >> uint2(16u));
                        uint2 _20639 = (uint2(_20482 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _20641 = _20639.y;
                        uint _20645 = _20639.x + (_20641 * 1664525u);
                        uint2 _39665 = uint2(_20645, _20641 + (_20645 * 1664525u));
                        uint2 _20658 = _39665 ^ (_39665 >> uint2(16u));
                        uint _20660 = _20658.y;
                        uint _20664 = _20658.x + (_20660 * 1664525u);
                        uint2 _39666 = uint2(_20664, _20660 + (_20664 * 1664525u));
                        uint2 _20677 = _39666 ^ (_39666 >> uint2(16u));
                        uint2 _20691 = (uint2(_20482 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _20693 = _20691.y;
                        uint _20697 = _20691.x + (_20693 * 1664525u);
                        uint2 _39667 = uint2(_20697, _20693 + (_20697 * 1664525u));
                        uint2 _20710 = _39667 ^ (_39667 >> uint2(16u));
                        uint _20712 = _20710.y;
                        uint _20716 = _20710.x + (_20712 * 1664525u);
                        uint2 _39668 = uint2(_20716, _20712 + (_20716 * 1664525u));
                        uint2 _20729 = _39668 ^ (_39668 >> uint2(16u));
                        float _20517 = _20490.x;
                        float _19375 = ((mix(mix(float((_20303.x ^ _20303.y) >> 8u) * 5.9604644775390625e-08, float((_20355.x ^ _20355.y) >> 8u) * 5.9604644775390625e-08, _20247), mix(float((_20407.x ^ _20407.y) >> 8u) * 5.9604644775390625e-08, float((_20459.x ^ _20459.y) >> 8u) * 5.9604644775390625e-08, _20247), _20220.y) - 0.5) * 0.5) + ((mix(mix(float((_20573.x ^ _20573.y) >> 8u) * 5.9604644775390625e-08, float((_20625.x ^ _20625.y) >> 8u) * 5.9604644775390625e-08, _20517), mix(float((_20677.x ^ _20677.y) >> 8u) * 5.9604644775390625e-08, float((_20729.x ^ _20729.y) >> 8u) * 5.9604644775390625e-08, _20517), _20490.y) - 0.5) * 0.89999997615814208984375);
                        float _19380 = ((_19336.z * 255.0) - 128.0) * 0.25;
                        float _19383 = _19380 + _19375;
                        float _19385 = fwidth(_19383);
                        float _19386 = fast::max(_19385, 0.0199999995529651641845703125);
                        float _19390 = _19336.x * 15.9375;
                        float _19395 = smoothstep(-_19386, _19386, _19383);
                        float2 _19399 = (_5130._m0.xy * 3.099999904632568359375) + float2(5.0);
                        float2 _20749 = fract(_19399);
                        int2 _20752 = int2(floor(_19399));
                        float2 _20760 = (_20749 * _20749) * (float2(3.0) - (_20749 * 2.0));
                        uint2 _20805 = (uint2(_20752) * uint2(1664525u)) + uint2(1013904223u);
                        uint _20807 = _20805.y;
                        uint _20811 = _20805.x + (_20807 * 1664525u);
                        uint2 _39671 = uint2(_20811, _20807 + (_20811 * 1664525u));
                        uint2 _20824 = _39671 ^ (_39671 >> uint2(16u));
                        uint _20826 = _20824.y;
                        uint _20830 = _20824.x + (_20826 * 1664525u);
                        uint2 _39672 = uint2(_20830, _20826 + (_20830 * 1664525u));
                        uint2 _20843 = _39672 ^ (_39672 >> uint2(16u));
                        uint2 _20857 = (uint2(_20752 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _20859 = _20857.y;
                        uint _20863 = _20857.x + (_20859 * 1664525u);
                        uint2 _39673 = uint2(_20863, _20859 + (_20863 * 1664525u));
                        uint2 _20876 = _39673 ^ (_39673 >> uint2(16u));
                        uint _20878 = _20876.y;
                        uint _20882 = _20876.x + (_20878 * 1664525u);
                        uint2 _39674 = uint2(_20882, _20878 + (_20882 * 1664525u));
                        uint2 _20895 = _39674 ^ (_39674 >> uint2(16u));
                        uint2 _20909 = (uint2(_20752 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _20911 = _20909.y;
                        uint _20915 = _20909.x + (_20911 * 1664525u);
                        uint2 _39675 = uint2(_20915, _20911 + (_20915 * 1664525u));
                        uint2 _20928 = _39675 ^ (_39675 >> uint2(16u));
                        uint _20930 = _20928.y;
                        uint _20934 = _20928.x + (_20930 * 1664525u);
                        uint2 _39676 = uint2(_20934, _20930 + (_20934 * 1664525u));
                        uint2 _20947 = _39676 ^ (_39676 >> uint2(16u));
                        uint2 _20961 = (uint2(_20752 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _20963 = _20961.y;
                        uint _20967 = _20961.x + (_20963 * 1664525u);
                        uint2 _39677 = uint2(_20967, _20963 + (_20967 * 1664525u));
                        uint2 _20980 = _39677 ^ (_39677 >> uint2(16u));
                        uint _20982 = _20980.y;
                        uint _20986 = _20980.x + (_20982 * 1664525u);
                        uint2 _39678 = uint2(_20986, _20982 + (_20986 * 1664525u));
                        uint2 _20999 = _39678 ^ (_39678 >> uint2(16u));
                        float _20787 = _20760.x;
                        float _20796 = mix(mix(float((_20843.x ^ _20843.y) >> 8u) * 5.9604644775390625e-08, float((_20895.x ^ _20895.y) >> 8u) * 5.9604644775390625e-08, _20787), mix(float((_20947.x ^ _20947.y) >> 8u) * 5.9604644775390625e-08, float((_20999.x ^ _20999.y) >> 8u) * 5.9604644775390625e-08, _20787), _20760.y);
                        float2 _19415 = (_5130._m0.xy * 0.89999997615814208984375) + float2(9.0);
                        float2 _21019 = fract(_19415);
                        int2 _21022 = int2(floor(_19415));
                        float2 _21030 = (_21019 * _21019) * (float2(3.0) - (_21019 * 2.0));
                        uint2 _21075 = (uint2(_21022) * uint2(1664525u)) + uint2(1013904223u);
                        uint _21077 = _21075.y;
                        uint _21081 = _21075.x + (_21077 * 1664525u);
                        uint2 _39679 = uint2(_21081, _21077 + (_21081 * 1664525u));
                        uint2 _21094 = _39679 ^ (_39679 >> uint2(16u));
                        uint _21096 = _21094.y;
                        uint _21100 = _21094.x + (_21096 * 1664525u);
                        uint2 _39680 = uint2(_21100, _21096 + (_21100 * 1664525u));
                        uint2 _21113 = _39680 ^ (_39680 >> uint2(16u));
                        uint2 _21127 = (uint2(_21022 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _21129 = _21127.y;
                        uint _21133 = _21127.x + (_21129 * 1664525u);
                        uint2 _39681 = uint2(_21133, _21129 + (_21133 * 1664525u));
                        uint2 _21146 = _39681 ^ (_39681 >> uint2(16u));
                        uint _21148 = _21146.y;
                        uint _21152 = _21146.x + (_21148 * 1664525u);
                        uint2 _39682 = uint2(_21152, _21148 + (_21152 * 1664525u));
                        uint2 _21165 = _39682 ^ (_39682 >> uint2(16u));
                        uint2 _21179 = (uint2(_21022 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _21181 = _21179.y;
                        uint _21185 = _21179.x + (_21181 * 1664525u);
                        uint2 _39683 = uint2(_21185, _21181 + (_21185 * 1664525u));
                        uint2 _21198 = _39683 ^ (_39683 >> uint2(16u));
                        uint _21200 = _21198.y;
                        uint _21204 = _21198.x + (_21200 * 1664525u);
                        uint2 _39684 = uint2(_21204, _21200 + (_21204 * 1664525u));
                        uint2 _21217 = _39684 ^ (_39684 >> uint2(16u));
                        uint2 _21231 = (uint2(_21022 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _21233 = _21231.y;
                        uint _21237 = _21231.x + (_21233 * 1664525u);
                        uint2 _39685 = uint2(_21237, _21233 + (_21237 * 1664525u));
                        uint2 _21250 = _39685 ^ (_39685 >> uint2(16u));
                        uint _21252 = _21250.y;
                        uint _21256 = _21250.x + (_21252 * 1664525u);
                        uint2 _39686 = uint2(_21256, _21252 + (_21256 * 1664525u));
                        uint2 _21269 = _39686 ^ (_39686 >> uint2(16u));
                        float _21057 = _21030.x;
                        float _19419 = (smoothstep((-2.400000095367431640625) + (1.60000002384185791015625 * _20796), (-0.20000000298023223876953125) + (0.60000002384185791015625 * _20796), _19383) * (1.0 - _19395)) * (0.300000011920928955078125 + (0.699999988079071044921875 * mix(mix(float((_21113.x ^ _21113.y) >> 8u) * 5.9604644775390625e-08, float((_21165.x ^ _21165.y) >> 8u) * 5.9604644775390625e-08, _21057), mix(float((_21217.x ^ _21217.y) >> 8u) * 5.9604644775390625e-08, float((_21269.x ^ _21269.y) >> 8u) * 5.9604644775390625e-08, _21057), _21030.y)));
                        float2 _19421 = _5130._m0.xy * 0.23299999535083770751953125;
                        float2 _21285 = dfdx(_19421);
                        float2 _21287 = dfdy(_19421);
                        float2 _21291 = float2(int2(_1207.get_width(), _1207.get_height()));
                        float _21295 = _21291.x;
                        float _21298 = floor((_21291.y / _21295) + 0.5);
                        float _21314 = (0.5 * exp2(log2(fast::max(fast::max(length(_21285), length(_21287)) * _21295, 1.0)))) / _21295;
                        float2 _21322 = fast::clamp(fract(_19421), float2(_21314), float2(1.0 - _21314));
                        float2 _21336 = float2(1.0, 1.0 / _21298);
                        float3 _21344 = _1207.sample(_1207Smplr, float2(_21322.x, _21322.y / _21298), gradient2d(_21285 * _21336, _21287 * _21336)).xyz;
                        float2 _19428 = float2(_5130._m0.y, -_5130._m0.x);
                        float2 _19431 = (_19428 * 0.06170000135898590087890625) + float2(0.310000002384185791015625);
                        float2 _21355 = dfdx(_19431);
                        float2 _21357 = dfdy(_19431);
                        float2 _21361 = float2(int2(_1207.get_width(), _1207.get_height()));
                        float _21365 = _21361.x;
                        float _21368 = floor((_21361.y / _21365) + 0.5);
                        float _21384 = (0.5 * exp2(log2(fast::max(fast::max(length(_21355), length(_21357)) * _21365, 1.0)))) / _21365;
                        float2 _21392 = fast::clamp(fract(_19431), float2(_21384), float2(1.0 - _21384));
                        float2 _21406 = float2(1.0, 1.0 / _21368);
                        float2 _19445 = float2(1.0) / float2(int2(_1211.get_width(), _1211.get_height()));
                        float2 _19450 = float2(_19445.x, 0.0);
                        float2 _19467 = float2(0.0, _19445.y);
                        float _19485 = floor((_19336.y * 255.0) + 0.5) * 0.012271846644580364227294921875;
                        float2 _19506 = (_5130._m0.xy * 0.10999999940395355224609375) + float2(3.0);
                        float2 _21429 = fract(_19506);
                        int2 _21432 = int2(floor(_19506));
                        float2 _21440 = (_21429 * _21429) * (float2(3.0) - (_21429 * 2.0));
                        uint2 _21485 = (uint2(_21432) * uint2(1664525u)) + uint2(1013904223u);
                        uint _21487 = _21485.y;
                        uint _21491 = _21485.x + (_21487 * 1664525u);
                        uint2 _39687 = uint2(_21491, _21487 + (_21491 * 1664525u));
                        uint2 _21504 = _39687 ^ (_39687 >> uint2(16u));
                        uint _21506 = _21504.y;
                        uint _21510 = _21504.x + (_21506 * 1664525u);
                        uint2 _39688 = uint2(_21510, _21506 + (_21510 * 1664525u));
                        uint2 _21523 = _39688 ^ (_39688 >> uint2(16u));
                        uint2 _21537 = (uint2(_21432 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _21539 = _21537.y;
                        uint _21543 = _21537.x + (_21539 * 1664525u);
                        uint2 _39689 = uint2(_21543, _21539 + (_21543 * 1664525u));
                        uint2 _21556 = _39689 ^ (_39689 >> uint2(16u));
                        uint _21558 = _21556.y;
                        uint _21562 = _21556.x + (_21558 * 1664525u);
                        uint2 _39690 = uint2(_21562, _21558 + (_21562 * 1664525u));
                        uint2 _21575 = _39690 ^ (_39690 >> uint2(16u));
                        uint2 _21589 = (uint2(_21432 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _21591 = _21589.y;
                        uint _21595 = _21589.x + (_21591 * 1664525u);
                        uint2 _39691 = uint2(_21595, _21591 + (_21595 * 1664525u));
                        uint2 _21608 = _39691 ^ (_39691 >> uint2(16u));
                        uint _21610 = _21608.y;
                        uint _21614 = _21608.x + (_21610 * 1664525u);
                        uint2 _39692 = uint2(_21614, _21610 + (_21614 * 1664525u));
                        uint2 _21627 = _39692 ^ (_39692 >> uint2(16u));
                        uint2 _21641 = (uint2(_21432 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _21643 = _21641.y;
                        uint _21647 = _21641.x + (_21643 * 1664525u);
                        uint2 _39693 = uint2(_21647, _21643 + (_21647 * 1664525u));
                        uint2 _21660 = _39693 ^ (_39693 >> uint2(16u));
                        uint _21662 = _21660.y;
                        uint _21666 = _21660.x + (_21662 * 1664525u);
                        uint2 _39694 = uint2(_21666, _21662 + (_21666 * 1664525u));
                        uint2 _21679 = _39694 ^ (_39694 >> uint2(16u));
                        float _21467 = _21440.x;
                        float _19510 = ((_19390 - _19380) * ((dot(float2(_1211.sample(_1211Smplr, (_19288 + _19450)).z - _1211.sample(_1211Smplr, (_19288 - _19450)).z, _1211.sample(_1211Smplr, (_19288 - _19467)).z - _1211.sample(_1211Smplr, (_19288 + _19467)).z), float2(-sin(_19485), cos(_19485))) > 0.0) ? (-1.0) : 1.0)) - (0.4000000059604644775390625 * (mix(mix(float((_21523.x ^ _21523.y) >> 8u) * 5.9604644775390625e-08, float((_21575.x ^ _21575.y) >> 8u) * 5.9604644775390625e-08, _21467), mix(float((_21627.x ^ _21627.y) >> 8u) * 5.9604644775390625e-08, float((_21679.x ^ _21679.y) >> 8u) * 5.9604644775390625e-08, _21467), _21440.y) - 0.5));
                        float _19513 = 1.0 - smoothstep(3.599999904632568359375, 5.0, _19390);
                        float2 _19527 = (_5130._m0.xy * 0.070000000298023223876953125) + float2(41.0);
                        float2 _21699 = fract(_19527);
                        int2 _21702 = int2(floor(_19527));
                        float2 _21710 = (_21699 * _21699) * (float2(3.0) - (_21699 * 2.0));
                        uint2 _21755 = (uint2(_21702) * uint2(1664525u)) + uint2(1013904223u);
                        uint _21757 = _21755.y;
                        uint _21761 = _21755.x + (_21757 * 1664525u);
                        uint2 _39695 = uint2(_21761, _21757 + (_21761 * 1664525u));
                        uint2 _21774 = _39695 ^ (_39695 >> uint2(16u));
                        uint _21776 = _21774.y;
                        uint _21780 = _21774.x + (_21776 * 1664525u);
                        uint2 _39696 = uint2(_21780, _21776 + (_21780 * 1664525u));
                        uint2 _21793 = _39696 ^ (_39696 >> uint2(16u));
                        uint2 _21807 = (uint2(_21702 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _21809 = _21807.y;
                        uint _21813 = _21807.x + (_21809 * 1664525u);
                        uint2 _39697 = uint2(_21813, _21809 + (_21813 * 1664525u));
                        uint2 _21826 = _39697 ^ (_39697 >> uint2(16u));
                        uint _21828 = _21826.y;
                        uint _21832 = _21826.x + (_21828 * 1664525u);
                        uint2 _39698 = uint2(_21832, _21828 + (_21832 * 1664525u));
                        uint2 _21845 = _39698 ^ (_39698 >> uint2(16u));
                        uint2 _21859 = (uint2(_21702 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _21861 = _21859.y;
                        uint _21865 = _21859.x + (_21861 * 1664525u);
                        uint2 _39699 = uint2(_21865, _21861 + (_21865 * 1664525u));
                        uint2 _21878 = _39699 ^ (_39699 >> uint2(16u));
                        uint _21880 = _21878.y;
                        uint _21884 = _21878.x + (_21880 * 1664525u);
                        uint2 _39700 = uint2(_21884, _21880 + (_21884 * 1664525u));
                        uint2 _21897 = _39700 ^ (_39700 >> uint2(16u));
                        uint2 _21911 = (uint2(_21702 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _21913 = _21911.y;
                        uint _21917 = _21911.x + (_21913 * 1664525u);
                        uint2 _39701 = uint2(_21917, _21913 + (_21917 * 1664525u));
                        uint2 _21930 = _39701 ^ (_39701 >> uint2(16u));
                        uint _21932 = _21930.y;
                        uint _21936 = _21930.x + (_21932 * 1664525u);
                        uint2 _39702 = uint2(_21936, _21932 + (_21936 * 1664525u));
                        uint2 _21949 = _39702 ^ (_39702 >> uint2(16u));
                        float _21737 = _21710.x;
                        float2 _19542 = (_5130._m0.xy * 0.800000011920928955078125) + float2(71.0);
                        float2 _21969 = fract(_19542);
                        int2 _21972 = int2(floor(_19542));
                        float2 _21980 = (_21969 * _21969) * (float2(3.0) - (_21969 * 2.0));
                        uint2 _22025 = (uint2(_21972) * uint2(1664525u)) + uint2(1013904223u);
                        uint _22027 = _22025.y;
                        uint _22031 = _22025.x + (_22027 * 1664525u);
                        uint2 _39703 = uint2(_22031, _22027 + (_22031 * 1664525u));
                        uint2 _22044 = _39703 ^ (_39703 >> uint2(16u));
                        uint _22046 = _22044.y;
                        uint _22050 = _22044.x + (_22046 * 1664525u);
                        uint2 _39704 = uint2(_22050, _22046 + (_22050 * 1664525u));
                        uint2 _22063 = _39704 ^ (_39704 >> uint2(16u));
                        uint2 _22077 = (uint2(_21972 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _22079 = _22077.y;
                        uint _22083 = _22077.x + (_22079 * 1664525u);
                        uint2 _39705 = uint2(_22083, _22079 + (_22083 * 1664525u));
                        uint2 _22096 = _39705 ^ (_39705 >> uint2(16u));
                        uint _22098 = _22096.y;
                        uint _22102 = _22096.x + (_22098 * 1664525u);
                        uint2 _39706 = uint2(_22102, _22098 + (_22102 * 1664525u));
                        uint2 _22115 = _39706 ^ (_39706 >> uint2(16u));
                        uint2 _22129 = (uint2(_21972 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _22131 = _22129.y;
                        uint _22135 = _22129.x + (_22131 * 1664525u);
                        uint2 _39707 = uint2(_22135, _22131 + (_22135 * 1664525u));
                        uint2 _22148 = _39707 ^ (_39707 >> uint2(16u));
                        uint _22150 = _22148.y;
                        uint _22154 = _22148.x + (_22150 * 1664525u);
                        uint2 _39708 = uint2(_22154, _22150 + (_22154 * 1664525u));
                        uint2 _22167 = _39708 ^ (_39708 >> uint2(16u));
                        uint2 _22181 = (uint2(_21972 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _22183 = _22181.y;
                        uint _22187 = _22181.x + (_22183 * 1664525u);
                        uint2 _39709 = uint2(_22187, _22183 + (_22187 * 1664525u));
                        uint2 _22200 = _39709 ^ (_39709 >> uint2(16u));
                        uint _22202 = _22200.y;
                        uint _22206 = _22200.x + (_22202 * 1664525u);
                        uint2 _39710 = uint2(_22206, _22202 + (_22206 * 1664525u));
                        uint2 _22219 = _39710 ^ (_39710 >> uint2(16u));
                        float _22007 = _21980.x;
                        float2 _19548 = (_5130._m0.xy * 0.12999999523162841796875) + float2(5.0);
                        float2 _22239 = fract(_19548);
                        int2 _22242 = int2(floor(_19548));
                        float2 _22250 = (_22239 * _22239) * (float2(3.0) - (_22239 * 2.0));
                        uint2 _22295 = (uint2(_22242) * uint2(1664525u)) + uint2(1013904223u);
                        uint _22297 = _22295.y;
                        uint _22301 = _22295.x + (_22297 * 1664525u);
                        uint2 _39711 = uint2(_22301, _22297 + (_22301 * 1664525u));
                        uint2 _22314 = _39711 ^ (_39711 >> uint2(16u));
                        uint _22316 = _22314.y;
                        uint _22320 = _22314.x + (_22316 * 1664525u);
                        uint2 _39712 = uint2(_22320, _22316 + (_22320 * 1664525u));
                        uint2 _22333 = _39712 ^ (_39712 >> uint2(16u));
                        uint2 _22347 = (uint2(_22242 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _22349 = _22347.y;
                        uint _22353 = _22347.x + (_22349 * 1664525u);
                        uint2 _39713 = uint2(_22353, _22349 + (_22353 * 1664525u));
                        uint2 _22366 = _39713 ^ (_39713 >> uint2(16u));
                        uint _22368 = _22366.y;
                        uint _22372 = _22366.x + (_22368 * 1664525u);
                        uint2 _39714 = uint2(_22372, _22368 + (_22372 * 1664525u));
                        uint2 _22385 = _39714 ^ (_39714 >> uint2(16u));
                        uint2 _22399 = (uint2(_22242 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _22401 = _22399.y;
                        uint _22405 = _22399.x + (_22401 * 1664525u);
                        uint2 _39715 = uint2(_22405, _22401 + (_22405 * 1664525u));
                        uint2 _22418 = _39715 ^ (_39715 >> uint2(16u));
                        uint _22420 = _22418.y;
                        uint _22424 = _22418.x + (_22420 * 1664525u);
                        uint2 _39716 = uint2(_22424, _22420 + (_22424 * 1664525u));
                        uint2 _22437 = _39716 ^ (_39716 >> uint2(16u));
                        uint2 _22451 = (uint2(_22242 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _22453 = _22451.y;
                        uint _22457 = _22451.x + (_22453 * 1664525u);
                        uint2 _39717 = uint2(_22457, _22453 + (_22457 * 1664525u));
                        uint2 _22470 = _39717 ^ (_39717 >> uint2(16u));
                        uint _22472 = _22470.y;
                        uint _22476 = _22470.x + (_22472 * 1664525u);
                        uint2 _39718 = uint2(_22476, _22472 + (_22476 * 1664525u));
                        uint2 _22489 = _39718 ^ (_39718 >> uint2(16u));
                        float _22277 = _22250.x;
                        float _19565 = ((((1.0 - smoothstep(0.25, 0.64999997615814208984375, abs(_19510))) * (1.0 - smoothstep(3.400000095367431640625, 3.7999999523162841796875, _19390))) * _19513) * _19395) * (smoothstep(0.449999988079071044921875, 0.699999988079071044921875, mix(mix(float((_22063.x ^ _22063.y) >> 8u) * 5.9604644775390625e-08, float((_22115.x ^ _22115.y) >> 8u) * 5.9604644775390625e-08, _22007), mix(float((_22167.x ^ _22167.y) >> 8u) * 5.9604644775390625e-08, float((_22219.x ^ _22219.y) >> 8u) * 5.9604644775390625e-08, _22007), _21980.y)) * smoothstep(0.300000011920928955078125, 0.60000002384185791015625, mix(mix(float((_22333.x ^ _22333.y) >> 8u) * 5.9604644775390625e-08, float((_22385.x ^ _22385.y) >> 8u) * 5.9604644775390625e-08, _22277), mix(float((_22437.x ^ _22437.y) >> 8u) * 5.9604644775390625e-08, float((_22489.x ^ _22489.y) >> 8u) * 5.9604644775390625e-08, _22277), _22250.y)));
                        float3 _19570 = (_21344 * (0.64999997615814208984375 + (0.699999988079071044921875 * dot(_1207.sample(_1207Smplr, float2(_21392.x, _21392.y / _21368), gradient2d(_21355 * _21406, _21357 * _21406)).xyz, float3(0.333000004291534423828125))))) * (1.0 - (0.12999999523162841796875 * (((fast::max(1.0 - smoothstep(0.0, 0.300000011920928955078125, abs(_19510 + 0.75)), 1.0 - smoothstep(0.0, 0.300000011920928955078125, abs(_19510 - 0.75))) * smoothstep(0.25, 0.64999997615814208984375, mix(mix(float((_21793.x ^ _21793.y) >> 8u) * 5.9604644775390625e-08, float((_21845.x ^ _21845.y) >> 8u) * 5.9604644775390625e-08, _21737), mix(float((_21897.x ^ _21897.y) >> 8u) * 5.9604644775390625e-08, float((_21949.x ^ _21949.y) >> 8u) * 5.9604644775390625e-08, _21737), _21710.y))) * _19513) * _19395)));
                        float3 _19577 = mix(_19570, _19570 * float3(0.7200000286102294921875, 0.800000011920928955078125, 0.5), float3(0.60000002384185791015625 * _19565));
                        float3 _19584 = mix(_19577, _19577 * float3(0.7200000286102294921875, 0.800000011920928955078125, 0.5), float3(_19419 * 0.89999997615814208984375));
                        float _19591 = _19284.x;
                        float _19592 = step(0.0, _19591);
                        float _19595 = step(_19591, 1.0);
                        float _19598 = _19284.y;
                        float _19599 = step(0.0, _19598);
                        float _19603 = step(_19598, 1.0);
                        float _19606 = fast::max(_19395 * 0.949999988079071044921875, _19419 * 0.550000011920928955078125) * (((_19592 * _19595) * _19599) * _19603);
                        float3 _37054;
                        float _37055;
                        if ((floor((float(int2(_1207.get_width(), _1207.get_height()).y) / float(int2(_1207.get_width(), _1207.get_height()).x)) + 0.5) > 2.5) && (_19362 > 0.00999999977648258209228515625))
                        {
                            float _19631 = ((mix(mix(_37046, _37048, _19324), mix(_37050, _37052, _19324), _19334) - 128.0) * 0.25) + (0.300000011920928955078125 * _19375);
                            float _19634 = fast::max(fwidth(_19631), 0.0199999995529651641845703125);
                            float _19659 = ((((smoothstep(-_19634, _19634, _19631) * smoothstep(0.0199999995529651641845703125, 0.25, _19362)) * _19592) * _19595) * _19599) * _19603;
                            float2 _19663 = (_5130._m0.xy * 0.85000002384185791015625) + float2(0.12999999523162841796875);
                            float2 _22505 = dfdx(_19663);
                            float2 _22507 = dfdy(_19663);
                            float2 _22511 = float2(int2(_1207.get_width(), _1207.get_height()));
                            float _22515 = _22511.x;
                            float _22518 = floor((_22511.y / _22515) + 0.5);
                            float _22534 = (0.5 * exp2(log2(fast::max(fast::max(length(_22505), length(_22507)) * _22515, 1.0)))) / _22515;
                            float2 _22542 = fast::clamp(fract(_19663), float2(_22534), float2(1.0 - _22534));
                            float2 _22556 = float2(1.0, 1.0 / _22518);
                            float2 _19673 = (_19428 * 0.23090000450611114501953125) + float2(0.4099999964237213134765625);
                            float2 _22575 = dfdx(_19673);
                            float2 _22577 = dfdy(_19673);
                            float2 _22581 = float2(int2(_1207.get_width(), _1207.get_height()));
                            float _22585 = _22581.x;
                            float _22588 = floor((_22581.y / _22585) + 0.5);
                            float _22604 = (0.5 * exp2(log2(fast::max(fast::max(length(_22575), length(_22577)) * _22585, 1.0)))) / _22585;
                            float2 _22612 = fast::clamp(fract(_19673), float2(_22604), float2(1.0 - _22604));
                            float2 _22626 = float2(1.0, 1.0 / _22588);
                            _37055 = fast::max(_19606 * (1.0 - _19659), _19659 * 0.9700000286102294921875);
                            _37054 = mix(_19584, (_1207.sample(_1207Smplr, float2(_22542.x, (_22542.y + 2.0) / _22518), gradient2d(_22505 * _22556, _22507 * _22556)).xyz * (0.699999988079071044921875 + (0.60000002384185791015625 * dot(_1207.sample(_1207Smplr, float2(_22612.x, (_22612.y + 2.0) / _22588), gradient2d(_22575 * _22626, _22577 * _22626)).xyz, float3(0.333000004291534423828125))))) / fast::max(_1083._m0.xyz, float3(0.0500000007450580596923828125)), float3(_19659));
                        }
                        else
                        {
                            _37055 = _19606;
                            _37054 = _19584;
                        }
                        float _19702 = _19336.w * 63.75;
                        float2 _19706 = (_5130._m0.xy * 0.699999988079071044921875) + float2(83.0);
                        float2 _22649 = fract(_19706);
                        int2 _22652 = int2(floor(_19706));
                        float2 _22660 = (_22649 * _22649) * (float2(3.0) - (_22649 * 2.0));
                        uint2 _22705 = (uint2(_22652) * uint2(1664525u)) + uint2(1013904223u);
                        uint _22707 = _22705.y;
                        uint _22711 = _22705.x + (_22707 * 1664525u);
                        uint2 _39720 = uint2(_22711, _22707 + (_22711 * 1664525u));
                        uint2 _22724 = _39720 ^ (_39720 >> uint2(16u));
                        uint _22726 = _22724.y;
                        uint _22730 = _22724.x + (_22726 * 1664525u);
                        uint2 _39721 = uint2(_22730, _22726 + (_22730 * 1664525u));
                        uint2 _22743 = _39721 ^ (_39721 >> uint2(16u));
                        uint2 _22757 = (uint2(_22652 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _22759 = _22757.y;
                        uint _22763 = _22757.x + (_22759 * 1664525u);
                        uint2 _39722 = uint2(_22763, _22759 + (_22763 * 1664525u));
                        uint2 _22776 = _39722 ^ (_39722 >> uint2(16u));
                        uint _22778 = _22776.y;
                        uint _22782 = _22776.x + (_22778 * 1664525u);
                        uint2 _39723 = uint2(_22782, _22778 + (_22782 * 1664525u));
                        uint2 _22795 = _39723 ^ (_39723 >> uint2(16u));
                        uint2 _22809 = (uint2(_22652 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _22811 = _22809.y;
                        uint _22815 = _22809.x + (_22811 * 1664525u);
                        uint2 _39724 = uint2(_22815, _22811 + (_22815 * 1664525u));
                        uint2 _22828 = _39724 ^ (_39724 >> uint2(16u));
                        uint _22830 = _22828.y;
                        uint _22834 = _22828.x + (_22830 * 1664525u);
                        uint2 _39725 = uint2(_22834, _22830 + (_22834 * 1664525u));
                        uint2 _22847 = _39725 ^ (_39725 >> uint2(16u));
                        uint2 _22861 = (uint2(_22652 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _22863 = _22861.y;
                        uint _22867 = _22861.x + (_22863 * 1664525u);
                        uint2 _39726 = uint2(_22867, _22863 + (_22867 * 1664525u));
                        uint2 _22880 = _39726 ^ (_39726 >> uint2(16u));
                        uint _22882 = _22880.y;
                        uint _22886 = _22880.x + (_22882 * 1664525u);
                        uint2 _39727 = uint2(_22886, _22882 + (_22886 * 1664525u));
                        uint2 _22899 = _39727 ^ (_39727 >> uint2(16u));
                        float _22687 = _22660.x;
                        float _19709 = (mix(mix(float((_22743.x ^ _22743.y) >> 8u) * 5.9604644775390625e-08, float((_22795.x ^ _22795.y) >> 8u) * 5.9604644775390625e-08, _22687), mix(float((_22847.x ^ _22847.y) >> 8u) * 5.9604644775390625e-08, float((_22899.x ^ _22899.y) >> 8u) * 5.9604644775390625e-08, _22687), _22660.y) - 0.5) * 1.60000002384185791015625;
                        float _19720 = (1.0 - smoothstep(1.0 + _19709, 3.0 + _19709, _19702)) * (1.0 - step(60.0, _19702));
                        float3 _19732 = fast::normalize(_5130._m1);
                        float2 _19736 = (_5130._m0.xy * 0.60000002384185791015625) + float2(23.0);
                        float2 _22919 = fract(_19736);
                        int2 _22922 = int2(floor(_19736));
                        float2 _22930 = (_22919 * _22919) * (float2(3.0) - (_22919 * 2.0));
                        uint2 _22975 = (uint2(_22922) * uint2(1664525u)) + uint2(1013904223u);
                        uint _22977 = _22975.y;
                        uint _22981 = _22975.x + (_22977 * 1664525u);
                        uint2 _39728 = uint2(_22981, _22977 + (_22981 * 1664525u));
                        uint2 _22994 = _39728 ^ (_39728 >> uint2(16u));
                        uint _22996 = _22994.y;
                        uint _23000 = _22994.x + (_22996 * 1664525u);
                        uint2 _39729 = uint2(_23000, _22996 + (_23000 * 1664525u));
                        uint2 _23013 = _39729 ^ (_39729 >> uint2(16u));
                        uint2 _23027 = (uint2(_22922 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _23029 = _23027.y;
                        uint _23033 = _23027.x + (_23029 * 1664525u);
                        uint2 _39730 = uint2(_23033, _23029 + (_23033 * 1664525u));
                        uint2 _23046 = _39730 ^ (_39730 >> uint2(16u));
                        uint _23048 = _23046.y;
                        uint _23052 = _23046.x + (_23048 * 1664525u);
                        uint2 _39731 = uint2(_23052, _23048 + (_23052 * 1664525u));
                        uint2 _23065 = _39731 ^ (_39731 >> uint2(16u));
                        uint2 _23079 = (uint2(_22922 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _23081 = _23079.y;
                        uint _23085 = _23079.x + (_23081 * 1664525u);
                        uint2 _39732 = uint2(_23085, _23081 + (_23085 * 1664525u));
                        uint2 _23098 = _39732 ^ (_39732 >> uint2(16u));
                        uint _23100 = _23098.y;
                        uint _23104 = _23098.x + (_23100 * 1664525u);
                        uint2 _39733 = uint2(_23104, _23100 + (_23104 * 1664525u));
                        uint2 _23117 = _39733 ^ (_39733 >> uint2(16u));
                        uint2 _23131 = (uint2(_22922 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _23133 = _23131.y;
                        uint _23137 = _23131.x + (_23133 * 1664525u);
                        uint2 _39734 = uint2(_23137, _23133 + (_23137 * 1664525u));
                        uint2 _23150 = _39734 ^ (_39734 >> uint2(16u));
                        uint _23152 = _23150.y;
                        uint _23156 = _23150.x + (_23152 * 1664525u);
                        uint2 _39735 = uint2(_23156, _23152 + (_23156 * 1664525u));
                        uint2 _23169 = _39735 ^ (_39735 >> uint2(16u));
                        float _22957 = _22930.x;
                        float2 _19743 = (_5130._m0.xy * 2.7000000476837158203125) + float2(5.0);
                        float2 _23189 = fract(_19743);
                        int2 _23192 = int2(floor(_19743));
                        float2 _23200 = (_23189 * _23189) * (float2(3.0) - (_23189 * 2.0));
                        uint2 _23245 = (uint2(_23192) * uint2(1664525u)) + uint2(1013904223u);
                        uint _23247 = _23245.y;
                        uint _23251 = _23245.x + (_23247 * 1664525u);
                        uint2 _39736 = uint2(_23251, _23247 + (_23251 * 1664525u));
                        uint2 _23264 = _39736 ^ (_39736 >> uint2(16u));
                        uint _23266 = _23264.y;
                        uint _23270 = _23264.x + (_23266 * 1664525u);
                        uint2 _39737 = uint2(_23270, _23266 + (_23270 * 1664525u));
                        uint2 _23283 = _39737 ^ (_39737 >> uint2(16u));
                        uint2 _23297 = (uint2(_23192 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _23299 = _23297.y;
                        uint _23303 = _23297.x + (_23299 * 1664525u);
                        uint2 _39738 = uint2(_23303, _23299 + (_23303 * 1664525u));
                        uint2 _23316 = _39738 ^ (_39738 >> uint2(16u));
                        uint _23318 = _23316.y;
                        uint _23322 = _23316.x + (_23318 * 1664525u);
                        uint2 _39739 = uint2(_23322, _23318 + (_23322 * 1664525u));
                        uint2 _23335 = _39739 ^ (_39739 >> uint2(16u));
                        uint2 _23349 = (uint2(_23192 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _23351 = _23349.y;
                        uint _23355 = _23349.x + (_23351 * 1664525u);
                        uint2 _39740 = uint2(_23355, _23351 + (_23355 * 1664525u));
                        uint2 _23368 = _39740 ^ (_39740 >> uint2(16u));
                        uint _23370 = _23368.y;
                        uint _23374 = _23368.x + (_23370 * 1664525u);
                        uint2 _39741 = uint2(_23374, _23370 + (_23374 * 1664525u));
                        uint2 _23387 = _39741 ^ (_39741 >> uint2(16u));
                        uint2 _23401 = (uint2(_23192 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _23403 = _23401.y;
                        uint _23407 = _23401.x + (_23403 * 1664525u);
                        uint2 _39742 = uint2(_23407, _23403 + (_23407 * 1664525u));
                        uint2 _23420 = _39742 ^ (_39742 >> uint2(16u));
                        uint _23422 = _23420.y;
                        uint _23426 = _23420.x + (_23422 * 1664525u);
                        uint2 _39743 = uint2(_23426, _23422 + (_23426 * 1664525u));
                        uint2 _23439 = _39743 ^ (_39743 >> uint2(16u));
                        float _23227 = _23200.x;
                        float2 _19751 = (_5130._m0.xy * 9.0) + float2(71.0);
                        float2 _23459 = fract(_19751);
                        int2 _23462 = int2(floor(_19751));
                        float2 _23470 = (_23459 * _23459) * (float2(3.0) - (_23459 * 2.0));
                        uint2 _23515 = (uint2(_23462) * uint2(1664525u)) + uint2(1013904223u);
                        uint _23517 = _23515.y;
                        uint _23521 = _23515.x + (_23517 * 1664525u);
                        uint2 _39744 = uint2(_23521, _23517 + (_23521 * 1664525u));
                        uint2 _23534 = _39744 ^ (_39744 >> uint2(16u));
                        uint _23536 = _23534.y;
                        uint _23540 = _23534.x + (_23536 * 1664525u);
                        uint2 _39745 = uint2(_23540, _23536 + (_23540 * 1664525u));
                        uint2 _23553 = _39745 ^ (_39745 >> uint2(16u));
                        uint2 _23567 = (uint2(_23462 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _23569 = _23567.y;
                        uint _23573 = _23567.x + (_23569 * 1664525u);
                        uint2 _39746 = uint2(_23573, _23569 + (_23573 * 1664525u));
                        uint2 _23586 = _39746 ^ (_39746 >> uint2(16u));
                        uint _23588 = _23586.y;
                        uint _23592 = _23586.x + (_23588 * 1664525u);
                        uint2 _39747 = uint2(_23592, _23588 + (_23592 * 1664525u));
                        uint2 _23605 = _39747 ^ (_39747 >> uint2(16u));
                        uint2 _23619 = (uint2(_23462 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _23621 = _23619.y;
                        uint _23625 = _23619.x + (_23621 * 1664525u);
                        uint2 _39748 = uint2(_23625, _23621 + (_23625 * 1664525u));
                        uint2 _23638 = _39748 ^ (_39748 >> uint2(16u));
                        uint _23640 = _23638.y;
                        uint _23644 = _23638.x + (_23640 * 1664525u);
                        uint2 _39749 = uint2(_23644, _23640 + (_23644 * 1664525u));
                        uint2 _23657 = _39749 ^ (_39749 >> uint2(16u));
                        uint2 _23671 = (uint2(_23462 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _23673 = _23671.y;
                        uint _23677 = _23671.x + (_23673 * 1664525u);
                        uint2 _39750 = uint2(_23677, _23673 + (_23677 * 1664525u));
                        uint2 _23690 = _39750 ^ (_39750 >> uint2(16u));
                        uint _23692 = _23690.y;
                        uint _23696 = _23690.x + (_23692 * 1664525u);
                        uint2 _39751 = uint2(_23696, _23692 + (_23696 * 1664525u));
                        uint2 _23709 = _39751 ^ (_39751 >> uint2(16u));
                        float _23497 = _23470.x;
                        float _19755 = (((mix(mix(float((_23013.x ^ _23013.y) >> 8u) * 5.9604644775390625e-08, float((_23065.x ^ _23065.y) >> 8u) * 5.9604644775390625e-08, _22957), mix(float((_23117.x ^ _23117.y) >> 8u) * 5.9604644775390625e-08, float((_23169.x ^ _23169.y) >> 8u) * 5.9604644775390625e-08, _22957), _22930.y) - 0.5) * 0.0500000007450580596923828125) + ((mix(mix(float((_23283.x ^ _23283.y) >> 8u) * 5.9604644775390625e-08, float((_23335.x ^ _23335.y) >> 8u) * 5.9604644775390625e-08, _23227), mix(float((_23387.x ^ _23387.y) >> 8u) * 5.9604644775390625e-08, float((_23439.x ^ _23439.y) >> 8u) * 5.9604644775390625e-08, _23227), _23200.y) - 0.5) * 0.039999999105930328369140625)) + ((mix(mix(float((_23553.x ^ _23553.y) >> 8u) * 5.9604644775390625e-08, float((_23605.x ^ _23605.y) >> 8u) * 5.9604644775390625e-08, _23497), mix(float((_23657.x ^ _23657.y) >> 8u) * 5.9604644775390625e-08, float((_23709.x ^ _23709.y) >> 8u) * 5.9604644775390625e-08, _23497), _23470.y) - 0.5) * 0.02999999932944774627685546875);
                        float _19758 = _19732.z;
                        float _19761 = smoothstep(0.819999992847442626953125, 0.699999988079071044921875, _19758 + fast::clamp(_19755, -0.0350000001490116119384765625, 0.0350000001490116119384765625));
                        float2 _19765 = powr(abs(_19732.xy), float2(4.0));
                        float2 _19774 = _19765 / float2((_19765.x + _19765.y) + 9.9999997473787516355514526367188e-05);
                        float _19780 = _19774.x;
                        float _19781 = mix(_5130._m0.y, _5130._m0.x, _19780);
                        float2 _19792 = float2(_5130._m0.xz);
                        float2 _19793 = _19792 * 0.20000000298023223876953125;
                        float2 _23725 = dfdx(_19793);
                        float2 _23727 = dfdy(_19793);
                        float2 _23731 = float2(int2(_1207.get_width(), _1207.get_height()));
                        float _23735 = _23731.x;
                        float _23738 = floor((_23731.y / _23735) + 0.5);
                        float _23754 = (0.5 * exp2(log2(fast::max(fast::max(length(_23725), length(_23727)) * _23735, 1.0)))) / _23735;
                        float2 _23762 = fast::clamp(fract(_19793), float2(_23754), float2(1.0 - _23754));
                        float2 _23776 = float2(1.0, 1.0 / _23738);
                        float2 _19799 = float2(_5130._m0.yz);
                        float2 _19800 = _19799 * 0.20000000298023223876953125;
                        float2 _23795 = dfdx(_19800);
                        float2 _23797 = dfdy(_19800);
                        float2 _23801 = float2(int2(_1207.get_width(), _1207.get_height()));
                        float _23805 = _23801.x;
                        float _23808 = floor((_23801.y / _23805) + 0.5);
                        float _23824 = (0.5 * exp2(log2(fast::max(fast::max(length(_23795), length(_23797)) * _23805, 1.0)))) / _23805;
                        float2 _23832 = fast::clamp(fract(_19800), float2(_23824), float2(1.0 - _23824));
                        float2 _23846 = float2(1.0, 1.0 / _23808);
                        float3 _19804 = float3(_19780);
                        float2 _19807 = _5130._m0.xy * 0.20000000298023223876953125;
                        float2 _23865 = dfdx(_19807);
                        float2 _23867 = dfdy(_19807);
                        float2 _23871 = float2(int2(_1207.get_width(), _1207.get_height()));
                        float _23875 = _23871.x;
                        float _23878 = floor((_23871.y / _23875) + 0.5);
                        float _23894 = (0.5 * exp2(log2(fast::max(fast::max(length(_23865), length(_23867)) * _23875, 1.0)))) / _23875;
                        float2 _23902 = fast::clamp(fract(_19807), float2(_23894), float2(1.0 - _23894));
                        float2 _23916 = float2(1.0, 1.0 / _23878);
                        float3 _19810 = float3(smoothstep(0.5, 0.800000011920928955078125, _19758));
                        float2 _19819 = (_19792 * 0.0430000014603137969970703125) + float2(0.37000000476837158203125);
                        float2 _23935 = dfdx(_19819);
                        float2 _23937 = dfdy(_19819);
                        float2 _23941 = float2(int2(_1207.get_width(), _1207.get_height()));
                        float _23945 = _23941.x;
                        float _23948 = floor((_23941.y / _23945) + 0.5);
                        float _23964 = (0.5 * exp2(log2(fast::max(fast::max(length(_23935), length(_23937)) * _23945, 1.0)))) / _23945;
                        float2 _23972 = fast::clamp(fract(_19819), float2(_23964), float2(1.0 - _23964));
                        float2 _23986 = float2(1.0, 1.0 / _23948);
                        float2 _19828 = (_19799 * 0.0430000014603137969970703125) + float2(0.37000000476837158203125);
                        float2 _24005 = dfdx(_19828);
                        float2 _24007 = dfdy(_19828);
                        float2 _24011 = float2(int2(_1207.get_width(), _1207.get_height()));
                        float _24015 = _24011.x;
                        float _24018 = floor((_24011.y / _24015) + 0.5);
                        float _24034 = (0.5 * exp2(log2(fast::max(fast::max(length(_24005), length(_24007)) * _24015, 1.0)))) / _24015;
                        float2 _24042 = fast::clamp(fract(_19828), float2(_24034), float2(1.0 - _24034));
                        float2 _24056 = float2(1.0, 1.0 / _24018);
                        float2 _19837 = (_5130._m0.xy * 0.0430000014603137969970703125) + float2(0.37000000476837158203125);
                        float2 _24075 = dfdx(_19837);
                        float2 _24077 = dfdy(_19837);
                        float2 _24081 = float2(int2(_1207.get_width(), _1207.get_height()));
                        float _24085 = _24081.x;
                        float _24088 = floor((_24081.y / _24085) + 0.5);
                        float _24104 = (0.5 * exp2(log2(fast::max(fast::max(length(_24075), length(_24077)) * _24085, 1.0)))) / _24085;
                        float2 _24112 = fast::clamp(fract(_19837), float2(_24104), float2(1.0 - _24104));
                        float2 _24126 = float2(1.0, 1.0 / _24088);
                        float2 _19845 = (_5130._m0.xy * 0.3499999940395355224609375) + float2(61.0);
                        float2 _24149 = fract(_19845);
                        int2 _24152 = int2(floor(_19845));
                        float2 _24160 = (_24149 * _24149) * (float2(3.0) - (_24149 * 2.0));
                        uint2 _24205 = (uint2(_24152) * uint2(1664525u)) + uint2(1013904223u);
                        uint _24207 = _24205.y;
                        uint _24211 = _24205.x + (_24207 * 1664525u);
                        uint2 _39752 = uint2(_24211, _24207 + (_24211 * 1664525u));
                        uint2 _24224 = _39752 ^ (_39752 >> uint2(16u));
                        uint _24226 = _24224.y;
                        uint _24230 = _24224.x + (_24226 * 1664525u);
                        uint2 _39753 = uint2(_24230, _24226 + (_24230 * 1664525u));
                        uint2 _24243 = _39753 ^ (_39753 >> uint2(16u));
                        uint2 _24257 = (uint2(_24152 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _24259 = _24257.y;
                        uint _24263 = _24257.x + (_24259 * 1664525u);
                        uint2 _39754 = uint2(_24263, _24259 + (_24263 * 1664525u));
                        uint2 _24276 = _39754 ^ (_39754 >> uint2(16u));
                        uint _24278 = _24276.y;
                        uint _24282 = _24276.x + (_24278 * 1664525u);
                        uint2 _39755 = uint2(_24282, _24278 + (_24282 * 1664525u));
                        uint2 _24295 = _39755 ^ (_39755 >> uint2(16u));
                        uint2 _24309 = (uint2(_24152 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _24311 = _24309.y;
                        uint _24315 = _24309.x + (_24311 * 1664525u);
                        uint2 _39756 = uint2(_24315, _24311 + (_24315 * 1664525u));
                        uint2 _24328 = _39756 ^ (_39756 >> uint2(16u));
                        uint _24330 = _24328.y;
                        uint _24334 = _24328.x + (_24330 * 1664525u);
                        uint2 _39757 = uint2(_24334, _24330 + (_24334 * 1664525u));
                        uint2 _24347 = _39757 ^ (_39757 >> uint2(16u));
                        uint2 _24361 = (uint2(_24152 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _24363 = _24361.y;
                        uint _24367 = _24361.x + (_24363 * 1664525u);
                        uint2 _39758 = uint2(_24367, _24363 + (_24367 * 1664525u));
                        uint2 _24380 = _39758 ^ (_39758 >> uint2(16u));
                        uint _24382 = _24380.y;
                        uint _24386 = _24380.x + (_24382 * 1664525u);
                        uint2 _39759 = uint2(_24386, _24382 + (_24386 * 1664525u));
                        uint2 _24399 = _39759 ^ (_39759 >> uint2(16u));
                        float _24187 = _24160.x;
                        float2 _19858 = (float2(_5130._m0.x + _5130._m0.y, _5130._m0.z) * 0.89999997615814208984375) + float2(37.0);
                        float2 _24419 = fract(_19858);
                        int2 _24422 = int2(floor(_19858));
                        float2 _24430 = (_24419 * _24419) * (float2(3.0) - (_24419 * 2.0));
                        uint2 _24475 = (uint2(_24422) * uint2(1664525u)) + uint2(1013904223u);
                        uint _24477 = _24475.y;
                        uint _24481 = _24475.x + (_24477 * 1664525u);
                        uint2 _39760 = uint2(_24481, _24477 + (_24481 * 1664525u));
                        uint2 _24494 = _39760 ^ (_39760 >> uint2(16u));
                        uint _24496 = _24494.y;
                        uint _24500 = _24494.x + (_24496 * 1664525u);
                        uint2 _39761 = uint2(_24500, _24496 + (_24500 * 1664525u));
                        uint2 _24513 = _39761 ^ (_39761 >> uint2(16u));
                        uint2 _24527 = (uint2(_24422 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _24529 = _24527.y;
                        uint _24533 = _24527.x + (_24529 * 1664525u);
                        uint2 _39762 = uint2(_24533, _24529 + (_24533 * 1664525u));
                        uint2 _24546 = _39762 ^ (_39762 >> uint2(16u));
                        uint _24548 = _24546.y;
                        uint _24552 = _24546.x + (_24548 * 1664525u);
                        uint2 _39763 = uint2(_24552, _24548 + (_24552 * 1664525u));
                        uint2 _24565 = _39763 ^ (_39763 >> uint2(16u));
                        uint2 _24579 = (uint2(_24422 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _24581 = _24579.y;
                        uint _24585 = _24579.x + (_24581 * 1664525u);
                        uint2 _39764 = uint2(_24585, _24581 + (_24585 * 1664525u));
                        uint2 _24598 = _39764 ^ (_39764 >> uint2(16u));
                        uint _24600 = _24598.y;
                        uint _24604 = _24598.x + (_24600 * 1664525u);
                        uint2 _39765 = uint2(_24604, _24600 + (_24604 * 1664525u));
                        uint2 _24617 = _39765 ^ (_39765 >> uint2(16u));
                        uint2 _24631 = (uint2(_24422 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _24633 = _24631.y;
                        uint _24637 = _24631.x + (_24633 * 1664525u);
                        uint2 _39766 = uint2(_24637, _24633 + (_24637 * 1664525u));
                        uint2 _24650 = _39766 ^ (_39766 >> uint2(16u));
                        uint _24652 = _24650.y;
                        uint _24656 = _24650.x + (_24652 * 1664525u);
                        uint2 _39767 = uint2(_24656, _24652 + (_24656 * 1664525u));
                        uint2 _24669 = _39767 ^ (_39767 >> uint2(16u));
                        float _24457 = _24430.x;
                        float2 _19881 = float2(_19781 * 0.17000000178813934326171875, _5130._m0.z * 0.0500000007450580596923828125) + float2(13.0);
                        float2 _24689 = fract(_19881);
                        int2 _24692 = int2(floor(_19881));
                        float2 _24700 = (_24689 * _24689) * (float2(3.0) - (_24689 * 2.0));
                        uint2 _24745 = (uint2(_24692) * uint2(1664525u)) + uint2(1013904223u);
                        uint _24747 = _24745.y;
                        uint _24751 = _24745.x + (_24747 * 1664525u);
                        uint2 _39768 = uint2(_24751, _24747 + (_24751 * 1664525u));
                        uint2 _24764 = _39768 ^ (_39768 >> uint2(16u));
                        uint _24766 = _24764.y;
                        uint _24770 = _24764.x + (_24766 * 1664525u);
                        uint2 _39769 = uint2(_24770, _24766 + (_24770 * 1664525u));
                        uint2 _24783 = _39769 ^ (_39769 >> uint2(16u));
                        uint2 _24797 = (uint2(_24692 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _24799 = _24797.y;
                        uint _24803 = _24797.x + (_24799 * 1664525u);
                        uint2 _39770 = uint2(_24803, _24799 + (_24803 * 1664525u));
                        uint2 _24816 = _39770 ^ (_39770 >> uint2(16u));
                        uint _24818 = _24816.y;
                        uint _24822 = _24816.x + (_24818 * 1664525u);
                        uint2 _39771 = uint2(_24822, _24818 + (_24822 * 1664525u));
                        uint2 _24835 = _39771 ^ (_39771 >> uint2(16u));
                        uint2 _24849 = (uint2(_24692 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _24851 = _24849.y;
                        uint _24855 = _24849.x + (_24851 * 1664525u);
                        uint2 _39772 = uint2(_24855, _24851 + (_24855 * 1664525u));
                        uint2 _24868 = _39772 ^ (_39772 >> uint2(16u));
                        uint _24870 = _24868.y;
                        uint _24874 = _24868.x + (_24870 * 1664525u);
                        uint2 _39773 = uint2(_24874, _24870 + (_24874 * 1664525u));
                        uint2 _24887 = _39773 ^ (_39773 >> uint2(16u));
                        uint2 _24901 = (uint2(_24692 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _24903 = _24901.y;
                        uint _24907 = _24901.x + (_24903 * 1664525u);
                        uint2 _39774 = uint2(_24907, _24903 + (_24907 * 1664525u));
                        uint2 _24920 = _39774 ^ (_39774 >> uint2(16u));
                        uint _24922 = _24920.y;
                        uint _24926 = _24920.x + (_24922 * 1664525u);
                        uint2 _39775 = uint2(_24926, _24922 + (_24926 * 1664525u));
                        uint2 _24939 = _39775 ^ (_39775 >> uint2(16u));
                        float _24727 = _24700.x;
                        float2 _19892 = float2(_19781 * 0.300000011920928955078125, 3.0);
                        float2 _24959 = fract(_19892);
                        int2 _24962 = int2(floor(_19892));
                        float2 _24970 = (_24959 * _24959) * (float2(3.0) - (_24959 * 2.0));
                        uint2 _25015 = (uint2(_24962) * uint2(1664525u)) + uint2(1013904223u);
                        uint _25017 = _25015.y;
                        uint _25021 = _25015.x + (_25017 * 1664525u);
                        uint2 _39776 = uint2(_25021, _25017 + (_25021 * 1664525u));
                        uint2 _25034 = _39776 ^ (_39776 >> uint2(16u));
                        uint _25036 = _25034.y;
                        uint _25040 = _25034.x + (_25036 * 1664525u);
                        uint2 _39777 = uint2(_25040, _25036 + (_25040 * 1664525u));
                        uint2 _25053 = _39777 ^ (_39777 >> uint2(16u));
                        uint2 _25067 = (uint2(_24962 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _25069 = _25067.y;
                        uint _25073 = _25067.x + (_25069 * 1664525u);
                        uint2 _39778 = uint2(_25073, _25069 + (_25073 * 1664525u));
                        uint2 _25086 = _39778 ^ (_39778 >> uint2(16u));
                        uint _25088 = _25086.y;
                        uint _25092 = _25086.x + (_25088 * 1664525u);
                        uint2 _39779 = uint2(_25092, _25088 + (_25092 * 1664525u));
                        uint2 _25105 = _39779 ^ (_39779 >> uint2(16u));
                        uint2 _25119 = (uint2(_24962 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _25121 = _25119.y;
                        uint _25125 = _25119.x + (_25121 * 1664525u);
                        uint2 _39780 = uint2(_25125, _25121 + (_25125 * 1664525u));
                        uint2 _25138 = _39780 ^ (_39780 >> uint2(16u));
                        uint _25140 = _25138.y;
                        uint _25144 = _25138.x + (_25140 * 1664525u);
                        uint2 _39781 = uint2(_25144, _25140 + (_25144 * 1664525u));
                        uint2 _25157 = _39781 ^ (_39781 >> uint2(16u));
                        uint2 _25171 = (uint2(_24962 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _25173 = _25171.y;
                        uint _25177 = _25171.x + (_25173 * 1664525u);
                        uint2 _39782 = uint2(_25177, _25173 + (_25177 * 1664525u));
                        uint2 _25190 = _39782 ^ (_39782 >> uint2(16u));
                        uint _25192 = _25190.y;
                        uint _25196 = _25190.x + (_25192 * 1664525u);
                        uint2 _39783 = uint2(_25196, _25192 + (_25196 * 1664525u));
                        uint2 _25209 = _39783 ^ (_39783 >> uint2(16u));
                        float _24997 = _24970.x;
                        float _19896 = fract(((_5130._m0.z * 0.20000000298023223876953125) + (2.0 * mix(mix(float((_24783.x ^ _24783.y) >> 8u) * 5.9604644775390625e-08, float((_24835.x ^ _24835.y) >> 8u) * 5.9604644775390625e-08, _24727), mix(float((_24887.x ^ _24887.y) >> 8u) * 5.9604644775390625e-08, float((_24939.x ^ _24939.y) >> 8u) * 5.9604644775390625e-08, _24727), _24700.y))) + (0.5 * mix(mix(float((_25053.x ^ _25053.y) >> 8u) * 5.9604644775390625e-08, float((_25105.x ^ _25105.y) >> 8u) * 5.9604644775390625e-08, _24997), mix(float((_25157.x ^ _25157.y) >> 8u) * 5.9604644775390625e-08, float((_25209.x ^ _25209.y) >> 8u) * 5.9604644775390625e-08, _24997), _24970.y)));
                        float2 _19905 = float2(_19781 * 0.3300000131130218505859375, _5130._m0.z * 0.2700000107288360595703125) + float2(29.0);
                        float2 _25229 = fract(_19905);
                        int2 _25232 = int2(floor(_19905));
                        float2 _25240 = (_25229 * _25229) * (float2(3.0) - (_25229 * 2.0));
                        uint2 _25285 = (uint2(_25232) * uint2(1664525u)) + uint2(1013904223u);
                        uint _25287 = _25285.y;
                        uint _25291 = _25285.x + (_25287 * 1664525u);
                        uint2 _39784 = uint2(_25291, _25287 + (_25291 * 1664525u));
                        uint2 _25304 = _39784 ^ (_39784 >> uint2(16u));
                        uint _25306 = _25304.y;
                        uint _25310 = _25304.x + (_25306 * 1664525u);
                        uint2 _39785 = uint2(_25310, _25306 + (_25310 * 1664525u));
                        uint2 _25323 = _39785 ^ (_39785 >> uint2(16u));
                        uint2 _25337 = (uint2(_25232 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _25339 = _25337.y;
                        uint _25343 = _25337.x + (_25339 * 1664525u);
                        uint2 _39786 = uint2(_25343, _25339 + (_25343 * 1664525u));
                        uint2 _25356 = _39786 ^ (_39786 >> uint2(16u));
                        uint _25358 = _25356.y;
                        uint _25362 = _25356.x + (_25358 * 1664525u);
                        uint2 _39787 = uint2(_25362, _25358 + (_25362 * 1664525u));
                        uint2 _25375 = _39787 ^ (_39787 >> uint2(16u));
                        uint2 _25389 = (uint2(_25232 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _25391 = _25389.y;
                        uint _25395 = _25389.x + (_25391 * 1664525u);
                        uint2 _39788 = uint2(_25395, _25391 + (_25395 * 1664525u));
                        uint2 _25408 = _39788 ^ (_39788 >> uint2(16u));
                        uint _25410 = _25408.y;
                        uint _25414 = _25408.x + (_25410 * 1664525u);
                        uint2 _39789 = uint2(_25414, _25410 + (_25414 * 1664525u));
                        uint2 _25427 = _39789 ^ (_39789 >> uint2(16u));
                        uint2 _25441 = (uint2(_25232 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _25443 = _25441.y;
                        uint _25447 = _25441.x + (_25443 * 1664525u);
                        uint2 _39790 = uint2(_25447, _25443 + (_25447 * 1664525u));
                        uint2 _25460 = _39790 ^ (_39790 >> uint2(16u));
                        uint _25462 = _25460.y;
                        uint _25466 = _25460.x + (_25462 * 1664525u);
                        uint2 _39791 = uint2(_25466, _25462 + (_25466 * 1664525u));
                        uint2 _25479 = _39791 ^ (_39791 >> uint2(16u));
                        float _25267 = _25240.x;
                        float2 _19933 = float2((_19781 * 0.800000011920928955078125) + (0.300000011920928955078125 * _5130._m0.z), _5130._m0.z * 0.3499999940395355224609375) + float2(91.0);
                        float2 _25499 = fract(_19933);
                        int2 _25502 = int2(floor(_19933));
                        float2 _25510 = (_25499 * _25499) * (float2(3.0) - (_25499 * 2.0));
                        uint2 _25555 = (uint2(_25502) * uint2(1664525u)) + uint2(1013904223u);
                        uint _25557 = _25555.y;
                        uint _25561 = _25555.x + (_25557 * 1664525u);
                        uint2 _39792 = uint2(_25561, _25557 + (_25561 * 1664525u));
                        uint2 _25574 = _39792 ^ (_39792 >> uint2(16u));
                        uint _25576 = _25574.y;
                        uint _25580 = _25574.x + (_25576 * 1664525u);
                        uint2 _39793 = uint2(_25580, _25576 + (_25580 * 1664525u));
                        uint2 _25593 = _39793 ^ (_39793 >> uint2(16u));
                        uint2 _25607 = (uint2(_25502 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _25609 = _25607.y;
                        uint _25613 = _25607.x + (_25609 * 1664525u);
                        uint2 _39794 = uint2(_25613, _25609 + (_25613 * 1664525u));
                        uint2 _25626 = _39794 ^ (_39794 >> uint2(16u));
                        uint _25628 = _25626.y;
                        uint _25632 = _25626.x + (_25628 * 1664525u);
                        uint2 _39795 = uint2(_25632, _25628 + (_25632 * 1664525u));
                        uint2 _25645 = _39795 ^ (_39795 >> uint2(16u));
                        uint2 _25659 = (uint2(_25502 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _25661 = _25659.y;
                        uint _25665 = _25659.x + (_25661 * 1664525u);
                        uint2 _39796 = uint2(_25665, _25661 + (_25665 * 1664525u));
                        uint2 _25678 = _39796 ^ (_39796 >> uint2(16u));
                        uint _25680 = _25678.y;
                        uint _25684 = _25678.x + (_25680 * 1664525u);
                        uint2 _39797 = uint2(_25684, _25680 + (_25684 * 1664525u));
                        uint2 _25697 = _39797 ^ (_39797 >> uint2(16u));
                        uint2 _25711 = (uint2(_25502 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _25713 = _25711.y;
                        uint _25717 = _25711.x + (_25713 * 1664525u);
                        uint2 _39798 = uint2(_25717, _25713 + (_25717 * 1664525u));
                        uint2 _25730 = _39798 ^ (_39798 >> uint2(16u));
                        uint _25732 = _25730.y;
                        uint _25736 = _25730.x + (_25732 * 1664525u);
                        uint2 _39799 = uint2(_25736, _25732 + (_25736 * 1664525u));
                        uint2 _25749 = _39799 ^ (_39799 >> uint2(16u));
                        float _25537 = _25510.x;
                        float2 _19947 = float2(_19781 * 2.099999904632568359375, _5130._m0.z * 1.2999999523162841796875) + float2(47.0);
                        float2 _25769 = fract(_19947);
                        int2 _25772 = int2(floor(_19947));
                        float2 _25780 = (_25769 * _25769) * (float2(3.0) - (_25769 * 2.0));
                        uint2 _25825 = (uint2(_25772) * uint2(1664525u)) + uint2(1013904223u);
                        uint _25827 = _25825.y;
                        uint _25831 = _25825.x + (_25827 * 1664525u);
                        uint2 _39800 = uint2(_25831, _25827 + (_25831 * 1664525u));
                        uint2 _25844 = _39800 ^ (_39800 >> uint2(16u));
                        uint _25846 = _25844.y;
                        uint _25850 = _25844.x + (_25846 * 1664525u);
                        uint2 _39801 = uint2(_25850, _25846 + (_25850 * 1664525u));
                        uint2 _25863 = _39801 ^ (_39801 >> uint2(16u));
                        uint2 _25877 = (uint2(_25772 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _25879 = _25877.y;
                        uint _25883 = _25877.x + (_25879 * 1664525u);
                        uint2 _39802 = uint2(_25883, _25879 + (_25883 * 1664525u));
                        uint2 _25896 = _39802 ^ (_39802 >> uint2(16u));
                        uint _25898 = _25896.y;
                        uint _25902 = _25896.x + (_25898 * 1664525u);
                        uint2 _39803 = uint2(_25902, _25898 + (_25902 * 1664525u));
                        uint2 _25915 = _39803 ^ (_39803 >> uint2(16u));
                        uint2 _25929 = (uint2(_25772 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _25931 = _25929.y;
                        uint _25935 = _25929.x + (_25931 * 1664525u);
                        uint2 _39804 = uint2(_25935, _25931 + (_25935 * 1664525u));
                        uint2 _25948 = _39804 ^ (_39804 >> uint2(16u));
                        uint _25950 = _25948.y;
                        uint _25954 = _25948.x + (_25950 * 1664525u);
                        uint2 _39805 = uint2(_25954, _25950 + (_25954 * 1664525u));
                        uint2 _25967 = _39805 ^ (_39805 >> uint2(16u));
                        uint2 _25981 = (uint2(_25772 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _25983 = _25981.y;
                        uint _25987 = _25981.x + (_25983 * 1664525u);
                        uint2 _39806 = uint2(_25987, _25983 + (_25987 * 1664525u));
                        uint2 _26000 = _39806 ^ (_39806 >> uint2(16u));
                        uint _26002 = _26000.y;
                        uint _26006 = _26000.x + (_26002 * 1664525u);
                        uint2 _39807 = uint2(_26006, _26002 + (_26006 * 1664525u));
                        uint2 _26019 = _39807 ^ (_39807 >> uint2(16u));
                        float _25807 = _25780.x;
                        float3 _19957 = ((float3(0.62000000476837158203125, 0.569999992847442626953125, 0.5) * (0.300000011920928955078125 + (1.5 * dot(mix(mix(_1207.sample(_1207Smplr, float2(_23762.x, (_23762.y + 1.0) / _23738), gradient2d(_23725 * _23776, _23727 * _23776)).xyz, _1207.sample(_1207Smplr, float2(_23832.x, (_23832.y + 1.0) / _23808), gradient2d(_23795 * _23846, _23797 * _23846)).xyz, _19804), _1207.sample(_1207Smplr, float2(_23902.x, (_23902.y + 1.0) / _23878), gradient2d(_23865 * _23916, _23867 * _23916)).xyz, _19810), float3(0.333000004291534423828125))))) * (0.64999997615814208984375 + (0.699999988079071044921875 * dot(mix(mix(_1207.sample(_1207Smplr, float2(_23972.x, (_23972.y + 1.0) / _23948), gradient2d(_23935 * _23986, _23937 * _23986)).xyz, _1207.sample(_1207Smplr, float2(_24042.x, (_24042.y + 1.0) / _24018), gradient2d(_24005 * _24056, _24007 * _24056)).xyz, _19804), _1207.sample(_1207Smplr, float2(_24112.x, (_24112.y + 1.0) / _24088), gradient2d(_24075 * _24126, _24077 * _24126)).xyz, _19810), float3(0.333000004291534423828125))))) * (1.0 - (0.5 * ((((smoothstep(0.0, 0.0500000007450580596923828125, _19896) * (1.0 - smoothstep(0.0500000007450580596923828125, 0.119999997317790985107421875, _19896))) * 0.550000011920928955078125) + (smoothstep(0.89999997615814208984375, 1.0, _19896) * 0.4000000059604644775390625)) * smoothstep(0.4000000059604644775390625, 0.62000000476837158203125, mix(mix(float((_25323.x ^ _25323.y) >> 8u) * 5.9604644775390625e-08, float((_25375.x ^ _25375.y) >> 8u) * 5.9604644775390625e-08, _25267), mix(float((_25427.x ^ _25427.y) >> 8u) * 5.9604644775390625e-08, float((_25479.x ^ _25479.y) >> 8u) * 5.9604644775390625e-08, _25267), _25240.y)))));
                        float _19962 = 0.550000011920928955078125 * fast::max(1.0 - smoothstep(0.0, 0.01200000010430812835693359375, abs(mix(mix(float((_25593.x ^ _25593.y) >> 8u) * 5.9604644775390625e-08, float((_25645.x ^ _25645.y) >> 8u) * 5.9604644775390625e-08, _25537), mix(float((_25697.x ^ _25697.y) >> 8u) * 5.9604644775390625e-08, float((_25749.x ^ _25749.y) >> 8u) * 5.9604644775390625e-08, _25537), _25510.y) - 0.5)), 0.60000002384185791015625 * (1.0 - smoothstep(0.0, 0.017999999225139617919921875, abs(mix(mix(float((_25863.x ^ _25863.y) >> 8u) * 5.9604644775390625e-08, float((_25915.x ^ _25915.y) >> 8u) * 5.9604644775390625e-08, _25807), mix(float((_25967.x ^ _25967.y) >> 8u) * 5.9604644775390625e-08, float((_26019.x ^ _26019.y) >> 8u) * 5.9604644775390625e-08, _25807), _25780.y) - 0.5))));
                        float _19967 = 0.4000000059604644775390625 * ((0.60000002384185791015625 * mix(mix(float((_24243.x ^ _24243.y) >> 8u) * 5.9604644775390625e-08, float((_24295.x ^ _24295.y) >> 8u) * 5.9604644775390625e-08, _24187), mix(float((_24347.x ^ _24347.y) >> 8u) * 5.9604644775390625e-08, float((_24399.x ^ _24399.y) >> 8u) * 5.9604644775390625e-08, _24187), _24160.y)) + (0.4000000059604644775390625 * mix(mix(float((_24513.x ^ _24513.y) >> 8u) * 5.9604644775390625e-08, float((_24565.x ^ _24565.y) >> 8u) * 5.9604644775390625e-08, _24457), mix(float((_24617.x ^ _24617.y) >> 8u) * 5.9604644775390625e-08, float((_24669.x ^ _24669.y) >> 8u) * 5.9604644775390625e-08, _24457), _24430.y)));
                        float _19984 = fast::max(fast::max(_37055, _19720 * 0.4000000059604644775390625), smoothstep(0.0500000007450580596923828125, 0.5, _19761));
                        if ((_19984 * _5130._m8.w) < 0.0040000001899898052215576171875)
                        {
                            out.m_5162 = float4(0.0);
                            break;
                        }
                        _37060 = float4(mix(mix(_37054, _21344 * float3(0.300000011920928955078125, 0.2700000107288360595703125, 0.189999997615814208984375), float3(_19720)), ((_19957 * (1.0 - _19962)) * (0.800000011920928955078125 + _19967)) / fast::max(_1083._m0.xyz, float3(0.0500000007450580596923828125)), float3(_19761)), _19984);
                    }
                    else
                    {
                        float4 _37038;
                        do
                        {
                            if ((_1083._m13 & 2048) == 2048)
                            {
                                _37038 = mix(_1207.sample(_1207Smplr, _37037), _1211.sample(_1211Smplr, _37037), float4(_1083._m20));
                                break;
                            }
                            _37038 = _1207.sample(_1207Smplr, _37037);
                            break;
                        } while(false);
                        _37060 = _37038;
                    }
                    _37059 = _37060;
                }
                _37058 = _37059;
            }
            float4 _5731 = _37058 * _5130._m8;
            float4 _37063;
            if (_382._m26 == 2)
            {
                float3 _37061;
                do
                {
                    int3 _26110 = clamp(int3(floor(((_5130._m0 - _382._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_382._m5._m3.xyz) - int3(1));
                    int _26137 = (((((_26110.z * int(_382._m5._m3.y)) + _26110.y) * int(_382._m5._m3.x)) + _26110.x) * 2) + 1;
                    if (_1397._m0[_26137] < 3)
                    {
                        _37061 = float3(0.0, 0.20000000298023223876953125, 1.0);
                        break;
                    }
                    else
                    {
                        if (_1397._m0[_26137] < 6)
                        {
                            _37061 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                            break;
                        }
                        else
                        {
                            if (_1397._m0[_26137] < 9)
                            {
                                _37061 = float3(1.0, 0.60000002384185791015625, 0.0);
                                break;
                            }
                        }
                    }
                    _37061 = float3(1.0, 0.100000001490116119384765625, 0.0);
                    break;
                } while(false);
                float3 _26059 = _37061 * (0.5 + dot(_5731.xyz, float3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625)));
                float4 _36666 = _5731;
                _36666.x = _26059.x;
                _36666.y = _26059.y;
                _36666.z = _26059.z;
                _37063 = _36666;
            }
            else
            {
                _37063 = _5731;
            }
            out.m_5162 = _37063;
            if ((_1083._m13 & 65536) == 65536)
            {
                float _26156 = _5387 - _382._m17;
                float _26158 = fast::clamp(_26156 * 0.0078125, 0.0, 1.0);
                float3 _37559;
                float3 _37560;
                float3 _37565;
                if (_26158 < 1.0)
                {
                    float4 _37487;
                    float3 _37488;
                    if ((_1083._m13 & 131072) == 131072)
                    {
                        float _26235 = powr(1.0 + _1083._m10, 4.0);
                        _37488 = fast::normalize(_5130._m3);
                        _37487 = float4(_37063.xyz * powr(8.0 / (_26235 + 2.0), 0.4545454680919647216796875), _26235);
                    }
                    else
                    {
                        float3 _26297 = float3(_37026, 1.0);
                        float3 _26308 = float3(_1083._m9, _1083._m9, 1.0);
                        float3 _26331 = float3(_37026, 2.0);
                        float4 _26332 = _1059.sample(_1059Smplr, _26331.xy, uint(rint(_26331.z)));
                        float2 _26353;
                        _26353.x = _1059.calculate_clamped_lod(_1059Smplr, _37026);
                        _26353.y = _1059.calculate_unclamped_lod(_1059Smplr, _37026);
                        float _26375 = powr(1.0 + (_1083._m10 * _26332.w), 4.0);
                        _37488 = fast::normalize(float3x3(_5130._m4, _5130._m5, _5130._m3) * (((_1059.sample(_1059Smplr, _26297.xy, uint(rint(_26297.z))).xyz * 2.0) - float3(1.0)) * _26308));
                        _37487 = float4(_26332.xyz, _26375 * fast::min(1.0 / (1.0 + (_26375 * ((1.0 / fast::clamp(length(((_1059.sample(_1059Smplr, _26297.xy, uint(rint(_26297.z)), level(0.0)).xyz * 2.0) - float3(1.0)) * _26308), 0.0, 1.0)) - 1.0))), 1.0 / (1.0 + (_26375 * ((1.0 / fast::clamp(length(((_1059.sample(_1059Smplr, _26297.xy, uint(rint(_26297.z)), level(fast::max(1.0, _26353.x))).xyz * 2.0) - float3(1.0)) * _26308), 0.0, 1.0)) - 1.0)))));
                    }
                    float3 _26431 = powr(fast::max(_37487.xyz, float3(0.0)), float3(2.2000000476837158203125));
                    float _26284 = _26431.x;
                    float4 _36673;
                    _36673.x = _26284;
                    float _26286 = _26431.y;
                    _36673.y = _26286;
                    float _26288 = _26431.z;
                    _36673.z = _26288;
                    float _26439 = fract(sin(dot(_5130._m0, float3(12.98980045318603515625, 78.233001708984375, 45.16400146484375))) * 43758.546875) * 6.28318500518798828125;
                    float _26170 = sin(_26439);
                    float _26172 = cos(_26439);
                    float3 _26554 = fast::normalize(_5130._m1);
                    float _26575 = 0.5 * _26554.z;
                    float4 _26613 = _1486.sample(_1486Smplr, _5130._m7);
                    float4 _26620 = _1486.sample(_1486Smplr, _5130._m7);
                    float _26585 = fast::max(0.25, _26613.y) * (1.0 - (_26620.x * _382._m16));
                    float3 _37490;
                    _37490 = float3(0.0);
                    for (int _37489 = 0; _37489 < _382._m27; )
                    {
                        float3 _26673 = (_382._m29[_37489]._m1.xyz * _382._m29[_37489]._m1.w) * _382._m13;
                        _37490 += (powr(fast::max(mix(float3(dot(_26673, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _26673, float3(_382._m14)), float3(0.0)), float3(2.2000000476837158203125)) * fast::max(_382._m29[_37489]._m0.z, 0.0));
                        _37489++;
                        continue;
                    }
                    float3 _26608 = (powr(fast::max((powr(float3(2.0) + _954.sample(_954Smplr, _26554, level(6.0)).xyz, float3(2.0)) * float3(_382._m12)) * _26585, float3(0.0)), float3(2.2000000476837158203125)) * mix(0.5, 1.0, 0.5 + _26575)) + (((_37490 * float3(0.1500000059604644775390625, 0.1599999964237213134765625, 0.0900000035762786865234375)) * powr(fast::max(float3(_26585), float3(0.0)), float3(2.2000000476837158203125))) * (0.5 - _26575));
                    float3 _37502;
                    float3 _37505;
                    if (_382._m23 == 0)
                    {
                        int3 _26714 = clamp(int3(floor(((_5130._m0 - _382._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_382._m5._m3.xyz) - int3(1));
                        int _26735 = ((((_26714.z * int(_382._m5._m3.y)) + _26714.y) * int(_382._m5._m3.x)) + _26714.x) * 2;
                        int _26741 = _26735 + 1;
                        float3 _37503;
                        float3 _37506;
                        _37506 = float3(0.0);
                        _37503 = float3(0.0);
                        float3 _38258;
                        float3 _38259;
                        for (int _37491 = 0; _37491 < _1397._m0[_26741]; _37506 = _38259, _37503 = _38258, _37491++)
                        {
                            int _26484 = _1397._m0[_26735] + _37491;
                            do
                            {
                                float3 _26781 = _4275._m1[_1414._m0[_26484]]._m0.xyz - _5130._m0;
                                float _26790 = fast::clamp(1.0 - (length(_26781) / _4275._m1[_1414._m0[_26484]]._m0.w), 0.0, 1.0);
                                if (_26790 <= 0.0)
                                {
                                    _38259 = _37506;
                                    _38258 = _37503;
                                    break;
                                }
                                float3 _26804 = fast::normalize(_382._m2 * float4(_26781, 0.0)).xyz;
                                bool _26815 = _1083._m13 != 0;
                                float _26819 = dot(_26804, _37488);
                                float _38074;
                                if ((((_1083._m7 & 112) != int(0u)) || ((_1083._m7 & 8) != int(0u))) || _26815)
                                {
                                    _38074 = abs(_26819);
                                }
                                else
                                {
                                    _38074 = fast::max(0.0, _26819);
                                }
                                if ((_26790 * _38074) <= 0.0)
                                {
                                    _38259 = _37506;
                                    _38258 = _37503;
                                    break;
                                }
                                float3 _26911 = (_4275._m1[_1414._m0[_26484]]._m1.xyz * _4275._m1[_1414._m0[_26484]]._m1.w) * _382._m13;
                                float3 _26924 = powr(fast::max(mix(float3(dot(_26911, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _26911, float3(_382._m14)) * _26790, float3(0.0)), float3(2.2000000476837158203125));
                                float _38132;
                                do
                                {
                                    if (_4275._m1[_1414._m0[_26484]]._m2.x < 0.0)
                                    {
                                        _38132 = 1.0;
                                        break;
                                    }
                                    float2 _26987 = float2(int2(_3396.get_width(), _3396.get_height()));
                                    float2 _26994 = _4275._m1[_1414._m0[_26484]]._m2 / _26987;
                                    float3 _27004 = _5130._m0 - _4275._m1[_1414._m0[_26484]]._m0.xyz;
                                    float _27016 = ((_4275._m1[_1414._m0[_26484]]._m0.w * 3.0) * (length(_27004) / _4275._m1[_1414._m0[_26484]]._m0.w)) * 0.004999999888241291046142578125;
                                    float3 _27038 = (_5130._m0 + ((_5130._m1 * _27016) * (1.0 - fast::max(dot(_5130._m1, fast::normalize(-_27004)), 0.0)))) - _4275._m1[_1414._m0[_26484]]._m0.xyz;
                                    float _27044 = length(_27038) / _4275._m1[_1414._m0[_26484]]._m0.w;
                                    float3 _27175 = abs(_27038);
                                    float _27177 = _27175.x;
                                    float _27179 = _27175.y;
                                    bool _27180 = _27177 >= _27179;
                                    bool _27188;
                                    if (_27180)
                                    {
                                        _27188 = _27177 >= _27175.z;
                                    }
                                    else
                                    {
                                        _27188 = _27180;
                                    }
                                    int _38077;
                                    if (_27188)
                                    {
                                        _38077 = (_27038.x > 0.0) ? 0 : 1;
                                    }
                                    else
                                    {
                                        bool _27214 = _27179 >= _27177;
                                        bool _27222;
                                        if (_27214)
                                        {
                                            _27222 = _27179 >= _27175.z;
                                        }
                                        else
                                        {
                                            _27222 = _27214;
                                        }
                                        int _38079;
                                        if (_27222)
                                        {
                                            _38079 = (_27038.y > 0.0) ? 2 : 3;
                                        }
                                        else
                                        {
                                            _38079 = (_27038.z > 0.0) ? 4 : 5;
                                        }
                                        _38077 = _38079;
                                    }
                                    float3 _38082;
                                    float3 _38087;
                                    if (_38077 == 0)
                                    {
                                        _38087 = float3(0.0, -1.0, 0.0);
                                        _38082 = float3(0.0, 0.0, -1.0);
                                    }
                                    else
                                    {
                                        float3 _38083;
                                        float3 _38088;
                                        if (_38077 == 1)
                                        {
                                            _38088 = float3(0.0, -1.0, 0.0);
                                            _38083 = float3(0.0, 0.0, 1.0);
                                        }
                                        else
                                        {
                                            float3 _38084;
                                            float3 _38089;
                                            if (_38077 == 2)
                                            {
                                                _38089 = float3(0.0, 0.0, 1.0);
                                                _38084 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                bool _27286 = _38077 == 3;
                                                float3 _38085;
                                                if (_27286)
                                                {
                                                    _38085 = float3(1.0, 0.0, 0.0);
                                                }
                                                else
                                                {
                                                    _38085 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_38077 == 4));
                                                }
                                                _38089 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_27286));
                                                _38084 = _38085;
                                            }
                                            _38088 = _38089;
                                            _38083 = _38084;
                                        }
                                        _38087 = _38088;
                                        _38082 = _38083;
                                    }
                                    float2 _27056 = float2(0.5) / _26987;
                                    float2 _27059 = _26994 + _27056;
                                    float2 _27065 = (_26994 + float2(0.03125)) - _27056;
                                    float _27072 = _26790 * fast::clamp(1.0 - (_5387 * 0.00048828125), 0.0, 1.0);
                                    int _38092;
                                    if (_27072 > 0.300000011920928955078125)
                                    {
                                        _38092 = 1;
                                    }
                                    else
                                    {
                                        _38092 = (_27072 > 0.100000001490116119384765625) ? 2 : 4;
                                    }
                                    int _27085 = max(1, (_382._m18 / _38092));
                                    float _38094;
                                    _38094 = 0.0;
                                    float _27159;
                                    for (int _38093 = 0; _38093 < _27085; _38094 = _27159, _38093++)
                                    {
                                        float3 _27131 = _27038 + (((_38082 * ((_26172 * _3661[_38093].x) - (_26170 * _3661[_38093].y))) - (_38087 * ((_26170 * _3661[_38093].x) + (_26172 * _3661[_38093].y)))) * _27016);
                                        float3 _27303 = abs(_27131);
                                        float _27305 = _27303.x;
                                        float _27307 = _27303.y;
                                        bool _27308 = _27305 >= _27307;
                                        bool _27316;
                                        if (_27308)
                                        {
                                            _27316 = _27305 >= _27303.z;
                                        }
                                        else
                                        {
                                            _27316 = _27308;
                                        }
                                        float _38095;
                                        float _38100;
                                        float _38105;
                                        int _38110;
                                        if (_27316)
                                        {
                                            bool _27322 = _27131.x > 0.0;
                                            float _38096;
                                            if (_27322)
                                            {
                                                _38096 = -_27131.z;
                                            }
                                            else
                                            {
                                                _38096 = _27131.z;
                                            }
                                            _38110 = _27322 ? 0 : 1;
                                            _38105 = _27305;
                                            _38100 = -_27131.y;
                                            _38095 = _38096;
                                        }
                                        else
                                        {
                                            bool _27342 = _27307 >= _27305;
                                            bool _27350;
                                            if (_27342)
                                            {
                                                _27350 = _27307 >= _27303.z;
                                            }
                                            else
                                            {
                                                _27350 = _27342;
                                            }
                                            float _38097;
                                            float _38102;
                                            float _38107;
                                            int _38112;
                                            if (_27350)
                                            {
                                                bool _27356 = _27131.y > 0.0;
                                                float _38103;
                                                if (_27356)
                                                {
                                                    _38103 = _27131.z;
                                                }
                                                else
                                                {
                                                    _38103 = -_27131.z;
                                                }
                                                _38112 = _27356 ? 2 : 3;
                                                _38107 = _27307;
                                                _38102 = _38103;
                                                _38097 = _27131.x;
                                            }
                                            else
                                            {
                                                bool _27374 = _27131.z > 0.0;
                                                float _38099;
                                                if (_27374)
                                                {
                                                    _38099 = _27131.x;
                                                }
                                                else
                                                {
                                                    _38099 = -_27131.x;
                                                }
                                                _38112 = _27374 ? 4 : 5;
                                                _38107 = _27303.z;
                                                _38102 = -_27131.y;
                                                _38097 = _38099;
                                            }
                                            _38110 = _38112;
                                            _38105 = _38107;
                                            _38100 = _38102;
                                            _38095 = _38097;
                                        }
                                        float2 _27399 = (float2(_38095, _38100) / float2(2.0 * _38105)) + float2(0.5);
                                        _27399.y = 1.0 - _27399.y;
                                        float3 _27155 = float3(fast::clamp(_26994 + (_27399 * float2(0.03125)), _27059, _27065), _27044);
                                        float _38115;
                                        do
                                        {
                                            if (_38110 == 0)
                                            {
                                                _38115 = _3396.sample_compare(_3396Smplr, _27155.xy, _27044);
                                                break;
                                            }
                                            else
                                            {
                                                if (_38110 == 1)
                                                {
                                                    _38115 = _3407.sample_compare(_3407Smplr, _27155.xy, _27044);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_38110 == 2)
                                                    {
                                                        _38115 = _3418.sample_compare(_3418Smplr, _27155.xy, _27044);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_38110 == 3)
                                                        {
                                                            _38115 = _3429.sample_compare(_3429Smplr, _27155.xy, _27044);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            if (_38110 == 4)
                                                            {
                                                                _38115 = _3440.sample_compare(_3440Smplr, _27155.xy, _27044);
                                                                break;
                                                            }
                                                            else
                                                            {
                                                                _38115 = _3447.sample_compare(_3447Smplr, _27155.xy, _27044);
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
                                        _27159 = _38094 + _38115;
                                    }
                                    _38132 = _38094 / float(_27085);
                                    break;
                                } while(false);
                                if (_38132 <= 0.0)
                                {
                                    _38259 = _37506;
                                    _38258 = _37503;
                                    break;
                                }
                                bool _26852 = !_26815;
                                bool _26858;
                                if (_26852)
                                {
                                    _26858 = _382._m19 != 0;
                                }
                                else
                                {
                                    _26858 = _26852;
                                }
                                float _38245;
                                if (_26858)
                                {
                                    float _38212;
                                    do
                                    {
                                        float3 _27493 = fast::normalize(float3(dot(_26804, _5130._m4), dot(_26804, _5130._m5), dot(_26804, _5130._m3)));
                                        float2 _27506 = ((_27493.xy / float2(fast::max(_27493.z, 0.100000001490116119384765625))) * _5970) * _5970;
                                        float _27512 = length(_27506) / exp2(_5392.y);
                                        float _27614 = fast::clamp((_27512 - 0.5) * 0.666666686534881591796875, 0.0, 1.0);
                                        if (_27614 <= 0.0)
                                        {
                                            _38212 = 1.0;
                                            break;
                                        }
                                        float3 _27621 = float3(_37026, 1.0);
                                        float4 _27623 = _1059.sample(_1059Smplr, _27621.xy, uint(rint(_27621.z)), level(_5392.y));
                                        float _27624 = _27623.w;
                                        float _27525 = 1.0 - _27624;
                                        float _27528 = _27614 * _27525;
                                        float _27545 = fast::clamp(ceil(((_27512 * _27528) * 2.0) * _382._m21), 1.0, 16.0 * _382._m21);
                                        float3 _27562 = float3((_27506 * _27528) * (float2(1.0) / float2(int3(_1059.get_width(), _1059.get_height(), _1059.get_array_size()).xy)), _27525) / float3(_27545);
                                        float _38207;
                                        float3 _38210;
                                        _38210 = float3(_37026, _27624);
                                        _38207 = 0.0;
                                        int _38206 = 0;
                                        for (;;)
                                        {
                                            bool _27574 = _38206 < int(_27545);
                                            bool _27580;
                                            if (_27574)
                                            {
                                                _27580 = (_38207 * 32.0) < 1.0;
                                            }
                                            else
                                            {
                                                _27580 = _27574;
                                            }
                                            if (_27580)
                                            {
                                                float3 _27584 = _38210 + _27562;
                                                float3 _27631 = float3(_27584.xy, 1.0);
                                                _38210 = _27584;
                                                _38207 = fast::max(_38207, _1059.sample(_1059Smplr, _27631.xy, uint(rint(_27631.z)), level(_5392.y)).w - _27584.z);
                                                _38206++;
                                                continue;
                                            }
                                            else
                                            {
                                                break;
                                            }
                                        }
                                        _38212 = fast::clamp(1.0 - (_38207 * 32.0), 0.0, 1.0);
                                        break;
                                    } while(false);
                                    float _26865 = _38132 * _38212;
                                    if (_26865 <= 0.0)
                                    {
                                        _38259 = _37506;
                                        _38258 = _37503;
                                        break;
                                    }
                                    _38245 = _26865;
                                }
                                else
                                {
                                    _38245 = _38132;
                                }
                                float3 _27653 = fast::normalize(_26804 + _5383);
                                float _27658 = fast::max(0.0, dot(_27653, _5383));
                                float _27695 = 1.0 - fast::clamp(_27658, 0.0, 1.0);
                                float _27698 = _27695 * _27695;
                                _38259 = _37506 + ((_26924 * _38074) * _38245);
                                _38258 = _37503 + (((_26924 * _38245) * (_36673.xyz + (fast::max(float3(0.0), float3(fast::clamp(50.0 * fast::max(_26284, fast::max(_26286, _26288)), 0.0, 1.0)) - _36673.xyz) * ((_27698 * _27698) * _27695)))) * (((((_37487.w + 2.0) * 0.125) * powr(fast::max(0.0, dot(_27653, _37488)), _37487.w)) / fast::max(_27658 * _27658, 0.0199999995529651641845703125)) * fast::max(0.0, _26819)));
                                break;
                            } while(false);
                        }
                        _37505 = _37506;
                        _37502 = _37503;
                    }
                    else
                    {
                        _37505 = float3(0.0);
                        _37502 = float3(0.0);
                    }
                    float3 _37501;
                    float3 _37504;
                    _37504 = _37505;
                    _37501 = _37502;
                    spvUnsafeArray<uint4, 4> _26452;
                    float3 _39236;
                    float3 _39237;
                    for (int _37492 = 0; _37492 < _4305._m0; _37504 = _39237, _37501 = _39236, _37492++)
                    {
                        _26452[0] = _4312._m1[0u];
                        _26452[1] = _4312._m1[1u];
                        _26452[2] = _4312._m1[2u];
                        _26452[3] = _4312._m1[3u];
                        if ((_26452[_37492 >> 7][(_37492 >> 5) & 3] & (1u << uint(_37492 & 31))) != 0u)
                        {
                            float3 _38041;
                            float3 _38042;
                            do
                            {
                                float3 _27767 = _4305._m1[_37492]._m0.xyz - _5130._m0;
                                float _27776 = fast::clamp(1.0 - (length(_27767) / _4305._m1[_37492]._m0.w), 0.0, 1.0);
                                if (_27776 <= 0.0)
                                {
                                    _38042 = _37504;
                                    _38041 = _37501;
                                    break;
                                }
                                float3 _27790 = fast::normalize(_382._m2 * float4(_27767, 0.0)).xyz;
                                bool _27801 = _1083._m13 != 0;
                                float _27805 = dot(_27790, _37488);
                                float _37857;
                                if ((((_1083._m7 & 112) != int(0u)) || ((_1083._m7 & 8) != int(0u))) || _27801)
                                {
                                    _37857 = abs(_27805);
                                }
                                else
                                {
                                    _37857 = fast::max(0.0, _27805);
                                }
                                if ((_27776 * _37857) <= 0.0)
                                {
                                    _38042 = _37504;
                                    _38041 = _37501;
                                    break;
                                }
                                float3 _27897 = (_4305._m1[_37492]._m1.xyz * _4305._m1[_37492]._m1.w) * _382._m13;
                                float3 _27910 = powr(fast::max(mix(float3(dot(_27897, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _27897, float3(_382._m14)) * _27776, float3(0.0)), float3(2.2000000476837158203125));
                                float _37915;
                                do
                                {
                                    if (_4305._m1[_37492]._m2.x < 0.0)
                                    {
                                        _37915 = 1.0;
                                        break;
                                    }
                                    float2 _27973 = float2(int2(_3396.get_width(), _3396.get_height()));
                                    float2 _27980 = _4305._m1[_37492]._m2 / _27973;
                                    float3 _27990 = _5130._m0 - _4305._m1[_37492]._m0.xyz;
                                    float _28002 = ((_4305._m1[_37492]._m0.w * 3.0) * (length(_27990) / _4305._m1[_37492]._m0.w)) * 0.004999999888241291046142578125;
                                    float3 _28024 = (_5130._m0 + ((_5130._m1 * _28002) * (1.0 - fast::max(dot(_5130._m1, fast::normalize(-_27990)), 0.0)))) - _4305._m1[_37492]._m0.xyz;
                                    float _28030 = length(_28024) / _4305._m1[_37492]._m0.w;
                                    float3 _28161 = abs(_28024);
                                    float _28163 = _28161.x;
                                    float _28165 = _28161.y;
                                    bool _28166 = _28163 >= _28165;
                                    bool _28174;
                                    if (_28166)
                                    {
                                        _28174 = _28163 >= _28161.z;
                                    }
                                    else
                                    {
                                        _28174 = _28166;
                                    }
                                    int _37860;
                                    if (_28174)
                                    {
                                        _37860 = (_28024.x > 0.0) ? 0 : 1;
                                    }
                                    else
                                    {
                                        bool _28200 = _28165 >= _28163;
                                        bool _28208;
                                        if (_28200)
                                        {
                                            _28208 = _28165 >= _28161.z;
                                        }
                                        else
                                        {
                                            _28208 = _28200;
                                        }
                                        int _37862;
                                        if (_28208)
                                        {
                                            _37862 = (_28024.y > 0.0) ? 2 : 3;
                                        }
                                        else
                                        {
                                            _37862 = (_28024.z > 0.0) ? 4 : 5;
                                        }
                                        _37860 = _37862;
                                    }
                                    float3 _37865;
                                    float3 _37870;
                                    if (_37860 == 0)
                                    {
                                        _37870 = float3(0.0, -1.0, 0.0);
                                        _37865 = float3(0.0, 0.0, -1.0);
                                    }
                                    else
                                    {
                                        float3 _37866;
                                        float3 _37871;
                                        if (_37860 == 1)
                                        {
                                            _37871 = float3(0.0, -1.0, 0.0);
                                            _37866 = float3(0.0, 0.0, 1.0);
                                        }
                                        else
                                        {
                                            float3 _37867;
                                            float3 _37872;
                                            if (_37860 == 2)
                                            {
                                                _37872 = float3(0.0, 0.0, 1.0);
                                                _37867 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                bool _28272 = _37860 == 3;
                                                float3 _37868;
                                                if (_28272)
                                                {
                                                    _37868 = float3(1.0, 0.0, 0.0);
                                                }
                                                else
                                                {
                                                    _37868 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_37860 == 4));
                                                }
                                                _37872 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_28272));
                                                _37867 = _37868;
                                            }
                                            _37871 = _37872;
                                            _37866 = _37867;
                                        }
                                        _37870 = _37871;
                                        _37865 = _37866;
                                    }
                                    float2 _28042 = float2(0.5) / _27973;
                                    float2 _28045 = _27980 + _28042;
                                    float2 _28051 = (_27980 + float2(0.03125)) - _28042;
                                    float _28058 = _27776 * fast::clamp(1.0 - (_5387 * 0.00048828125), 0.0, 1.0);
                                    int _37875;
                                    if (_28058 > 0.300000011920928955078125)
                                    {
                                        _37875 = 1;
                                    }
                                    else
                                    {
                                        _37875 = (_28058 > 0.100000001490116119384765625) ? 2 : 4;
                                    }
                                    int _28071 = max(1, (_382._m18 / _37875));
                                    float _37877;
                                    _37877 = 0.0;
                                    float _28145;
                                    for (int _37876 = 0; _37876 < _28071; _37877 = _28145, _37876++)
                                    {
                                        float3 _28117 = _28024 + (((_37865 * ((_26172 * _3661[_37876].x) - (_26170 * _3661[_37876].y))) - (_37870 * ((_26170 * _3661[_37876].x) + (_26172 * _3661[_37876].y)))) * _28002);
                                        float3 _28289 = abs(_28117);
                                        float _28291 = _28289.x;
                                        float _28293 = _28289.y;
                                        bool _28294 = _28291 >= _28293;
                                        bool _28302;
                                        if (_28294)
                                        {
                                            _28302 = _28291 >= _28289.z;
                                        }
                                        else
                                        {
                                            _28302 = _28294;
                                        }
                                        float _37878;
                                        float _37883;
                                        float _37888;
                                        int _37893;
                                        if (_28302)
                                        {
                                            bool _28308 = _28117.x > 0.0;
                                            float _37879;
                                            if (_28308)
                                            {
                                                _37879 = -_28117.z;
                                            }
                                            else
                                            {
                                                _37879 = _28117.z;
                                            }
                                            _37893 = _28308 ? 0 : 1;
                                            _37888 = _28291;
                                            _37883 = -_28117.y;
                                            _37878 = _37879;
                                        }
                                        else
                                        {
                                            bool _28328 = _28293 >= _28291;
                                            bool _28336;
                                            if (_28328)
                                            {
                                                _28336 = _28293 >= _28289.z;
                                            }
                                            else
                                            {
                                                _28336 = _28328;
                                            }
                                            float _37880;
                                            float _37885;
                                            float _37890;
                                            int _37895;
                                            if (_28336)
                                            {
                                                bool _28342 = _28117.y > 0.0;
                                                float _37886;
                                                if (_28342)
                                                {
                                                    _37886 = _28117.z;
                                                }
                                                else
                                                {
                                                    _37886 = -_28117.z;
                                                }
                                                _37895 = _28342 ? 2 : 3;
                                                _37890 = _28293;
                                                _37885 = _37886;
                                                _37880 = _28117.x;
                                            }
                                            else
                                            {
                                                bool _28360 = _28117.z > 0.0;
                                                float _37882;
                                                if (_28360)
                                                {
                                                    _37882 = _28117.x;
                                                }
                                                else
                                                {
                                                    _37882 = -_28117.x;
                                                }
                                                _37895 = _28360 ? 4 : 5;
                                                _37890 = _28289.z;
                                                _37885 = -_28117.y;
                                                _37880 = _37882;
                                            }
                                            _37893 = _37895;
                                            _37888 = _37890;
                                            _37883 = _37885;
                                            _37878 = _37880;
                                        }
                                        float2 _28385 = (float2(_37878, _37883) / float2(2.0 * _37888)) + float2(0.5);
                                        _28385.y = 1.0 - _28385.y;
                                        float3 _28141 = float3(fast::clamp(_27980 + (_28385 * float2(0.03125)), _28045, _28051), _28030);
                                        float _37898;
                                        do
                                        {
                                            if (_37893 == 0)
                                            {
                                                _37898 = _3396.sample_compare(_3396Smplr, _28141.xy, _28030);
                                                break;
                                            }
                                            else
                                            {
                                                if (_37893 == 1)
                                                {
                                                    _37898 = _3407.sample_compare(_3407Smplr, _28141.xy, _28030);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_37893 == 2)
                                                    {
                                                        _37898 = _3418.sample_compare(_3418Smplr, _28141.xy, _28030);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_37893 == 3)
                                                        {
                                                            _37898 = _3429.sample_compare(_3429Smplr, _28141.xy, _28030);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            if (_37893 == 4)
                                                            {
                                                                _37898 = _3440.sample_compare(_3440Smplr, _28141.xy, _28030);
                                                                break;
                                                            }
                                                            else
                                                            {
                                                                _37898 = _3447.sample_compare(_3447Smplr, _28141.xy, _28030);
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
                                        _28145 = _37877 + _37898;
                                    }
                                    _37915 = _37877 / float(_28071);
                                    break;
                                } while(false);
                                if (_37915 <= 0.0)
                                {
                                    _38042 = _37504;
                                    _38041 = _37501;
                                    break;
                                }
                                bool _27838 = !_27801;
                                bool _27844;
                                if (_27838)
                                {
                                    _27844 = _382._m19 != 0;
                                }
                                else
                                {
                                    _27844 = _27838;
                                }
                                float _38028;
                                if (_27844)
                                {
                                    float _37995;
                                    do
                                    {
                                        float3 _28479 = fast::normalize(float3(dot(_27790, _5130._m4), dot(_27790, _5130._m5), dot(_27790, _5130._m3)));
                                        float2 _28492 = ((_28479.xy / float2(fast::max(_28479.z, 0.100000001490116119384765625))) * _5970) * _5970;
                                        float _28498 = length(_28492) / exp2(_5392.y);
                                        float _28600 = fast::clamp((_28498 - 0.5) * 0.666666686534881591796875, 0.0, 1.0);
                                        if (_28600 <= 0.0)
                                        {
                                            _37995 = 1.0;
                                            break;
                                        }
                                        float3 _28607 = float3(_37026, 1.0);
                                        float4 _28609 = _1059.sample(_1059Smplr, _28607.xy, uint(rint(_28607.z)), level(_5392.y));
                                        float _28610 = _28609.w;
                                        float _28511 = 1.0 - _28610;
                                        float _28514 = _28600 * _28511;
                                        float _28531 = fast::clamp(ceil(((_28498 * _28514) * 2.0) * _382._m21), 1.0, 16.0 * _382._m21);
                                        float3 _28548 = float3((_28492 * _28514) * (float2(1.0) / float2(int3(_1059.get_width(), _1059.get_height(), _1059.get_array_size()).xy)), _28511) / float3(_28531);
                                        float _37990;
                                        float3 _37993;
                                        _37993 = float3(_37026, _28610);
                                        _37990 = 0.0;
                                        int _37989 = 0;
                                        for (;;)
                                        {
                                            bool _28560 = _37989 < int(_28531);
                                            bool _28566;
                                            if (_28560)
                                            {
                                                _28566 = (_37990 * 32.0) < 1.0;
                                            }
                                            else
                                            {
                                                _28566 = _28560;
                                            }
                                            if (_28566)
                                            {
                                                float3 _28570 = _37993 + _28548;
                                                float3 _28617 = float3(_28570.xy, 1.0);
                                                _37993 = _28570;
                                                _37990 = fast::max(_37990, _1059.sample(_1059Smplr, _28617.xy, uint(rint(_28617.z)), level(_5392.y)).w - _28570.z);
                                                _37989++;
                                                continue;
                                            }
                                            else
                                            {
                                                break;
                                            }
                                        }
                                        _37995 = fast::clamp(1.0 - (_37990 * 32.0), 0.0, 1.0);
                                        break;
                                    } while(false);
                                    float _27851 = _37915 * _37995;
                                    if (_27851 <= 0.0)
                                    {
                                        _38042 = _37504;
                                        _38041 = _37501;
                                        break;
                                    }
                                    _38028 = _27851;
                                }
                                else
                                {
                                    _38028 = _37915;
                                }
                                float3 _28639 = fast::normalize(_27790 + _5383);
                                float _28644 = fast::max(0.0, dot(_28639, _5383));
                                float _28681 = 1.0 - fast::clamp(_28644, 0.0, 1.0);
                                float _28684 = _28681 * _28681;
                                _38042 = _37504 + ((_27910 * _37857) * _38028);
                                _38041 = _37501 + (((_27910 * _38028) * (_36673.xyz + (fast::max(float3(0.0), float3(fast::clamp(50.0 * fast::max(_26284, fast::max(_26286, _26288)), 0.0, 1.0)) - _36673.xyz) * ((_28684 * _28684) * _28681)))) * (((((_37487.w + 2.0) * 0.125) * powr(fast::max(0.0, dot(_28639, _37488)), _37487.w)) / fast::max(_28644 * _28644, 0.0199999995529651641845703125)) * fast::max(0.0, _27805)));
                                break;
                            } while(false);
                            _39237 = _38042;
                            _39236 = _38041;
                        }
                        else
                        {
                            _39237 = _37504;
                            _39236 = _37501;
                        }
                    }
                    float3 _37555;
                    do
                    {
                        float4 _28800 = _1471.sample(_1471Smplr, _5130._m7);
                        float3 _28808 = ((_28800.xyz * 2.0) - float3(1.0)) * _382._m15;
                        float _28726 = length(_28808);
                        if (_28726 == 0.0)
                        {
                            _37555 = _37504;
                            break;
                        }
                        float _28752 = _28726 * ((dot(_5130._m3, fast::normalize(float3x3(_382._m2[0].xyz, _382._m2[1].xyz, _382._m2[2].xyz) * _28808)) < (-0.25)) ? 0.25 : 1.0);
                        if (_28752 == 0.0)
                        {
                            _37555 = _37504;
                            break;
                        }
                        float3 _28768 = (_5130._m0 * 0.0500000007450580596923828125) + float3(float(_382._m11) * 0.0005000000237487256526947021484375);
                        float3 _28823 = floor(_28768);
                        float3 _28826 = _28768 - _28823;
                        float3 _28834 = (_28826 * _28826) * (float3(3.0) - (_28826 * 2.0));
                        float3 _28908 = fract(_28823 * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _28917 = _28908 + float3(dot(_28908, _28908.yxz + float3(19.1900005340576171875)));
                        float _28919 = _28917.x;
                        float _28921 = _28917.y;
                        float _28924 = _28917.z;
                        float3 _28951 = fract((_28823 + float3(1.0, 0.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _28960 = _28951 + float3(dot(_28951, _28951.yxz + float3(19.1900005340576171875)));
                        float _28962 = _28960.x;
                        float _28964 = _28960.y;
                        float _28967 = _28960.z;
                        float _28848 = _28834.x;
                        float3 _28994 = fract((_28823 + float3(0.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _29003 = _28994 + float3(dot(_28994, _28994.yxz + float3(19.1900005340576171875)));
                        float _29005 = _29003.x;
                        float _29007 = _29003.y;
                        float _29010 = _29003.z;
                        float3 _29037 = fract((_28823 + float3(1.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _29046 = _29037 + float3(dot(_29037, _29037.yxz + float3(19.1900005340576171875)));
                        float _29048 = _29046.x;
                        float _29050 = _29046.y;
                        float _29053 = _29046.z;
                        float _28866 = _28834.z;
                        float3 _29080 = fract((_28823 + float3(0.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _29089 = _29080 + float3(dot(_29080, _29080.yxz + float3(19.1900005340576171875)));
                        float _29091 = _29089.x;
                        float _29093 = _29089.y;
                        float _29096 = _29089.z;
                        float3 _29123 = fract((_28823 + float3(1.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _29132 = _29123 + float3(dot(_29123, _29123.yxz + float3(19.1900005340576171875)));
                        float _29134 = _29132.x;
                        float _29136 = _29132.y;
                        float _29139 = _29132.z;
                        float3 _29166 = fract((_28823 + float3(0.0, 1.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _29175 = _29166 + float3(dot(_29166, _29166.yxz + float3(19.1900005340576171875)));
                        float _29177 = _29175.x;
                        float _29179 = _29175.y;
                        float _29182 = _29175.z;
                        float3 _29209 = fract((_28823 + float3(1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _29218 = _29209 + float3(dot(_29209, _29209.yxz + float3(19.1900005340576171875)));
                        float _29220 = _29218.x;
                        float _29222 = _29218.y;
                        float _29225 = _29218.z;
                        float _28903 = mix(mix(mix(dot(_28826, float3(-1.0) + (fract(float3((_28919 + _28921) * _28924, (_28919 + _28924) * _28921, (_28921 + _28924) * _28919)) * 2.0)), dot(_28826 - float3(1.0, 0.0, 0.0), float3(-1.0) + (fract(float3((_28962 + _28964) * _28967, (_28962 + _28967) * _28964, (_28964 + _28967) * _28962)) * 2.0)), _28848), mix(dot(_28826 - float3(0.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_29005 + _29007) * _29010, (_29005 + _29010) * _29007, (_29007 + _29010) * _29005)) * 2.0)), dot(_28826 - float3(1.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_29048 + _29050) * _29053, (_29048 + _29053) * _29050, (_29050 + _29053) * _29048)) * 2.0)), _28848), _28866), mix(mix(dot(_28826 - float3(0.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_29091 + _29093) * _29096, (_29091 + _29096) * _29093, (_29093 + _29096) * _29091)) * 2.0)), dot(_28826 - float3(1.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_29134 + _29136) * _29139, (_29134 + _29139) * _29136, (_29136 + _29139) * _29134)) * 2.0)), _28848), mix(dot(_28826 - float3(0.0, 1.0, 1.0), float3(-1.0) + (fract(float3((_29177 + _29179) * _29182, (_29177 + _29182) * _29179, (_29179 + _29182) * _29177)) * 2.0)), dot(_28826 - float3(1.0), float3(-1.0) + (fract(float3((_29220 + _29222) * _29225, (_29220 + _29225) * _29222, (_29222 + _29225) * _29220)) * 2.0)), _28848), _28866), _28834.y);
                        _37555 = _37504 + fast::max(float3(0.0), ((_26608 + _37504) * _28752) * fast::clamp(powr(1.019999980926513671875 - abs(_28903), 5.0), 0.0, 1.0));
                        break;
                    } while(false);
                    bool _29275 = (_1083._m7 & 112) != int(0u);
                    bool _29279 = (_1083._m7 & 8) != int(0u);
                    bool _29282 = _1083._m13 != 0;
                    float _29420 = 1.0 - fast::clamp(_26156 * 0.001953125, 0.0, 1.0);
                    float3 _37557;
                    float3 _37558;
                    _37558 = _37555;
                    _37557 = _37501;
                    float3 _39250;
                    float3 _39251;
                    float _39406;
                    float _37705;
                    for (int _37556 = 0; _37556 < _382._m27; _37705 = _39406, _37558 = _39251, _37557 = _39250, _37556++)
                    {
                        float3 _29304 = fast::normalize(_382._m2 * float4(_382._m29[_37556]._m0.xyz, 0.0)).xyz;
                        float _29308 = dot(_29304, _37488);
                        float _37673;
                        if ((_29275 || _29279) || _29282)
                        {
                            _37673 = abs(_29308);
                        }
                        else
                        {
                            _37673 = fast::max(0.0, _29308);
                        }
                        if (_37673 <= 0.0)
                        {
                            _39406 = _37705;
                            _39251 = _37558;
                            _39250 = _37557;
                            continue;
                        }
                        float _37749;
                        if (_382._m29[_37556]._m5 > 0.0)
                        {
                            float _29464 = mix(1.0, _2840.sample(_2840Smplr, (((_5130._m0.xy + (_382._m41.xy * (_382._m41.z - _5130._m0.z))) - _382._m40.xy) * _382._m40.zw), level(0.0)).x, _382._m29[_37556]._m5 * fast::clamp(1.0 - ((_5130._m0.z - _382._m41.z) * _382._m41.w), 0.0, 1.0));
                            if (_29464 <= 0.0)
                            {
                                _39406 = _37705;
                                _39251 = _37558;
                                _39250 = _37557;
                                continue;
                            }
                            _37749 = _29464;
                        }
                        else
                        {
                            _37749 = 1.0;
                        }
                        float _37700;
                        do
                        {
                            if (_382._m29[_37556]._m3 == 0)
                            {
                                _37700 = 1.0;
                                break;
                            }
                            float2 _29516 = float2(1.0) / float2(int3(_2956.get_width(), _2956.get_height(), _2956.get_array_size()).xy);
                            bool _37692;
                            float _37701;
                            int _37676 = 0;
                            for (;;)
                            {
                                if (_37676 < _382._m29[_37556]._m3)
                                {
                                    int _29599 = _37676 / 4;
                                    int _29601 = spvSMod(_37676, 4);
                                    float4 _29617 = _382._m29[_37556]._m7[_37676] * float4(_5130._m0 + (_26554 * _382._m29[_37556]._m2[_29599][_29601]), 1.0);
                                    float _29620 = _29617.x * 0.5;
                                    float _29621 = _29620 + 0.5;
                                    float _29624 = _29617.y * 0.5;
                                    float _29625 = 0.5 - _29624;
                                    float _29627 = _29617.z;
                                    float3 _29628 = float3(_29621, _29625, _29627);
                                    float _29644 = _29516.x * 2.0;
                                    float _29645 = fast::min(fast::min(_29621, _29625), fast::min(0.5 - _29620, _29624 + 0.5)) - _29644;
                                    if ((isunordered(_29645, 0.0) || _29645 < 0.0))
                                    {
                                        _37676++;
                                        continue;
                                    }
                                    float _29693 = float(_382._m29[_37556]._m4 + _37676);
                                    int _37677;
                                    float _37678;
                                    _37678 = 0.0;
                                    _37677 = -1;
                                    float _37699;
                                    for (; _37677 <= 1; _37678 = _37699, _37677++)
                                    {
                                        _37699 = _37678;
                                        for (int _37697 = -1; _37697 <= 1; )
                                        {
                                            float4 _29720 = float4(_29628.xy + (float2(float(_37677), float(_37697)) * _29516), _29693, _29627);
                                            _37699 += _2956.sample_compare(_2956Smplr, _29720.xy, uint(rint(_29720.z)), _29627);
                                            _37697++;
                                            continue;
                                        }
                                    }
                                    float _29734 = _37678 * 0.111111111938953399658203125;
                                    int _29665 = _37676 + 1;
                                    bool _29671 = _382._m29[_37556]._m6 > 0.0;
                                    float _37679;
                                    if ((_29665 == _382._m29[_37556]._m3) && _29671)
                                    {
                                        _37679 = mix(1.0, _29734, fast::clamp(_29645 / _382._m29[_37556]._m6, 0.0, 1.0));
                                    }
                                    else
                                    {
                                        _37679 = _29734;
                                    }
                                    float _29541 = _29645 * 10.0;
                                    bool _29543 = _29541 < 1.0;
                                    bool _29550;
                                    if (_29543)
                                    {
                                        _29550 = _29665 < _382._m29[_37556]._m3;
                                    }
                                    else
                                    {
                                        _29550 = _29543;
                                    }
                                    float _37689;
                                    if (_29550)
                                    {
                                        float4 _29759 = _382._m29[_37556]._m7[_29665] * float4(_5130._m0 + (_26554 * _382._m29[_37556]._m2[_29665 / 4][spvSMod(_29665, 4)]), 1.0);
                                        float _29762 = _29759.x * 0.5;
                                        float _29763 = _29762 + 0.5;
                                        float _29766 = _29759.y * 0.5;
                                        float _29767 = 0.5 - _29766;
                                        float _29769 = _29759.z;
                                        float3 _29770 = float3(_29763, _29767, _29769);
                                        float _29787 = fast::min(fast::min(_29763, _29767), fast::min(0.5 - _29762, _29766 + 0.5)) - _29644;
                                        float _37690;
                                        if (_29787 >= 0.0)
                                        {
                                            float _29835 = float(_382._m29[_37556]._m4 + _29665);
                                            int _37684;
                                            float _37685;
                                            _37685 = 0.0;
                                            _37684 = -1;
                                            float _37696;
                                            for (; _37684 <= 1; _37685 = _37696, _37684++)
                                            {
                                                _37696 = _37685;
                                                for (int _37694 = -1; _37694 <= 1; )
                                                {
                                                    float4 _29862 = float4(_29770.xy + (float2(float(_37684), float(_37694)) * _29516), _29835, _29769);
                                                    _37696 += _2956.sample_compare(_2956Smplr, _29862.xy, uint(rint(_29862.z)), _29769);
                                                    _37694++;
                                                    continue;
                                                }
                                            }
                                            float _29876 = _37685 * 0.111111111938953399658203125;
                                            float _37686;
                                            if (((_37676 + 2) == _382._m29[_37556]._m3) && _29671)
                                            {
                                                _37686 = mix(1.0, _29876, fast::clamp(_29787 / _382._m29[_37556]._m6, 0.0, 1.0));
                                            }
                                            else
                                            {
                                                _37686 = _29876;
                                            }
                                            _37690 = mix(_37686, _37679, _29541);
                                        }
                                        else
                                        {
                                            float _37691;
                                            if (_29671)
                                            {
                                                _37691 = mix(1.0, _37679, _29541);
                                            }
                                            else
                                            {
                                                _37691 = _37679;
                                            }
                                            _37690 = _37691;
                                        }
                                        _37689 = _37690;
                                    }
                                    else
                                    {
                                        _37689 = _37679;
                                    }
                                    _37701 = _37689;
                                    _37692 = true;
                                    break;
                                }
                                else
                                {
                                    _37701 = _37705;
                                    _37692 = false;
                                    break;
                                }
                            }
                            if (_37692)
                            {
                                _37700 = _37701;
                                break;
                            }
                            _37700 = 1.0;
                            break;
                        } while(false);
                        float _29350 = _37749 * _37700;
                        if (_29350 <= 0.0)
                        {
                            _39406 = _37700;
                            _39251 = _37558;
                            _39250 = _37557;
                            continue;
                        }
                        bool _29356 = !_29282;
                        bool _29362;
                        if (_29356)
                        {
                            _29362 = _382._m19 != 0;
                        }
                        else
                        {
                            _29362 = _29356;
                        }
                        bool _29368;
                        if (_29362)
                        {
                            _29368 = _5970 != 0.0;
                        }
                        else
                        {
                            _29368 = _29362;
                        }
                        float _37847;
                        if (_29368 && (_29420 > 0.0))
                        {
                            float _37802;
                            do
                            {
                                float3 _29914 = fast::normalize(float3(dot(_29304, _5130._m4), dot(_29304, _5130._m5), dot(_29304, _5130._m3)));
                                float2 _29927 = ((_29914.xy / float2(fast::max(_29914.z, 0.100000001490116119384765625))) * _5970) * _5970;
                                float _29933 = length(_29927) / exp2(_5392.y);
                                float _30035 = fast::clamp((_29933 - 0.5) * 0.666666686534881591796875, 0.0, 1.0);
                                if (_30035 <= 0.0)
                                {
                                    _37802 = 1.0;
                                    break;
                                }
                                float3 _30042 = float3(_37026, 1.0);
                                float4 _30044 = _1059.sample(_1059Smplr, _30042.xy, uint(rint(_30042.z)), level(_5392.y));
                                float _30045 = _30044.w;
                                float _29946 = 1.0 - _30045;
                                float _29949 = _30035 * _29946;
                                float _29966 = fast::clamp(ceil(((_29933 * _29949) * 2.0) * _382._m21), 1.0, 16.0 * _382._m21);
                                float3 _29983 = float3((_29927 * _29949) * (float2(1.0) / float2(int3(_1059.get_width(), _1059.get_height(), _1059.get_array_size()).xy)), _29946) / float3(_29966);
                                float _37797;
                                float3 _37800;
                                _37800 = float3(_37026, _30045);
                                _37797 = 0.0;
                                int _37796 = 0;
                                for (;;)
                                {
                                    bool _29995 = _37796 < int(_29966);
                                    bool _30001;
                                    if (_29995)
                                    {
                                        _30001 = (_37797 * 32.0) < 1.0;
                                    }
                                    else
                                    {
                                        _30001 = _29995;
                                    }
                                    if (_30001)
                                    {
                                        float3 _30005 = _37800 + _29983;
                                        float3 _30052 = float3(_30005.xy, 1.0);
                                        _37800 = _30005;
                                        _37797 = fast::max(_37797, _1059.sample(_1059Smplr, _30052.xy, uint(rint(_30052.z)), level(_5392.y)).w - _30005.z);
                                        _37796++;
                                        continue;
                                    }
                                    else
                                    {
                                        break;
                                    }
                                }
                                _37802 = fast::clamp(1.0 - (_37797 * 32.0), 0.0, 1.0);
                                break;
                            } while(false);
                            float _29380 = _29350 * mix(1.0, _37802, _29420);
                            if (_29380 <= 0.0)
                            {
                                _39406 = _37700;
                                _39251 = _37558;
                                _39250 = _37557;
                                continue;
                            }
                            _37847 = _29380;
                        }
                        else
                        {
                            _37847 = _29350;
                        }
                        float3 _30075 = (_382._m29[_37556]._m1.xyz * _382._m29[_37556]._m1.w) * _382._m13;
                        float3 _30088 = powr(fast::max(mix(float3(dot(_30075, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _30075, float3(_382._m14)), float3(0.0)), float3(2.2000000476837158203125));
                        float3 _30107 = fast::normalize(_29304 + _5383);
                        float _30112 = fast::max(0.0, dot(_30107, _5383));
                        float _30149 = 1.0 - fast::clamp(_30112, 0.0, 1.0);
                        float _30152 = _30149 * _30149;
                        _39406 = _37700;
                        _39251 = _37558 + ((_30088 * _37673) * _37847);
                        _39250 = _37557 + (((_30088 * _37847) * (_36673.xyz + (fast::max(float3(0.0), float3(fast::clamp(50.0 * fast::max(_26284, fast::max(_26286, _26288)), 0.0, 1.0)) - _36673.xyz) * ((_30152 * _30152) * _30149)))) * (((((_37487.w + 2.0) * 0.125) * powr(fast::max(0.0, dot(_30107, _37488)), _37487.w)) / fast::max(_30112 * _30112, 0.0199999995529651641845703125)) * fast::max(0.0, _29308)));
                    }
                    _37565 = _37557;
                    _37560 = _37558;
                    _37559 = _26608;
                }
                else
                {
                    _37565 = float3(0.0);
                    _37560 = float3(0.0);
                    _37559 = float3(0.0);
                }
                float3 _37574;
                float3 _37575;
                float3 _37576;
                if (_26158 > 0.0)
                {
                    float3 _26196 = float3(_26158);
                    bool _30200;
                    if (_5322)
                    {
                        _30200 = (_1083._m7 & 120) == 0;
                    }
                    else
                    {
                        _30200 = _5322;
                    }
                    float3 _30203 = fast::normalize(_5130._m1);
                    float3 _37562;
                    _37562 = float3(0.0);
                    float3 _39252;
                    for (int _37561 = 0; _37561 < _382._m27; _37562 = _39252, _37561++)
                    {
                        float _30216 = dot(_382._m29[_37561]._m0.xyz, _30203);
                        float _37651;
                        if (_30200)
                        {
                            _37651 = fast::max(0.0, _30216);
                        }
                        else
                        {
                            _37651 = abs(_30216);
                        }
                        if (_37651 <= 0.0)
                        {
                            _39252 = _37562;
                            continue;
                        }
                        float _37653;
                        if (_382._m29[_37561]._m5 > 0.0)
                        {
                            _37653 = mix(1.0, _2840.sample(_2840Smplr, (((_5130._m0.xy + (_382._m41.xy * (_382._m41.z - _5130._m0.z))) - _382._m40.xy) * _382._m40.zw), level(0.0)).x, _382._m29[_37561]._m5 * fast::clamp(1.0 - ((_5130._m0.z - _382._m41.z) * _382._m41.w), 0.0, 1.0));
                        }
                        else
                        {
                            _37653 = 1.0;
                        }
                        float _37666;
                        if (_37653 > 0.0)
                        {
                            float _37656;
                            do
                            {
                                int _30332 = _382._m29[_37561]._m3 - 1;
                                if (_30332 < 0)
                                {
                                    _37656 = 1.0;
                                    break;
                                }
                                float4 _30413 = _382._m29[_37561]._m7[_30332] * float4(_5130._m0 + (_30203 * _382._m29[_37561]._m2[_30332 / 4][spvSMod(_30332, 4)]), 1.0);
                                float _30416 = _30413.x * 0.5;
                                float _30417 = _30416 + 0.5;
                                float _30420 = _30413.y * 0.5;
                                float _30421 = 0.5 - _30420;
                                float _30423 = _30413.z;
                                float _30441 = fast::min(fast::min(_30417, _30421), fast::min(0.5 - _30416, _30420 + 0.5)) - ((float2(1.0) / float2(int3(_2956.get_width(), _2956.get_height(), _2956.get_array_size()).xy)).x * 2.0);
                                if ((isunordered(_30441, 0.0) || _30441 < 0.0))
                                {
                                    _37656 = 1.0;
                                    break;
                                }
                                float4 _30368 = float4(_30417, _30421, float(_382._m29[_37561]._m4 + _30332), _30423);
                                float _30370 = _2956.sample_compare(_2956Smplr, _30368.xy, uint(rint(_30368.z)), _30423);
                                float _37655;
                                if (_382._m29[_37561]._m6 > 0.0)
                                {
                                    _37655 = mix(1.0, _30370, fast::clamp(_30441 / _382._m29[_37561]._m6, 0.0, 1.0));
                                }
                                else
                                {
                                    _37655 = _30370;
                                }
                                _37656 = _37655;
                                break;
                            } while(false);
                            _37666 = _37653 * _37656;
                        }
                        else
                        {
                            _37666 = _37653;
                        }
                        float3 _30463 = (_382._m29[_37561]._m1.xyz * _382._m29[_37561]._m1.w) * _382._m13;
                        _39252 = _37562 + ((powr(fast::max(mix(float3(dot(_30463, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _30463, float3(_382._m14)), float3(0.0)), float3(2.2000000476837158203125)) * _37651) * _37666);
                    }
                    _37576 = mix(_37559, _5130._m9, _26196);
                    _37575 = mix(_37560, _5130._m10 + _37562, _26196);
                    _37574 = _37565 * (1.0 - _26158);
                }
                else
                {
                    _37576 = _37559;
                    _37575 = _37560;
                    _37574 = _37565;
                }
                float4 _5782 = out.m_5162;
                float3 _30497 = powr(fast::max((powr(fast::max(_5782.xyz, float3(0.0)), float3(2.2000000476837158203125)) * mix(float3(1.0), _37576 + _37575, float3(_1083._m18))) + (_37574 * _1083._m18), float3(0.0)), float3(0.4545454680919647216796875));
                out.m_5162.x = _30497.x;
                out.m_5162.y = _30497.y;
                out.m_5162.z = _30497.z;
            }
            if ((_1083._m13 & 262144) == 262144)
            {
                float4 _5807 = out.m_5162;
                float3 _5809 = _5807.xyz + (_37063.xyz * _1083._m19);
                out.m_5162.x = _5809.x;
                out.m_5162.y = _5809.y;
                out.m_5162.z = _5809.z;
            }
            float4 _5817 = out.m_5162;
            float4 _37649;
            do
            {
                float _30625 = _382._m6.w * _382._m34;
                float3 _30699 = transpose(float3x3(_382._m2[0].xyz, _382._m2[1].xyz, _382._m2[2].xyz)) * _382._m2[3].xyz;
                float3 _30700 = -_30699;
                float _30652 = _30700.z;
                float _30656 = fast::min(_30652, _5130._m0.z);
                float _30660 = fast::max(_30652, _5130._m0.z);
                float _30663 = _30660 - _30656;
                float _37626;
                if (_30663 > 1.0)
                {
                    _37626 = ((fast::min(_30660, _382._m35) - fast::min(_30656, _382._m35)) + (_382._m37 * (exp((-fast::max(fast::max(_30656, _382._m35) - _382._m35, 0.0)) / _382._m37) - exp((-fast::max(fast::max(_30660, _382._m35) - _382._m35, 0.0)) / _382._m37)))) / _30663;
                }
                else
                {
                    _37626 = exp((-fast::max((0.5 * (_30656 + _30660)) - _382._m35, 0.0)) / _382._m37);
                }
                float _30639 = _30625 * smoothstep(_382._m7.x, fast::max(_382._m7.y, _382._m7.x + 1.0), _5387 * mix(_37626, 1.0, _382._m36));
                float _37631;
                do
                {
                    if (_382._m6.w <= 0.0)
                    {
                        _37631 = 0.0;
                        break;
                    }
                    float _37627;
                    do
                    {
                        if (_382._m28.y <= 0.0)
                        {
                            _37627 = 0.0;
                            break;
                        }
                        _37627 = smoothstep(_382._m28.x, fast::max(_382._m28.y, _382._m28.x + 1.0), distance(_30700, _5130._m0));
                        break;
                    } while(false);
                    float _37630;
                    do
                    {
                        if (_382._m7.w <= 0.0)
                        {
                            _37630 = 0.0;
                            break;
                        }
                        float _37629;
                        _37629 = 0.0;
                        for (int _37628 = 0; _37628 < 16; )
                        {
                            float2 _30867 = mix(_30700.xy, _5130._m0.xy, float2((float(_37628) + 0.5) * 0.0625));
                            float2 _30878 = fast::min(_30867 - _382._m8.xy, _382._m8.zw - _30867);
                            _37629 += (1.0 - smoothstep(0.0, _382._m7.w, fast::min(_30878.x, _30878.y)));
                            _37628++;
                            continue;
                        }
                        _37630 = 1.0 - exp(-(((_37629 * 0.375) * distance(_30700.xy, _5130._m0.xy)) / _382._m7.w));
                        break;
                    } while(false);
                    _37631 = _382._m6.w * fast::max(_37627, _37630);
                    break;
                } while(false);
                float _37638;
                if ((_1083._m13 & 16777216) == 16777216)
                {
                    _37638 = 1.0 - smoothstep(_1083._m23, _1083._m24, _5387);
                }
                else
                {
                    _37638 = 1.0;
                }
                if ((_1083._m13 & 67108864) == 67108864)
                {
                    float3 _30539 = mix(_5817.xyz, _382._m6.xyz, float3(_30639));
                    float4 _36924;
                    _36924.x = _30539.x;
                    _36924.y = _30539.y;
                    _36924.z = _30539.z;
                    float3 _30918 = fast::normalize(_5130._m0 + _30699);
                    float4 _30952 = _954.sample(_954Smplr, float3(-_30918.x, _30918.yz));
                    float _30975 = fast::max(dot(_30918, _382._m31.xyz), 0.0);
                    float _30979 = 1.0 - abs(_30918.z);
                    float _37644;
                    do
                    {
                        if (_382._m7.z <= 0.0)
                        {
                            _37644 = 0.0;
                            break;
                        }
                        float3 _31034 = fast::normalize(_30918);
                        float _31036 = _31034.z;
                        float _37643;
                        if (_31036 > 0.0)
                        {
                            _37643 = fast::clamp((fast::max(_382._m35 - _30652, 0.0) + (_382._m37 * exp((-fast::max(fast::max(_30652, _382._m35) - _382._m35, 0.0)) / _382._m37))) / (_31036 * _382._m7.y), 0.0, 1.0);
                        }
                        else
                        {
                            _37643 = 1.0;
                        }
                        _37644 = (_30625 * (1.0 - smoothstep(0.0, _382._m7.z, _31036))) * mix(_37643, 1.0, _382._m36);
                        break;
                    } while(false);
                    _37649 = float4(mix(_36924.xyz, mix((_30952.xyz * _382._m30.xyz) + (_382._m33.xyz * ((((((_30975 * _30975) * _30975) * _30975) * _30979) * _30979) + (0.5 * powr(_30975, 64.0)))), _382._m6.xyz, float3(fast::max(_37644, _382._m6.w * _382._m30.w))), float3(_37631)), _5817.w * _37638);
                    break;
                }
                float4 _37650;
                if (_1083._m25 < 0.0)
                {
                    float3 _30576 = mix(_5817.xyz, _382._m6.xyz, float3(_30639));
                    float4 _36946 = _5817;
                    _36946.x = _30576.x;
                    _36946.y = _30576.y;
                    _36946.z = _30576.z;
                    float3 _31119 = fast::normalize(_5130._m0 + _30699);
                    float4 _31153 = _954.sample(_954Smplr, float3(-_31119.x, _31119.yz));
                    float _31176 = fast::max(dot(_31119, _382._m31.xyz), 0.0);
                    float _31180 = 1.0 - abs(_31119.z);
                    float _37640;
                    do
                    {
                        if (_382._m7.z <= 0.0)
                        {
                            _37640 = 0.0;
                            break;
                        }
                        float3 _31235 = fast::normalize(_31119);
                        float _31237 = _31235.z;
                        float _37639;
                        if (_31237 > 0.0)
                        {
                            _37639 = fast::clamp((fast::max(_382._m35 - _30652, 0.0) + (_382._m37 * exp((-fast::max(fast::max(_30652, _382._m35) - _382._m35, 0.0)) / _382._m37))) / (_31237 * _382._m7.y), 0.0, 1.0);
                        }
                        else
                        {
                            _37639 = 1.0;
                        }
                        _37640 = (_30625 * (1.0 - smoothstep(0.0, _382._m7.z, _31237))) * mix(_37639, 1.0, _382._m36);
                        break;
                    } while(false);
                    float3 _30589 = mix(_36946.xyz, mix((_31153.xyz * _382._m30.xyz) + (_382._m33.xyz * ((((((_31176 * _31176) * _31176) * _31176) * _31180) * _31180) + (0.5 * powr(_31176, 64.0)))), _382._m6.xyz, float3(fast::max(_37640, _382._m6.w * _382._m30.w))), float3(_37631));
                    float4 _36959 = _36946;
                    _36959.x = _30589.x;
                    _36959.y = _30589.y;
                    _36959.z = _30589.z;
                    _37650 = _36959;
                }
                else
                {
                    _37650 = mix(float4(_1083._m25, _1083._m25, _1083._m25, _1083._m26), _5817, float4(((1.0 - _30639) * (1.0 - _37631)) * _37638));
                }
                _37649 = _37650;
                break;
            } while(false);
            out.m_5162 = _37649;
        }
        if (_382._m26 == 1)
        {
            float3 _38611;
            do
            {
                int3 _31364 = clamp(int3(floor(((_5130._m0 - _382._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_382._m5._m3.xyz) - int3(1));
                int _31391 = (((((_31364.z * int(_382._m5._m3.y)) + _31364.y) * int(_382._m5._m3.x)) + _31364.x) * 2) + 1;
                if (_1397._m0[_31391] < 3)
                {
                    _38611 = float3(0.0, 0.20000000298023223876953125, 1.0);
                    break;
                }
                else
                {
                    if (_1397._m0[_31391] < 6)
                    {
                        _38611 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                        break;
                    }
                    else
                    {
                        if (_1397._m0[_31391] < 9)
                        {
                            _38611 = float3(1.0, 0.60000002384185791015625, 0.0);
                            break;
                        }
                    }
                }
                _38611 = float3(1.0, 0.100000001490116119384765625, 0.0);
                break;
            } while(false);
            out.m_5162.x = _38611.x;
            out.m_5162.y = _38611.y;
            out.m_5162.z = _38611.z;
        }
        break;
    } while(false);
    return out;
}


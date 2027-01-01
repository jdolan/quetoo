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

struct _374
{
    float4 _m0;
    float4 _m1;
    float4 _m2;
    float4 _m3;
};

struct _379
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

struct _381
{
    int4 _m0;
    float4x4 _m1;
    float4x4 _m2;
    float4x4 _m3;
    float4x4 _m4;
    _374 _m5;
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
    _379 _m29[2];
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

struct _1082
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

struct _1427
{
    int _m0[1];
};

struct _1444
{
    int _m0[1];
};

struct _4237
{
    float4 _m0;
    float4 _m1;
    float2 _m2;
};

struct _4239
{
    int _m0;
    _4237 _m1[1];
};

struct _4269
{
    int _m0;
    _4237 _m1[1];
};

struct _4276
{
    float4x4 _m0;
    uint4 _m1[4];
    int _m2;
    int _m3;
};

constant float _36646 = {};
constant float3 _36650 = {};
constant float4 _36660 = {};
constant float4 _39767 = {};

constant spvUnsafeArray<float2, 16> _3690 = spvUnsafeArray<float2, 16>({ float2(0.2770744860172271728515625, 0.69514548778533935546875), float2(-0.59327852725982666015625, -0.1203283965587615966796875), float2(0.449474990367889404296875, 0.246909797191619873046875), float2(-0.1460638940334320068359375, -0.5679666996002197265625), float2(0.64004981517791748046875, -0.407194793224334716796875), float2(-0.3631913959980010986328125, 0.79357779026031494140625), float2(0.124885700643062591552734375, -0.897523820400238037109375), float2(-0.7720317840576171875, 0.443845808506011962890625), float2(0.88518059253692626953125, 0.1653372943401336669921875), float2(-0.52380120754241943359375, -0.726029574871063232421875), float2(0.3642682135105133056640625, 0.596805393695831298828125), float2(-0.833170115947723388671875, -0.33283460140228271484375), float2(0.552725970745086669921875, -0.698580920696258544921875), float2(-0.24071229994297027587890625, 0.3153156936168670654296875), float2(0.72694051265716552734375, -0.14306400716304779052734375), float2(-0.64446747303009033203125, 0.64446747303009033203125) });

struct main0_out
{
    float4 m_5143 [[color(0)]];
    float m_5289 [[color(1)]];
};

struct main0_in
{
    float3 m_5111_m0 [[user(locn0)]];
    float3 m_5111_m1 [[user(locn1)]];
    float3 m_5111_m2 [[user(locn2)]];
    float3 m_5111_m3 [[user(locn3)]];
    float3 m_5111_m4 [[user(locn4)]];
    float3 m_5111_m5 [[user(locn5)]];
    float2 m_5111_m6 [[user(locn6)]];
    float3 m_5111_m7 [[user(locn7)]];
    float4 m_5111_m8 [[user(locn8)]];
    float3 m_5111_m9 [[user(locn9)]];
    float3 m_5111_m10 [[user(locn10)]];
    float m_5111_m11 [[user(locn11)]];
};

fragment main0_out main0(main0_in in [[stage_in]], constant _381& _383 [[buffer(0)]], constant _4276& _4278 [[buffer(1)]], constant _1082& _1084 [[buffer(2)]], const device _4239& _4241 [[buffer(3)]], const device _4269& _4271 [[buffer(4)]], const device _1427& _1429 [[buffer(5)]], const device _1444& _1446 [[buffer(6)]], texture2d_array<float> _1060 [[texture(0)]], depth2d<float> _3425 [[texture(1)]], depth2d<float> _3436 [[texture(2)]], depth2d<float> _3447 [[texture(3)]], depth2d<float> _3458 [[texture(4)]], depth2d<float> _3469 [[texture(5)]], depth2d<float> _3476 [[texture(6)]], texture3d<float> _1503 [[texture(7)]], texture3d<float> _1518 [[texture(8)]], texturecube<float> _955 [[texture(9)]], texture2d<float> _1239 [[texture(10)]], texture2d<float> _1243 [[texture(11)]], texture2d<float> _5108 [[texture(12)]], texture2d_array<float> _5345 [[texture(13)]], depth2d_array<float> _2985 [[texture(14)]], texture2d<float> _2869 [[texture(15)]], sampler _1060Smplr [[sampler(0)]], sampler _3425Smplr [[sampler(1)]], sampler _3436Smplr [[sampler(2)]], sampler _3447Smplr [[sampler(3)]], sampler _3458Smplr [[sampler(4)]], sampler _3469Smplr [[sampler(5)]], sampler _3476Smplr [[sampler(6)]], sampler _1503Smplr [[sampler(7)]], sampler _1518Smplr [[sampler(8)]], sampler _955Smplr [[sampler(9)]], sampler _1239Smplr [[sampler(10)]], sampler _1243Smplr [[sampler(11)]], sampler _5108Smplr [[sampler(12)]], sampler _5345Smplr [[sampler(13)]], sampler _2985Smplr [[sampler(14)]], sampler _2869Smplr [[sampler(15)]], float4 gl_FragCoord [[position]])
{
    main0_out out = {};
    _297 _5111 = {};
    _5111._m0 = in.m_5111_m0;
    _5111._m1 = in.m_5111_m1;
    _5111._m2 = in.m_5111_m2;
    _5111._m3 = in.m_5111_m3;
    _5111._m4 = in.m_5111_m4;
    _5111._m5 = in.m_5111_m5;
    _5111._m6 = in.m_5111_m6;
    _5111._m7 = in.m_5111_m7;
    _5111._m8 = in.m_5111_m8;
    _5111._m9 = in.m_5111_m9;
    _5111._m10 = in.m_5111_m10;
    _5111._m11 = in.m_5111_m11;
    do
    {
        out.m_5289 = gl_FragCoord.z;
        if (_383._m25 != 0)
        {
            out.m_5143 = float4(1.0);
            break;
        }
        bool _5303 = _1084._m14 == 0;
        bool _5311;
        if (_5303)
        {
            _5311 = (_1084._m7 & 24576) != 0;
        }
        else
        {
            _5311 = _5303;
        }
        bool _5318;
        if (_5311)
        {
            _5318 = (_1084._m7 & 112) == 0;
        }
        else
        {
            _5318 = _5311;
        }
        bool _5324;
        if (_5318)
        {
            _5324 = _4278._m2 >= 0;
        }
        else
        {
            _5324 = _5318;
        }
        if (_5324)
        {
            float2 _5335 = gl_FragCoord.xy / float2(_383._m0.zw);
            float2 _38944;
            if (_4278._m3 != 0)
            {
                float2 _32875 = _5335;
                _32875.x = 1.0 - _5335.x;
                _38944 = _32875;
            }
            else
            {
                _38944 = _5335;
            }
            float3 _5353 = float3(_38944, float(_4278._m2));
            out.m_5143 = float4(_5345.sample(_5345Smplr, _5353.xy, uint(rint(_5353.z))).xyz, 1.0);
            break;
        }
        float _5951;
        float3 _5364 = fast::normalize(-_5111._m2);
        float _5368 = length(_5111._m2);
        float2 _5373;
        _5373.x = _1060.calculate_clamped_lod(_1060Smplr, _5111._m6);
        _5373.y = _1060.calculate_unclamped_lod(_1060Smplr, _5111._m6);
        float2 _36698;
        do
        {
            _5951 = _1084._m12;
            if (_5951 == 0.0)
            {
                _36698 = _5111._m6;
                break;
            }
            float _6150 = 1.0 - fast::clamp((_5368 - _383._m17) * 0.001953125, 0.0, 1.0);
            if (_6150 <= 0.0)
            {
                _36698 = _5111._m6;
                break;
            }
            float3 _5983 = fast::normalize(_5364 * float3x3(_5111._m4, _5111._m5, _5111._m3));
            float2 _5996 = ((_5983.xy / float2(fast::max(_5983.z, 0.100000001490116119384765625))) * _5951) * _5951;
            float _6002 = length(_5996) / exp2(_5373.y);
            float _6006 = fast::clamp((_6002 - 0.5) * 0.666666686534881591796875, 0.0, 1.0) * _6150;
            if (_6006 <= 0.0)
            {
                _36698 = _5111._m6;
                break;
            }
            float _6026 = fast::clamp(ceil(((_6002 * _6006) * 2.0) * _383._m20), 1.0, 64.0 * _383._m20);
            float2 _6036 = (_5996 * _6006) * (float2(1.0) / float2(int3(_1060.get_width(), _1060.get_height(), _1060.get_array_size()).xy));
            float2 _6039 = _6036 / float2(_6026);
            float _6041 = 1.0 / _6026;
            float2 _6051 = _5111._m6 + (_6036 * (1.0 - _1084._m13));
            float3 _6175 = float3(_6051, 1.0);
            float _6168 = 1.0 - _1060.sample(_1060Smplr, _6175.xy, uint(rint(_6175.z)), level(_5373.y)).w;
            float _36684;
            float _36685;
            float _36688;
            float _36690;
            float2 _36694;
            float2 _36696;
            float2 _36696_copy;
            _36696 = _6051;
            _36694 = _6051;
            _36690 = 0.0;
            _36688 = _6168;
            _36685 = _6168;
            _36684 = 0.0;
            for (int _36683 = 0; (_36683 < int(_6026)) && (_36684 < _36685); )
            {
                float2 _6075 = _36696 - _6039;
                float3 _6193 = float3(_6075, 1.0);
                _36696_copy = _36696;
                _36696 = _6075;
                _36694 = _36696_copy;
                _36690 = _36684;
                _36688 = _36685;
                _36685 = 1.0 - _1060.sample(_1060Smplr, _6193.xy, uint(rint(_6193.z)), level(_5373.y)).w;
                _36684 += _6041;
                _36683++;
                continue;
            }
            float _36687;
            float _36689;
            float _36691;
            float _36692;
            float2 _36693;
            float2 _36695;
            _36695 = _36696;
            _36693 = _36694;
            _36692 = _36684;
            _36691 = _36685;
            _36689 = _36690;
            _36687 = _36688;
            for (int _36686 = 0; _36686 < _383._m22; )
            {
                float2 _6096 = _36693 + _36695;
                float2 _6097 = _6096 * 0.5;
                float _6100 = _36689 + _36692;
                float _6101 = _6100 * 0.5;
                float3 _6211 = float3(_6097, 1.0);
                float _6204 = 1.0 - _1060.sample(_1060Smplr, _6211.xy, uint(rint(_6211.z)), level(_5373.y)).w;
                bool _6108 = _6101 < _6204;
                bool2 _39769 = bool2(_6108);
                _36695 = select(_6097, _36695, _39769);
                _36693 = select(_36693, _6097, _39769);
                _36692 = _6108 ? _36692 : _6101;
                _36691 = _6108 ? _36691 : _6204;
                _36689 = _6108 ? _6101 : _36689;
                _36687 = _6108 ? _6204 : _36687;
                _36686++;
                continue;
            }
            float _6124 = _36687 - _36689;
            _36698 = mix(_36693, _36695, float2(fast::clamp(_6124 / fast::max(_6124 - (_36691 - _36692), 9.9999997473787516355514526367188e-06), 0.0, 1.0)));
            break;
        } while(false);
        if (_5303)
        {
            float3 _6221 = float3(_36698, 0.0);
            float4 _6222 = _1060.sample(_1060Smplr, _6221.xy, uint(rint(_6221.z)));
            float4 _38000;
            if (_383._m26 == 2)
            {
                float3 _37998;
                do
                {
                    int3 _6282 = clamp(int3(floor(((_5111._m0 - _383._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_383._m5._m3.xyz) - int3(1));
                    int _6309 = (((((_6282.z * int(_383._m5._m3.y)) + _6282.y) * int(_383._m5._m3.x)) + _6282.x) * 2) + 1;
                    if (_1429._m0[_6309] < 3)
                    {
                        _37998 = float3(0.0, 0.20000000298023223876953125, 1.0);
                        break;
                    }
                    else
                    {
                        if (_1429._m0[_6309] < 6)
                        {
                            _37998 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                            break;
                        }
                        else
                        {
                            if (_1429._m0[_6309] < 9)
                            {
                                _37998 = float3(1.0, 0.60000002384185791015625, 0.0);
                                break;
                            }
                        }
                    }
                    _37998 = float3(1.0, 0.100000001490116119384765625, 0.0);
                    break;
                } while(false);
                float3 _6231 = _37998 * (0.5 + dot(_6222.xyz, float3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625)));
                float4 _32881 = _6222;
                _32881.x = _6231.x;
                _32881.y = _6231.y;
                _32881.z = _6231.z;
                _38000 = _32881;
            }
            else
            {
                _38000 = _6222;
            }
            out.m_5143 = _38000;
            out.m_5143 *= _5111._m8;
            float _6328 = _5368 - _383._m17;
            float _6330 = fast::clamp(_6328 * 0.0078125, 0.0, 1.0);
            float3 _38112;
            float3 _38113;
            float3 _38118;
            float4 _38133;
            float3 _38137;
            if (_6330 < 1.0)
            {
                float4 _38040;
                float3 _38041;
                if ((_1084._m14 & 131072) == 131072)
                {
                    _38041 = fast::normalize(_5111._m3);
                    _38040 = float4(_38000.xyz, powr(1.0 + _1084._m11, 4.0));
                }
                else
                {
                    float3 _6462 = float3(_36698, 1.0);
                    float3 _6473 = float3(_1084._m9, _1084._m9, 1.0);
                    float3 _6498 = float3(_36698, 2.0);
                    float4 _6499 = _1060.sample(_1060Smplr, _6498.xy, uint(rint(_6498.z)));
                    float3 _6504 = _6499.xyz * _1084._m10;
                    float4 _32887;
                    _32887.x = _6504.x;
                    _32887.y = _6504.y;
                    _32887.z = _6504.z;
                    float2 _6531;
                    _6531.x = _1060.calculate_clamped_lod(_1060Smplr, _36698);
                    _6531.y = _1060.calculate_unclamped_lod(_1060Smplr, _36698);
                    float _6553 = powr(1.0 + (_1084._m11 * _6499.w), 4.0);
                    _38041 = fast::normalize(float3x3(_5111._m4, _5111._m5, _5111._m3) * (((_1060.sample(_1060Smplr, _6462.xy, uint(rint(_6462.z))).xyz * 2.0) - float3(1.0)) * _6473));
                    _38040 = float4(_32887.xyz * powr((_6553 + 8.0) / (powr(1.0 + _1084._m11, 4.0) + 8.0), 0.4545454680919647216796875), _6553 * fast::min(1.0 / (1.0 + (_6553 * ((1.0 / fast::clamp(length(((_1060.sample(_1060Smplr, _6462.xy, uint(rint(_6462.z)), level(0.0)).xyz * 2.0) - float3(1.0)) * _6473), 0.0, 1.0)) - 1.0))), 1.0 / (1.0 + (_6553 * ((1.0 / fast::clamp(length(((_1060.sample(_1060Smplr, _6462.xy, uint(rint(_6462.z)), level(fast::max(1.0, _6531.x))).xyz * 2.0) - float3(1.0)) * _6473), 0.0, 1.0)) - 1.0)))));
                }
                float3 _6624 = powr(fast::max(_38040.xyz, float3(0.0)), float3(2.2000000476837158203125));
                float4 _32902 = _38040;
                _32902.x = _6624.x;
                _32902.y = _6624.y;
                _32902.z = _6624.z;
                float _6632 = fract(sin(dot(_5111._m0, float3(12.98980045318603515625, 78.233001708984375, 45.16400146484375))) * 43758.546875) * 6.28318500518798828125;
                float _6342 = sin(_6632);
                float _6344 = cos(_6632);
                float3 _6747 = fast::normalize(_5111._m1);
                float _6768 = 0.5 * _6747.z;
                float4 _6806 = _1518.sample(_1518Smplr, _5111._m7);
                float4 _6813 = _1518.sample(_1518Smplr, _5111._m7);
                float _6778 = fast::max(0.25, _6806.y) * (1.0 - (_6813.x * _383._m16));
                float3 _38043;
                _38043 = float3(0.0);
                for (int _38042 = 0; _38042 < _383._m27; )
                {
                    float3 _6866 = (_383._m29[_38042]._m1.xyz * _383._m29[_38042]._m1.w) * _383._m13;
                    _38043 += (powr(fast::max(mix(float3(dot(_6866, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _6866, float3(_383._m14)), float3(0.0)), float3(2.2000000476837158203125)) * fast::max(_383._m29[_38042]._m0.z, 0.0));
                    _38042++;
                    continue;
                }
                float3 _6801 = (powr(fast::max((powr(float3(2.0) + _955.sample(_955Smplr, _6747, level(6.0)).xyz, float3(2.0)) * float3(_383._m12)) * _6778, float3(0.0)), float3(2.2000000476837158203125)) * mix(0.5, 1.0, 0.5 + _6768)) + (((_38043 * float3(0.1500000059604644775390625, 0.1599999964237213134765625, 0.0900000035762786865234375)) * powr(fast::max(float3(_6778), float3(0.0)), float3(2.2000000476837158203125))) * (0.5 - _6768));
                float3 _38055;
                float3 _38058;
                if (_383._m23 == 0)
                {
                    int3 _6907 = clamp(int3(floor(((_5111._m0 - _383._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_383._m5._m3.xyz) - int3(1));
                    int _6928 = ((((_6907.z * int(_383._m5._m3.y)) + _6907.y) * int(_383._m5._m3.x)) + _6907.x) * 2;
                    int _6934 = _6928 + 1;
                    float3 _38056;
                    float3 _38059;
                    _38059 = float3(0.0);
                    _38056 = float3(0.0);
                    float3 _38912;
                    float3 _38913;
                    for (int _38044 = 0; _38044 < _1429._m0[_6934]; _38059 = _38913, _38056 = _38912, _38044++)
                    {
                        int _6677 = _1429._m0[_6928] + _38044;
                        do
                        {
                            float3 _6974 = _4241._m1[_1446._m0[_6677]]._m0.xyz - _5111._m0;
                            float _6983 = fast::clamp(1.0 - (length(_6974) / _4241._m1[_1446._m0[_6677]]._m0.w), 0.0, 1.0);
                            if (_6983 <= 0.0)
                            {
                                _38913 = _38059;
                                _38912 = _38056;
                                break;
                            }
                            float3 _6997 = fast::normalize(_383._m2 * float4(_6974, 0.0)).xyz;
                            bool _7008 = _1084._m14 != 0;
                            float _7012 = dot(_6997, _38041);
                            float _38728;
                            if ((((_1084._m7 & 112) != int(0u)) || ((_1084._m7 & 8) != int(0u))) || _7008)
                            {
                                _38728 = abs(_7012);
                            }
                            else
                            {
                                _38728 = fast::max(0.0, _7012);
                            }
                            if ((_6983 * _38728) <= 0.0)
                            {
                                _38913 = _38059;
                                _38912 = _38056;
                                break;
                            }
                            float3 _7104 = (_4241._m1[_1446._m0[_6677]]._m1.xyz * _4241._m1[_1446._m0[_6677]]._m1.w) * _383._m13;
                            float3 _7117 = powr(fast::max(mix(float3(dot(_7104, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _7104, float3(_383._m14)) * _6983, float3(0.0)), float3(2.2000000476837158203125));
                            float _38786;
                            do
                            {
                                if (_4241._m1[_1446._m0[_6677]]._m2.x < 0.0)
                                {
                                    _38786 = 1.0;
                                    break;
                                }
                                float2 _7180 = float2(int2(_3425.get_width(), _3425.get_height()));
                                float2 _7187 = _4241._m1[_1446._m0[_6677]]._m2 / _7180;
                                float3 _7197 = _5111._m0 - _4241._m1[_1446._m0[_6677]]._m0.xyz;
                                float _7209 = ((_4241._m1[_1446._m0[_6677]]._m0.w * 3.0) * (length(_7197) / _4241._m1[_1446._m0[_6677]]._m0.w)) * 0.004999999888241291046142578125;
                                float3 _7231 = (_5111._m0 + ((_5111._m1 * _7209) * (1.0 - fast::max(dot(_5111._m1, fast::normalize(-_7197)), 0.0)))) - _4241._m1[_1446._m0[_6677]]._m0.xyz;
                                float _7237 = length(_7231) / _4241._m1[_1446._m0[_6677]]._m0.w;
                                float3 _7368 = abs(_7231);
                                float _7370 = _7368.x;
                                float _7372 = _7368.y;
                                bool _7373 = _7370 >= _7372;
                                bool _7381;
                                if (_7373)
                                {
                                    _7381 = _7370 >= _7368.z;
                                }
                                else
                                {
                                    _7381 = _7373;
                                }
                                int _38731;
                                if (_7381)
                                {
                                    _38731 = (_7231.x > 0.0) ? 0 : 1;
                                }
                                else
                                {
                                    bool _7407 = _7372 >= _7370;
                                    bool _7415;
                                    if (_7407)
                                    {
                                        _7415 = _7372 >= _7368.z;
                                    }
                                    else
                                    {
                                        _7415 = _7407;
                                    }
                                    int _38733;
                                    if (_7415)
                                    {
                                        _38733 = (_7231.y > 0.0) ? 2 : 3;
                                    }
                                    else
                                    {
                                        _38733 = (_7231.z > 0.0) ? 4 : 5;
                                    }
                                    _38731 = _38733;
                                }
                                float3 _38736;
                                float3 _38741;
                                if (_38731 == 0)
                                {
                                    _38741 = float3(0.0, -1.0, 0.0);
                                    _38736 = float3(0.0, 0.0, -1.0);
                                }
                                else
                                {
                                    float3 _38737;
                                    float3 _38742;
                                    if (_38731 == 1)
                                    {
                                        _38742 = float3(0.0, -1.0, 0.0);
                                        _38737 = float3(0.0, 0.0, 1.0);
                                    }
                                    else
                                    {
                                        float3 _38738;
                                        float3 _38743;
                                        if (_38731 == 2)
                                        {
                                            _38743 = float3(0.0, 0.0, 1.0);
                                            _38738 = float3(1.0, 0.0, 0.0);
                                        }
                                        else
                                        {
                                            bool _7479 = _38731 == 3;
                                            float3 _38739;
                                            if (_7479)
                                            {
                                                _38739 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                _38739 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_38731 == 4));
                                            }
                                            _38743 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_7479));
                                            _38738 = _38739;
                                        }
                                        _38742 = _38743;
                                        _38737 = _38738;
                                    }
                                    _38741 = _38742;
                                    _38736 = _38737;
                                }
                                float2 _7249 = float2(0.5) / _7180;
                                float2 _7252 = _7187 + _7249;
                                float2 _7258 = (_7187 + float2(0.03125)) - _7249;
                                float _7265 = _6983 * fast::clamp(1.0 - (_5368 * 0.00048828125), 0.0, 1.0);
                                int _38746;
                                if (_7265 > 0.300000011920928955078125)
                                {
                                    _38746 = 1;
                                }
                                else
                                {
                                    _38746 = (_7265 > 0.100000001490116119384765625) ? 2 : 4;
                                }
                                int _7278 = max(1, (_383._m18 / _38746));
                                float _38748;
                                _38748 = 0.0;
                                float _7352;
                                for (int _38747 = 0; _38747 < _7278; _38748 = _7352, _38747++)
                                {
                                    float3 _7324 = _7231 + (((_38736 * ((_6344 * _3690[_38747].x) - (_6342 * _3690[_38747].y))) - (_38741 * ((_6342 * _3690[_38747].x) + (_6344 * _3690[_38747].y)))) * _7209);
                                    float3 _7496 = abs(_7324);
                                    float _7498 = _7496.x;
                                    float _7500 = _7496.y;
                                    bool _7501 = _7498 >= _7500;
                                    bool _7509;
                                    if (_7501)
                                    {
                                        _7509 = _7498 >= _7496.z;
                                    }
                                    else
                                    {
                                        _7509 = _7501;
                                    }
                                    float _38749;
                                    float _38754;
                                    float _38759;
                                    int _38764;
                                    if (_7509)
                                    {
                                        bool _7515 = _7324.x > 0.0;
                                        float _38750;
                                        if (_7515)
                                        {
                                            _38750 = -_7324.z;
                                        }
                                        else
                                        {
                                            _38750 = _7324.z;
                                        }
                                        _38764 = _7515 ? 0 : 1;
                                        _38759 = _7498;
                                        _38754 = -_7324.y;
                                        _38749 = _38750;
                                    }
                                    else
                                    {
                                        bool _7535 = _7500 >= _7498;
                                        bool _7543;
                                        if (_7535)
                                        {
                                            _7543 = _7500 >= _7496.z;
                                        }
                                        else
                                        {
                                            _7543 = _7535;
                                        }
                                        float _38751;
                                        float _38756;
                                        float _38761;
                                        int _38766;
                                        if (_7543)
                                        {
                                            bool _7549 = _7324.y > 0.0;
                                            float _38757;
                                            if (_7549)
                                            {
                                                _38757 = _7324.z;
                                            }
                                            else
                                            {
                                                _38757 = -_7324.z;
                                            }
                                            _38766 = _7549 ? 2 : 3;
                                            _38761 = _7500;
                                            _38756 = _38757;
                                            _38751 = _7324.x;
                                        }
                                        else
                                        {
                                            bool _7567 = _7324.z > 0.0;
                                            float _38753;
                                            if (_7567)
                                            {
                                                _38753 = _7324.x;
                                            }
                                            else
                                            {
                                                _38753 = -_7324.x;
                                            }
                                            _38766 = _7567 ? 4 : 5;
                                            _38761 = _7496.z;
                                            _38756 = -_7324.y;
                                            _38751 = _38753;
                                        }
                                        _38764 = _38766;
                                        _38759 = _38761;
                                        _38754 = _38756;
                                        _38749 = _38751;
                                    }
                                    float2 _7592 = (float2(_38749, _38754) / float2(2.0 * _38759)) + float2(0.5);
                                    _7592.y = 1.0 - _7592.y;
                                    float3 _7348 = float3(fast::clamp(_7187 + (_7592 * float2(0.03125)), _7252, _7258), _7237);
                                    float _38769;
                                    do
                                    {
                                        if (_38764 == 0)
                                        {
                                            _38769 = _3425.sample_compare(_3425Smplr, _7348.xy, _7237);
                                            break;
                                        }
                                        else
                                        {
                                            if (_38764 == 1)
                                            {
                                                _38769 = _3436.sample_compare(_3436Smplr, _7348.xy, _7237);
                                                break;
                                            }
                                            else
                                            {
                                                if (_38764 == 2)
                                                {
                                                    _38769 = _3447.sample_compare(_3447Smplr, _7348.xy, _7237);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_38764 == 3)
                                                    {
                                                        _38769 = _3458.sample_compare(_3458Smplr, _7348.xy, _7237);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_38764 == 4)
                                                        {
                                                            _38769 = _3469.sample_compare(_3469Smplr, _7348.xy, _7237);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            _38769 = _3476.sample_compare(_3476Smplr, _7348.xy, _7237);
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
                                    _7352 = _38748 + _38769;
                                }
                                _38786 = _38748 / float(_7278);
                                break;
                            } while(false);
                            if (_38786 <= 0.0)
                            {
                                _38913 = _38059;
                                _38912 = _38056;
                                break;
                            }
                            bool _7045 = !_7008;
                            bool _7051;
                            if (_7045)
                            {
                                _7051 = _383._m19 != 0;
                            }
                            else
                            {
                                _7051 = _7045;
                            }
                            float _38899;
                            if (_7051)
                            {
                                float _38866;
                                do
                                {
                                    float3 _7686 = fast::normalize(float3(dot(_6997, _5111._m4), dot(_6997, _5111._m5), dot(_6997, _5111._m3)));
                                    float2 _7699 = ((_7686.xy / float2(fast::max(_7686.z, 0.100000001490116119384765625))) * _5951) * _5951;
                                    float _7705 = length(_7699) / exp2(_5373.y);
                                    float _7807 = fast::clamp((_7705 - 0.5) * 0.666666686534881591796875, 0.0, 1.0);
                                    if (_7807 <= 0.0)
                                    {
                                        _38866 = 1.0;
                                        break;
                                    }
                                    float3 _7814 = float3(_36698, 1.0);
                                    float4 _7816 = _1060.sample(_1060Smplr, _7814.xy, uint(rint(_7814.z)), level(_5373.y));
                                    float _7817 = _7816.w;
                                    float _7718 = 1.0 - _7817;
                                    float _7721 = _7807 * _7718;
                                    float _7738 = fast::clamp(ceil(((_7705 * _7721) * 2.0) * _383._m21), 1.0, 16.0 * _383._m21);
                                    float3 _7755 = float3((_7699 * _7721) * (float2(1.0) / float2(int3(_1060.get_width(), _1060.get_height(), _1060.get_array_size()).xy)), _7718) / float3(_7738);
                                    float _38861;
                                    float3 _38864;
                                    _38864 = float3(_36698, _7817);
                                    _38861 = 0.0;
                                    int _38860 = 0;
                                    for (;;)
                                    {
                                        bool _7767 = _38860 < int(_7738);
                                        bool _7773;
                                        if (_7767)
                                        {
                                            _7773 = (_38861 * 32.0) < 1.0;
                                        }
                                        else
                                        {
                                            _7773 = _7767;
                                        }
                                        if (_7773)
                                        {
                                            float3 _7777 = _38864 + _7755;
                                            float3 _7824 = float3(_7777.xy, 1.0);
                                            _38864 = _7777;
                                            _38861 = fast::max(_38861, _1060.sample(_1060Smplr, _7824.xy, uint(rint(_7824.z)), level(_5373.y)).w - _7777.z);
                                            _38860++;
                                            continue;
                                        }
                                        else
                                        {
                                            break;
                                        }
                                    }
                                    _38866 = fast::clamp(1.0 - (_38861 * 32.0), 0.0, 1.0);
                                    break;
                                } while(false);
                                float _7058 = _38786 * _38866;
                                if (_7058 <= 0.0)
                                {
                                    _38913 = _38059;
                                    _38912 = _38056;
                                    break;
                                }
                                _38899 = _7058;
                            }
                            else
                            {
                                _38899 = _38786;
                            }
                            _38913 = _38059 + ((_7117 * _38728) * _38899);
                            _38912 = _38056 + (((_7117 * _38899) * _32902.xyz) * powr(fast::max(0.0, dot(fast::normalize(_6997 + _5364), _38041)), _38040.w));
                            break;
                        } while(false);
                    }
                    _38058 = _38059;
                    _38055 = _38056;
                }
                else
                {
                    _38058 = float3(0.0);
                    _38055 = float3(0.0);
                }
                float3 _38054;
                float3 _38057;
                _38057 = _38058;
                _38054 = _38055;
                spvUnsafeArray<uint4, 4> _6645;
                float3 _39133;
                float3 _39134;
                for (int _38045 = 0; _38045 < _4271._m0; _38057 = _39134, _38054 = _39133, _38045++)
                {
                    _6645[0] = _4278._m1[0u];
                    _6645[1] = _4278._m1[1u];
                    _6645[2] = _4278._m1[2u];
                    _6645[3] = _4278._m1[3u];
                    if ((_6645[_38045 >> 7][(_38045 >> 5) & 3] & (1u << uint(_38045 & 31))) != 0u)
                    {
                        float3 _38695;
                        float3 _38696;
                        do
                        {
                            float3 _7900 = _4271._m1[_38045]._m0.xyz - _5111._m0;
                            float _7909 = fast::clamp(1.0 - (length(_7900) / _4271._m1[_38045]._m0.w), 0.0, 1.0);
                            if (_7909 <= 0.0)
                            {
                                _38696 = _38057;
                                _38695 = _38054;
                                break;
                            }
                            float3 _7923 = fast::normalize(_383._m2 * float4(_7900, 0.0)).xyz;
                            bool _7934 = _1084._m14 != 0;
                            float _7938 = dot(_7923, _38041);
                            float _38511;
                            if ((((_1084._m7 & 112) != int(0u)) || ((_1084._m7 & 8) != int(0u))) || _7934)
                            {
                                _38511 = abs(_7938);
                            }
                            else
                            {
                                _38511 = fast::max(0.0, _7938);
                            }
                            if ((_7909 * _38511) <= 0.0)
                            {
                                _38696 = _38057;
                                _38695 = _38054;
                                break;
                            }
                            float3 _8030 = (_4271._m1[_38045]._m1.xyz * _4271._m1[_38045]._m1.w) * _383._m13;
                            float3 _8043 = powr(fast::max(mix(float3(dot(_8030, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _8030, float3(_383._m14)) * _7909, float3(0.0)), float3(2.2000000476837158203125));
                            float _38569;
                            do
                            {
                                if (_4271._m1[_38045]._m2.x < 0.0)
                                {
                                    _38569 = 1.0;
                                    break;
                                }
                                float2 _8106 = float2(int2(_3425.get_width(), _3425.get_height()));
                                float2 _8113 = _4271._m1[_38045]._m2 / _8106;
                                float3 _8123 = _5111._m0 - _4271._m1[_38045]._m0.xyz;
                                float _8135 = ((_4271._m1[_38045]._m0.w * 3.0) * (length(_8123) / _4271._m1[_38045]._m0.w)) * 0.004999999888241291046142578125;
                                float3 _8157 = (_5111._m0 + ((_5111._m1 * _8135) * (1.0 - fast::max(dot(_5111._m1, fast::normalize(-_8123)), 0.0)))) - _4271._m1[_38045]._m0.xyz;
                                float _8163 = length(_8157) / _4271._m1[_38045]._m0.w;
                                float3 _8294 = abs(_8157);
                                float _8296 = _8294.x;
                                float _8298 = _8294.y;
                                bool _8299 = _8296 >= _8298;
                                bool _8307;
                                if (_8299)
                                {
                                    _8307 = _8296 >= _8294.z;
                                }
                                else
                                {
                                    _8307 = _8299;
                                }
                                int _38514;
                                if (_8307)
                                {
                                    _38514 = (_8157.x > 0.0) ? 0 : 1;
                                }
                                else
                                {
                                    bool _8333 = _8298 >= _8296;
                                    bool _8341;
                                    if (_8333)
                                    {
                                        _8341 = _8298 >= _8294.z;
                                    }
                                    else
                                    {
                                        _8341 = _8333;
                                    }
                                    int _38516;
                                    if (_8341)
                                    {
                                        _38516 = (_8157.y > 0.0) ? 2 : 3;
                                    }
                                    else
                                    {
                                        _38516 = (_8157.z > 0.0) ? 4 : 5;
                                    }
                                    _38514 = _38516;
                                }
                                float3 _38519;
                                float3 _38524;
                                if (_38514 == 0)
                                {
                                    _38524 = float3(0.0, -1.0, 0.0);
                                    _38519 = float3(0.0, 0.0, -1.0);
                                }
                                else
                                {
                                    float3 _38520;
                                    float3 _38525;
                                    if (_38514 == 1)
                                    {
                                        _38525 = float3(0.0, -1.0, 0.0);
                                        _38520 = float3(0.0, 0.0, 1.0);
                                    }
                                    else
                                    {
                                        float3 _38521;
                                        float3 _38526;
                                        if (_38514 == 2)
                                        {
                                            _38526 = float3(0.0, 0.0, 1.0);
                                            _38521 = float3(1.0, 0.0, 0.0);
                                        }
                                        else
                                        {
                                            bool _8405 = _38514 == 3;
                                            float3 _38522;
                                            if (_8405)
                                            {
                                                _38522 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                _38522 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_38514 == 4));
                                            }
                                            _38526 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_8405));
                                            _38521 = _38522;
                                        }
                                        _38525 = _38526;
                                        _38520 = _38521;
                                    }
                                    _38524 = _38525;
                                    _38519 = _38520;
                                }
                                float2 _8175 = float2(0.5) / _8106;
                                float2 _8178 = _8113 + _8175;
                                float2 _8184 = (_8113 + float2(0.03125)) - _8175;
                                float _8191 = _7909 * fast::clamp(1.0 - (_5368 * 0.00048828125), 0.0, 1.0);
                                int _38529;
                                if (_8191 > 0.300000011920928955078125)
                                {
                                    _38529 = 1;
                                }
                                else
                                {
                                    _38529 = (_8191 > 0.100000001490116119384765625) ? 2 : 4;
                                }
                                int _8204 = max(1, (_383._m18 / _38529));
                                float _38531;
                                _38531 = 0.0;
                                float _8278;
                                for (int _38530 = 0; _38530 < _8204; _38531 = _8278, _38530++)
                                {
                                    float3 _8250 = _8157 + (((_38519 * ((_6344 * _3690[_38530].x) - (_6342 * _3690[_38530].y))) - (_38524 * ((_6342 * _3690[_38530].x) + (_6344 * _3690[_38530].y)))) * _8135);
                                    float3 _8422 = abs(_8250);
                                    float _8424 = _8422.x;
                                    float _8426 = _8422.y;
                                    bool _8427 = _8424 >= _8426;
                                    bool _8435;
                                    if (_8427)
                                    {
                                        _8435 = _8424 >= _8422.z;
                                    }
                                    else
                                    {
                                        _8435 = _8427;
                                    }
                                    float _38532;
                                    float _38537;
                                    float _38542;
                                    int _38547;
                                    if (_8435)
                                    {
                                        bool _8441 = _8250.x > 0.0;
                                        float _38533;
                                        if (_8441)
                                        {
                                            _38533 = -_8250.z;
                                        }
                                        else
                                        {
                                            _38533 = _8250.z;
                                        }
                                        _38547 = _8441 ? 0 : 1;
                                        _38542 = _8424;
                                        _38537 = -_8250.y;
                                        _38532 = _38533;
                                    }
                                    else
                                    {
                                        bool _8461 = _8426 >= _8424;
                                        bool _8469;
                                        if (_8461)
                                        {
                                            _8469 = _8426 >= _8422.z;
                                        }
                                        else
                                        {
                                            _8469 = _8461;
                                        }
                                        float _38534;
                                        float _38539;
                                        float _38544;
                                        int _38549;
                                        if (_8469)
                                        {
                                            bool _8475 = _8250.y > 0.0;
                                            float _38540;
                                            if (_8475)
                                            {
                                                _38540 = _8250.z;
                                            }
                                            else
                                            {
                                                _38540 = -_8250.z;
                                            }
                                            _38549 = _8475 ? 2 : 3;
                                            _38544 = _8426;
                                            _38539 = _38540;
                                            _38534 = _8250.x;
                                        }
                                        else
                                        {
                                            bool _8493 = _8250.z > 0.0;
                                            float _38536;
                                            if (_8493)
                                            {
                                                _38536 = _8250.x;
                                            }
                                            else
                                            {
                                                _38536 = -_8250.x;
                                            }
                                            _38549 = _8493 ? 4 : 5;
                                            _38544 = _8422.z;
                                            _38539 = -_8250.y;
                                            _38534 = _38536;
                                        }
                                        _38547 = _38549;
                                        _38542 = _38544;
                                        _38537 = _38539;
                                        _38532 = _38534;
                                    }
                                    float2 _8518 = (float2(_38532, _38537) / float2(2.0 * _38542)) + float2(0.5);
                                    _8518.y = 1.0 - _8518.y;
                                    float3 _8274 = float3(fast::clamp(_8113 + (_8518 * float2(0.03125)), _8178, _8184), _8163);
                                    float _38552;
                                    do
                                    {
                                        if (_38547 == 0)
                                        {
                                            _38552 = _3425.sample_compare(_3425Smplr, _8274.xy, _8163);
                                            break;
                                        }
                                        else
                                        {
                                            if (_38547 == 1)
                                            {
                                                _38552 = _3436.sample_compare(_3436Smplr, _8274.xy, _8163);
                                                break;
                                            }
                                            else
                                            {
                                                if (_38547 == 2)
                                                {
                                                    _38552 = _3447.sample_compare(_3447Smplr, _8274.xy, _8163);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_38547 == 3)
                                                    {
                                                        _38552 = _3458.sample_compare(_3458Smplr, _8274.xy, _8163);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_38547 == 4)
                                                        {
                                                            _38552 = _3469.sample_compare(_3469Smplr, _8274.xy, _8163);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            _38552 = _3476.sample_compare(_3476Smplr, _8274.xy, _8163);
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
                                    _8278 = _38531 + _38552;
                                }
                                _38569 = _38531 / float(_8204);
                                break;
                            } while(false);
                            if (_38569 <= 0.0)
                            {
                                _38696 = _38057;
                                _38695 = _38054;
                                break;
                            }
                            bool _7971 = !_7934;
                            bool _7977;
                            if (_7971)
                            {
                                _7977 = _383._m19 != 0;
                            }
                            else
                            {
                                _7977 = _7971;
                            }
                            float _38682;
                            if (_7977)
                            {
                                float _38649;
                                do
                                {
                                    float3 _8612 = fast::normalize(float3(dot(_7923, _5111._m4), dot(_7923, _5111._m5), dot(_7923, _5111._m3)));
                                    float2 _8625 = ((_8612.xy / float2(fast::max(_8612.z, 0.100000001490116119384765625))) * _5951) * _5951;
                                    float _8631 = length(_8625) / exp2(_5373.y);
                                    float _8733 = fast::clamp((_8631 - 0.5) * 0.666666686534881591796875, 0.0, 1.0);
                                    if (_8733 <= 0.0)
                                    {
                                        _38649 = 1.0;
                                        break;
                                    }
                                    float3 _8740 = float3(_36698, 1.0);
                                    float4 _8742 = _1060.sample(_1060Smplr, _8740.xy, uint(rint(_8740.z)), level(_5373.y));
                                    float _8743 = _8742.w;
                                    float _8644 = 1.0 - _8743;
                                    float _8647 = _8733 * _8644;
                                    float _8664 = fast::clamp(ceil(((_8631 * _8647) * 2.0) * _383._m21), 1.0, 16.0 * _383._m21);
                                    float3 _8681 = float3((_8625 * _8647) * (float2(1.0) / float2(int3(_1060.get_width(), _1060.get_height(), _1060.get_array_size()).xy)), _8644) / float3(_8664);
                                    float _38644;
                                    float3 _38647;
                                    _38647 = float3(_36698, _8743);
                                    _38644 = 0.0;
                                    int _38643 = 0;
                                    for (;;)
                                    {
                                        bool _8693 = _38643 < int(_8664);
                                        bool _8699;
                                        if (_8693)
                                        {
                                            _8699 = (_38644 * 32.0) < 1.0;
                                        }
                                        else
                                        {
                                            _8699 = _8693;
                                        }
                                        if (_8699)
                                        {
                                            float3 _8703 = _38647 + _8681;
                                            float3 _8750 = float3(_8703.xy, 1.0);
                                            _38647 = _8703;
                                            _38644 = fast::max(_38644, _1060.sample(_1060Smplr, _8750.xy, uint(rint(_8750.z)), level(_5373.y)).w - _8703.z);
                                            _38643++;
                                            continue;
                                        }
                                        else
                                        {
                                            break;
                                        }
                                    }
                                    _38649 = fast::clamp(1.0 - (_38644 * 32.0), 0.0, 1.0);
                                    break;
                                } while(false);
                                float _7984 = _38569 * _38649;
                                if (_7984 <= 0.0)
                                {
                                    _38696 = _38057;
                                    _38695 = _38054;
                                    break;
                                }
                                _38682 = _7984;
                            }
                            else
                            {
                                _38682 = _38569;
                            }
                            _38696 = _38057 + ((_8043 * _38511) * _38682);
                            _38695 = _38054 + (((_8043 * _38682) * _32902.xyz) * powr(fast::max(0.0, dot(fast::normalize(_7923 + _5364), _38041)), _38040.w));
                            break;
                        } while(false);
                        _39134 = _38696;
                        _39133 = _38695;
                    }
                    else
                    {
                        _39134 = _38057;
                        _39133 = _38054;
                    }
                }
                float3 _38108;
                do
                {
                    float4 _8873 = _1503.sample(_1503Smplr, _5111._m7);
                    float3 _8881 = ((_8873.xyz * 2.0) - float3(1.0)) * _383._m15;
                    float _8799 = length(_8881);
                    if (_8799 == 0.0)
                    {
                        _38108 = _38057;
                        break;
                    }
                    float _8825 = _8799 * ((dot(_5111._m3, fast::normalize(float3x3(_383._m2[0].xyz, _383._m2[1].xyz, _383._m2[2].xyz) * _8881)) < (-0.25)) ? 0.25 : 1.0);
                    if (_8825 == 0.0)
                    {
                        _38108 = _38057;
                        break;
                    }
                    float3 _8841 = (_5111._m0 * 0.0500000007450580596923828125) + float3(float(_383._m11) * 0.0005000000237487256526947021484375);
                    float3 _8896 = floor(_8841);
                    float3 _8899 = _8841 - _8896;
                    float3 _8907 = (_8899 * _8899) * (float3(3.0) - (_8899 * 2.0));
                    float3 _8981 = fract(_8896 * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _8990 = _8981 + float3(dot(_8981, _8981.yxz + float3(19.1900005340576171875)));
                    float _8992 = _8990.x;
                    float _8994 = _8990.y;
                    float _8997 = _8990.z;
                    float3 _9024 = fract((_8896 + float3(1.0, 0.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _9033 = _9024 + float3(dot(_9024, _9024.yxz + float3(19.1900005340576171875)));
                    float _9035 = _9033.x;
                    float _9037 = _9033.y;
                    float _9040 = _9033.z;
                    float _8921 = _8907.x;
                    float3 _9067 = fract((_8896 + float3(0.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _9076 = _9067 + float3(dot(_9067, _9067.yxz + float3(19.1900005340576171875)));
                    float _9078 = _9076.x;
                    float _9080 = _9076.y;
                    float _9083 = _9076.z;
                    float3 _9110 = fract((_8896 + float3(1.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _9119 = _9110 + float3(dot(_9110, _9110.yxz + float3(19.1900005340576171875)));
                    float _9121 = _9119.x;
                    float _9123 = _9119.y;
                    float _9126 = _9119.z;
                    float _8939 = _8907.z;
                    float3 _9153 = fract((_8896 + float3(0.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _9162 = _9153 + float3(dot(_9153, _9153.yxz + float3(19.1900005340576171875)));
                    float _9164 = _9162.x;
                    float _9166 = _9162.y;
                    float _9169 = _9162.z;
                    float3 _9196 = fract((_8896 + float3(1.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _9205 = _9196 + float3(dot(_9196, _9196.yxz + float3(19.1900005340576171875)));
                    float _9207 = _9205.x;
                    float _9209 = _9205.y;
                    float _9212 = _9205.z;
                    float3 _9239 = fract((_8896 + float3(0.0, 1.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _9248 = _9239 + float3(dot(_9239, _9239.yxz + float3(19.1900005340576171875)));
                    float _9250 = _9248.x;
                    float _9252 = _9248.y;
                    float _9255 = _9248.z;
                    float3 _9282 = fract((_8896 + float3(1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _9291 = _9282 + float3(dot(_9282, _9282.yxz + float3(19.1900005340576171875)));
                    float _9293 = _9291.x;
                    float _9295 = _9291.y;
                    float _9298 = _9291.z;
                    float _8976 = mix(mix(mix(dot(_8899, float3(-1.0) + (fract(float3((_8992 + _8994) * _8997, (_8992 + _8997) * _8994, (_8994 + _8997) * _8992)) * 2.0)), dot(_8899 - float3(1.0, 0.0, 0.0), float3(-1.0) + (fract(float3((_9035 + _9037) * _9040, (_9035 + _9040) * _9037, (_9037 + _9040) * _9035)) * 2.0)), _8921), mix(dot(_8899 - float3(0.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_9078 + _9080) * _9083, (_9078 + _9083) * _9080, (_9080 + _9083) * _9078)) * 2.0)), dot(_8899 - float3(1.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_9121 + _9123) * _9126, (_9121 + _9126) * _9123, (_9123 + _9126) * _9121)) * 2.0)), _8921), _8939), mix(mix(dot(_8899 - float3(0.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_9164 + _9166) * _9169, (_9164 + _9169) * _9166, (_9166 + _9169) * _9164)) * 2.0)), dot(_8899 - float3(1.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_9207 + _9209) * _9212, (_9207 + _9212) * _9209, (_9209 + _9212) * _9207)) * 2.0)), _8921), mix(dot(_8899 - float3(0.0, 1.0, 1.0), float3(-1.0) + (fract(float3((_9250 + _9252) * _9255, (_9250 + _9255) * _9252, (_9252 + _9255) * _9250)) * 2.0)), dot(_8899 - float3(1.0), float3(-1.0) + (fract(float3((_9293 + _9295) * _9298, (_9293 + _9298) * _9295, (_9295 + _9298) * _9293)) * 2.0)), _8921), _8939), _8907.y);
                    _38108 = _38057 + fast::max(float3(0.0), ((_6801 + _38057) * _8825) * fast::clamp(powr(1.019999980926513671875 - abs(_8976), 5.0), 0.0, 1.0));
                    break;
                } while(false);
                bool _9348 = (_1084._m7 & 112) != int(0u);
                bool _9352 = (_1084._m7 & 8) != int(0u);
                bool _9355 = _1084._m14 != 0;
                float _9493 = 1.0 - fast::clamp(_6328 * 0.001953125, 0.0, 1.0);
                float3 _38110;
                float3 _38111;
                _38111 = _38108;
                _38110 = _38054;
                float3 _39147;
                float3 _39148;
                float _39311;
                float _38386;
                for (int _38109 = 0; _38109 < _383._m27; _38386 = _39311, _38111 = _39148, _38110 = _39147, _38109++)
                {
                    float3 _9377 = fast::normalize(_383._m2 * float4(_383._m29[_38109]._m0.xyz, 0.0)).xyz;
                    float _9381 = dot(_9377, _38041);
                    float _38354;
                    if ((_9348 || _9352) || _9355)
                    {
                        _38354 = abs(_9381);
                    }
                    else
                    {
                        _38354 = fast::max(0.0, _9381);
                    }
                    if (_38354 <= 0.0)
                    {
                        _39311 = _38386;
                        _39148 = _38111;
                        _39147 = _38110;
                        continue;
                    }
                    float _38403;
                    if (_383._m29[_38109]._m5 > 0.0)
                    {
                        float _9537 = mix(1.0, _2869.sample(_2869Smplr, (((_5111._m0.xy + (_383._m41.xy * (_383._m41.z - _5111._m0.z))) - _383._m40.xy) * _383._m40.zw), level(0.0)).x, _383._m29[_38109]._m5 * fast::clamp(1.0 - ((_5111._m0.z - _383._m41.z) * _383._m41.w), 0.0, 1.0));
                        if (_9537 <= 0.0)
                        {
                            _39311 = _38386;
                            _39148 = _38111;
                            _39147 = _38110;
                            continue;
                        }
                        _38403 = _9537;
                    }
                    else
                    {
                        _38403 = 1.0;
                    }
                    float _38381;
                    do
                    {
                        if (_383._m29[_38109]._m3 == 0)
                        {
                            _38381 = 1.0;
                            break;
                        }
                        float2 _9589 = float2(1.0) / float2(int3(_2985.get_width(), _2985.get_height(), _2985.get_array_size()).xy);
                        bool _38373;
                        float _38382;
                        int _38357 = 0;
                        for (;;)
                        {
                            if (_38357 < _383._m29[_38109]._m3)
                            {
                                int _9672 = _38357 / 4;
                                int _9674 = spvSMod(_38357, 4);
                                float4 _9690 = _383._m29[_38109]._m7[_38357] * float4(_5111._m0 + (_6747 * _383._m29[_38109]._m2[_9672][_9674]), 1.0);
                                float _9693 = _9690.x * 0.5;
                                float _9694 = _9693 + 0.5;
                                float _9697 = _9690.y * 0.5;
                                float _9698 = 0.5 - _9697;
                                float _9700 = _9690.z;
                                float3 _9701 = float3(_9694, _9698, _9700);
                                float _9717 = _9589.x * 2.0;
                                float _9718 = fast::min(fast::min(_9694, _9698), fast::min(0.5 - _9693, _9697 + 0.5)) - _9717;
                                if ((isunordered(_9718, 0.0) || _9718 < 0.0))
                                {
                                    _38357++;
                                    continue;
                                }
                                float _9766 = float(_383._m29[_38109]._m4 + _38357);
                                int _38358;
                                float _38359;
                                _38359 = 0.0;
                                _38358 = -1;
                                float _38380;
                                for (; _38358 <= 1; _38359 = _38380, _38358++)
                                {
                                    _38380 = _38359;
                                    for (int _38378 = -1; _38378 <= 1; )
                                    {
                                        float4 _9793 = float4(_9701.xy + (float2(float(_38358), float(_38378)) * _9589), _9766, _9700);
                                        _38380 += _2985.sample_compare(_2985Smplr, _9793.xy, uint(rint(_9793.z)), _9700);
                                        _38378++;
                                        continue;
                                    }
                                }
                                float _9807 = _38359 * 0.111111111938953399658203125;
                                int _9738 = _38357 + 1;
                                bool _9744 = _383._m29[_38109]._m6 > 0.0;
                                float _38360;
                                if ((_9738 == _383._m29[_38109]._m3) && _9744)
                                {
                                    _38360 = mix(1.0, _9807, fast::clamp(_9718 / _383._m29[_38109]._m6, 0.0, 1.0));
                                }
                                else
                                {
                                    _38360 = _9807;
                                }
                                float _9614 = _9718 * 10.0;
                                bool _9616 = _9614 < 1.0;
                                bool _9623;
                                if (_9616)
                                {
                                    _9623 = _9738 < _383._m29[_38109]._m3;
                                }
                                else
                                {
                                    _9623 = _9616;
                                }
                                float _38370;
                                if (_9623)
                                {
                                    float4 _9832 = _383._m29[_38109]._m7[_9738] * float4(_5111._m0 + (_6747 * _383._m29[_38109]._m2[_9738 / 4][spvSMod(_9738, 4)]), 1.0);
                                    float _9835 = _9832.x * 0.5;
                                    float _9836 = _9835 + 0.5;
                                    float _9839 = _9832.y * 0.5;
                                    float _9840 = 0.5 - _9839;
                                    float _9842 = _9832.z;
                                    float3 _9843 = float3(_9836, _9840, _9842);
                                    float _9860 = fast::min(fast::min(_9836, _9840), fast::min(0.5 - _9835, _9839 + 0.5)) - _9717;
                                    float _38371;
                                    if (_9860 >= 0.0)
                                    {
                                        float _9908 = float(_383._m29[_38109]._m4 + _9738);
                                        int _38365;
                                        float _38366;
                                        _38366 = 0.0;
                                        _38365 = -1;
                                        float _38377;
                                        for (; _38365 <= 1; _38366 = _38377, _38365++)
                                        {
                                            _38377 = _38366;
                                            for (int _38375 = -1; _38375 <= 1; )
                                            {
                                                float4 _9935 = float4(_9843.xy + (float2(float(_38365), float(_38375)) * _9589), _9908, _9842);
                                                _38377 += _2985.sample_compare(_2985Smplr, _9935.xy, uint(rint(_9935.z)), _9842);
                                                _38375++;
                                                continue;
                                            }
                                        }
                                        float _9949 = _38366 * 0.111111111938953399658203125;
                                        float _38367;
                                        if (((_38357 + 2) == _383._m29[_38109]._m3) && _9744)
                                        {
                                            _38367 = mix(1.0, _9949, fast::clamp(_9860 / _383._m29[_38109]._m6, 0.0, 1.0));
                                        }
                                        else
                                        {
                                            _38367 = _9949;
                                        }
                                        _38371 = mix(_38367, _38360, _9614);
                                    }
                                    else
                                    {
                                        float _38372;
                                        if (_9744)
                                        {
                                            _38372 = mix(1.0, _38360, _9614);
                                        }
                                        else
                                        {
                                            _38372 = _38360;
                                        }
                                        _38371 = _38372;
                                    }
                                    _38370 = _38371;
                                }
                                else
                                {
                                    _38370 = _38360;
                                }
                                _38382 = _38370;
                                _38373 = true;
                                break;
                            }
                            else
                            {
                                _38382 = _38386;
                                _38373 = false;
                                break;
                            }
                        }
                        if (_38373)
                        {
                            _38381 = _38382;
                            break;
                        }
                        _38381 = 1.0;
                        break;
                    } while(false);
                    float _9423 = _38403 * _38381;
                    if (_9423 <= 0.0)
                    {
                        _39311 = _38381;
                        _39148 = _38111;
                        _39147 = _38110;
                        continue;
                    }
                    bool _9429 = !_9355;
                    bool _9435;
                    if (_9429)
                    {
                        _9435 = _383._m19 != 0;
                    }
                    else
                    {
                        _9435 = _9429;
                    }
                    bool _9441;
                    if (_9435)
                    {
                        _9441 = _5951 != 0.0;
                    }
                    else
                    {
                        _9441 = _9435;
                    }
                    float _38501;
                    if (_9441 && (_9493 > 0.0))
                    {
                        float _38456;
                        do
                        {
                            float3 _9987 = fast::normalize(float3(dot(_9377, _5111._m4), dot(_9377, _5111._m5), dot(_9377, _5111._m3)));
                            float2 _10000 = ((_9987.xy / float2(fast::max(_9987.z, 0.100000001490116119384765625))) * _5951) * _5951;
                            float _10006 = length(_10000) / exp2(_5373.y);
                            float _10108 = fast::clamp((_10006 - 0.5) * 0.666666686534881591796875, 0.0, 1.0);
                            if (_10108 <= 0.0)
                            {
                                _38456 = 1.0;
                                break;
                            }
                            float3 _10115 = float3(_36698, 1.0);
                            float4 _10117 = _1060.sample(_1060Smplr, _10115.xy, uint(rint(_10115.z)), level(_5373.y));
                            float _10118 = _10117.w;
                            float _10019 = 1.0 - _10118;
                            float _10022 = _10108 * _10019;
                            float _10039 = fast::clamp(ceil(((_10006 * _10022) * 2.0) * _383._m21), 1.0, 16.0 * _383._m21);
                            float3 _10056 = float3((_10000 * _10022) * (float2(1.0) / float2(int3(_1060.get_width(), _1060.get_height(), _1060.get_array_size()).xy)), _10019) / float3(_10039);
                            float _38451;
                            float3 _38454;
                            _38454 = float3(_36698, _10118);
                            _38451 = 0.0;
                            int _38450 = 0;
                            for (;;)
                            {
                                bool _10068 = _38450 < int(_10039);
                                bool _10074;
                                if (_10068)
                                {
                                    _10074 = (_38451 * 32.0) < 1.0;
                                }
                                else
                                {
                                    _10074 = _10068;
                                }
                                if (_10074)
                                {
                                    float3 _10078 = _38454 + _10056;
                                    float3 _10125 = float3(_10078.xy, 1.0);
                                    _38454 = _10078;
                                    _38451 = fast::max(_38451, _1060.sample(_1060Smplr, _10125.xy, uint(rint(_10125.z)), level(_5373.y)).w - _10078.z);
                                    _38450++;
                                    continue;
                                }
                                else
                                {
                                    break;
                                }
                            }
                            _38456 = fast::clamp(1.0 - (_38451 * 32.0), 0.0, 1.0);
                            break;
                        } while(false);
                        float _9453 = _9423 * mix(1.0, _38456, _9493);
                        if (_9453 <= 0.0)
                        {
                            _39311 = _38381;
                            _39148 = _38111;
                            _39147 = _38110;
                            continue;
                        }
                        _38501 = _9453;
                    }
                    else
                    {
                        _38501 = _9423;
                    }
                    float3 _10148 = (_383._m29[_38109]._m1.xyz * _383._m29[_38109]._m1.w) * _383._m13;
                    float3 _10161 = powr(fast::max(mix(float3(dot(_10148, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _10148, float3(_383._m14)), float3(0.0)), float3(2.2000000476837158203125));
                    _39311 = _38381;
                    _39148 = _38111 + ((_10161 * _38354) * _38501);
                    _39147 = _38110 + (((_10161 * _38501) * _32902.xyz) * powr(fast::max(0.0, dot(fast::normalize(_9377 + _5364), _38041)), _38040.w));
                }
                _38137 = _38041;
                _38133 = _32902;
                _38118 = _38110;
                _38113 = _38111;
                _38112 = _6801;
            }
            else
            {
                _38137 = _36650;
                _38133 = _36660;
                _38118 = float3(0.0);
                _38113 = float3(0.0);
                _38112 = float3(0.0);
            }
            float3 _38127;
            float3 _38128;
            float3 _38129;
            if (_6330 > 0.0)
            {
                float3 _6368 = float3(_6330);
                bool _10213;
                if (_5303)
                {
                    _10213 = (_1084._m7 & 120) == 0;
                }
                else
                {
                    _10213 = _5303;
                }
                float3 _10216 = fast::normalize(_5111._m1);
                float3 _38115;
                _38115 = float3(0.0);
                float3 _39149;
                for (int _38114 = 0; _38114 < _383._m27; _38115 = _39149, _38114++)
                {
                    float _10229 = dot(_383._m29[_38114]._m0.xyz, _10216);
                    float _38332;
                    if (_10213)
                    {
                        _38332 = fast::max(0.0, _10229);
                    }
                    else
                    {
                        _38332 = abs(_10229);
                    }
                    if (_38332 <= 0.0)
                    {
                        _39149 = _38115;
                        continue;
                    }
                    float _38334;
                    if (_383._m29[_38114]._m5 > 0.0)
                    {
                        _38334 = mix(1.0, _2869.sample(_2869Smplr, (((_5111._m0.xy + (_383._m41.xy * (_383._m41.z - _5111._m0.z))) - _383._m40.xy) * _383._m40.zw), level(0.0)).x, _383._m29[_38114]._m5 * fast::clamp(1.0 - ((_5111._m0.z - _383._m41.z) * _383._m41.w), 0.0, 1.0));
                    }
                    else
                    {
                        _38334 = 1.0;
                    }
                    float _38347;
                    if (_38334 > 0.0)
                    {
                        float _38337;
                        do
                        {
                            int _10345 = _383._m29[_38114]._m3 - 1;
                            if (_10345 < 0)
                            {
                                _38337 = 1.0;
                                break;
                            }
                            float4 _10426 = _383._m29[_38114]._m7[_10345] * float4(_5111._m0 + (_10216 * _383._m29[_38114]._m2[_10345 / 4][spvSMod(_10345, 4)]), 1.0);
                            float _10429 = _10426.x * 0.5;
                            float _10430 = _10429 + 0.5;
                            float _10433 = _10426.y * 0.5;
                            float _10434 = 0.5 - _10433;
                            float _10436 = _10426.z;
                            float _10454 = fast::min(fast::min(_10430, _10434), fast::min(0.5 - _10429, _10433 + 0.5)) - ((float2(1.0) / float2(int3(_2985.get_width(), _2985.get_height(), _2985.get_array_size()).xy)).x * 2.0);
                            if ((isunordered(_10454, 0.0) || _10454 < 0.0))
                            {
                                _38337 = 1.0;
                                break;
                            }
                            float4 _10381 = float4(_10430, _10434, float(_383._m29[_38114]._m4 + _10345), _10436);
                            float _10383 = _2985.sample_compare(_2985Smplr, _10381.xy, uint(rint(_10381.z)), _10436);
                            float _38336;
                            if (_383._m29[_38114]._m6 > 0.0)
                            {
                                _38336 = mix(1.0, _10383, fast::clamp(_10454 / _383._m29[_38114]._m6, 0.0, 1.0));
                            }
                            else
                            {
                                _38336 = _10383;
                            }
                            _38337 = _38336;
                            break;
                        } while(false);
                        _38347 = _38334 * _38337;
                    }
                    else
                    {
                        _38347 = _38334;
                    }
                    float3 _10476 = (_383._m29[_38114]._m1.xyz * _383._m29[_38114]._m1.w) * _383._m13;
                    _39149 = _38115 + ((powr(fast::max(mix(float3(dot(_10476, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _10476, float3(_383._m14)), float3(0.0)), float3(2.2000000476837158203125)) * _38332) * _38347);
                }
                _38129 = mix(_38112, _5111._m9, _6368);
                _38128 = mix(_38113, _5111._m10 + _38115, _6368);
                _38127 = _38118 * (1.0 - _6330);
            }
            else
            {
                _38129 = _38112;
                _38128 = _38113;
                _38127 = _38118;
            }
            float3 _5429 = _38129 + _38128;
            float4 _5431 = out.m_5143;
            float3 _10510 = powr(fast::max((powr(fast::max(_5431.xyz, float3(0.0)), float3(2.2000000476837158203125)) * _5429) + _38127, float3(0.0)), float3(0.4545454680919647216796875));
            out.m_5143.x = _10510.x;
            out.m_5143.y = _10510.y;
            out.m_5143.z = _10510.z;
            if ((_1084._m7 & 65536) != int(0u))
            {
                float4 _10515 = _1518.sample(_1518Smplr, _5111._m7);
                float3 _38180;
                do
                {
                    float _10547 = 1.0 - _6330;
                    if (_10547 <= 0.0)
                    {
                        _38180 = out.m_5143.xyz;
                        break;
                    }
                    float3 _10558 = float3(_36698, 2.0);
                    float4 _10559 = _1060.sample(_1060Smplr, _10558.xy, uint(rint(_10558.z)));
                    float3x3 _10572 = transpose(float3x3(_383._m2[0].xyz, _383._m2[1].xyz, _383._m2[2].xyz));
                    float3 _10579 = _10572 * reflect(-_5364, _38137);
                    float _10661 = _10579.z;
                    float _10687 = fast::max(dot(_10579, _383._m31.xyz), 0.0);
                    float _10691 = 1.0 - abs(_10661);
                    float _38177;
                    do
                    {
                        if (_383._m7.z <= 0.0)
                        {
                            _38177 = 0.0;
                            break;
                        }
                        float3 _10746 = fast::normalize(_10579);
                        float _10748 = _10746.z;
                        float _38176;
                        if (_10748 > 0.0)
                        {
                            float3 _10812 = -(_10572 * _383._m2[3].xyz);
                            float _10752 = _10812.z;
                            _38176 = fast::clamp((fast::max(_383._m35 - _10752, 0.0) + (_383._m37 * exp((-fast::max(fast::max(_10752, _383._m35) - _383._m35, 0.0)) / _383._m37))) / (_10748 * _383._m7.y), 0.0, 1.0);
                        }
                        else
                        {
                            _38176 = 1.0;
                        }
                        _38177 = ((_383._m6.w * _383._m34) * (1.0 - smoothstep(0.0, _383._m7.z, _10748))) * mix(_38176, 1.0, _383._m36);
                        break;
                    } while(false);
                    float3 _38179;
                    _38179 = float3(0.0);
                    for (int _38178 = 0; _38178 < _383._m27; )
                    {
                        float3 _10876 = (_383._m29[_38178]._m1.xyz * _383._m29[_38178]._m1.w) * _383._m13;
                        _38179 += (powr(fast::max(mix(float3(dot(_10876, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _10876, float3(_383._m14)), float3(0.0)), float3(2.2000000476837158203125)) * fast::max(_383._m29[_38178]._m0.z, 0.0));
                        _38178++;
                        continue;
                    }
                    float3 _10596 = mix(_38179 * float3(0.1500000059604644775390625, 0.1599999964237213134765625, 0.0900000035762786865234375), powr(fast::max(mix((_955.sample(_955Smplr, float3(-_10579.x, _10579.y, _10661), level(fast::clamp(7.0 - log2(_38133.w + 1.0), 0.0, 6.0))).xyz * _383._m30.xyz) + (_383._m33.xyz * ((((((_10687 * _10687) * _10687) * _10687) * _10691) * _10691) + (0.5 * powr(_10687, 64.0)))), _383._m6.xyz, float3(fast::max(_38177, _383._m6.w * _383._m30.w))), float3(0.0)), float3(2.2000000476837158203125)), float3(smoothstep(-0.100000001490116119384765625, 0.100000001490116119384765625, _10661)));
                    float _10609 = 1.0 - fast::clamp(dot(_38137, _5364), 0.0, 1.0);
                    float _10612 = _10609 * _10609;
                    float3 _10617 = fast::clamp(powr(fast::max(_10559.xyz, float3(0.0)), float3(2.2000000476837158203125)) * 2.0, float3(0.0), float3(1.0));
                    _38180 = powr(fast::max(powr(fast::max(out.m_5143.xyz, float3(0.0)), float3(2.2000000476837158203125)) + (((((_10617 + ((float3(1.0) - _10617) * ((_10612 * _10612) * _10609))) * mix(float3(dot(_10596, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _10596, float3(0.1500000059604644775390625))) * powr(_10559.w, 4.0)) * (1.0 - (_10515.x * _383._m16))) * _10547), float3(0.0)), float3(0.4545454680919647216796875));
                    break;
                } while(false);
                out.m_5143.x = _38180.x;
                out.m_5143.y = _38180.y;
                out.m_5143.z = _38180.z;
            }
            float _10912 = _383._m6.w * _383._m34;
            float3 _10986 = transpose(float3x3(_383._m2[0].xyz, _383._m2[1].xyz, _383._m2[2].xyz)) * _383._m2[3].xyz;
            float3 _10987 = -_10986;
            float _10939 = _10987.z;
            float _10943 = fast::min(_10939, _5111._m0.z);
            float _10947 = fast::max(_10939, _5111._m0.z);
            float _10950 = _10947 - _10943;
            float _38186;
            if (_10950 > 1.0)
            {
                _38186 = ((fast::min(_10947, _383._m35) - fast::min(_10943, _383._m35)) + (_383._m37 * (exp((-fast::max(fast::max(_10943, _383._m35) - _383._m35, 0.0)) / _383._m37) - exp((-fast::max(fast::max(_10947, _383._m35) - _383._m35, 0.0)) / _383._m37)))) / _10950;
            }
            else
            {
                _38186 = exp((-fast::max((0.5 * (_10943 + _10947)) - _383._m35, 0.0)) / _383._m37);
            }
            float _10926 = _10912 * smoothstep(_383._m7.x, fast::max(_383._m7.y, _383._m7.x + 1.0), _5368 * mix(_38186, 1.0, _383._m36));
            float4 _5476 = out.m_5143;
            float3 _5482 = float3(_10926);
            float3 _5483 = mix(_5476.xyz, _383._m6.xyz, _5482);
            out.m_5143.x = _5483.x;
            out.m_5143.y = _5483.y;
            out.m_5143.z = _5483.z;
            float _38191;
            do
            {
                if (_383._m6.w <= 0.0)
                {
                    _38191 = 0.0;
                    break;
                }
                float _38187;
                do
                {
                    if (_383._m28.y <= 0.0)
                    {
                        _38187 = 0.0;
                        break;
                    }
                    _38187 = smoothstep(_383._m28.x, fast::max(_383._m28.y, _383._m28.x + 1.0), distance(_10987, _5111._m0));
                    break;
                } while(false);
                float _38190;
                do
                {
                    if (_383._m7.w <= 0.0)
                    {
                        _38190 = 0.0;
                        break;
                    }
                    float _38189;
                    _38189 = 0.0;
                    for (int _38188 = 0; _38188 < 16; )
                    {
                        float2 _11154 = mix(_10987.xy, _5111._m0.xy, float2((float(_38188) + 0.5) * 0.0625));
                        float2 _11165 = fast::min(_11154 - _383._m8.xy, _383._m8.zw - _11154);
                        _38189 += (1.0 - smoothstep(0.0, _383._m7.w, fast::min(_11165.x, _11165.y)));
                        _38188++;
                        continue;
                    }
                    _38190 = 1.0 - exp(-(((_38189 * 0.375) * distance(_10987.xy, _5111._m0.xy)) / _383._m7.w));
                    break;
                } while(false);
                _38191 = _383._m6.w * fast::max(_38187, _38190);
                break;
            } while(false);
            bool _5496 = _38191 > 0.0;
            if (_5496)
            {
                float4 _5499 = out.m_5143;
                float3 _11205 = fast::normalize(_5111._m0 + _10986);
                float4 _11239 = _955.sample(_955Smplr, float3(-_11205.x, _11205.yz));
                float _11262 = fast::max(dot(_11205, _383._m31.xyz), 0.0);
                float _11266 = 1.0 - abs(_11205.z);
                float _38193;
                do
                {
                    if (_383._m7.z <= 0.0)
                    {
                        _38193 = 0.0;
                        break;
                    }
                    float3 _11321 = fast::normalize(_11205);
                    float _11323 = _11321.z;
                    float _38192;
                    if (_11323 > 0.0)
                    {
                        _38192 = fast::clamp((fast::max(_383._m35 - _10939, 0.0) + (_383._m37 * exp((-fast::max(fast::max(_10939, _383._m35) - _383._m35, 0.0)) / _383._m37))) / (_11323 * _383._m7.y), 0.0, 1.0);
                    }
                    else
                    {
                        _38192 = 1.0;
                    }
                    _38193 = (_10912 * (1.0 - smoothstep(0.0, _383._m7.z, _11323))) * mix(_38192, 1.0, _383._m36);
                    break;
                } while(false);
                float3 _5507 = mix(_5499.xyz, mix((_11239.xyz * _383._m30.xyz) + (_383._m33.xyz * ((((((_11262 * _11262) * _11262) * _11262) * _11266) * _11266) + (0.5 * powr(_11262, 64.0)))), _383._m6.xyz, float3(fast::max(_38193, _383._m6.w * _383._m30.w))), float3(_38191));
                out.m_5143.x = _5507.x;
                out.m_5143.y = _5507.y;
                out.m_5143.z = _5507.z;
            }
            if (_1084._m31 != 0)
            {
                do
                {
                    float _11422 = (1.0 - _10926) * (1.0 - _38191);
                    for (int _38194 = 0; _38194 < 2; _38194++)
                    {
                        if ((_1084._m31 & (1 << _38194)) == 0)
                        {
                            continue;
                        }
                        float4 _11445 = _5108.sample(_5108Smplr, (_5111._m6 * _1084._m32[_38194].xy));
                        float _38329;
                        if (_1084._m32[_38194].w > 0.0)
                        {
                            _38329 = 1.0 - smoothstep(_1084._m32[_38194].z, _1084._m32[_38194].w, _5368);
                        }
                        else
                        {
                            _38329 = 1.0;
                        }
                        float4 _11471 = out.m_5143;
                        float3 _11473 = _11471.xyz * (float3(1.0) - ((_11445.xyz * _5111._m8.xyz) * (_11422 * _38329)));
                        out.m_5143.x = _11473.x;
                        out.m_5143.y = _11473.y;
                        out.m_5143.z = _11473.z;
                    }
                    if ((_1084._m31 & 4) == 0)
                    {
                        break;
                    }
                    bool _11492 = _1084._m25 > 0.0;
                    bool _11500;
                    if (_11492)
                    {
                        _11500 = _5368 >= _1084._m25;
                    }
                    else
                    {
                        _11500 = _11492;
                    }
                    if (_11500)
                    {
                        break;
                    }
                    float2 _11736 = float2(_5111._m0.x - _1084._m28, _1084._m29 - _5111._m0.y) * _1084._m30;
                    float2 _11740 = fast::clamp(_11736, float2(0.0), float2(1.0));
                    float2 _11748 = (_11740 * float2(int2(_1243.get_width(), _1243.get_height()))) - float2(0.5);
                    int2 _11751 = int2(floor(_11748));
                    float2 _11753 = fract(_11748);
                    float4 _12458 = _1243.read(uint2(clamp(_11751, int2(0), int2(_1243.get_width(), _1243.get_height()) - int2(1))), 0);
                    float _12461 = _12458.z * 255.0;
                    bool _12462 = _12461 > 254.5;
                    bool _12469;
                    if (_12462)
                    {
                        _12469 = (_12458.x * 255.0) < 254.5;
                    }
                    else
                    {
                        _12469 = _12462;
                    }
                    float _38204;
                    if (_12469)
                    {
                        _38204 = _12458.x * 255.0;
                    }
                    else
                    {
                        _38204 = _12461;
                    }
                    float4 _38205;
                    if (_12469)
                    {
                        _38205 = float4(0.0, 0.0, 0.0, _12458.w);
                    }
                    else
                    {
                        _38205 = _12458;
                    }
                    float4 _12509 = _1243.read(uint2(clamp(_11751 + int2(1, 0), int2(0), int2(_1243.get_width(), _1243.get_height()) - int2(1))), 0);
                    float _12512 = _12509.z * 255.0;
                    bool _12513 = _12512 > 254.5;
                    bool _12520;
                    if (_12513)
                    {
                        _12520 = (_12509.x * 255.0) < 254.5;
                    }
                    else
                    {
                        _12520 = _12513;
                    }
                    float _38206;
                    if (_12520)
                    {
                        _38206 = _12509.x * 255.0;
                    }
                    else
                    {
                        _38206 = _12512;
                    }
                    float4 _38207;
                    if (_12520)
                    {
                        _38207 = float4(0.0, 0.0, 0.0, _12509.w);
                    }
                    else
                    {
                        _38207 = _12509;
                    }
                    float4 _12560 = _1243.read(uint2(clamp(_11751 + int2(0, 1), int2(0), int2(_1243.get_width(), _1243.get_height()) - int2(1))), 0);
                    float _12563 = _12560.z * 255.0;
                    bool _12564 = _12563 > 254.5;
                    bool _12571;
                    if (_12564)
                    {
                        _12571 = (_12560.x * 255.0) < 254.5;
                    }
                    else
                    {
                        _12571 = _12564;
                    }
                    float _38208;
                    if (_12571)
                    {
                        _38208 = _12560.x * 255.0;
                    }
                    else
                    {
                        _38208 = _12563;
                    }
                    float4 _38209;
                    if (_12571)
                    {
                        _38209 = float4(0.0, 0.0, 0.0, _12560.w);
                    }
                    else
                    {
                        _38209 = _12560;
                    }
                    float4 _12611 = _1243.read(uint2(clamp(_11751 + int2(1), int2(0), int2(_1243.get_width(), _1243.get_height()) - int2(1))), 0);
                    float _12614 = _12611.z * 255.0;
                    bool _12615 = _12614 > 254.5;
                    bool _12622;
                    if (_12615)
                    {
                        _12622 = (_12611.x * 255.0) < 254.5;
                    }
                    else
                    {
                        _12622 = _12615;
                    }
                    float _38210;
                    if (_12622)
                    {
                        _38210 = _12611.x * 255.0;
                    }
                    else
                    {
                        _38210 = _12614;
                    }
                    float4 _38211;
                    if (_12622)
                    {
                        _38211 = float4(0.0, 0.0, 0.0, _12611.w);
                    }
                    else
                    {
                        _38211 = _12611;
                    }
                    float _11776 = _11753.x;
                    float4 _11777 = float4(_11776);
                    float _11786 = _11753.y;
                    float4 _11788 = mix(mix(_38205, _38207, _11777), mix(_38209, _38211, _11777), float4(_11786));
                    float _11814 = mix(mix(float(_12469), float(_12520), _11776), mix(float(_12571), float(_12622), _11776), _11786);
                    float2 _11816 = _5111._m0.xy * 1.7000000476837158203125;
                    float2 _12660 = fract(_11816);
                    int2 _12663 = int2(floor(_11816));
                    float2 _12671 = (_12660 * _12660) * (float2(3.0) - (_12660 * 2.0));
                    uint2 _12716 = (uint2(_12663) * uint2(1664525u)) + uint2(1013904223u);
                    uint _12718 = _12716.y;
                    uint _12722 = _12716.x + (_12718 * 1664525u);
                    uint2 _39595 = uint2(_12722, _12718 + (_12722 * 1664525u));
                    uint2 _12735 = _39595 ^ (_39595 >> uint2(16u));
                    uint _12737 = _12735.y;
                    uint _12741 = _12735.x + (_12737 * 1664525u);
                    uint2 _39596 = uint2(_12741, _12737 + (_12741 * 1664525u));
                    uint2 _12754 = _39596 ^ (_39596 >> uint2(16u));
                    uint2 _12768 = (uint2(_12663 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _12770 = _12768.y;
                    uint _12774 = _12768.x + (_12770 * 1664525u);
                    uint2 _39597 = uint2(_12774, _12770 + (_12774 * 1664525u));
                    uint2 _12787 = _39597 ^ (_39597 >> uint2(16u));
                    uint _12789 = _12787.y;
                    uint _12793 = _12787.x + (_12789 * 1664525u);
                    uint2 _39598 = uint2(_12793, _12789 + (_12793 * 1664525u));
                    uint2 _12806 = _39598 ^ (_39598 >> uint2(16u));
                    uint2 _12820 = (uint2(_12663 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _12822 = _12820.y;
                    uint _12826 = _12820.x + (_12822 * 1664525u);
                    uint2 _39599 = uint2(_12826, _12822 + (_12826 * 1664525u));
                    uint2 _12839 = _39599 ^ (_39599 >> uint2(16u));
                    uint _12841 = _12839.y;
                    uint _12845 = _12839.x + (_12841 * 1664525u);
                    uint2 _39600 = uint2(_12845, _12841 + (_12845 * 1664525u));
                    uint2 _12858 = _39600 ^ (_39600 >> uint2(16u));
                    uint2 _12872 = (uint2(_12663 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _12874 = _12872.y;
                    uint _12878 = _12872.x + (_12874 * 1664525u);
                    uint2 _39601 = uint2(_12878, _12874 + (_12878 * 1664525u));
                    uint2 _12891 = _39601 ^ (_39601 >> uint2(16u));
                    uint _12893 = _12891.y;
                    uint _12897 = _12891.x + (_12893 * 1664525u);
                    uint2 _39602 = uint2(_12897, _12893 + (_12897 * 1664525u));
                    uint2 _12910 = _39602 ^ (_39602 >> uint2(16u));
                    float _12698 = _12671.x;
                    float2 _11823 = (_5111._m0.xy * 0.449999988079071044921875) + float2(17.0);
                    float2 _12930 = fract(_11823);
                    int2 _12933 = int2(floor(_11823));
                    float2 _12941 = (_12930 * _12930) * (float2(3.0) - (_12930 * 2.0));
                    uint2 _12986 = (uint2(_12933) * uint2(1664525u)) + uint2(1013904223u);
                    uint _12988 = _12986.y;
                    uint _12992 = _12986.x + (_12988 * 1664525u);
                    uint2 _39603 = uint2(_12992, _12988 + (_12992 * 1664525u));
                    uint2 _13005 = _39603 ^ (_39603 >> uint2(16u));
                    uint _13007 = _13005.y;
                    uint _13011 = _13005.x + (_13007 * 1664525u);
                    uint2 _39604 = uint2(_13011, _13007 + (_13011 * 1664525u));
                    uint2 _13024 = _39604 ^ (_39604 >> uint2(16u));
                    uint2 _13038 = (uint2(_12933 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _13040 = _13038.y;
                    uint _13044 = _13038.x + (_13040 * 1664525u);
                    uint2 _39605 = uint2(_13044, _13040 + (_13044 * 1664525u));
                    uint2 _13057 = _39605 ^ (_39605 >> uint2(16u));
                    uint _13059 = _13057.y;
                    uint _13063 = _13057.x + (_13059 * 1664525u);
                    uint2 _39606 = uint2(_13063, _13059 + (_13063 * 1664525u));
                    uint2 _13076 = _39606 ^ (_39606 >> uint2(16u));
                    uint2 _13090 = (uint2(_12933 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _13092 = _13090.y;
                    uint _13096 = _13090.x + (_13092 * 1664525u);
                    uint2 _39607 = uint2(_13096, _13092 + (_13096 * 1664525u));
                    uint2 _13109 = _39607 ^ (_39607 >> uint2(16u));
                    uint _13111 = _13109.y;
                    uint _13115 = _13109.x + (_13111 * 1664525u);
                    uint2 _39608 = uint2(_13115, _13111 + (_13115 * 1664525u));
                    uint2 _13128 = _39608 ^ (_39608 >> uint2(16u));
                    uint2 _13142 = (uint2(_12933 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _13144 = _13142.y;
                    uint _13148 = _13142.x + (_13144 * 1664525u);
                    uint2 _39609 = uint2(_13148, _13144 + (_13148 * 1664525u));
                    uint2 _13161 = _39609 ^ (_39609 >> uint2(16u));
                    uint _13163 = _13161.y;
                    uint _13167 = _13161.x + (_13163 * 1664525u);
                    uint2 _39610 = uint2(_13167, _13163 + (_13167 * 1664525u));
                    uint2 _13180 = _39610 ^ (_39610 >> uint2(16u));
                    float _12968 = _12941.x;
                    float _11827 = ((mix(mix(float((_12754.x ^ _12754.y) >> 8u) * 5.9604644775390625e-08, float((_12806.x ^ _12806.y) >> 8u) * 5.9604644775390625e-08, _12698), mix(float((_12858.x ^ _12858.y) >> 8u) * 5.9604644775390625e-08, float((_12910.x ^ _12910.y) >> 8u) * 5.9604644775390625e-08, _12698), _12671.y) - 0.5) * 0.5) + ((mix(mix(float((_13024.x ^ _13024.y) >> 8u) * 5.9604644775390625e-08, float((_13076.x ^ _13076.y) >> 8u) * 5.9604644775390625e-08, _12968), mix(float((_13128.x ^ _13128.y) >> 8u) * 5.9604644775390625e-08, float((_13180.x ^ _13180.y) >> 8u) * 5.9604644775390625e-08, _12968), _12941.y) - 0.5) * 0.89999997615814208984375);
                    float _11832 = ((_11788.z * 255.0) - 128.0) * 0.25;
                    float _11835 = _11832 + _11827;
                    float _11837 = fwidth(_11835);
                    float _11838 = fast::max(_11837, 0.0199999995529651641845703125);
                    float _11842 = _11788.x * 15.9375;
                    float _11847 = smoothstep(-_11838, _11838, _11835);
                    float2 _11851 = (_5111._m0.xy * 3.099999904632568359375) + float2(5.0);
                    float2 _13200 = fract(_11851);
                    int2 _13203 = int2(floor(_11851));
                    float2 _13211 = (_13200 * _13200) * (float2(3.0) - (_13200 * 2.0));
                    uint2 _13256 = (uint2(_13203) * uint2(1664525u)) + uint2(1013904223u);
                    uint _13258 = _13256.y;
                    uint _13262 = _13256.x + (_13258 * 1664525u);
                    uint2 _39611 = uint2(_13262, _13258 + (_13262 * 1664525u));
                    uint2 _13275 = _39611 ^ (_39611 >> uint2(16u));
                    uint _13277 = _13275.y;
                    uint _13281 = _13275.x + (_13277 * 1664525u);
                    uint2 _39612 = uint2(_13281, _13277 + (_13281 * 1664525u));
                    uint2 _13294 = _39612 ^ (_39612 >> uint2(16u));
                    uint2 _13308 = (uint2(_13203 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _13310 = _13308.y;
                    uint _13314 = _13308.x + (_13310 * 1664525u);
                    uint2 _39613 = uint2(_13314, _13310 + (_13314 * 1664525u));
                    uint2 _13327 = _39613 ^ (_39613 >> uint2(16u));
                    uint _13329 = _13327.y;
                    uint _13333 = _13327.x + (_13329 * 1664525u);
                    uint2 _39614 = uint2(_13333, _13329 + (_13333 * 1664525u));
                    uint2 _13346 = _39614 ^ (_39614 >> uint2(16u));
                    uint2 _13360 = (uint2(_13203 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _13362 = _13360.y;
                    uint _13366 = _13360.x + (_13362 * 1664525u);
                    uint2 _39615 = uint2(_13366, _13362 + (_13366 * 1664525u));
                    uint2 _13379 = _39615 ^ (_39615 >> uint2(16u));
                    uint _13381 = _13379.y;
                    uint _13385 = _13379.x + (_13381 * 1664525u);
                    uint2 _39616 = uint2(_13385, _13381 + (_13385 * 1664525u));
                    uint2 _13398 = _39616 ^ (_39616 >> uint2(16u));
                    uint2 _13412 = (uint2(_13203 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _13414 = _13412.y;
                    uint _13418 = _13412.x + (_13414 * 1664525u);
                    uint2 _39617 = uint2(_13418, _13414 + (_13418 * 1664525u));
                    uint2 _13431 = _39617 ^ (_39617 >> uint2(16u));
                    uint _13433 = _13431.y;
                    uint _13437 = _13431.x + (_13433 * 1664525u);
                    uint2 _39618 = uint2(_13437, _13433 + (_13437 * 1664525u));
                    uint2 _13450 = _39618 ^ (_39618 >> uint2(16u));
                    float _13238 = _13211.x;
                    float _13247 = mix(mix(float((_13294.x ^ _13294.y) >> 8u) * 5.9604644775390625e-08, float((_13346.x ^ _13346.y) >> 8u) * 5.9604644775390625e-08, _13238), mix(float((_13398.x ^ _13398.y) >> 8u) * 5.9604644775390625e-08, float((_13450.x ^ _13450.y) >> 8u) * 5.9604644775390625e-08, _13238), _13211.y);
                    float2 _11867 = (_5111._m0.xy * 0.89999997615814208984375) + float2(9.0);
                    float2 _13470 = fract(_11867);
                    int2 _13473 = int2(floor(_11867));
                    float2 _13481 = (_13470 * _13470) * (float2(3.0) - (_13470 * 2.0));
                    uint2 _13526 = (uint2(_13473) * uint2(1664525u)) + uint2(1013904223u);
                    uint _13528 = _13526.y;
                    uint _13532 = _13526.x + (_13528 * 1664525u);
                    uint2 _39619 = uint2(_13532, _13528 + (_13532 * 1664525u));
                    uint2 _13545 = _39619 ^ (_39619 >> uint2(16u));
                    uint _13547 = _13545.y;
                    uint _13551 = _13545.x + (_13547 * 1664525u);
                    uint2 _39620 = uint2(_13551, _13547 + (_13551 * 1664525u));
                    uint2 _13564 = _39620 ^ (_39620 >> uint2(16u));
                    uint2 _13578 = (uint2(_13473 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _13580 = _13578.y;
                    uint _13584 = _13578.x + (_13580 * 1664525u);
                    uint2 _39621 = uint2(_13584, _13580 + (_13584 * 1664525u));
                    uint2 _13597 = _39621 ^ (_39621 >> uint2(16u));
                    uint _13599 = _13597.y;
                    uint _13603 = _13597.x + (_13599 * 1664525u);
                    uint2 _39622 = uint2(_13603, _13599 + (_13603 * 1664525u));
                    uint2 _13616 = _39622 ^ (_39622 >> uint2(16u));
                    uint2 _13630 = (uint2(_13473 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _13632 = _13630.y;
                    uint _13636 = _13630.x + (_13632 * 1664525u);
                    uint2 _39623 = uint2(_13636, _13632 + (_13636 * 1664525u));
                    uint2 _13649 = _39623 ^ (_39623 >> uint2(16u));
                    uint _13651 = _13649.y;
                    uint _13655 = _13649.x + (_13651 * 1664525u);
                    uint2 _39624 = uint2(_13655, _13651 + (_13655 * 1664525u));
                    uint2 _13668 = _39624 ^ (_39624 >> uint2(16u));
                    uint2 _13682 = (uint2(_13473 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _13684 = _13682.y;
                    uint _13688 = _13682.x + (_13684 * 1664525u);
                    uint2 _39625 = uint2(_13688, _13684 + (_13688 * 1664525u));
                    uint2 _13701 = _39625 ^ (_39625 >> uint2(16u));
                    uint _13703 = _13701.y;
                    uint _13707 = _13701.x + (_13703 * 1664525u);
                    uint2 _39626 = uint2(_13707, _13703 + (_13707 * 1664525u));
                    uint2 _13720 = _39626 ^ (_39626 >> uint2(16u));
                    float _13508 = _13481.x;
                    float _11871 = (smoothstep((-2.400000095367431640625) + (1.60000002384185791015625 * _13247), (-0.20000000298023223876953125) + (0.60000002384185791015625 * _13247), _11835) * (1.0 - _11847)) * (0.300000011920928955078125 + (0.699999988079071044921875 * mix(mix(float((_13564.x ^ _13564.y) >> 8u) * 5.9604644775390625e-08, float((_13616.x ^ _13616.y) >> 8u) * 5.9604644775390625e-08, _13508), mix(float((_13668.x ^ _13668.y) >> 8u) * 5.9604644775390625e-08, float((_13720.x ^ _13720.y) >> 8u) * 5.9604644775390625e-08, _13508), _13481.y)));
                    float2 _11873 = _5111._m0.xy * 0.23299999535083770751953125;
                    float2 _13736 = dfdx(_11873);
                    float2 _13738 = dfdy(_11873);
                    float2 _13742 = float2(int2(_1239.get_width(), _1239.get_height()));
                    float _13746 = _13742.x;
                    float _13749 = floor((_13742.y / _13746) + 0.5);
                    float _13765 = (0.5 * exp2(log2(fast::max(fast::max(length(_13736), length(_13738)) * _13746, 1.0)))) / _13746;
                    float2 _13773 = fast::clamp(fract(_11873), float2(_13765), float2(1.0 - _13765));
                    float2 _13787 = float2(1.0, 1.0 / _13749);
                    float3 _13795 = _1239.sample(_1239Smplr, float2(_13773.x, _13773.y / _13749), gradient2d(_13736 * _13787, _13738 * _13787)).xyz;
                    float2 _11880 = float2(_5111._m0.y, -_5111._m0.x);
                    float2 _11883 = (_11880 * 0.06170000135898590087890625) + float2(0.310000002384185791015625);
                    float2 _13806 = dfdx(_11883);
                    float2 _13808 = dfdy(_11883);
                    float2 _13812 = float2(int2(_1239.get_width(), _1239.get_height()));
                    float _13816 = _13812.x;
                    float _13819 = floor((_13812.y / _13816) + 0.5);
                    float _13835 = (0.5 * exp2(log2(fast::max(fast::max(length(_13806), length(_13808)) * _13816, 1.0)))) / _13816;
                    float2 _13843 = fast::clamp(fract(_11883), float2(_13835), float2(1.0 - _13835));
                    float2 _13857 = float2(1.0, 1.0 / _13819);
                    float2 _11897 = float2(1.0) / float2(int2(_1243.get_width(), _1243.get_height()));
                    float2 _11902 = float2(_11897.x, 0.0);
                    float2 _11919 = float2(0.0, _11897.y);
                    float _11937 = floor((_11788.y * 255.0) + 0.5) * 0.012271846644580364227294921875;
                    float2 _11958 = (_5111._m0.xy * 0.10999999940395355224609375) + float2(3.0);
                    float2 _13880 = fract(_11958);
                    int2 _13883 = int2(floor(_11958));
                    float2 _13891 = (_13880 * _13880) * (float2(3.0) - (_13880 * 2.0));
                    uint2 _13936 = (uint2(_13883) * uint2(1664525u)) + uint2(1013904223u);
                    uint _13938 = _13936.y;
                    uint _13942 = _13936.x + (_13938 * 1664525u);
                    uint2 _39627 = uint2(_13942, _13938 + (_13942 * 1664525u));
                    uint2 _13955 = _39627 ^ (_39627 >> uint2(16u));
                    uint _13957 = _13955.y;
                    uint _13961 = _13955.x + (_13957 * 1664525u);
                    uint2 _39628 = uint2(_13961, _13957 + (_13961 * 1664525u));
                    uint2 _13974 = _39628 ^ (_39628 >> uint2(16u));
                    uint2 _13988 = (uint2(_13883 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _13990 = _13988.y;
                    uint _13994 = _13988.x + (_13990 * 1664525u);
                    uint2 _39629 = uint2(_13994, _13990 + (_13994 * 1664525u));
                    uint2 _14007 = _39629 ^ (_39629 >> uint2(16u));
                    uint _14009 = _14007.y;
                    uint _14013 = _14007.x + (_14009 * 1664525u);
                    uint2 _39630 = uint2(_14013, _14009 + (_14013 * 1664525u));
                    uint2 _14026 = _39630 ^ (_39630 >> uint2(16u));
                    uint2 _14040 = (uint2(_13883 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _14042 = _14040.y;
                    uint _14046 = _14040.x + (_14042 * 1664525u);
                    uint2 _39631 = uint2(_14046, _14042 + (_14046 * 1664525u));
                    uint2 _14059 = _39631 ^ (_39631 >> uint2(16u));
                    uint _14061 = _14059.y;
                    uint _14065 = _14059.x + (_14061 * 1664525u);
                    uint2 _39632 = uint2(_14065, _14061 + (_14065 * 1664525u));
                    uint2 _14078 = _39632 ^ (_39632 >> uint2(16u));
                    uint2 _14092 = (uint2(_13883 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _14094 = _14092.y;
                    uint _14098 = _14092.x + (_14094 * 1664525u);
                    uint2 _39633 = uint2(_14098, _14094 + (_14098 * 1664525u));
                    uint2 _14111 = _39633 ^ (_39633 >> uint2(16u));
                    uint _14113 = _14111.y;
                    uint _14117 = _14111.x + (_14113 * 1664525u);
                    uint2 _39634 = uint2(_14117, _14113 + (_14117 * 1664525u));
                    uint2 _14130 = _39634 ^ (_39634 >> uint2(16u));
                    float _13918 = _13891.x;
                    float _11962 = ((_11842 - _11832) * ((dot(float2(_1243.sample(_1243Smplr, (_11740 + _11902)).z - _1243.sample(_1243Smplr, (_11740 - _11902)).z, _1243.sample(_1243Smplr, (_11740 - _11919)).z - _1243.sample(_1243Smplr, (_11740 + _11919)).z), float2(-sin(_11937), cos(_11937))) > 0.0) ? (-1.0) : 1.0)) - (0.4000000059604644775390625 * (mix(mix(float((_13974.x ^ _13974.y) >> 8u) * 5.9604644775390625e-08, float((_14026.x ^ _14026.y) >> 8u) * 5.9604644775390625e-08, _13918), mix(float((_14078.x ^ _14078.y) >> 8u) * 5.9604644775390625e-08, float((_14130.x ^ _14130.y) >> 8u) * 5.9604644775390625e-08, _13918), _13891.y) - 0.5));
                    float _11965 = 1.0 - smoothstep(3.599999904632568359375, 5.0, _11842);
                    float2 _11979 = (_5111._m0.xy * 0.070000000298023223876953125) + float2(41.0);
                    float2 _14150 = fract(_11979);
                    int2 _14153 = int2(floor(_11979));
                    float2 _14161 = (_14150 * _14150) * (float2(3.0) - (_14150 * 2.0));
                    uint2 _14206 = (uint2(_14153) * uint2(1664525u)) + uint2(1013904223u);
                    uint _14208 = _14206.y;
                    uint _14212 = _14206.x + (_14208 * 1664525u);
                    uint2 _39635 = uint2(_14212, _14208 + (_14212 * 1664525u));
                    uint2 _14225 = _39635 ^ (_39635 >> uint2(16u));
                    uint _14227 = _14225.y;
                    uint _14231 = _14225.x + (_14227 * 1664525u);
                    uint2 _39636 = uint2(_14231, _14227 + (_14231 * 1664525u));
                    uint2 _14244 = _39636 ^ (_39636 >> uint2(16u));
                    uint2 _14258 = (uint2(_14153 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _14260 = _14258.y;
                    uint _14264 = _14258.x + (_14260 * 1664525u);
                    uint2 _39637 = uint2(_14264, _14260 + (_14264 * 1664525u));
                    uint2 _14277 = _39637 ^ (_39637 >> uint2(16u));
                    uint _14279 = _14277.y;
                    uint _14283 = _14277.x + (_14279 * 1664525u);
                    uint2 _39638 = uint2(_14283, _14279 + (_14283 * 1664525u));
                    uint2 _14296 = _39638 ^ (_39638 >> uint2(16u));
                    uint2 _14310 = (uint2(_14153 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _14312 = _14310.y;
                    uint _14316 = _14310.x + (_14312 * 1664525u);
                    uint2 _39639 = uint2(_14316, _14312 + (_14316 * 1664525u));
                    uint2 _14329 = _39639 ^ (_39639 >> uint2(16u));
                    uint _14331 = _14329.y;
                    uint _14335 = _14329.x + (_14331 * 1664525u);
                    uint2 _39640 = uint2(_14335, _14331 + (_14335 * 1664525u));
                    uint2 _14348 = _39640 ^ (_39640 >> uint2(16u));
                    uint2 _14362 = (uint2(_14153 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _14364 = _14362.y;
                    uint _14368 = _14362.x + (_14364 * 1664525u);
                    uint2 _39641 = uint2(_14368, _14364 + (_14368 * 1664525u));
                    uint2 _14381 = _39641 ^ (_39641 >> uint2(16u));
                    uint _14383 = _14381.y;
                    uint _14387 = _14381.x + (_14383 * 1664525u);
                    uint2 _39642 = uint2(_14387, _14383 + (_14387 * 1664525u));
                    uint2 _14400 = _39642 ^ (_39642 >> uint2(16u));
                    float _14188 = _14161.x;
                    float2 _11994 = (_5111._m0.xy * 0.800000011920928955078125) + float2(71.0);
                    float2 _14420 = fract(_11994);
                    int2 _14423 = int2(floor(_11994));
                    float2 _14431 = (_14420 * _14420) * (float2(3.0) - (_14420 * 2.0));
                    uint2 _14476 = (uint2(_14423) * uint2(1664525u)) + uint2(1013904223u);
                    uint _14478 = _14476.y;
                    uint _14482 = _14476.x + (_14478 * 1664525u);
                    uint2 _39643 = uint2(_14482, _14478 + (_14482 * 1664525u));
                    uint2 _14495 = _39643 ^ (_39643 >> uint2(16u));
                    uint _14497 = _14495.y;
                    uint _14501 = _14495.x + (_14497 * 1664525u);
                    uint2 _39644 = uint2(_14501, _14497 + (_14501 * 1664525u));
                    uint2 _14514 = _39644 ^ (_39644 >> uint2(16u));
                    uint2 _14528 = (uint2(_14423 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _14530 = _14528.y;
                    uint _14534 = _14528.x + (_14530 * 1664525u);
                    uint2 _39645 = uint2(_14534, _14530 + (_14534 * 1664525u));
                    uint2 _14547 = _39645 ^ (_39645 >> uint2(16u));
                    uint _14549 = _14547.y;
                    uint _14553 = _14547.x + (_14549 * 1664525u);
                    uint2 _39646 = uint2(_14553, _14549 + (_14553 * 1664525u));
                    uint2 _14566 = _39646 ^ (_39646 >> uint2(16u));
                    uint2 _14580 = (uint2(_14423 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _14582 = _14580.y;
                    uint _14586 = _14580.x + (_14582 * 1664525u);
                    uint2 _39647 = uint2(_14586, _14582 + (_14586 * 1664525u));
                    uint2 _14599 = _39647 ^ (_39647 >> uint2(16u));
                    uint _14601 = _14599.y;
                    uint _14605 = _14599.x + (_14601 * 1664525u);
                    uint2 _39648 = uint2(_14605, _14601 + (_14605 * 1664525u));
                    uint2 _14618 = _39648 ^ (_39648 >> uint2(16u));
                    uint2 _14632 = (uint2(_14423 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _14634 = _14632.y;
                    uint _14638 = _14632.x + (_14634 * 1664525u);
                    uint2 _39649 = uint2(_14638, _14634 + (_14638 * 1664525u));
                    uint2 _14651 = _39649 ^ (_39649 >> uint2(16u));
                    uint _14653 = _14651.y;
                    uint _14657 = _14651.x + (_14653 * 1664525u);
                    uint2 _39650 = uint2(_14657, _14653 + (_14657 * 1664525u));
                    uint2 _14670 = _39650 ^ (_39650 >> uint2(16u));
                    float _14458 = _14431.x;
                    float2 _12000 = (_5111._m0.xy * 0.12999999523162841796875) + float2(5.0);
                    float2 _14690 = fract(_12000);
                    int2 _14693 = int2(floor(_12000));
                    float2 _14701 = (_14690 * _14690) * (float2(3.0) - (_14690 * 2.0));
                    uint2 _14746 = (uint2(_14693) * uint2(1664525u)) + uint2(1013904223u);
                    uint _14748 = _14746.y;
                    uint _14752 = _14746.x + (_14748 * 1664525u);
                    uint2 _39651 = uint2(_14752, _14748 + (_14752 * 1664525u));
                    uint2 _14765 = _39651 ^ (_39651 >> uint2(16u));
                    uint _14767 = _14765.y;
                    uint _14771 = _14765.x + (_14767 * 1664525u);
                    uint2 _39652 = uint2(_14771, _14767 + (_14771 * 1664525u));
                    uint2 _14784 = _39652 ^ (_39652 >> uint2(16u));
                    uint2 _14798 = (uint2(_14693 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _14800 = _14798.y;
                    uint _14804 = _14798.x + (_14800 * 1664525u);
                    uint2 _39653 = uint2(_14804, _14800 + (_14804 * 1664525u));
                    uint2 _14817 = _39653 ^ (_39653 >> uint2(16u));
                    uint _14819 = _14817.y;
                    uint _14823 = _14817.x + (_14819 * 1664525u);
                    uint2 _39654 = uint2(_14823, _14819 + (_14823 * 1664525u));
                    uint2 _14836 = _39654 ^ (_39654 >> uint2(16u));
                    uint2 _14850 = (uint2(_14693 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _14852 = _14850.y;
                    uint _14856 = _14850.x + (_14852 * 1664525u);
                    uint2 _39655 = uint2(_14856, _14852 + (_14856 * 1664525u));
                    uint2 _14869 = _39655 ^ (_39655 >> uint2(16u));
                    uint _14871 = _14869.y;
                    uint _14875 = _14869.x + (_14871 * 1664525u);
                    uint2 _39656 = uint2(_14875, _14871 + (_14875 * 1664525u));
                    uint2 _14888 = _39656 ^ (_39656 >> uint2(16u));
                    uint2 _14902 = (uint2(_14693 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _14904 = _14902.y;
                    uint _14908 = _14902.x + (_14904 * 1664525u);
                    uint2 _39657 = uint2(_14908, _14904 + (_14908 * 1664525u));
                    uint2 _14921 = _39657 ^ (_39657 >> uint2(16u));
                    uint _14923 = _14921.y;
                    uint _14927 = _14921.x + (_14923 * 1664525u);
                    uint2 _39658 = uint2(_14927, _14923 + (_14927 * 1664525u));
                    uint2 _14940 = _39658 ^ (_39658 >> uint2(16u));
                    float _14728 = _14701.x;
                    float _12017 = ((((1.0 - smoothstep(0.25, 0.64999997615814208984375, abs(_11962))) * (1.0 - smoothstep(3.400000095367431640625, 3.7999999523162841796875, _11842))) * _11965) * _11847) * (smoothstep(0.449999988079071044921875, 0.699999988079071044921875, mix(mix(float((_14514.x ^ _14514.y) >> 8u) * 5.9604644775390625e-08, float((_14566.x ^ _14566.y) >> 8u) * 5.9604644775390625e-08, _14458), mix(float((_14618.x ^ _14618.y) >> 8u) * 5.9604644775390625e-08, float((_14670.x ^ _14670.y) >> 8u) * 5.9604644775390625e-08, _14458), _14431.y)) * smoothstep(0.300000011920928955078125, 0.60000002384185791015625, mix(mix(float((_14784.x ^ _14784.y) >> 8u) * 5.9604644775390625e-08, float((_14836.x ^ _14836.y) >> 8u) * 5.9604644775390625e-08, _14728), mix(float((_14888.x ^ _14888.y) >> 8u) * 5.9604644775390625e-08, float((_14940.x ^ _14940.y) >> 8u) * 5.9604644775390625e-08, _14728), _14701.y)));
                    float3 _12022 = (_13795 * (0.64999997615814208984375 + (0.699999988079071044921875 * dot(_1239.sample(_1239Smplr, float2(_13843.x, _13843.y / _13819), gradient2d(_13806 * _13857, _13808 * _13857)).xyz, float3(0.333000004291534423828125))))) * (1.0 - (0.12999999523162841796875 * (((fast::max(1.0 - smoothstep(0.0, 0.300000011920928955078125, abs(_11962 + 0.75)), 1.0 - smoothstep(0.0, 0.300000011920928955078125, abs(_11962 - 0.75))) * smoothstep(0.25, 0.64999997615814208984375, mix(mix(float((_14244.x ^ _14244.y) >> 8u) * 5.9604644775390625e-08, float((_14296.x ^ _14296.y) >> 8u) * 5.9604644775390625e-08, _14188), mix(float((_14348.x ^ _14348.y) >> 8u) * 5.9604644775390625e-08, float((_14400.x ^ _14400.y) >> 8u) * 5.9604644775390625e-08, _14188), _14161.y))) * _11965) * _11847)));
                    float3 _12029 = mix(_12022, _12022 * float3(0.7200000286102294921875, 0.800000011920928955078125, 0.5), float3(0.60000002384185791015625 * _12017));
                    float3 _12036 = mix(_12029, _12029 * float3(0.7200000286102294921875, 0.800000011920928955078125, 0.5), float3(_11871 * 0.89999997615814208984375));
                    float _12043 = _11736.x;
                    float _12044 = step(0.0, _12043);
                    float _12047 = step(_12043, 1.0);
                    float _12050 = _11736.y;
                    float _12051 = step(0.0, _12050);
                    float _12055 = step(_12050, 1.0);
                    float _12058 = fast::max(_11847 * 0.949999988079071044921875, _11871 * 0.550000011920928955078125) * (((_12044 * _12047) * _12051) * _12055);
                    float3 _38212;
                    float _38213;
                    if ((floor((float(int2(_1239.get_width(), _1239.get_height()).y) / float(int2(_1239.get_width(), _1239.get_height()).x)) + 0.5) > 2.5) && (_11814 > 0.00999999977648258209228515625))
                    {
                        float _12082 = ((mix(mix(_38204, _38206, _11776), mix(_38208, _38210, _11776), _11786) - 128.0) * 0.25) + _11827;
                        float _12085 = fast::max(fwidth(_12082), 0.0199999995529651641845703125);
                        float _12110 = ((((smoothstep(-_12085, _12085, _12082) * smoothstep(0.300000011920928955078125, 0.699999988079071044921875, _11814)) * _12044) * _12047) * _12051) * _12055;
                        float2 _12114 = (_5111._m0.xy * 0.85000002384185791015625) + float2(0.12999999523162841796875);
                        float2 _14956 = dfdx(_12114);
                        float2 _14958 = dfdy(_12114);
                        float2 _14962 = float2(int2(_1239.get_width(), _1239.get_height()));
                        float _14966 = _14962.x;
                        float _14969 = floor((_14962.y / _14966) + 0.5);
                        float _14985 = (0.5 * exp2(log2(fast::max(fast::max(length(_14956), length(_14958)) * _14966, 1.0)))) / _14966;
                        float2 _14993 = fast::clamp(fract(_12114), float2(_14985), float2(1.0 - _14985));
                        float2 _15007 = float2(1.0, 1.0 / _14969);
                        float2 _12124 = (_11880 * 0.23090000450611114501953125) + float2(0.4099999964237213134765625);
                        float2 _15026 = dfdx(_12124);
                        float2 _15028 = dfdy(_12124);
                        float2 _15032 = float2(int2(_1239.get_width(), _1239.get_height()));
                        float _15036 = _15032.x;
                        float _15039 = floor((_15032.y / _15036) + 0.5);
                        float _15055 = (0.5 * exp2(log2(fast::max(fast::max(length(_15026), length(_15028)) * _15036, 1.0)))) / _15036;
                        float2 _15063 = fast::clamp(fract(_12124), float2(_15055), float2(1.0 - _15055));
                        float2 _15077 = float2(1.0, 1.0 / _15039);
                        _38213 = fast::max(_12058 * (1.0 - _12110), _12110 * 0.9700000286102294921875);
                        _38212 = mix(_12036, (_1239.sample(_1239Smplr, float2(_14993.x, (_14993.y + 2.0) / _14969), gradient2d(_14956 * _15007, _14958 * _15007)).xyz * (0.699999988079071044921875 + (0.60000002384185791015625 * dot(_1239.sample(_1239Smplr, float2(_15063.x, (_15063.y + 2.0) / _15039), gradient2d(_15026 * _15077, _15028 * _15077)).xyz, float3(0.333000004291534423828125))))) / fast::max(_1084._m0.xyz, float3(0.0500000007450580596923828125)), float3(_12110));
                    }
                    else
                    {
                        _38213 = _12058;
                        _38212 = _12036;
                    }
                    float _12153 = _11788.w * 63.75;
                    float2 _12157 = (_5111._m0.xy * 0.699999988079071044921875) + float2(83.0);
                    float2 _15100 = fract(_12157);
                    int2 _15103 = int2(floor(_12157));
                    float2 _15111 = (_15100 * _15100) * (float2(3.0) - (_15100 * 2.0));
                    uint2 _15156 = (uint2(_15103) * uint2(1664525u)) + uint2(1013904223u);
                    uint _15158 = _15156.y;
                    uint _15162 = _15156.x + (_15158 * 1664525u);
                    uint2 _39659 = uint2(_15162, _15158 + (_15162 * 1664525u));
                    uint2 _15175 = _39659 ^ (_39659 >> uint2(16u));
                    uint _15177 = _15175.y;
                    uint _15181 = _15175.x + (_15177 * 1664525u);
                    uint2 _39660 = uint2(_15181, _15177 + (_15181 * 1664525u));
                    uint2 _15194 = _39660 ^ (_39660 >> uint2(16u));
                    uint2 _15208 = (uint2(_15103 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _15210 = _15208.y;
                    uint _15214 = _15208.x + (_15210 * 1664525u);
                    uint2 _39661 = uint2(_15214, _15210 + (_15214 * 1664525u));
                    uint2 _15227 = _39661 ^ (_39661 >> uint2(16u));
                    uint _15229 = _15227.y;
                    uint _15233 = _15227.x + (_15229 * 1664525u);
                    uint2 _39662 = uint2(_15233, _15229 + (_15233 * 1664525u));
                    uint2 _15246 = _39662 ^ (_39662 >> uint2(16u));
                    uint2 _15260 = (uint2(_15103 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _15262 = _15260.y;
                    uint _15266 = _15260.x + (_15262 * 1664525u);
                    uint2 _39663 = uint2(_15266, _15262 + (_15266 * 1664525u));
                    uint2 _15279 = _39663 ^ (_39663 >> uint2(16u));
                    uint _15281 = _15279.y;
                    uint _15285 = _15279.x + (_15281 * 1664525u);
                    uint2 _39664 = uint2(_15285, _15281 + (_15285 * 1664525u));
                    uint2 _15298 = _39664 ^ (_39664 >> uint2(16u));
                    uint2 _15312 = (uint2(_15103 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _15314 = _15312.y;
                    uint _15318 = _15312.x + (_15314 * 1664525u);
                    uint2 _39665 = uint2(_15318, _15314 + (_15318 * 1664525u));
                    uint2 _15331 = _39665 ^ (_39665 >> uint2(16u));
                    uint _15333 = _15331.y;
                    uint _15337 = _15331.x + (_15333 * 1664525u);
                    uint2 _39666 = uint2(_15337, _15333 + (_15337 * 1664525u));
                    uint2 _15350 = _39666 ^ (_39666 >> uint2(16u));
                    float _15138 = _15111.x;
                    float _12160 = (mix(mix(float((_15194.x ^ _15194.y) >> 8u) * 5.9604644775390625e-08, float((_15246.x ^ _15246.y) >> 8u) * 5.9604644775390625e-08, _15138), mix(float((_15298.x ^ _15298.y) >> 8u) * 5.9604644775390625e-08, float((_15350.x ^ _15350.y) >> 8u) * 5.9604644775390625e-08, _15138), _15111.y) - 0.5) * 1.60000002384185791015625;
                    float _12171 = (1.0 - smoothstep(1.0 + _12160, 3.0 + _12160, _12153)) * (1.0 - step(60.0, _12153));
                    float3 _12183 = fast::normalize(_5111._m1);
                    float2 _12187 = (_5111._m0.xy * 0.60000002384185791015625) + float2(23.0);
                    float2 _15370 = fract(_12187);
                    int2 _15373 = int2(floor(_12187));
                    float2 _15381 = (_15370 * _15370) * (float2(3.0) - (_15370 * 2.0));
                    uint2 _15426 = (uint2(_15373) * uint2(1664525u)) + uint2(1013904223u);
                    uint _15428 = _15426.y;
                    uint _15432 = _15426.x + (_15428 * 1664525u);
                    uint2 _39667 = uint2(_15432, _15428 + (_15432 * 1664525u));
                    uint2 _15445 = _39667 ^ (_39667 >> uint2(16u));
                    uint _15447 = _15445.y;
                    uint _15451 = _15445.x + (_15447 * 1664525u);
                    uint2 _39668 = uint2(_15451, _15447 + (_15451 * 1664525u));
                    uint2 _15464 = _39668 ^ (_39668 >> uint2(16u));
                    uint2 _15478 = (uint2(_15373 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _15480 = _15478.y;
                    uint _15484 = _15478.x + (_15480 * 1664525u);
                    uint2 _39669 = uint2(_15484, _15480 + (_15484 * 1664525u));
                    uint2 _15497 = _39669 ^ (_39669 >> uint2(16u));
                    uint _15499 = _15497.y;
                    uint _15503 = _15497.x + (_15499 * 1664525u);
                    uint2 _39670 = uint2(_15503, _15499 + (_15503 * 1664525u));
                    uint2 _15516 = _39670 ^ (_39670 >> uint2(16u));
                    uint2 _15530 = (uint2(_15373 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _15532 = _15530.y;
                    uint _15536 = _15530.x + (_15532 * 1664525u);
                    uint2 _39671 = uint2(_15536, _15532 + (_15536 * 1664525u));
                    uint2 _15549 = _39671 ^ (_39671 >> uint2(16u));
                    uint _15551 = _15549.y;
                    uint _15555 = _15549.x + (_15551 * 1664525u);
                    uint2 _39672 = uint2(_15555, _15551 + (_15555 * 1664525u));
                    uint2 _15568 = _39672 ^ (_39672 >> uint2(16u));
                    uint2 _15582 = (uint2(_15373 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _15584 = _15582.y;
                    uint _15588 = _15582.x + (_15584 * 1664525u);
                    uint2 _39673 = uint2(_15588, _15584 + (_15588 * 1664525u));
                    uint2 _15601 = _39673 ^ (_39673 >> uint2(16u));
                    uint _15603 = _15601.y;
                    uint _15607 = _15601.x + (_15603 * 1664525u);
                    uint2 _39674 = uint2(_15607, _15603 + (_15607 * 1664525u));
                    uint2 _15620 = _39674 ^ (_39674 >> uint2(16u));
                    float _15408 = _15381.x;
                    float2 _12194 = (_5111._m0.xy * 2.7000000476837158203125) + float2(5.0);
                    float2 _15640 = fract(_12194);
                    int2 _15643 = int2(floor(_12194));
                    float2 _15651 = (_15640 * _15640) * (float2(3.0) - (_15640 * 2.0));
                    uint2 _15696 = (uint2(_15643) * uint2(1664525u)) + uint2(1013904223u);
                    uint _15698 = _15696.y;
                    uint _15702 = _15696.x + (_15698 * 1664525u);
                    uint2 _39675 = uint2(_15702, _15698 + (_15702 * 1664525u));
                    uint2 _15715 = _39675 ^ (_39675 >> uint2(16u));
                    uint _15717 = _15715.y;
                    uint _15721 = _15715.x + (_15717 * 1664525u);
                    uint2 _39676 = uint2(_15721, _15717 + (_15721 * 1664525u));
                    uint2 _15734 = _39676 ^ (_39676 >> uint2(16u));
                    uint2 _15748 = (uint2(_15643 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _15750 = _15748.y;
                    uint _15754 = _15748.x + (_15750 * 1664525u);
                    uint2 _39677 = uint2(_15754, _15750 + (_15754 * 1664525u));
                    uint2 _15767 = _39677 ^ (_39677 >> uint2(16u));
                    uint _15769 = _15767.y;
                    uint _15773 = _15767.x + (_15769 * 1664525u);
                    uint2 _39678 = uint2(_15773, _15769 + (_15773 * 1664525u));
                    uint2 _15786 = _39678 ^ (_39678 >> uint2(16u));
                    uint2 _15800 = (uint2(_15643 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _15802 = _15800.y;
                    uint _15806 = _15800.x + (_15802 * 1664525u);
                    uint2 _39679 = uint2(_15806, _15802 + (_15806 * 1664525u));
                    uint2 _15819 = _39679 ^ (_39679 >> uint2(16u));
                    uint _15821 = _15819.y;
                    uint _15825 = _15819.x + (_15821 * 1664525u);
                    uint2 _39680 = uint2(_15825, _15821 + (_15825 * 1664525u));
                    uint2 _15838 = _39680 ^ (_39680 >> uint2(16u));
                    uint2 _15852 = (uint2(_15643 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _15854 = _15852.y;
                    uint _15858 = _15852.x + (_15854 * 1664525u);
                    uint2 _39681 = uint2(_15858, _15854 + (_15858 * 1664525u));
                    uint2 _15871 = _39681 ^ (_39681 >> uint2(16u));
                    uint _15873 = _15871.y;
                    uint _15877 = _15871.x + (_15873 * 1664525u);
                    uint2 _39682 = uint2(_15877, _15873 + (_15877 * 1664525u));
                    uint2 _15890 = _39682 ^ (_39682 >> uint2(16u));
                    float _15678 = _15651.x;
                    float2 _12202 = (_5111._m0.xy * 9.0) + float2(71.0);
                    float2 _15910 = fract(_12202);
                    int2 _15913 = int2(floor(_12202));
                    float2 _15921 = (_15910 * _15910) * (float2(3.0) - (_15910 * 2.0));
                    uint2 _15966 = (uint2(_15913) * uint2(1664525u)) + uint2(1013904223u);
                    uint _15968 = _15966.y;
                    uint _15972 = _15966.x + (_15968 * 1664525u);
                    uint2 _39683 = uint2(_15972, _15968 + (_15972 * 1664525u));
                    uint2 _15985 = _39683 ^ (_39683 >> uint2(16u));
                    uint _15987 = _15985.y;
                    uint _15991 = _15985.x + (_15987 * 1664525u);
                    uint2 _39684 = uint2(_15991, _15987 + (_15991 * 1664525u));
                    uint2 _16004 = _39684 ^ (_39684 >> uint2(16u));
                    uint2 _16018 = (uint2(_15913 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _16020 = _16018.y;
                    uint _16024 = _16018.x + (_16020 * 1664525u);
                    uint2 _39685 = uint2(_16024, _16020 + (_16024 * 1664525u));
                    uint2 _16037 = _39685 ^ (_39685 >> uint2(16u));
                    uint _16039 = _16037.y;
                    uint _16043 = _16037.x + (_16039 * 1664525u);
                    uint2 _39686 = uint2(_16043, _16039 + (_16043 * 1664525u));
                    uint2 _16056 = _39686 ^ (_39686 >> uint2(16u));
                    uint2 _16070 = (uint2(_15913 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _16072 = _16070.y;
                    uint _16076 = _16070.x + (_16072 * 1664525u);
                    uint2 _39687 = uint2(_16076, _16072 + (_16076 * 1664525u));
                    uint2 _16089 = _39687 ^ (_39687 >> uint2(16u));
                    uint _16091 = _16089.y;
                    uint _16095 = _16089.x + (_16091 * 1664525u);
                    uint2 _39688 = uint2(_16095, _16091 + (_16095 * 1664525u));
                    uint2 _16108 = _39688 ^ (_39688 >> uint2(16u));
                    uint2 _16122 = (uint2(_15913 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _16124 = _16122.y;
                    uint _16128 = _16122.x + (_16124 * 1664525u);
                    uint2 _39689 = uint2(_16128, _16124 + (_16128 * 1664525u));
                    uint2 _16141 = _39689 ^ (_39689 >> uint2(16u));
                    uint _16143 = _16141.y;
                    uint _16147 = _16141.x + (_16143 * 1664525u);
                    uint2 _39690 = uint2(_16147, _16143 + (_16147 * 1664525u));
                    uint2 _16160 = _39690 ^ (_39690 >> uint2(16u));
                    float _15948 = _15921.x;
                    float _12206 = (((mix(mix(float((_15464.x ^ _15464.y) >> 8u) * 5.9604644775390625e-08, float((_15516.x ^ _15516.y) >> 8u) * 5.9604644775390625e-08, _15408), mix(float((_15568.x ^ _15568.y) >> 8u) * 5.9604644775390625e-08, float((_15620.x ^ _15620.y) >> 8u) * 5.9604644775390625e-08, _15408), _15381.y) - 0.5) * 0.0500000007450580596923828125) + ((mix(mix(float((_15734.x ^ _15734.y) >> 8u) * 5.9604644775390625e-08, float((_15786.x ^ _15786.y) >> 8u) * 5.9604644775390625e-08, _15678), mix(float((_15838.x ^ _15838.y) >> 8u) * 5.9604644775390625e-08, float((_15890.x ^ _15890.y) >> 8u) * 5.9604644775390625e-08, _15678), _15651.y) - 0.5) * 0.039999999105930328369140625)) + ((mix(mix(float((_16004.x ^ _16004.y) >> 8u) * 5.9604644775390625e-08, float((_16056.x ^ _16056.y) >> 8u) * 5.9604644775390625e-08, _15948), mix(float((_16108.x ^ _16108.y) >> 8u) * 5.9604644775390625e-08, float((_16160.x ^ _16160.y) >> 8u) * 5.9604644775390625e-08, _15948), _15921.y) - 0.5) * 0.02999999932944774627685546875);
                    float _12209 = _12183.z;
                    float _12212 = smoothstep(0.819999992847442626953125, 0.699999988079071044921875, _12209 + fast::clamp(_12206, -0.0350000001490116119384765625, 0.0350000001490116119384765625));
                    float2 _12216 = powr(abs(_12183.xy), float2(4.0));
                    float2 _12225 = _12216 / float2((_12216.x + _12216.y) + 9.9999997473787516355514526367188e-05);
                    float _12231 = _12225.x;
                    float _12232 = mix(_5111._m0.y, _5111._m0.x, _12231);
                    float2 _12243 = float2(_5111._m0.xz);
                    float2 _12244 = _12243 * 0.20000000298023223876953125;
                    float2 _16176 = dfdx(_12244);
                    float2 _16178 = dfdy(_12244);
                    float2 _16182 = float2(int2(_1239.get_width(), _1239.get_height()));
                    float _16186 = _16182.x;
                    float _16189 = floor((_16182.y / _16186) + 0.5);
                    float _16205 = (0.5 * exp2(log2(fast::max(fast::max(length(_16176), length(_16178)) * _16186, 1.0)))) / _16186;
                    float2 _16213 = fast::clamp(fract(_12244), float2(_16205), float2(1.0 - _16205));
                    float2 _16227 = float2(1.0, 1.0 / _16189);
                    float2 _12250 = float2(_5111._m0.yz);
                    float2 _12251 = _12250 * 0.20000000298023223876953125;
                    float2 _16246 = dfdx(_12251);
                    float2 _16248 = dfdy(_12251);
                    float2 _16252 = float2(int2(_1239.get_width(), _1239.get_height()));
                    float _16256 = _16252.x;
                    float _16259 = floor((_16252.y / _16256) + 0.5);
                    float _16275 = (0.5 * exp2(log2(fast::max(fast::max(length(_16246), length(_16248)) * _16256, 1.0)))) / _16256;
                    float2 _16283 = fast::clamp(fract(_12251), float2(_16275), float2(1.0 - _16275));
                    float2 _16297 = float2(1.0, 1.0 / _16259);
                    float3 _12255 = float3(_12231);
                    float2 _12258 = _5111._m0.xy * 0.20000000298023223876953125;
                    float2 _16316 = dfdx(_12258);
                    float2 _16318 = dfdy(_12258);
                    float2 _16322 = float2(int2(_1239.get_width(), _1239.get_height()));
                    float _16326 = _16322.x;
                    float _16329 = floor((_16322.y / _16326) + 0.5);
                    float _16345 = (0.5 * exp2(log2(fast::max(fast::max(length(_16316), length(_16318)) * _16326, 1.0)))) / _16326;
                    float2 _16353 = fast::clamp(fract(_12258), float2(_16345), float2(1.0 - _16345));
                    float2 _16367 = float2(1.0, 1.0 / _16329);
                    float3 _12261 = float3(smoothstep(0.5, 0.800000011920928955078125, _12209));
                    float2 _12270 = (_12243 * 0.0430000014603137969970703125) + float2(0.37000000476837158203125);
                    float2 _16386 = dfdx(_12270);
                    float2 _16388 = dfdy(_12270);
                    float2 _16392 = float2(int2(_1239.get_width(), _1239.get_height()));
                    float _16396 = _16392.x;
                    float _16399 = floor((_16392.y / _16396) + 0.5);
                    float _16415 = (0.5 * exp2(log2(fast::max(fast::max(length(_16386), length(_16388)) * _16396, 1.0)))) / _16396;
                    float2 _16423 = fast::clamp(fract(_12270), float2(_16415), float2(1.0 - _16415));
                    float2 _16437 = float2(1.0, 1.0 / _16399);
                    float2 _12279 = (_12250 * 0.0430000014603137969970703125) + float2(0.37000000476837158203125);
                    float2 _16456 = dfdx(_12279);
                    float2 _16458 = dfdy(_12279);
                    float2 _16462 = float2(int2(_1239.get_width(), _1239.get_height()));
                    float _16466 = _16462.x;
                    float _16469 = floor((_16462.y / _16466) + 0.5);
                    float _16485 = (0.5 * exp2(log2(fast::max(fast::max(length(_16456), length(_16458)) * _16466, 1.0)))) / _16466;
                    float2 _16493 = fast::clamp(fract(_12279), float2(_16485), float2(1.0 - _16485));
                    float2 _16507 = float2(1.0, 1.0 / _16469);
                    float2 _12288 = (_5111._m0.xy * 0.0430000014603137969970703125) + float2(0.37000000476837158203125);
                    float2 _16526 = dfdx(_12288);
                    float2 _16528 = dfdy(_12288);
                    float2 _16532 = float2(int2(_1239.get_width(), _1239.get_height()));
                    float _16536 = _16532.x;
                    float _16539 = floor((_16532.y / _16536) + 0.5);
                    float _16555 = (0.5 * exp2(log2(fast::max(fast::max(length(_16526), length(_16528)) * _16536, 1.0)))) / _16536;
                    float2 _16563 = fast::clamp(fract(_12288), float2(_16555), float2(1.0 - _16555));
                    float2 _16577 = float2(1.0, 1.0 / _16539);
                    float2 _12296 = (_5111._m0.xy * 0.3499999940395355224609375) + float2(61.0);
                    float2 _16600 = fract(_12296);
                    int2 _16603 = int2(floor(_12296));
                    float2 _16611 = (_16600 * _16600) * (float2(3.0) - (_16600 * 2.0));
                    uint2 _16656 = (uint2(_16603) * uint2(1664525u)) + uint2(1013904223u);
                    uint _16658 = _16656.y;
                    uint _16662 = _16656.x + (_16658 * 1664525u);
                    uint2 _39691 = uint2(_16662, _16658 + (_16662 * 1664525u));
                    uint2 _16675 = _39691 ^ (_39691 >> uint2(16u));
                    uint _16677 = _16675.y;
                    uint _16681 = _16675.x + (_16677 * 1664525u);
                    uint2 _39692 = uint2(_16681, _16677 + (_16681 * 1664525u));
                    uint2 _16694 = _39692 ^ (_39692 >> uint2(16u));
                    uint2 _16708 = (uint2(_16603 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _16710 = _16708.y;
                    uint _16714 = _16708.x + (_16710 * 1664525u);
                    uint2 _39693 = uint2(_16714, _16710 + (_16714 * 1664525u));
                    uint2 _16727 = _39693 ^ (_39693 >> uint2(16u));
                    uint _16729 = _16727.y;
                    uint _16733 = _16727.x + (_16729 * 1664525u);
                    uint2 _39694 = uint2(_16733, _16729 + (_16733 * 1664525u));
                    uint2 _16746 = _39694 ^ (_39694 >> uint2(16u));
                    uint2 _16760 = (uint2(_16603 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _16762 = _16760.y;
                    uint _16766 = _16760.x + (_16762 * 1664525u);
                    uint2 _39695 = uint2(_16766, _16762 + (_16766 * 1664525u));
                    uint2 _16779 = _39695 ^ (_39695 >> uint2(16u));
                    uint _16781 = _16779.y;
                    uint _16785 = _16779.x + (_16781 * 1664525u);
                    uint2 _39696 = uint2(_16785, _16781 + (_16785 * 1664525u));
                    uint2 _16798 = _39696 ^ (_39696 >> uint2(16u));
                    uint2 _16812 = (uint2(_16603 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _16814 = _16812.y;
                    uint _16818 = _16812.x + (_16814 * 1664525u);
                    uint2 _39697 = uint2(_16818, _16814 + (_16818 * 1664525u));
                    uint2 _16831 = _39697 ^ (_39697 >> uint2(16u));
                    uint _16833 = _16831.y;
                    uint _16837 = _16831.x + (_16833 * 1664525u);
                    uint2 _39698 = uint2(_16837, _16833 + (_16837 * 1664525u));
                    uint2 _16850 = _39698 ^ (_39698 >> uint2(16u));
                    float _16638 = _16611.x;
                    float2 _12309 = (float2(_5111._m0.x + _5111._m0.y, _5111._m0.z) * 0.89999997615814208984375) + float2(37.0);
                    float2 _16870 = fract(_12309);
                    int2 _16873 = int2(floor(_12309));
                    float2 _16881 = (_16870 * _16870) * (float2(3.0) - (_16870 * 2.0));
                    uint2 _16926 = (uint2(_16873) * uint2(1664525u)) + uint2(1013904223u);
                    uint _16928 = _16926.y;
                    uint _16932 = _16926.x + (_16928 * 1664525u);
                    uint2 _39699 = uint2(_16932, _16928 + (_16932 * 1664525u));
                    uint2 _16945 = _39699 ^ (_39699 >> uint2(16u));
                    uint _16947 = _16945.y;
                    uint _16951 = _16945.x + (_16947 * 1664525u);
                    uint2 _39700 = uint2(_16951, _16947 + (_16951 * 1664525u));
                    uint2 _16964 = _39700 ^ (_39700 >> uint2(16u));
                    uint2 _16978 = (uint2(_16873 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _16980 = _16978.y;
                    uint _16984 = _16978.x + (_16980 * 1664525u);
                    uint2 _39701 = uint2(_16984, _16980 + (_16984 * 1664525u));
                    uint2 _16997 = _39701 ^ (_39701 >> uint2(16u));
                    uint _16999 = _16997.y;
                    uint _17003 = _16997.x + (_16999 * 1664525u);
                    uint2 _39702 = uint2(_17003, _16999 + (_17003 * 1664525u));
                    uint2 _17016 = _39702 ^ (_39702 >> uint2(16u));
                    uint2 _17030 = (uint2(_16873 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _17032 = _17030.y;
                    uint _17036 = _17030.x + (_17032 * 1664525u);
                    uint2 _39703 = uint2(_17036, _17032 + (_17036 * 1664525u));
                    uint2 _17049 = _39703 ^ (_39703 >> uint2(16u));
                    uint _17051 = _17049.y;
                    uint _17055 = _17049.x + (_17051 * 1664525u);
                    uint2 _39704 = uint2(_17055, _17051 + (_17055 * 1664525u));
                    uint2 _17068 = _39704 ^ (_39704 >> uint2(16u));
                    uint2 _17082 = (uint2(_16873 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _17084 = _17082.y;
                    uint _17088 = _17082.x + (_17084 * 1664525u);
                    uint2 _39705 = uint2(_17088, _17084 + (_17088 * 1664525u));
                    uint2 _17101 = _39705 ^ (_39705 >> uint2(16u));
                    uint _17103 = _17101.y;
                    uint _17107 = _17101.x + (_17103 * 1664525u);
                    uint2 _39706 = uint2(_17107, _17103 + (_17107 * 1664525u));
                    uint2 _17120 = _39706 ^ (_39706 >> uint2(16u));
                    float _16908 = _16881.x;
                    float2 _12332 = float2(_12232 * 0.17000000178813934326171875, _5111._m0.z * 0.0500000007450580596923828125) + float2(13.0);
                    float2 _17140 = fract(_12332);
                    int2 _17143 = int2(floor(_12332));
                    float2 _17151 = (_17140 * _17140) * (float2(3.0) - (_17140 * 2.0));
                    uint2 _17196 = (uint2(_17143) * uint2(1664525u)) + uint2(1013904223u);
                    uint _17198 = _17196.y;
                    uint _17202 = _17196.x + (_17198 * 1664525u);
                    uint2 _39707 = uint2(_17202, _17198 + (_17202 * 1664525u));
                    uint2 _17215 = _39707 ^ (_39707 >> uint2(16u));
                    uint _17217 = _17215.y;
                    uint _17221 = _17215.x + (_17217 * 1664525u);
                    uint2 _39708 = uint2(_17221, _17217 + (_17221 * 1664525u));
                    uint2 _17234 = _39708 ^ (_39708 >> uint2(16u));
                    uint2 _17248 = (uint2(_17143 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _17250 = _17248.y;
                    uint _17254 = _17248.x + (_17250 * 1664525u);
                    uint2 _39709 = uint2(_17254, _17250 + (_17254 * 1664525u));
                    uint2 _17267 = _39709 ^ (_39709 >> uint2(16u));
                    uint _17269 = _17267.y;
                    uint _17273 = _17267.x + (_17269 * 1664525u);
                    uint2 _39710 = uint2(_17273, _17269 + (_17273 * 1664525u));
                    uint2 _17286 = _39710 ^ (_39710 >> uint2(16u));
                    uint2 _17300 = (uint2(_17143 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _17302 = _17300.y;
                    uint _17306 = _17300.x + (_17302 * 1664525u);
                    uint2 _39711 = uint2(_17306, _17302 + (_17306 * 1664525u));
                    uint2 _17319 = _39711 ^ (_39711 >> uint2(16u));
                    uint _17321 = _17319.y;
                    uint _17325 = _17319.x + (_17321 * 1664525u);
                    uint2 _39712 = uint2(_17325, _17321 + (_17325 * 1664525u));
                    uint2 _17338 = _39712 ^ (_39712 >> uint2(16u));
                    uint2 _17352 = (uint2(_17143 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _17354 = _17352.y;
                    uint _17358 = _17352.x + (_17354 * 1664525u);
                    uint2 _39713 = uint2(_17358, _17354 + (_17358 * 1664525u));
                    uint2 _17371 = _39713 ^ (_39713 >> uint2(16u));
                    uint _17373 = _17371.y;
                    uint _17377 = _17371.x + (_17373 * 1664525u);
                    uint2 _39714 = uint2(_17377, _17373 + (_17377 * 1664525u));
                    uint2 _17390 = _39714 ^ (_39714 >> uint2(16u));
                    float _17178 = _17151.x;
                    float2 _12343 = float2(_12232 * 0.300000011920928955078125, 3.0);
                    float2 _17410 = fract(_12343);
                    int2 _17413 = int2(floor(_12343));
                    float2 _17421 = (_17410 * _17410) * (float2(3.0) - (_17410 * 2.0));
                    uint2 _17466 = (uint2(_17413) * uint2(1664525u)) + uint2(1013904223u);
                    uint _17468 = _17466.y;
                    uint _17472 = _17466.x + (_17468 * 1664525u);
                    uint2 _39715 = uint2(_17472, _17468 + (_17472 * 1664525u));
                    uint2 _17485 = _39715 ^ (_39715 >> uint2(16u));
                    uint _17487 = _17485.y;
                    uint _17491 = _17485.x + (_17487 * 1664525u);
                    uint2 _39716 = uint2(_17491, _17487 + (_17491 * 1664525u));
                    uint2 _17504 = _39716 ^ (_39716 >> uint2(16u));
                    uint2 _17518 = (uint2(_17413 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _17520 = _17518.y;
                    uint _17524 = _17518.x + (_17520 * 1664525u);
                    uint2 _39717 = uint2(_17524, _17520 + (_17524 * 1664525u));
                    uint2 _17537 = _39717 ^ (_39717 >> uint2(16u));
                    uint _17539 = _17537.y;
                    uint _17543 = _17537.x + (_17539 * 1664525u);
                    uint2 _39718 = uint2(_17543, _17539 + (_17543 * 1664525u));
                    uint2 _17556 = _39718 ^ (_39718 >> uint2(16u));
                    uint2 _17570 = (uint2(_17413 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _17572 = _17570.y;
                    uint _17576 = _17570.x + (_17572 * 1664525u);
                    uint2 _39719 = uint2(_17576, _17572 + (_17576 * 1664525u));
                    uint2 _17589 = _39719 ^ (_39719 >> uint2(16u));
                    uint _17591 = _17589.y;
                    uint _17595 = _17589.x + (_17591 * 1664525u);
                    uint2 _39720 = uint2(_17595, _17591 + (_17595 * 1664525u));
                    uint2 _17608 = _39720 ^ (_39720 >> uint2(16u));
                    uint2 _17622 = (uint2(_17413 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _17624 = _17622.y;
                    uint _17628 = _17622.x + (_17624 * 1664525u);
                    uint2 _39721 = uint2(_17628, _17624 + (_17628 * 1664525u));
                    uint2 _17641 = _39721 ^ (_39721 >> uint2(16u));
                    uint _17643 = _17641.y;
                    uint _17647 = _17641.x + (_17643 * 1664525u);
                    uint2 _39722 = uint2(_17647, _17643 + (_17647 * 1664525u));
                    uint2 _17660 = _39722 ^ (_39722 >> uint2(16u));
                    float _17448 = _17421.x;
                    float _12347 = fract(((_5111._m0.z * 0.20000000298023223876953125) + (2.0 * mix(mix(float((_17234.x ^ _17234.y) >> 8u) * 5.9604644775390625e-08, float((_17286.x ^ _17286.y) >> 8u) * 5.9604644775390625e-08, _17178), mix(float((_17338.x ^ _17338.y) >> 8u) * 5.9604644775390625e-08, float((_17390.x ^ _17390.y) >> 8u) * 5.9604644775390625e-08, _17178), _17151.y))) + (0.5 * mix(mix(float((_17504.x ^ _17504.y) >> 8u) * 5.9604644775390625e-08, float((_17556.x ^ _17556.y) >> 8u) * 5.9604644775390625e-08, _17448), mix(float((_17608.x ^ _17608.y) >> 8u) * 5.9604644775390625e-08, float((_17660.x ^ _17660.y) >> 8u) * 5.9604644775390625e-08, _17448), _17421.y)));
                    float2 _12356 = float2(_12232 * 0.3300000131130218505859375, _5111._m0.z * 0.2700000107288360595703125) + float2(29.0);
                    float2 _17680 = fract(_12356);
                    int2 _17683 = int2(floor(_12356));
                    float2 _17691 = (_17680 * _17680) * (float2(3.0) - (_17680 * 2.0));
                    uint2 _17736 = (uint2(_17683) * uint2(1664525u)) + uint2(1013904223u);
                    uint _17738 = _17736.y;
                    uint _17742 = _17736.x + (_17738 * 1664525u);
                    uint2 _39723 = uint2(_17742, _17738 + (_17742 * 1664525u));
                    uint2 _17755 = _39723 ^ (_39723 >> uint2(16u));
                    uint _17757 = _17755.y;
                    uint _17761 = _17755.x + (_17757 * 1664525u);
                    uint2 _39724 = uint2(_17761, _17757 + (_17761 * 1664525u));
                    uint2 _17774 = _39724 ^ (_39724 >> uint2(16u));
                    uint2 _17788 = (uint2(_17683 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _17790 = _17788.y;
                    uint _17794 = _17788.x + (_17790 * 1664525u);
                    uint2 _39725 = uint2(_17794, _17790 + (_17794 * 1664525u));
                    uint2 _17807 = _39725 ^ (_39725 >> uint2(16u));
                    uint _17809 = _17807.y;
                    uint _17813 = _17807.x + (_17809 * 1664525u);
                    uint2 _39726 = uint2(_17813, _17809 + (_17813 * 1664525u));
                    uint2 _17826 = _39726 ^ (_39726 >> uint2(16u));
                    uint2 _17840 = (uint2(_17683 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _17842 = _17840.y;
                    uint _17846 = _17840.x + (_17842 * 1664525u);
                    uint2 _39727 = uint2(_17846, _17842 + (_17846 * 1664525u));
                    uint2 _17859 = _39727 ^ (_39727 >> uint2(16u));
                    uint _17861 = _17859.y;
                    uint _17865 = _17859.x + (_17861 * 1664525u);
                    uint2 _39728 = uint2(_17865, _17861 + (_17865 * 1664525u));
                    uint2 _17878 = _39728 ^ (_39728 >> uint2(16u));
                    uint2 _17892 = (uint2(_17683 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _17894 = _17892.y;
                    uint _17898 = _17892.x + (_17894 * 1664525u);
                    uint2 _39729 = uint2(_17898, _17894 + (_17898 * 1664525u));
                    uint2 _17911 = _39729 ^ (_39729 >> uint2(16u));
                    uint _17913 = _17911.y;
                    uint _17917 = _17911.x + (_17913 * 1664525u);
                    uint2 _39730 = uint2(_17917, _17913 + (_17917 * 1664525u));
                    uint2 _17930 = _39730 ^ (_39730 >> uint2(16u));
                    float _17718 = _17691.x;
                    float2 _12384 = float2((_12232 * 0.800000011920928955078125) + (0.300000011920928955078125 * _5111._m0.z), _5111._m0.z * 0.3499999940395355224609375) + float2(91.0);
                    float2 _17950 = fract(_12384);
                    int2 _17953 = int2(floor(_12384));
                    float2 _17961 = (_17950 * _17950) * (float2(3.0) - (_17950 * 2.0));
                    uint2 _18006 = (uint2(_17953) * uint2(1664525u)) + uint2(1013904223u);
                    uint _18008 = _18006.y;
                    uint _18012 = _18006.x + (_18008 * 1664525u);
                    uint2 _39731 = uint2(_18012, _18008 + (_18012 * 1664525u));
                    uint2 _18025 = _39731 ^ (_39731 >> uint2(16u));
                    uint _18027 = _18025.y;
                    uint _18031 = _18025.x + (_18027 * 1664525u);
                    uint2 _39732 = uint2(_18031, _18027 + (_18031 * 1664525u));
                    uint2 _18044 = _39732 ^ (_39732 >> uint2(16u));
                    uint2 _18058 = (uint2(_17953 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _18060 = _18058.y;
                    uint _18064 = _18058.x + (_18060 * 1664525u);
                    uint2 _39733 = uint2(_18064, _18060 + (_18064 * 1664525u));
                    uint2 _18077 = _39733 ^ (_39733 >> uint2(16u));
                    uint _18079 = _18077.y;
                    uint _18083 = _18077.x + (_18079 * 1664525u);
                    uint2 _39734 = uint2(_18083, _18079 + (_18083 * 1664525u));
                    uint2 _18096 = _39734 ^ (_39734 >> uint2(16u));
                    uint2 _18110 = (uint2(_17953 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _18112 = _18110.y;
                    uint _18116 = _18110.x + (_18112 * 1664525u);
                    uint2 _39735 = uint2(_18116, _18112 + (_18116 * 1664525u));
                    uint2 _18129 = _39735 ^ (_39735 >> uint2(16u));
                    uint _18131 = _18129.y;
                    uint _18135 = _18129.x + (_18131 * 1664525u);
                    uint2 _39736 = uint2(_18135, _18131 + (_18135 * 1664525u));
                    uint2 _18148 = _39736 ^ (_39736 >> uint2(16u));
                    uint2 _18162 = (uint2(_17953 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _18164 = _18162.y;
                    uint _18168 = _18162.x + (_18164 * 1664525u);
                    uint2 _39737 = uint2(_18168, _18164 + (_18168 * 1664525u));
                    uint2 _18181 = _39737 ^ (_39737 >> uint2(16u));
                    uint _18183 = _18181.y;
                    uint _18187 = _18181.x + (_18183 * 1664525u);
                    uint2 _39738 = uint2(_18187, _18183 + (_18187 * 1664525u));
                    uint2 _18200 = _39738 ^ (_39738 >> uint2(16u));
                    float _17988 = _17961.x;
                    float2 _12398 = float2(_12232 * 2.099999904632568359375, _5111._m0.z * 1.2999999523162841796875) + float2(47.0);
                    float2 _18220 = fract(_12398);
                    int2 _18223 = int2(floor(_12398));
                    float2 _18231 = (_18220 * _18220) * (float2(3.0) - (_18220 * 2.0));
                    uint2 _18276 = (uint2(_18223) * uint2(1664525u)) + uint2(1013904223u);
                    uint _18278 = _18276.y;
                    uint _18282 = _18276.x + (_18278 * 1664525u);
                    uint2 _39739 = uint2(_18282, _18278 + (_18282 * 1664525u));
                    uint2 _18295 = _39739 ^ (_39739 >> uint2(16u));
                    uint _18297 = _18295.y;
                    uint _18301 = _18295.x + (_18297 * 1664525u);
                    uint2 _39740 = uint2(_18301, _18297 + (_18301 * 1664525u));
                    uint2 _18314 = _39740 ^ (_39740 >> uint2(16u));
                    uint2 _18328 = (uint2(_18223 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _18330 = _18328.y;
                    uint _18334 = _18328.x + (_18330 * 1664525u);
                    uint2 _39741 = uint2(_18334, _18330 + (_18334 * 1664525u));
                    uint2 _18347 = _39741 ^ (_39741 >> uint2(16u));
                    uint _18349 = _18347.y;
                    uint _18353 = _18347.x + (_18349 * 1664525u);
                    uint2 _39742 = uint2(_18353, _18349 + (_18353 * 1664525u));
                    uint2 _18366 = _39742 ^ (_39742 >> uint2(16u));
                    uint2 _18380 = (uint2(_18223 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _18382 = _18380.y;
                    uint _18386 = _18380.x + (_18382 * 1664525u);
                    uint2 _39743 = uint2(_18386, _18382 + (_18386 * 1664525u));
                    uint2 _18399 = _39743 ^ (_39743 >> uint2(16u));
                    uint _18401 = _18399.y;
                    uint _18405 = _18399.x + (_18401 * 1664525u);
                    uint2 _39744 = uint2(_18405, _18401 + (_18405 * 1664525u));
                    uint2 _18418 = _39744 ^ (_39744 >> uint2(16u));
                    uint2 _18432 = (uint2(_18223 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _18434 = _18432.y;
                    uint _18438 = _18432.x + (_18434 * 1664525u);
                    uint2 _39745 = uint2(_18438, _18434 + (_18438 * 1664525u));
                    uint2 _18451 = _39745 ^ (_39745 >> uint2(16u));
                    uint _18453 = _18451.y;
                    uint _18457 = _18451.x + (_18453 * 1664525u);
                    uint2 _39746 = uint2(_18457, _18453 + (_18457 * 1664525u));
                    uint2 _18470 = _39746 ^ (_39746 >> uint2(16u));
                    float _18258 = _18231.x;
                    float3 _12408 = ((float3(0.62000000476837158203125, 0.569999992847442626953125, 0.5) * (0.300000011920928955078125 + (1.5 * dot(mix(mix(_1239.sample(_1239Smplr, float2(_16213.x, (_16213.y + 1.0) / _16189), gradient2d(_16176 * _16227, _16178 * _16227)).xyz, _1239.sample(_1239Smplr, float2(_16283.x, (_16283.y + 1.0) / _16259), gradient2d(_16246 * _16297, _16248 * _16297)).xyz, _12255), _1239.sample(_1239Smplr, float2(_16353.x, (_16353.y + 1.0) / _16329), gradient2d(_16316 * _16367, _16318 * _16367)).xyz, _12261), float3(0.333000004291534423828125))))) * (0.64999997615814208984375 + (0.699999988079071044921875 * dot(mix(mix(_1239.sample(_1239Smplr, float2(_16423.x, (_16423.y + 1.0) / _16399), gradient2d(_16386 * _16437, _16388 * _16437)).xyz, _1239.sample(_1239Smplr, float2(_16493.x, (_16493.y + 1.0) / _16469), gradient2d(_16456 * _16507, _16458 * _16507)).xyz, _12255), _1239.sample(_1239Smplr, float2(_16563.x, (_16563.y + 1.0) / _16539), gradient2d(_16526 * _16577, _16528 * _16577)).xyz, _12261), float3(0.333000004291534423828125))))) * (1.0 - (0.5 * ((((smoothstep(0.0, 0.0500000007450580596923828125, _12347) * (1.0 - smoothstep(0.0500000007450580596923828125, 0.119999997317790985107421875, _12347))) * 0.550000011920928955078125) + (smoothstep(0.89999997615814208984375, 1.0, _12347) * 0.4000000059604644775390625)) * smoothstep(0.4000000059604644775390625, 0.62000000476837158203125, mix(mix(float((_17774.x ^ _17774.y) >> 8u) * 5.9604644775390625e-08, float((_17826.x ^ _17826.y) >> 8u) * 5.9604644775390625e-08, _17718), mix(float((_17878.x ^ _17878.y) >> 8u) * 5.9604644775390625e-08, float((_17930.x ^ _17930.y) >> 8u) * 5.9604644775390625e-08, _17718), _17691.y)))));
                    float _12413 = 0.550000011920928955078125 * fast::max(1.0 - smoothstep(0.0, 0.01200000010430812835693359375, abs(mix(mix(float((_18044.x ^ _18044.y) >> 8u) * 5.9604644775390625e-08, float((_18096.x ^ _18096.y) >> 8u) * 5.9604644775390625e-08, _17988), mix(float((_18148.x ^ _18148.y) >> 8u) * 5.9604644775390625e-08, float((_18200.x ^ _18200.y) >> 8u) * 5.9604644775390625e-08, _17988), _17961.y) - 0.5)), 0.60000002384185791015625 * (1.0 - smoothstep(0.0, 0.017999999225139617919921875, abs(mix(mix(float((_18314.x ^ _18314.y) >> 8u) * 5.9604644775390625e-08, float((_18366.x ^ _18366.y) >> 8u) * 5.9604644775390625e-08, _18258), mix(float((_18418.x ^ _18418.y) >> 8u) * 5.9604644775390625e-08, float((_18470.x ^ _18470.y) >> 8u) * 5.9604644775390625e-08, _18258), _18231.y) - 0.5))));
                    float _12418 = 0.4000000059604644775390625 * ((0.60000002384185791015625 * mix(mix(float((_16694.x ^ _16694.y) >> 8u) * 5.9604644775390625e-08, float((_16746.x ^ _16746.y) >> 8u) * 5.9604644775390625e-08, _16638), mix(float((_16798.x ^ _16798.y) >> 8u) * 5.9604644775390625e-08, float((_16850.x ^ _16850.y) >> 8u) * 5.9604644775390625e-08, _16638), _16611.y)) + (0.4000000059604644775390625 * mix(mix(float((_16964.x ^ _16964.y) >> 8u) * 5.9604644775390625e-08, float((_17016.x ^ _17016.y) >> 8u) * 5.9604644775390625e-08, _16908), mix(float((_17068.x ^ _17068.y) >> 8u) * 5.9604644775390625e-08, float((_17120.x ^ _17120.y) >> 8u) * 5.9604644775390625e-08, _16908), _16881.y)));
                    float4 _11521 = float4(mix(mix(_38212, _13795 * float3(0.300000011920928955078125, 0.2700000107288360595703125, 0.189999997615814208984375), float3(_12171)), ((_12408 * (1.0 - _12413)) * (0.800000011920928955078125 + _12418)) / fast::max(_1084._m0.xyz, float3(0.0500000007450580596923828125)), float3(_12212)), fast::max(fast::max(_38213, _12171 * 0.4000000059604644775390625), smoothstep(0.0500000007450580596923828125, 0.5, _12212))) * select(_5111._m8, _1084._m0, bool4((_1084._m31 & 8) != 0));
                    float4 _38231;
                    if (_11492)
                    {
                        float4 _34734 = _11521;
                        _34734.w = _11521.w * (1.0 - smoothstep(_1084._m24, _1084._m25, _5368));
                        _38231 = _34734;
                    }
                    else
                    {
                        _38231 = _11521;
                    }
                    if ((isunordered(_38231.w, 0.0040000001899898052215576171875) || _38231.w < 0.0040000001899898052215576171875))
                    {
                        break;
                    }
                    float3 _11569 = mix(powr(fast::max((powr(fast::max(_38231.xyz, float3(0.0)), float3(2.2000000476837158203125)) * mix(float3(1.0), _5429, float3(_1084._m19))) + (_38127 * _1084._m19), float3(0.0)), float3(0.4545454680919647216796875)), _383._m6.xyz, _5482);
                    float3 _38324;
                    if (_5496)
                    {
                        float3 _18503 = fast::normalize(_5111._m0 + _10986);
                        float4 _18537 = _955.sample(_955Smplr, float3(-_18503.x, _18503.yz));
                        float _18560 = fast::max(dot(_18503, _383._m31.xyz), 0.0);
                        float _18564 = 1.0 - abs(_18503.z);
                        float _38323;
                        do
                        {
                            if (_383._m7.z <= 0.0)
                            {
                                _38323 = 0.0;
                                break;
                            }
                            float3 _18619 = fast::normalize(_18503);
                            float _18621 = _18619.z;
                            float _38322;
                            if (_18621 > 0.0)
                            {
                                _38322 = fast::clamp((fast::max(_383._m35 - _10939, 0.0) + (_383._m37 * exp((-fast::max(fast::max(_10939, _383._m35) - _383._m35, 0.0)) / _383._m37))) / (_18621 * _383._m7.y), 0.0, 1.0);
                            }
                            else
                            {
                                _38322 = 1.0;
                            }
                            _38323 = (_10912 * (1.0 - smoothstep(0.0, _383._m7.z, _18621))) * mix(_38322, 1.0, _383._m36);
                            break;
                        } while(false);
                        _38324 = mix(_11569, mix((_18537.xyz * _383._m30.xyz) + (_383._m33.xyz * ((((((_18560 * _18560) * _18560) * _18560) * _18564) * _18564) + (0.5 * powr(_18560, 64.0)))), _383._m6.xyz, float3(fast::max(_38323, _383._m6.w * _383._m30.w))), float3(_38191));
                    }
                    else
                    {
                        _38324 = _11569;
                    }
                    float4 _11581 = out.m_5143;
                    float3 _11587 = mix(_11581.xyz, _38324, float3(_38231.w));
                    out.m_5143.x = _11587.x;
                    out.m_5143.y = _11587.y;
                    out.m_5143.z = _11587.z;
                    break;
                } while(false);
            }
        }
        else
        {
            bool _5530 = (_1084._m14 & 6291456) != 0;
            bool _5536;
            if (_5530)
            {
                _5536 = _4278._m2 >= 0;
            }
            else
            {
                _5536 = _5530;
            }
            bool _5544;
            if (_5536)
            {
                _5544 = _4278._m3 != 0;
            }
            else
            {
                _5544 = _5536;
            }
            float2 _36701;
            if (_5536)
            {
                _36701 = gl_FragCoord.xy / float2(_383._m0.zw);
            }
            else
            {
                _36701 = _36698;
            }
            float2 _36708;
            if (_5544)
            {
                float2 _34746 = _36701;
                _34746.x = 1.0 - _36701.x;
                _36708 = _34746;
            }
            else
            {
                _36708 = _36701;
            }
            bool _5576;
            if (_5536)
            {
                _5576 = (_1084._m14 & 16384) == 16384;
            }
            else
            {
                _5576 = _5536;
            }
            float2 _36709;
            if (_5576)
            {
                float3 _5582 = fast::normalize(_5111._m3);
                float3 _18706 = float3(_36698, 1.0);
                float4 _18707 = _1060.sample(_1060Smplr, _18706.xy, uint(rint(_18706.z)));
                float2 _5614 = (fast::normalize(float3x3(_5111._m4, _5111._m5, _5582) * (((_18707.xyz * 2.0) - float3(1.0)) * float3(_1084._m9, _1084._m9, 1.0))) - _5582).xy * _1084._m23;
                float _5617 = -_5614.y;
                float2 _34749 = _5614;
                _34749.y = _5617;
                float2 _36705;
                if (_5544)
                {
                    _36705 = float2(-_5614.x, _5617);
                }
                else
                {
                    _36705 = _34749;
                }
                _36709 = _36708 + _36705;
            }
            else
            {
                _36709 = _36708;
            }
            float4 _36730;
            if (_5536)
            {
                float3 _5639 = float3(_36709, float(_4278._m2));
                _36730 = float4(_5345.sample(_5345Smplr, _5639.xy, uint(rint(_5639.z))).xyz, 1.0);
            }
            else
            {
                float4 _36731;
                if ((_1084._m14 & 33554432) == 33554432)
                {
                    float3 _18777 = transpose(float3x3(_383._m2[0].xyz, _383._m2[1].xyz, _383._m2[2].xyz)) * _383._m2[3].xyz;
                    float3 _18778 = -_18777;
                    float3 _18733 = fast::normalize(_5111._m0 + _18777);
                    float3 _18738 = faceforward(fast::normalize(_5111._m1), _18733, _5111._m1);
                    float _18743 = fast::clamp(1.0 + dot(_18738, _18733), 0.0, 1.0);
                    float3 _18746 = reflect(_18733, _18738);
                    float4 _18794 = _955.sample(_955Smplr, float3(-_18746.x, _18746.yz));
                    float _18817 = fast::max(dot(_18746, _383._m31.xyz), 0.0);
                    float _18821 = 1.0 - abs(_18746.z);
                    float _36729;
                    do
                    {
                        if (_383._m7.z <= 0.0)
                        {
                            _36729 = 0.0;
                            break;
                        }
                        float3 _18876 = fast::normalize(_18746);
                        float _18878 = _18876.z;
                        float _36728;
                        if (_18878 > 0.0)
                        {
                            float _18882 = _18778.z;
                            _36728 = fast::clamp((fast::max(_383._m35 - _18882, 0.0) + (_383._m37 * exp((-fast::max(fast::max(_18882, _383._m35) - _383._m35, 0.0)) / _383._m37))) / (_18878 * _383._m7.y), 0.0, 1.0);
                        }
                        else
                        {
                            _36728 = 1.0;
                        }
                        _36729 = ((_383._m6.w * _383._m34) * (1.0 - smoothstep(0.0, _383._m7.z, _18878))) * mix(_36728, 1.0, _383._m36);
                        break;
                    } while(false);
                    float3 _18805 = mix((_18794.xyz * _383._m30.xyz) + (_383._m33.xyz * ((((((_18817 * _18817) * _18817) * _18817) * _18821) * _18821) + (0.5 * powr(_18817, 64.0)))), _383._m6.xyz, float3(fast::max(_36729, _383._m6.w * _383._m30.w)));
                    _36731 = float4(_18805, mix(0.07999999821186065673828125, 1.0, (((_18743 * _18743) * _18743) * _18743) * _18743));
                }
                else
                {
                    float4 _36732;
                    if ((_1084._m14 & 67108864) == 67108864)
                    {
                        bool _5673 = (_1084._m14 & 16777216) == 16777216;
                        bool _5681;
                        if (_5673)
                        {
                            _5681 = _5368 >= _1084._m25;
                        }
                        else
                        {
                            _5681 = _5673;
                        }
                        if (_5681)
                        {
                            out.m_5143 = float4(0.0);
                            break;
                        }
                        float2 _19096 = float2(_5111._m0.x - _1084._m28, _1084._m29 - _5111._m0.y) * _1084._m30;
                        float2 _19100 = fast::clamp(_19096, float2(0.0), float2(1.0));
                        float2 _19108 = (_19100 * float2(int2(_1243.get_width(), _1243.get_height()))) - float2(0.5);
                        int2 _19111 = int2(floor(_19108));
                        float2 _19113 = fract(_19108);
                        float4 _19818 = _1243.read(uint2(clamp(_19111, int2(0), int2(_1243.get_width(), _1243.get_height()) - int2(1))), 0);
                        float _19821 = _19818.z * 255.0;
                        bool _19822 = _19821 > 254.5;
                        bool _19829;
                        if (_19822)
                        {
                            _19829 = (_19818.x * 255.0) < 254.5;
                        }
                        else
                        {
                            _19829 = _19822;
                        }
                        float _36718;
                        if (_19829)
                        {
                            _36718 = _19818.x * 255.0;
                        }
                        else
                        {
                            _36718 = _19821;
                        }
                        float4 _36719;
                        if (_19829)
                        {
                            _36719 = float4(0.0, 0.0, 0.0, _19818.w);
                        }
                        else
                        {
                            _36719 = _19818;
                        }
                        float4 _19869 = _1243.read(uint2(clamp(_19111 + int2(1, 0), int2(0), int2(_1243.get_width(), _1243.get_height()) - int2(1))), 0);
                        float _19872 = _19869.z * 255.0;
                        bool _19873 = _19872 > 254.5;
                        bool _19880;
                        if (_19873)
                        {
                            _19880 = (_19869.x * 255.0) < 254.5;
                        }
                        else
                        {
                            _19880 = _19873;
                        }
                        float _36720;
                        if (_19880)
                        {
                            _36720 = _19869.x * 255.0;
                        }
                        else
                        {
                            _36720 = _19872;
                        }
                        float4 _36721;
                        if (_19880)
                        {
                            _36721 = float4(0.0, 0.0, 0.0, _19869.w);
                        }
                        else
                        {
                            _36721 = _19869;
                        }
                        float4 _19920 = _1243.read(uint2(clamp(_19111 + int2(0, 1), int2(0), int2(_1243.get_width(), _1243.get_height()) - int2(1))), 0);
                        float _19923 = _19920.z * 255.0;
                        bool _19924 = _19923 > 254.5;
                        bool _19931;
                        if (_19924)
                        {
                            _19931 = (_19920.x * 255.0) < 254.5;
                        }
                        else
                        {
                            _19931 = _19924;
                        }
                        float _36722;
                        if (_19931)
                        {
                            _36722 = _19920.x * 255.0;
                        }
                        else
                        {
                            _36722 = _19923;
                        }
                        float4 _36723;
                        if (_19931)
                        {
                            _36723 = float4(0.0, 0.0, 0.0, _19920.w);
                        }
                        else
                        {
                            _36723 = _19920;
                        }
                        float4 _19971 = _1243.read(uint2(clamp(_19111 + int2(1), int2(0), int2(_1243.get_width(), _1243.get_height()) - int2(1))), 0);
                        float _19974 = _19971.z * 255.0;
                        bool _19975 = _19974 > 254.5;
                        bool _19982;
                        if (_19975)
                        {
                            _19982 = (_19971.x * 255.0) < 254.5;
                        }
                        else
                        {
                            _19982 = _19975;
                        }
                        float _36724;
                        if (_19982)
                        {
                            _36724 = _19971.x * 255.0;
                        }
                        else
                        {
                            _36724 = _19974;
                        }
                        float4 _36725;
                        if (_19982)
                        {
                            _36725 = float4(0.0, 0.0, 0.0, _19971.w);
                        }
                        else
                        {
                            _36725 = _19971;
                        }
                        float _19136 = _19113.x;
                        float4 _19137 = float4(_19136);
                        float _19146 = _19113.y;
                        float4 _19148 = mix(mix(_36719, _36721, _19137), mix(_36723, _36725, _19137), float4(_19146));
                        float _19174 = mix(mix(float(_19829), float(_19880), _19136), mix(float(_19931), float(_19982), _19136), _19146);
                        float2 _19176 = _5111._m0.xy * 1.7000000476837158203125;
                        float2 _20020 = fract(_19176);
                        int2 _20023 = int2(floor(_19176));
                        float2 _20031 = (_20020 * _20020) * (float2(3.0) - (_20020 * 2.0));
                        uint2 _20076 = (uint2(_20023) * uint2(1664525u)) + uint2(1013904223u);
                        uint _20078 = _20076.y;
                        uint _20082 = _20076.x + (_20078 * 1664525u);
                        uint2 _39370 = uint2(_20082, _20078 + (_20082 * 1664525u));
                        uint2 _20095 = _39370 ^ (_39370 >> uint2(16u));
                        uint _20097 = _20095.y;
                        uint _20101 = _20095.x + (_20097 * 1664525u);
                        uint2 _39371 = uint2(_20101, _20097 + (_20101 * 1664525u));
                        uint2 _20114 = _39371 ^ (_39371 >> uint2(16u));
                        uint2 _20128 = (uint2(_20023 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _20130 = _20128.y;
                        uint _20134 = _20128.x + (_20130 * 1664525u);
                        uint2 _39372 = uint2(_20134, _20130 + (_20134 * 1664525u));
                        uint2 _20147 = _39372 ^ (_39372 >> uint2(16u));
                        uint _20149 = _20147.y;
                        uint _20153 = _20147.x + (_20149 * 1664525u);
                        uint2 _39373 = uint2(_20153, _20149 + (_20153 * 1664525u));
                        uint2 _20166 = _39373 ^ (_39373 >> uint2(16u));
                        uint2 _20180 = (uint2(_20023 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _20182 = _20180.y;
                        uint _20186 = _20180.x + (_20182 * 1664525u);
                        uint2 _39374 = uint2(_20186, _20182 + (_20186 * 1664525u));
                        uint2 _20199 = _39374 ^ (_39374 >> uint2(16u));
                        uint _20201 = _20199.y;
                        uint _20205 = _20199.x + (_20201 * 1664525u);
                        uint2 _39375 = uint2(_20205, _20201 + (_20205 * 1664525u));
                        uint2 _20218 = _39375 ^ (_39375 >> uint2(16u));
                        uint2 _20232 = (uint2(_20023 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _20234 = _20232.y;
                        uint _20238 = _20232.x + (_20234 * 1664525u);
                        uint2 _39376 = uint2(_20238, _20234 + (_20238 * 1664525u));
                        uint2 _20251 = _39376 ^ (_39376 >> uint2(16u));
                        uint _20253 = _20251.y;
                        uint _20257 = _20251.x + (_20253 * 1664525u);
                        uint2 _39377 = uint2(_20257, _20253 + (_20257 * 1664525u));
                        uint2 _20270 = _39377 ^ (_39377 >> uint2(16u));
                        float _20058 = _20031.x;
                        float2 _19183 = (_5111._m0.xy * 0.449999988079071044921875) + float2(17.0);
                        float2 _20290 = fract(_19183);
                        int2 _20293 = int2(floor(_19183));
                        float2 _20301 = (_20290 * _20290) * (float2(3.0) - (_20290 * 2.0));
                        uint2 _20346 = (uint2(_20293) * uint2(1664525u)) + uint2(1013904223u);
                        uint _20348 = _20346.y;
                        uint _20352 = _20346.x + (_20348 * 1664525u);
                        uint2 _39378 = uint2(_20352, _20348 + (_20352 * 1664525u));
                        uint2 _20365 = _39378 ^ (_39378 >> uint2(16u));
                        uint _20367 = _20365.y;
                        uint _20371 = _20365.x + (_20367 * 1664525u);
                        uint2 _39379 = uint2(_20371, _20367 + (_20371 * 1664525u));
                        uint2 _20384 = _39379 ^ (_39379 >> uint2(16u));
                        uint2 _20398 = (uint2(_20293 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _20400 = _20398.y;
                        uint _20404 = _20398.x + (_20400 * 1664525u);
                        uint2 _39380 = uint2(_20404, _20400 + (_20404 * 1664525u));
                        uint2 _20417 = _39380 ^ (_39380 >> uint2(16u));
                        uint _20419 = _20417.y;
                        uint _20423 = _20417.x + (_20419 * 1664525u);
                        uint2 _39381 = uint2(_20423, _20419 + (_20423 * 1664525u));
                        uint2 _20436 = _39381 ^ (_39381 >> uint2(16u));
                        uint2 _20450 = (uint2(_20293 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _20452 = _20450.y;
                        uint _20456 = _20450.x + (_20452 * 1664525u);
                        uint2 _39382 = uint2(_20456, _20452 + (_20456 * 1664525u));
                        uint2 _20469 = _39382 ^ (_39382 >> uint2(16u));
                        uint _20471 = _20469.y;
                        uint _20475 = _20469.x + (_20471 * 1664525u);
                        uint2 _39383 = uint2(_20475, _20471 + (_20475 * 1664525u));
                        uint2 _20488 = _39383 ^ (_39383 >> uint2(16u));
                        uint2 _20502 = (uint2(_20293 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _20504 = _20502.y;
                        uint _20508 = _20502.x + (_20504 * 1664525u);
                        uint2 _39384 = uint2(_20508, _20504 + (_20508 * 1664525u));
                        uint2 _20521 = _39384 ^ (_39384 >> uint2(16u));
                        uint _20523 = _20521.y;
                        uint _20527 = _20521.x + (_20523 * 1664525u);
                        uint2 _39385 = uint2(_20527, _20523 + (_20527 * 1664525u));
                        uint2 _20540 = _39385 ^ (_39385 >> uint2(16u));
                        float _20328 = _20301.x;
                        float _19187 = ((mix(mix(float((_20114.x ^ _20114.y) >> 8u) * 5.9604644775390625e-08, float((_20166.x ^ _20166.y) >> 8u) * 5.9604644775390625e-08, _20058), mix(float((_20218.x ^ _20218.y) >> 8u) * 5.9604644775390625e-08, float((_20270.x ^ _20270.y) >> 8u) * 5.9604644775390625e-08, _20058), _20031.y) - 0.5) * 0.5) + ((mix(mix(float((_20384.x ^ _20384.y) >> 8u) * 5.9604644775390625e-08, float((_20436.x ^ _20436.y) >> 8u) * 5.9604644775390625e-08, _20328), mix(float((_20488.x ^ _20488.y) >> 8u) * 5.9604644775390625e-08, float((_20540.x ^ _20540.y) >> 8u) * 5.9604644775390625e-08, _20328), _20301.y) - 0.5) * 0.89999997615814208984375);
                        float _19192 = ((_19148.z * 255.0) - 128.0) * 0.25;
                        float _19195 = _19192 + _19187;
                        float _19197 = fwidth(_19195);
                        float _19198 = fast::max(_19197, 0.0199999995529651641845703125);
                        float _19202 = _19148.x * 15.9375;
                        float _19207 = smoothstep(-_19198, _19198, _19195);
                        float2 _19211 = (_5111._m0.xy * 3.099999904632568359375) + float2(5.0);
                        float2 _20560 = fract(_19211);
                        int2 _20563 = int2(floor(_19211));
                        float2 _20571 = (_20560 * _20560) * (float2(3.0) - (_20560 * 2.0));
                        uint2 _20616 = (uint2(_20563) * uint2(1664525u)) + uint2(1013904223u);
                        uint _20618 = _20616.y;
                        uint _20622 = _20616.x + (_20618 * 1664525u);
                        uint2 _39388 = uint2(_20622, _20618 + (_20622 * 1664525u));
                        uint2 _20635 = _39388 ^ (_39388 >> uint2(16u));
                        uint _20637 = _20635.y;
                        uint _20641 = _20635.x + (_20637 * 1664525u);
                        uint2 _39389 = uint2(_20641, _20637 + (_20641 * 1664525u));
                        uint2 _20654 = _39389 ^ (_39389 >> uint2(16u));
                        uint2 _20668 = (uint2(_20563 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _20670 = _20668.y;
                        uint _20674 = _20668.x + (_20670 * 1664525u);
                        uint2 _39390 = uint2(_20674, _20670 + (_20674 * 1664525u));
                        uint2 _20687 = _39390 ^ (_39390 >> uint2(16u));
                        uint _20689 = _20687.y;
                        uint _20693 = _20687.x + (_20689 * 1664525u);
                        uint2 _39391 = uint2(_20693, _20689 + (_20693 * 1664525u));
                        uint2 _20706 = _39391 ^ (_39391 >> uint2(16u));
                        uint2 _20720 = (uint2(_20563 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _20722 = _20720.y;
                        uint _20726 = _20720.x + (_20722 * 1664525u);
                        uint2 _39392 = uint2(_20726, _20722 + (_20726 * 1664525u));
                        uint2 _20739 = _39392 ^ (_39392 >> uint2(16u));
                        uint _20741 = _20739.y;
                        uint _20745 = _20739.x + (_20741 * 1664525u);
                        uint2 _39393 = uint2(_20745, _20741 + (_20745 * 1664525u));
                        uint2 _20758 = _39393 ^ (_39393 >> uint2(16u));
                        uint2 _20772 = (uint2(_20563 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _20774 = _20772.y;
                        uint _20778 = _20772.x + (_20774 * 1664525u);
                        uint2 _39394 = uint2(_20778, _20774 + (_20778 * 1664525u));
                        uint2 _20791 = _39394 ^ (_39394 >> uint2(16u));
                        uint _20793 = _20791.y;
                        uint _20797 = _20791.x + (_20793 * 1664525u);
                        uint2 _39395 = uint2(_20797, _20793 + (_20797 * 1664525u));
                        uint2 _20810 = _39395 ^ (_39395 >> uint2(16u));
                        float _20598 = _20571.x;
                        float _20607 = mix(mix(float((_20654.x ^ _20654.y) >> 8u) * 5.9604644775390625e-08, float((_20706.x ^ _20706.y) >> 8u) * 5.9604644775390625e-08, _20598), mix(float((_20758.x ^ _20758.y) >> 8u) * 5.9604644775390625e-08, float((_20810.x ^ _20810.y) >> 8u) * 5.9604644775390625e-08, _20598), _20571.y);
                        float2 _19227 = (_5111._m0.xy * 0.89999997615814208984375) + float2(9.0);
                        float2 _20830 = fract(_19227);
                        int2 _20833 = int2(floor(_19227));
                        float2 _20841 = (_20830 * _20830) * (float2(3.0) - (_20830 * 2.0));
                        uint2 _20886 = (uint2(_20833) * uint2(1664525u)) + uint2(1013904223u);
                        uint _20888 = _20886.y;
                        uint _20892 = _20886.x + (_20888 * 1664525u);
                        uint2 _39396 = uint2(_20892, _20888 + (_20892 * 1664525u));
                        uint2 _20905 = _39396 ^ (_39396 >> uint2(16u));
                        uint _20907 = _20905.y;
                        uint _20911 = _20905.x + (_20907 * 1664525u);
                        uint2 _39397 = uint2(_20911, _20907 + (_20911 * 1664525u));
                        uint2 _20924 = _39397 ^ (_39397 >> uint2(16u));
                        uint2 _20938 = (uint2(_20833 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _20940 = _20938.y;
                        uint _20944 = _20938.x + (_20940 * 1664525u);
                        uint2 _39398 = uint2(_20944, _20940 + (_20944 * 1664525u));
                        uint2 _20957 = _39398 ^ (_39398 >> uint2(16u));
                        uint _20959 = _20957.y;
                        uint _20963 = _20957.x + (_20959 * 1664525u);
                        uint2 _39399 = uint2(_20963, _20959 + (_20963 * 1664525u));
                        uint2 _20976 = _39399 ^ (_39399 >> uint2(16u));
                        uint2 _20990 = (uint2(_20833 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _20992 = _20990.y;
                        uint _20996 = _20990.x + (_20992 * 1664525u);
                        uint2 _39400 = uint2(_20996, _20992 + (_20996 * 1664525u));
                        uint2 _21009 = _39400 ^ (_39400 >> uint2(16u));
                        uint _21011 = _21009.y;
                        uint _21015 = _21009.x + (_21011 * 1664525u);
                        uint2 _39401 = uint2(_21015, _21011 + (_21015 * 1664525u));
                        uint2 _21028 = _39401 ^ (_39401 >> uint2(16u));
                        uint2 _21042 = (uint2(_20833 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _21044 = _21042.y;
                        uint _21048 = _21042.x + (_21044 * 1664525u);
                        uint2 _39402 = uint2(_21048, _21044 + (_21048 * 1664525u));
                        uint2 _21061 = _39402 ^ (_39402 >> uint2(16u));
                        uint _21063 = _21061.y;
                        uint _21067 = _21061.x + (_21063 * 1664525u);
                        uint2 _39403 = uint2(_21067, _21063 + (_21067 * 1664525u));
                        uint2 _21080 = _39403 ^ (_39403 >> uint2(16u));
                        float _20868 = _20841.x;
                        float _19231 = (smoothstep((-2.400000095367431640625) + (1.60000002384185791015625 * _20607), (-0.20000000298023223876953125) + (0.60000002384185791015625 * _20607), _19195) * (1.0 - _19207)) * (0.300000011920928955078125 + (0.699999988079071044921875 * mix(mix(float((_20924.x ^ _20924.y) >> 8u) * 5.9604644775390625e-08, float((_20976.x ^ _20976.y) >> 8u) * 5.9604644775390625e-08, _20868), mix(float((_21028.x ^ _21028.y) >> 8u) * 5.9604644775390625e-08, float((_21080.x ^ _21080.y) >> 8u) * 5.9604644775390625e-08, _20868), _20841.y)));
                        float2 _19233 = _5111._m0.xy * 0.23299999535083770751953125;
                        float2 _21096 = dfdx(_19233);
                        float2 _21098 = dfdy(_19233);
                        float2 _21102 = float2(int2(_1239.get_width(), _1239.get_height()));
                        float _21106 = _21102.x;
                        float _21109 = floor((_21102.y / _21106) + 0.5);
                        float _21125 = (0.5 * exp2(log2(fast::max(fast::max(length(_21096), length(_21098)) * _21106, 1.0)))) / _21106;
                        float2 _21133 = fast::clamp(fract(_19233), float2(_21125), float2(1.0 - _21125));
                        float2 _21147 = float2(1.0, 1.0 / _21109);
                        float3 _21155 = _1239.sample(_1239Smplr, float2(_21133.x, _21133.y / _21109), gradient2d(_21096 * _21147, _21098 * _21147)).xyz;
                        float2 _19240 = float2(_5111._m0.y, -_5111._m0.x);
                        float2 _19243 = (_19240 * 0.06170000135898590087890625) + float2(0.310000002384185791015625);
                        float2 _21166 = dfdx(_19243);
                        float2 _21168 = dfdy(_19243);
                        float2 _21172 = float2(int2(_1239.get_width(), _1239.get_height()));
                        float _21176 = _21172.x;
                        float _21179 = floor((_21172.y / _21176) + 0.5);
                        float _21195 = (0.5 * exp2(log2(fast::max(fast::max(length(_21166), length(_21168)) * _21176, 1.0)))) / _21176;
                        float2 _21203 = fast::clamp(fract(_19243), float2(_21195), float2(1.0 - _21195));
                        float2 _21217 = float2(1.0, 1.0 / _21179);
                        float2 _19257 = float2(1.0) / float2(int2(_1243.get_width(), _1243.get_height()));
                        float2 _19262 = float2(_19257.x, 0.0);
                        float2 _19279 = float2(0.0, _19257.y);
                        float _19297 = floor((_19148.y * 255.0) + 0.5) * 0.012271846644580364227294921875;
                        float2 _19318 = (_5111._m0.xy * 0.10999999940395355224609375) + float2(3.0);
                        float2 _21240 = fract(_19318);
                        int2 _21243 = int2(floor(_19318));
                        float2 _21251 = (_21240 * _21240) * (float2(3.0) - (_21240 * 2.0));
                        uint2 _21296 = (uint2(_21243) * uint2(1664525u)) + uint2(1013904223u);
                        uint _21298 = _21296.y;
                        uint _21302 = _21296.x + (_21298 * 1664525u);
                        uint2 _39404 = uint2(_21302, _21298 + (_21302 * 1664525u));
                        uint2 _21315 = _39404 ^ (_39404 >> uint2(16u));
                        uint _21317 = _21315.y;
                        uint _21321 = _21315.x + (_21317 * 1664525u);
                        uint2 _39405 = uint2(_21321, _21317 + (_21321 * 1664525u));
                        uint2 _21334 = _39405 ^ (_39405 >> uint2(16u));
                        uint2 _21348 = (uint2(_21243 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _21350 = _21348.y;
                        uint _21354 = _21348.x + (_21350 * 1664525u);
                        uint2 _39406 = uint2(_21354, _21350 + (_21354 * 1664525u));
                        uint2 _21367 = _39406 ^ (_39406 >> uint2(16u));
                        uint _21369 = _21367.y;
                        uint _21373 = _21367.x + (_21369 * 1664525u);
                        uint2 _39407 = uint2(_21373, _21369 + (_21373 * 1664525u));
                        uint2 _21386 = _39407 ^ (_39407 >> uint2(16u));
                        uint2 _21400 = (uint2(_21243 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _21402 = _21400.y;
                        uint _21406 = _21400.x + (_21402 * 1664525u);
                        uint2 _39408 = uint2(_21406, _21402 + (_21406 * 1664525u));
                        uint2 _21419 = _39408 ^ (_39408 >> uint2(16u));
                        uint _21421 = _21419.y;
                        uint _21425 = _21419.x + (_21421 * 1664525u);
                        uint2 _39409 = uint2(_21425, _21421 + (_21425 * 1664525u));
                        uint2 _21438 = _39409 ^ (_39409 >> uint2(16u));
                        uint2 _21452 = (uint2(_21243 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _21454 = _21452.y;
                        uint _21458 = _21452.x + (_21454 * 1664525u);
                        uint2 _39410 = uint2(_21458, _21454 + (_21458 * 1664525u));
                        uint2 _21471 = _39410 ^ (_39410 >> uint2(16u));
                        uint _21473 = _21471.y;
                        uint _21477 = _21471.x + (_21473 * 1664525u);
                        uint2 _39411 = uint2(_21477, _21473 + (_21477 * 1664525u));
                        uint2 _21490 = _39411 ^ (_39411 >> uint2(16u));
                        float _21278 = _21251.x;
                        float _19322 = ((_19202 - _19192) * ((dot(float2(_1243.sample(_1243Smplr, (_19100 + _19262)).z - _1243.sample(_1243Smplr, (_19100 - _19262)).z, _1243.sample(_1243Smplr, (_19100 - _19279)).z - _1243.sample(_1243Smplr, (_19100 + _19279)).z), float2(-sin(_19297), cos(_19297))) > 0.0) ? (-1.0) : 1.0)) - (0.4000000059604644775390625 * (mix(mix(float((_21334.x ^ _21334.y) >> 8u) * 5.9604644775390625e-08, float((_21386.x ^ _21386.y) >> 8u) * 5.9604644775390625e-08, _21278), mix(float((_21438.x ^ _21438.y) >> 8u) * 5.9604644775390625e-08, float((_21490.x ^ _21490.y) >> 8u) * 5.9604644775390625e-08, _21278), _21251.y) - 0.5));
                        float _19325 = 1.0 - smoothstep(3.599999904632568359375, 5.0, _19202);
                        float2 _19339 = (_5111._m0.xy * 0.070000000298023223876953125) + float2(41.0);
                        float2 _21510 = fract(_19339);
                        int2 _21513 = int2(floor(_19339));
                        float2 _21521 = (_21510 * _21510) * (float2(3.0) - (_21510 * 2.0));
                        uint2 _21566 = (uint2(_21513) * uint2(1664525u)) + uint2(1013904223u);
                        uint _21568 = _21566.y;
                        uint _21572 = _21566.x + (_21568 * 1664525u);
                        uint2 _39412 = uint2(_21572, _21568 + (_21572 * 1664525u));
                        uint2 _21585 = _39412 ^ (_39412 >> uint2(16u));
                        uint _21587 = _21585.y;
                        uint _21591 = _21585.x + (_21587 * 1664525u);
                        uint2 _39413 = uint2(_21591, _21587 + (_21591 * 1664525u));
                        uint2 _21604 = _39413 ^ (_39413 >> uint2(16u));
                        uint2 _21618 = (uint2(_21513 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _21620 = _21618.y;
                        uint _21624 = _21618.x + (_21620 * 1664525u);
                        uint2 _39414 = uint2(_21624, _21620 + (_21624 * 1664525u));
                        uint2 _21637 = _39414 ^ (_39414 >> uint2(16u));
                        uint _21639 = _21637.y;
                        uint _21643 = _21637.x + (_21639 * 1664525u);
                        uint2 _39415 = uint2(_21643, _21639 + (_21643 * 1664525u));
                        uint2 _21656 = _39415 ^ (_39415 >> uint2(16u));
                        uint2 _21670 = (uint2(_21513 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _21672 = _21670.y;
                        uint _21676 = _21670.x + (_21672 * 1664525u);
                        uint2 _39416 = uint2(_21676, _21672 + (_21676 * 1664525u));
                        uint2 _21689 = _39416 ^ (_39416 >> uint2(16u));
                        uint _21691 = _21689.y;
                        uint _21695 = _21689.x + (_21691 * 1664525u);
                        uint2 _39417 = uint2(_21695, _21691 + (_21695 * 1664525u));
                        uint2 _21708 = _39417 ^ (_39417 >> uint2(16u));
                        uint2 _21722 = (uint2(_21513 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _21724 = _21722.y;
                        uint _21728 = _21722.x + (_21724 * 1664525u);
                        uint2 _39418 = uint2(_21728, _21724 + (_21728 * 1664525u));
                        uint2 _21741 = _39418 ^ (_39418 >> uint2(16u));
                        uint _21743 = _21741.y;
                        uint _21747 = _21741.x + (_21743 * 1664525u);
                        uint2 _39419 = uint2(_21747, _21743 + (_21747 * 1664525u));
                        uint2 _21760 = _39419 ^ (_39419 >> uint2(16u));
                        float _21548 = _21521.x;
                        float2 _19354 = (_5111._m0.xy * 0.800000011920928955078125) + float2(71.0);
                        float2 _21780 = fract(_19354);
                        int2 _21783 = int2(floor(_19354));
                        float2 _21791 = (_21780 * _21780) * (float2(3.0) - (_21780 * 2.0));
                        uint2 _21836 = (uint2(_21783) * uint2(1664525u)) + uint2(1013904223u);
                        uint _21838 = _21836.y;
                        uint _21842 = _21836.x + (_21838 * 1664525u);
                        uint2 _39420 = uint2(_21842, _21838 + (_21842 * 1664525u));
                        uint2 _21855 = _39420 ^ (_39420 >> uint2(16u));
                        uint _21857 = _21855.y;
                        uint _21861 = _21855.x + (_21857 * 1664525u);
                        uint2 _39421 = uint2(_21861, _21857 + (_21861 * 1664525u));
                        uint2 _21874 = _39421 ^ (_39421 >> uint2(16u));
                        uint2 _21888 = (uint2(_21783 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _21890 = _21888.y;
                        uint _21894 = _21888.x + (_21890 * 1664525u);
                        uint2 _39422 = uint2(_21894, _21890 + (_21894 * 1664525u));
                        uint2 _21907 = _39422 ^ (_39422 >> uint2(16u));
                        uint _21909 = _21907.y;
                        uint _21913 = _21907.x + (_21909 * 1664525u);
                        uint2 _39423 = uint2(_21913, _21909 + (_21913 * 1664525u));
                        uint2 _21926 = _39423 ^ (_39423 >> uint2(16u));
                        uint2 _21940 = (uint2(_21783 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _21942 = _21940.y;
                        uint _21946 = _21940.x + (_21942 * 1664525u);
                        uint2 _39424 = uint2(_21946, _21942 + (_21946 * 1664525u));
                        uint2 _21959 = _39424 ^ (_39424 >> uint2(16u));
                        uint _21961 = _21959.y;
                        uint _21965 = _21959.x + (_21961 * 1664525u);
                        uint2 _39425 = uint2(_21965, _21961 + (_21965 * 1664525u));
                        uint2 _21978 = _39425 ^ (_39425 >> uint2(16u));
                        uint2 _21992 = (uint2(_21783 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _21994 = _21992.y;
                        uint _21998 = _21992.x + (_21994 * 1664525u);
                        uint2 _39426 = uint2(_21998, _21994 + (_21998 * 1664525u));
                        uint2 _22011 = _39426 ^ (_39426 >> uint2(16u));
                        uint _22013 = _22011.y;
                        uint _22017 = _22011.x + (_22013 * 1664525u);
                        uint2 _39427 = uint2(_22017, _22013 + (_22017 * 1664525u));
                        uint2 _22030 = _39427 ^ (_39427 >> uint2(16u));
                        float _21818 = _21791.x;
                        float2 _19360 = (_5111._m0.xy * 0.12999999523162841796875) + float2(5.0);
                        float2 _22050 = fract(_19360);
                        int2 _22053 = int2(floor(_19360));
                        float2 _22061 = (_22050 * _22050) * (float2(3.0) - (_22050 * 2.0));
                        uint2 _22106 = (uint2(_22053) * uint2(1664525u)) + uint2(1013904223u);
                        uint _22108 = _22106.y;
                        uint _22112 = _22106.x + (_22108 * 1664525u);
                        uint2 _39428 = uint2(_22112, _22108 + (_22112 * 1664525u));
                        uint2 _22125 = _39428 ^ (_39428 >> uint2(16u));
                        uint _22127 = _22125.y;
                        uint _22131 = _22125.x + (_22127 * 1664525u);
                        uint2 _39429 = uint2(_22131, _22127 + (_22131 * 1664525u));
                        uint2 _22144 = _39429 ^ (_39429 >> uint2(16u));
                        uint2 _22158 = (uint2(_22053 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _22160 = _22158.y;
                        uint _22164 = _22158.x + (_22160 * 1664525u);
                        uint2 _39430 = uint2(_22164, _22160 + (_22164 * 1664525u));
                        uint2 _22177 = _39430 ^ (_39430 >> uint2(16u));
                        uint _22179 = _22177.y;
                        uint _22183 = _22177.x + (_22179 * 1664525u);
                        uint2 _39431 = uint2(_22183, _22179 + (_22183 * 1664525u));
                        uint2 _22196 = _39431 ^ (_39431 >> uint2(16u));
                        uint2 _22210 = (uint2(_22053 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _22212 = _22210.y;
                        uint _22216 = _22210.x + (_22212 * 1664525u);
                        uint2 _39432 = uint2(_22216, _22212 + (_22216 * 1664525u));
                        uint2 _22229 = _39432 ^ (_39432 >> uint2(16u));
                        uint _22231 = _22229.y;
                        uint _22235 = _22229.x + (_22231 * 1664525u);
                        uint2 _39433 = uint2(_22235, _22231 + (_22235 * 1664525u));
                        uint2 _22248 = _39433 ^ (_39433 >> uint2(16u));
                        uint2 _22262 = (uint2(_22053 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _22264 = _22262.y;
                        uint _22268 = _22262.x + (_22264 * 1664525u);
                        uint2 _39434 = uint2(_22268, _22264 + (_22268 * 1664525u));
                        uint2 _22281 = _39434 ^ (_39434 >> uint2(16u));
                        uint _22283 = _22281.y;
                        uint _22287 = _22281.x + (_22283 * 1664525u);
                        uint2 _39435 = uint2(_22287, _22283 + (_22287 * 1664525u));
                        uint2 _22300 = _39435 ^ (_39435 >> uint2(16u));
                        float _22088 = _22061.x;
                        float _19377 = ((((1.0 - smoothstep(0.25, 0.64999997615814208984375, abs(_19322))) * (1.0 - smoothstep(3.400000095367431640625, 3.7999999523162841796875, _19202))) * _19325) * _19207) * (smoothstep(0.449999988079071044921875, 0.699999988079071044921875, mix(mix(float((_21874.x ^ _21874.y) >> 8u) * 5.9604644775390625e-08, float((_21926.x ^ _21926.y) >> 8u) * 5.9604644775390625e-08, _21818), mix(float((_21978.x ^ _21978.y) >> 8u) * 5.9604644775390625e-08, float((_22030.x ^ _22030.y) >> 8u) * 5.9604644775390625e-08, _21818), _21791.y)) * smoothstep(0.300000011920928955078125, 0.60000002384185791015625, mix(mix(float((_22144.x ^ _22144.y) >> 8u) * 5.9604644775390625e-08, float((_22196.x ^ _22196.y) >> 8u) * 5.9604644775390625e-08, _22088), mix(float((_22248.x ^ _22248.y) >> 8u) * 5.9604644775390625e-08, float((_22300.x ^ _22300.y) >> 8u) * 5.9604644775390625e-08, _22088), _22061.y)));
                        float3 _19382 = (_21155 * (0.64999997615814208984375 + (0.699999988079071044921875 * dot(_1239.sample(_1239Smplr, float2(_21203.x, _21203.y / _21179), gradient2d(_21166 * _21217, _21168 * _21217)).xyz, float3(0.333000004291534423828125))))) * (1.0 - (0.12999999523162841796875 * (((fast::max(1.0 - smoothstep(0.0, 0.300000011920928955078125, abs(_19322 + 0.75)), 1.0 - smoothstep(0.0, 0.300000011920928955078125, abs(_19322 - 0.75))) * smoothstep(0.25, 0.64999997615814208984375, mix(mix(float((_21604.x ^ _21604.y) >> 8u) * 5.9604644775390625e-08, float((_21656.x ^ _21656.y) >> 8u) * 5.9604644775390625e-08, _21548), mix(float((_21708.x ^ _21708.y) >> 8u) * 5.9604644775390625e-08, float((_21760.x ^ _21760.y) >> 8u) * 5.9604644775390625e-08, _21548), _21521.y))) * _19325) * _19207)));
                        float3 _19389 = mix(_19382, _19382 * float3(0.7200000286102294921875, 0.800000011920928955078125, 0.5), float3(0.60000002384185791015625 * _19377));
                        float3 _19396 = mix(_19389, _19389 * float3(0.7200000286102294921875, 0.800000011920928955078125, 0.5), float3(_19231 * 0.89999997615814208984375));
                        float _19403 = _19096.x;
                        float _19404 = step(0.0, _19403);
                        float _19407 = step(_19403, 1.0);
                        float _19410 = _19096.y;
                        float _19411 = step(0.0, _19410);
                        float _19415 = step(_19410, 1.0);
                        float _19418 = fast::max(_19207 * 0.949999988079071044921875, _19231 * 0.550000011920928955078125) * (((_19404 * _19407) * _19411) * _19415);
                        float3 _36726;
                        float _36727;
                        if ((floor((float(int2(_1239.get_width(), _1239.get_height()).y) / float(int2(_1239.get_width(), _1239.get_height()).x)) + 0.5) > 2.5) && (_19174 > 0.00999999977648258209228515625))
                        {
                            float _19442 = ((mix(mix(_36718, _36720, _19136), mix(_36722, _36724, _19136), _19146) - 128.0) * 0.25) + _19187;
                            float _19445 = fast::max(fwidth(_19442), 0.0199999995529651641845703125);
                            float _19470 = ((((smoothstep(-_19445, _19445, _19442) * smoothstep(0.300000011920928955078125, 0.699999988079071044921875, _19174)) * _19404) * _19407) * _19411) * _19415;
                            float2 _19474 = (_5111._m0.xy * 0.85000002384185791015625) + float2(0.12999999523162841796875);
                            float2 _22316 = dfdx(_19474);
                            float2 _22318 = dfdy(_19474);
                            float2 _22322 = float2(int2(_1239.get_width(), _1239.get_height()));
                            float _22326 = _22322.x;
                            float _22329 = floor((_22322.y / _22326) + 0.5);
                            float _22345 = (0.5 * exp2(log2(fast::max(fast::max(length(_22316), length(_22318)) * _22326, 1.0)))) / _22326;
                            float2 _22353 = fast::clamp(fract(_19474), float2(_22345), float2(1.0 - _22345));
                            float2 _22367 = float2(1.0, 1.0 / _22329);
                            float2 _19484 = (_19240 * 0.23090000450611114501953125) + float2(0.4099999964237213134765625);
                            float2 _22386 = dfdx(_19484);
                            float2 _22388 = dfdy(_19484);
                            float2 _22392 = float2(int2(_1239.get_width(), _1239.get_height()));
                            float _22396 = _22392.x;
                            float _22399 = floor((_22392.y / _22396) + 0.5);
                            float _22415 = (0.5 * exp2(log2(fast::max(fast::max(length(_22386), length(_22388)) * _22396, 1.0)))) / _22396;
                            float2 _22423 = fast::clamp(fract(_19484), float2(_22415), float2(1.0 - _22415));
                            float2 _22437 = float2(1.0, 1.0 / _22399);
                            _36727 = fast::max(_19418 * (1.0 - _19470), _19470 * 0.9700000286102294921875);
                            _36726 = mix(_19396, (_1239.sample(_1239Smplr, float2(_22353.x, (_22353.y + 2.0) / _22329), gradient2d(_22316 * _22367, _22318 * _22367)).xyz * (0.699999988079071044921875 + (0.60000002384185791015625 * dot(_1239.sample(_1239Smplr, float2(_22423.x, (_22423.y + 2.0) / _22399), gradient2d(_22386 * _22437, _22388 * _22437)).xyz, float3(0.333000004291534423828125))))) / fast::max(_1084._m0.xyz, float3(0.0500000007450580596923828125)), float3(_19470));
                        }
                        else
                        {
                            _36727 = _19418;
                            _36726 = _19396;
                        }
                        float _19513 = _19148.w * 63.75;
                        float2 _19517 = (_5111._m0.xy * 0.699999988079071044921875) + float2(83.0);
                        float2 _22460 = fract(_19517);
                        int2 _22463 = int2(floor(_19517));
                        float2 _22471 = (_22460 * _22460) * (float2(3.0) - (_22460 * 2.0));
                        uint2 _22516 = (uint2(_22463) * uint2(1664525u)) + uint2(1013904223u);
                        uint _22518 = _22516.y;
                        uint _22522 = _22516.x + (_22518 * 1664525u);
                        uint2 _39437 = uint2(_22522, _22518 + (_22522 * 1664525u));
                        uint2 _22535 = _39437 ^ (_39437 >> uint2(16u));
                        uint _22537 = _22535.y;
                        uint _22541 = _22535.x + (_22537 * 1664525u);
                        uint2 _39438 = uint2(_22541, _22537 + (_22541 * 1664525u));
                        uint2 _22554 = _39438 ^ (_39438 >> uint2(16u));
                        uint2 _22568 = (uint2(_22463 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _22570 = _22568.y;
                        uint _22574 = _22568.x + (_22570 * 1664525u);
                        uint2 _39439 = uint2(_22574, _22570 + (_22574 * 1664525u));
                        uint2 _22587 = _39439 ^ (_39439 >> uint2(16u));
                        uint _22589 = _22587.y;
                        uint _22593 = _22587.x + (_22589 * 1664525u);
                        uint2 _39440 = uint2(_22593, _22589 + (_22593 * 1664525u));
                        uint2 _22606 = _39440 ^ (_39440 >> uint2(16u));
                        uint2 _22620 = (uint2(_22463 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _22622 = _22620.y;
                        uint _22626 = _22620.x + (_22622 * 1664525u);
                        uint2 _39441 = uint2(_22626, _22622 + (_22626 * 1664525u));
                        uint2 _22639 = _39441 ^ (_39441 >> uint2(16u));
                        uint _22641 = _22639.y;
                        uint _22645 = _22639.x + (_22641 * 1664525u);
                        uint2 _39442 = uint2(_22645, _22641 + (_22645 * 1664525u));
                        uint2 _22658 = _39442 ^ (_39442 >> uint2(16u));
                        uint2 _22672 = (uint2(_22463 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _22674 = _22672.y;
                        uint _22678 = _22672.x + (_22674 * 1664525u);
                        uint2 _39443 = uint2(_22678, _22674 + (_22678 * 1664525u));
                        uint2 _22691 = _39443 ^ (_39443 >> uint2(16u));
                        uint _22693 = _22691.y;
                        uint _22697 = _22691.x + (_22693 * 1664525u);
                        uint2 _39444 = uint2(_22697, _22693 + (_22697 * 1664525u));
                        uint2 _22710 = _39444 ^ (_39444 >> uint2(16u));
                        float _22498 = _22471.x;
                        float _19520 = (mix(mix(float((_22554.x ^ _22554.y) >> 8u) * 5.9604644775390625e-08, float((_22606.x ^ _22606.y) >> 8u) * 5.9604644775390625e-08, _22498), mix(float((_22658.x ^ _22658.y) >> 8u) * 5.9604644775390625e-08, float((_22710.x ^ _22710.y) >> 8u) * 5.9604644775390625e-08, _22498), _22471.y) - 0.5) * 1.60000002384185791015625;
                        float _19531 = (1.0 - smoothstep(1.0 + _19520, 3.0 + _19520, _19513)) * (1.0 - step(60.0, _19513));
                        float3 _19543 = fast::normalize(_5111._m1);
                        float2 _19547 = (_5111._m0.xy * 0.60000002384185791015625) + float2(23.0);
                        float2 _22730 = fract(_19547);
                        int2 _22733 = int2(floor(_19547));
                        float2 _22741 = (_22730 * _22730) * (float2(3.0) - (_22730 * 2.0));
                        uint2 _22786 = (uint2(_22733) * uint2(1664525u)) + uint2(1013904223u);
                        uint _22788 = _22786.y;
                        uint _22792 = _22786.x + (_22788 * 1664525u);
                        uint2 _39445 = uint2(_22792, _22788 + (_22792 * 1664525u));
                        uint2 _22805 = _39445 ^ (_39445 >> uint2(16u));
                        uint _22807 = _22805.y;
                        uint _22811 = _22805.x + (_22807 * 1664525u);
                        uint2 _39446 = uint2(_22811, _22807 + (_22811 * 1664525u));
                        uint2 _22824 = _39446 ^ (_39446 >> uint2(16u));
                        uint2 _22838 = (uint2(_22733 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _22840 = _22838.y;
                        uint _22844 = _22838.x + (_22840 * 1664525u);
                        uint2 _39447 = uint2(_22844, _22840 + (_22844 * 1664525u));
                        uint2 _22857 = _39447 ^ (_39447 >> uint2(16u));
                        uint _22859 = _22857.y;
                        uint _22863 = _22857.x + (_22859 * 1664525u);
                        uint2 _39448 = uint2(_22863, _22859 + (_22863 * 1664525u));
                        uint2 _22876 = _39448 ^ (_39448 >> uint2(16u));
                        uint2 _22890 = (uint2(_22733 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _22892 = _22890.y;
                        uint _22896 = _22890.x + (_22892 * 1664525u);
                        uint2 _39449 = uint2(_22896, _22892 + (_22896 * 1664525u));
                        uint2 _22909 = _39449 ^ (_39449 >> uint2(16u));
                        uint _22911 = _22909.y;
                        uint _22915 = _22909.x + (_22911 * 1664525u);
                        uint2 _39450 = uint2(_22915, _22911 + (_22915 * 1664525u));
                        uint2 _22928 = _39450 ^ (_39450 >> uint2(16u));
                        uint2 _22942 = (uint2(_22733 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _22944 = _22942.y;
                        uint _22948 = _22942.x + (_22944 * 1664525u);
                        uint2 _39451 = uint2(_22948, _22944 + (_22948 * 1664525u));
                        uint2 _22961 = _39451 ^ (_39451 >> uint2(16u));
                        uint _22963 = _22961.y;
                        uint _22967 = _22961.x + (_22963 * 1664525u);
                        uint2 _39452 = uint2(_22967, _22963 + (_22967 * 1664525u));
                        uint2 _22980 = _39452 ^ (_39452 >> uint2(16u));
                        float _22768 = _22741.x;
                        float2 _19554 = (_5111._m0.xy * 2.7000000476837158203125) + float2(5.0);
                        float2 _23000 = fract(_19554);
                        int2 _23003 = int2(floor(_19554));
                        float2 _23011 = (_23000 * _23000) * (float2(3.0) - (_23000 * 2.0));
                        uint2 _23056 = (uint2(_23003) * uint2(1664525u)) + uint2(1013904223u);
                        uint _23058 = _23056.y;
                        uint _23062 = _23056.x + (_23058 * 1664525u);
                        uint2 _39453 = uint2(_23062, _23058 + (_23062 * 1664525u));
                        uint2 _23075 = _39453 ^ (_39453 >> uint2(16u));
                        uint _23077 = _23075.y;
                        uint _23081 = _23075.x + (_23077 * 1664525u);
                        uint2 _39454 = uint2(_23081, _23077 + (_23081 * 1664525u));
                        uint2 _23094 = _39454 ^ (_39454 >> uint2(16u));
                        uint2 _23108 = (uint2(_23003 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _23110 = _23108.y;
                        uint _23114 = _23108.x + (_23110 * 1664525u);
                        uint2 _39455 = uint2(_23114, _23110 + (_23114 * 1664525u));
                        uint2 _23127 = _39455 ^ (_39455 >> uint2(16u));
                        uint _23129 = _23127.y;
                        uint _23133 = _23127.x + (_23129 * 1664525u);
                        uint2 _39456 = uint2(_23133, _23129 + (_23133 * 1664525u));
                        uint2 _23146 = _39456 ^ (_39456 >> uint2(16u));
                        uint2 _23160 = (uint2(_23003 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _23162 = _23160.y;
                        uint _23166 = _23160.x + (_23162 * 1664525u);
                        uint2 _39457 = uint2(_23166, _23162 + (_23166 * 1664525u));
                        uint2 _23179 = _39457 ^ (_39457 >> uint2(16u));
                        uint _23181 = _23179.y;
                        uint _23185 = _23179.x + (_23181 * 1664525u);
                        uint2 _39458 = uint2(_23185, _23181 + (_23185 * 1664525u));
                        uint2 _23198 = _39458 ^ (_39458 >> uint2(16u));
                        uint2 _23212 = (uint2(_23003 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _23214 = _23212.y;
                        uint _23218 = _23212.x + (_23214 * 1664525u);
                        uint2 _39459 = uint2(_23218, _23214 + (_23218 * 1664525u));
                        uint2 _23231 = _39459 ^ (_39459 >> uint2(16u));
                        uint _23233 = _23231.y;
                        uint _23237 = _23231.x + (_23233 * 1664525u);
                        uint2 _39460 = uint2(_23237, _23233 + (_23237 * 1664525u));
                        uint2 _23250 = _39460 ^ (_39460 >> uint2(16u));
                        float _23038 = _23011.x;
                        float2 _19562 = (_5111._m0.xy * 9.0) + float2(71.0);
                        float2 _23270 = fract(_19562);
                        int2 _23273 = int2(floor(_19562));
                        float2 _23281 = (_23270 * _23270) * (float2(3.0) - (_23270 * 2.0));
                        uint2 _23326 = (uint2(_23273) * uint2(1664525u)) + uint2(1013904223u);
                        uint _23328 = _23326.y;
                        uint _23332 = _23326.x + (_23328 * 1664525u);
                        uint2 _39461 = uint2(_23332, _23328 + (_23332 * 1664525u));
                        uint2 _23345 = _39461 ^ (_39461 >> uint2(16u));
                        uint _23347 = _23345.y;
                        uint _23351 = _23345.x + (_23347 * 1664525u);
                        uint2 _39462 = uint2(_23351, _23347 + (_23351 * 1664525u));
                        uint2 _23364 = _39462 ^ (_39462 >> uint2(16u));
                        uint2 _23378 = (uint2(_23273 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _23380 = _23378.y;
                        uint _23384 = _23378.x + (_23380 * 1664525u);
                        uint2 _39463 = uint2(_23384, _23380 + (_23384 * 1664525u));
                        uint2 _23397 = _39463 ^ (_39463 >> uint2(16u));
                        uint _23399 = _23397.y;
                        uint _23403 = _23397.x + (_23399 * 1664525u);
                        uint2 _39464 = uint2(_23403, _23399 + (_23403 * 1664525u));
                        uint2 _23416 = _39464 ^ (_39464 >> uint2(16u));
                        uint2 _23430 = (uint2(_23273 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _23432 = _23430.y;
                        uint _23436 = _23430.x + (_23432 * 1664525u);
                        uint2 _39465 = uint2(_23436, _23432 + (_23436 * 1664525u));
                        uint2 _23449 = _39465 ^ (_39465 >> uint2(16u));
                        uint _23451 = _23449.y;
                        uint _23455 = _23449.x + (_23451 * 1664525u);
                        uint2 _39466 = uint2(_23455, _23451 + (_23455 * 1664525u));
                        uint2 _23468 = _39466 ^ (_39466 >> uint2(16u));
                        uint2 _23482 = (uint2(_23273 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _23484 = _23482.y;
                        uint _23488 = _23482.x + (_23484 * 1664525u);
                        uint2 _39467 = uint2(_23488, _23484 + (_23488 * 1664525u));
                        uint2 _23501 = _39467 ^ (_39467 >> uint2(16u));
                        uint _23503 = _23501.y;
                        uint _23507 = _23501.x + (_23503 * 1664525u);
                        uint2 _39468 = uint2(_23507, _23503 + (_23507 * 1664525u));
                        uint2 _23520 = _39468 ^ (_39468 >> uint2(16u));
                        float _23308 = _23281.x;
                        float _19566 = (((mix(mix(float((_22824.x ^ _22824.y) >> 8u) * 5.9604644775390625e-08, float((_22876.x ^ _22876.y) >> 8u) * 5.9604644775390625e-08, _22768), mix(float((_22928.x ^ _22928.y) >> 8u) * 5.9604644775390625e-08, float((_22980.x ^ _22980.y) >> 8u) * 5.9604644775390625e-08, _22768), _22741.y) - 0.5) * 0.0500000007450580596923828125) + ((mix(mix(float((_23094.x ^ _23094.y) >> 8u) * 5.9604644775390625e-08, float((_23146.x ^ _23146.y) >> 8u) * 5.9604644775390625e-08, _23038), mix(float((_23198.x ^ _23198.y) >> 8u) * 5.9604644775390625e-08, float((_23250.x ^ _23250.y) >> 8u) * 5.9604644775390625e-08, _23038), _23011.y) - 0.5) * 0.039999999105930328369140625)) + ((mix(mix(float((_23364.x ^ _23364.y) >> 8u) * 5.9604644775390625e-08, float((_23416.x ^ _23416.y) >> 8u) * 5.9604644775390625e-08, _23308), mix(float((_23468.x ^ _23468.y) >> 8u) * 5.9604644775390625e-08, float((_23520.x ^ _23520.y) >> 8u) * 5.9604644775390625e-08, _23308), _23281.y) - 0.5) * 0.02999999932944774627685546875);
                        float _19569 = _19543.z;
                        float _19572 = smoothstep(0.819999992847442626953125, 0.699999988079071044921875, _19569 + fast::clamp(_19566, -0.0350000001490116119384765625, 0.0350000001490116119384765625));
                        float2 _19576 = powr(abs(_19543.xy), float2(4.0));
                        float2 _19585 = _19576 / float2((_19576.x + _19576.y) + 9.9999997473787516355514526367188e-05);
                        float _19591 = _19585.x;
                        float _19592 = mix(_5111._m0.y, _5111._m0.x, _19591);
                        float2 _19603 = float2(_5111._m0.xz);
                        float2 _19604 = _19603 * 0.20000000298023223876953125;
                        float2 _23536 = dfdx(_19604);
                        float2 _23538 = dfdy(_19604);
                        float2 _23542 = float2(int2(_1239.get_width(), _1239.get_height()));
                        float _23546 = _23542.x;
                        float _23549 = floor((_23542.y / _23546) + 0.5);
                        float _23565 = (0.5 * exp2(log2(fast::max(fast::max(length(_23536), length(_23538)) * _23546, 1.0)))) / _23546;
                        float2 _23573 = fast::clamp(fract(_19604), float2(_23565), float2(1.0 - _23565));
                        float2 _23587 = float2(1.0, 1.0 / _23549);
                        float2 _19610 = float2(_5111._m0.yz);
                        float2 _19611 = _19610 * 0.20000000298023223876953125;
                        float2 _23606 = dfdx(_19611);
                        float2 _23608 = dfdy(_19611);
                        float2 _23612 = float2(int2(_1239.get_width(), _1239.get_height()));
                        float _23616 = _23612.x;
                        float _23619 = floor((_23612.y / _23616) + 0.5);
                        float _23635 = (0.5 * exp2(log2(fast::max(fast::max(length(_23606), length(_23608)) * _23616, 1.0)))) / _23616;
                        float2 _23643 = fast::clamp(fract(_19611), float2(_23635), float2(1.0 - _23635));
                        float2 _23657 = float2(1.0, 1.0 / _23619);
                        float3 _19615 = float3(_19591);
                        float2 _19618 = _5111._m0.xy * 0.20000000298023223876953125;
                        float2 _23676 = dfdx(_19618);
                        float2 _23678 = dfdy(_19618);
                        float2 _23682 = float2(int2(_1239.get_width(), _1239.get_height()));
                        float _23686 = _23682.x;
                        float _23689 = floor((_23682.y / _23686) + 0.5);
                        float _23705 = (0.5 * exp2(log2(fast::max(fast::max(length(_23676), length(_23678)) * _23686, 1.0)))) / _23686;
                        float2 _23713 = fast::clamp(fract(_19618), float2(_23705), float2(1.0 - _23705));
                        float2 _23727 = float2(1.0, 1.0 / _23689);
                        float3 _19621 = float3(smoothstep(0.5, 0.800000011920928955078125, _19569));
                        float2 _19630 = (_19603 * 0.0430000014603137969970703125) + float2(0.37000000476837158203125);
                        float2 _23746 = dfdx(_19630);
                        float2 _23748 = dfdy(_19630);
                        float2 _23752 = float2(int2(_1239.get_width(), _1239.get_height()));
                        float _23756 = _23752.x;
                        float _23759 = floor((_23752.y / _23756) + 0.5);
                        float _23775 = (0.5 * exp2(log2(fast::max(fast::max(length(_23746), length(_23748)) * _23756, 1.0)))) / _23756;
                        float2 _23783 = fast::clamp(fract(_19630), float2(_23775), float2(1.0 - _23775));
                        float2 _23797 = float2(1.0, 1.0 / _23759);
                        float2 _19639 = (_19610 * 0.0430000014603137969970703125) + float2(0.37000000476837158203125);
                        float2 _23816 = dfdx(_19639);
                        float2 _23818 = dfdy(_19639);
                        float2 _23822 = float2(int2(_1239.get_width(), _1239.get_height()));
                        float _23826 = _23822.x;
                        float _23829 = floor((_23822.y / _23826) + 0.5);
                        float _23845 = (0.5 * exp2(log2(fast::max(fast::max(length(_23816), length(_23818)) * _23826, 1.0)))) / _23826;
                        float2 _23853 = fast::clamp(fract(_19639), float2(_23845), float2(1.0 - _23845));
                        float2 _23867 = float2(1.0, 1.0 / _23829);
                        float2 _19648 = (_5111._m0.xy * 0.0430000014603137969970703125) + float2(0.37000000476837158203125);
                        float2 _23886 = dfdx(_19648);
                        float2 _23888 = dfdy(_19648);
                        float2 _23892 = float2(int2(_1239.get_width(), _1239.get_height()));
                        float _23896 = _23892.x;
                        float _23899 = floor((_23892.y / _23896) + 0.5);
                        float _23915 = (0.5 * exp2(log2(fast::max(fast::max(length(_23886), length(_23888)) * _23896, 1.0)))) / _23896;
                        float2 _23923 = fast::clamp(fract(_19648), float2(_23915), float2(1.0 - _23915));
                        float2 _23937 = float2(1.0, 1.0 / _23899);
                        float2 _19656 = (_5111._m0.xy * 0.3499999940395355224609375) + float2(61.0);
                        float2 _23960 = fract(_19656);
                        int2 _23963 = int2(floor(_19656));
                        float2 _23971 = (_23960 * _23960) * (float2(3.0) - (_23960 * 2.0));
                        uint2 _24016 = (uint2(_23963) * uint2(1664525u)) + uint2(1013904223u);
                        uint _24018 = _24016.y;
                        uint _24022 = _24016.x + (_24018 * 1664525u);
                        uint2 _39469 = uint2(_24022, _24018 + (_24022 * 1664525u));
                        uint2 _24035 = _39469 ^ (_39469 >> uint2(16u));
                        uint _24037 = _24035.y;
                        uint _24041 = _24035.x + (_24037 * 1664525u);
                        uint2 _39470 = uint2(_24041, _24037 + (_24041 * 1664525u));
                        uint2 _24054 = _39470 ^ (_39470 >> uint2(16u));
                        uint2 _24068 = (uint2(_23963 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _24070 = _24068.y;
                        uint _24074 = _24068.x + (_24070 * 1664525u);
                        uint2 _39471 = uint2(_24074, _24070 + (_24074 * 1664525u));
                        uint2 _24087 = _39471 ^ (_39471 >> uint2(16u));
                        uint _24089 = _24087.y;
                        uint _24093 = _24087.x + (_24089 * 1664525u);
                        uint2 _39472 = uint2(_24093, _24089 + (_24093 * 1664525u));
                        uint2 _24106 = _39472 ^ (_39472 >> uint2(16u));
                        uint2 _24120 = (uint2(_23963 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _24122 = _24120.y;
                        uint _24126 = _24120.x + (_24122 * 1664525u);
                        uint2 _39473 = uint2(_24126, _24122 + (_24126 * 1664525u));
                        uint2 _24139 = _39473 ^ (_39473 >> uint2(16u));
                        uint _24141 = _24139.y;
                        uint _24145 = _24139.x + (_24141 * 1664525u);
                        uint2 _39474 = uint2(_24145, _24141 + (_24145 * 1664525u));
                        uint2 _24158 = _39474 ^ (_39474 >> uint2(16u));
                        uint2 _24172 = (uint2(_23963 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _24174 = _24172.y;
                        uint _24178 = _24172.x + (_24174 * 1664525u);
                        uint2 _39475 = uint2(_24178, _24174 + (_24178 * 1664525u));
                        uint2 _24191 = _39475 ^ (_39475 >> uint2(16u));
                        uint _24193 = _24191.y;
                        uint _24197 = _24191.x + (_24193 * 1664525u);
                        uint2 _39476 = uint2(_24197, _24193 + (_24197 * 1664525u));
                        uint2 _24210 = _39476 ^ (_39476 >> uint2(16u));
                        float _23998 = _23971.x;
                        float2 _19669 = (float2(_5111._m0.x + _5111._m0.y, _5111._m0.z) * 0.89999997615814208984375) + float2(37.0);
                        float2 _24230 = fract(_19669);
                        int2 _24233 = int2(floor(_19669));
                        float2 _24241 = (_24230 * _24230) * (float2(3.0) - (_24230 * 2.0));
                        uint2 _24286 = (uint2(_24233) * uint2(1664525u)) + uint2(1013904223u);
                        uint _24288 = _24286.y;
                        uint _24292 = _24286.x + (_24288 * 1664525u);
                        uint2 _39477 = uint2(_24292, _24288 + (_24292 * 1664525u));
                        uint2 _24305 = _39477 ^ (_39477 >> uint2(16u));
                        uint _24307 = _24305.y;
                        uint _24311 = _24305.x + (_24307 * 1664525u);
                        uint2 _39478 = uint2(_24311, _24307 + (_24311 * 1664525u));
                        uint2 _24324 = _39478 ^ (_39478 >> uint2(16u));
                        uint2 _24338 = (uint2(_24233 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _24340 = _24338.y;
                        uint _24344 = _24338.x + (_24340 * 1664525u);
                        uint2 _39479 = uint2(_24344, _24340 + (_24344 * 1664525u));
                        uint2 _24357 = _39479 ^ (_39479 >> uint2(16u));
                        uint _24359 = _24357.y;
                        uint _24363 = _24357.x + (_24359 * 1664525u);
                        uint2 _39480 = uint2(_24363, _24359 + (_24363 * 1664525u));
                        uint2 _24376 = _39480 ^ (_39480 >> uint2(16u));
                        uint2 _24390 = (uint2(_24233 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _24392 = _24390.y;
                        uint _24396 = _24390.x + (_24392 * 1664525u);
                        uint2 _39481 = uint2(_24396, _24392 + (_24396 * 1664525u));
                        uint2 _24409 = _39481 ^ (_39481 >> uint2(16u));
                        uint _24411 = _24409.y;
                        uint _24415 = _24409.x + (_24411 * 1664525u);
                        uint2 _39482 = uint2(_24415, _24411 + (_24415 * 1664525u));
                        uint2 _24428 = _39482 ^ (_39482 >> uint2(16u));
                        uint2 _24442 = (uint2(_24233 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _24444 = _24442.y;
                        uint _24448 = _24442.x + (_24444 * 1664525u);
                        uint2 _39483 = uint2(_24448, _24444 + (_24448 * 1664525u));
                        uint2 _24461 = _39483 ^ (_39483 >> uint2(16u));
                        uint _24463 = _24461.y;
                        uint _24467 = _24461.x + (_24463 * 1664525u);
                        uint2 _39484 = uint2(_24467, _24463 + (_24467 * 1664525u));
                        uint2 _24480 = _39484 ^ (_39484 >> uint2(16u));
                        float _24268 = _24241.x;
                        float2 _19692 = float2(_19592 * 0.17000000178813934326171875, _5111._m0.z * 0.0500000007450580596923828125) + float2(13.0);
                        float2 _24500 = fract(_19692);
                        int2 _24503 = int2(floor(_19692));
                        float2 _24511 = (_24500 * _24500) * (float2(3.0) - (_24500 * 2.0));
                        uint2 _24556 = (uint2(_24503) * uint2(1664525u)) + uint2(1013904223u);
                        uint _24558 = _24556.y;
                        uint _24562 = _24556.x + (_24558 * 1664525u);
                        uint2 _39485 = uint2(_24562, _24558 + (_24562 * 1664525u));
                        uint2 _24575 = _39485 ^ (_39485 >> uint2(16u));
                        uint _24577 = _24575.y;
                        uint _24581 = _24575.x + (_24577 * 1664525u);
                        uint2 _39486 = uint2(_24581, _24577 + (_24581 * 1664525u));
                        uint2 _24594 = _39486 ^ (_39486 >> uint2(16u));
                        uint2 _24608 = (uint2(_24503 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _24610 = _24608.y;
                        uint _24614 = _24608.x + (_24610 * 1664525u);
                        uint2 _39487 = uint2(_24614, _24610 + (_24614 * 1664525u));
                        uint2 _24627 = _39487 ^ (_39487 >> uint2(16u));
                        uint _24629 = _24627.y;
                        uint _24633 = _24627.x + (_24629 * 1664525u);
                        uint2 _39488 = uint2(_24633, _24629 + (_24633 * 1664525u));
                        uint2 _24646 = _39488 ^ (_39488 >> uint2(16u));
                        uint2 _24660 = (uint2(_24503 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _24662 = _24660.y;
                        uint _24666 = _24660.x + (_24662 * 1664525u);
                        uint2 _39489 = uint2(_24666, _24662 + (_24666 * 1664525u));
                        uint2 _24679 = _39489 ^ (_39489 >> uint2(16u));
                        uint _24681 = _24679.y;
                        uint _24685 = _24679.x + (_24681 * 1664525u);
                        uint2 _39490 = uint2(_24685, _24681 + (_24685 * 1664525u));
                        uint2 _24698 = _39490 ^ (_39490 >> uint2(16u));
                        uint2 _24712 = (uint2(_24503 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _24714 = _24712.y;
                        uint _24718 = _24712.x + (_24714 * 1664525u);
                        uint2 _39491 = uint2(_24718, _24714 + (_24718 * 1664525u));
                        uint2 _24731 = _39491 ^ (_39491 >> uint2(16u));
                        uint _24733 = _24731.y;
                        uint _24737 = _24731.x + (_24733 * 1664525u);
                        uint2 _39492 = uint2(_24737, _24733 + (_24737 * 1664525u));
                        uint2 _24750 = _39492 ^ (_39492 >> uint2(16u));
                        float _24538 = _24511.x;
                        float2 _19703 = float2(_19592 * 0.300000011920928955078125, 3.0);
                        float2 _24770 = fract(_19703);
                        int2 _24773 = int2(floor(_19703));
                        float2 _24781 = (_24770 * _24770) * (float2(3.0) - (_24770 * 2.0));
                        uint2 _24826 = (uint2(_24773) * uint2(1664525u)) + uint2(1013904223u);
                        uint _24828 = _24826.y;
                        uint _24832 = _24826.x + (_24828 * 1664525u);
                        uint2 _39493 = uint2(_24832, _24828 + (_24832 * 1664525u));
                        uint2 _24845 = _39493 ^ (_39493 >> uint2(16u));
                        uint _24847 = _24845.y;
                        uint _24851 = _24845.x + (_24847 * 1664525u);
                        uint2 _39494 = uint2(_24851, _24847 + (_24851 * 1664525u));
                        uint2 _24864 = _39494 ^ (_39494 >> uint2(16u));
                        uint2 _24878 = (uint2(_24773 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _24880 = _24878.y;
                        uint _24884 = _24878.x + (_24880 * 1664525u);
                        uint2 _39495 = uint2(_24884, _24880 + (_24884 * 1664525u));
                        uint2 _24897 = _39495 ^ (_39495 >> uint2(16u));
                        uint _24899 = _24897.y;
                        uint _24903 = _24897.x + (_24899 * 1664525u);
                        uint2 _39496 = uint2(_24903, _24899 + (_24903 * 1664525u));
                        uint2 _24916 = _39496 ^ (_39496 >> uint2(16u));
                        uint2 _24930 = (uint2(_24773 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _24932 = _24930.y;
                        uint _24936 = _24930.x + (_24932 * 1664525u);
                        uint2 _39497 = uint2(_24936, _24932 + (_24936 * 1664525u));
                        uint2 _24949 = _39497 ^ (_39497 >> uint2(16u));
                        uint _24951 = _24949.y;
                        uint _24955 = _24949.x + (_24951 * 1664525u);
                        uint2 _39498 = uint2(_24955, _24951 + (_24955 * 1664525u));
                        uint2 _24968 = _39498 ^ (_39498 >> uint2(16u));
                        uint2 _24982 = (uint2(_24773 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _24984 = _24982.y;
                        uint _24988 = _24982.x + (_24984 * 1664525u);
                        uint2 _39499 = uint2(_24988, _24984 + (_24988 * 1664525u));
                        uint2 _25001 = _39499 ^ (_39499 >> uint2(16u));
                        uint _25003 = _25001.y;
                        uint _25007 = _25001.x + (_25003 * 1664525u);
                        uint2 _39500 = uint2(_25007, _25003 + (_25007 * 1664525u));
                        uint2 _25020 = _39500 ^ (_39500 >> uint2(16u));
                        float _24808 = _24781.x;
                        float _19707 = fract(((_5111._m0.z * 0.20000000298023223876953125) + (2.0 * mix(mix(float((_24594.x ^ _24594.y) >> 8u) * 5.9604644775390625e-08, float((_24646.x ^ _24646.y) >> 8u) * 5.9604644775390625e-08, _24538), mix(float((_24698.x ^ _24698.y) >> 8u) * 5.9604644775390625e-08, float((_24750.x ^ _24750.y) >> 8u) * 5.9604644775390625e-08, _24538), _24511.y))) + (0.5 * mix(mix(float((_24864.x ^ _24864.y) >> 8u) * 5.9604644775390625e-08, float((_24916.x ^ _24916.y) >> 8u) * 5.9604644775390625e-08, _24808), mix(float((_24968.x ^ _24968.y) >> 8u) * 5.9604644775390625e-08, float((_25020.x ^ _25020.y) >> 8u) * 5.9604644775390625e-08, _24808), _24781.y)));
                        float2 _19716 = float2(_19592 * 0.3300000131130218505859375, _5111._m0.z * 0.2700000107288360595703125) + float2(29.0);
                        float2 _25040 = fract(_19716);
                        int2 _25043 = int2(floor(_19716));
                        float2 _25051 = (_25040 * _25040) * (float2(3.0) - (_25040 * 2.0));
                        uint2 _25096 = (uint2(_25043) * uint2(1664525u)) + uint2(1013904223u);
                        uint _25098 = _25096.y;
                        uint _25102 = _25096.x + (_25098 * 1664525u);
                        uint2 _39501 = uint2(_25102, _25098 + (_25102 * 1664525u));
                        uint2 _25115 = _39501 ^ (_39501 >> uint2(16u));
                        uint _25117 = _25115.y;
                        uint _25121 = _25115.x + (_25117 * 1664525u);
                        uint2 _39502 = uint2(_25121, _25117 + (_25121 * 1664525u));
                        uint2 _25134 = _39502 ^ (_39502 >> uint2(16u));
                        uint2 _25148 = (uint2(_25043 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _25150 = _25148.y;
                        uint _25154 = _25148.x + (_25150 * 1664525u);
                        uint2 _39503 = uint2(_25154, _25150 + (_25154 * 1664525u));
                        uint2 _25167 = _39503 ^ (_39503 >> uint2(16u));
                        uint _25169 = _25167.y;
                        uint _25173 = _25167.x + (_25169 * 1664525u);
                        uint2 _39504 = uint2(_25173, _25169 + (_25173 * 1664525u));
                        uint2 _25186 = _39504 ^ (_39504 >> uint2(16u));
                        uint2 _25200 = (uint2(_25043 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _25202 = _25200.y;
                        uint _25206 = _25200.x + (_25202 * 1664525u);
                        uint2 _39505 = uint2(_25206, _25202 + (_25206 * 1664525u));
                        uint2 _25219 = _39505 ^ (_39505 >> uint2(16u));
                        uint _25221 = _25219.y;
                        uint _25225 = _25219.x + (_25221 * 1664525u);
                        uint2 _39506 = uint2(_25225, _25221 + (_25225 * 1664525u));
                        uint2 _25238 = _39506 ^ (_39506 >> uint2(16u));
                        uint2 _25252 = (uint2(_25043 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _25254 = _25252.y;
                        uint _25258 = _25252.x + (_25254 * 1664525u);
                        uint2 _39507 = uint2(_25258, _25254 + (_25258 * 1664525u));
                        uint2 _25271 = _39507 ^ (_39507 >> uint2(16u));
                        uint _25273 = _25271.y;
                        uint _25277 = _25271.x + (_25273 * 1664525u);
                        uint2 _39508 = uint2(_25277, _25273 + (_25277 * 1664525u));
                        uint2 _25290 = _39508 ^ (_39508 >> uint2(16u));
                        float _25078 = _25051.x;
                        float2 _19744 = float2((_19592 * 0.800000011920928955078125) + (0.300000011920928955078125 * _5111._m0.z), _5111._m0.z * 0.3499999940395355224609375) + float2(91.0);
                        float2 _25310 = fract(_19744);
                        int2 _25313 = int2(floor(_19744));
                        float2 _25321 = (_25310 * _25310) * (float2(3.0) - (_25310 * 2.0));
                        uint2 _25366 = (uint2(_25313) * uint2(1664525u)) + uint2(1013904223u);
                        uint _25368 = _25366.y;
                        uint _25372 = _25366.x + (_25368 * 1664525u);
                        uint2 _39509 = uint2(_25372, _25368 + (_25372 * 1664525u));
                        uint2 _25385 = _39509 ^ (_39509 >> uint2(16u));
                        uint _25387 = _25385.y;
                        uint _25391 = _25385.x + (_25387 * 1664525u);
                        uint2 _39510 = uint2(_25391, _25387 + (_25391 * 1664525u));
                        uint2 _25404 = _39510 ^ (_39510 >> uint2(16u));
                        uint2 _25418 = (uint2(_25313 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _25420 = _25418.y;
                        uint _25424 = _25418.x + (_25420 * 1664525u);
                        uint2 _39511 = uint2(_25424, _25420 + (_25424 * 1664525u));
                        uint2 _25437 = _39511 ^ (_39511 >> uint2(16u));
                        uint _25439 = _25437.y;
                        uint _25443 = _25437.x + (_25439 * 1664525u);
                        uint2 _39512 = uint2(_25443, _25439 + (_25443 * 1664525u));
                        uint2 _25456 = _39512 ^ (_39512 >> uint2(16u));
                        uint2 _25470 = (uint2(_25313 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _25472 = _25470.y;
                        uint _25476 = _25470.x + (_25472 * 1664525u);
                        uint2 _39513 = uint2(_25476, _25472 + (_25476 * 1664525u));
                        uint2 _25489 = _39513 ^ (_39513 >> uint2(16u));
                        uint _25491 = _25489.y;
                        uint _25495 = _25489.x + (_25491 * 1664525u);
                        uint2 _39514 = uint2(_25495, _25491 + (_25495 * 1664525u));
                        uint2 _25508 = _39514 ^ (_39514 >> uint2(16u));
                        uint2 _25522 = (uint2(_25313 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _25524 = _25522.y;
                        uint _25528 = _25522.x + (_25524 * 1664525u);
                        uint2 _39515 = uint2(_25528, _25524 + (_25528 * 1664525u));
                        uint2 _25541 = _39515 ^ (_39515 >> uint2(16u));
                        uint _25543 = _25541.y;
                        uint _25547 = _25541.x + (_25543 * 1664525u);
                        uint2 _39516 = uint2(_25547, _25543 + (_25547 * 1664525u));
                        uint2 _25560 = _39516 ^ (_39516 >> uint2(16u));
                        float _25348 = _25321.x;
                        float2 _19758 = float2(_19592 * 2.099999904632568359375, _5111._m0.z * 1.2999999523162841796875) + float2(47.0);
                        float2 _25580 = fract(_19758);
                        int2 _25583 = int2(floor(_19758));
                        float2 _25591 = (_25580 * _25580) * (float2(3.0) - (_25580 * 2.0));
                        uint2 _25636 = (uint2(_25583) * uint2(1664525u)) + uint2(1013904223u);
                        uint _25638 = _25636.y;
                        uint _25642 = _25636.x + (_25638 * 1664525u);
                        uint2 _39517 = uint2(_25642, _25638 + (_25642 * 1664525u));
                        uint2 _25655 = _39517 ^ (_39517 >> uint2(16u));
                        uint _25657 = _25655.y;
                        uint _25661 = _25655.x + (_25657 * 1664525u);
                        uint2 _39518 = uint2(_25661, _25657 + (_25661 * 1664525u));
                        uint2 _25674 = _39518 ^ (_39518 >> uint2(16u));
                        uint2 _25688 = (uint2(_25583 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _25690 = _25688.y;
                        uint _25694 = _25688.x + (_25690 * 1664525u);
                        uint2 _39519 = uint2(_25694, _25690 + (_25694 * 1664525u));
                        uint2 _25707 = _39519 ^ (_39519 >> uint2(16u));
                        uint _25709 = _25707.y;
                        uint _25713 = _25707.x + (_25709 * 1664525u);
                        uint2 _39520 = uint2(_25713, _25709 + (_25713 * 1664525u));
                        uint2 _25726 = _39520 ^ (_39520 >> uint2(16u));
                        uint2 _25740 = (uint2(_25583 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _25742 = _25740.y;
                        uint _25746 = _25740.x + (_25742 * 1664525u);
                        uint2 _39521 = uint2(_25746, _25742 + (_25746 * 1664525u));
                        uint2 _25759 = _39521 ^ (_39521 >> uint2(16u));
                        uint _25761 = _25759.y;
                        uint _25765 = _25759.x + (_25761 * 1664525u);
                        uint2 _39522 = uint2(_25765, _25761 + (_25765 * 1664525u));
                        uint2 _25778 = _39522 ^ (_39522 >> uint2(16u));
                        uint2 _25792 = (uint2(_25583 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _25794 = _25792.y;
                        uint _25798 = _25792.x + (_25794 * 1664525u);
                        uint2 _39523 = uint2(_25798, _25794 + (_25798 * 1664525u));
                        uint2 _25811 = _39523 ^ (_39523 >> uint2(16u));
                        uint _25813 = _25811.y;
                        uint _25817 = _25811.x + (_25813 * 1664525u);
                        uint2 _39524 = uint2(_25817, _25813 + (_25817 * 1664525u));
                        uint2 _25830 = _39524 ^ (_39524 >> uint2(16u));
                        float _25618 = _25591.x;
                        float3 _19768 = ((float3(0.62000000476837158203125, 0.569999992847442626953125, 0.5) * (0.300000011920928955078125 + (1.5 * dot(mix(mix(_1239.sample(_1239Smplr, float2(_23573.x, (_23573.y + 1.0) / _23549), gradient2d(_23536 * _23587, _23538 * _23587)).xyz, _1239.sample(_1239Smplr, float2(_23643.x, (_23643.y + 1.0) / _23619), gradient2d(_23606 * _23657, _23608 * _23657)).xyz, _19615), _1239.sample(_1239Smplr, float2(_23713.x, (_23713.y + 1.0) / _23689), gradient2d(_23676 * _23727, _23678 * _23727)).xyz, _19621), float3(0.333000004291534423828125))))) * (0.64999997615814208984375 + (0.699999988079071044921875 * dot(mix(mix(_1239.sample(_1239Smplr, float2(_23783.x, (_23783.y + 1.0) / _23759), gradient2d(_23746 * _23797, _23748 * _23797)).xyz, _1239.sample(_1239Smplr, float2(_23853.x, (_23853.y + 1.0) / _23829), gradient2d(_23816 * _23867, _23818 * _23867)).xyz, _19615), _1239.sample(_1239Smplr, float2(_23923.x, (_23923.y + 1.0) / _23899), gradient2d(_23886 * _23937, _23888 * _23937)).xyz, _19621), float3(0.333000004291534423828125))))) * (1.0 - (0.5 * ((((smoothstep(0.0, 0.0500000007450580596923828125, _19707) * (1.0 - smoothstep(0.0500000007450580596923828125, 0.119999997317790985107421875, _19707))) * 0.550000011920928955078125) + (smoothstep(0.89999997615814208984375, 1.0, _19707) * 0.4000000059604644775390625)) * smoothstep(0.4000000059604644775390625, 0.62000000476837158203125, mix(mix(float((_25134.x ^ _25134.y) >> 8u) * 5.9604644775390625e-08, float((_25186.x ^ _25186.y) >> 8u) * 5.9604644775390625e-08, _25078), mix(float((_25238.x ^ _25238.y) >> 8u) * 5.9604644775390625e-08, float((_25290.x ^ _25290.y) >> 8u) * 5.9604644775390625e-08, _25078), _25051.y)))));
                        float _19773 = 0.550000011920928955078125 * fast::max(1.0 - smoothstep(0.0, 0.01200000010430812835693359375, abs(mix(mix(float((_25404.x ^ _25404.y) >> 8u) * 5.9604644775390625e-08, float((_25456.x ^ _25456.y) >> 8u) * 5.9604644775390625e-08, _25348), mix(float((_25508.x ^ _25508.y) >> 8u) * 5.9604644775390625e-08, float((_25560.x ^ _25560.y) >> 8u) * 5.9604644775390625e-08, _25348), _25321.y) - 0.5)), 0.60000002384185791015625 * (1.0 - smoothstep(0.0, 0.017999999225139617919921875, abs(mix(mix(float((_25674.x ^ _25674.y) >> 8u) * 5.9604644775390625e-08, float((_25726.x ^ _25726.y) >> 8u) * 5.9604644775390625e-08, _25618), mix(float((_25778.x ^ _25778.y) >> 8u) * 5.9604644775390625e-08, float((_25830.x ^ _25830.y) >> 8u) * 5.9604644775390625e-08, _25618), _25591.y) - 0.5))));
                        float _19778 = 0.4000000059604644775390625 * ((0.60000002384185791015625 * mix(mix(float((_24054.x ^ _24054.y) >> 8u) * 5.9604644775390625e-08, float((_24106.x ^ _24106.y) >> 8u) * 5.9604644775390625e-08, _23998), mix(float((_24158.x ^ _24158.y) >> 8u) * 5.9604644775390625e-08, float((_24210.x ^ _24210.y) >> 8u) * 5.9604644775390625e-08, _23998), _23971.y)) + (0.4000000059604644775390625 * mix(mix(float((_24324.x ^ _24324.y) >> 8u) * 5.9604644775390625e-08, float((_24376.x ^ _24376.y) >> 8u) * 5.9604644775390625e-08, _24268), mix(float((_24428.x ^ _24428.y) >> 8u) * 5.9604644775390625e-08, float((_24480.x ^ _24480.y) >> 8u) * 5.9604644775390625e-08, _24268), _24241.y)));
                        float _19795 = fast::max(fast::max(_36727, _19531 * 0.4000000059604644775390625), smoothstep(0.0500000007450580596923828125, 0.5, _19572));
                        if ((_19795 * _5111._m8.w) < 0.0040000001899898052215576171875)
                        {
                            out.m_5143 = float4(0.0);
                            break;
                        }
                        _36732 = float4(mix(mix(_36726, _21155 * float3(0.300000011920928955078125, 0.2700000107288360595703125, 0.189999997615814208984375), float3(_19531)), ((_19768 * (1.0 - _19773)) * (0.800000011920928955078125 + _19778)) / fast::max(_1084._m0.xyz, float3(0.0500000007450580596923828125)), float3(_19572)), _19795);
                    }
                    else
                    {
                        float4 _36710;
                        do
                        {
                            if ((_1084._m14 & 2048) == 2048)
                            {
                                _36710 = mix(_1239.sample(_1239Smplr, _36709), _1243.sample(_1243Smplr, _36709), float4(_1084._m21));
                                break;
                            }
                            _36710 = _1239.sample(_1239Smplr, _36709);
                            break;
                        } while(false);
                        _36732 = _36710;
                    }
                    _36731 = _36732;
                }
                _36730 = _36731;
            }
            float4 _5712 = _36730 * _5111._m8;
            float4 _36735;
            if (_383._m26 == 2)
            {
                float3 _36733;
                do
                {
                    int3 _25921 = clamp(int3(floor(((_5111._m0 - _383._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_383._m5._m3.xyz) - int3(1));
                    int _25948 = (((((_25921.z * int(_383._m5._m3.y)) + _25921.y) * int(_383._m5._m3.x)) + _25921.x) * 2) + 1;
                    if (_1429._m0[_25948] < 3)
                    {
                        _36733 = float3(0.0, 0.20000000298023223876953125, 1.0);
                        break;
                    }
                    else
                    {
                        if (_1429._m0[_25948] < 6)
                        {
                            _36733 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                            break;
                        }
                        else
                        {
                            if (_1429._m0[_25948] < 9)
                            {
                                _36733 = float3(1.0, 0.60000002384185791015625, 0.0);
                                break;
                            }
                        }
                    }
                    _36733 = float3(1.0, 0.100000001490116119384765625, 0.0);
                    break;
                } while(false);
                float3 _25870 = _36733 * (0.5 + dot(_5712.xyz, float3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625)));
                float4 _36333 = _5712;
                _36333.x = _25870.x;
                _36333.y = _25870.y;
                _36333.z = _25870.z;
                _36735 = _36333;
            }
            else
            {
                _36735 = _5712;
            }
            out.m_5143 = _36735;
            if ((_1084._m14 & 65536) == 65536)
            {
                float _25967 = _5368 - _383._m17;
                float _25969 = fast::clamp(_25967 * 0.0078125, 0.0, 1.0);
                float3 _37267;
                float3 _37268;
                float3 _37273;
                if (_25969 < 1.0)
                {
                    float4 _37195;
                    float3 _37196;
                    if ((_1084._m14 & 131072) == 131072)
                    {
                        _37196 = fast::normalize(_5111._m3);
                        _37195 = float4(_36735.xyz, powr(1.0 + _1084._m11, 4.0));
                    }
                    else
                    {
                        float3 _26101 = float3(_36698, 1.0);
                        float3 _26112 = float3(_1084._m9, _1084._m9, 1.0);
                        float3 _26137 = float3(_36698, 2.0);
                        float4 _26138 = _1060.sample(_1060Smplr, _26137.xy, uint(rint(_26137.z)));
                        float3 _26143 = _26138.xyz * _1084._m10;
                        float4 _36339;
                        _36339.x = _26143.x;
                        _36339.y = _26143.y;
                        _36339.z = _26143.z;
                        float2 _26170;
                        _26170.x = _1060.calculate_clamped_lod(_1060Smplr, _36698);
                        _26170.y = _1060.calculate_unclamped_lod(_1060Smplr, _36698);
                        float _26192 = powr(1.0 + (_1084._m11 * _26138.w), 4.0);
                        _37196 = fast::normalize(float3x3(_5111._m4, _5111._m5, _5111._m3) * (((_1060.sample(_1060Smplr, _26101.xy, uint(rint(_26101.z))).xyz * 2.0) - float3(1.0)) * _26112));
                        _37195 = float4(_36339.xyz * powr((_26192 + 8.0) / (powr(1.0 + _1084._m11, 4.0) + 8.0), 0.4545454680919647216796875), _26192 * fast::min(1.0 / (1.0 + (_26192 * ((1.0 / fast::clamp(length(((_1060.sample(_1060Smplr, _26101.xy, uint(rint(_26101.z)), level(0.0)).xyz * 2.0) - float3(1.0)) * _26112), 0.0, 1.0)) - 1.0))), 1.0 / (1.0 + (_26192 * ((1.0 / fast::clamp(length(((_1060.sample(_1060Smplr, _26101.xy, uint(rint(_26101.z)), level(fast::max(1.0, _26170.x))).xyz * 2.0) - float3(1.0)) * _26112), 0.0, 1.0)) - 1.0)))));
                    }
                    float3 _26263 = powr(fast::max(_37195.xyz, float3(0.0)), float3(2.2000000476837158203125));
                    float4 _36354;
                    _36354.x = _26263.x;
                    _36354.y = _26263.y;
                    _36354.z = _26263.z;
                    float _26271 = fract(sin(dot(_5111._m0, float3(12.98980045318603515625, 78.233001708984375, 45.16400146484375))) * 43758.546875) * 6.28318500518798828125;
                    float _25981 = sin(_26271);
                    float _25983 = cos(_26271);
                    float3 _26386 = fast::normalize(_5111._m1);
                    float _26407 = 0.5 * _26386.z;
                    float4 _26445 = _1518.sample(_1518Smplr, _5111._m7);
                    float4 _26452 = _1518.sample(_1518Smplr, _5111._m7);
                    float _26417 = fast::max(0.25, _26445.y) * (1.0 - (_26452.x * _383._m16));
                    float3 _37198;
                    _37198 = float3(0.0);
                    for (int _37197 = 0; _37197 < _383._m27; )
                    {
                        float3 _26505 = (_383._m29[_37197]._m1.xyz * _383._m29[_37197]._m1.w) * _383._m13;
                        _37198 += (powr(fast::max(mix(float3(dot(_26505, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _26505, float3(_383._m14)), float3(0.0)), float3(2.2000000476837158203125)) * fast::max(_383._m29[_37197]._m0.z, 0.0));
                        _37197++;
                        continue;
                    }
                    float3 _26440 = (powr(fast::max((powr(float3(2.0) + _955.sample(_955Smplr, _26386, level(6.0)).xyz, float3(2.0)) * float3(_383._m12)) * _26417, float3(0.0)), float3(2.2000000476837158203125)) * mix(0.5, 1.0, 0.5 + _26407)) + (((_37198 * float3(0.1500000059604644775390625, 0.1599999964237213134765625, 0.0900000035762786865234375)) * powr(fast::max(float3(_26417), float3(0.0)), float3(2.2000000476837158203125))) * (0.5 - _26407));
                    float3 _37210;
                    float3 _37213;
                    if (_383._m23 == 0)
                    {
                        int3 _26546 = clamp(int3(floor(((_5111._m0 - _383._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_383._m5._m3.xyz) - int3(1));
                        int _26567 = ((((_26546.z * int(_383._m5._m3.y)) + _26546.y) * int(_383._m5._m3.x)) + _26546.x) * 2;
                        int _26573 = _26567 + 1;
                        float3 _37211;
                        float3 _37214;
                        _37214 = float3(0.0);
                        _37211 = float3(0.0);
                        float3 _37966;
                        float3 _37967;
                        for (int _37199 = 0; _37199 < _1429._m0[_26573]; _37214 = _37967, _37211 = _37966, _37199++)
                        {
                            int _26316 = _1429._m0[_26567] + _37199;
                            do
                            {
                                float3 _26613 = _4241._m1[_1446._m0[_26316]]._m0.xyz - _5111._m0;
                                float _26622 = fast::clamp(1.0 - (length(_26613) / _4241._m1[_1446._m0[_26316]]._m0.w), 0.0, 1.0);
                                if (_26622 <= 0.0)
                                {
                                    _37967 = _37214;
                                    _37966 = _37211;
                                    break;
                                }
                                float3 _26636 = fast::normalize(_383._m2 * float4(_26613, 0.0)).xyz;
                                bool _26647 = _1084._m14 != 0;
                                float _26651 = dot(_26636, _37196);
                                float _37782;
                                if ((((_1084._m7 & 112) != int(0u)) || ((_1084._m7 & 8) != int(0u))) || _26647)
                                {
                                    _37782 = abs(_26651);
                                }
                                else
                                {
                                    _37782 = fast::max(0.0, _26651);
                                }
                                if ((_26622 * _37782) <= 0.0)
                                {
                                    _37967 = _37214;
                                    _37966 = _37211;
                                    break;
                                }
                                float3 _26743 = (_4241._m1[_1446._m0[_26316]]._m1.xyz * _4241._m1[_1446._m0[_26316]]._m1.w) * _383._m13;
                                float3 _26756 = powr(fast::max(mix(float3(dot(_26743, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _26743, float3(_383._m14)) * _26622, float3(0.0)), float3(2.2000000476837158203125));
                                float _37840;
                                do
                                {
                                    if (_4241._m1[_1446._m0[_26316]]._m2.x < 0.0)
                                    {
                                        _37840 = 1.0;
                                        break;
                                    }
                                    float2 _26819 = float2(int2(_3425.get_width(), _3425.get_height()));
                                    float2 _26826 = _4241._m1[_1446._m0[_26316]]._m2 / _26819;
                                    float3 _26836 = _5111._m0 - _4241._m1[_1446._m0[_26316]]._m0.xyz;
                                    float _26848 = ((_4241._m1[_1446._m0[_26316]]._m0.w * 3.0) * (length(_26836) / _4241._m1[_1446._m0[_26316]]._m0.w)) * 0.004999999888241291046142578125;
                                    float3 _26870 = (_5111._m0 + ((_5111._m1 * _26848) * (1.0 - fast::max(dot(_5111._m1, fast::normalize(-_26836)), 0.0)))) - _4241._m1[_1446._m0[_26316]]._m0.xyz;
                                    float _26876 = length(_26870) / _4241._m1[_1446._m0[_26316]]._m0.w;
                                    float3 _27007 = abs(_26870);
                                    float _27009 = _27007.x;
                                    float _27011 = _27007.y;
                                    bool _27012 = _27009 >= _27011;
                                    bool _27020;
                                    if (_27012)
                                    {
                                        _27020 = _27009 >= _27007.z;
                                    }
                                    else
                                    {
                                        _27020 = _27012;
                                    }
                                    int _37785;
                                    if (_27020)
                                    {
                                        _37785 = (_26870.x > 0.0) ? 0 : 1;
                                    }
                                    else
                                    {
                                        bool _27046 = _27011 >= _27009;
                                        bool _27054;
                                        if (_27046)
                                        {
                                            _27054 = _27011 >= _27007.z;
                                        }
                                        else
                                        {
                                            _27054 = _27046;
                                        }
                                        int _37787;
                                        if (_27054)
                                        {
                                            _37787 = (_26870.y > 0.0) ? 2 : 3;
                                        }
                                        else
                                        {
                                            _37787 = (_26870.z > 0.0) ? 4 : 5;
                                        }
                                        _37785 = _37787;
                                    }
                                    float3 _37790;
                                    float3 _37795;
                                    if (_37785 == 0)
                                    {
                                        _37795 = float3(0.0, -1.0, 0.0);
                                        _37790 = float3(0.0, 0.0, -1.0);
                                    }
                                    else
                                    {
                                        float3 _37791;
                                        float3 _37796;
                                        if (_37785 == 1)
                                        {
                                            _37796 = float3(0.0, -1.0, 0.0);
                                            _37791 = float3(0.0, 0.0, 1.0);
                                        }
                                        else
                                        {
                                            float3 _37792;
                                            float3 _37797;
                                            if (_37785 == 2)
                                            {
                                                _37797 = float3(0.0, 0.0, 1.0);
                                                _37792 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                bool _27118 = _37785 == 3;
                                                float3 _37793;
                                                if (_27118)
                                                {
                                                    _37793 = float3(1.0, 0.0, 0.0);
                                                }
                                                else
                                                {
                                                    _37793 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_37785 == 4));
                                                }
                                                _37797 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_27118));
                                                _37792 = _37793;
                                            }
                                            _37796 = _37797;
                                            _37791 = _37792;
                                        }
                                        _37795 = _37796;
                                        _37790 = _37791;
                                    }
                                    float2 _26888 = float2(0.5) / _26819;
                                    float2 _26891 = _26826 + _26888;
                                    float2 _26897 = (_26826 + float2(0.03125)) - _26888;
                                    float _26904 = _26622 * fast::clamp(1.0 - (_5368 * 0.00048828125), 0.0, 1.0);
                                    int _37800;
                                    if (_26904 > 0.300000011920928955078125)
                                    {
                                        _37800 = 1;
                                    }
                                    else
                                    {
                                        _37800 = (_26904 > 0.100000001490116119384765625) ? 2 : 4;
                                    }
                                    int _26917 = max(1, (_383._m18 / _37800));
                                    float _37802;
                                    _37802 = 0.0;
                                    float _26991;
                                    for (int _37801 = 0; _37801 < _26917; _37802 = _26991, _37801++)
                                    {
                                        float3 _26963 = _26870 + (((_37790 * ((_25983 * _3690[_37801].x) - (_25981 * _3690[_37801].y))) - (_37795 * ((_25981 * _3690[_37801].x) + (_25983 * _3690[_37801].y)))) * _26848);
                                        float3 _27135 = abs(_26963);
                                        float _27137 = _27135.x;
                                        float _27139 = _27135.y;
                                        bool _27140 = _27137 >= _27139;
                                        bool _27148;
                                        if (_27140)
                                        {
                                            _27148 = _27137 >= _27135.z;
                                        }
                                        else
                                        {
                                            _27148 = _27140;
                                        }
                                        float _37803;
                                        float _37808;
                                        float _37813;
                                        int _37818;
                                        if (_27148)
                                        {
                                            bool _27154 = _26963.x > 0.0;
                                            float _37804;
                                            if (_27154)
                                            {
                                                _37804 = -_26963.z;
                                            }
                                            else
                                            {
                                                _37804 = _26963.z;
                                            }
                                            _37818 = _27154 ? 0 : 1;
                                            _37813 = _27137;
                                            _37808 = -_26963.y;
                                            _37803 = _37804;
                                        }
                                        else
                                        {
                                            bool _27174 = _27139 >= _27137;
                                            bool _27182;
                                            if (_27174)
                                            {
                                                _27182 = _27139 >= _27135.z;
                                            }
                                            else
                                            {
                                                _27182 = _27174;
                                            }
                                            float _37805;
                                            float _37810;
                                            float _37815;
                                            int _37820;
                                            if (_27182)
                                            {
                                                bool _27188 = _26963.y > 0.0;
                                                float _37811;
                                                if (_27188)
                                                {
                                                    _37811 = _26963.z;
                                                }
                                                else
                                                {
                                                    _37811 = -_26963.z;
                                                }
                                                _37820 = _27188 ? 2 : 3;
                                                _37815 = _27139;
                                                _37810 = _37811;
                                                _37805 = _26963.x;
                                            }
                                            else
                                            {
                                                bool _27206 = _26963.z > 0.0;
                                                float _37807;
                                                if (_27206)
                                                {
                                                    _37807 = _26963.x;
                                                }
                                                else
                                                {
                                                    _37807 = -_26963.x;
                                                }
                                                _37820 = _27206 ? 4 : 5;
                                                _37815 = _27135.z;
                                                _37810 = -_26963.y;
                                                _37805 = _37807;
                                            }
                                            _37818 = _37820;
                                            _37813 = _37815;
                                            _37808 = _37810;
                                            _37803 = _37805;
                                        }
                                        float2 _27231 = (float2(_37803, _37808) / float2(2.0 * _37813)) + float2(0.5);
                                        _27231.y = 1.0 - _27231.y;
                                        float3 _26987 = float3(fast::clamp(_26826 + (_27231 * float2(0.03125)), _26891, _26897), _26876);
                                        float _37823;
                                        do
                                        {
                                            if (_37818 == 0)
                                            {
                                                _37823 = _3425.sample_compare(_3425Smplr, _26987.xy, _26876);
                                                break;
                                            }
                                            else
                                            {
                                                if (_37818 == 1)
                                                {
                                                    _37823 = _3436.sample_compare(_3436Smplr, _26987.xy, _26876);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_37818 == 2)
                                                    {
                                                        _37823 = _3447.sample_compare(_3447Smplr, _26987.xy, _26876);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_37818 == 3)
                                                        {
                                                            _37823 = _3458.sample_compare(_3458Smplr, _26987.xy, _26876);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            if (_37818 == 4)
                                                            {
                                                                _37823 = _3469.sample_compare(_3469Smplr, _26987.xy, _26876);
                                                                break;
                                                            }
                                                            else
                                                            {
                                                                _37823 = _3476.sample_compare(_3476Smplr, _26987.xy, _26876);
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
                                        _26991 = _37802 + _37823;
                                    }
                                    _37840 = _37802 / float(_26917);
                                    break;
                                } while(false);
                                if (_37840 <= 0.0)
                                {
                                    _37967 = _37214;
                                    _37966 = _37211;
                                    break;
                                }
                                bool _26684 = !_26647;
                                bool _26690;
                                if (_26684)
                                {
                                    _26690 = _383._m19 != 0;
                                }
                                else
                                {
                                    _26690 = _26684;
                                }
                                float _37953;
                                if (_26690)
                                {
                                    float _37920;
                                    do
                                    {
                                        float3 _27325 = fast::normalize(float3(dot(_26636, _5111._m4), dot(_26636, _5111._m5), dot(_26636, _5111._m3)));
                                        float2 _27338 = ((_27325.xy / float2(fast::max(_27325.z, 0.100000001490116119384765625))) * _5951) * _5951;
                                        float _27344 = length(_27338) / exp2(_5373.y);
                                        float _27446 = fast::clamp((_27344 - 0.5) * 0.666666686534881591796875, 0.0, 1.0);
                                        if (_27446 <= 0.0)
                                        {
                                            _37920 = 1.0;
                                            break;
                                        }
                                        float3 _27453 = float3(_36698, 1.0);
                                        float4 _27455 = _1060.sample(_1060Smplr, _27453.xy, uint(rint(_27453.z)), level(_5373.y));
                                        float _27456 = _27455.w;
                                        float _27357 = 1.0 - _27456;
                                        float _27360 = _27446 * _27357;
                                        float _27377 = fast::clamp(ceil(((_27344 * _27360) * 2.0) * _383._m21), 1.0, 16.0 * _383._m21);
                                        float3 _27394 = float3((_27338 * _27360) * (float2(1.0) / float2(int3(_1060.get_width(), _1060.get_height(), _1060.get_array_size()).xy)), _27357) / float3(_27377);
                                        float _37915;
                                        float3 _37918;
                                        _37918 = float3(_36698, _27456);
                                        _37915 = 0.0;
                                        int _37914 = 0;
                                        for (;;)
                                        {
                                            bool _27406 = _37914 < int(_27377);
                                            bool _27412;
                                            if (_27406)
                                            {
                                                _27412 = (_37915 * 32.0) < 1.0;
                                            }
                                            else
                                            {
                                                _27412 = _27406;
                                            }
                                            if (_27412)
                                            {
                                                float3 _27416 = _37918 + _27394;
                                                float3 _27463 = float3(_27416.xy, 1.0);
                                                _37918 = _27416;
                                                _37915 = fast::max(_37915, _1060.sample(_1060Smplr, _27463.xy, uint(rint(_27463.z)), level(_5373.y)).w - _27416.z);
                                                _37914++;
                                                continue;
                                            }
                                            else
                                            {
                                                break;
                                            }
                                        }
                                        _37920 = fast::clamp(1.0 - (_37915 * 32.0), 0.0, 1.0);
                                        break;
                                    } while(false);
                                    float _26697 = _37840 * _37920;
                                    if (_26697 <= 0.0)
                                    {
                                        _37967 = _37214;
                                        _37966 = _37211;
                                        break;
                                    }
                                    _37953 = _26697;
                                }
                                else
                                {
                                    _37953 = _37840;
                                }
                                _37967 = _37214 + ((_26756 * _37782) * _37953);
                                _37966 = _37211 + (((_26756 * _37953) * _36354.xyz) * powr(fast::max(0.0, dot(fast::normalize(_26636 + _5364), _37196)), _37195.w));
                                break;
                            } while(false);
                        }
                        _37213 = _37214;
                        _37210 = _37211;
                    }
                    else
                    {
                        _37213 = float3(0.0);
                        _37210 = float3(0.0);
                    }
                    float3 _37209;
                    float3 _37212;
                    _37212 = _37213;
                    _37209 = _37210;
                    spvUnsafeArray<uint4, 4> _26284;
                    float3 _38953;
                    float3 _38954;
                    for (int _37200 = 0; _37200 < _4271._m0; _37212 = _38954, _37209 = _38953, _37200++)
                    {
                        _26284[0] = _4278._m1[0u];
                        _26284[1] = _4278._m1[1u];
                        _26284[2] = _4278._m1[2u];
                        _26284[3] = _4278._m1[3u];
                        if ((_26284[_37200 >> 7][(_37200 >> 5) & 3] & (1u << uint(_37200 & 31))) != 0u)
                        {
                            float3 _37749;
                            float3 _37750;
                            do
                            {
                                float3 _27539 = _4271._m1[_37200]._m0.xyz - _5111._m0;
                                float _27548 = fast::clamp(1.0 - (length(_27539) / _4271._m1[_37200]._m0.w), 0.0, 1.0);
                                if (_27548 <= 0.0)
                                {
                                    _37750 = _37212;
                                    _37749 = _37209;
                                    break;
                                }
                                float3 _27562 = fast::normalize(_383._m2 * float4(_27539, 0.0)).xyz;
                                bool _27573 = _1084._m14 != 0;
                                float _27577 = dot(_27562, _37196);
                                float _37565;
                                if ((((_1084._m7 & 112) != int(0u)) || ((_1084._m7 & 8) != int(0u))) || _27573)
                                {
                                    _37565 = abs(_27577);
                                }
                                else
                                {
                                    _37565 = fast::max(0.0, _27577);
                                }
                                if ((_27548 * _37565) <= 0.0)
                                {
                                    _37750 = _37212;
                                    _37749 = _37209;
                                    break;
                                }
                                float3 _27669 = (_4271._m1[_37200]._m1.xyz * _4271._m1[_37200]._m1.w) * _383._m13;
                                float3 _27682 = powr(fast::max(mix(float3(dot(_27669, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _27669, float3(_383._m14)) * _27548, float3(0.0)), float3(2.2000000476837158203125));
                                float _37623;
                                do
                                {
                                    if (_4271._m1[_37200]._m2.x < 0.0)
                                    {
                                        _37623 = 1.0;
                                        break;
                                    }
                                    float2 _27745 = float2(int2(_3425.get_width(), _3425.get_height()));
                                    float2 _27752 = _4271._m1[_37200]._m2 / _27745;
                                    float3 _27762 = _5111._m0 - _4271._m1[_37200]._m0.xyz;
                                    float _27774 = ((_4271._m1[_37200]._m0.w * 3.0) * (length(_27762) / _4271._m1[_37200]._m0.w)) * 0.004999999888241291046142578125;
                                    float3 _27796 = (_5111._m0 + ((_5111._m1 * _27774) * (1.0 - fast::max(dot(_5111._m1, fast::normalize(-_27762)), 0.0)))) - _4271._m1[_37200]._m0.xyz;
                                    float _27802 = length(_27796) / _4271._m1[_37200]._m0.w;
                                    float3 _27933 = abs(_27796);
                                    float _27935 = _27933.x;
                                    float _27937 = _27933.y;
                                    bool _27938 = _27935 >= _27937;
                                    bool _27946;
                                    if (_27938)
                                    {
                                        _27946 = _27935 >= _27933.z;
                                    }
                                    else
                                    {
                                        _27946 = _27938;
                                    }
                                    int _37568;
                                    if (_27946)
                                    {
                                        _37568 = (_27796.x > 0.0) ? 0 : 1;
                                    }
                                    else
                                    {
                                        bool _27972 = _27937 >= _27935;
                                        bool _27980;
                                        if (_27972)
                                        {
                                            _27980 = _27937 >= _27933.z;
                                        }
                                        else
                                        {
                                            _27980 = _27972;
                                        }
                                        int _37570;
                                        if (_27980)
                                        {
                                            _37570 = (_27796.y > 0.0) ? 2 : 3;
                                        }
                                        else
                                        {
                                            _37570 = (_27796.z > 0.0) ? 4 : 5;
                                        }
                                        _37568 = _37570;
                                    }
                                    float3 _37573;
                                    float3 _37578;
                                    if (_37568 == 0)
                                    {
                                        _37578 = float3(0.0, -1.0, 0.0);
                                        _37573 = float3(0.0, 0.0, -1.0);
                                    }
                                    else
                                    {
                                        float3 _37574;
                                        float3 _37579;
                                        if (_37568 == 1)
                                        {
                                            _37579 = float3(0.0, -1.0, 0.0);
                                            _37574 = float3(0.0, 0.0, 1.0);
                                        }
                                        else
                                        {
                                            float3 _37575;
                                            float3 _37580;
                                            if (_37568 == 2)
                                            {
                                                _37580 = float3(0.0, 0.0, 1.0);
                                                _37575 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                bool _28044 = _37568 == 3;
                                                float3 _37576;
                                                if (_28044)
                                                {
                                                    _37576 = float3(1.0, 0.0, 0.0);
                                                }
                                                else
                                                {
                                                    _37576 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_37568 == 4));
                                                }
                                                _37580 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_28044));
                                                _37575 = _37576;
                                            }
                                            _37579 = _37580;
                                            _37574 = _37575;
                                        }
                                        _37578 = _37579;
                                        _37573 = _37574;
                                    }
                                    float2 _27814 = float2(0.5) / _27745;
                                    float2 _27817 = _27752 + _27814;
                                    float2 _27823 = (_27752 + float2(0.03125)) - _27814;
                                    float _27830 = _27548 * fast::clamp(1.0 - (_5368 * 0.00048828125), 0.0, 1.0);
                                    int _37583;
                                    if (_27830 > 0.300000011920928955078125)
                                    {
                                        _37583 = 1;
                                    }
                                    else
                                    {
                                        _37583 = (_27830 > 0.100000001490116119384765625) ? 2 : 4;
                                    }
                                    int _27843 = max(1, (_383._m18 / _37583));
                                    float _37585;
                                    _37585 = 0.0;
                                    float _27917;
                                    for (int _37584 = 0; _37584 < _27843; _37585 = _27917, _37584++)
                                    {
                                        float3 _27889 = _27796 + (((_37573 * ((_25983 * _3690[_37584].x) - (_25981 * _3690[_37584].y))) - (_37578 * ((_25981 * _3690[_37584].x) + (_25983 * _3690[_37584].y)))) * _27774);
                                        float3 _28061 = abs(_27889);
                                        float _28063 = _28061.x;
                                        float _28065 = _28061.y;
                                        bool _28066 = _28063 >= _28065;
                                        bool _28074;
                                        if (_28066)
                                        {
                                            _28074 = _28063 >= _28061.z;
                                        }
                                        else
                                        {
                                            _28074 = _28066;
                                        }
                                        float _37586;
                                        float _37591;
                                        float _37596;
                                        int _37601;
                                        if (_28074)
                                        {
                                            bool _28080 = _27889.x > 0.0;
                                            float _37587;
                                            if (_28080)
                                            {
                                                _37587 = -_27889.z;
                                            }
                                            else
                                            {
                                                _37587 = _27889.z;
                                            }
                                            _37601 = _28080 ? 0 : 1;
                                            _37596 = _28063;
                                            _37591 = -_27889.y;
                                            _37586 = _37587;
                                        }
                                        else
                                        {
                                            bool _28100 = _28065 >= _28063;
                                            bool _28108;
                                            if (_28100)
                                            {
                                                _28108 = _28065 >= _28061.z;
                                            }
                                            else
                                            {
                                                _28108 = _28100;
                                            }
                                            float _37588;
                                            float _37593;
                                            float _37598;
                                            int _37603;
                                            if (_28108)
                                            {
                                                bool _28114 = _27889.y > 0.0;
                                                float _37594;
                                                if (_28114)
                                                {
                                                    _37594 = _27889.z;
                                                }
                                                else
                                                {
                                                    _37594 = -_27889.z;
                                                }
                                                _37603 = _28114 ? 2 : 3;
                                                _37598 = _28065;
                                                _37593 = _37594;
                                                _37588 = _27889.x;
                                            }
                                            else
                                            {
                                                bool _28132 = _27889.z > 0.0;
                                                float _37590;
                                                if (_28132)
                                                {
                                                    _37590 = _27889.x;
                                                }
                                                else
                                                {
                                                    _37590 = -_27889.x;
                                                }
                                                _37603 = _28132 ? 4 : 5;
                                                _37598 = _28061.z;
                                                _37593 = -_27889.y;
                                                _37588 = _37590;
                                            }
                                            _37601 = _37603;
                                            _37596 = _37598;
                                            _37591 = _37593;
                                            _37586 = _37588;
                                        }
                                        float2 _28157 = (float2(_37586, _37591) / float2(2.0 * _37596)) + float2(0.5);
                                        _28157.y = 1.0 - _28157.y;
                                        float3 _27913 = float3(fast::clamp(_27752 + (_28157 * float2(0.03125)), _27817, _27823), _27802);
                                        float _37606;
                                        do
                                        {
                                            if (_37601 == 0)
                                            {
                                                _37606 = _3425.sample_compare(_3425Smplr, _27913.xy, _27802);
                                                break;
                                            }
                                            else
                                            {
                                                if (_37601 == 1)
                                                {
                                                    _37606 = _3436.sample_compare(_3436Smplr, _27913.xy, _27802);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_37601 == 2)
                                                    {
                                                        _37606 = _3447.sample_compare(_3447Smplr, _27913.xy, _27802);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_37601 == 3)
                                                        {
                                                            _37606 = _3458.sample_compare(_3458Smplr, _27913.xy, _27802);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            if (_37601 == 4)
                                                            {
                                                                _37606 = _3469.sample_compare(_3469Smplr, _27913.xy, _27802);
                                                                break;
                                                            }
                                                            else
                                                            {
                                                                _37606 = _3476.sample_compare(_3476Smplr, _27913.xy, _27802);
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
                                        _27917 = _37585 + _37606;
                                    }
                                    _37623 = _37585 / float(_27843);
                                    break;
                                } while(false);
                                if (_37623 <= 0.0)
                                {
                                    _37750 = _37212;
                                    _37749 = _37209;
                                    break;
                                }
                                bool _27610 = !_27573;
                                bool _27616;
                                if (_27610)
                                {
                                    _27616 = _383._m19 != 0;
                                }
                                else
                                {
                                    _27616 = _27610;
                                }
                                float _37736;
                                if (_27616)
                                {
                                    float _37703;
                                    do
                                    {
                                        float3 _28251 = fast::normalize(float3(dot(_27562, _5111._m4), dot(_27562, _5111._m5), dot(_27562, _5111._m3)));
                                        float2 _28264 = ((_28251.xy / float2(fast::max(_28251.z, 0.100000001490116119384765625))) * _5951) * _5951;
                                        float _28270 = length(_28264) / exp2(_5373.y);
                                        float _28372 = fast::clamp((_28270 - 0.5) * 0.666666686534881591796875, 0.0, 1.0);
                                        if (_28372 <= 0.0)
                                        {
                                            _37703 = 1.0;
                                            break;
                                        }
                                        float3 _28379 = float3(_36698, 1.0);
                                        float4 _28381 = _1060.sample(_1060Smplr, _28379.xy, uint(rint(_28379.z)), level(_5373.y));
                                        float _28382 = _28381.w;
                                        float _28283 = 1.0 - _28382;
                                        float _28286 = _28372 * _28283;
                                        float _28303 = fast::clamp(ceil(((_28270 * _28286) * 2.0) * _383._m21), 1.0, 16.0 * _383._m21);
                                        float3 _28320 = float3((_28264 * _28286) * (float2(1.0) / float2(int3(_1060.get_width(), _1060.get_height(), _1060.get_array_size()).xy)), _28283) / float3(_28303);
                                        float _37698;
                                        float3 _37701;
                                        _37701 = float3(_36698, _28382);
                                        _37698 = 0.0;
                                        int _37697 = 0;
                                        for (;;)
                                        {
                                            bool _28332 = _37697 < int(_28303);
                                            bool _28338;
                                            if (_28332)
                                            {
                                                _28338 = (_37698 * 32.0) < 1.0;
                                            }
                                            else
                                            {
                                                _28338 = _28332;
                                            }
                                            if (_28338)
                                            {
                                                float3 _28342 = _37701 + _28320;
                                                float3 _28389 = float3(_28342.xy, 1.0);
                                                _37701 = _28342;
                                                _37698 = fast::max(_37698, _1060.sample(_1060Smplr, _28389.xy, uint(rint(_28389.z)), level(_5373.y)).w - _28342.z);
                                                _37697++;
                                                continue;
                                            }
                                            else
                                            {
                                                break;
                                            }
                                        }
                                        _37703 = fast::clamp(1.0 - (_37698 * 32.0), 0.0, 1.0);
                                        break;
                                    } while(false);
                                    float _27623 = _37623 * _37703;
                                    if (_27623 <= 0.0)
                                    {
                                        _37750 = _37212;
                                        _37749 = _37209;
                                        break;
                                    }
                                    _37736 = _27623;
                                }
                                else
                                {
                                    _37736 = _37623;
                                }
                                _37750 = _37212 + ((_27682 * _37565) * _37736);
                                _37749 = _37209 + (((_27682 * _37736) * _36354.xyz) * powr(fast::max(0.0, dot(fast::normalize(_27562 + _5364), _37196)), _37195.w));
                                break;
                            } while(false);
                            _38954 = _37750;
                            _38953 = _37749;
                        }
                        else
                        {
                            _38954 = _37212;
                            _38953 = _37209;
                        }
                    }
                    float3 _37263;
                    do
                    {
                        float4 _28512 = _1503.sample(_1503Smplr, _5111._m7);
                        float3 _28520 = ((_28512.xyz * 2.0) - float3(1.0)) * _383._m15;
                        float _28438 = length(_28520);
                        if (_28438 == 0.0)
                        {
                            _37263 = _37212;
                            break;
                        }
                        float _28464 = _28438 * ((dot(_5111._m3, fast::normalize(float3x3(_383._m2[0].xyz, _383._m2[1].xyz, _383._m2[2].xyz) * _28520)) < (-0.25)) ? 0.25 : 1.0);
                        if (_28464 == 0.0)
                        {
                            _37263 = _37212;
                            break;
                        }
                        float3 _28480 = (_5111._m0 * 0.0500000007450580596923828125) + float3(float(_383._m11) * 0.0005000000237487256526947021484375);
                        float3 _28535 = floor(_28480);
                        float3 _28538 = _28480 - _28535;
                        float3 _28546 = (_28538 * _28538) * (float3(3.0) - (_28538 * 2.0));
                        float3 _28620 = fract(_28535 * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _28629 = _28620 + float3(dot(_28620, _28620.yxz + float3(19.1900005340576171875)));
                        float _28631 = _28629.x;
                        float _28633 = _28629.y;
                        float _28636 = _28629.z;
                        float3 _28663 = fract((_28535 + float3(1.0, 0.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _28672 = _28663 + float3(dot(_28663, _28663.yxz + float3(19.1900005340576171875)));
                        float _28674 = _28672.x;
                        float _28676 = _28672.y;
                        float _28679 = _28672.z;
                        float _28560 = _28546.x;
                        float3 _28706 = fract((_28535 + float3(0.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _28715 = _28706 + float3(dot(_28706, _28706.yxz + float3(19.1900005340576171875)));
                        float _28717 = _28715.x;
                        float _28719 = _28715.y;
                        float _28722 = _28715.z;
                        float3 _28749 = fract((_28535 + float3(1.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _28758 = _28749 + float3(dot(_28749, _28749.yxz + float3(19.1900005340576171875)));
                        float _28760 = _28758.x;
                        float _28762 = _28758.y;
                        float _28765 = _28758.z;
                        float _28578 = _28546.z;
                        float3 _28792 = fract((_28535 + float3(0.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _28801 = _28792 + float3(dot(_28792, _28792.yxz + float3(19.1900005340576171875)));
                        float _28803 = _28801.x;
                        float _28805 = _28801.y;
                        float _28808 = _28801.z;
                        float3 _28835 = fract((_28535 + float3(1.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _28844 = _28835 + float3(dot(_28835, _28835.yxz + float3(19.1900005340576171875)));
                        float _28846 = _28844.x;
                        float _28848 = _28844.y;
                        float _28851 = _28844.z;
                        float3 _28878 = fract((_28535 + float3(0.0, 1.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _28887 = _28878 + float3(dot(_28878, _28878.yxz + float3(19.1900005340576171875)));
                        float _28889 = _28887.x;
                        float _28891 = _28887.y;
                        float _28894 = _28887.z;
                        float3 _28921 = fract((_28535 + float3(1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _28930 = _28921 + float3(dot(_28921, _28921.yxz + float3(19.1900005340576171875)));
                        float _28932 = _28930.x;
                        float _28934 = _28930.y;
                        float _28937 = _28930.z;
                        float _28615 = mix(mix(mix(dot(_28538, float3(-1.0) + (fract(float3((_28631 + _28633) * _28636, (_28631 + _28636) * _28633, (_28633 + _28636) * _28631)) * 2.0)), dot(_28538 - float3(1.0, 0.0, 0.0), float3(-1.0) + (fract(float3((_28674 + _28676) * _28679, (_28674 + _28679) * _28676, (_28676 + _28679) * _28674)) * 2.0)), _28560), mix(dot(_28538 - float3(0.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_28717 + _28719) * _28722, (_28717 + _28722) * _28719, (_28719 + _28722) * _28717)) * 2.0)), dot(_28538 - float3(1.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_28760 + _28762) * _28765, (_28760 + _28765) * _28762, (_28762 + _28765) * _28760)) * 2.0)), _28560), _28578), mix(mix(dot(_28538 - float3(0.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_28803 + _28805) * _28808, (_28803 + _28808) * _28805, (_28805 + _28808) * _28803)) * 2.0)), dot(_28538 - float3(1.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_28846 + _28848) * _28851, (_28846 + _28851) * _28848, (_28848 + _28851) * _28846)) * 2.0)), _28560), mix(dot(_28538 - float3(0.0, 1.0, 1.0), float3(-1.0) + (fract(float3((_28889 + _28891) * _28894, (_28889 + _28894) * _28891, (_28891 + _28894) * _28889)) * 2.0)), dot(_28538 - float3(1.0), float3(-1.0) + (fract(float3((_28932 + _28934) * _28937, (_28932 + _28937) * _28934, (_28934 + _28937) * _28932)) * 2.0)), _28560), _28578), _28546.y);
                        _37263 = _37212 + fast::max(float3(0.0), ((_26440 + _37212) * _28464) * fast::clamp(powr(1.019999980926513671875 - abs(_28615), 5.0), 0.0, 1.0));
                        break;
                    } while(false);
                    bool _28987 = (_1084._m7 & 112) != int(0u);
                    bool _28991 = (_1084._m7 & 8) != int(0u);
                    bool _28994 = _1084._m14 != 0;
                    float _29132 = 1.0 - fast::clamp(_25967 * 0.001953125, 0.0, 1.0);
                    float3 _37265;
                    float3 _37266;
                    _37266 = _37263;
                    _37265 = _37209;
                    float3 _38967;
                    float3 _38968;
                    float _39123;
                    float _37413;
                    for (int _37264 = 0; _37264 < _383._m27; _37413 = _39123, _37266 = _38968, _37265 = _38967, _37264++)
                    {
                        float3 _29016 = fast::normalize(_383._m2 * float4(_383._m29[_37264]._m0.xyz, 0.0)).xyz;
                        float _29020 = dot(_29016, _37196);
                        float _37381;
                        if ((_28987 || _28991) || _28994)
                        {
                            _37381 = abs(_29020);
                        }
                        else
                        {
                            _37381 = fast::max(0.0, _29020);
                        }
                        if (_37381 <= 0.0)
                        {
                            _39123 = _37413;
                            _38968 = _37266;
                            _38967 = _37265;
                            continue;
                        }
                        float _37457;
                        if (_383._m29[_37264]._m5 > 0.0)
                        {
                            float _29176 = mix(1.0, _2869.sample(_2869Smplr, (((_5111._m0.xy + (_383._m41.xy * (_383._m41.z - _5111._m0.z))) - _383._m40.xy) * _383._m40.zw), level(0.0)).x, _383._m29[_37264]._m5 * fast::clamp(1.0 - ((_5111._m0.z - _383._m41.z) * _383._m41.w), 0.0, 1.0));
                            if (_29176 <= 0.0)
                            {
                                _39123 = _37413;
                                _38968 = _37266;
                                _38967 = _37265;
                                continue;
                            }
                            _37457 = _29176;
                        }
                        else
                        {
                            _37457 = 1.0;
                        }
                        float _37408;
                        do
                        {
                            if (_383._m29[_37264]._m3 == 0)
                            {
                                _37408 = 1.0;
                                break;
                            }
                            float2 _29228 = float2(1.0) / float2(int3(_2985.get_width(), _2985.get_height(), _2985.get_array_size()).xy);
                            bool _37400;
                            float _37409;
                            int _37384 = 0;
                            for (;;)
                            {
                                if (_37384 < _383._m29[_37264]._m3)
                                {
                                    int _29311 = _37384 / 4;
                                    int _29313 = spvSMod(_37384, 4);
                                    float4 _29329 = _383._m29[_37264]._m7[_37384] * float4(_5111._m0 + (_26386 * _383._m29[_37264]._m2[_29311][_29313]), 1.0);
                                    float _29332 = _29329.x * 0.5;
                                    float _29333 = _29332 + 0.5;
                                    float _29336 = _29329.y * 0.5;
                                    float _29337 = 0.5 - _29336;
                                    float _29339 = _29329.z;
                                    float3 _29340 = float3(_29333, _29337, _29339);
                                    float _29356 = _29228.x * 2.0;
                                    float _29357 = fast::min(fast::min(_29333, _29337), fast::min(0.5 - _29332, _29336 + 0.5)) - _29356;
                                    if ((isunordered(_29357, 0.0) || _29357 < 0.0))
                                    {
                                        _37384++;
                                        continue;
                                    }
                                    float _29405 = float(_383._m29[_37264]._m4 + _37384);
                                    int _37385;
                                    float _37386;
                                    _37386 = 0.0;
                                    _37385 = -1;
                                    float _37407;
                                    for (; _37385 <= 1; _37386 = _37407, _37385++)
                                    {
                                        _37407 = _37386;
                                        for (int _37405 = -1; _37405 <= 1; )
                                        {
                                            float4 _29432 = float4(_29340.xy + (float2(float(_37385), float(_37405)) * _29228), _29405, _29339);
                                            _37407 += _2985.sample_compare(_2985Smplr, _29432.xy, uint(rint(_29432.z)), _29339);
                                            _37405++;
                                            continue;
                                        }
                                    }
                                    float _29446 = _37386 * 0.111111111938953399658203125;
                                    int _29377 = _37384 + 1;
                                    bool _29383 = _383._m29[_37264]._m6 > 0.0;
                                    float _37387;
                                    if ((_29377 == _383._m29[_37264]._m3) && _29383)
                                    {
                                        _37387 = mix(1.0, _29446, fast::clamp(_29357 / _383._m29[_37264]._m6, 0.0, 1.0));
                                    }
                                    else
                                    {
                                        _37387 = _29446;
                                    }
                                    float _29253 = _29357 * 10.0;
                                    bool _29255 = _29253 < 1.0;
                                    bool _29262;
                                    if (_29255)
                                    {
                                        _29262 = _29377 < _383._m29[_37264]._m3;
                                    }
                                    else
                                    {
                                        _29262 = _29255;
                                    }
                                    float _37397;
                                    if (_29262)
                                    {
                                        float4 _29471 = _383._m29[_37264]._m7[_29377] * float4(_5111._m0 + (_26386 * _383._m29[_37264]._m2[_29377 / 4][spvSMod(_29377, 4)]), 1.0);
                                        float _29474 = _29471.x * 0.5;
                                        float _29475 = _29474 + 0.5;
                                        float _29478 = _29471.y * 0.5;
                                        float _29479 = 0.5 - _29478;
                                        float _29481 = _29471.z;
                                        float3 _29482 = float3(_29475, _29479, _29481);
                                        float _29499 = fast::min(fast::min(_29475, _29479), fast::min(0.5 - _29474, _29478 + 0.5)) - _29356;
                                        float _37398;
                                        if (_29499 >= 0.0)
                                        {
                                            float _29547 = float(_383._m29[_37264]._m4 + _29377);
                                            int _37392;
                                            float _37393;
                                            _37393 = 0.0;
                                            _37392 = -1;
                                            float _37404;
                                            for (; _37392 <= 1; _37393 = _37404, _37392++)
                                            {
                                                _37404 = _37393;
                                                for (int _37402 = -1; _37402 <= 1; )
                                                {
                                                    float4 _29574 = float4(_29482.xy + (float2(float(_37392), float(_37402)) * _29228), _29547, _29481);
                                                    _37404 += _2985.sample_compare(_2985Smplr, _29574.xy, uint(rint(_29574.z)), _29481);
                                                    _37402++;
                                                    continue;
                                                }
                                            }
                                            float _29588 = _37393 * 0.111111111938953399658203125;
                                            float _37394;
                                            if (((_37384 + 2) == _383._m29[_37264]._m3) && _29383)
                                            {
                                                _37394 = mix(1.0, _29588, fast::clamp(_29499 / _383._m29[_37264]._m6, 0.0, 1.0));
                                            }
                                            else
                                            {
                                                _37394 = _29588;
                                            }
                                            _37398 = mix(_37394, _37387, _29253);
                                        }
                                        else
                                        {
                                            float _37399;
                                            if (_29383)
                                            {
                                                _37399 = mix(1.0, _37387, _29253);
                                            }
                                            else
                                            {
                                                _37399 = _37387;
                                            }
                                            _37398 = _37399;
                                        }
                                        _37397 = _37398;
                                    }
                                    else
                                    {
                                        _37397 = _37387;
                                    }
                                    _37409 = _37397;
                                    _37400 = true;
                                    break;
                                }
                                else
                                {
                                    _37409 = _37413;
                                    _37400 = false;
                                    break;
                                }
                            }
                            if (_37400)
                            {
                                _37408 = _37409;
                                break;
                            }
                            _37408 = 1.0;
                            break;
                        } while(false);
                        float _29062 = _37457 * _37408;
                        if (_29062 <= 0.0)
                        {
                            _39123 = _37408;
                            _38968 = _37266;
                            _38967 = _37265;
                            continue;
                        }
                        bool _29068 = !_28994;
                        bool _29074;
                        if (_29068)
                        {
                            _29074 = _383._m19 != 0;
                        }
                        else
                        {
                            _29074 = _29068;
                        }
                        bool _29080;
                        if (_29074)
                        {
                            _29080 = _5951 != 0.0;
                        }
                        else
                        {
                            _29080 = _29074;
                        }
                        float _37555;
                        if (_29080 && (_29132 > 0.0))
                        {
                            float _37510;
                            do
                            {
                                float3 _29626 = fast::normalize(float3(dot(_29016, _5111._m4), dot(_29016, _5111._m5), dot(_29016, _5111._m3)));
                                float2 _29639 = ((_29626.xy / float2(fast::max(_29626.z, 0.100000001490116119384765625))) * _5951) * _5951;
                                float _29645 = length(_29639) / exp2(_5373.y);
                                float _29747 = fast::clamp((_29645 - 0.5) * 0.666666686534881591796875, 0.0, 1.0);
                                if (_29747 <= 0.0)
                                {
                                    _37510 = 1.0;
                                    break;
                                }
                                float3 _29754 = float3(_36698, 1.0);
                                float4 _29756 = _1060.sample(_1060Smplr, _29754.xy, uint(rint(_29754.z)), level(_5373.y));
                                float _29757 = _29756.w;
                                float _29658 = 1.0 - _29757;
                                float _29661 = _29747 * _29658;
                                float _29678 = fast::clamp(ceil(((_29645 * _29661) * 2.0) * _383._m21), 1.0, 16.0 * _383._m21);
                                float3 _29695 = float3((_29639 * _29661) * (float2(1.0) / float2(int3(_1060.get_width(), _1060.get_height(), _1060.get_array_size()).xy)), _29658) / float3(_29678);
                                float _37505;
                                float3 _37508;
                                _37508 = float3(_36698, _29757);
                                _37505 = 0.0;
                                int _37504 = 0;
                                for (;;)
                                {
                                    bool _29707 = _37504 < int(_29678);
                                    bool _29713;
                                    if (_29707)
                                    {
                                        _29713 = (_37505 * 32.0) < 1.0;
                                    }
                                    else
                                    {
                                        _29713 = _29707;
                                    }
                                    if (_29713)
                                    {
                                        float3 _29717 = _37508 + _29695;
                                        float3 _29764 = float3(_29717.xy, 1.0);
                                        _37508 = _29717;
                                        _37505 = fast::max(_37505, _1060.sample(_1060Smplr, _29764.xy, uint(rint(_29764.z)), level(_5373.y)).w - _29717.z);
                                        _37504++;
                                        continue;
                                    }
                                    else
                                    {
                                        break;
                                    }
                                }
                                _37510 = fast::clamp(1.0 - (_37505 * 32.0), 0.0, 1.0);
                                break;
                            } while(false);
                            float _29092 = _29062 * mix(1.0, _37510, _29132);
                            if (_29092 <= 0.0)
                            {
                                _39123 = _37408;
                                _38968 = _37266;
                                _38967 = _37265;
                                continue;
                            }
                            _37555 = _29092;
                        }
                        else
                        {
                            _37555 = _29062;
                        }
                        float3 _29787 = (_383._m29[_37264]._m1.xyz * _383._m29[_37264]._m1.w) * _383._m13;
                        float3 _29800 = powr(fast::max(mix(float3(dot(_29787, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _29787, float3(_383._m14)), float3(0.0)), float3(2.2000000476837158203125));
                        _39123 = _37408;
                        _38968 = _37266 + ((_29800 * _37381) * _37555);
                        _38967 = _37265 + (((_29800 * _37555) * _36354.xyz) * powr(fast::max(0.0, dot(fast::normalize(_29016 + _5364), _37196)), _37195.w));
                    }
                    _37273 = _37265;
                    _37268 = _37266;
                    _37267 = _26440;
                }
                else
                {
                    _37273 = float3(0.0);
                    _37268 = float3(0.0);
                    _37267 = float3(0.0);
                }
                float3 _37282;
                float3 _37283;
                float3 _37284;
                if (_25969 > 0.0)
                {
                    float3 _26007 = float3(_25969);
                    bool _29852;
                    if (_5303)
                    {
                        _29852 = (_1084._m7 & 120) == 0;
                    }
                    else
                    {
                        _29852 = _5303;
                    }
                    float3 _29855 = fast::normalize(_5111._m1);
                    float3 _37270;
                    _37270 = float3(0.0);
                    float3 _38969;
                    for (int _37269 = 0; _37269 < _383._m27; _37270 = _38969, _37269++)
                    {
                        float _29868 = dot(_383._m29[_37269]._m0.xyz, _29855);
                        float _37359;
                        if (_29852)
                        {
                            _37359 = fast::max(0.0, _29868);
                        }
                        else
                        {
                            _37359 = abs(_29868);
                        }
                        if (_37359 <= 0.0)
                        {
                            _38969 = _37270;
                            continue;
                        }
                        float _37361;
                        if (_383._m29[_37269]._m5 > 0.0)
                        {
                            _37361 = mix(1.0, _2869.sample(_2869Smplr, (((_5111._m0.xy + (_383._m41.xy * (_383._m41.z - _5111._m0.z))) - _383._m40.xy) * _383._m40.zw), level(0.0)).x, _383._m29[_37269]._m5 * fast::clamp(1.0 - ((_5111._m0.z - _383._m41.z) * _383._m41.w), 0.0, 1.0));
                        }
                        else
                        {
                            _37361 = 1.0;
                        }
                        float _37374;
                        if (_37361 > 0.0)
                        {
                            float _37364;
                            do
                            {
                                int _29984 = _383._m29[_37269]._m3 - 1;
                                if (_29984 < 0)
                                {
                                    _37364 = 1.0;
                                    break;
                                }
                                float4 _30065 = _383._m29[_37269]._m7[_29984] * float4(_5111._m0 + (_29855 * _383._m29[_37269]._m2[_29984 / 4][spvSMod(_29984, 4)]), 1.0);
                                float _30068 = _30065.x * 0.5;
                                float _30069 = _30068 + 0.5;
                                float _30072 = _30065.y * 0.5;
                                float _30073 = 0.5 - _30072;
                                float _30075 = _30065.z;
                                float _30093 = fast::min(fast::min(_30069, _30073), fast::min(0.5 - _30068, _30072 + 0.5)) - ((float2(1.0) / float2(int3(_2985.get_width(), _2985.get_height(), _2985.get_array_size()).xy)).x * 2.0);
                                if ((isunordered(_30093, 0.0) || _30093 < 0.0))
                                {
                                    _37364 = 1.0;
                                    break;
                                }
                                float4 _30020 = float4(_30069, _30073, float(_383._m29[_37269]._m4 + _29984), _30075);
                                float _30022 = _2985.sample_compare(_2985Smplr, _30020.xy, uint(rint(_30020.z)), _30075);
                                float _37363;
                                if (_383._m29[_37269]._m6 > 0.0)
                                {
                                    _37363 = mix(1.0, _30022, fast::clamp(_30093 / _383._m29[_37269]._m6, 0.0, 1.0));
                                }
                                else
                                {
                                    _37363 = _30022;
                                }
                                _37364 = _37363;
                                break;
                            } while(false);
                            _37374 = _37361 * _37364;
                        }
                        else
                        {
                            _37374 = _37361;
                        }
                        float3 _30115 = (_383._m29[_37269]._m1.xyz * _383._m29[_37269]._m1.w) * _383._m13;
                        _38969 = _37270 + ((powr(fast::max(mix(float3(dot(_30115, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _30115, float3(_383._m14)), float3(0.0)), float3(2.2000000476837158203125)) * _37359) * _37374);
                    }
                    _37284 = mix(_37267, _5111._m9, _26007);
                    _37283 = mix(_37268, _5111._m10 + _37270, _26007);
                    _37282 = _37273 * (1.0 - _25969);
                }
                else
                {
                    _37284 = _37267;
                    _37283 = _37268;
                    _37282 = _37273;
                }
                float4 _5763 = out.m_5143;
                float3 _30149 = powr(fast::max((powr(fast::max(_5763.xyz, float3(0.0)), float3(2.2000000476837158203125)) * mix(float3(1.0), _37284 + _37283, float3(_1084._m19))) + (_37282 * _1084._m19), float3(0.0)), float3(0.4545454680919647216796875));
                out.m_5143.x = _30149.x;
                out.m_5143.y = _30149.y;
                out.m_5143.z = _30149.z;
            }
            if ((_1084._m14 & 262144) == 262144)
            {
                float4 _5788 = out.m_5143;
                float3 _5790 = _5788.xyz + (_36735.xyz * _1084._m20);
                out.m_5143.x = _5790.x;
                out.m_5143.y = _5790.y;
                out.m_5143.z = _5790.z;
            }
            float4 _5798 = out.m_5143;
            float4 _37357;
            do
            {
                float _30277 = _383._m6.w * _383._m34;
                float3 _30351 = transpose(float3x3(_383._m2[0].xyz, _383._m2[1].xyz, _383._m2[2].xyz)) * _383._m2[3].xyz;
                float3 _30352 = -_30351;
                float _30304 = _30352.z;
                float _30308 = fast::min(_30304, _5111._m0.z);
                float _30312 = fast::max(_30304, _5111._m0.z);
                float _30315 = _30312 - _30308;
                float _37334;
                if (_30315 > 1.0)
                {
                    _37334 = ((fast::min(_30312, _383._m35) - fast::min(_30308, _383._m35)) + (_383._m37 * (exp((-fast::max(fast::max(_30308, _383._m35) - _383._m35, 0.0)) / _383._m37) - exp((-fast::max(fast::max(_30312, _383._m35) - _383._m35, 0.0)) / _383._m37)))) / _30315;
                }
                else
                {
                    _37334 = exp((-fast::max((0.5 * (_30308 + _30312)) - _383._m35, 0.0)) / _383._m37);
                }
                float _30291 = _30277 * smoothstep(_383._m7.x, fast::max(_383._m7.y, _383._m7.x + 1.0), _5368 * mix(_37334, 1.0, _383._m36));
                float _37339;
                do
                {
                    if (_383._m6.w <= 0.0)
                    {
                        _37339 = 0.0;
                        break;
                    }
                    float _37335;
                    do
                    {
                        if (_383._m28.y <= 0.0)
                        {
                            _37335 = 0.0;
                            break;
                        }
                        _37335 = smoothstep(_383._m28.x, fast::max(_383._m28.y, _383._m28.x + 1.0), distance(_30352, _5111._m0));
                        break;
                    } while(false);
                    float _37338;
                    do
                    {
                        if (_383._m7.w <= 0.0)
                        {
                            _37338 = 0.0;
                            break;
                        }
                        float _37337;
                        _37337 = 0.0;
                        for (int _37336 = 0; _37336 < 16; )
                        {
                            float2 _30519 = mix(_30352.xy, _5111._m0.xy, float2((float(_37336) + 0.5) * 0.0625));
                            float2 _30530 = fast::min(_30519 - _383._m8.xy, _383._m8.zw - _30519);
                            _37337 += (1.0 - smoothstep(0.0, _383._m7.w, fast::min(_30530.x, _30530.y)));
                            _37336++;
                            continue;
                        }
                        _37338 = 1.0 - exp(-(((_37337 * 0.375) * distance(_30352.xy, _5111._m0.xy)) / _383._m7.w));
                        break;
                    } while(false);
                    _37339 = _383._m6.w * fast::max(_37335, _37338);
                    break;
                } while(false);
                float _37346;
                if ((_1084._m14 & 16777216) == 16777216)
                {
                    _37346 = 1.0 - smoothstep(_1084._m24, _1084._m25, _5368);
                }
                else
                {
                    _37346 = 1.0;
                }
                if ((_1084._m14 & 67108864) == 67108864)
                {
                    float3 _30191 = mix(_5798.xyz, _383._m6.xyz, float3(_30291));
                    float4 _36596;
                    _36596.x = _30191.x;
                    _36596.y = _30191.y;
                    _36596.z = _30191.z;
                    float3 _30570 = fast::normalize(_5111._m0 + _30351);
                    float4 _30604 = _955.sample(_955Smplr, float3(-_30570.x, _30570.yz));
                    float _30627 = fast::max(dot(_30570, _383._m31.xyz), 0.0);
                    float _30631 = 1.0 - abs(_30570.z);
                    float _37352;
                    do
                    {
                        if (_383._m7.z <= 0.0)
                        {
                            _37352 = 0.0;
                            break;
                        }
                        float3 _30686 = fast::normalize(_30570);
                        float _30688 = _30686.z;
                        float _37351;
                        if (_30688 > 0.0)
                        {
                            _37351 = fast::clamp((fast::max(_383._m35 - _30304, 0.0) + (_383._m37 * exp((-fast::max(fast::max(_30304, _383._m35) - _383._m35, 0.0)) / _383._m37))) / (_30688 * _383._m7.y), 0.0, 1.0);
                        }
                        else
                        {
                            _37351 = 1.0;
                        }
                        _37352 = (_30277 * (1.0 - smoothstep(0.0, _383._m7.z, _30688))) * mix(_37351, 1.0, _383._m36);
                        break;
                    } while(false);
                    _37357 = float4(mix(_36596.xyz, mix((_30604.xyz * _383._m30.xyz) + (_383._m33.xyz * ((((((_30627 * _30627) * _30627) * _30627) * _30631) * _30631) + (0.5 * powr(_30627, 64.0)))), _383._m6.xyz, float3(fast::max(_37352, _383._m6.w * _383._m30.w))), float3(_37339)), _5798.w * _37346);
                    break;
                }
                float4 _37358;
                if (_1084._m26 < 0.0)
                {
                    float3 _30228 = mix(_5798.xyz, _383._m6.xyz, float3(_30291));
                    float4 _36618 = _5798;
                    _36618.x = _30228.x;
                    _36618.y = _30228.y;
                    _36618.z = _30228.z;
                    float3 _30771 = fast::normalize(_5111._m0 + _30351);
                    float4 _30805 = _955.sample(_955Smplr, float3(-_30771.x, _30771.yz));
                    float _30828 = fast::max(dot(_30771, _383._m31.xyz), 0.0);
                    float _30832 = 1.0 - abs(_30771.z);
                    float _37348;
                    do
                    {
                        if (_383._m7.z <= 0.0)
                        {
                            _37348 = 0.0;
                            break;
                        }
                        float3 _30887 = fast::normalize(_30771);
                        float _30889 = _30887.z;
                        float _37347;
                        if (_30889 > 0.0)
                        {
                            _37347 = fast::clamp((fast::max(_383._m35 - _30304, 0.0) + (_383._m37 * exp((-fast::max(fast::max(_30304, _383._m35) - _383._m35, 0.0)) / _383._m37))) / (_30889 * _383._m7.y), 0.0, 1.0);
                        }
                        else
                        {
                            _37347 = 1.0;
                        }
                        _37348 = (_30277 * (1.0 - smoothstep(0.0, _383._m7.z, _30889))) * mix(_37347, 1.0, _383._m36);
                        break;
                    } while(false);
                    float3 _30241 = mix(_36618.xyz, mix((_30805.xyz * _383._m30.xyz) + (_383._m33.xyz * ((((((_30828 * _30828) * _30828) * _30828) * _30832) * _30832) + (0.5 * powr(_30828, 64.0)))), _383._m6.xyz, float3(fast::max(_37348, _383._m6.w * _383._m30.w))), float3(_37339));
                    float4 _36631 = _36618;
                    _36631.x = _30241.x;
                    _36631.y = _30241.y;
                    _36631.z = _30241.z;
                    _37358 = _36631;
                }
                else
                {
                    _37358 = mix(float4(_1084._m26, _1084._m26, _1084._m26, _1084._m27), _5798, float4(((1.0 - _30291) * (1.0 - _37339)) * _37346));
                }
                _37357 = _37358;
                break;
            } while(false);
            out.m_5143 = _37357;
        }
        if (_383._m26 == 1)
        {
            float3 _38328;
            do
            {
                int3 _31016 = clamp(int3(floor(((_5111._m0 - _383._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_383._m5._m3.xyz) - int3(1));
                int _31043 = (((((_31016.z * int(_383._m5._m3.y)) + _31016.y) * int(_383._m5._m3.x)) + _31016.x) * 2) + 1;
                if (_1429._m0[_31043] < 3)
                {
                    _38328 = float3(0.0, 0.20000000298023223876953125, 1.0);
                    break;
                }
                else
                {
                    if (_1429._m0[_31043] < 6)
                    {
                        _38328 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                        break;
                    }
                    else
                    {
                        if (_1429._m0[_31043] < 9)
                        {
                            _38328 = float3(1.0, 0.60000002384185791015625, 0.0);
                            break;
                        }
                    }
                }
                _38328 = float3(1.0, 0.100000001490116119384765625, 0.0);
                break;
            } while(false);
            out.m_5143.x = _38328.x;
            out.m_5143.y = _38328.y;
            out.m_5143.z = _38328.z;
        }
        break;
    } while(false);
    return out;
}


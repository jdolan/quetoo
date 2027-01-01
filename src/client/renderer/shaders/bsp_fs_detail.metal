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

struct _1434
{
    int _m0[1];
};

struct _1451
{
    int _m0[1];
};

struct _4244
{
    float4 _m0;
    float4 _m1;
    float2 _m2;
};

struct _4246
{
    int _m0;
    _4244 _m1[1];
};

struct _4276
{
    int _m0;
    _4244 _m1[1];
};

struct _4283
{
    float4x4 _m0;
    uint4 _m1[4];
    int _m2;
    int _m3;
};

constant float _36664 = {};
constant float3 _36668 = {};
constant float4 _36678 = {};
constant float4 _39789 = {};

constant spvUnsafeArray<float2, 16> _3697 = spvUnsafeArray<float2, 16>({ float2(0.2770744860172271728515625, 0.69514548778533935546875), float2(-0.59327852725982666015625, -0.1203283965587615966796875), float2(0.449474990367889404296875, 0.246909797191619873046875), float2(-0.1460638940334320068359375, -0.5679666996002197265625), float2(0.64004981517791748046875, -0.407194793224334716796875), float2(-0.3631913959980010986328125, 0.79357779026031494140625), float2(0.124885700643062591552734375, -0.897523820400238037109375), float2(-0.7720317840576171875, 0.443845808506011962890625), float2(0.88518059253692626953125, 0.1653372943401336669921875), float2(-0.52380120754241943359375, -0.726029574871063232421875), float2(0.3642682135105133056640625, 0.596805393695831298828125), float2(-0.833170115947723388671875, -0.33283460140228271484375), float2(0.552725970745086669921875, -0.698580920696258544921875), float2(-0.24071229994297027587890625, 0.3153156936168670654296875), float2(0.72694051265716552734375, -0.14306400716304779052734375), float2(-0.64446747303009033203125, 0.64446747303009033203125) });

struct main0_out
{
    float4 m_5150 [[color(0)]];
    float m_5296 [[color(1)]];
};

struct main0_in
{
    float3 m_5118_m0 [[user(locn0)]];
    float3 m_5118_m1 [[user(locn1)]];
    float3 m_5118_m2 [[user(locn2)]];
    float3 m_5118_m3 [[user(locn3)]];
    float3 m_5118_m4 [[user(locn4)]];
    float3 m_5118_m5 [[user(locn5)]];
    float2 m_5118_m6 [[user(locn6)]];
    float3 m_5118_m7 [[user(locn7)]];
    float4 m_5118_m8 [[user(locn8)]];
    float3 m_5118_m9 [[user(locn9)]];
    float3 m_5118_m10 [[user(locn10)]];
    float m_5118_m11 [[user(locn11)]];
};

fragment main0_out main0(main0_in in [[stage_in]], constant _381& _383 [[buffer(0)]], constant _4283& _4285 [[buffer(1)]], constant _1082& _1084 [[buffer(2)]], const device _4246& _4248 [[buffer(3)]], const device _4276& _4278 [[buffer(4)]], const device _1434& _1436 [[buffer(5)]], const device _1451& _1453 [[buffer(6)]], texture2d_array<float> _1060 [[texture(0)]], depth2d<float> _3432 [[texture(1)]], depth2d<float> _3443 [[texture(2)]], depth2d<float> _3454 [[texture(3)]], depth2d<float> _3465 [[texture(4)]], depth2d<float> _3476 [[texture(5)]], depth2d<float> _3483 [[texture(6)]], texture3d<float> _1510 [[texture(7)]], texture3d<float> _1525 [[texture(8)]], texturecube<float> _955 [[texture(9)]], texture2d<float> _1246 [[texture(10)]], texture2d<float> _1250 [[texture(11)]], texture2d<float> _5115 [[texture(12)]], texture2d_array<float> _5352 [[texture(13)]], depth2d_array<float> _2992 [[texture(14)]], texture2d<float> _2876 [[texture(15)]], sampler _1060Smplr [[sampler(0)]], sampler _3432Smplr [[sampler(1)]], sampler _3443Smplr [[sampler(2)]], sampler _3454Smplr [[sampler(3)]], sampler _3465Smplr [[sampler(4)]], sampler _3476Smplr [[sampler(5)]], sampler _3483Smplr [[sampler(6)]], sampler _1510Smplr [[sampler(7)]], sampler _1525Smplr [[sampler(8)]], sampler _955Smplr [[sampler(9)]], sampler _1246Smplr [[sampler(10)]], sampler _1250Smplr [[sampler(11)]], sampler _5115Smplr [[sampler(12)]], sampler _5352Smplr [[sampler(13)]], sampler _2992Smplr [[sampler(14)]], sampler _2876Smplr [[sampler(15)]], float4 gl_FragCoord [[position]])
{
    main0_out out = {};
    _297 _5118 = {};
    _5118._m0 = in.m_5118_m0;
    _5118._m1 = in.m_5118_m1;
    _5118._m2 = in.m_5118_m2;
    _5118._m3 = in.m_5118_m3;
    _5118._m4 = in.m_5118_m4;
    _5118._m5 = in.m_5118_m5;
    _5118._m6 = in.m_5118_m6;
    _5118._m7 = in.m_5118_m7;
    _5118._m8 = in.m_5118_m8;
    _5118._m9 = in.m_5118_m9;
    _5118._m10 = in.m_5118_m10;
    _5118._m11 = in.m_5118_m11;
    do
    {
        out.m_5296 = gl_FragCoord.z;
        if (_383._m25 != 0)
        {
            out.m_5150 = float4(1.0);
            break;
        }
        bool _5310 = _1084._m14 == 0;
        bool _5318;
        if (_5310)
        {
            _5318 = (_1084._m7 & 24576) != 0;
        }
        else
        {
            _5318 = _5310;
        }
        bool _5325;
        if (_5318)
        {
            _5325 = (_1084._m7 & 112) == 0;
        }
        else
        {
            _5325 = _5318;
        }
        bool _5331;
        if (_5325)
        {
            _5331 = _4285._m2 >= 0;
        }
        else
        {
            _5331 = _5325;
        }
        if (_5331)
        {
            float2 _5342 = gl_FragCoord.xy / float2(_383._m0.zw);
            float2 _38968;
            if (_4285._m3 != 0)
            {
                float2 _32893 = _5342;
                _32893.x = 1.0 - _5342.x;
                _38968 = _32893;
            }
            else
            {
                _38968 = _5342;
            }
            float3 _5360 = float3(_38968, float(_4285._m2));
            out.m_5150 = float4(_5352.sample(_5352Smplr, _5360.xy, uint(rint(_5360.z))).xyz, 1.0);
            break;
        }
        float _5957;
        float3 _5371 = fast::normalize(-_5118._m2);
        float _5375 = length(_5118._m2);
        float2 _5380;
        _5380.x = _1060.calculate_clamped_lod(_1060Smplr, _5118._m6);
        _5380.y = _1060.calculate_unclamped_lod(_1060Smplr, _5118._m6);
        float2 _36716;
        do
        {
            _5957 = _1084._m12;
            if (_5957 == 0.0)
            {
                _36716 = _5118._m6;
                break;
            }
            float _6156 = 1.0 - fast::clamp((_5375 - _383._m17) * 0.001953125, 0.0, 1.0);
            if (_6156 <= 0.0)
            {
                _36716 = _5118._m6;
                break;
            }
            float3 _5989 = fast::normalize(_5371 * float3x3(_5118._m4, _5118._m5, _5118._m3));
            float2 _6002 = ((_5989.xy / float2(fast::max(_5989.z, 0.100000001490116119384765625))) * _5957) * _5957;
            float _6008 = length(_6002) / exp2(_5380.y);
            float _6012 = fast::clamp((_6008 - 0.5) * 0.666666686534881591796875, 0.0, 1.0) * _6156;
            if (_6012 <= 0.0)
            {
                _36716 = _5118._m6;
                break;
            }
            float _6032 = fast::clamp(ceil(((_6008 * _6012) * 2.0) * _383._m20), 1.0, 64.0 * _383._m20);
            float2 _6042 = (_6002 * _6012) * (float2(1.0) / float2(int3(_1060.get_width(), _1060.get_height(), _1060.get_array_size()).xy));
            float2 _6045 = _6042 / float2(_6032);
            float _6047 = 1.0 / _6032;
            float2 _6057 = _5118._m6 + (_6042 * (1.0 - _1084._m13));
            float3 _6181 = float3(_6057, 1.0);
            float _6174 = 1.0 - _1060.sample(_1060Smplr, _6181.xy, uint(rint(_6181.z)), level(_5380.y)).w;
            float _36702;
            float _36703;
            float _36706;
            float _36708;
            float2 _36712;
            float2 _36714;
            float2 _36714_copy;
            _36714 = _6057;
            _36712 = _6057;
            _36708 = 0.0;
            _36706 = _6174;
            _36703 = _6174;
            _36702 = 0.0;
            for (int _36701 = 0; (_36701 < int(_6032)) && (_36702 < _36703); )
            {
                float2 _6081 = _36714 - _6045;
                float3 _6199 = float3(_6081, 1.0);
                _36714_copy = _36714;
                _36714 = _6081;
                _36712 = _36714_copy;
                _36708 = _36702;
                _36706 = _36703;
                _36703 = 1.0 - _1060.sample(_1060Smplr, _6199.xy, uint(rint(_6199.z)), level(_5380.y)).w;
                _36702 += _6047;
                _36701++;
                continue;
            }
            float _36705;
            float _36707;
            float _36709;
            float _36710;
            float2 _36711;
            float2 _36713;
            _36713 = _36714;
            _36711 = _36712;
            _36710 = _36702;
            _36709 = _36703;
            _36707 = _36708;
            _36705 = _36706;
            for (int _36704 = 0; _36704 < _383._m22; )
            {
                float2 _6102 = _36711 + _36713;
                float2 _6103 = _6102 * 0.5;
                float _6106 = _36707 + _36710;
                float _6107 = _6106 * 0.5;
                float3 _6217 = float3(_6103, 1.0);
                float _6210 = 1.0 - _1060.sample(_1060Smplr, _6217.xy, uint(rint(_6217.z)), level(_5380.y)).w;
                bool _6114 = _6107 < _6210;
                bool2 _39791 = bool2(_6114);
                _36713 = select(_6103, _36713, _39791);
                _36711 = select(_36711, _6103, _39791);
                _36710 = _6114 ? _36710 : _6107;
                _36709 = _6114 ? _36709 : _6210;
                _36707 = _6114 ? _6107 : _36707;
                _36705 = _6114 ? _6210 : _36705;
                _36704++;
                continue;
            }
            float _6130 = _36705 - _36707;
            _36716 = mix(_36711, _36713, float2(fast::clamp(_6130 / fast::max(_6130 - (_36709 - _36710), 9.9999997473787516355514526367188e-06), 0.0, 1.0)));
            break;
        } while(false);
        if (_5310)
        {
            float3 _6227 = float3(_36716, 0.0);
            float4 _6228 = _1060.sample(_1060Smplr, _6227.xy, uint(rint(_6227.z)));
            float4 _38021;
            if (_383._m26 == 2)
            {
                float3 _38019;
                do
                {
                    int3 _6288 = clamp(int3(floor(((_5118._m0 - _383._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_383._m5._m3.xyz) - int3(1));
                    int _6315 = (((((_6288.z * int(_383._m5._m3.y)) + _6288.y) * int(_383._m5._m3.x)) + _6288.x) * 2) + 1;
                    if (_1436._m0[_6315] < 3)
                    {
                        _38019 = float3(0.0, 0.20000000298023223876953125, 1.0);
                        break;
                    }
                    else
                    {
                        if (_1436._m0[_6315] < 6)
                        {
                            _38019 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                            break;
                        }
                        else
                        {
                            if (_1436._m0[_6315] < 9)
                            {
                                _38019 = float3(1.0, 0.60000002384185791015625, 0.0);
                                break;
                            }
                        }
                    }
                    _38019 = float3(1.0, 0.100000001490116119384765625, 0.0);
                    break;
                } while(false);
                float3 _6237 = _38019 * (0.5 + dot(_6228.xyz, float3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625)));
                float4 _32899 = _6228;
                _32899.x = _6237.x;
                _32899.y = _6237.y;
                _32899.z = _6237.z;
                _38021 = _32899;
            }
            else
            {
                _38021 = _6228;
            }
            out.m_5150 = _38021;
            out.m_5150 *= _5118._m8;
            float _6334 = _5375 - _383._m17;
            float _6336 = fast::clamp(_6334 * 0.0078125, 0.0, 1.0);
            float3 _38135;
            float3 _38136;
            float3 _38141;
            float4 _38156;
            float3 _38160;
            if (_6336 < 1.0)
            {
                float4 _38062;
                float3 _38063;
                if ((_1084._m14 & 131072) == 131072)
                {
                    _38063 = fast::normalize(_5118._m3);
                    _38062 = float4(_38021.xyz, powr(1.0 + _1084._m11, 4.0));
                }
                else
                {
                    float3 _6468 = float3(_36716, 1.0);
                    float4 _6469 = _1060.sample(_1060Smplr, _6468.xy, uint(rint(_6468.z)));
                    float3 _6479 = float3(_1084._m9, _1084._m9, 1.0);
                    float3 _6504 = float3(_36716, 2.0);
                    float4 _6505 = _1060.sample(_1060Smplr, _6504.xy, uint(rint(_6504.z)));
                    float3 _6510 = _6505.xyz * _1084._m10;
                    float4 _32905;
                    _32905.x = _6510.x;
                    _32905.y = _6510.y;
                    _32905.z = _6510.z;
                    float2 _6537;
                    _6537.x = _1060.calculate_clamped_lod(_1060Smplr, _36716);
                    _6537.y = _1060.calculate_unclamped_lod(_1060Smplr, _36716);
                    float _6559 = powr(1.0 + (_1084._m11 * _6505.w), 4.0);
                    float4 _38061;
                    if ((_1084._m7 & 65536) != int(0u))
                    {
                        float3 _6577 = _32905.xyz * powr((_6559 + 8.0) / (powr(1.0 + _1084._m11, 4.0) + 8.0), 0.4545454680919647216796875);
                        float4 _32912;
                        _32912.x = _6577.x;
                        _32912.y = _6577.y;
                        _32912.z = _6577.z;
                        _38061 = _32912;
                    }
                    else
                    {
                        _38061 = _32905;
                    }
                    float4 _32918 = _38061;
                    _32918.w = _6559 * fast::min(1.0 / (1.0 + (_6559 * ((1.0 / fast::clamp(length(((_1060.sample(_1060Smplr, _6468.xy, uint(rint(_6468.z)), level(0.0)).xyz * 2.0) - float3(1.0)) * _6479), 0.0, 1.0)) - 1.0))), 1.0 / (1.0 + (_6559 * ((1.0 / fast::clamp(length(((_1060.sample(_1060Smplr, _6468.xy, uint(rint(_6468.z)), level(fast::max(1.0, _6537.x))).xyz * 2.0) - float3(1.0)) * _6479), 0.0, 1.0)) - 1.0))));
                    _38063 = fast::normalize(float3x3(_5118._m4, _5118._m5, _5118._m3) * (((_6469.xyz * 2.0) - float3(1.0)) * _6479));
                    _38062 = _32918;
                }
                float3 _6636 = powr(fast::max(_38062.xyz, float3(0.0)), float3(2.2000000476837158203125));
                float4 _32920 = _38062;
                _32920.x = _6636.x;
                _32920.y = _6636.y;
                _32920.z = _6636.z;
                float _6644 = fract(sin(dot(_5118._m0, float3(12.98980045318603515625, 78.233001708984375, 45.16400146484375))) * 43758.546875) * 6.28318500518798828125;
                float _6348 = sin(_6644);
                float _6350 = cos(_6644);
                float3 _6759 = fast::normalize(_5118._m1);
                float _6780 = 0.5 * _6759.z;
                float4 _6818 = _1525.sample(_1525Smplr, _5118._m7);
                float4 _6825 = _1525.sample(_1525Smplr, _5118._m7);
                float _6790 = fast::max(0.25, _6818.y) * (1.0 - (_6825.x * _383._m16));
                float3 _38066;
                _38066 = float3(0.0);
                for (int _38065 = 0; _38065 < _383._m27; )
                {
                    float3 _6878 = (_383._m29[_38065]._m1.xyz * _383._m29[_38065]._m1.w) * _383._m13;
                    _38066 += (powr(fast::max(mix(float3(dot(_6878, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _6878, float3(_383._m14)), float3(0.0)), float3(2.2000000476837158203125)) * fast::max(_383._m29[_38065]._m0.z, 0.0));
                    _38065++;
                    continue;
                }
                float3 _6813 = (powr(fast::max((powr(float3(2.0) + _955.sample(_955Smplr, _6759, level(6.0)).xyz, float3(2.0)) * float3(_383._m12)) * _6790, float3(0.0)), float3(2.2000000476837158203125)) * mix(0.5, 1.0, 0.5 + _6780)) + (((_38066 * float3(0.1500000059604644775390625, 0.1599999964237213134765625, 0.0900000035762786865234375)) * powr(fast::max(float3(_6790), float3(0.0)), float3(2.2000000476837158203125))) * (0.5 - _6780));
                float3 _38078;
                float3 _38081;
                if (_383._m23 == 0)
                {
                    int3 _6919 = clamp(int3(floor(((_5118._m0 - _383._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_383._m5._m3.xyz) - int3(1));
                    int _6940 = ((((_6919.z * int(_383._m5._m3.y)) + _6919.y) * int(_383._m5._m3.x)) + _6919.x) * 2;
                    int _6946 = _6940 + 1;
                    float3 _38079;
                    float3 _38082;
                    _38082 = float3(0.0);
                    _38079 = float3(0.0);
                    float3 _38936;
                    float3 _38937;
                    for (int _38067 = 0; _38067 < _1436._m0[_6946]; _38082 = _38937, _38079 = _38936, _38067++)
                    {
                        int _6689 = _1436._m0[_6940] + _38067;
                        do
                        {
                            float3 _6986 = _4248._m1[_1453._m0[_6689]]._m0.xyz - _5118._m0;
                            float _6995 = fast::clamp(1.0 - (length(_6986) / _4248._m1[_1453._m0[_6689]]._m0.w), 0.0, 1.0);
                            if (_6995 <= 0.0)
                            {
                                _38937 = _38082;
                                _38936 = _38079;
                                break;
                            }
                            float3 _7009 = fast::normalize(_383._m2 * float4(_6986, 0.0)).xyz;
                            bool _7020 = _1084._m14 != 0;
                            float _7024 = dot(_7009, _38063);
                            float _38752;
                            if ((((_1084._m7 & 112) != int(0u)) || ((_1084._m7 & 8) != int(0u))) || _7020)
                            {
                                _38752 = abs(_7024);
                            }
                            else
                            {
                                _38752 = fast::max(0.0, _7024);
                            }
                            if ((_6995 * _38752) <= 0.0)
                            {
                                _38937 = _38082;
                                _38936 = _38079;
                                break;
                            }
                            float3 _7116 = (_4248._m1[_1453._m0[_6689]]._m1.xyz * _4248._m1[_1453._m0[_6689]]._m1.w) * _383._m13;
                            float3 _7129 = powr(fast::max(mix(float3(dot(_7116, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _7116, float3(_383._m14)) * _6995, float3(0.0)), float3(2.2000000476837158203125));
                            float _38810;
                            do
                            {
                                if (_4248._m1[_1453._m0[_6689]]._m2.x < 0.0)
                                {
                                    _38810 = 1.0;
                                    break;
                                }
                                float2 _7192 = float2(int2(_3432.get_width(), _3432.get_height()));
                                float2 _7199 = _4248._m1[_1453._m0[_6689]]._m2 / _7192;
                                float3 _7209 = _5118._m0 - _4248._m1[_1453._m0[_6689]]._m0.xyz;
                                float _7221 = ((_4248._m1[_1453._m0[_6689]]._m0.w * 3.0) * (length(_7209) / _4248._m1[_1453._m0[_6689]]._m0.w)) * 0.004999999888241291046142578125;
                                float3 _7243 = (_5118._m0 + ((_5118._m1 * _7221) * (1.0 - fast::max(dot(_5118._m1, fast::normalize(-_7209)), 0.0)))) - _4248._m1[_1453._m0[_6689]]._m0.xyz;
                                float _7249 = length(_7243) / _4248._m1[_1453._m0[_6689]]._m0.w;
                                float3 _7380 = abs(_7243);
                                float _7382 = _7380.x;
                                float _7384 = _7380.y;
                                bool _7385 = _7382 >= _7384;
                                bool _7393;
                                if (_7385)
                                {
                                    _7393 = _7382 >= _7380.z;
                                }
                                else
                                {
                                    _7393 = _7385;
                                }
                                int _38755;
                                if (_7393)
                                {
                                    _38755 = (_7243.x > 0.0) ? 0 : 1;
                                }
                                else
                                {
                                    bool _7419 = _7384 >= _7382;
                                    bool _7427;
                                    if (_7419)
                                    {
                                        _7427 = _7384 >= _7380.z;
                                    }
                                    else
                                    {
                                        _7427 = _7419;
                                    }
                                    int _38757;
                                    if (_7427)
                                    {
                                        _38757 = (_7243.y > 0.0) ? 2 : 3;
                                    }
                                    else
                                    {
                                        _38757 = (_7243.z > 0.0) ? 4 : 5;
                                    }
                                    _38755 = _38757;
                                }
                                float3 _38760;
                                float3 _38765;
                                if (_38755 == 0)
                                {
                                    _38765 = float3(0.0, -1.0, 0.0);
                                    _38760 = float3(0.0, 0.0, -1.0);
                                }
                                else
                                {
                                    float3 _38761;
                                    float3 _38766;
                                    if (_38755 == 1)
                                    {
                                        _38766 = float3(0.0, -1.0, 0.0);
                                        _38761 = float3(0.0, 0.0, 1.0);
                                    }
                                    else
                                    {
                                        float3 _38762;
                                        float3 _38767;
                                        if (_38755 == 2)
                                        {
                                            _38767 = float3(0.0, 0.0, 1.0);
                                            _38762 = float3(1.0, 0.0, 0.0);
                                        }
                                        else
                                        {
                                            bool _7491 = _38755 == 3;
                                            float3 _38763;
                                            if (_7491)
                                            {
                                                _38763 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                _38763 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_38755 == 4));
                                            }
                                            _38767 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_7491));
                                            _38762 = _38763;
                                        }
                                        _38766 = _38767;
                                        _38761 = _38762;
                                    }
                                    _38765 = _38766;
                                    _38760 = _38761;
                                }
                                float2 _7261 = float2(0.5) / _7192;
                                float2 _7264 = _7199 + _7261;
                                float2 _7270 = (_7199 + float2(0.03125)) - _7261;
                                float _7277 = _6995 * fast::clamp(1.0 - (_5375 * 0.00048828125), 0.0, 1.0);
                                int _38770;
                                if (_7277 > 0.300000011920928955078125)
                                {
                                    _38770 = 1;
                                }
                                else
                                {
                                    _38770 = (_7277 > 0.100000001490116119384765625) ? 2 : 4;
                                }
                                int _7290 = max(1, (_383._m18 / _38770));
                                float _38772;
                                _38772 = 0.0;
                                float _7364;
                                for (int _38771 = 0; _38771 < _7290; _38772 = _7364, _38771++)
                                {
                                    float3 _7336 = _7243 + (((_38760 * ((_6350 * _3697[_38771].x) - (_6348 * _3697[_38771].y))) - (_38765 * ((_6348 * _3697[_38771].x) + (_6350 * _3697[_38771].y)))) * _7221);
                                    float3 _7508 = abs(_7336);
                                    float _7510 = _7508.x;
                                    float _7512 = _7508.y;
                                    bool _7513 = _7510 >= _7512;
                                    bool _7521;
                                    if (_7513)
                                    {
                                        _7521 = _7510 >= _7508.z;
                                    }
                                    else
                                    {
                                        _7521 = _7513;
                                    }
                                    float _38773;
                                    float _38778;
                                    float _38783;
                                    int _38788;
                                    if (_7521)
                                    {
                                        bool _7527 = _7336.x > 0.0;
                                        float _38774;
                                        if (_7527)
                                        {
                                            _38774 = -_7336.z;
                                        }
                                        else
                                        {
                                            _38774 = _7336.z;
                                        }
                                        _38788 = _7527 ? 0 : 1;
                                        _38783 = _7510;
                                        _38778 = -_7336.y;
                                        _38773 = _38774;
                                    }
                                    else
                                    {
                                        bool _7547 = _7512 >= _7510;
                                        bool _7555;
                                        if (_7547)
                                        {
                                            _7555 = _7512 >= _7508.z;
                                        }
                                        else
                                        {
                                            _7555 = _7547;
                                        }
                                        float _38775;
                                        float _38780;
                                        float _38785;
                                        int _38790;
                                        if (_7555)
                                        {
                                            bool _7561 = _7336.y > 0.0;
                                            float _38781;
                                            if (_7561)
                                            {
                                                _38781 = _7336.z;
                                            }
                                            else
                                            {
                                                _38781 = -_7336.z;
                                            }
                                            _38790 = _7561 ? 2 : 3;
                                            _38785 = _7512;
                                            _38780 = _38781;
                                            _38775 = _7336.x;
                                        }
                                        else
                                        {
                                            bool _7579 = _7336.z > 0.0;
                                            float _38777;
                                            if (_7579)
                                            {
                                                _38777 = _7336.x;
                                            }
                                            else
                                            {
                                                _38777 = -_7336.x;
                                            }
                                            _38790 = _7579 ? 4 : 5;
                                            _38785 = _7508.z;
                                            _38780 = -_7336.y;
                                            _38775 = _38777;
                                        }
                                        _38788 = _38790;
                                        _38783 = _38785;
                                        _38778 = _38780;
                                        _38773 = _38775;
                                    }
                                    float2 _7604 = (float2(_38773, _38778) / float2(2.0 * _38783)) + float2(0.5);
                                    _7604.y = 1.0 - _7604.y;
                                    float3 _7360 = float3(fast::clamp(_7199 + (_7604 * float2(0.03125)), _7264, _7270), _7249);
                                    float _38793;
                                    do
                                    {
                                        if (_38788 == 0)
                                        {
                                            _38793 = _3432.sample_compare(_3432Smplr, _7360.xy, _7249);
                                            break;
                                        }
                                        else
                                        {
                                            if (_38788 == 1)
                                            {
                                                _38793 = _3443.sample_compare(_3443Smplr, _7360.xy, _7249);
                                                break;
                                            }
                                            else
                                            {
                                                if (_38788 == 2)
                                                {
                                                    _38793 = _3454.sample_compare(_3454Smplr, _7360.xy, _7249);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_38788 == 3)
                                                    {
                                                        _38793 = _3465.sample_compare(_3465Smplr, _7360.xy, _7249);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_38788 == 4)
                                                        {
                                                            _38793 = _3476.sample_compare(_3476Smplr, _7360.xy, _7249);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            _38793 = _3483.sample_compare(_3483Smplr, _7360.xy, _7249);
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
                                    _7364 = _38772 + _38793;
                                }
                                _38810 = _38772 / float(_7290);
                                break;
                            } while(false);
                            if (_38810 <= 0.0)
                            {
                                _38937 = _38082;
                                _38936 = _38079;
                                break;
                            }
                            bool _7057 = !_7020;
                            bool _7063;
                            if (_7057)
                            {
                                _7063 = _383._m19 != 0;
                            }
                            else
                            {
                                _7063 = _7057;
                            }
                            float _38923;
                            if (_7063)
                            {
                                float _38890;
                                do
                                {
                                    float3 _7698 = fast::normalize(float3(dot(_7009, _5118._m4), dot(_7009, _5118._m5), dot(_7009, _5118._m3)));
                                    float2 _7711 = ((_7698.xy / float2(fast::max(_7698.z, 0.100000001490116119384765625))) * _5957) * _5957;
                                    float _7717 = length(_7711) / exp2(_5380.y);
                                    float _7819 = fast::clamp((_7717 - 0.5) * 0.666666686534881591796875, 0.0, 1.0);
                                    if (_7819 <= 0.0)
                                    {
                                        _38890 = 1.0;
                                        break;
                                    }
                                    float3 _7826 = float3(_36716, 1.0);
                                    float4 _7828 = _1060.sample(_1060Smplr, _7826.xy, uint(rint(_7826.z)), level(_5380.y));
                                    float _7829 = _7828.w;
                                    float _7730 = 1.0 - _7829;
                                    float _7733 = _7819 * _7730;
                                    float _7750 = fast::clamp(ceil(((_7717 * _7733) * 2.0) * _383._m21), 1.0, 16.0 * _383._m21);
                                    float3 _7767 = float3((_7711 * _7733) * (float2(1.0) / float2(int3(_1060.get_width(), _1060.get_height(), _1060.get_array_size()).xy)), _7730) / float3(_7750);
                                    float _38885;
                                    float3 _38888;
                                    _38888 = float3(_36716, _7829);
                                    _38885 = 0.0;
                                    int _38884 = 0;
                                    for (;;)
                                    {
                                        bool _7779 = _38884 < int(_7750);
                                        bool _7785;
                                        if (_7779)
                                        {
                                            _7785 = (_38885 * 32.0) < 1.0;
                                        }
                                        else
                                        {
                                            _7785 = _7779;
                                        }
                                        if (_7785)
                                        {
                                            float3 _7789 = _38888 + _7767;
                                            float3 _7836 = float3(_7789.xy, 1.0);
                                            _38888 = _7789;
                                            _38885 = fast::max(_38885, _1060.sample(_1060Smplr, _7836.xy, uint(rint(_7836.z)), level(_5380.y)).w - _7789.z);
                                            _38884++;
                                            continue;
                                        }
                                        else
                                        {
                                            break;
                                        }
                                    }
                                    _38890 = fast::clamp(1.0 - (_38885 * 32.0), 0.0, 1.0);
                                    break;
                                } while(false);
                                float _7070 = _38810 * _38890;
                                if (_7070 <= 0.0)
                                {
                                    _38937 = _38082;
                                    _38936 = _38079;
                                    break;
                                }
                                _38923 = _7070;
                            }
                            else
                            {
                                _38923 = _38810;
                            }
                            _38937 = _38082 + ((_7129 * _38752) * _38923);
                            _38936 = _38079 + (((_7129 * _38923) * _32920.xyz) * powr(fast::max(0.0, dot(fast::normalize(_7009 + _5371), _38063)), _38062.w));
                            break;
                        } while(false);
                    }
                    _38081 = _38082;
                    _38078 = _38079;
                }
                else
                {
                    _38081 = float3(0.0);
                    _38078 = float3(0.0);
                }
                float3 _38077;
                float3 _38080;
                _38080 = _38081;
                _38077 = _38078;
                spvUnsafeArray<uint4, 4> _6657;
                float3 _39157;
                float3 _39158;
                for (int _38068 = 0; _38068 < _4278._m0; _38080 = _39158, _38077 = _39157, _38068++)
                {
                    _6657[0] = _4285._m1[0u];
                    _6657[1] = _4285._m1[1u];
                    _6657[2] = _4285._m1[2u];
                    _6657[3] = _4285._m1[3u];
                    if ((_6657[_38068 >> 7][(_38068 >> 5) & 3] & (1u << uint(_38068 & 31))) != 0u)
                    {
                        float3 _38719;
                        float3 _38720;
                        do
                        {
                            float3 _7912 = _4278._m1[_38068]._m0.xyz - _5118._m0;
                            float _7921 = fast::clamp(1.0 - (length(_7912) / _4278._m1[_38068]._m0.w), 0.0, 1.0);
                            if (_7921 <= 0.0)
                            {
                                _38720 = _38080;
                                _38719 = _38077;
                                break;
                            }
                            float3 _7935 = fast::normalize(_383._m2 * float4(_7912, 0.0)).xyz;
                            bool _7946 = _1084._m14 != 0;
                            float _7950 = dot(_7935, _38063);
                            float _38535;
                            if ((((_1084._m7 & 112) != int(0u)) || ((_1084._m7 & 8) != int(0u))) || _7946)
                            {
                                _38535 = abs(_7950);
                            }
                            else
                            {
                                _38535 = fast::max(0.0, _7950);
                            }
                            if ((_7921 * _38535) <= 0.0)
                            {
                                _38720 = _38080;
                                _38719 = _38077;
                                break;
                            }
                            float3 _8042 = (_4278._m1[_38068]._m1.xyz * _4278._m1[_38068]._m1.w) * _383._m13;
                            float3 _8055 = powr(fast::max(mix(float3(dot(_8042, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _8042, float3(_383._m14)) * _7921, float3(0.0)), float3(2.2000000476837158203125));
                            float _38593;
                            do
                            {
                                if (_4278._m1[_38068]._m2.x < 0.0)
                                {
                                    _38593 = 1.0;
                                    break;
                                }
                                float2 _8118 = float2(int2(_3432.get_width(), _3432.get_height()));
                                float2 _8125 = _4278._m1[_38068]._m2 / _8118;
                                float3 _8135 = _5118._m0 - _4278._m1[_38068]._m0.xyz;
                                float _8147 = ((_4278._m1[_38068]._m0.w * 3.0) * (length(_8135) / _4278._m1[_38068]._m0.w)) * 0.004999999888241291046142578125;
                                float3 _8169 = (_5118._m0 + ((_5118._m1 * _8147) * (1.0 - fast::max(dot(_5118._m1, fast::normalize(-_8135)), 0.0)))) - _4278._m1[_38068]._m0.xyz;
                                float _8175 = length(_8169) / _4278._m1[_38068]._m0.w;
                                float3 _8306 = abs(_8169);
                                float _8308 = _8306.x;
                                float _8310 = _8306.y;
                                bool _8311 = _8308 >= _8310;
                                bool _8319;
                                if (_8311)
                                {
                                    _8319 = _8308 >= _8306.z;
                                }
                                else
                                {
                                    _8319 = _8311;
                                }
                                int _38538;
                                if (_8319)
                                {
                                    _38538 = (_8169.x > 0.0) ? 0 : 1;
                                }
                                else
                                {
                                    bool _8345 = _8310 >= _8308;
                                    bool _8353;
                                    if (_8345)
                                    {
                                        _8353 = _8310 >= _8306.z;
                                    }
                                    else
                                    {
                                        _8353 = _8345;
                                    }
                                    int _38540;
                                    if (_8353)
                                    {
                                        _38540 = (_8169.y > 0.0) ? 2 : 3;
                                    }
                                    else
                                    {
                                        _38540 = (_8169.z > 0.0) ? 4 : 5;
                                    }
                                    _38538 = _38540;
                                }
                                float3 _38543;
                                float3 _38548;
                                if (_38538 == 0)
                                {
                                    _38548 = float3(0.0, -1.0, 0.0);
                                    _38543 = float3(0.0, 0.0, -1.0);
                                }
                                else
                                {
                                    float3 _38544;
                                    float3 _38549;
                                    if (_38538 == 1)
                                    {
                                        _38549 = float3(0.0, -1.0, 0.0);
                                        _38544 = float3(0.0, 0.0, 1.0);
                                    }
                                    else
                                    {
                                        float3 _38545;
                                        float3 _38550;
                                        if (_38538 == 2)
                                        {
                                            _38550 = float3(0.0, 0.0, 1.0);
                                            _38545 = float3(1.0, 0.0, 0.0);
                                        }
                                        else
                                        {
                                            bool _8417 = _38538 == 3;
                                            float3 _38546;
                                            if (_8417)
                                            {
                                                _38546 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                _38546 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_38538 == 4));
                                            }
                                            _38550 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_8417));
                                            _38545 = _38546;
                                        }
                                        _38549 = _38550;
                                        _38544 = _38545;
                                    }
                                    _38548 = _38549;
                                    _38543 = _38544;
                                }
                                float2 _8187 = float2(0.5) / _8118;
                                float2 _8190 = _8125 + _8187;
                                float2 _8196 = (_8125 + float2(0.03125)) - _8187;
                                float _8203 = _7921 * fast::clamp(1.0 - (_5375 * 0.00048828125), 0.0, 1.0);
                                int _38553;
                                if (_8203 > 0.300000011920928955078125)
                                {
                                    _38553 = 1;
                                }
                                else
                                {
                                    _38553 = (_8203 > 0.100000001490116119384765625) ? 2 : 4;
                                }
                                int _8216 = max(1, (_383._m18 / _38553));
                                float _38555;
                                _38555 = 0.0;
                                float _8290;
                                for (int _38554 = 0; _38554 < _8216; _38555 = _8290, _38554++)
                                {
                                    float3 _8262 = _8169 + (((_38543 * ((_6350 * _3697[_38554].x) - (_6348 * _3697[_38554].y))) - (_38548 * ((_6348 * _3697[_38554].x) + (_6350 * _3697[_38554].y)))) * _8147);
                                    float3 _8434 = abs(_8262);
                                    float _8436 = _8434.x;
                                    float _8438 = _8434.y;
                                    bool _8439 = _8436 >= _8438;
                                    bool _8447;
                                    if (_8439)
                                    {
                                        _8447 = _8436 >= _8434.z;
                                    }
                                    else
                                    {
                                        _8447 = _8439;
                                    }
                                    float _38556;
                                    float _38561;
                                    float _38566;
                                    int _38571;
                                    if (_8447)
                                    {
                                        bool _8453 = _8262.x > 0.0;
                                        float _38557;
                                        if (_8453)
                                        {
                                            _38557 = -_8262.z;
                                        }
                                        else
                                        {
                                            _38557 = _8262.z;
                                        }
                                        _38571 = _8453 ? 0 : 1;
                                        _38566 = _8436;
                                        _38561 = -_8262.y;
                                        _38556 = _38557;
                                    }
                                    else
                                    {
                                        bool _8473 = _8438 >= _8436;
                                        bool _8481;
                                        if (_8473)
                                        {
                                            _8481 = _8438 >= _8434.z;
                                        }
                                        else
                                        {
                                            _8481 = _8473;
                                        }
                                        float _38558;
                                        float _38563;
                                        float _38568;
                                        int _38573;
                                        if (_8481)
                                        {
                                            bool _8487 = _8262.y > 0.0;
                                            float _38564;
                                            if (_8487)
                                            {
                                                _38564 = _8262.z;
                                            }
                                            else
                                            {
                                                _38564 = -_8262.z;
                                            }
                                            _38573 = _8487 ? 2 : 3;
                                            _38568 = _8438;
                                            _38563 = _38564;
                                            _38558 = _8262.x;
                                        }
                                        else
                                        {
                                            bool _8505 = _8262.z > 0.0;
                                            float _38560;
                                            if (_8505)
                                            {
                                                _38560 = _8262.x;
                                            }
                                            else
                                            {
                                                _38560 = -_8262.x;
                                            }
                                            _38573 = _8505 ? 4 : 5;
                                            _38568 = _8434.z;
                                            _38563 = -_8262.y;
                                            _38558 = _38560;
                                        }
                                        _38571 = _38573;
                                        _38566 = _38568;
                                        _38561 = _38563;
                                        _38556 = _38558;
                                    }
                                    float2 _8530 = (float2(_38556, _38561) / float2(2.0 * _38566)) + float2(0.5);
                                    _8530.y = 1.0 - _8530.y;
                                    float3 _8286 = float3(fast::clamp(_8125 + (_8530 * float2(0.03125)), _8190, _8196), _8175);
                                    float _38576;
                                    do
                                    {
                                        if (_38571 == 0)
                                        {
                                            _38576 = _3432.sample_compare(_3432Smplr, _8286.xy, _8175);
                                            break;
                                        }
                                        else
                                        {
                                            if (_38571 == 1)
                                            {
                                                _38576 = _3443.sample_compare(_3443Smplr, _8286.xy, _8175);
                                                break;
                                            }
                                            else
                                            {
                                                if (_38571 == 2)
                                                {
                                                    _38576 = _3454.sample_compare(_3454Smplr, _8286.xy, _8175);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_38571 == 3)
                                                    {
                                                        _38576 = _3465.sample_compare(_3465Smplr, _8286.xy, _8175);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_38571 == 4)
                                                        {
                                                            _38576 = _3476.sample_compare(_3476Smplr, _8286.xy, _8175);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            _38576 = _3483.sample_compare(_3483Smplr, _8286.xy, _8175);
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
                                    _8290 = _38555 + _38576;
                                }
                                _38593 = _38555 / float(_8216);
                                break;
                            } while(false);
                            if (_38593 <= 0.0)
                            {
                                _38720 = _38080;
                                _38719 = _38077;
                                break;
                            }
                            bool _7983 = !_7946;
                            bool _7989;
                            if (_7983)
                            {
                                _7989 = _383._m19 != 0;
                            }
                            else
                            {
                                _7989 = _7983;
                            }
                            float _38706;
                            if (_7989)
                            {
                                float _38673;
                                do
                                {
                                    float3 _8624 = fast::normalize(float3(dot(_7935, _5118._m4), dot(_7935, _5118._m5), dot(_7935, _5118._m3)));
                                    float2 _8637 = ((_8624.xy / float2(fast::max(_8624.z, 0.100000001490116119384765625))) * _5957) * _5957;
                                    float _8643 = length(_8637) / exp2(_5380.y);
                                    float _8745 = fast::clamp((_8643 - 0.5) * 0.666666686534881591796875, 0.0, 1.0);
                                    if (_8745 <= 0.0)
                                    {
                                        _38673 = 1.0;
                                        break;
                                    }
                                    float3 _8752 = float3(_36716, 1.0);
                                    float4 _8754 = _1060.sample(_1060Smplr, _8752.xy, uint(rint(_8752.z)), level(_5380.y));
                                    float _8755 = _8754.w;
                                    float _8656 = 1.0 - _8755;
                                    float _8659 = _8745 * _8656;
                                    float _8676 = fast::clamp(ceil(((_8643 * _8659) * 2.0) * _383._m21), 1.0, 16.0 * _383._m21);
                                    float3 _8693 = float3((_8637 * _8659) * (float2(1.0) / float2(int3(_1060.get_width(), _1060.get_height(), _1060.get_array_size()).xy)), _8656) / float3(_8676);
                                    float _38668;
                                    float3 _38671;
                                    _38671 = float3(_36716, _8755);
                                    _38668 = 0.0;
                                    int _38667 = 0;
                                    for (;;)
                                    {
                                        bool _8705 = _38667 < int(_8676);
                                        bool _8711;
                                        if (_8705)
                                        {
                                            _8711 = (_38668 * 32.0) < 1.0;
                                        }
                                        else
                                        {
                                            _8711 = _8705;
                                        }
                                        if (_8711)
                                        {
                                            float3 _8715 = _38671 + _8693;
                                            float3 _8762 = float3(_8715.xy, 1.0);
                                            _38671 = _8715;
                                            _38668 = fast::max(_38668, _1060.sample(_1060Smplr, _8762.xy, uint(rint(_8762.z)), level(_5380.y)).w - _8715.z);
                                            _38667++;
                                            continue;
                                        }
                                        else
                                        {
                                            break;
                                        }
                                    }
                                    _38673 = fast::clamp(1.0 - (_38668 * 32.0), 0.0, 1.0);
                                    break;
                                } while(false);
                                float _7996 = _38593 * _38673;
                                if (_7996 <= 0.0)
                                {
                                    _38720 = _38080;
                                    _38719 = _38077;
                                    break;
                                }
                                _38706 = _7996;
                            }
                            else
                            {
                                _38706 = _38593;
                            }
                            _38720 = _38080 + ((_8055 * _38535) * _38706);
                            _38719 = _38077 + (((_8055 * _38706) * _32920.xyz) * powr(fast::max(0.0, dot(fast::normalize(_7935 + _5371), _38063)), _38062.w));
                            break;
                        } while(false);
                        _39158 = _38720;
                        _39157 = _38719;
                    }
                    else
                    {
                        _39158 = _38080;
                        _39157 = _38077;
                    }
                }
                float3 _38131;
                do
                {
                    float4 _8885 = _1510.sample(_1510Smplr, _5118._m7);
                    float3 _8893 = ((_8885.xyz * 2.0) - float3(1.0)) * _383._m15;
                    float _8811 = length(_8893);
                    if (_8811 == 0.0)
                    {
                        _38131 = _38080;
                        break;
                    }
                    float _8837 = _8811 * ((dot(_5118._m3, fast::normalize(float3x3(_383._m2[0].xyz, _383._m2[1].xyz, _383._m2[2].xyz) * _8893)) < (-0.25)) ? 0.25 : 1.0);
                    if (_8837 == 0.0)
                    {
                        _38131 = _38080;
                        break;
                    }
                    float3 _8853 = (_5118._m0 * 0.0500000007450580596923828125) + float3(float(_383._m11) * 0.0005000000237487256526947021484375);
                    float3 _8908 = floor(_8853);
                    float3 _8911 = _8853 - _8908;
                    float3 _8919 = (_8911 * _8911) * (float3(3.0) - (_8911 * 2.0));
                    float3 _8993 = fract(_8908 * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _9002 = _8993 + float3(dot(_8993, _8993.yxz + float3(19.1900005340576171875)));
                    float _9004 = _9002.x;
                    float _9006 = _9002.y;
                    float _9009 = _9002.z;
                    float3 _9036 = fract((_8908 + float3(1.0, 0.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _9045 = _9036 + float3(dot(_9036, _9036.yxz + float3(19.1900005340576171875)));
                    float _9047 = _9045.x;
                    float _9049 = _9045.y;
                    float _9052 = _9045.z;
                    float _8933 = _8919.x;
                    float3 _9079 = fract((_8908 + float3(0.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _9088 = _9079 + float3(dot(_9079, _9079.yxz + float3(19.1900005340576171875)));
                    float _9090 = _9088.x;
                    float _9092 = _9088.y;
                    float _9095 = _9088.z;
                    float3 _9122 = fract((_8908 + float3(1.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _9131 = _9122 + float3(dot(_9122, _9122.yxz + float3(19.1900005340576171875)));
                    float _9133 = _9131.x;
                    float _9135 = _9131.y;
                    float _9138 = _9131.z;
                    float _8951 = _8919.z;
                    float3 _9165 = fract((_8908 + float3(0.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _9174 = _9165 + float3(dot(_9165, _9165.yxz + float3(19.1900005340576171875)));
                    float _9176 = _9174.x;
                    float _9178 = _9174.y;
                    float _9181 = _9174.z;
                    float3 _9208 = fract((_8908 + float3(1.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _9217 = _9208 + float3(dot(_9208, _9208.yxz + float3(19.1900005340576171875)));
                    float _9219 = _9217.x;
                    float _9221 = _9217.y;
                    float _9224 = _9217.z;
                    float3 _9251 = fract((_8908 + float3(0.0, 1.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _9260 = _9251 + float3(dot(_9251, _9251.yxz + float3(19.1900005340576171875)));
                    float _9262 = _9260.x;
                    float _9264 = _9260.y;
                    float _9267 = _9260.z;
                    float3 _9294 = fract((_8908 + float3(1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _9303 = _9294 + float3(dot(_9294, _9294.yxz + float3(19.1900005340576171875)));
                    float _9305 = _9303.x;
                    float _9307 = _9303.y;
                    float _9310 = _9303.z;
                    float _8988 = mix(mix(mix(dot(_8911, float3(-1.0) + (fract(float3((_9004 + _9006) * _9009, (_9004 + _9009) * _9006, (_9006 + _9009) * _9004)) * 2.0)), dot(_8911 - float3(1.0, 0.0, 0.0), float3(-1.0) + (fract(float3((_9047 + _9049) * _9052, (_9047 + _9052) * _9049, (_9049 + _9052) * _9047)) * 2.0)), _8933), mix(dot(_8911 - float3(0.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_9090 + _9092) * _9095, (_9090 + _9095) * _9092, (_9092 + _9095) * _9090)) * 2.0)), dot(_8911 - float3(1.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_9133 + _9135) * _9138, (_9133 + _9138) * _9135, (_9135 + _9138) * _9133)) * 2.0)), _8933), _8951), mix(mix(dot(_8911 - float3(0.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_9176 + _9178) * _9181, (_9176 + _9181) * _9178, (_9178 + _9181) * _9176)) * 2.0)), dot(_8911 - float3(1.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_9219 + _9221) * _9224, (_9219 + _9224) * _9221, (_9221 + _9224) * _9219)) * 2.0)), _8933), mix(dot(_8911 - float3(0.0, 1.0, 1.0), float3(-1.0) + (fract(float3((_9262 + _9264) * _9267, (_9262 + _9267) * _9264, (_9264 + _9267) * _9262)) * 2.0)), dot(_8911 - float3(1.0), float3(-1.0) + (fract(float3((_9305 + _9307) * _9310, (_9305 + _9310) * _9307, (_9307 + _9310) * _9305)) * 2.0)), _8933), _8951), _8919.y);
                    _38131 = _38080 + fast::max(float3(0.0), ((_6813 + _38080) * _8837) * fast::clamp(powr(1.019999980926513671875 - abs(_8988), 5.0), 0.0, 1.0));
                    break;
                } while(false);
                bool _9360 = (_1084._m7 & 112) != int(0u);
                bool _9364 = (_1084._m7 & 8) != int(0u);
                bool _9367 = _1084._m14 != 0;
                float _9505 = 1.0 - fast::clamp(_6334 * 0.001953125, 0.0, 1.0);
                float3 _38133;
                float3 _38134;
                _38134 = _38131;
                _38133 = _38077;
                float3 _39171;
                float3 _39172;
                float _39335;
                float _38409;
                for (int _38132 = 0; _38132 < _383._m27; _38409 = _39335, _38134 = _39172, _38133 = _39171, _38132++)
                {
                    float3 _9389 = fast::normalize(_383._m2 * float4(_383._m29[_38132]._m0.xyz, 0.0)).xyz;
                    float _9393 = dot(_9389, _38063);
                    float _38377;
                    if ((_9360 || _9364) || _9367)
                    {
                        _38377 = abs(_9393);
                    }
                    else
                    {
                        _38377 = fast::max(0.0, _9393);
                    }
                    if (_38377 <= 0.0)
                    {
                        _39335 = _38409;
                        _39172 = _38134;
                        _39171 = _38133;
                        continue;
                    }
                    float _38427;
                    if (_383._m29[_38132]._m5 > 0.0)
                    {
                        float _9549 = mix(1.0, _2876.sample(_2876Smplr, (((_5118._m0.xy + (_383._m41.xy * (_383._m41.z - _5118._m0.z))) - _383._m40.xy) * _383._m40.zw), level(0.0)).x, _383._m29[_38132]._m5 * fast::clamp(1.0 - ((_5118._m0.z - _383._m41.z) * _383._m41.w), 0.0, 1.0));
                        if (_9549 <= 0.0)
                        {
                            _39335 = _38409;
                            _39172 = _38134;
                            _39171 = _38133;
                            continue;
                        }
                        _38427 = _9549;
                    }
                    else
                    {
                        _38427 = 1.0;
                    }
                    float _38404;
                    do
                    {
                        if (_383._m29[_38132]._m3 == 0)
                        {
                            _38404 = 1.0;
                            break;
                        }
                        float2 _9601 = float2(1.0) / float2(int3(_2992.get_width(), _2992.get_height(), _2992.get_array_size()).xy);
                        bool _38396;
                        float _38405;
                        int _38380 = 0;
                        for (;;)
                        {
                            if (_38380 < _383._m29[_38132]._m3)
                            {
                                int _9684 = _38380 / 4;
                                int _9686 = spvSMod(_38380, 4);
                                float4 _9702 = _383._m29[_38132]._m7[_38380] * float4(_5118._m0 + (_6759 * _383._m29[_38132]._m2[_9684][_9686]), 1.0);
                                float _9705 = _9702.x * 0.5;
                                float _9706 = _9705 + 0.5;
                                float _9709 = _9702.y * 0.5;
                                float _9710 = 0.5 - _9709;
                                float _9712 = _9702.z;
                                float3 _9713 = float3(_9706, _9710, _9712);
                                float _9729 = _9601.x * 2.0;
                                float _9730 = fast::min(fast::min(_9706, _9710), fast::min(0.5 - _9705, _9709 + 0.5)) - _9729;
                                if ((isunordered(_9730, 0.0) || _9730 < 0.0))
                                {
                                    _38380++;
                                    continue;
                                }
                                float _9778 = float(_383._m29[_38132]._m4 + _38380);
                                int _38381;
                                float _38382;
                                _38382 = 0.0;
                                _38381 = -1;
                                float _38403;
                                for (; _38381 <= 1; _38382 = _38403, _38381++)
                                {
                                    _38403 = _38382;
                                    for (int _38401 = -1; _38401 <= 1; )
                                    {
                                        float4 _9805 = float4(_9713.xy + (float2(float(_38381), float(_38401)) * _9601), _9778, _9712);
                                        _38403 += _2992.sample_compare(_2992Smplr, _9805.xy, uint(rint(_9805.z)), _9712);
                                        _38401++;
                                        continue;
                                    }
                                }
                                float _9819 = _38382 * 0.111111111938953399658203125;
                                int _9750 = _38380 + 1;
                                bool _9756 = _383._m29[_38132]._m6 > 0.0;
                                float _38383;
                                if ((_9750 == _383._m29[_38132]._m3) && _9756)
                                {
                                    _38383 = mix(1.0, _9819, fast::clamp(_9730 / _383._m29[_38132]._m6, 0.0, 1.0));
                                }
                                else
                                {
                                    _38383 = _9819;
                                }
                                float _9626 = _9730 * 10.0;
                                bool _9628 = _9626 < 1.0;
                                bool _9635;
                                if (_9628)
                                {
                                    _9635 = _9750 < _383._m29[_38132]._m3;
                                }
                                else
                                {
                                    _9635 = _9628;
                                }
                                float _38393;
                                if (_9635)
                                {
                                    float4 _9844 = _383._m29[_38132]._m7[_9750] * float4(_5118._m0 + (_6759 * _383._m29[_38132]._m2[_9750 / 4][spvSMod(_9750, 4)]), 1.0);
                                    float _9847 = _9844.x * 0.5;
                                    float _9848 = _9847 + 0.5;
                                    float _9851 = _9844.y * 0.5;
                                    float _9852 = 0.5 - _9851;
                                    float _9854 = _9844.z;
                                    float3 _9855 = float3(_9848, _9852, _9854);
                                    float _9872 = fast::min(fast::min(_9848, _9852), fast::min(0.5 - _9847, _9851 + 0.5)) - _9729;
                                    float _38394;
                                    if (_9872 >= 0.0)
                                    {
                                        float _9920 = float(_383._m29[_38132]._m4 + _9750);
                                        int _38388;
                                        float _38389;
                                        _38389 = 0.0;
                                        _38388 = -1;
                                        float _38400;
                                        for (; _38388 <= 1; _38389 = _38400, _38388++)
                                        {
                                            _38400 = _38389;
                                            for (int _38398 = -1; _38398 <= 1; )
                                            {
                                                float4 _9947 = float4(_9855.xy + (float2(float(_38388), float(_38398)) * _9601), _9920, _9854);
                                                _38400 += _2992.sample_compare(_2992Smplr, _9947.xy, uint(rint(_9947.z)), _9854);
                                                _38398++;
                                                continue;
                                            }
                                        }
                                        float _9961 = _38389 * 0.111111111938953399658203125;
                                        float _38390;
                                        if (((_38380 + 2) == _383._m29[_38132]._m3) && _9756)
                                        {
                                            _38390 = mix(1.0, _9961, fast::clamp(_9872 / _383._m29[_38132]._m6, 0.0, 1.0));
                                        }
                                        else
                                        {
                                            _38390 = _9961;
                                        }
                                        _38394 = mix(_38390, _38383, _9626);
                                    }
                                    else
                                    {
                                        float _38395;
                                        if (_9756)
                                        {
                                            _38395 = mix(1.0, _38383, _9626);
                                        }
                                        else
                                        {
                                            _38395 = _38383;
                                        }
                                        _38394 = _38395;
                                    }
                                    _38393 = _38394;
                                }
                                else
                                {
                                    _38393 = _38383;
                                }
                                _38405 = _38393;
                                _38396 = true;
                                break;
                            }
                            else
                            {
                                _38405 = _38409;
                                _38396 = false;
                                break;
                            }
                        }
                        if (_38396)
                        {
                            _38404 = _38405;
                            break;
                        }
                        _38404 = 1.0;
                        break;
                    } while(false);
                    float _9435 = _38427 * _38404;
                    if (_9435 <= 0.0)
                    {
                        _39335 = _38404;
                        _39172 = _38134;
                        _39171 = _38133;
                        continue;
                    }
                    bool _9441 = !_9367;
                    bool _9447;
                    if (_9441)
                    {
                        _9447 = _383._m19 != 0;
                    }
                    else
                    {
                        _9447 = _9441;
                    }
                    bool _9453;
                    if (_9447)
                    {
                        _9453 = _5957 != 0.0;
                    }
                    else
                    {
                        _9453 = _9447;
                    }
                    float _38525;
                    if (_9453 && (_9505 > 0.0))
                    {
                        float _38480;
                        do
                        {
                            float3 _9999 = fast::normalize(float3(dot(_9389, _5118._m4), dot(_9389, _5118._m5), dot(_9389, _5118._m3)));
                            float2 _10012 = ((_9999.xy / float2(fast::max(_9999.z, 0.100000001490116119384765625))) * _5957) * _5957;
                            float _10018 = length(_10012) / exp2(_5380.y);
                            float _10120 = fast::clamp((_10018 - 0.5) * 0.666666686534881591796875, 0.0, 1.0);
                            if (_10120 <= 0.0)
                            {
                                _38480 = 1.0;
                                break;
                            }
                            float3 _10127 = float3(_36716, 1.0);
                            float4 _10129 = _1060.sample(_1060Smplr, _10127.xy, uint(rint(_10127.z)), level(_5380.y));
                            float _10130 = _10129.w;
                            float _10031 = 1.0 - _10130;
                            float _10034 = _10120 * _10031;
                            float _10051 = fast::clamp(ceil(((_10018 * _10034) * 2.0) * _383._m21), 1.0, 16.0 * _383._m21);
                            float3 _10068 = float3((_10012 * _10034) * (float2(1.0) / float2(int3(_1060.get_width(), _1060.get_height(), _1060.get_array_size()).xy)), _10031) / float3(_10051);
                            float _38475;
                            float3 _38478;
                            _38478 = float3(_36716, _10130);
                            _38475 = 0.0;
                            int _38474 = 0;
                            for (;;)
                            {
                                bool _10080 = _38474 < int(_10051);
                                bool _10086;
                                if (_10080)
                                {
                                    _10086 = (_38475 * 32.0) < 1.0;
                                }
                                else
                                {
                                    _10086 = _10080;
                                }
                                if (_10086)
                                {
                                    float3 _10090 = _38478 + _10068;
                                    float3 _10137 = float3(_10090.xy, 1.0);
                                    _38478 = _10090;
                                    _38475 = fast::max(_38475, _1060.sample(_1060Smplr, _10137.xy, uint(rint(_10137.z)), level(_5380.y)).w - _10090.z);
                                    _38474++;
                                    continue;
                                }
                                else
                                {
                                    break;
                                }
                            }
                            _38480 = fast::clamp(1.0 - (_38475 * 32.0), 0.0, 1.0);
                            break;
                        } while(false);
                        float _9465 = _9435 * mix(1.0, _38480, _9505);
                        if (_9465 <= 0.0)
                        {
                            _39335 = _38404;
                            _39172 = _38134;
                            _39171 = _38133;
                            continue;
                        }
                        _38525 = _9465;
                    }
                    else
                    {
                        _38525 = _9435;
                    }
                    float3 _10160 = (_383._m29[_38132]._m1.xyz * _383._m29[_38132]._m1.w) * _383._m13;
                    float3 _10173 = powr(fast::max(mix(float3(dot(_10160, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _10160, float3(_383._m14)), float3(0.0)), float3(2.2000000476837158203125));
                    _39335 = _38404;
                    _39172 = _38134 + ((_10173 * _38377) * _38525);
                    _39171 = _38133 + (((_10173 * _38525) * _32920.xyz) * powr(fast::max(0.0, dot(fast::normalize(_9389 + _5371), _38063)), _38062.w));
                }
                _38160 = _38063;
                _38156 = _32920;
                _38141 = _38133;
                _38136 = _38134;
                _38135 = _6813;
            }
            else
            {
                _38160 = _36668;
                _38156 = _36678;
                _38141 = float3(0.0);
                _38136 = float3(0.0);
                _38135 = float3(0.0);
            }
            float3 _38150;
            float3 _38151;
            float3 _38152;
            if (_6336 > 0.0)
            {
                float3 _6374 = float3(_6336);
                bool _10225;
                if (_5310)
                {
                    _10225 = (_1084._m7 & 120) == 0;
                }
                else
                {
                    _10225 = _5310;
                }
                float3 _10228 = fast::normalize(_5118._m1);
                float3 _38138;
                _38138 = float3(0.0);
                float3 _39173;
                for (int _38137 = 0; _38137 < _383._m27; _38138 = _39173, _38137++)
                {
                    float _10241 = dot(_383._m29[_38137]._m0.xyz, _10228);
                    float _38355;
                    if (_10225)
                    {
                        _38355 = fast::max(0.0, _10241);
                    }
                    else
                    {
                        _38355 = abs(_10241);
                    }
                    if (_38355 <= 0.0)
                    {
                        _39173 = _38138;
                        continue;
                    }
                    float _38357;
                    if (_383._m29[_38137]._m5 > 0.0)
                    {
                        _38357 = mix(1.0, _2876.sample(_2876Smplr, (((_5118._m0.xy + (_383._m41.xy * (_383._m41.z - _5118._m0.z))) - _383._m40.xy) * _383._m40.zw), level(0.0)).x, _383._m29[_38137]._m5 * fast::clamp(1.0 - ((_5118._m0.z - _383._m41.z) * _383._m41.w), 0.0, 1.0));
                    }
                    else
                    {
                        _38357 = 1.0;
                    }
                    float _38370;
                    if (_38357 > 0.0)
                    {
                        float _38360;
                        do
                        {
                            int _10357 = _383._m29[_38137]._m3 - 1;
                            if (_10357 < 0)
                            {
                                _38360 = 1.0;
                                break;
                            }
                            float4 _10438 = _383._m29[_38137]._m7[_10357] * float4(_5118._m0 + (_10228 * _383._m29[_38137]._m2[_10357 / 4][spvSMod(_10357, 4)]), 1.0);
                            float _10441 = _10438.x * 0.5;
                            float _10442 = _10441 + 0.5;
                            float _10445 = _10438.y * 0.5;
                            float _10446 = 0.5 - _10445;
                            float _10448 = _10438.z;
                            float _10466 = fast::min(fast::min(_10442, _10446), fast::min(0.5 - _10441, _10445 + 0.5)) - ((float2(1.0) / float2(int3(_2992.get_width(), _2992.get_height(), _2992.get_array_size()).xy)).x * 2.0);
                            if ((isunordered(_10466, 0.0) || _10466 < 0.0))
                            {
                                _38360 = 1.0;
                                break;
                            }
                            float4 _10393 = float4(_10442, _10446, float(_383._m29[_38137]._m4 + _10357), _10448);
                            float _10395 = _2992.sample_compare(_2992Smplr, _10393.xy, uint(rint(_10393.z)), _10448);
                            float _38359;
                            if (_383._m29[_38137]._m6 > 0.0)
                            {
                                _38359 = mix(1.0, _10395, fast::clamp(_10466 / _383._m29[_38137]._m6, 0.0, 1.0));
                            }
                            else
                            {
                                _38359 = _10395;
                            }
                            _38360 = _38359;
                            break;
                        } while(false);
                        _38370 = _38357 * _38360;
                    }
                    else
                    {
                        _38370 = _38357;
                    }
                    float3 _10488 = (_383._m29[_38137]._m1.xyz * _383._m29[_38137]._m1.w) * _383._m13;
                    _39173 = _38138 + ((powr(fast::max(mix(float3(dot(_10488, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _10488, float3(_383._m14)), float3(0.0)), float3(2.2000000476837158203125)) * _38355) * _38370);
                }
                _38152 = mix(_38135, _5118._m9, _6374);
                _38151 = mix(_38136, _5118._m10 + _38138, _6374);
                _38150 = _38141 * (1.0 - _6336);
            }
            else
            {
                _38152 = _38135;
                _38151 = _38136;
                _38150 = _38141;
            }
            float3 _5436 = _38152 + _38151;
            float4 _5438 = out.m_5150;
            float3 _10522 = powr(fast::max((powr(fast::max(_5438.xyz, float3(0.0)), float3(2.2000000476837158203125)) * _5436) + _38150, float3(0.0)), float3(0.4545454680919647216796875));
            out.m_5150.x = _10522.x;
            out.m_5150.y = _10522.y;
            out.m_5150.z = _10522.z;
            if ((_1084._m7 & 65536) != int(0u))
            {
                float4 _10527 = _1525.sample(_1525Smplr, _5118._m7);
                float3 _38203;
                do
                {
                    float _10559 = 1.0 - _6336;
                    if (_10559 <= 0.0)
                    {
                        _38203 = out.m_5150.xyz;
                        break;
                    }
                    float3 _10570 = float3(_36716, 2.0);
                    float4 _10571 = _1060.sample(_1060Smplr, _10570.xy, uint(rint(_10570.z)));
                    float3x3 _10584 = transpose(float3x3(_383._m2[0].xyz, _383._m2[1].xyz, _383._m2[2].xyz));
                    float3 _10591 = _10584 * reflect(-_5371, _38160);
                    float _10673 = _10591.z;
                    float _10699 = fast::max(dot(_10591, _383._m31.xyz), 0.0);
                    float _10703 = 1.0 - abs(_10673);
                    float _38200;
                    do
                    {
                        if (_383._m7.z <= 0.0)
                        {
                            _38200 = 0.0;
                            break;
                        }
                        float3 _10758 = fast::normalize(_10591);
                        float _10760 = _10758.z;
                        float _38199;
                        if (_10760 > 0.0)
                        {
                            float3 _10824 = -(_10584 * _383._m2[3].xyz);
                            float _10764 = _10824.z;
                            _38199 = fast::clamp((fast::max(_383._m35 - _10764, 0.0) + (_383._m37 * exp((-fast::max(fast::max(_10764, _383._m35) - _383._m35, 0.0)) / _383._m37))) / (_10760 * _383._m7.y), 0.0, 1.0);
                        }
                        else
                        {
                            _38199 = 1.0;
                        }
                        _38200 = ((_383._m6.w * _383._m34) * (1.0 - smoothstep(0.0, _383._m7.z, _10760))) * mix(_38199, 1.0, _383._m36);
                        break;
                    } while(false);
                    float3 _38202;
                    _38202 = float3(0.0);
                    for (int _38201 = 0; _38201 < _383._m27; )
                    {
                        float3 _10888 = (_383._m29[_38201]._m1.xyz * _383._m29[_38201]._m1.w) * _383._m13;
                        _38202 += (powr(fast::max(mix(float3(dot(_10888, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _10888, float3(_383._m14)), float3(0.0)), float3(2.2000000476837158203125)) * fast::max(_383._m29[_38201]._m0.z, 0.0));
                        _38201++;
                        continue;
                    }
                    float3 _10608 = mix(_38202 * float3(0.1500000059604644775390625, 0.1599999964237213134765625, 0.0900000035762786865234375), powr(fast::max(mix((_955.sample(_955Smplr, float3(-_10591.x, _10591.y, _10673), level(fast::clamp(7.0 - log2(_38156.w + 1.0), 0.0, 6.0))).xyz * _383._m30.xyz) + (_383._m33.xyz * ((((((_10699 * _10699) * _10699) * _10699) * _10703) * _10703) + (0.5 * powr(_10699, 64.0)))), _383._m6.xyz, float3(fast::max(_38200, _383._m6.w * _383._m30.w))), float3(0.0)), float3(2.2000000476837158203125)), float3(smoothstep(-0.100000001490116119384765625, 0.100000001490116119384765625, _10673)));
                    float _10621 = 1.0 - fast::clamp(dot(_38160, _5371), 0.0, 1.0);
                    float _10624 = _10621 * _10621;
                    float3 _10629 = fast::clamp(powr(fast::max(_10571.xyz, float3(0.0)), float3(2.2000000476837158203125)) * 2.0, float3(0.0), float3(1.0));
                    _38203 = powr(fast::max(powr(fast::max(out.m_5150.xyz, float3(0.0)), float3(2.2000000476837158203125)) + (((((_10629 + ((float3(1.0) - _10629) * ((_10624 * _10624) * _10621))) * mix(float3(dot(_10608, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _10608, float3(0.1500000059604644775390625))) * powr(_10571.w, 4.0)) * (1.0 - (_10527.x * _383._m16))) * _10559), float3(0.0)), float3(0.4545454680919647216796875));
                    break;
                } while(false);
                out.m_5150.x = _38203.x;
                out.m_5150.y = _38203.y;
                out.m_5150.z = _38203.z;
            }
            float _10924 = _383._m6.w * _383._m34;
            float3 _10998 = transpose(float3x3(_383._m2[0].xyz, _383._m2[1].xyz, _383._m2[2].xyz)) * _383._m2[3].xyz;
            float3 _10999 = -_10998;
            float _10951 = _10999.z;
            float _10955 = fast::min(_10951, _5118._m0.z);
            float _10959 = fast::max(_10951, _5118._m0.z);
            float _10962 = _10959 - _10955;
            float _38209;
            if (_10962 > 1.0)
            {
                _38209 = ((fast::min(_10959, _383._m35) - fast::min(_10955, _383._m35)) + (_383._m37 * (exp((-fast::max(fast::max(_10955, _383._m35) - _383._m35, 0.0)) / _383._m37) - exp((-fast::max(fast::max(_10959, _383._m35) - _383._m35, 0.0)) / _383._m37)))) / _10962;
            }
            else
            {
                _38209 = exp((-fast::max((0.5 * (_10955 + _10959)) - _383._m35, 0.0)) / _383._m37);
            }
            float _10938 = _10924 * smoothstep(_383._m7.x, fast::max(_383._m7.y, _383._m7.x + 1.0), _5375 * mix(_38209, 1.0, _383._m36));
            float4 _5482 = out.m_5150;
            float3 _5488 = float3(_10938);
            float3 _5489 = mix(_5482.xyz, _383._m6.xyz, _5488);
            out.m_5150.x = _5489.x;
            out.m_5150.y = _5489.y;
            out.m_5150.z = _5489.z;
            float _38214;
            do
            {
                if (_383._m6.w <= 0.0)
                {
                    _38214 = 0.0;
                    break;
                }
                float _38210;
                do
                {
                    if (_383._m28.y <= 0.0)
                    {
                        _38210 = 0.0;
                        break;
                    }
                    _38210 = smoothstep(_383._m28.x, fast::max(_383._m28.y, _383._m28.x + 1.0), distance(_10999, _5118._m0));
                    break;
                } while(false);
                float _38213;
                do
                {
                    if (_383._m7.w <= 0.0)
                    {
                        _38213 = 0.0;
                        break;
                    }
                    float _38212;
                    _38212 = 0.0;
                    for (int _38211 = 0; _38211 < 16; )
                    {
                        float2 _11166 = mix(_10999.xy, _5118._m0.xy, float2((float(_38211) + 0.5) * 0.0625));
                        float2 _11177 = fast::min(_11166 - _383._m8.xy, _383._m8.zw - _11166);
                        _38212 += (1.0 - smoothstep(0.0, _383._m7.w, fast::min(_11177.x, _11177.y)));
                        _38211++;
                        continue;
                    }
                    _38213 = 1.0 - exp(-(((_38212 * 0.375) * distance(_10999.xy, _5118._m0.xy)) / _383._m7.w));
                    break;
                } while(false);
                _38214 = _383._m6.w * fast::max(_38210, _38213);
                break;
            } while(false);
            bool _5502 = _38214 > 0.0;
            if (_5502)
            {
                float4 _5505 = out.m_5150;
                float3 _11217 = fast::normalize(_5118._m0 + _10998);
                float4 _11251 = _955.sample(_955Smplr, float3(-_11217.x, _11217.yz));
                float _11274 = fast::max(dot(_11217, _383._m31.xyz), 0.0);
                float _11278 = 1.0 - abs(_11217.z);
                float _38216;
                do
                {
                    if (_383._m7.z <= 0.0)
                    {
                        _38216 = 0.0;
                        break;
                    }
                    float3 _11333 = fast::normalize(_11217);
                    float _11335 = _11333.z;
                    float _38215;
                    if (_11335 > 0.0)
                    {
                        _38215 = fast::clamp((fast::max(_383._m35 - _10951, 0.0) + (_383._m37 * exp((-fast::max(fast::max(_10951, _383._m35) - _383._m35, 0.0)) / _383._m37))) / (_11335 * _383._m7.y), 0.0, 1.0);
                    }
                    else
                    {
                        _38215 = 1.0;
                    }
                    _38216 = (_10924 * (1.0 - smoothstep(0.0, _383._m7.z, _11335))) * mix(_38215, 1.0, _383._m36);
                    break;
                } while(false);
                float3 _5513 = mix(_5505.xyz, mix((_11251.xyz * _383._m30.xyz) + (_383._m33.xyz * ((((((_11274 * _11274) * _11274) * _11274) * _11278) * _11278) + (0.5 * powr(_11274, 64.0)))), _383._m6.xyz, float3(fast::max(_38216, _383._m6.w * _383._m30.w))), float3(_38214));
                out.m_5150.x = _5513.x;
                out.m_5150.y = _5513.y;
                out.m_5150.z = _5513.z;
            }
            if (_1084._m31 != 0)
            {
                do
                {
                    float _11434 = (1.0 - _10938) * (1.0 - _38214);
                    for (int _38217 = 0; _38217 < 2; _38217++)
                    {
                        if ((_1084._m31 & (1 << _38217)) == 0)
                        {
                            continue;
                        }
                        float4 _11457 = _5115.sample(_5115Smplr, (_5118._m6 * _1084._m32[_38217].xy));
                        float _38352;
                        if (_1084._m32[_38217].w > 0.0)
                        {
                            _38352 = 1.0 - smoothstep(_1084._m32[_38217].z, _1084._m32[_38217].w, _5375);
                        }
                        else
                        {
                            _38352 = 1.0;
                        }
                        float4 _11483 = out.m_5150;
                        float3 _11485 = _11483.xyz * (float3(1.0) - ((_11457.xyz * _5118._m8.xyz) * (_11434 * _38352)));
                        out.m_5150.x = _11485.x;
                        out.m_5150.y = _11485.y;
                        out.m_5150.z = _11485.z;
                    }
                    if ((_1084._m31 & 4) == 0)
                    {
                        break;
                    }
                    bool _11504 = _1084._m25 > 0.0;
                    bool _11512;
                    if (_11504)
                    {
                        _11512 = _5375 >= _1084._m25;
                    }
                    else
                    {
                        _11512 = _11504;
                    }
                    if (_11512)
                    {
                        break;
                    }
                    float2 _11748 = float2(_5118._m0.x - _1084._m28, _1084._m29 - _5118._m0.y) * _1084._m30;
                    float2 _11752 = fast::clamp(_11748, float2(0.0), float2(1.0));
                    float2 _11760 = (_11752 * float2(int2(_1250.get_width(), _1250.get_height()))) - float2(0.5);
                    int2 _11763 = int2(floor(_11760));
                    float2 _11765 = fract(_11760);
                    float4 _12470 = _1250.read(uint2(clamp(_11763, int2(0), int2(_1250.get_width(), _1250.get_height()) - int2(1))), 0);
                    float _12473 = _12470.z * 255.0;
                    bool _12474 = _12473 > 254.5;
                    bool _12481;
                    if (_12474)
                    {
                        _12481 = (_12470.x * 255.0) < 254.5;
                    }
                    else
                    {
                        _12481 = _12474;
                    }
                    float _38227;
                    if (_12481)
                    {
                        _38227 = _12470.x * 255.0;
                    }
                    else
                    {
                        _38227 = _12473;
                    }
                    float4 _38228;
                    if (_12481)
                    {
                        _38228 = float4(0.0, 0.0, 0.0, _12470.w);
                    }
                    else
                    {
                        _38228 = _12470;
                    }
                    float4 _12521 = _1250.read(uint2(clamp(_11763 + int2(1, 0), int2(0), int2(_1250.get_width(), _1250.get_height()) - int2(1))), 0);
                    float _12524 = _12521.z * 255.0;
                    bool _12525 = _12524 > 254.5;
                    bool _12532;
                    if (_12525)
                    {
                        _12532 = (_12521.x * 255.0) < 254.5;
                    }
                    else
                    {
                        _12532 = _12525;
                    }
                    float _38229;
                    if (_12532)
                    {
                        _38229 = _12521.x * 255.0;
                    }
                    else
                    {
                        _38229 = _12524;
                    }
                    float4 _38230;
                    if (_12532)
                    {
                        _38230 = float4(0.0, 0.0, 0.0, _12521.w);
                    }
                    else
                    {
                        _38230 = _12521;
                    }
                    float4 _12572 = _1250.read(uint2(clamp(_11763 + int2(0, 1), int2(0), int2(_1250.get_width(), _1250.get_height()) - int2(1))), 0);
                    float _12575 = _12572.z * 255.0;
                    bool _12576 = _12575 > 254.5;
                    bool _12583;
                    if (_12576)
                    {
                        _12583 = (_12572.x * 255.0) < 254.5;
                    }
                    else
                    {
                        _12583 = _12576;
                    }
                    float _38231;
                    if (_12583)
                    {
                        _38231 = _12572.x * 255.0;
                    }
                    else
                    {
                        _38231 = _12575;
                    }
                    float4 _38232;
                    if (_12583)
                    {
                        _38232 = float4(0.0, 0.0, 0.0, _12572.w);
                    }
                    else
                    {
                        _38232 = _12572;
                    }
                    float4 _12623 = _1250.read(uint2(clamp(_11763 + int2(1), int2(0), int2(_1250.get_width(), _1250.get_height()) - int2(1))), 0);
                    float _12626 = _12623.z * 255.0;
                    bool _12627 = _12626 > 254.5;
                    bool _12634;
                    if (_12627)
                    {
                        _12634 = (_12623.x * 255.0) < 254.5;
                    }
                    else
                    {
                        _12634 = _12627;
                    }
                    float _38233;
                    if (_12634)
                    {
                        _38233 = _12623.x * 255.0;
                    }
                    else
                    {
                        _38233 = _12626;
                    }
                    float4 _38234;
                    if (_12634)
                    {
                        _38234 = float4(0.0, 0.0, 0.0, _12623.w);
                    }
                    else
                    {
                        _38234 = _12623;
                    }
                    float _11788 = _11765.x;
                    float4 _11789 = float4(_11788);
                    float _11798 = _11765.y;
                    float4 _11800 = mix(mix(_38228, _38230, _11789), mix(_38232, _38234, _11789), float4(_11798));
                    float _11826 = mix(mix(float(_12481), float(_12532), _11788), mix(float(_12583), float(_12634), _11788), _11798);
                    float2 _11828 = _5118._m0.xy * 1.7000000476837158203125;
                    float2 _12672 = fract(_11828);
                    int2 _12675 = int2(floor(_11828));
                    float2 _12683 = (_12672 * _12672) * (float2(3.0) - (_12672 * 2.0));
                    uint2 _12728 = (uint2(_12675) * uint2(1664525u)) + uint2(1013904223u);
                    uint _12730 = _12728.y;
                    uint _12734 = _12728.x + (_12730 * 1664525u);
                    uint2 _39617 = uint2(_12734, _12730 + (_12734 * 1664525u));
                    uint2 _12747 = _39617 ^ (_39617 >> uint2(16u));
                    uint _12749 = _12747.y;
                    uint _12753 = _12747.x + (_12749 * 1664525u);
                    uint2 _39618 = uint2(_12753, _12749 + (_12753 * 1664525u));
                    uint2 _12766 = _39618 ^ (_39618 >> uint2(16u));
                    uint2 _12780 = (uint2(_12675 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _12782 = _12780.y;
                    uint _12786 = _12780.x + (_12782 * 1664525u);
                    uint2 _39619 = uint2(_12786, _12782 + (_12786 * 1664525u));
                    uint2 _12799 = _39619 ^ (_39619 >> uint2(16u));
                    uint _12801 = _12799.y;
                    uint _12805 = _12799.x + (_12801 * 1664525u);
                    uint2 _39620 = uint2(_12805, _12801 + (_12805 * 1664525u));
                    uint2 _12818 = _39620 ^ (_39620 >> uint2(16u));
                    uint2 _12832 = (uint2(_12675 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _12834 = _12832.y;
                    uint _12838 = _12832.x + (_12834 * 1664525u);
                    uint2 _39621 = uint2(_12838, _12834 + (_12838 * 1664525u));
                    uint2 _12851 = _39621 ^ (_39621 >> uint2(16u));
                    uint _12853 = _12851.y;
                    uint _12857 = _12851.x + (_12853 * 1664525u);
                    uint2 _39622 = uint2(_12857, _12853 + (_12857 * 1664525u));
                    uint2 _12870 = _39622 ^ (_39622 >> uint2(16u));
                    uint2 _12884 = (uint2(_12675 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _12886 = _12884.y;
                    uint _12890 = _12884.x + (_12886 * 1664525u);
                    uint2 _39623 = uint2(_12890, _12886 + (_12890 * 1664525u));
                    uint2 _12903 = _39623 ^ (_39623 >> uint2(16u));
                    uint _12905 = _12903.y;
                    uint _12909 = _12903.x + (_12905 * 1664525u);
                    uint2 _39624 = uint2(_12909, _12905 + (_12909 * 1664525u));
                    uint2 _12922 = _39624 ^ (_39624 >> uint2(16u));
                    float _12710 = _12683.x;
                    float2 _11835 = (_5118._m0.xy * 0.449999988079071044921875) + float2(17.0);
                    float2 _12942 = fract(_11835);
                    int2 _12945 = int2(floor(_11835));
                    float2 _12953 = (_12942 * _12942) * (float2(3.0) - (_12942 * 2.0));
                    uint2 _12998 = (uint2(_12945) * uint2(1664525u)) + uint2(1013904223u);
                    uint _13000 = _12998.y;
                    uint _13004 = _12998.x + (_13000 * 1664525u);
                    uint2 _39625 = uint2(_13004, _13000 + (_13004 * 1664525u));
                    uint2 _13017 = _39625 ^ (_39625 >> uint2(16u));
                    uint _13019 = _13017.y;
                    uint _13023 = _13017.x + (_13019 * 1664525u);
                    uint2 _39626 = uint2(_13023, _13019 + (_13023 * 1664525u));
                    uint2 _13036 = _39626 ^ (_39626 >> uint2(16u));
                    uint2 _13050 = (uint2(_12945 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _13052 = _13050.y;
                    uint _13056 = _13050.x + (_13052 * 1664525u);
                    uint2 _39627 = uint2(_13056, _13052 + (_13056 * 1664525u));
                    uint2 _13069 = _39627 ^ (_39627 >> uint2(16u));
                    uint _13071 = _13069.y;
                    uint _13075 = _13069.x + (_13071 * 1664525u);
                    uint2 _39628 = uint2(_13075, _13071 + (_13075 * 1664525u));
                    uint2 _13088 = _39628 ^ (_39628 >> uint2(16u));
                    uint2 _13102 = (uint2(_12945 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _13104 = _13102.y;
                    uint _13108 = _13102.x + (_13104 * 1664525u);
                    uint2 _39629 = uint2(_13108, _13104 + (_13108 * 1664525u));
                    uint2 _13121 = _39629 ^ (_39629 >> uint2(16u));
                    uint _13123 = _13121.y;
                    uint _13127 = _13121.x + (_13123 * 1664525u);
                    uint2 _39630 = uint2(_13127, _13123 + (_13127 * 1664525u));
                    uint2 _13140 = _39630 ^ (_39630 >> uint2(16u));
                    uint2 _13154 = (uint2(_12945 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _13156 = _13154.y;
                    uint _13160 = _13154.x + (_13156 * 1664525u);
                    uint2 _39631 = uint2(_13160, _13156 + (_13160 * 1664525u));
                    uint2 _13173 = _39631 ^ (_39631 >> uint2(16u));
                    uint _13175 = _13173.y;
                    uint _13179 = _13173.x + (_13175 * 1664525u);
                    uint2 _39632 = uint2(_13179, _13175 + (_13179 * 1664525u));
                    uint2 _13192 = _39632 ^ (_39632 >> uint2(16u));
                    float _12980 = _12953.x;
                    float _11839 = ((mix(mix(float((_12766.x ^ _12766.y) >> 8u) * 5.9604644775390625e-08, float((_12818.x ^ _12818.y) >> 8u) * 5.9604644775390625e-08, _12710), mix(float((_12870.x ^ _12870.y) >> 8u) * 5.9604644775390625e-08, float((_12922.x ^ _12922.y) >> 8u) * 5.9604644775390625e-08, _12710), _12683.y) - 0.5) * 0.5) + ((mix(mix(float((_13036.x ^ _13036.y) >> 8u) * 5.9604644775390625e-08, float((_13088.x ^ _13088.y) >> 8u) * 5.9604644775390625e-08, _12980), mix(float((_13140.x ^ _13140.y) >> 8u) * 5.9604644775390625e-08, float((_13192.x ^ _13192.y) >> 8u) * 5.9604644775390625e-08, _12980), _12953.y) - 0.5) * 0.89999997615814208984375);
                    float _11844 = ((_11800.z * 255.0) - 128.0) * 0.25;
                    float _11847 = _11844 + _11839;
                    float _11849 = fwidth(_11847);
                    float _11850 = fast::max(_11849, 0.0199999995529651641845703125);
                    float _11854 = _11800.x * 15.9375;
                    float _11859 = smoothstep(-_11850, _11850, _11847);
                    float2 _11863 = (_5118._m0.xy * 3.099999904632568359375) + float2(5.0);
                    float2 _13212 = fract(_11863);
                    int2 _13215 = int2(floor(_11863));
                    float2 _13223 = (_13212 * _13212) * (float2(3.0) - (_13212 * 2.0));
                    uint2 _13268 = (uint2(_13215) * uint2(1664525u)) + uint2(1013904223u);
                    uint _13270 = _13268.y;
                    uint _13274 = _13268.x + (_13270 * 1664525u);
                    uint2 _39633 = uint2(_13274, _13270 + (_13274 * 1664525u));
                    uint2 _13287 = _39633 ^ (_39633 >> uint2(16u));
                    uint _13289 = _13287.y;
                    uint _13293 = _13287.x + (_13289 * 1664525u);
                    uint2 _39634 = uint2(_13293, _13289 + (_13293 * 1664525u));
                    uint2 _13306 = _39634 ^ (_39634 >> uint2(16u));
                    uint2 _13320 = (uint2(_13215 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _13322 = _13320.y;
                    uint _13326 = _13320.x + (_13322 * 1664525u);
                    uint2 _39635 = uint2(_13326, _13322 + (_13326 * 1664525u));
                    uint2 _13339 = _39635 ^ (_39635 >> uint2(16u));
                    uint _13341 = _13339.y;
                    uint _13345 = _13339.x + (_13341 * 1664525u);
                    uint2 _39636 = uint2(_13345, _13341 + (_13345 * 1664525u));
                    uint2 _13358 = _39636 ^ (_39636 >> uint2(16u));
                    uint2 _13372 = (uint2(_13215 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _13374 = _13372.y;
                    uint _13378 = _13372.x + (_13374 * 1664525u);
                    uint2 _39637 = uint2(_13378, _13374 + (_13378 * 1664525u));
                    uint2 _13391 = _39637 ^ (_39637 >> uint2(16u));
                    uint _13393 = _13391.y;
                    uint _13397 = _13391.x + (_13393 * 1664525u);
                    uint2 _39638 = uint2(_13397, _13393 + (_13397 * 1664525u));
                    uint2 _13410 = _39638 ^ (_39638 >> uint2(16u));
                    uint2 _13424 = (uint2(_13215 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _13426 = _13424.y;
                    uint _13430 = _13424.x + (_13426 * 1664525u);
                    uint2 _39639 = uint2(_13430, _13426 + (_13430 * 1664525u));
                    uint2 _13443 = _39639 ^ (_39639 >> uint2(16u));
                    uint _13445 = _13443.y;
                    uint _13449 = _13443.x + (_13445 * 1664525u);
                    uint2 _39640 = uint2(_13449, _13445 + (_13449 * 1664525u));
                    uint2 _13462 = _39640 ^ (_39640 >> uint2(16u));
                    float _13250 = _13223.x;
                    float _13259 = mix(mix(float((_13306.x ^ _13306.y) >> 8u) * 5.9604644775390625e-08, float((_13358.x ^ _13358.y) >> 8u) * 5.9604644775390625e-08, _13250), mix(float((_13410.x ^ _13410.y) >> 8u) * 5.9604644775390625e-08, float((_13462.x ^ _13462.y) >> 8u) * 5.9604644775390625e-08, _13250), _13223.y);
                    float2 _11879 = (_5118._m0.xy * 0.89999997615814208984375) + float2(9.0);
                    float2 _13482 = fract(_11879);
                    int2 _13485 = int2(floor(_11879));
                    float2 _13493 = (_13482 * _13482) * (float2(3.0) - (_13482 * 2.0));
                    uint2 _13538 = (uint2(_13485) * uint2(1664525u)) + uint2(1013904223u);
                    uint _13540 = _13538.y;
                    uint _13544 = _13538.x + (_13540 * 1664525u);
                    uint2 _39641 = uint2(_13544, _13540 + (_13544 * 1664525u));
                    uint2 _13557 = _39641 ^ (_39641 >> uint2(16u));
                    uint _13559 = _13557.y;
                    uint _13563 = _13557.x + (_13559 * 1664525u);
                    uint2 _39642 = uint2(_13563, _13559 + (_13563 * 1664525u));
                    uint2 _13576 = _39642 ^ (_39642 >> uint2(16u));
                    uint2 _13590 = (uint2(_13485 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _13592 = _13590.y;
                    uint _13596 = _13590.x + (_13592 * 1664525u);
                    uint2 _39643 = uint2(_13596, _13592 + (_13596 * 1664525u));
                    uint2 _13609 = _39643 ^ (_39643 >> uint2(16u));
                    uint _13611 = _13609.y;
                    uint _13615 = _13609.x + (_13611 * 1664525u);
                    uint2 _39644 = uint2(_13615, _13611 + (_13615 * 1664525u));
                    uint2 _13628 = _39644 ^ (_39644 >> uint2(16u));
                    uint2 _13642 = (uint2(_13485 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _13644 = _13642.y;
                    uint _13648 = _13642.x + (_13644 * 1664525u);
                    uint2 _39645 = uint2(_13648, _13644 + (_13648 * 1664525u));
                    uint2 _13661 = _39645 ^ (_39645 >> uint2(16u));
                    uint _13663 = _13661.y;
                    uint _13667 = _13661.x + (_13663 * 1664525u);
                    uint2 _39646 = uint2(_13667, _13663 + (_13667 * 1664525u));
                    uint2 _13680 = _39646 ^ (_39646 >> uint2(16u));
                    uint2 _13694 = (uint2(_13485 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _13696 = _13694.y;
                    uint _13700 = _13694.x + (_13696 * 1664525u);
                    uint2 _39647 = uint2(_13700, _13696 + (_13700 * 1664525u));
                    uint2 _13713 = _39647 ^ (_39647 >> uint2(16u));
                    uint _13715 = _13713.y;
                    uint _13719 = _13713.x + (_13715 * 1664525u);
                    uint2 _39648 = uint2(_13719, _13715 + (_13719 * 1664525u));
                    uint2 _13732 = _39648 ^ (_39648 >> uint2(16u));
                    float _13520 = _13493.x;
                    float _11883 = (smoothstep((-2.400000095367431640625) + (1.60000002384185791015625 * _13259), (-0.20000000298023223876953125) + (0.60000002384185791015625 * _13259), _11847) * (1.0 - _11859)) * (0.300000011920928955078125 + (0.699999988079071044921875 * mix(mix(float((_13576.x ^ _13576.y) >> 8u) * 5.9604644775390625e-08, float((_13628.x ^ _13628.y) >> 8u) * 5.9604644775390625e-08, _13520), mix(float((_13680.x ^ _13680.y) >> 8u) * 5.9604644775390625e-08, float((_13732.x ^ _13732.y) >> 8u) * 5.9604644775390625e-08, _13520), _13493.y)));
                    float2 _11885 = _5118._m0.xy * 0.23299999535083770751953125;
                    float2 _13748 = dfdx(_11885);
                    float2 _13750 = dfdy(_11885);
                    float2 _13754 = float2(int2(_1246.get_width(), _1246.get_height()));
                    float _13758 = _13754.x;
                    float _13761 = floor((_13754.y / _13758) + 0.5);
                    float _13777 = (0.5 * exp2(log2(fast::max(fast::max(length(_13748), length(_13750)) * _13758, 1.0)))) / _13758;
                    float2 _13785 = fast::clamp(fract(_11885), float2(_13777), float2(1.0 - _13777));
                    float2 _13799 = float2(1.0, 1.0 / _13761);
                    float3 _13807 = _1246.sample(_1246Smplr, float2(_13785.x, _13785.y / _13761), gradient2d(_13748 * _13799, _13750 * _13799)).xyz;
                    float2 _11892 = float2(_5118._m0.y, -_5118._m0.x);
                    float2 _11895 = (_11892 * 0.06170000135898590087890625) + float2(0.310000002384185791015625);
                    float2 _13818 = dfdx(_11895);
                    float2 _13820 = dfdy(_11895);
                    float2 _13824 = float2(int2(_1246.get_width(), _1246.get_height()));
                    float _13828 = _13824.x;
                    float _13831 = floor((_13824.y / _13828) + 0.5);
                    float _13847 = (0.5 * exp2(log2(fast::max(fast::max(length(_13818), length(_13820)) * _13828, 1.0)))) / _13828;
                    float2 _13855 = fast::clamp(fract(_11895), float2(_13847), float2(1.0 - _13847));
                    float2 _13869 = float2(1.0, 1.0 / _13831);
                    float2 _11909 = float2(1.0) / float2(int2(_1250.get_width(), _1250.get_height()));
                    float2 _11914 = float2(_11909.x, 0.0);
                    float2 _11931 = float2(0.0, _11909.y);
                    float _11949 = floor((_11800.y * 255.0) + 0.5) * 0.012271846644580364227294921875;
                    float2 _11970 = (_5118._m0.xy * 0.10999999940395355224609375) + float2(3.0);
                    float2 _13892 = fract(_11970);
                    int2 _13895 = int2(floor(_11970));
                    float2 _13903 = (_13892 * _13892) * (float2(3.0) - (_13892 * 2.0));
                    uint2 _13948 = (uint2(_13895) * uint2(1664525u)) + uint2(1013904223u);
                    uint _13950 = _13948.y;
                    uint _13954 = _13948.x + (_13950 * 1664525u);
                    uint2 _39649 = uint2(_13954, _13950 + (_13954 * 1664525u));
                    uint2 _13967 = _39649 ^ (_39649 >> uint2(16u));
                    uint _13969 = _13967.y;
                    uint _13973 = _13967.x + (_13969 * 1664525u);
                    uint2 _39650 = uint2(_13973, _13969 + (_13973 * 1664525u));
                    uint2 _13986 = _39650 ^ (_39650 >> uint2(16u));
                    uint2 _14000 = (uint2(_13895 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _14002 = _14000.y;
                    uint _14006 = _14000.x + (_14002 * 1664525u);
                    uint2 _39651 = uint2(_14006, _14002 + (_14006 * 1664525u));
                    uint2 _14019 = _39651 ^ (_39651 >> uint2(16u));
                    uint _14021 = _14019.y;
                    uint _14025 = _14019.x + (_14021 * 1664525u);
                    uint2 _39652 = uint2(_14025, _14021 + (_14025 * 1664525u));
                    uint2 _14038 = _39652 ^ (_39652 >> uint2(16u));
                    uint2 _14052 = (uint2(_13895 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _14054 = _14052.y;
                    uint _14058 = _14052.x + (_14054 * 1664525u);
                    uint2 _39653 = uint2(_14058, _14054 + (_14058 * 1664525u));
                    uint2 _14071 = _39653 ^ (_39653 >> uint2(16u));
                    uint _14073 = _14071.y;
                    uint _14077 = _14071.x + (_14073 * 1664525u);
                    uint2 _39654 = uint2(_14077, _14073 + (_14077 * 1664525u));
                    uint2 _14090 = _39654 ^ (_39654 >> uint2(16u));
                    uint2 _14104 = (uint2(_13895 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _14106 = _14104.y;
                    uint _14110 = _14104.x + (_14106 * 1664525u);
                    uint2 _39655 = uint2(_14110, _14106 + (_14110 * 1664525u));
                    uint2 _14123 = _39655 ^ (_39655 >> uint2(16u));
                    uint _14125 = _14123.y;
                    uint _14129 = _14123.x + (_14125 * 1664525u);
                    uint2 _39656 = uint2(_14129, _14125 + (_14129 * 1664525u));
                    uint2 _14142 = _39656 ^ (_39656 >> uint2(16u));
                    float _13930 = _13903.x;
                    float _11974 = ((_11854 - _11844) * ((dot(float2(_1250.sample(_1250Smplr, (_11752 + _11914)).z - _1250.sample(_1250Smplr, (_11752 - _11914)).z, _1250.sample(_1250Smplr, (_11752 - _11931)).z - _1250.sample(_1250Smplr, (_11752 + _11931)).z), float2(-sin(_11949), cos(_11949))) > 0.0) ? (-1.0) : 1.0)) - (0.4000000059604644775390625 * (mix(mix(float((_13986.x ^ _13986.y) >> 8u) * 5.9604644775390625e-08, float((_14038.x ^ _14038.y) >> 8u) * 5.9604644775390625e-08, _13930), mix(float((_14090.x ^ _14090.y) >> 8u) * 5.9604644775390625e-08, float((_14142.x ^ _14142.y) >> 8u) * 5.9604644775390625e-08, _13930), _13903.y) - 0.5));
                    float _11977 = 1.0 - smoothstep(3.599999904632568359375, 5.0, _11854);
                    float2 _11991 = (_5118._m0.xy * 0.070000000298023223876953125) + float2(41.0);
                    float2 _14162 = fract(_11991);
                    int2 _14165 = int2(floor(_11991));
                    float2 _14173 = (_14162 * _14162) * (float2(3.0) - (_14162 * 2.0));
                    uint2 _14218 = (uint2(_14165) * uint2(1664525u)) + uint2(1013904223u);
                    uint _14220 = _14218.y;
                    uint _14224 = _14218.x + (_14220 * 1664525u);
                    uint2 _39657 = uint2(_14224, _14220 + (_14224 * 1664525u));
                    uint2 _14237 = _39657 ^ (_39657 >> uint2(16u));
                    uint _14239 = _14237.y;
                    uint _14243 = _14237.x + (_14239 * 1664525u);
                    uint2 _39658 = uint2(_14243, _14239 + (_14243 * 1664525u));
                    uint2 _14256 = _39658 ^ (_39658 >> uint2(16u));
                    uint2 _14270 = (uint2(_14165 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _14272 = _14270.y;
                    uint _14276 = _14270.x + (_14272 * 1664525u);
                    uint2 _39659 = uint2(_14276, _14272 + (_14276 * 1664525u));
                    uint2 _14289 = _39659 ^ (_39659 >> uint2(16u));
                    uint _14291 = _14289.y;
                    uint _14295 = _14289.x + (_14291 * 1664525u);
                    uint2 _39660 = uint2(_14295, _14291 + (_14295 * 1664525u));
                    uint2 _14308 = _39660 ^ (_39660 >> uint2(16u));
                    uint2 _14322 = (uint2(_14165 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _14324 = _14322.y;
                    uint _14328 = _14322.x + (_14324 * 1664525u);
                    uint2 _39661 = uint2(_14328, _14324 + (_14328 * 1664525u));
                    uint2 _14341 = _39661 ^ (_39661 >> uint2(16u));
                    uint _14343 = _14341.y;
                    uint _14347 = _14341.x + (_14343 * 1664525u);
                    uint2 _39662 = uint2(_14347, _14343 + (_14347 * 1664525u));
                    uint2 _14360 = _39662 ^ (_39662 >> uint2(16u));
                    uint2 _14374 = (uint2(_14165 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _14376 = _14374.y;
                    uint _14380 = _14374.x + (_14376 * 1664525u);
                    uint2 _39663 = uint2(_14380, _14376 + (_14380 * 1664525u));
                    uint2 _14393 = _39663 ^ (_39663 >> uint2(16u));
                    uint _14395 = _14393.y;
                    uint _14399 = _14393.x + (_14395 * 1664525u);
                    uint2 _39664 = uint2(_14399, _14395 + (_14399 * 1664525u));
                    uint2 _14412 = _39664 ^ (_39664 >> uint2(16u));
                    float _14200 = _14173.x;
                    float2 _12006 = (_5118._m0.xy * 0.800000011920928955078125) + float2(71.0);
                    float2 _14432 = fract(_12006);
                    int2 _14435 = int2(floor(_12006));
                    float2 _14443 = (_14432 * _14432) * (float2(3.0) - (_14432 * 2.0));
                    uint2 _14488 = (uint2(_14435) * uint2(1664525u)) + uint2(1013904223u);
                    uint _14490 = _14488.y;
                    uint _14494 = _14488.x + (_14490 * 1664525u);
                    uint2 _39665 = uint2(_14494, _14490 + (_14494 * 1664525u));
                    uint2 _14507 = _39665 ^ (_39665 >> uint2(16u));
                    uint _14509 = _14507.y;
                    uint _14513 = _14507.x + (_14509 * 1664525u);
                    uint2 _39666 = uint2(_14513, _14509 + (_14513 * 1664525u));
                    uint2 _14526 = _39666 ^ (_39666 >> uint2(16u));
                    uint2 _14540 = (uint2(_14435 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _14542 = _14540.y;
                    uint _14546 = _14540.x + (_14542 * 1664525u);
                    uint2 _39667 = uint2(_14546, _14542 + (_14546 * 1664525u));
                    uint2 _14559 = _39667 ^ (_39667 >> uint2(16u));
                    uint _14561 = _14559.y;
                    uint _14565 = _14559.x + (_14561 * 1664525u);
                    uint2 _39668 = uint2(_14565, _14561 + (_14565 * 1664525u));
                    uint2 _14578 = _39668 ^ (_39668 >> uint2(16u));
                    uint2 _14592 = (uint2(_14435 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _14594 = _14592.y;
                    uint _14598 = _14592.x + (_14594 * 1664525u);
                    uint2 _39669 = uint2(_14598, _14594 + (_14598 * 1664525u));
                    uint2 _14611 = _39669 ^ (_39669 >> uint2(16u));
                    uint _14613 = _14611.y;
                    uint _14617 = _14611.x + (_14613 * 1664525u);
                    uint2 _39670 = uint2(_14617, _14613 + (_14617 * 1664525u));
                    uint2 _14630 = _39670 ^ (_39670 >> uint2(16u));
                    uint2 _14644 = (uint2(_14435 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _14646 = _14644.y;
                    uint _14650 = _14644.x + (_14646 * 1664525u);
                    uint2 _39671 = uint2(_14650, _14646 + (_14650 * 1664525u));
                    uint2 _14663 = _39671 ^ (_39671 >> uint2(16u));
                    uint _14665 = _14663.y;
                    uint _14669 = _14663.x + (_14665 * 1664525u);
                    uint2 _39672 = uint2(_14669, _14665 + (_14669 * 1664525u));
                    uint2 _14682 = _39672 ^ (_39672 >> uint2(16u));
                    float _14470 = _14443.x;
                    float2 _12012 = (_5118._m0.xy * 0.12999999523162841796875) + float2(5.0);
                    float2 _14702 = fract(_12012);
                    int2 _14705 = int2(floor(_12012));
                    float2 _14713 = (_14702 * _14702) * (float2(3.0) - (_14702 * 2.0));
                    uint2 _14758 = (uint2(_14705) * uint2(1664525u)) + uint2(1013904223u);
                    uint _14760 = _14758.y;
                    uint _14764 = _14758.x + (_14760 * 1664525u);
                    uint2 _39673 = uint2(_14764, _14760 + (_14764 * 1664525u));
                    uint2 _14777 = _39673 ^ (_39673 >> uint2(16u));
                    uint _14779 = _14777.y;
                    uint _14783 = _14777.x + (_14779 * 1664525u);
                    uint2 _39674 = uint2(_14783, _14779 + (_14783 * 1664525u));
                    uint2 _14796 = _39674 ^ (_39674 >> uint2(16u));
                    uint2 _14810 = (uint2(_14705 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _14812 = _14810.y;
                    uint _14816 = _14810.x + (_14812 * 1664525u);
                    uint2 _39675 = uint2(_14816, _14812 + (_14816 * 1664525u));
                    uint2 _14829 = _39675 ^ (_39675 >> uint2(16u));
                    uint _14831 = _14829.y;
                    uint _14835 = _14829.x + (_14831 * 1664525u);
                    uint2 _39676 = uint2(_14835, _14831 + (_14835 * 1664525u));
                    uint2 _14848 = _39676 ^ (_39676 >> uint2(16u));
                    uint2 _14862 = (uint2(_14705 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _14864 = _14862.y;
                    uint _14868 = _14862.x + (_14864 * 1664525u);
                    uint2 _39677 = uint2(_14868, _14864 + (_14868 * 1664525u));
                    uint2 _14881 = _39677 ^ (_39677 >> uint2(16u));
                    uint _14883 = _14881.y;
                    uint _14887 = _14881.x + (_14883 * 1664525u);
                    uint2 _39678 = uint2(_14887, _14883 + (_14887 * 1664525u));
                    uint2 _14900 = _39678 ^ (_39678 >> uint2(16u));
                    uint2 _14914 = (uint2(_14705 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _14916 = _14914.y;
                    uint _14920 = _14914.x + (_14916 * 1664525u);
                    uint2 _39679 = uint2(_14920, _14916 + (_14920 * 1664525u));
                    uint2 _14933 = _39679 ^ (_39679 >> uint2(16u));
                    uint _14935 = _14933.y;
                    uint _14939 = _14933.x + (_14935 * 1664525u);
                    uint2 _39680 = uint2(_14939, _14935 + (_14939 * 1664525u));
                    uint2 _14952 = _39680 ^ (_39680 >> uint2(16u));
                    float _14740 = _14713.x;
                    float _12029 = ((((1.0 - smoothstep(0.25, 0.64999997615814208984375, abs(_11974))) * (1.0 - smoothstep(3.400000095367431640625, 3.7999999523162841796875, _11854))) * _11977) * _11859) * (smoothstep(0.449999988079071044921875, 0.699999988079071044921875, mix(mix(float((_14526.x ^ _14526.y) >> 8u) * 5.9604644775390625e-08, float((_14578.x ^ _14578.y) >> 8u) * 5.9604644775390625e-08, _14470), mix(float((_14630.x ^ _14630.y) >> 8u) * 5.9604644775390625e-08, float((_14682.x ^ _14682.y) >> 8u) * 5.9604644775390625e-08, _14470), _14443.y)) * smoothstep(0.300000011920928955078125, 0.60000002384185791015625, mix(mix(float((_14796.x ^ _14796.y) >> 8u) * 5.9604644775390625e-08, float((_14848.x ^ _14848.y) >> 8u) * 5.9604644775390625e-08, _14740), mix(float((_14900.x ^ _14900.y) >> 8u) * 5.9604644775390625e-08, float((_14952.x ^ _14952.y) >> 8u) * 5.9604644775390625e-08, _14740), _14713.y)));
                    float3 _12034 = (_13807 * (0.64999997615814208984375 + (0.699999988079071044921875 * dot(_1246.sample(_1246Smplr, float2(_13855.x, _13855.y / _13831), gradient2d(_13818 * _13869, _13820 * _13869)).xyz, float3(0.333000004291534423828125))))) * (1.0 - (0.12999999523162841796875 * (((fast::max(1.0 - smoothstep(0.0, 0.300000011920928955078125, abs(_11974 + 0.75)), 1.0 - smoothstep(0.0, 0.300000011920928955078125, abs(_11974 - 0.75))) * smoothstep(0.25, 0.64999997615814208984375, mix(mix(float((_14256.x ^ _14256.y) >> 8u) * 5.9604644775390625e-08, float((_14308.x ^ _14308.y) >> 8u) * 5.9604644775390625e-08, _14200), mix(float((_14360.x ^ _14360.y) >> 8u) * 5.9604644775390625e-08, float((_14412.x ^ _14412.y) >> 8u) * 5.9604644775390625e-08, _14200), _14173.y))) * _11977) * _11859)));
                    float3 _12041 = mix(_12034, _12034 * float3(0.7200000286102294921875, 0.800000011920928955078125, 0.5), float3(0.60000002384185791015625 * _12029));
                    float3 _12048 = mix(_12041, _12041 * float3(0.7200000286102294921875, 0.800000011920928955078125, 0.5), float3(_11883 * 0.89999997615814208984375));
                    float _12055 = _11748.x;
                    float _12056 = step(0.0, _12055);
                    float _12059 = step(_12055, 1.0);
                    float _12062 = _11748.y;
                    float _12063 = step(0.0, _12062);
                    float _12067 = step(_12062, 1.0);
                    float _12070 = fast::max(_11859 * 0.949999988079071044921875, _11883 * 0.550000011920928955078125) * (((_12056 * _12059) * _12063) * _12067);
                    float3 _38235;
                    float _38236;
                    if ((floor((float(int2(_1246.get_width(), _1246.get_height()).y) / float(int2(_1246.get_width(), _1246.get_height()).x)) + 0.5) > 2.5) && (_11826 > 0.00999999977648258209228515625))
                    {
                        float _12094 = ((mix(mix(_38227, _38229, _11788), mix(_38231, _38233, _11788), _11798) - 128.0) * 0.25) + _11839;
                        float _12097 = fast::max(fwidth(_12094), 0.0199999995529651641845703125);
                        float _12122 = ((((smoothstep(-_12097, _12097, _12094) * smoothstep(0.0199999995529651641845703125, 0.25, _11826)) * _12056) * _12059) * _12063) * _12067;
                        float2 _12126 = (_5118._m0.xy * 0.85000002384185791015625) + float2(0.12999999523162841796875);
                        float2 _14968 = dfdx(_12126);
                        float2 _14970 = dfdy(_12126);
                        float2 _14974 = float2(int2(_1246.get_width(), _1246.get_height()));
                        float _14978 = _14974.x;
                        float _14981 = floor((_14974.y / _14978) + 0.5);
                        float _14997 = (0.5 * exp2(log2(fast::max(fast::max(length(_14968), length(_14970)) * _14978, 1.0)))) / _14978;
                        float2 _15005 = fast::clamp(fract(_12126), float2(_14997), float2(1.0 - _14997));
                        float2 _15019 = float2(1.0, 1.0 / _14981);
                        float2 _12136 = (_11892 * 0.23090000450611114501953125) + float2(0.4099999964237213134765625);
                        float2 _15038 = dfdx(_12136);
                        float2 _15040 = dfdy(_12136);
                        float2 _15044 = float2(int2(_1246.get_width(), _1246.get_height()));
                        float _15048 = _15044.x;
                        float _15051 = floor((_15044.y / _15048) + 0.5);
                        float _15067 = (0.5 * exp2(log2(fast::max(fast::max(length(_15038), length(_15040)) * _15048, 1.0)))) / _15048;
                        float2 _15075 = fast::clamp(fract(_12136), float2(_15067), float2(1.0 - _15067));
                        float2 _15089 = float2(1.0, 1.0 / _15051);
                        _38236 = fast::max(_12070 * (1.0 - _12122), _12122 * 0.9700000286102294921875);
                        _38235 = mix(_12048, (_1246.sample(_1246Smplr, float2(_15005.x, (_15005.y + 2.0) / _14981), gradient2d(_14968 * _15019, _14970 * _15019)).xyz * (0.699999988079071044921875 + (0.60000002384185791015625 * dot(_1246.sample(_1246Smplr, float2(_15075.x, (_15075.y + 2.0) / _15051), gradient2d(_15038 * _15089, _15040 * _15089)).xyz, float3(0.333000004291534423828125))))) / fast::max(_1084._m0.xyz, float3(0.0500000007450580596923828125)), float3(_12122));
                    }
                    else
                    {
                        _38236 = _12070;
                        _38235 = _12048;
                    }
                    float _12165 = _11800.w * 63.75;
                    float2 _12169 = (_5118._m0.xy * 0.699999988079071044921875) + float2(83.0);
                    float2 _15112 = fract(_12169);
                    int2 _15115 = int2(floor(_12169));
                    float2 _15123 = (_15112 * _15112) * (float2(3.0) - (_15112 * 2.0));
                    uint2 _15168 = (uint2(_15115) * uint2(1664525u)) + uint2(1013904223u);
                    uint _15170 = _15168.y;
                    uint _15174 = _15168.x + (_15170 * 1664525u);
                    uint2 _39681 = uint2(_15174, _15170 + (_15174 * 1664525u));
                    uint2 _15187 = _39681 ^ (_39681 >> uint2(16u));
                    uint _15189 = _15187.y;
                    uint _15193 = _15187.x + (_15189 * 1664525u);
                    uint2 _39682 = uint2(_15193, _15189 + (_15193 * 1664525u));
                    uint2 _15206 = _39682 ^ (_39682 >> uint2(16u));
                    uint2 _15220 = (uint2(_15115 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _15222 = _15220.y;
                    uint _15226 = _15220.x + (_15222 * 1664525u);
                    uint2 _39683 = uint2(_15226, _15222 + (_15226 * 1664525u));
                    uint2 _15239 = _39683 ^ (_39683 >> uint2(16u));
                    uint _15241 = _15239.y;
                    uint _15245 = _15239.x + (_15241 * 1664525u);
                    uint2 _39684 = uint2(_15245, _15241 + (_15245 * 1664525u));
                    uint2 _15258 = _39684 ^ (_39684 >> uint2(16u));
                    uint2 _15272 = (uint2(_15115 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _15274 = _15272.y;
                    uint _15278 = _15272.x + (_15274 * 1664525u);
                    uint2 _39685 = uint2(_15278, _15274 + (_15278 * 1664525u));
                    uint2 _15291 = _39685 ^ (_39685 >> uint2(16u));
                    uint _15293 = _15291.y;
                    uint _15297 = _15291.x + (_15293 * 1664525u);
                    uint2 _39686 = uint2(_15297, _15293 + (_15297 * 1664525u));
                    uint2 _15310 = _39686 ^ (_39686 >> uint2(16u));
                    uint2 _15324 = (uint2(_15115 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _15326 = _15324.y;
                    uint _15330 = _15324.x + (_15326 * 1664525u);
                    uint2 _39687 = uint2(_15330, _15326 + (_15330 * 1664525u));
                    uint2 _15343 = _39687 ^ (_39687 >> uint2(16u));
                    uint _15345 = _15343.y;
                    uint _15349 = _15343.x + (_15345 * 1664525u);
                    uint2 _39688 = uint2(_15349, _15345 + (_15349 * 1664525u));
                    uint2 _15362 = _39688 ^ (_39688 >> uint2(16u));
                    float _15150 = _15123.x;
                    float _12172 = (mix(mix(float((_15206.x ^ _15206.y) >> 8u) * 5.9604644775390625e-08, float((_15258.x ^ _15258.y) >> 8u) * 5.9604644775390625e-08, _15150), mix(float((_15310.x ^ _15310.y) >> 8u) * 5.9604644775390625e-08, float((_15362.x ^ _15362.y) >> 8u) * 5.9604644775390625e-08, _15150), _15123.y) - 0.5) * 1.60000002384185791015625;
                    float _12183 = (1.0 - smoothstep(1.0 + _12172, 3.0 + _12172, _12165)) * (1.0 - step(60.0, _12165));
                    float3 _12195 = fast::normalize(_5118._m1);
                    float2 _12199 = (_5118._m0.xy * 0.60000002384185791015625) + float2(23.0);
                    float2 _15382 = fract(_12199);
                    int2 _15385 = int2(floor(_12199));
                    float2 _15393 = (_15382 * _15382) * (float2(3.0) - (_15382 * 2.0));
                    uint2 _15438 = (uint2(_15385) * uint2(1664525u)) + uint2(1013904223u);
                    uint _15440 = _15438.y;
                    uint _15444 = _15438.x + (_15440 * 1664525u);
                    uint2 _39689 = uint2(_15444, _15440 + (_15444 * 1664525u));
                    uint2 _15457 = _39689 ^ (_39689 >> uint2(16u));
                    uint _15459 = _15457.y;
                    uint _15463 = _15457.x + (_15459 * 1664525u);
                    uint2 _39690 = uint2(_15463, _15459 + (_15463 * 1664525u));
                    uint2 _15476 = _39690 ^ (_39690 >> uint2(16u));
                    uint2 _15490 = (uint2(_15385 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _15492 = _15490.y;
                    uint _15496 = _15490.x + (_15492 * 1664525u);
                    uint2 _39691 = uint2(_15496, _15492 + (_15496 * 1664525u));
                    uint2 _15509 = _39691 ^ (_39691 >> uint2(16u));
                    uint _15511 = _15509.y;
                    uint _15515 = _15509.x + (_15511 * 1664525u);
                    uint2 _39692 = uint2(_15515, _15511 + (_15515 * 1664525u));
                    uint2 _15528 = _39692 ^ (_39692 >> uint2(16u));
                    uint2 _15542 = (uint2(_15385 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _15544 = _15542.y;
                    uint _15548 = _15542.x + (_15544 * 1664525u);
                    uint2 _39693 = uint2(_15548, _15544 + (_15548 * 1664525u));
                    uint2 _15561 = _39693 ^ (_39693 >> uint2(16u));
                    uint _15563 = _15561.y;
                    uint _15567 = _15561.x + (_15563 * 1664525u);
                    uint2 _39694 = uint2(_15567, _15563 + (_15567 * 1664525u));
                    uint2 _15580 = _39694 ^ (_39694 >> uint2(16u));
                    uint2 _15594 = (uint2(_15385 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _15596 = _15594.y;
                    uint _15600 = _15594.x + (_15596 * 1664525u);
                    uint2 _39695 = uint2(_15600, _15596 + (_15600 * 1664525u));
                    uint2 _15613 = _39695 ^ (_39695 >> uint2(16u));
                    uint _15615 = _15613.y;
                    uint _15619 = _15613.x + (_15615 * 1664525u);
                    uint2 _39696 = uint2(_15619, _15615 + (_15619 * 1664525u));
                    uint2 _15632 = _39696 ^ (_39696 >> uint2(16u));
                    float _15420 = _15393.x;
                    float2 _12206 = (_5118._m0.xy * 2.7000000476837158203125) + float2(5.0);
                    float2 _15652 = fract(_12206);
                    int2 _15655 = int2(floor(_12206));
                    float2 _15663 = (_15652 * _15652) * (float2(3.0) - (_15652 * 2.0));
                    uint2 _15708 = (uint2(_15655) * uint2(1664525u)) + uint2(1013904223u);
                    uint _15710 = _15708.y;
                    uint _15714 = _15708.x + (_15710 * 1664525u);
                    uint2 _39697 = uint2(_15714, _15710 + (_15714 * 1664525u));
                    uint2 _15727 = _39697 ^ (_39697 >> uint2(16u));
                    uint _15729 = _15727.y;
                    uint _15733 = _15727.x + (_15729 * 1664525u);
                    uint2 _39698 = uint2(_15733, _15729 + (_15733 * 1664525u));
                    uint2 _15746 = _39698 ^ (_39698 >> uint2(16u));
                    uint2 _15760 = (uint2(_15655 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _15762 = _15760.y;
                    uint _15766 = _15760.x + (_15762 * 1664525u);
                    uint2 _39699 = uint2(_15766, _15762 + (_15766 * 1664525u));
                    uint2 _15779 = _39699 ^ (_39699 >> uint2(16u));
                    uint _15781 = _15779.y;
                    uint _15785 = _15779.x + (_15781 * 1664525u);
                    uint2 _39700 = uint2(_15785, _15781 + (_15785 * 1664525u));
                    uint2 _15798 = _39700 ^ (_39700 >> uint2(16u));
                    uint2 _15812 = (uint2(_15655 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _15814 = _15812.y;
                    uint _15818 = _15812.x + (_15814 * 1664525u);
                    uint2 _39701 = uint2(_15818, _15814 + (_15818 * 1664525u));
                    uint2 _15831 = _39701 ^ (_39701 >> uint2(16u));
                    uint _15833 = _15831.y;
                    uint _15837 = _15831.x + (_15833 * 1664525u);
                    uint2 _39702 = uint2(_15837, _15833 + (_15837 * 1664525u));
                    uint2 _15850 = _39702 ^ (_39702 >> uint2(16u));
                    uint2 _15864 = (uint2(_15655 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _15866 = _15864.y;
                    uint _15870 = _15864.x + (_15866 * 1664525u);
                    uint2 _39703 = uint2(_15870, _15866 + (_15870 * 1664525u));
                    uint2 _15883 = _39703 ^ (_39703 >> uint2(16u));
                    uint _15885 = _15883.y;
                    uint _15889 = _15883.x + (_15885 * 1664525u);
                    uint2 _39704 = uint2(_15889, _15885 + (_15889 * 1664525u));
                    uint2 _15902 = _39704 ^ (_39704 >> uint2(16u));
                    float _15690 = _15663.x;
                    float2 _12214 = (_5118._m0.xy * 9.0) + float2(71.0);
                    float2 _15922 = fract(_12214);
                    int2 _15925 = int2(floor(_12214));
                    float2 _15933 = (_15922 * _15922) * (float2(3.0) - (_15922 * 2.0));
                    uint2 _15978 = (uint2(_15925) * uint2(1664525u)) + uint2(1013904223u);
                    uint _15980 = _15978.y;
                    uint _15984 = _15978.x + (_15980 * 1664525u);
                    uint2 _39705 = uint2(_15984, _15980 + (_15984 * 1664525u));
                    uint2 _15997 = _39705 ^ (_39705 >> uint2(16u));
                    uint _15999 = _15997.y;
                    uint _16003 = _15997.x + (_15999 * 1664525u);
                    uint2 _39706 = uint2(_16003, _15999 + (_16003 * 1664525u));
                    uint2 _16016 = _39706 ^ (_39706 >> uint2(16u));
                    uint2 _16030 = (uint2(_15925 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _16032 = _16030.y;
                    uint _16036 = _16030.x + (_16032 * 1664525u);
                    uint2 _39707 = uint2(_16036, _16032 + (_16036 * 1664525u));
                    uint2 _16049 = _39707 ^ (_39707 >> uint2(16u));
                    uint _16051 = _16049.y;
                    uint _16055 = _16049.x + (_16051 * 1664525u);
                    uint2 _39708 = uint2(_16055, _16051 + (_16055 * 1664525u));
                    uint2 _16068 = _39708 ^ (_39708 >> uint2(16u));
                    uint2 _16082 = (uint2(_15925 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _16084 = _16082.y;
                    uint _16088 = _16082.x + (_16084 * 1664525u);
                    uint2 _39709 = uint2(_16088, _16084 + (_16088 * 1664525u));
                    uint2 _16101 = _39709 ^ (_39709 >> uint2(16u));
                    uint _16103 = _16101.y;
                    uint _16107 = _16101.x + (_16103 * 1664525u);
                    uint2 _39710 = uint2(_16107, _16103 + (_16107 * 1664525u));
                    uint2 _16120 = _39710 ^ (_39710 >> uint2(16u));
                    uint2 _16134 = (uint2(_15925 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _16136 = _16134.y;
                    uint _16140 = _16134.x + (_16136 * 1664525u);
                    uint2 _39711 = uint2(_16140, _16136 + (_16140 * 1664525u));
                    uint2 _16153 = _39711 ^ (_39711 >> uint2(16u));
                    uint _16155 = _16153.y;
                    uint _16159 = _16153.x + (_16155 * 1664525u);
                    uint2 _39712 = uint2(_16159, _16155 + (_16159 * 1664525u));
                    uint2 _16172 = _39712 ^ (_39712 >> uint2(16u));
                    float _15960 = _15933.x;
                    float _12218 = (((mix(mix(float((_15476.x ^ _15476.y) >> 8u) * 5.9604644775390625e-08, float((_15528.x ^ _15528.y) >> 8u) * 5.9604644775390625e-08, _15420), mix(float((_15580.x ^ _15580.y) >> 8u) * 5.9604644775390625e-08, float((_15632.x ^ _15632.y) >> 8u) * 5.9604644775390625e-08, _15420), _15393.y) - 0.5) * 0.0500000007450580596923828125) + ((mix(mix(float((_15746.x ^ _15746.y) >> 8u) * 5.9604644775390625e-08, float((_15798.x ^ _15798.y) >> 8u) * 5.9604644775390625e-08, _15690), mix(float((_15850.x ^ _15850.y) >> 8u) * 5.9604644775390625e-08, float((_15902.x ^ _15902.y) >> 8u) * 5.9604644775390625e-08, _15690), _15663.y) - 0.5) * 0.039999999105930328369140625)) + ((mix(mix(float((_16016.x ^ _16016.y) >> 8u) * 5.9604644775390625e-08, float((_16068.x ^ _16068.y) >> 8u) * 5.9604644775390625e-08, _15960), mix(float((_16120.x ^ _16120.y) >> 8u) * 5.9604644775390625e-08, float((_16172.x ^ _16172.y) >> 8u) * 5.9604644775390625e-08, _15960), _15933.y) - 0.5) * 0.02999999932944774627685546875);
                    float _12221 = _12195.z;
                    float _12224 = smoothstep(0.819999992847442626953125, 0.699999988079071044921875, _12221 + fast::clamp(_12218, -0.0350000001490116119384765625, 0.0350000001490116119384765625));
                    float2 _12228 = powr(abs(_12195.xy), float2(4.0));
                    float2 _12237 = _12228 / float2((_12228.x + _12228.y) + 9.9999997473787516355514526367188e-05);
                    float _12243 = _12237.x;
                    float _12244 = mix(_5118._m0.y, _5118._m0.x, _12243);
                    float2 _12255 = float2(_5118._m0.xz);
                    float2 _12256 = _12255 * 0.20000000298023223876953125;
                    float2 _16188 = dfdx(_12256);
                    float2 _16190 = dfdy(_12256);
                    float2 _16194 = float2(int2(_1246.get_width(), _1246.get_height()));
                    float _16198 = _16194.x;
                    float _16201 = floor((_16194.y / _16198) + 0.5);
                    float _16217 = (0.5 * exp2(log2(fast::max(fast::max(length(_16188), length(_16190)) * _16198, 1.0)))) / _16198;
                    float2 _16225 = fast::clamp(fract(_12256), float2(_16217), float2(1.0 - _16217));
                    float2 _16239 = float2(1.0, 1.0 / _16201);
                    float2 _12262 = float2(_5118._m0.yz);
                    float2 _12263 = _12262 * 0.20000000298023223876953125;
                    float2 _16258 = dfdx(_12263);
                    float2 _16260 = dfdy(_12263);
                    float2 _16264 = float2(int2(_1246.get_width(), _1246.get_height()));
                    float _16268 = _16264.x;
                    float _16271 = floor((_16264.y / _16268) + 0.5);
                    float _16287 = (0.5 * exp2(log2(fast::max(fast::max(length(_16258), length(_16260)) * _16268, 1.0)))) / _16268;
                    float2 _16295 = fast::clamp(fract(_12263), float2(_16287), float2(1.0 - _16287));
                    float2 _16309 = float2(1.0, 1.0 / _16271);
                    float3 _12267 = float3(_12243);
                    float2 _12270 = _5118._m0.xy * 0.20000000298023223876953125;
                    float2 _16328 = dfdx(_12270);
                    float2 _16330 = dfdy(_12270);
                    float2 _16334 = float2(int2(_1246.get_width(), _1246.get_height()));
                    float _16338 = _16334.x;
                    float _16341 = floor((_16334.y / _16338) + 0.5);
                    float _16357 = (0.5 * exp2(log2(fast::max(fast::max(length(_16328), length(_16330)) * _16338, 1.0)))) / _16338;
                    float2 _16365 = fast::clamp(fract(_12270), float2(_16357), float2(1.0 - _16357));
                    float2 _16379 = float2(1.0, 1.0 / _16341);
                    float3 _12273 = float3(smoothstep(0.5, 0.800000011920928955078125, _12221));
                    float2 _12282 = (_12255 * 0.0430000014603137969970703125) + float2(0.37000000476837158203125);
                    float2 _16398 = dfdx(_12282);
                    float2 _16400 = dfdy(_12282);
                    float2 _16404 = float2(int2(_1246.get_width(), _1246.get_height()));
                    float _16408 = _16404.x;
                    float _16411 = floor((_16404.y / _16408) + 0.5);
                    float _16427 = (0.5 * exp2(log2(fast::max(fast::max(length(_16398), length(_16400)) * _16408, 1.0)))) / _16408;
                    float2 _16435 = fast::clamp(fract(_12282), float2(_16427), float2(1.0 - _16427));
                    float2 _16449 = float2(1.0, 1.0 / _16411);
                    float2 _12291 = (_12262 * 0.0430000014603137969970703125) + float2(0.37000000476837158203125);
                    float2 _16468 = dfdx(_12291);
                    float2 _16470 = dfdy(_12291);
                    float2 _16474 = float2(int2(_1246.get_width(), _1246.get_height()));
                    float _16478 = _16474.x;
                    float _16481 = floor((_16474.y / _16478) + 0.5);
                    float _16497 = (0.5 * exp2(log2(fast::max(fast::max(length(_16468), length(_16470)) * _16478, 1.0)))) / _16478;
                    float2 _16505 = fast::clamp(fract(_12291), float2(_16497), float2(1.0 - _16497));
                    float2 _16519 = float2(1.0, 1.0 / _16481);
                    float2 _12300 = (_5118._m0.xy * 0.0430000014603137969970703125) + float2(0.37000000476837158203125);
                    float2 _16538 = dfdx(_12300);
                    float2 _16540 = dfdy(_12300);
                    float2 _16544 = float2(int2(_1246.get_width(), _1246.get_height()));
                    float _16548 = _16544.x;
                    float _16551 = floor((_16544.y / _16548) + 0.5);
                    float _16567 = (0.5 * exp2(log2(fast::max(fast::max(length(_16538), length(_16540)) * _16548, 1.0)))) / _16548;
                    float2 _16575 = fast::clamp(fract(_12300), float2(_16567), float2(1.0 - _16567));
                    float2 _16589 = float2(1.0, 1.0 / _16551);
                    float2 _12308 = (_5118._m0.xy * 0.3499999940395355224609375) + float2(61.0);
                    float2 _16612 = fract(_12308);
                    int2 _16615 = int2(floor(_12308));
                    float2 _16623 = (_16612 * _16612) * (float2(3.0) - (_16612 * 2.0));
                    uint2 _16668 = (uint2(_16615) * uint2(1664525u)) + uint2(1013904223u);
                    uint _16670 = _16668.y;
                    uint _16674 = _16668.x + (_16670 * 1664525u);
                    uint2 _39713 = uint2(_16674, _16670 + (_16674 * 1664525u));
                    uint2 _16687 = _39713 ^ (_39713 >> uint2(16u));
                    uint _16689 = _16687.y;
                    uint _16693 = _16687.x + (_16689 * 1664525u);
                    uint2 _39714 = uint2(_16693, _16689 + (_16693 * 1664525u));
                    uint2 _16706 = _39714 ^ (_39714 >> uint2(16u));
                    uint2 _16720 = (uint2(_16615 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _16722 = _16720.y;
                    uint _16726 = _16720.x + (_16722 * 1664525u);
                    uint2 _39715 = uint2(_16726, _16722 + (_16726 * 1664525u));
                    uint2 _16739 = _39715 ^ (_39715 >> uint2(16u));
                    uint _16741 = _16739.y;
                    uint _16745 = _16739.x + (_16741 * 1664525u);
                    uint2 _39716 = uint2(_16745, _16741 + (_16745 * 1664525u));
                    uint2 _16758 = _39716 ^ (_39716 >> uint2(16u));
                    uint2 _16772 = (uint2(_16615 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _16774 = _16772.y;
                    uint _16778 = _16772.x + (_16774 * 1664525u);
                    uint2 _39717 = uint2(_16778, _16774 + (_16778 * 1664525u));
                    uint2 _16791 = _39717 ^ (_39717 >> uint2(16u));
                    uint _16793 = _16791.y;
                    uint _16797 = _16791.x + (_16793 * 1664525u);
                    uint2 _39718 = uint2(_16797, _16793 + (_16797 * 1664525u));
                    uint2 _16810 = _39718 ^ (_39718 >> uint2(16u));
                    uint2 _16824 = (uint2(_16615 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _16826 = _16824.y;
                    uint _16830 = _16824.x + (_16826 * 1664525u);
                    uint2 _39719 = uint2(_16830, _16826 + (_16830 * 1664525u));
                    uint2 _16843 = _39719 ^ (_39719 >> uint2(16u));
                    uint _16845 = _16843.y;
                    uint _16849 = _16843.x + (_16845 * 1664525u);
                    uint2 _39720 = uint2(_16849, _16845 + (_16849 * 1664525u));
                    uint2 _16862 = _39720 ^ (_39720 >> uint2(16u));
                    float _16650 = _16623.x;
                    float2 _12321 = (float2(_5118._m0.x + _5118._m0.y, _5118._m0.z) * 0.89999997615814208984375) + float2(37.0);
                    float2 _16882 = fract(_12321);
                    int2 _16885 = int2(floor(_12321));
                    float2 _16893 = (_16882 * _16882) * (float2(3.0) - (_16882 * 2.0));
                    uint2 _16938 = (uint2(_16885) * uint2(1664525u)) + uint2(1013904223u);
                    uint _16940 = _16938.y;
                    uint _16944 = _16938.x + (_16940 * 1664525u);
                    uint2 _39721 = uint2(_16944, _16940 + (_16944 * 1664525u));
                    uint2 _16957 = _39721 ^ (_39721 >> uint2(16u));
                    uint _16959 = _16957.y;
                    uint _16963 = _16957.x + (_16959 * 1664525u);
                    uint2 _39722 = uint2(_16963, _16959 + (_16963 * 1664525u));
                    uint2 _16976 = _39722 ^ (_39722 >> uint2(16u));
                    uint2 _16990 = (uint2(_16885 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _16992 = _16990.y;
                    uint _16996 = _16990.x + (_16992 * 1664525u);
                    uint2 _39723 = uint2(_16996, _16992 + (_16996 * 1664525u));
                    uint2 _17009 = _39723 ^ (_39723 >> uint2(16u));
                    uint _17011 = _17009.y;
                    uint _17015 = _17009.x + (_17011 * 1664525u);
                    uint2 _39724 = uint2(_17015, _17011 + (_17015 * 1664525u));
                    uint2 _17028 = _39724 ^ (_39724 >> uint2(16u));
                    uint2 _17042 = (uint2(_16885 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _17044 = _17042.y;
                    uint _17048 = _17042.x + (_17044 * 1664525u);
                    uint2 _39725 = uint2(_17048, _17044 + (_17048 * 1664525u));
                    uint2 _17061 = _39725 ^ (_39725 >> uint2(16u));
                    uint _17063 = _17061.y;
                    uint _17067 = _17061.x + (_17063 * 1664525u);
                    uint2 _39726 = uint2(_17067, _17063 + (_17067 * 1664525u));
                    uint2 _17080 = _39726 ^ (_39726 >> uint2(16u));
                    uint2 _17094 = (uint2(_16885 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _17096 = _17094.y;
                    uint _17100 = _17094.x + (_17096 * 1664525u);
                    uint2 _39727 = uint2(_17100, _17096 + (_17100 * 1664525u));
                    uint2 _17113 = _39727 ^ (_39727 >> uint2(16u));
                    uint _17115 = _17113.y;
                    uint _17119 = _17113.x + (_17115 * 1664525u);
                    uint2 _39728 = uint2(_17119, _17115 + (_17119 * 1664525u));
                    uint2 _17132 = _39728 ^ (_39728 >> uint2(16u));
                    float _16920 = _16893.x;
                    float2 _12344 = float2(_12244 * 0.17000000178813934326171875, _5118._m0.z * 0.0500000007450580596923828125) + float2(13.0);
                    float2 _17152 = fract(_12344);
                    int2 _17155 = int2(floor(_12344));
                    float2 _17163 = (_17152 * _17152) * (float2(3.0) - (_17152 * 2.0));
                    uint2 _17208 = (uint2(_17155) * uint2(1664525u)) + uint2(1013904223u);
                    uint _17210 = _17208.y;
                    uint _17214 = _17208.x + (_17210 * 1664525u);
                    uint2 _39729 = uint2(_17214, _17210 + (_17214 * 1664525u));
                    uint2 _17227 = _39729 ^ (_39729 >> uint2(16u));
                    uint _17229 = _17227.y;
                    uint _17233 = _17227.x + (_17229 * 1664525u);
                    uint2 _39730 = uint2(_17233, _17229 + (_17233 * 1664525u));
                    uint2 _17246 = _39730 ^ (_39730 >> uint2(16u));
                    uint2 _17260 = (uint2(_17155 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _17262 = _17260.y;
                    uint _17266 = _17260.x + (_17262 * 1664525u);
                    uint2 _39731 = uint2(_17266, _17262 + (_17266 * 1664525u));
                    uint2 _17279 = _39731 ^ (_39731 >> uint2(16u));
                    uint _17281 = _17279.y;
                    uint _17285 = _17279.x + (_17281 * 1664525u);
                    uint2 _39732 = uint2(_17285, _17281 + (_17285 * 1664525u));
                    uint2 _17298 = _39732 ^ (_39732 >> uint2(16u));
                    uint2 _17312 = (uint2(_17155 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _17314 = _17312.y;
                    uint _17318 = _17312.x + (_17314 * 1664525u);
                    uint2 _39733 = uint2(_17318, _17314 + (_17318 * 1664525u));
                    uint2 _17331 = _39733 ^ (_39733 >> uint2(16u));
                    uint _17333 = _17331.y;
                    uint _17337 = _17331.x + (_17333 * 1664525u);
                    uint2 _39734 = uint2(_17337, _17333 + (_17337 * 1664525u));
                    uint2 _17350 = _39734 ^ (_39734 >> uint2(16u));
                    uint2 _17364 = (uint2(_17155 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _17366 = _17364.y;
                    uint _17370 = _17364.x + (_17366 * 1664525u);
                    uint2 _39735 = uint2(_17370, _17366 + (_17370 * 1664525u));
                    uint2 _17383 = _39735 ^ (_39735 >> uint2(16u));
                    uint _17385 = _17383.y;
                    uint _17389 = _17383.x + (_17385 * 1664525u);
                    uint2 _39736 = uint2(_17389, _17385 + (_17389 * 1664525u));
                    uint2 _17402 = _39736 ^ (_39736 >> uint2(16u));
                    float _17190 = _17163.x;
                    float2 _12355 = float2(_12244 * 0.300000011920928955078125, 3.0);
                    float2 _17422 = fract(_12355);
                    int2 _17425 = int2(floor(_12355));
                    float2 _17433 = (_17422 * _17422) * (float2(3.0) - (_17422 * 2.0));
                    uint2 _17478 = (uint2(_17425) * uint2(1664525u)) + uint2(1013904223u);
                    uint _17480 = _17478.y;
                    uint _17484 = _17478.x + (_17480 * 1664525u);
                    uint2 _39737 = uint2(_17484, _17480 + (_17484 * 1664525u));
                    uint2 _17497 = _39737 ^ (_39737 >> uint2(16u));
                    uint _17499 = _17497.y;
                    uint _17503 = _17497.x + (_17499 * 1664525u);
                    uint2 _39738 = uint2(_17503, _17499 + (_17503 * 1664525u));
                    uint2 _17516 = _39738 ^ (_39738 >> uint2(16u));
                    uint2 _17530 = (uint2(_17425 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _17532 = _17530.y;
                    uint _17536 = _17530.x + (_17532 * 1664525u);
                    uint2 _39739 = uint2(_17536, _17532 + (_17536 * 1664525u));
                    uint2 _17549 = _39739 ^ (_39739 >> uint2(16u));
                    uint _17551 = _17549.y;
                    uint _17555 = _17549.x + (_17551 * 1664525u);
                    uint2 _39740 = uint2(_17555, _17551 + (_17555 * 1664525u));
                    uint2 _17568 = _39740 ^ (_39740 >> uint2(16u));
                    uint2 _17582 = (uint2(_17425 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _17584 = _17582.y;
                    uint _17588 = _17582.x + (_17584 * 1664525u);
                    uint2 _39741 = uint2(_17588, _17584 + (_17588 * 1664525u));
                    uint2 _17601 = _39741 ^ (_39741 >> uint2(16u));
                    uint _17603 = _17601.y;
                    uint _17607 = _17601.x + (_17603 * 1664525u);
                    uint2 _39742 = uint2(_17607, _17603 + (_17607 * 1664525u));
                    uint2 _17620 = _39742 ^ (_39742 >> uint2(16u));
                    uint2 _17634 = (uint2(_17425 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _17636 = _17634.y;
                    uint _17640 = _17634.x + (_17636 * 1664525u);
                    uint2 _39743 = uint2(_17640, _17636 + (_17640 * 1664525u));
                    uint2 _17653 = _39743 ^ (_39743 >> uint2(16u));
                    uint _17655 = _17653.y;
                    uint _17659 = _17653.x + (_17655 * 1664525u);
                    uint2 _39744 = uint2(_17659, _17655 + (_17659 * 1664525u));
                    uint2 _17672 = _39744 ^ (_39744 >> uint2(16u));
                    float _17460 = _17433.x;
                    float _12359 = fract(((_5118._m0.z * 0.20000000298023223876953125) + (2.0 * mix(mix(float((_17246.x ^ _17246.y) >> 8u) * 5.9604644775390625e-08, float((_17298.x ^ _17298.y) >> 8u) * 5.9604644775390625e-08, _17190), mix(float((_17350.x ^ _17350.y) >> 8u) * 5.9604644775390625e-08, float((_17402.x ^ _17402.y) >> 8u) * 5.9604644775390625e-08, _17190), _17163.y))) + (0.5 * mix(mix(float((_17516.x ^ _17516.y) >> 8u) * 5.9604644775390625e-08, float((_17568.x ^ _17568.y) >> 8u) * 5.9604644775390625e-08, _17460), mix(float((_17620.x ^ _17620.y) >> 8u) * 5.9604644775390625e-08, float((_17672.x ^ _17672.y) >> 8u) * 5.9604644775390625e-08, _17460), _17433.y)));
                    float2 _12368 = float2(_12244 * 0.3300000131130218505859375, _5118._m0.z * 0.2700000107288360595703125) + float2(29.0);
                    float2 _17692 = fract(_12368);
                    int2 _17695 = int2(floor(_12368));
                    float2 _17703 = (_17692 * _17692) * (float2(3.0) - (_17692 * 2.0));
                    uint2 _17748 = (uint2(_17695) * uint2(1664525u)) + uint2(1013904223u);
                    uint _17750 = _17748.y;
                    uint _17754 = _17748.x + (_17750 * 1664525u);
                    uint2 _39745 = uint2(_17754, _17750 + (_17754 * 1664525u));
                    uint2 _17767 = _39745 ^ (_39745 >> uint2(16u));
                    uint _17769 = _17767.y;
                    uint _17773 = _17767.x + (_17769 * 1664525u);
                    uint2 _39746 = uint2(_17773, _17769 + (_17773 * 1664525u));
                    uint2 _17786 = _39746 ^ (_39746 >> uint2(16u));
                    uint2 _17800 = (uint2(_17695 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _17802 = _17800.y;
                    uint _17806 = _17800.x + (_17802 * 1664525u);
                    uint2 _39747 = uint2(_17806, _17802 + (_17806 * 1664525u));
                    uint2 _17819 = _39747 ^ (_39747 >> uint2(16u));
                    uint _17821 = _17819.y;
                    uint _17825 = _17819.x + (_17821 * 1664525u);
                    uint2 _39748 = uint2(_17825, _17821 + (_17825 * 1664525u));
                    uint2 _17838 = _39748 ^ (_39748 >> uint2(16u));
                    uint2 _17852 = (uint2(_17695 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _17854 = _17852.y;
                    uint _17858 = _17852.x + (_17854 * 1664525u);
                    uint2 _39749 = uint2(_17858, _17854 + (_17858 * 1664525u));
                    uint2 _17871 = _39749 ^ (_39749 >> uint2(16u));
                    uint _17873 = _17871.y;
                    uint _17877 = _17871.x + (_17873 * 1664525u);
                    uint2 _39750 = uint2(_17877, _17873 + (_17877 * 1664525u));
                    uint2 _17890 = _39750 ^ (_39750 >> uint2(16u));
                    uint2 _17904 = (uint2(_17695 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _17906 = _17904.y;
                    uint _17910 = _17904.x + (_17906 * 1664525u);
                    uint2 _39751 = uint2(_17910, _17906 + (_17910 * 1664525u));
                    uint2 _17923 = _39751 ^ (_39751 >> uint2(16u));
                    uint _17925 = _17923.y;
                    uint _17929 = _17923.x + (_17925 * 1664525u);
                    uint2 _39752 = uint2(_17929, _17925 + (_17929 * 1664525u));
                    uint2 _17942 = _39752 ^ (_39752 >> uint2(16u));
                    float _17730 = _17703.x;
                    float2 _12396 = float2((_12244 * 0.800000011920928955078125) + (0.300000011920928955078125 * _5118._m0.z), _5118._m0.z * 0.3499999940395355224609375) + float2(91.0);
                    float2 _17962 = fract(_12396);
                    int2 _17965 = int2(floor(_12396));
                    float2 _17973 = (_17962 * _17962) * (float2(3.0) - (_17962 * 2.0));
                    uint2 _18018 = (uint2(_17965) * uint2(1664525u)) + uint2(1013904223u);
                    uint _18020 = _18018.y;
                    uint _18024 = _18018.x + (_18020 * 1664525u);
                    uint2 _39753 = uint2(_18024, _18020 + (_18024 * 1664525u));
                    uint2 _18037 = _39753 ^ (_39753 >> uint2(16u));
                    uint _18039 = _18037.y;
                    uint _18043 = _18037.x + (_18039 * 1664525u);
                    uint2 _39754 = uint2(_18043, _18039 + (_18043 * 1664525u));
                    uint2 _18056 = _39754 ^ (_39754 >> uint2(16u));
                    uint2 _18070 = (uint2(_17965 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _18072 = _18070.y;
                    uint _18076 = _18070.x + (_18072 * 1664525u);
                    uint2 _39755 = uint2(_18076, _18072 + (_18076 * 1664525u));
                    uint2 _18089 = _39755 ^ (_39755 >> uint2(16u));
                    uint _18091 = _18089.y;
                    uint _18095 = _18089.x + (_18091 * 1664525u);
                    uint2 _39756 = uint2(_18095, _18091 + (_18095 * 1664525u));
                    uint2 _18108 = _39756 ^ (_39756 >> uint2(16u));
                    uint2 _18122 = (uint2(_17965 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _18124 = _18122.y;
                    uint _18128 = _18122.x + (_18124 * 1664525u);
                    uint2 _39757 = uint2(_18128, _18124 + (_18128 * 1664525u));
                    uint2 _18141 = _39757 ^ (_39757 >> uint2(16u));
                    uint _18143 = _18141.y;
                    uint _18147 = _18141.x + (_18143 * 1664525u);
                    uint2 _39758 = uint2(_18147, _18143 + (_18147 * 1664525u));
                    uint2 _18160 = _39758 ^ (_39758 >> uint2(16u));
                    uint2 _18174 = (uint2(_17965 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _18176 = _18174.y;
                    uint _18180 = _18174.x + (_18176 * 1664525u);
                    uint2 _39759 = uint2(_18180, _18176 + (_18180 * 1664525u));
                    uint2 _18193 = _39759 ^ (_39759 >> uint2(16u));
                    uint _18195 = _18193.y;
                    uint _18199 = _18193.x + (_18195 * 1664525u);
                    uint2 _39760 = uint2(_18199, _18195 + (_18199 * 1664525u));
                    uint2 _18212 = _39760 ^ (_39760 >> uint2(16u));
                    float _18000 = _17973.x;
                    float2 _12410 = float2(_12244 * 2.099999904632568359375, _5118._m0.z * 1.2999999523162841796875) + float2(47.0);
                    float2 _18232 = fract(_12410);
                    int2 _18235 = int2(floor(_12410));
                    float2 _18243 = (_18232 * _18232) * (float2(3.0) - (_18232 * 2.0));
                    uint2 _18288 = (uint2(_18235) * uint2(1664525u)) + uint2(1013904223u);
                    uint _18290 = _18288.y;
                    uint _18294 = _18288.x + (_18290 * 1664525u);
                    uint2 _39761 = uint2(_18294, _18290 + (_18294 * 1664525u));
                    uint2 _18307 = _39761 ^ (_39761 >> uint2(16u));
                    uint _18309 = _18307.y;
                    uint _18313 = _18307.x + (_18309 * 1664525u);
                    uint2 _39762 = uint2(_18313, _18309 + (_18313 * 1664525u));
                    uint2 _18326 = _39762 ^ (_39762 >> uint2(16u));
                    uint2 _18340 = (uint2(_18235 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _18342 = _18340.y;
                    uint _18346 = _18340.x + (_18342 * 1664525u);
                    uint2 _39763 = uint2(_18346, _18342 + (_18346 * 1664525u));
                    uint2 _18359 = _39763 ^ (_39763 >> uint2(16u));
                    uint _18361 = _18359.y;
                    uint _18365 = _18359.x + (_18361 * 1664525u);
                    uint2 _39764 = uint2(_18365, _18361 + (_18365 * 1664525u));
                    uint2 _18378 = _39764 ^ (_39764 >> uint2(16u));
                    uint2 _18392 = (uint2(_18235 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _18394 = _18392.y;
                    uint _18398 = _18392.x + (_18394 * 1664525u);
                    uint2 _39765 = uint2(_18398, _18394 + (_18398 * 1664525u));
                    uint2 _18411 = _39765 ^ (_39765 >> uint2(16u));
                    uint _18413 = _18411.y;
                    uint _18417 = _18411.x + (_18413 * 1664525u);
                    uint2 _39766 = uint2(_18417, _18413 + (_18417 * 1664525u));
                    uint2 _18430 = _39766 ^ (_39766 >> uint2(16u));
                    uint2 _18444 = (uint2(_18235 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _18446 = _18444.y;
                    uint _18450 = _18444.x + (_18446 * 1664525u);
                    uint2 _39767 = uint2(_18450, _18446 + (_18450 * 1664525u));
                    uint2 _18463 = _39767 ^ (_39767 >> uint2(16u));
                    uint _18465 = _18463.y;
                    uint _18469 = _18463.x + (_18465 * 1664525u);
                    uint2 _39768 = uint2(_18469, _18465 + (_18469 * 1664525u));
                    uint2 _18482 = _39768 ^ (_39768 >> uint2(16u));
                    float _18270 = _18243.x;
                    float3 _12420 = ((float3(0.62000000476837158203125, 0.569999992847442626953125, 0.5) * (0.300000011920928955078125 + (1.5 * dot(mix(mix(_1246.sample(_1246Smplr, float2(_16225.x, (_16225.y + 1.0) / _16201), gradient2d(_16188 * _16239, _16190 * _16239)).xyz, _1246.sample(_1246Smplr, float2(_16295.x, (_16295.y + 1.0) / _16271), gradient2d(_16258 * _16309, _16260 * _16309)).xyz, _12267), _1246.sample(_1246Smplr, float2(_16365.x, (_16365.y + 1.0) / _16341), gradient2d(_16328 * _16379, _16330 * _16379)).xyz, _12273), float3(0.333000004291534423828125))))) * (0.64999997615814208984375 + (0.699999988079071044921875 * dot(mix(mix(_1246.sample(_1246Smplr, float2(_16435.x, (_16435.y + 1.0) / _16411), gradient2d(_16398 * _16449, _16400 * _16449)).xyz, _1246.sample(_1246Smplr, float2(_16505.x, (_16505.y + 1.0) / _16481), gradient2d(_16468 * _16519, _16470 * _16519)).xyz, _12267), _1246.sample(_1246Smplr, float2(_16575.x, (_16575.y + 1.0) / _16551), gradient2d(_16538 * _16589, _16540 * _16589)).xyz, _12273), float3(0.333000004291534423828125))))) * (1.0 - (0.5 * ((((smoothstep(0.0, 0.0500000007450580596923828125, _12359) * (1.0 - smoothstep(0.0500000007450580596923828125, 0.119999997317790985107421875, _12359))) * 0.550000011920928955078125) + (smoothstep(0.89999997615814208984375, 1.0, _12359) * 0.4000000059604644775390625)) * smoothstep(0.4000000059604644775390625, 0.62000000476837158203125, mix(mix(float((_17786.x ^ _17786.y) >> 8u) * 5.9604644775390625e-08, float((_17838.x ^ _17838.y) >> 8u) * 5.9604644775390625e-08, _17730), mix(float((_17890.x ^ _17890.y) >> 8u) * 5.9604644775390625e-08, float((_17942.x ^ _17942.y) >> 8u) * 5.9604644775390625e-08, _17730), _17703.y)))));
                    float _12425 = 0.550000011920928955078125 * fast::max(1.0 - smoothstep(0.0, 0.01200000010430812835693359375, abs(mix(mix(float((_18056.x ^ _18056.y) >> 8u) * 5.9604644775390625e-08, float((_18108.x ^ _18108.y) >> 8u) * 5.9604644775390625e-08, _18000), mix(float((_18160.x ^ _18160.y) >> 8u) * 5.9604644775390625e-08, float((_18212.x ^ _18212.y) >> 8u) * 5.9604644775390625e-08, _18000), _17973.y) - 0.5)), 0.60000002384185791015625 * (1.0 - smoothstep(0.0, 0.017999999225139617919921875, abs(mix(mix(float((_18326.x ^ _18326.y) >> 8u) * 5.9604644775390625e-08, float((_18378.x ^ _18378.y) >> 8u) * 5.9604644775390625e-08, _18270), mix(float((_18430.x ^ _18430.y) >> 8u) * 5.9604644775390625e-08, float((_18482.x ^ _18482.y) >> 8u) * 5.9604644775390625e-08, _18270), _18243.y) - 0.5))));
                    float _12430 = 0.4000000059604644775390625 * ((0.60000002384185791015625 * mix(mix(float((_16706.x ^ _16706.y) >> 8u) * 5.9604644775390625e-08, float((_16758.x ^ _16758.y) >> 8u) * 5.9604644775390625e-08, _16650), mix(float((_16810.x ^ _16810.y) >> 8u) * 5.9604644775390625e-08, float((_16862.x ^ _16862.y) >> 8u) * 5.9604644775390625e-08, _16650), _16623.y)) + (0.4000000059604644775390625 * mix(mix(float((_16976.x ^ _16976.y) >> 8u) * 5.9604644775390625e-08, float((_17028.x ^ _17028.y) >> 8u) * 5.9604644775390625e-08, _16920), mix(float((_17080.x ^ _17080.y) >> 8u) * 5.9604644775390625e-08, float((_17132.x ^ _17132.y) >> 8u) * 5.9604644775390625e-08, _16920), _16893.y)));
                    float4 _11533 = float4(mix(mix(_38235, _13807 * float3(0.300000011920928955078125, 0.2700000107288360595703125, 0.189999997615814208984375), float3(_12183)), ((_12420 * (1.0 - _12425)) * (0.800000011920928955078125 + _12430)) / fast::max(_1084._m0.xyz, float3(0.0500000007450580596923828125)), float3(_12224)), fast::max(fast::max(_38236, _12183 * 0.4000000059604644775390625), smoothstep(0.0500000007450580596923828125, 0.5, _12224))) * select(_5118._m8, _1084._m0, bool4((_1084._m31 & 8) != 0));
                    float4 _38254;
                    if (_11504)
                    {
                        float4 _34752 = _11533;
                        _34752.w = _11533.w * (1.0 - smoothstep(_1084._m24, _1084._m25, _5375));
                        _38254 = _34752;
                    }
                    else
                    {
                        _38254 = _11533;
                    }
                    if ((isunordered(_38254.w, 0.0040000001899898052215576171875) || _38254.w < 0.0040000001899898052215576171875))
                    {
                        break;
                    }
                    float3 _11581 = mix(powr(fast::max((powr(fast::max(_38254.xyz, float3(0.0)), float3(2.2000000476837158203125)) * mix(float3(1.0), _5436, float3(_1084._m19))) + (_38150 * _1084._m19), float3(0.0)), float3(0.4545454680919647216796875)), _383._m6.xyz, _5488);
                    float3 _38347;
                    if (_5502)
                    {
                        float3 _18515 = fast::normalize(_5118._m0 + _10998);
                        float4 _18549 = _955.sample(_955Smplr, float3(-_18515.x, _18515.yz));
                        float _18572 = fast::max(dot(_18515, _383._m31.xyz), 0.0);
                        float _18576 = 1.0 - abs(_18515.z);
                        float _38346;
                        do
                        {
                            if (_383._m7.z <= 0.0)
                            {
                                _38346 = 0.0;
                                break;
                            }
                            float3 _18631 = fast::normalize(_18515);
                            float _18633 = _18631.z;
                            float _38345;
                            if (_18633 > 0.0)
                            {
                                _38345 = fast::clamp((fast::max(_383._m35 - _10951, 0.0) + (_383._m37 * exp((-fast::max(fast::max(_10951, _383._m35) - _383._m35, 0.0)) / _383._m37))) / (_18633 * _383._m7.y), 0.0, 1.0);
                            }
                            else
                            {
                                _38345 = 1.0;
                            }
                            _38346 = (_10924 * (1.0 - smoothstep(0.0, _383._m7.z, _18633))) * mix(_38345, 1.0, _383._m36);
                            break;
                        } while(false);
                        _38347 = mix(_11581, mix((_18549.xyz * _383._m30.xyz) + (_383._m33.xyz * ((((((_18572 * _18572) * _18572) * _18572) * _18576) * _18576) + (0.5 * powr(_18572, 64.0)))), _383._m6.xyz, float3(fast::max(_38346, _383._m6.w * _383._m30.w))), float3(_38214));
                    }
                    else
                    {
                        _38347 = _11581;
                    }
                    float4 _11593 = out.m_5150;
                    float3 _11599 = mix(_11593.xyz, _38347, float3(_38254.w));
                    out.m_5150.x = _11599.x;
                    out.m_5150.y = _11599.y;
                    out.m_5150.z = _11599.z;
                    break;
                } while(false);
            }
        }
        else
        {
            bool _5536 = (_1084._m14 & 6291456) != 0;
            bool _5542;
            if (_5536)
            {
                _5542 = _4285._m2 >= 0;
            }
            else
            {
                _5542 = _5536;
            }
            bool _5550;
            if (_5542)
            {
                _5550 = _4285._m3 != 0;
            }
            else
            {
                _5550 = _5542;
            }
            float2 _36719;
            if (_5542)
            {
                _36719 = gl_FragCoord.xy / float2(_383._m0.zw);
            }
            else
            {
                _36719 = _36716;
            }
            float2 _36726;
            if (_5550)
            {
                float2 _34764 = _36719;
                _34764.x = 1.0 - _36719.x;
                _36726 = _34764;
            }
            else
            {
                _36726 = _36719;
            }
            bool _5582;
            if (_5542)
            {
                _5582 = (_1084._m14 & 16384) == 16384;
            }
            else
            {
                _5582 = _5542;
            }
            float2 _36727;
            if (_5582)
            {
                float3 _5588 = fast::normalize(_5118._m3);
                float3 _18718 = float3(_36716, 1.0);
                float4 _18719 = _1060.sample(_1060Smplr, _18718.xy, uint(rint(_18718.z)));
                float2 _5620 = (fast::normalize(float3x3(_5118._m4, _5118._m5, _5588) * (((_18719.xyz * 2.0) - float3(1.0)) * float3(_1084._m9, _1084._m9, 1.0))) - _5588).xy * _1084._m23;
                float _5623 = -_5620.y;
                float2 _34767 = _5620;
                _34767.y = _5623;
                float2 _36723;
                if (_5550)
                {
                    _36723 = float2(-_5620.x, _5623);
                }
                else
                {
                    _36723 = _34767;
                }
                _36727 = _36726 + _36723;
            }
            else
            {
                _36727 = _36726;
            }
            float4 _36748;
            if (_5542)
            {
                float3 _5645 = float3(_36727, float(_4285._m2));
                _36748 = float4(_5352.sample(_5352Smplr, _5645.xy, uint(rint(_5645.z))).xyz, 1.0);
            }
            else
            {
                float4 _36749;
                if ((_1084._m14 & 33554432) == 33554432)
                {
                    float3 _18789 = transpose(float3x3(_383._m2[0].xyz, _383._m2[1].xyz, _383._m2[2].xyz)) * _383._m2[3].xyz;
                    float3 _18790 = -_18789;
                    float3 _18745 = fast::normalize(_5118._m0 + _18789);
                    float3 _18750 = faceforward(fast::normalize(_5118._m1), _18745, _5118._m1);
                    float _18755 = fast::clamp(1.0 + dot(_18750, _18745), 0.0, 1.0);
                    float3 _18758 = reflect(_18745, _18750);
                    float4 _18806 = _955.sample(_955Smplr, float3(-_18758.x, _18758.yz));
                    float _18829 = fast::max(dot(_18758, _383._m31.xyz), 0.0);
                    float _18833 = 1.0 - abs(_18758.z);
                    float _36747;
                    do
                    {
                        if (_383._m7.z <= 0.0)
                        {
                            _36747 = 0.0;
                            break;
                        }
                        float3 _18888 = fast::normalize(_18758);
                        float _18890 = _18888.z;
                        float _36746;
                        if (_18890 > 0.0)
                        {
                            float _18894 = _18790.z;
                            _36746 = fast::clamp((fast::max(_383._m35 - _18894, 0.0) + (_383._m37 * exp((-fast::max(fast::max(_18894, _383._m35) - _383._m35, 0.0)) / _383._m37))) / (_18890 * _383._m7.y), 0.0, 1.0);
                        }
                        else
                        {
                            _36746 = 1.0;
                        }
                        _36747 = ((_383._m6.w * _383._m34) * (1.0 - smoothstep(0.0, _383._m7.z, _18890))) * mix(_36746, 1.0, _383._m36);
                        break;
                    } while(false);
                    float3 _18817 = mix((_18806.xyz * _383._m30.xyz) + (_383._m33.xyz * ((((((_18829 * _18829) * _18829) * _18829) * _18833) * _18833) + (0.5 * powr(_18829, 64.0)))), _383._m6.xyz, float3(fast::max(_36747, _383._m6.w * _383._m30.w)));
                    _36749 = float4(_18817, mix(0.07999999821186065673828125, 1.0, (((_18755 * _18755) * _18755) * _18755) * _18755));
                }
                else
                {
                    float4 _36750;
                    if ((_1084._m14 & 67108864) == 67108864)
                    {
                        bool _5679 = (_1084._m14 & 16777216) == 16777216;
                        bool _5687;
                        if (_5679)
                        {
                            _5687 = _5375 >= _1084._m25;
                        }
                        else
                        {
                            _5687 = _5679;
                        }
                        if (_5687)
                        {
                            out.m_5150 = float4(0.0);
                            break;
                        }
                        float2 _19108 = float2(_5118._m0.x - _1084._m28, _1084._m29 - _5118._m0.y) * _1084._m30;
                        float2 _19112 = fast::clamp(_19108, float2(0.0), float2(1.0));
                        float2 _19120 = (_19112 * float2(int2(_1250.get_width(), _1250.get_height()))) - float2(0.5);
                        int2 _19123 = int2(floor(_19120));
                        float2 _19125 = fract(_19120);
                        float4 _19830 = _1250.read(uint2(clamp(_19123, int2(0), int2(_1250.get_width(), _1250.get_height()) - int2(1))), 0);
                        float _19833 = _19830.z * 255.0;
                        bool _19834 = _19833 > 254.5;
                        bool _19841;
                        if (_19834)
                        {
                            _19841 = (_19830.x * 255.0) < 254.5;
                        }
                        else
                        {
                            _19841 = _19834;
                        }
                        float _36736;
                        if (_19841)
                        {
                            _36736 = _19830.x * 255.0;
                        }
                        else
                        {
                            _36736 = _19833;
                        }
                        float4 _36737;
                        if (_19841)
                        {
                            _36737 = float4(0.0, 0.0, 0.0, _19830.w);
                        }
                        else
                        {
                            _36737 = _19830;
                        }
                        float4 _19881 = _1250.read(uint2(clamp(_19123 + int2(1, 0), int2(0), int2(_1250.get_width(), _1250.get_height()) - int2(1))), 0);
                        float _19884 = _19881.z * 255.0;
                        bool _19885 = _19884 > 254.5;
                        bool _19892;
                        if (_19885)
                        {
                            _19892 = (_19881.x * 255.0) < 254.5;
                        }
                        else
                        {
                            _19892 = _19885;
                        }
                        float _36738;
                        if (_19892)
                        {
                            _36738 = _19881.x * 255.0;
                        }
                        else
                        {
                            _36738 = _19884;
                        }
                        float4 _36739;
                        if (_19892)
                        {
                            _36739 = float4(0.0, 0.0, 0.0, _19881.w);
                        }
                        else
                        {
                            _36739 = _19881;
                        }
                        float4 _19932 = _1250.read(uint2(clamp(_19123 + int2(0, 1), int2(0), int2(_1250.get_width(), _1250.get_height()) - int2(1))), 0);
                        float _19935 = _19932.z * 255.0;
                        bool _19936 = _19935 > 254.5;
                        bool _19943;
                        if (_19936)
                        {
                            _19943 = (_19932.x * 255.0) < 254.5;
                        }
                        else
                        {
                            _19943 = _19936;
                        }
                        float _36740;
                        if (_19943)
                        {
                            _36740 = _19932.x * 255.0;
                        }
                        else
                        {
                            _36740 = _19935;
                        }
                        float4 _36741;
                        if (_19943)
                        {
                            _36741 = float4(0.0, 0.0, 0.0, _19932.w);
                        }
                        else
                        {
                            _36741 = _19932;
                        }
                        float4 _19983 = _1250.read(uint2(clamp(_19123 + int2(1), int2(0), int2(_1250.get_width(), _1250.get_height()) - int2(1))), 0);
                        float _19986 = _19983.z * 255.0;
                        bool _19987 = _19986 > 254.5;
                        bool _19994;
                        if (_19987)
                        {
                            _19994 = (_19983.x * 255.0) < 254.5;
                        }
                        else
                        {
                            _19994 = _19987;
                        }
                        float _36742;
                        if (_19994)
                        {
                            _36742 = _19983.x * 255.0;
                        }
                        else
                        {
                            _36742 = _19986;
                        }
                        float4 _36743;
                        if (_19994)
                        {
                            _36743 = float4(0.0, 0.0, 0.0, _19983.w);
                        }
                        else
                        {
                            _36743 = _19983;
                        }
                        float _19148 = _19125.x;
                        float4 _19149 = float4(_19148);
                        float _19158 = _19125.y;
                        float4 _19160 = mix(mix(_36737, _36739, _19149), mix(_36741, _36743, _19149), float4(_19158));
                        float _19186 = mix(mix(float(_19841), float(_19892), _19148), mix(float(_19943), float(_19994), _19148), _19158);
                        float2 _19188 = _5118._m0.xy * 1.7000000476837158203125;
                        float2 _20032 = fract(_19188);
                        int2 _20035 = int2(floor(_19188));
                        float2 _20043 = (_20032 * _20032) * (float2(3.0) - (_20032 * 2.0));
                        uint2 _20088 = (uint2(_20035) * uint2(1664525u)) + uint2(1013904223u);
                        uint _20090 = _20088.y;
                        uint _20094 = _20088.x + (_20090 * 1664525u);
                        uint2 _39394 = uint2(_20094, _20090 + (_20094 * 1664525u));
                        uint2 _20107 = _39394 ^ (_39394 >> uint2(16u));
                        uint _20109 = _20107.y;
                        uint _20113 = _20107.x + (_20109 * 1664525u);
                        uint2 _39395 = uint2(_20113, _20109 + (_20113 * 1664525u));
                        uint2 _20126 = _39395 ^ (_39395 >> uint2(16u));
                        uint2 _20140 = (uint2(_20035 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _20142 = _20140.y;
                        uint _20146 = _20140.x + (_20142 * 1664525u);
                        uint2 _39396 = uint2(_20146, _20142 + (_20146 * 1664525u));
                        uint2 _20159 = _39396 ^ (_39396 >> uint2(16u));
                        uint _20161 = _20159.y;
                        uint _20165 = _20159.x + (_20161 * 1664525u);
                        uint2 _39397 = uint2(_20165, _20161 + (_20165 * 1664525u));
                        uint2 _20178 = _39397 ^ (_39397 >> uint2(16u));
                        uint2 _20192 = (uint2(_20035 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _20194 = _20192.y;
                        uint _20198 = _20192.x + (_20194 * 1664525u);
                        uint2 _39398 = uint2(_20198, _20194 + (_20198 * 1664525u));
                        uint2 _20211 = _39398 ^ (_39398 >> uint2(16u));
                        uint _20213 = _20211.y;
                        uint _20217 = _20211.x + (_20213 * 1664525u);
                        uint2 _39399 = uint2(_20217, _20213 + (_20217 * 1664525u));
                        uint2 _20230 = _39399 ^ (_39399 >> uint2(16u));
                        uint2 _20244 = (uint2(_20035 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _20246 = _20244.y;
                        uint _20250 = _20244.x + (_20246 * 1664525u);
                        uint2 _39400 = uint2(_20250, _20246 + (_20250 * 1664525u));
                        uint2 _20263 = _39400 ^ (_39400 >> uint2(16u));
                        uint _20265 = _20263.y;
                        uint _20269 = _20263.x + (_20265 * 1664525u);
                        uint2 _39401 = uint2(_20269, _20265 + (_20269 * 1664525u));
                        uint2 _20282 = _39401 ^ (_39401 >> uint2(16u));
                        float _20070 = _20043.x;
                        float2 _19195 = (_5118._m0.xy * 0.449999988079071044921875) + float2(17.0);
                        float2 _20302 = fract(_19195);
                        int2 _20305 = int2(floor(_19195));
                        float2 _20313 = (_20302 * _20302) * (float2(3.0) - (_20302 * 2.0));
                        uint2 _20358 = (uint2(_20305) * uint2(1664525u)) + uint2(1013904223u);
                        uint _20360 = _20358.y;
                        uint _20364 = _20358.x + (_20360 * 1664525u);
                        uint2 _39402 = uint2(_20364, _20360 + (_20364 * 1664525u));
                        uint2 _20377 = _39402 ^ (_39402 >> uint2(16u));
                        uint _20379 = _20377.y;
                        uint _20383 = _20377.x + (_20379 * 1664525u);
                        uint2 _39403 = uint2(_20383, _20379 + (_20383 * 1664525u));
                        uint2 _20396 = _39403 ^ (_39403 >> uint2(16u));
                        uint2 _20410 = (uint2(_20305 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _20412 = _20410.y;
                        uint _20416 = _20410.x + (_20412 * 1664525u);
                        uint2 _39404 = uint2(_20416, _20412 + (_20416 * 1664525u));
                        uint2 _20429 = _39404 ^ (_39404 >> uint2(16u));
                        uint _20431 = _20429.y;
                        uint _20435 = _20429.x + (_20431 * 1664525u);
                        uint2 _39405 = uint2(_20435, _20431 + (_20435 * 1664525u));
                        uint2 _20448 = _39405 ^ (_39405 >> uint2(16u));
                        uint2 _20462 = (uint2(_20305 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _20464 = _20462.y;
                        uint _20468 = _20462.x + (_20464 * 1664525u);
                        uint2 _39406 = uint2(_20468, _20464 + (_20468 * 1664525u));
                        uint2 _20481 = _39406 ^ (_39406 >> uint2(16u));
                        uint _20483 = _20481.y;
                        uint _20487 = _20481.x + (_20483 * 1664525u);
                        uint2 _39407 = uint2(_20487, _20483 + (_20487 * 1664525u));
                        uint2 _20500 = _39407 ^ (_39407 >> uint2(16u));
                        uint2 _20514 = (uint2(_20305 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _20516 = _20514.y;
                        uint _20520 = _20514.x + (_20516 * 1664525u);
                        uint2 _39408 = uint2(_20520, _20516 + (_20520 * 1664525u));
                        uint2 _20533 = _39408 ^ (_39408 >> uint2(16u));
                        uint _20535 = _20533.y;
                        uint _20539 = _20533.x + (_20535 * 1664525u);
                        uint2 _39409 = uint2(_20539, _20535 + (_20539 * 1664525u));
                        uint2 _20552 = _39409 ^ (_39409 >> uint2(16u));
                        float _20340 = _20313.x;
                        float _19199 = ((mix(mix(float((_20126.x ^ _20126.y) >> 8u) * 5.9604644775390625e-08, float((_20178.x ^ _20178.y) >> 8u) * 5.9604644775390625e-08, _20070), mix(float((_20230.x ^ _20230.y) >> 8u) * 5.9604644775390625e-08, float((_20282.x ^ _20282.y) >> 8u) * 5.9604644775390625e-08, _20070), _20043.y) - 0.5) * 0.5) + ((mix(mix(float((_20396.x ^ _20396.y) >> 8u) * 5.9604644775390625e-08, float((_20448.x ^ _20448.y) >> 8u) * 5.9604644775390625e-08, _20340), mix(float((_20500.x ^ _20500.y) >> 8u) * 5.9604644775390625e-08, float((_20552.x ^ _20552.y) >> 8u) * 5.9604644775390625e-08, _20340), _20313.y) - 0.5) * 0.89999997615814208984375);
                        float _19204 = ((_19160.z * 255.0) - 128.0) * 0.25;
                        float _19207 = _19204 + _19199;
                        float _19209 = fwidth(_19207);
                        float _19210 = fast::max(_19209, 0.0199999995529651641845703125);
                        float _19214 = _19160.x * 15.9375;
                        float _19219 = smoothstep(-_19210, _19210, _19207);
                        float2 _19223 = (_5118._m0.xy * 3.099999904632568359375) + float2(5.0);
                        float2 _20572 = fract(_19223);
                        int2 _20575 = int2(floor(_19223));
                        float2 _20583 = (_20572 * _20572) * (float2(3.0) - (_20572 * 2.0));
                        uint2 _20628 = (uint2(_20575) * uint2(1664525u)) + uint2(1013904223u);
                        uint _20630 = _20628.y;
                        uint _20634 = _20628.x + (_20630 * 1664525u);
                        uint2 _39412 = uint2(_20634, _20630 + (_20634 * 1664525u));
                        uint2 _20647 = _39412 ^ (_39412 >> uint2(16u));
                        uint _20649 = _20647.y;
                        uint _20653 = _20647.x + (_20649 * 1664525u);
                        uint2 _39413 = uint2(_20653, _20649 + (_20653 * 1664525u));
                        uint2 _20666 = _39413 ^ (_39413 >> uint2(16u));
                        uint2 _20680 = (uint2(_20575 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _20682 = _20680.y;
                        uint _20686 = _20680.x + (_20682 * 1664525u);
                        uint2 _39414 = uint2(_20686, _20682 + (_20686 * 1664525u));
                        uint2 _20699 = _39414 ^ (_39414 >> uint2(16u));
                        uint _20701 = _20699.y;
                        uint _20705 = _20699.x + (_20701 * 1664525u);
                        uint2 _39415 = uint2(_20705, _20701 + (_20705 * 1664525u));
                        uint2 _20718 = _39415 ^ (_39415 >> uint2(16u));
                        uint2 _20732 = (uint2(_20575 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _20734 = _20732.y;
                        uint _20738 = _20732.x + (_20734 * 1664525u);
                        uint2 _39416 = uint2(_20738, _20734 + (_20738 * 1664525u));
                        uint2 _20751 = _39416 ^ (_39416 >> uint2(16u));
                        uint _20753 = _20751.y;
                        uint _20757 = _20751.x + (_20753 * 1664525u);
                        uint2 _39417 = uint2(_20757, _20753 + (_20757 * 1664525u));
                        uint2 _20770 = _39417 ^ (_39417 >> uint2(16u));
                        uint2 _20784 = (uint2(_20575 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _20786 = _20784.y;
                        uint _20790 = _20784.x + (_20786 * 1664525u);
                        uint2 _39418 = uint2(_20790, _20786 + (_20790 * 1664525u));
                        uint2 _20803 = _39418 ^ (_39418 >> uint2(16u));
                        uint _20805 = _20803.y;
                        uint _20809 = _20803.x + (_20805 * 1664525u);
                        uint2 _39419 = uint2(_20809, _20805 + (_20809 * 1664525u));
                        uint2 _20822 = _39419 ^ (_39419 >> uint2(16u));
                        float _20610 = _20583.x;
                        float _20619 = mix(mix(float((_20666.x ^ _20666.y) >> 8u) * 5.9604644775390625e-08, float((_20718.x ^ _20718.y) >> 8u) * 5.9604644775390625e-08, _20610), mix(float((_20770.x ^ _20770.y) >> 8u) * 5.9604644775390625e-08, float((_20822.x ^ _20822.y) >> 8u) * 5.9604644775390625e-08, _20610), _20583.y);
                        float2 _19239 = (_5118._m0.xy * 0.89999997615814208984375) + float2(9.0);
                        float2 _20842 = fract(_19239);
                        int2 _20845 = int2(floor(_19239));
                        float2 _20853 = (_20842 * _20842) * (float2(3.0) - (_20842 * 2.0));
                        uint2 _20898 = (uint2(_20845) * uint2(1664525u)) + uint2(1013904223u);
                        uint _20900 = _20898.y;
                        uint _20904 = _20898.x + (_20900 * 1664525u);
                        uint2 _39420 = uint2(_20904, _20900 + (_20904 * 1664525u));
                        uint2 _20917 = _39420 ^ (_39420 >> uint2(16u));
                        uint _20919 = _20917.y;
                        uint _20923 = _20917.x + (_20919 * 1664525u);
                        uint2 _39421 = uint2(_20923, _20919 + (_20923 * 1664525u));
                        uint2 _20936 = _39421 ^ (_39421 >> uint2(16u));
                        uint2 _20950 = (uint2(_20845 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _20952 = _20950.y;
                        uint _20956 = _20950.x + (_20952 * 1664525u);
                        uint2 _39422 = uint2(_20956, _20952 + (_20956 * 1664525u));
                        uint2 _20969 = _39422 ^ (_39422 >> uint2(16u));
                        uint _20971 = _20969.y;
                        uint _20975 = _20969.x + (_20971 * 1664525u);
                        uint2 _39423 = uint2(_20975, _20971 + (_20975 * 1664525u));
                        uint2 _20988 = _39423 ^ (_39423 >> uint2(16u));
                        uint2 _21002 = (uint2(_20845 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _21004 = _21002.y;
                        uint _21008 = _21002.x + (_21004 * 1664525u);
                        uint2 _39424 = uint2(_21008, _21004 + (_21008 * 1664525u));
                        uint2 _21021 = _39424 ^ (_39424 >> uint2(16u));
                        uint _21023 = _21021.y;
                        uint _21027 = _21021.x + (_21023 * 1664525u);
                        uint2 _39425 = uint2(_21027, _21023 + (_21027 * 1664525u));
                        uint2 _21040 = _39425 ^ (_39425 >> uint2(16u));
                        uint2 _21054 = (uint2(_20845 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _21056 = _21054.y;
                        uint _21060 = _21054.x + (_21056 * 1664525u);
                        uint2 _39426 = uint2(_21060, _21056 + (_21060 * 1664525u));
                        uint2 _21073 = _39426 ^ (_39426 >> uint2(16u));
                        uint _21075 = _21073.y;
                        uint _21079 = _21073.x + (_21075 * 1664525u);
                        uint2 _39427 = uint2(_21079, _21075 + (_21079 * 1664525u));
                        uint2 _21092 = _39427 ^ (_39427 >> uint2(16u));
                        float _20880 = _20853.x;
                        float _19243 = (smoothstep((-2.400000095367431640625) + (1.60000002384185791015625 * _20619), (-0.20000000298023223876953125) + (0.60000002384185791015625 * _20619), _19207) * (1.0 - _19219)) * (0.300000011920928955078125 + (0.699999988079071044921875 * mix(mix(float((_20936.x ^ _20936.y) >> 8u) * 5.9604644775390625e-08, float((_20988.x ^ _20988.y) >> 8u) * 5.9604644775390625e-08, _20880), mix(float((_21040.x ^ _21040.y) >> 8u) * 5.9604644775390625e-08, float((_21092.x ^ _21092.y) >> 8u) * 5.9604644775390625e-08, _20880), _20853.y)));
                        float2 _19245 = _5118._m0.xy * 0.23299999535083770751953125;
                        float2 _21108 = dfdx(_19245);
                        float2 _21110 = dfdy(_19245);
                        float2 _21114 = float2(int2(_1246.get_width(), _1246.get_height()));
                        float _21118 = _21114.x;
                        float _21121 = floor((_21114.y / _21118) + 0.5);
                        float _21137 = (0.5 * exp2(log2(fast::max(fast::max(length(_21108), length(_21110)) * _21118, 1.0)))) / _21118;
                        float2 _21145 = fast::clamp(fract(_19245), float2(_21137), float2(1.0 - _21137));
                        float2 _21159 = float2(1.0, 1.0 / _21121);
                        float3 _21167 = _1246.sample(_1246Smplr, float2(_21145.x, _21145.y / _21121), gradient2d(_21108 * _21159, _21110 * _21159)).xyz;
                        float2 _19252 = float2(_5118._m0.y, -_5118._m0.x);
                        float2 _19255 = (_19252 * 0.06170000135898590087890625) + float2(0.310000002384185791015625);
                        float2 _21178 = dfdx(_19255);
                        float2 _21180 = dfdy(_19255);
                        float2 _21184 = float2(int2(_1246.get_width(), _1246.get_height()));
                        float _21188 = _21184.x;
                        float _21191 = floor((_21184.y / _21188) + 0.5);
                        float _21207 = (0.5 * exp2(log2(fast::max(fast::max(length(_21178), length(_21180)) * _21188, 1.0)))) / _21188;
                        float2 _21215 = fast::clamp(fract(_19255), float2(_21207), float2(1.0 - _21207));
                        float2 _21229 = float2(1.0, 1.0 / _21191);
                        float2 _19269 = float2(1.0) / float2(int2(_1250.get_width(), _1250.get_height()));
                        float2 _19274 = float2(_19269.x, 0.0);
                        float2 _19291 = float2(0.0, _19269.y);
                        float _19309 = floor((_19160.y * 255.0) + 0.5) * 0.012271846644580364227294921875;
                        float2 _19330 = (_5118._m0.xy * 0.10999999940395355224609375) + float2(3.0);
                        float2 _21252 = fract(_19330);
                        int2 _21255 = int2(floor(_19330));
                        float2 _21263 = (_21252 * _21252) * (float2(3.0) - (_21252 * 2.0));
                        uint2 _21308 = (uint2(_21255) * uint2(1664525u)) + uint2(1013904223u);
                        uint _21310 = _21308.y;
                        uint _21314 = _21308.x + (_21310 * 1664525u);
                        uint2 _39428 = uint2(_21314, _21310 + (_21314 * 1664525u));
                        uint2 _21327 = _39428 ^ (_39428 >> uint2(16u));
                        uint _21329 = _21327.y;
                        uint _21333 = _21327.x + (_21329 * 1664525u);
                        uint2 _39429 = uint2(_21333, _21329 + (_21333 * 1664525u));
                        uint2 _21346 = _39429 ^ (_39429 >> uint2(16u));
                        uint2 _21360 = (uint2(_21255 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _21362 = _21360.y;
                        uint _21366 = _21360.x + (_21362 * 1664525u);
                        uint2 _39430 = uint2(_21366, _21362 + (_21366 * 1664525u));
                        uint2 _21379 = _39430 ^ (_39430 >> uint2(16u));
                        uint _21381 = _21379.y;
                        uint _21385 = _21379.x + (_21381 * 1664525u);
                        uint2 _39431 = uint2(_21385, _21381 + (_21385 * 1664525u));
                        uint2 _21398 = _39431 ^ (_39431 >> uint2(16u));
                        uint2 _21412 = (uint2(_21255 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _21414 = _21412.y;
                        uint _21418 = _21412.x + (_21414 * 1664525u);
                        uint2 _39432 = uint2(_21418, _21414 + (_21418 * 1664525u));
                        uint2 _21431 = _39432 ^ (_39432 >> uint2(16u));
                        uint _21433 = _21431.y;
                        uint _21437 = _21431.x + (_21433 * 1664525u);
                        uint2 _39433 = uint2(_21437, _21433 + (_21437 * 1664525u));
                        uint2 _21450 = _39433 ^ (_39433 >> uint2(16u));
                        uint2 _21464 = (uint2(_21255 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _21466 = _21464.y;
                        uint _21470 = _21464.x + (_21466 * 1664525u);
                        uint2 _39434 = uint2(_21470, _21466 + (_21470 * 1664525u));
                        uint2 _21483 = _39434 ^ (_39434 >> uint2(16u));
                        uint _21485 = _21483.y;
                        uint _21489 = _21483.x + (_21485 * 1664525u);
                        uint2 _39435 = uint2(_21489, _21485 + (_21489 * 1664525u));
                        uint2 _21502 = _39435 ^ (_39435 >> uint2(16u));
                        float _21290 = _21263.x;
                        float _19334 = ((_19214 - _19204) * ((dot(float2(_1250.sample(_1250Smplr, (_19112 + _19274)).z - _1250.sample(_1250Smplr, (_19112 - _19274)).z, _1250.sample(_1250Smplr, (_19112 - _19291)).z - _1250.sample(_1250Smplr, (_19112 + _19291)).z), float2(-sin(_19309), cos(_19309))) > 0.0) ? (-1.0) : 1.0)) - (0.4000000059604644775390625 * (mix(mix(float((_21346.x ^ _21346.y) >> 8u) * 5.9604644775390625e-08, float((_21398.x ^ _21398.y) >> 8u) * 5.9604644775390625e-08, _21290), mix(float((_21450.x ^ _21450.y) >> 8u) * 5.9604644775390625e-08, float((_21502.x ^ _21502.y) >> 8u) * 5.9604644775390625e-08, _21290), _21263.y) - 0.5));
                        float _19337 = 1.0 - smoothstep(3.599999904632568359375, 5.0, _19214);
                        float2 _19351 = (_5118._m0.xy * 0.070000000298023223876953125) + float2(41.0);
                        float2 _21522 = fract(_19351);
                        int2 _21525 = int2(floor(_19351));
                        float2 _21533 = (_21522 * _21522) * (float2(3.0) - (_21522 * 2.0));
                        uint2 _21578 = (uint2(_21525) * uint2(1664525u)) + uint2(1013904223u);
                        uint _21580 = _21578.y;
                        uint _21584 = _21578.x + (_21580 * 1664525u);
                        uint2 _39436 = uint2(_21584, _21580 + (_21584 * 1664525u));
                        uint2 _21597 = _39436 ^ (_39436 >> uint2(16u));
                        uint _21599 = _21597.y;
                        uint _21603 = _21597.x + (_21599 * 1664525u);
                        uint2 _39437 = uint2(_21603, _21599 + (_21603 * 1664525u));
                        uint2 _21616 = _39437 ^ (_39437 >> uint2(16u));
                        uint2 _21630 = (uint2(_21525 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _21632 = _21630.y;
                        uint _21636 = _21630.x + (_21632 * 1664525u);
                        uint2 _39438 = uint2(_21636, _21632 + (_21636 * 1664525u));
                        uint2 _21649 = _39438 ^ (_39438 >> uint2(16u));
                        uint _21651 = _21649.y;
                        uint _21655 = _21649.x + (_21651 * 1664525u);
                        uint2 _39439 = uint2(_21655, _21651 + (_21655 * 1664525u));
                        uint2 _21668 = _39439 ^ (_39439 >> uint2(16u));
                        uint2 _21682 = (uint2(_21525 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _21684 = _21682.y;
                        uint _21688 = _21682.x + (_21684 * 1664525u);
                        uint2 _39440 = uint2(_21688, _21684 + (_21688 * 1664525u));
                        uint2 _21701 = _39440 ^ (_39440 >> uint2(16u));
                        uint _21703 = _21701.y;
                        uint _21707 = _21701.x + (_21703 * 1664525u);
                        uint2 _39441 = uint2(_21707, _21703 + (_21707 * 1664525u));
                        uint2 _21720 = _39441 ^ (_39441 >> uint2(16u));
                        uint2 _21734 = (uint2(_21525 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _21736 = _21734.y;
                        uint _21740 = _21734.x + (_21736 * 1664525u);
                        uint2 _39442 = uint2(_21740, _21736 + (_21740 * 1664525u));
                        uint2 _21753 = _39442 ^ (_39442 >> uint2(16u));
                        uint _21755 = _21753.y;
                        uint _21759 = _21753.x + (_21755 * 1664525u);
                        uint2 _39443 = uint2(_21759, _21755 + (_21759 * 1664525u));
                        uint2 _21772 = _39443 ^ (_39443 >> uint2(16u));
                        float _21560 = _21533.x;
                        float2 _19366 = (_5118._m0.xy * 0.800000011920928955078125) + float2(71.0);
                        float2 _21792 = fract(_19366);
                        int2 _21795 = int2(floor(_19366));
                        float2 _21803 = (_21792 * _21792) * (float2(3.0) - (_21792 * 2.0));
                        uint2 _21848 = (uint2(_21795) * uint2(1664525u)) + uint2(1013904223u);
                        uint _21850 = _21848.y;
                        uint _21854 = _21848.x + (_21850 * 1664525u);
                        uint2 _39444 = uint2(_21854, _21850 + (_21854 * 1664525u));
                        uint2 _21867 = _39444 ^ (_39444 >> uint2(16u));
                        uint _21869 = _21867.y;
                        uint _21873 = _21867.x + (_21869 * 1664525u);
                        uint2 _39445 = uint2(_21873, _21869 + (_21873 * 1664525u));
                        uint2 _21886 = _39445 ^ (_39445 >> uint2(16u));
                        uint2 _21900 = (uint2(_21795 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _21902 = _21900.y;
                        uint _21906 = _21900.x + (_21902 * 1664525u);
                        uint2 _39446 = uint2(_21906, _21902 + (_21906 * 1664525u));
                        uint2 _21919 = _39446 ^ (_39446 >> uint2(16u));
                        uint _21921 = _21919.y;
                        uint _21925 = _21919.x + (_21921 * 1664525u);
                        uint2 _39447 = uint2(_21925, _21921 + (_21925 * 1664525u));
                        uint2 _21938 = _39447 ^ (_39447 >> uint2(16u));
                        uint2 _21952 = (uint2(_21795 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _21954 = _21952.y;
                        uint _21958 = _21952.x + (_21954 * 1664525u);
                        uint2 _39448 = uint2(_21958, _21954 + (_21958 * 1664525u));
                        uint2 _21971 = _39448 ^ (_39448 >> uint2(16u));
                        uint _21973 = _21971.y;
                        uint _21977 = _21971.x + (_21973 * 1664525u);
                        uint2 _39449 = uint2(_21977, _21973 + (_21977 * 1664525u));
                        uint2 _21990 = _39449 ^ (_39449 >> uint2(16u));
                        uint2 _22004 = (uint2(_21795 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _22006 = _22004.y;
                        uint _22010 = _22004.x + (_22006 * 1664525u);
                        uint2 _39450 = uint2(_22010, _22006 + (_22010 * 1664525u));
                        uint2 _22023 = _39450 ^ (_39450 >> uint2(16u));
                        uint _22025 = _22023.y;
                        uint _22029 = _22023.x + (_22025 * 1664525u);
                        uint2 _39451 = uint2(_22029, _22025 + (_22029 * 1664525u));
                        uint2 _22042 = _39451 ^ (_39451 >> uint2(16u));
                        float _21830 = _21803.x;
                        float2 _19372 = (_5118._m0.xy * 0.12999999523162841796875) + float2(5.0);
                        float2 _22062 = fract(_19372);
                        int2 _22065 = int2(floor(_19372));
                        float2 _22073 = (_22062 * _22062) * (float2(3.0) - (_22062 * 2.0));
                        uint2 _22118 = (uint2(_22065) * uint2(1664525u)) + uint2(1013904223u);
                        uint _22120 = _22118.y;
                        uint _22124 = _22118.x + (_22120 * 1664525u);
                        uint2 _39452 = uint2(_22124, _22120 + (_22124 * 1664525u));
                        uint2 _22137 = _39452 ^ (_39452 >> uint2(16u));
                        uint _22139 = _22137.y;
                        uint _22143 = _22137.x + (_22139 * 1664525u);
                        uint2 _39453 = uint2(_22143, _22139 + (_22143 * 1664525u));
                        uint2 _22156 = _39453 ^ (_39453 >> uint2(16u));
                        uint2 _22170 = (uint2(_22065 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _22172 = _22170.y;
                        uint _22176 = _22170.x + (_22172 * 1664525u);
                        uint2 _39454 = uint2(_22176, _22172 + (_22176 * 1664525u));
                        uint2 _22189 = _39454 ^ (_39454 >> uint2(16u));
                        uint _22191 = _22189.y;
                        uint _22195 = _22189.x + (_22191 * 1664525u);
                        uint2 _39455 = uint2(_22195, _22191 + (_22195 * 1664525u));
                        uint2 _22208 = _39455 ^ (_39455 >> uint2(16u));
                        uint2 _22222 = (uint2(_22065 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _22224 = _22222.y;
                        uint _22228 = _22222.x + (_22224 * 1664525u);
                        uint2 _39456 = uint2(_22228, _22224 + (_22228 * 1664525u));
                        uint2 _22241 = _39456 ^ (_39456 >> uint2(16u));
                        uint _22243 = _22241.y;
                        uint _22247 = _22241.x + (_22243 * 1664525u);
                        uint2 _39457 = uint2(_22247, _22243 + (_22247 * 1664525u));
                        uint2 _22260 = _39457 ^ (_39457 >> uint2(16u));
                        uint2 _22274 = (uint2(_22065 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _22276 = _22274.y;
                        uint _22280 = _22274.x + (_22276 * 1664525u);
                        uint2 _39458 = uint2(_22280, _22276 + (_22280 * 1664525u));
                        uint2 _22293 = _39458 ^ (_39458 >> uint2(16u));
                        uint _22295 = _22293.y;
                        uint _22299 = _22293.x + (_22295 * 1664525u);
                        uint2 _39459 = uint2(_22299, _22295 + (_22299 * 1664525u));
                        uint2 _22312 = _39459 ^ (_39459 >> uint2(16u));
                        float _22100 = _22073.x;
                        float _19389 = ((((1.0 - smoothstep(0.25, 0.64999997615814208984375, abs(_19334))) * (1.0 - smoothstep(3.400000095367431640625, 3.7999999523162841796875, _19214))) * _19337) * _19219) * (smoothstep(0.449999988079071044921875, 0.699999988079071044921875, mix(mix(float((_21886.x ^ _21886.y) >> 8u) * 5.9604644775390625e-08, float((_21938.x ^ _21938.y) >> 8u) * 5.9604644775390625e-08, _21830), mix(float((_21990.x ^ _21990.y) >> 8u) * 5.9604644775390625e-08, float((_22042.x ^ _22042.y) >> 8u) * 5.9604644775390625e-08, _21830), _21803.y)) * smoothstep(0.300000011920928955078125, 0.60000002384185791015625, mix(mix(float((_22156.x ^ _22156.y) >> 8u) * 5.9604644775390625e-08, float((_22208.x ^ _22208.y) >> 8u) * 5.9604644775390625e-08, _22100), mix(float((_22260.x ^ _22260.y) >> 8u) * 5.9604644775390625e-08, float((_22312.x ^ _22312.y) >> 8u) * 5.9604644775390625e-08, _22100), _22073.y)));
                        float3 _19394 = (_21167 * (0.64999997615814208984375 + (0.699999988079071044921875 * dot(_1246.sample(_1246Smplr, float2(_21215.x, _21215.y / _21191), gradient2d(_21178 * _21229, _21180 * _21229)).xyz, float3(0.333000004291534423828125))))) * (1.0 - (0.12999999523162841796875 * (((fast::max(1.0 - smoothstep(0.0, 0.300000011920928955078125, abs(_19334 + 0.75)), 1.0 - smoothstep(0.0, 0.300000011920928955078125, abs(_19334 - 0.75))) * smoothstep(0.25, 0.64999997615814208984375, mix(mix(float((_21616.x ^ _21616.y) >> 8u) * 5.9604644775390625e-08, float((_21668.x ^ _21668.y) >> 8u) * 5.9604644775390625e-08, _21560), mix(float((_21720.x ^ _21720.y) >> 8u) * 5.9604644775390625e-08, float((_21772.x ^ _21772.y) >> 8u) * 5.9604644775390625e-08, _21560), _21533.y))) * _19337) * _19219)));
                        float3 _19401 = mix(_19394, _19394 * float3(0.7200000286102294921875, 0.800000011920928955078125, 0.5), float3(0.60000002384185791015625 * _19389));
                        float3 _19408 = mix(_19401, _19401 * float3(0.7200000286102294921875, 0.800000011920928955078125, 0.5), float3(_19243 * 0.89999997615814208984375));
                        float _19415 = _19108.x;
                        float _19416 = step(0.0, _19415);
                        float _19419 = step(_19415, 1.0);
                        float _19422 = _19108.y;
                        float _19423 = step(0.0, _19422);
                        float _19427 = step(_19422, 1.0);
                        float _19430 = fast::max(_19219 * 0.949999988079071044921875, _19243 * 0.550000011920928955078125) * (((_19416 * _19419) * _19423) * _19427);
                        float3 _36744;
                        float _36745;
                        if ((floor((float(int2(_1246.get_width(), _1246.get_height()).y) / float(int2(_1246.get_width(), _1246.get_height()).x)) + 0.5) > 2.5) && (_19186 > 0.00999999977648258209228515625))
                        {
                            float _19454 = ((mix(mix(_36736, _36738, _19148), mix(_36740, _36742, _19148), _19158) - 128.0) * 0.25) + _19199;
                            float _19457 = fast::max(fwidth(_19454), 0.0199999995529651641845703125);
                            float _19482 = ((((smoothstep(-_19457, _19457, _19454) * smoothstep(0.0199999995529651641845703125, 0.25, _19186)) * _19416) * _19419) * _19423) * _19427;
                            float2 _19486 = (_5118._m0.xy * 0.85000002384185791015625) + float2(0.12999999523162841796875);
                            float2 _22328 = dfdx(_19486);
                            float2 _22330 = dfdy(_19486);
                            float2 _22334 = float2(int2(_1246.get_width(), _1246.get_height()));
                            float _22338 = _22334.x;
                            float _22341 = floor((_22334.y / _22338) + 0.5);
                            float _22357 = (0.5 * exp2(log2(fast::max(fast::max(length(_22328), length(_22330)) * _22338, 1.0)))) / _22338;
                            float2 _22365 = fast::clamp(fract(_19486), float2(_22357), float2(1.0 - _22357));
                            float2 _22379 = float2(1.0, 1.0 / _22341);
                            float2 _19496 = (_19252 * 0.23090000450611114501953125) + float2(0.4099999964237213134765625);
                            float2 _22398 = dfdx(_19496);
                            float2 _22400 = dfdy(_19496);
                            float2 _22404 = float2(int2(_1246.get_width(), _1246.get_height()));
                            float _22408 = _22404.x;
                            float _22411 = floor((_22404.y / _22408) + 0.5);
                            float _22427 = (0.5 * exp2(log2(fast::max(fast::max(length(_22398), length(_22400)) * _22408, 1.0)))) / _22408;
                            float2 _22435 = fast::clamp(fract(_19496), float2(_22427), float2(1.0 - _22427));
                            float2 _22449 = float2(1.0, 1.0 / _22411);
                            _36745 = fast::max(_19430 * (1.0 - _19482), _19482 * 0.9700000286102294921875);
                            _36744 = mix(_19408, (_1246.sample(_1246Smplr, float2(_22365.x, (_22365.y + 2.0) / _22341), gradient2d(_22328 * _22379, _22330 * _22379)).xyz * (0.699999988079071044921875 + (0.60000002384185791015625 * dot(_1246.sample(_1246Smplr, float2(_22435.x, (_22435.y + 2.0) / _22411), gradient2d(_22398 * _22449, _22400 * _22449)).xyz, float3(0.333000004291534423828125))))) / fast::max(_1084._m0.xyz, float3(0.0500000007450580596923828125)), float3(_19482));
                        }
                        else
                        {
                            _36745 = _19430;
                            _36744 = _19408;
                        }
                        float _19525 = _19160.w * 63.75;
                        float2 _19529 = (_5118._m0.xy * 0.699999988079071044921875) + float2(83.0);
                        float2 _22472 = fract(_19529);
                        int2 _22475 = int2(floor(_19529));
                        float2 _22483 = (_22472 * _22472) * (float2(3.0) - (_22472 * 2.0));
                        uint2 _22528 = (uint2(_22475) * uint2(1664525u)) + uint2(1013904223u);
                        uint _22530 = _22528.y;
                        uint _22534 = _22528.x + (_22530 * 1664525u);
                        uint2 _39461 = uint2(_22534, _22530 + (_22534 * 1664525u));
                        uint2 _22547 = _39461 ^ (_39461 >> uint2(16u));
                        uint _22549 = _22547.y;
                        uint _22553 = _22547.x + (_22549 * 1664525u);
                        uint2 _39462 = uint2(_22553, _22549 + (_22553 * 1664525u));
                        uint2 _22566 = _39462 ^ (_39462 >> uint2(16u));
                        uint2 _22580 = (uint2(_22475 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _22582 = _22580.y;
                        uint _22586 = _22580.x + (_22582 * 1664525u);
                        uint2 _39463 = uint2(_22586, _22582 + (_22586 * 1664525u));
                        uint2 _22599 = _39463 ^ (_39463 >> uint2(16u));
                        uint _22601 = _22599.y;
                        uint _22605 = _22599.x + (_22601 * 1664525u);
                        uint2 _39464 = uint2(_22605, _22601 + (_22605 * 1664525u));
                        uint2 _22618 = _39464 ^ (_39464 >> uint2(16u));
                        uint2 _22632 = (uint2(_22475 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _22634 = _22632.y;
                        uint _22638 = _22632.x + (_22634 * 1664525u);
                        uint2 _39465 = uint2(_22638, _22634 + (_22638 * 1664525u));
                        uint2 _22651 = _39465 ^ (_39465 >> uint2(16u));
                        uint _22653 = _22651.y;
                        uint _22657 = _22651.x + (_22653 * 1664525u);
                        uint2 _39466 = uint2(_22657, _22653 + (_22657 * 1664525u));
                        uint2 _22670 = _39466 ^ (_39466 >> uint2(16u));
                        uint2 _22684 = (uint2(_22475 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _22686 = _22684.y;
                        uint _22690 = _22684.x + (_22686 * 1664525u);
                        uint2 _39467 = uint2(_22690, _22686 + (_22690 * 1664525u));
                        uint2 _22703 = _39467 ^ (_39467 >> uint2(16u));
                        uint _22705 = _22703.y;
                        uint _22709 = _22703.x + (_22705 * 1664525u);
                        uint2 _39468 = uint2(_22709, _22705 + (_22709 * 1664525u));
                        uint2 _22722 = _39468 ^ (_39468 >> uint2(16u));
                        float _22510 = _22483.x;
                        float _19532 = (mix(mix(float((_22566.x ^ _22566.y) >> 8u) * 5.9604644775390625e-08, float((_22618.x ^ _22618.y) >> 8u) * 5.9604644775390625e-08, _22510), mix(float((_22670.x ^ _22670.y) >> 8u) * 5.9604644775390625e-08, float((_22722.x ^ _22722.y) >> 8u) * 5.9604644775390625e-08, _22510), _22483.y) - 0.5) * 1.60000002384185791015625;
                        float _19543 = (1.0 - smoothstep(1.0 + _19532, 3.0 + _19532, _19525)) * (1.0 - step(60.0, _19525));
                        float3 _19555 = fast::normalize(_5118._m1);
                        float2 _19559 = (_5118._m0.xy * 0.60000002384185791015625) + float2(23.0);
                        float2 _22742 = fract(_19559);
                        int2 _22745 = int2(floor(_19559));
                        float2 _22753 = (_22742 * _22742) * (float2(3.0) - (_22742 * 2.0));
                        uint2 _22798 = (uint2(_22745) * uint2(1664525u)) + uint2(1013904223u);
                        uint _22800 = _22798.y;
                        uint _22804 = _22798.x + (_22800 * 1664525u);
                        uint2 _39469 = uint2(_22804, _22800 + (_22804 * 1664525u));
                        uint2 _22817 = _39469 ^ (_39469 >> uint2(16u));
                        uint _22819 = _22817.y;
                        uint _22823 = _22817.x + (_22819 * 1664525u);
                        uint2 _39470 = uint2(_22823, _22819 + (_22823 * 1664525u));
                        uint2 _22836 = _39470 ^ (_39470 >> uint2(16u));
                        uint2 _22850 = (uint2(_22745 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _22852 = _22850.y;
                        uint _22856 = _22850.x + (_22852 * 1664525u);
                        uint2 _39471 = uint2(_22856, _22852 + (_22856 * 1664525u));
                        uint2 _22869 = _39471 ^ (_39471 >> uint2(16u));
                        uint _22871 = _22869.y;
                        uint _22875 = _22869.x + (_22871 * 1664525u);
                        uint2 _39472 = uint2(_22875, _22871 + (_22875 * 1664525u));
                        uint2 _22888 = _39472 ^ (_39472 >> uint2(16u));
                        uint2 _22902 = (uint2(_22745 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _22904 = _22902.y;
                        uint _22908 = _22902.x + (_22904 * 1664525u);
                        uint2 _39473 = uint2(_22908, _22904 + (_22908 * 1664525u));
                        uint2 _22921 = _39473 ^ (_39473 >> uint2(16u));
                        uint _22923 = _22921.y;
                        uint _22927 = _22921.x + (_22923 * 1664525u);
                        uint2 _39474 = uint2(_22927, _22923 + (_22927 * 1664525u));
                        uint2 _22940 = _39474 ^ (_39474 >> uint2(16u));
                        uint2 _22954 = (uint2(_22745 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _22956 = _22954.y;
                        uint _22960 = _22954.x + (_22956 * 1664525u);
                        uint2 _39475 = uint2(_22960, _22956 + (_22960 * 1664525u));
                        uint2 _22973 = _39475 ^ (_39475 >> uint2(16u));
                        uint _22975 = _22973.y;
                        uint _22979 = _22973.x + (_22975 * 1664525u);
                        uint2 _39476 = uint2(_22979, _22975 + (_22979 * 1664525u));
                        uint2 _22992 = _39476 ^ (_39476 >> uint2(16u));
                        float _22780 = _22753.x;
                        float2 _19566 = (_5118._m0.xy * 2.7000000476837158203125) + float2(5.0);
                        float2 _23012 = fract(_19566);
                        int2 _23015 = int2(floor(_19566));
                        float2 _23023 = (_23012 * _23012) * (float2(3.0) - (_23012 * 2.0));
                        uint2 _23068 = (uint2(_23015) * uint2(1664525u)) + uint2(1013904223u);
                        uint _23070 = _23068.y;
                        uint _23074 = _23068.x + (_23070 * 1664525u);
                        uint2 _39477 = uint2(_23074, _23070 + (_23074 * 1664525u));
                        uint2 _23087 = _39477 ^ (_39477 >> uint2(16u));
                        uint _23089 = _23087.y;
                        uint _23093 = _23087.x + (_23089 * 1664525u);
                        uint2 _39478 = uint2(_23093, _23089 + (_23093 * 1664525u));
                        uint2 _23106 = _39478 ^ (_39478 >> uint2(16u));
                        uint2 _23120 = (uint2(_23015 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _23122 = _23120.y;
                        uint _23126 = _23120.x + (_23122 * 1664525u);
                        uint2 _39479 = uint2(_23126, _23122 + (_23126 * 1664525u));
                        uint2 _23139 = _39479 ^ (_39479 >> uint2(16u));
                        uint _23141 = _23139.y;
                        uint _23145 = _23139.x + (_23141 * 1664525u);
                        uint2 _39480 = uint2(_23145, _23141 + (_23145 * 1664525u));
                        uint2 _23158 = _39480 ^ (_39480 >> uint2(16u));
                        uint2 _23172 = (uint2(_23015 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _23174 = _23172.y;
                        uint _23178 = _23172.x + (_23174 * 1664525u);
                        uint2 _39481 = uint2(_23178, _23174 + (_23178 * 1664525u));
                        uint2 _23191 = _39481 ^ (_39481 >> uint2(16u));
                        uint _23193 = _23191.y;
                        uint _23197 = _23191.x + (_23193 * 1664525u);
                        uint2 _39482 = uint2(_23197, _23193 + (_23197 * 1664525u));
                        uint2 _23210 = _39482 ^ (_39482 >> uint2(16u));
                        uint2 _23224 = (uint2(_23015 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _23226 = _23224.y;
                        uint _23230 = _23224.x + (_23226 * 1664525u);
                        uint2 _39483 = uint2(_23230, _23226 + (_23230 * 1664525u));
                        uint2 _23243 = _39483 ^ (_39483 >> uint2(16u));
                        uint _23245 = _23243.y;
                        uint _23249 = _23243.x + (_23245 * 1664525u);
                        uint2 _39484 = uint2(_23249, _23245 + (_23249 * 1664525u));
                        uint2 _23262 = _39484 ^ (_39484 >> uint2(16u));
                        float _23050 = _23023.x;
                        float2 _19574 = (_5118._m0.xy * 9.0) + float2(71.0);
                        float2 _23282 = fract(_19574);
                        int2 _23285 = int2(floor(_19574));
                        float2 _23293 = (_23282 * _23282) * (float2(3.0) - (_23282 * 2.0));
                        uint2 _23338 = (uint2(_23285) * uint2(1664525u)) + uint2(1013904223u);
                        uint _23340 = _23338.y;
                        uint _23344 = _23338.x + (_23340 * 1664525u);
                        uint2 _39485 = uint2(_23344, _23340 + (_23344 * 1664525u));
                        uint2 _23357 = _39485 ^ (_39485 >> uint2(16u));
                        uint _23359 = _23357.y;
                        uint _23363 = _23357.x + (_23359 * 1664525u);
                        uint2 _39486 = uint2(_23363, _23359 + (_23363 * 1664525u));
                        uint2 _23376 = _39486 ^ (_39486 >> uint2(16u));
                        uint2 _23390 = (uint2(_23285 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _23392 = _23390.y;
                        uint _23396 = _23390.x + (_23392 * 1664525u);
                        uint2 _39487 = uint2(_23396, _23392 + (_23396 * 1664525u));
                        uint2 _23409 = _39487 ^ (_39487 >> uint2(16u));
                        uint _23411 = _23409.y;
                        uint _23415 = _23409.x + (_23411 * 1664525u);
                        uint2 _39488 = uint2(_23415, _23411 + (_23415 * 1664525u));
                        uint2 _23428 = _39488 ^ (_39488 >> uint2(16u));
                        uint2 _23442 = (uint2(_23285 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _23444 = _23442.y;
                        uint _23448 = _23442.x + (_23444 * 1664525u);
                        uint2 _39489 = uint2(_23448, _23444 + (_23448 * 1664525u));
                        uint2 _23461 = _39489 ^ (_39489 >> uint2(16u));
                        uint _23463 = _23461.y;
                        uint _23467 = _23461.x + (_23463 * 1664525u);
                        uint2 _39490 = uint2(_23467, _23463 + (_23467 * 1664525u));
                        uint2 _23480 = _39490 ^ (_39490 >> uint2(16u));
                        uint2 _23494 = (uint2(_23285 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _23496 = _23494.y;
                        uint _23500 = _23494.x + (_23496 * 1664525u);
                        uint2 _39491 = uint2(_23500, _23496 + (_23500 * 1664525u));
                        uint2 _23513 = _39491 ^ (_39491 >> uint2(16u));
                        uint _23515 = _23513.y;
                        uint _23519 = _23513.x + (_23515 * 1664525u);
                        uint2 _39492 = uint2(_23519, _23515 + (_23519 * 1664525u));
                        uint2 _23532 = _39492 ^ (_39492 >> uint2(16u));
                        float _23320 = _23293.x;
                        float _19578 = (((mix(mix(float((_22836.x ^ _22836.y) >> 8u) * 5.9604644775390625e-08, float((_22888.x ^ _22888.y) >> 8u) * 5.9604644775390625e-08, _22780), mix(float((_22940.x ^ _22940.y) >> 8u) * 5.9604644775390625e-08, float((_22992.x ^ _22992.y) >> 8u) * 5.9604644775390625e-08, _22780), _22753.y) - 0.5) * 0.0500000007450580596923828125) + ((mix(mix(float((_23106.x ^ _23106.y) >> 8u) * 5.9604644775390625e-08, float((_23158.x ^ _23158.y) >> 8u) * 5.9604644775390625e-08, _23050), mix(float((_23210.x ^ _23210.y) >> 8u) * 5.9604644775390625e-08, float((_23262.x ^ _23262.y) >> 8u) * 5.9604644775390625e-08, _23050), _23023.y) - 0.5) * 0.039999999105930328369140625)) + ((mix(mix(float((_23376.x ^ _23376.y) >> 8u) * 5.9604644775390625e-08, float((_23428.x ^ _23428.y) >> 8u) * 5.9604644775390625e-08, _23320), mix(float((_23480.x ^ _23480.y) >> 8u) * 5.9604644775390625e-08, float((_23532.x ^ _23532.y) >> 8u) * 5.9604644775390625e-08, _23320), _23293.y) - 0.5) * 0.02999999932944774627685546875);
                        float _19581 = _19555.z;
                        float _19584 = smoothstep(0.819999992847442626953125, 0.699999988079071044921875, _19581 + fast::clamp(_19578, -0.0350000001490116119384765625, 0.0350000001490116119384765625));
                        float2 _19588 = powr(abs(_19555.xy), float2(4.0));
                        float2 _19597 = _19588 / float2((_19588.x + _19588.y) + 9.9999997473787516355514526367188e-05);
                        float _19603 = _19597.x;
                        float _19604 = mix(_5118._m0.y, _5118._m0.x, _19603);
                        float2 _19615 = float2(_5118._m0.xz);
                        float2 _19616 = _19615 * 0.20000000298023223876953125;
                        float2 _23548 = dfdx(_19616);
                        float2 _23550 = dfdy(_19616);
                        float2 _23554 = float2(int2(_1246.get_width(), _1246.get_height()));
                        float _23558 = _23554.x;
                        float _23561 = floor((_23554.y / _23558) + 0.5);
                        float _23577 = (0.5 * exp2(log2(fast::max(fast::max(length(_23548), length(_23550)) * _23558, 1.0)))) / _23558;
                        float2 _23585 = fast::clamp(fract(_19616), float2(_23577), float2(1.0 - _23577));
                        float2 _23599 = float2(1.0, 1.0 / _23561);
                        float2 _19622 = float2(_5118._m0.yz);
                        float2 _19623 = _19622 * 0.20000000298023223876953125;
                        float2 _23618 = dfdx(_19623);
                        float2 _23620 = dfdy(_19623);
                        float2 _23624 = float2(int2(_1246.get_width(), _1246.get_height()));
                        float _23628 = _23624.x;
                        float _23631 = floor((_23624.y / _23628) + 0.5);
                        float _23647 = (0.5 * exp2(log2(fast::max(fast::max(length(_23618), length(_23620)) * _23628, 1.0)))) / _23628;
                        float2 _23655 = fast::clamp(fract(_19623), float2(_23647), float2(1.0 - _23647));
                        float2 _23669 = float2(1.0, 1.0 / _23631);
                        float3 _19627 = float3(_19603);
                        float2 _19630 = _5118._m0.xy * 0.20000000298023223876953125;
                        float2 _23688 = dfdx(_19630);
                        float2 _23690 = dfdy(_19630);
                        float2 _23694 = float2(int2(_1246.get_width(), _1246.get_height()));
                        float _23698 = _23694.x;
                        float _23701 = floor((_23694.y / _23698) + 0.5);
                        float _23717 = (0.5 * exp2(log2(fast::max(fast::max(length(_23688), length(_23690)) * _23698, 1.0)))) / _23698;
                        float2 _23725 = fast::clamp(fract(_19630), float2(_23717), float2(1.0 - _23717));
                        float2 _23739 = float2(1.0, 1.0 / _23701);
                        float3 _19633 = float3(smoothstep(0.5, 0.800000011920928955078125, _19581));
                        float2 _19642 = (_19615 * 0.0430000014603137969970703125) + float2(0.37000000476837158203125);
                        float2 _23758 = dfdx(_19642);
                        float2 _23760 = dfdy(_19642);
                        float2 _23764 = float2(int2(_1246.get_width(), _1246.get_height()));
                        float _23768 = _23764.x;
                        float _23771 = floor((_23764.y / _23768) + 0.5);
                        float _23787 = (0.5 * exp2(log2(fast::max(fast::max(length(_23758), length(_23760)) * _23768, 1.0)))) / _23768;
                        float2 _23795 = fast::clamp(fract(_19642), float2(_23787), float2(1.0 - _23787));
                        float2 _23809 = float2(1.0, 1.0 / _23771);
                        float2 _19651 = (_19622 * 0.0430000014603137969970703125) + float2(0.37000000476837158203125);
                        float2 _23828 = dfdx(_19651);
                        float2 _23830 = dfdy(_19651);
                        float2 _23834 = float2(int2(_1246.get_width(), _1246.get_height()));
                        float _23838 = _23834.x;
                        float _23841 = floor((_23834.y / _23838) + 0.5);
                        float _23857 = (0.5 * exp2(log2(fast::max(fast::max(length(_23828), length(_23830)) * _23838, 1.0)))) / _23838;
                        float2 _23865 = fast::clamp(fract(_19651), float2(_23857), float2(1.0 - _23857));
                        float2 _23879 = float2(1.0, 1.0 / _23841);
                        float2 _19660 = (_5118._m0.xy * 0.0430000014603137969970703125) + float2(0.37000000476837158203125);
                        float2 _23898 = dfdx(_19660);
                        float2 _23900 = dfdy(_19660);
                        float2 _23904 = float2(int2(_1246.get_width(), _1246.get_height()));
                        float _23908 = _23904.x;
                        float _23911 = floor((_23904.y / _23908) + 0.5);
                        float _23927 = (0.5 * exp2(log2(fast::max(fast::max(length(_23898), length(_23900)) * _23908, 1.0)))) / _23908;
                        float2 _23935 = fast::clamp(fract(_19660), float2(_23927), float2(1.0 - _23927));
                        float2 _23949 = float2(1.0, 1.0 / _23911);
                        float2 _19668 = (_5118._m0.xy * 0.3499999940395355224609375) + float2(61.0);
                        float2 _23972 = fract(_19668);
                        int2 _23975 = int2(floor(_19668));
                        float2 _23983 = (_23972 * _23972) * (float2(3.0) - (_23972 * 2.0));
                        uint2 _24028 = (uint2(_23975) * uint2(1664525u)) + uint2(1013904223u);
                        uint _24030 = _24028.y;
                        uint _24034 = _24028.x + (_24030 * 1664525u);
                        uint2 _39493 = uint2(_24034, _24030 + (_24034 * 1664525u));
                        uint2 _24047 = _39493 ^ (_39493 >> uint2(16u));
                        uint _24049 = _24047.y;
                        uint _24053 = _24047.x + (_24049 * 1664525u);
                        uint2 _39494 = uint2(_24053, _24049 + (_24053 * 1664525u));
                        uint2 _24066 = _39494 ^ (_39494 >> uint2(16u));
                        uint2 _24080 = (uint2(_23975 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _24082 = _24080.y;
                        uint _24086 = _24080.x + (_24082 * 1664525u);
                        uint2 _39495 = uint2(_24086, _24082 + (_24086 * 1664525u));
                        uint2 _24099 = _39495 ^ (_39495 >> uint2(16u));
                        uint _24101 = _24099.y;
                        uint _24105 = _24099.x + (_24101 * 1664525u);
                        uint2 _39496 = uint2(_24105, _24101 + (_24105 * 1664525u));
                        uint2 _24118 = _39496 ^ (_39496 >> uint2(16u));
                        uint2 _24132 = (uint2(_23975 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _24134 = _24132.y;
                        uint _24138 = _24132.x + (_24134 * 1664525u);
                        uint2 _39497 = uint2(_24138, _24134 + (_24138 * 1664525u));
                        uint2 _24151 = _39497 ^ (_39497 >> uint2(16u));
                        uint _24153 = _24151.y;
                        uint _24157 = _24151.x + (_24153 * 1664525u);
                        uint2 _39498 = uint2(_24157, _24153 + (_24157 * 1664525u));
                        uint2 _24170 = _39498 ^ (_39498 >> uint2(16u));
                        uint2 _24184 = (uint2(_23975 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _24186 = _24184.y;
                        uint _24190 = _24184.x + (_24186 * 1664525u);
                        uint2 _39499 = uint2(_24190, _24186 + (_24190 * 1664525u));
                        uint2 _24203 = _39499 ^ (_39499 >> uint2(16u));
                        uint _24205 = _24203.y;
                        uint _24209 = _24203.x + (_24205 * 1664525u);
                        uint2 _39500 = uint2(_24209, _24205 + (_24209 * 1664525u));
                        uint2 _24222 = _39500 ^ (_39500 >> uint2(16u));
                        float _24010 = _23983.x;
                        float2 _19681 = (float2(_5118._m0.x + _5118._m0.y, _5118._m0.z) * 0.89999997615814208984375) + float2(37.0);
                        float2 _24242 = fract(_19681);
                        int2 _24245 = int2(floor(_19681));
                        float2 _24253 = (_24242 * _24242) * (float2(3.0) - (_24242 * 2.0));
                        uint2 _24298 = (uint2(_24245) * uint2(1664525u)) + uint2(1013904223u);
                        uint _24300 = _24298.y;
                        uint _24304 = _24298.x + (_24300 * 1664525u);
                        uint2 _39501 = uint2(_24304, _24300 + (_24304 * 1664525u));
                        uint2 _24317 = _39501 ^ (_39501 >> uint2(16u));
                        uint _24319 = _24317.y;
                        uint _24323 = _24317.x + (_24319 * 1664525u);
                        uint2 _39502 = uint2(_24323, _24319 + (_24323 * 1664525u));
                        uint2 _24336 = _39502 ^ (_39502 >> uint2(16u));
                        uint2 _24350 = (uint2(_24245 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _24352 = _24350.y;
                        uint _24356 = _24350.x + (_24352 * 1664525u);
                        uint2 _39503 = uint2(_24356, _24352 + (_24356 * 1664525u));
                        uint2 _24369 = _39503 ^ (_39503 >> uint2(16u));
                        uint _24371 = _24369.y;
                        uint _24375 = _24369.x + (_24371 * 1664525u);
                        uint2 _39504 = uint2(_24375, _24371 + (_24375 * 1664525u));
                        uint2 _24388 = _39504 ^ (_39504 >> uint2(16u));
                        uint2 _24402 = (uint2(_24245 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _24404 = _24402.y;
                        uint _24408 = _24402.x + (_24404 * 1664525u);
                        uint2 _39505 = uint2(_24408, _24404 + (_24408 * 1664525u));
                        uint2 _24421 = _39505 ^ (_39505 >> uint2(16u));
                        uint _24423 = _24421.y;
                        uint _24427 = _24421.x + (_24423 * 1664525u);
                        uint2 _39506 = uint2(_24427, _24423 + (_24427 * 1664525u));
                        uint2 _24440 = _39506 ^ (_39506 >> uint2(16u));
                        uint2 _24454 = (uint2(_24245 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _24456 = _24454.y;
                        uint _24460 = _24454.x + (_24456 * 1664525u);
                        uint2 _39507 = uint2(_24460, _24456 + (_24460 * 1664525u));
                        uint2 _24473 = _39507 ^ (_39507 >> uint2(16u));
                        uint _24475 = _24473.y;
                        uint _24479 = _24473.x + (_24475 * 1664525u);
                        uint2 _39508 = uint2(_24479, _24475 + (_24479 * 1664525u));
                        uint2 _24492 = _39508 ^ (_39508 >> uint2(16u));
                        float _24280 = _24253.x;
                        float2 _19704 = float2(_19604 * 0.17000000178813934326171875, _5118._m0.z * 0.0500000007450580596923828125) + float2(13.0);
                        float2 _24512 = fract(_19704);
                        int2 _24515 = int2(floor(_19704));
                        float2 _24523 = (_24512 * _24512) * (float2(3.0) - (_24512 * 2.0));
                        uint2 _24568 = (uint2(_24515) * uint2(1664525u)) + uint2(1013904223u);
                        uint _24570 = _24568.y;
                        uint _24574 = _24568.x + (_24570 * 1664525u);
                        uint2 _39509 = uint2(_24574, _24570 + (_24574 * 1664525u));
                        uint2 _24587 = _39509 ^ (_39509 >> uint2(16u));
                        uint _24589 = _24587.y;
                        uint _24593 = _24587.x + (_24589 * 1664525u);
                        uint2 _39510 = uint2(_24593, _24589 + (_24593 * 1664525u));
                        uint2 _24606 = _39510 ^ (_39510 >> uint2(16u));
                        uint2 _24620 = (uint2(_24515 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _24622 = _24620.y;
                        uint _24626 = _24620.x + (_24622 * 1664525u);
                        uint2 _39511 = uint2(_24626, _24622 + (_24626 * 1664525u));
                        uint2 _24639 = _39511 ^ (_39511 >> uint2(16u));
                        uint _24641 = _24639.y;
                        uint _24645 = _24639.x + (_24641 * 1664525u);
                        uint2 _39512 = uint2(_24645, _24641 + (_24645 * 1664525u));
                        uint2 _24658 = _39512 ^ (_39512 >> uint2(16u));
                        uint2 _24672 = (uint2(_24515 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _24674 = _24672.y;
                        uint _24678 = _24672.x + (_24674 * 1664525u);
                        uint2 _39513 = uint2(_24678, _24674 + (_24678 * 1664525u));
                        uint2 _24691 = _39513 ^ (_39513 >> uint2(16u));
                        uint _24693 = _24691.y;
                        uint _24697 = _24691.x + (_24693 * 1664525u);
                        uint2 _39514 = uint2(_24697, _24693 + (_24697 * 1664525u));
                        uint2 _24710 = _39514 ^ (_39514 >> uint2(16u));
                        uint2 _24724 = (uint2(_24515 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _24726 = _24724.y;
                        uint _24730 = _24724.x + (_24726 * 1664525u);
                        uint2 _39515 = uint2(_24730, _24726 + (_24730 * 1664525u));
                        uint2 _24743 = _39515 ^ (_39515 >> uint2(16u));
                        uint _24745 = _24743.y;
                        uint _24749 = _24743.x + (_24745 * 1664525u);
                        uint2 _39516 = uint2(_24749, _24745 + (_24749 * 1664525u));
                        uint2 _24762 = _39516 ^ (_39516 >> uint2(16u));
                        float _24550 = _24523.x;
                        float2 _19715 = float2(_19604 * 0.300000011920928955078125, 3.0);
                        float2 _24782 = fract(_19715);
                        int2 _24785 = int2(floor(_19715));
                        float2 _24793 = (_24782 * _24782) * (float2(3.0) - (_24782 * 2.0));
                        uint2 _24838 = (uint2(_24785) * uint2(1664525u)) + uint2(1013904223u);
                        uint _24840 = _24838.y;
                        uint _24844 = _24838.x + (_24840 * 1664525u);
                        uint2 _39517 = uint2(_24844, _24840 + (_24844 * 1664525u));
                        uint2 _24857 = _39517 ^ (_39517 >> uint2(16u));
                        uint _24859 = _24857.y;
                        uint _24863 = _24857.x + (_24859 * 1664525u);
                        uint2 _39518 = uint2(_24863, _24859 + (_24863 * 1664525u));
                        uint2 _24876 = _39518 ^ (_39518 >> uint2(16u));
                        uint2 _24890 = (uint2(_24785 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _24892 = _24890.y;
                        uint _24896 = _24890.x + (_24892 * 1664525u);
                        uint2 _39519 = uint2(_24896, _24892 + (_24896 * 1664525u));
                        uint2 _24909 = _39519 ^ (_39519 >> uint2(16u));
                        uint _24911 = _24909.y;
                        uint _24915 = _24909.x + (_24911 * 1664525u);
                        uint2 _39520 = uint2(_24915, _24911 + (_24915 * 1664525u));
                        uint2 _24928 = _39520 ^ (_39520 >> uint2(16u));
                        uint2 _24942 = (uint2(_24785 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _24944 = _24942.y;
                        uint _24948 = _24942.x + (_24944 * 1664525u);
                        uint2 _39521 = uint2(_24948, _24944 + (_24948 * 1664525u));
                        uint2 _24961 = _39521 ^ (_39521 >> uint2(16u));
                        uint _24963 = _24961.y;
                        uint _24967 = _24961.x + (_24963 * 1664525u);
                        uint2 _39522 = uint2(_24967, _24963 + (_24967 * 1664525u));
                        uint2 _24980 = _39522 ^ (_39522 >> uint2(16u));
                        uint2 _24994 = (uint2(_24785 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _24996 = _24994.y;
                        uint _25000 = _24994.x + (_24996 * 1664525u);
                        uint2 _39523 = uint2(_25000, _24996 + (_25000 * 1664525u));
                        uint2 _25013 = _39523 ^ (_39523 >> uint2(16u));
                        uint _25015 = _25013.y;
                        uint _25019 = _25013.x + (_25015 * 1664525u);
                        uint2 _39524 = uint2(_25019, _25015 + (_25019 * 1664525u));
                        uint2 _25032 = _39524 ^ (_39524 >> uint2(16u));
                        float _24820 = _24793.x;
                        float _19719 = fract(((_5118._m0.z * 0.20000000298023223876953125) + (2.0 * mix(mix(float((_24606.x ^ _24606.y) >> 8u) * 5.9604644775390625e-08, float((_24658.x ^ _24658.y) >> 8u) * 5.9604644775390625e-08, _24550), mix(float((_24710.x ^ _24710.y) >> 8u) * 5.9604644775390625e-08, float((_24762.x ^ _24762.y) >> 8u) * 5.9604644775390625e-08, _24550), _24523.y))) + (0.5 * mix(mix(float((_24876.x ^ _24876.y) >> 8u) * 5.9604644775390625e-08, float((_24928.x ^ _24928.y) >> 8u) * 5.9604644775390625e-08, _24820), mix(float((_24980.x ^ _24980.y) >> 8u) * 5.9604644775390625e-08, float((_25032.x ^ _25032.y) >> 8u) * 5.9604644775390625e-08, _24820), _24793.y)));
                        float2 _19728 = float2(_19604 * 0.3300000131130218505859375, _5118._m0.z * 0.2700000107288360595703125) + float2(29.0);
                        float2 _25052 = fract(_19728);
                        int2 _25055 = int2(floor(_19728));
                        float2 _25063 = (_25052 * _25052) * (float2(3.0) - (_25052 * 2.0));
                        uint2 _25108 = (uint2(_25055) * uint2(1664525u)) + uint2(1013904223u);
                        uint _25110 = _25108.y;
                        uint _25114 = _25108.x + (_25110 * 1664525u);
                        uint2 _39525 = uint2(_25114, _25110 + (_25114 * 1664525u));
                        uint2 _25127 = _39525 ^ (_39525 >> uint2(16u));
                        uint _25129 = _25127.y;
                        uint _25133 = _25127.x + (_25129 * 1664525u);
                        uint2 _39526 = uint2(_25133, _25129 + (_25133 * 1664525u));
                        uint2 _25146 = _39526 ^ (_39526 >> uint2(16u));
                        uint2 _25160 = (uint2(_25055 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _25162 = _25160.y;
                        uint _25166 = _25160.x + (_25162 * 1664525u);
                        uint2 _39527 = uint2(_25166, _25162 + (_25166 * 1664525u));
                        uint2 _25179 = _39527 ^ (_39527 >> uint2(16u));
                        uint _25181 = _25179.y;
                        uint _25185 = _25179.x + (_25181 * 1664525u);
                        uint2 _39528 = uint2(_25185, _25181 + (_25185 * 1664525u));
                        uint2 _25198 = _39528 ^ (_39528 >> uint2(16u));
                        uint2 _25212 = (uint2(_25055 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _25214 = _25212.y;
                        uint _25218 = _25212.x + (_25214 * 1664525u);
                        uint2 _39529 = uint2(_25218, _25214 + (_25218 * 1664525u));
                        uint2 _25231 = _39529 ^ (_39529 >> uint2(16u));
                        uint _25233 = _25231.y;
                        uint _25237 = _25231.x + (_25233 * 1664525u);
                        uint2 _39530 = uint2(_25237, _25233 + (_25237 * 1664525u));
                        uint2 _25250 = _39530 ^ (_39530 >> uint2(16u));
                        uint2 _25264 = (uint2(_25055 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _25266 = _25264.y;
                        uint _25270 = _25264.x + (_25266 * 1664525u);
                        uint2 _39531 = uint2(_25270, _25266 + (_25270 * 1664525u));
                        uint2 _25283 = _39531 ^ (_39531 >> uint2(16u));
                        uint _25285 = _25283.y;
                        uint _25289 = _25283.x + (_25285 * 1664525u);
                        uint2 _39532 = uint2(_25289, _25285 + (_25289 * 1664525u));
                        uint2 _25302 = _39532 ^ (_39532 >> uint2(16u));
                        float _25090 = _25063.x;
                        float2 _19756 = float2((_19604 * 0.800000011920928955078125) + (0.300000011920928955078125 * _5118._m0.z), _5118._m0.z * 0.3499999940395355224609375) + float2(91.0);
                        float2 _25322 = fract(_19756);
                        int2 _25325 = int2(floor(_19756));
                        float2 _25333 = (_25322 * _25322) * (float2(3.0) - (_25322 * 2.0));
                        uint2 _25378 = (uint2(_25325) * uint2(1664525u)) + uint2(1013904223u);
                        uint _25380 = _25378.y;
                        uint _25384 = _25378.x + (_25380 * 1664525u);
                        uint2 _39533 = uint2(_25384, _25380 + (_25384 * 1664525u));
                        uint2 _25397 = _39533 ^ (_39533 >> uint2(16u));
                        uint _25399 = _25397.y;
                        uint _25403 = _25397.x + (_25399 * 1664525u);
                        uint2 _39534 = uint2(_25403, _25399 + (_25403 * 1664525u));
                        uint2 _25416 = _39534 ^ (_39534 >> uint2(16u));
                        uint2 _25430 = (uint2(_25325 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _25432 = _25430.y;
                        uint _25436 = _25430.x + (_25432 * 1664525u);
                        uint2 _39535 = uint2(_25436, _25432 + (_25436 * 1664525u));
                        uint2 _25449 = _39535 ^ (_39535 >> uint2(16u));
                        uint _25451 = _25449.y;
                        uint _25455 = _25449.x + (_25451 * 1664525u);
                        uint2 _39536 = uint2(_25455, _25451 + (_25455 * 1664525u));
                        uint2 _25468 = _39536 ^ (_39536 >> uint2(16u));
                        uint2 _25482 = (uint2(_25325 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _25484 = _25482.y;
                        uint _25488 = _25482.x + (_25484 * 1664525u);
                        uint2 _39537 = uint2(_25488, _25484 + (_25488 * 1664525u));
                        uint2 _25501 = _39537 ^ (_39537 >> uint2(16u));
                        uint _25503 = _25501.y;
                        uint _25507 = _25501.x + (_25503 * 1664525u);
                        uint2 _39538 = uint2(_25507, _25503 + (_25507 * 1664525u));
                        uint2 _25520 = _39538 ^ (_39538 >> uint2(16u));
                        uint2 _25534 = (uint2(_25325 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _25536 = _25534.y;
                        uint _25540 = _25534.x + (_25536 * 1664525u);
                        uint2 _39539 = uint2(_25540, _25536 + (_25540 * 1664525u));
                        uint2 _25553 = _39539 ^ (_39539 >> uint2(16u));
                        uint _25555 = _25553.y;
                        uint _25559 = _25553.x + (_25555 * 1664525u);
                        uint2 _39540 = uint2(_25559, _25555 + (_25559 * 1664525u));
                        uint2 _25572 = _39540 ^ (_39540 >> uint2(16u));
                        float _25360 = _25333.x;
                        float2 _19770 = float2(_19604 * 2.099999904632568359375, _5118._m0.z * 1.2999999523162841796875) + float2(47.0);
                        float2 _25592 = fract(_19770);
                        int2 _25595 = int2(floor(_19770));
                        float2 _25603 = (_25592 * _25592) * (float2(3.0) - (_25592 * 2.0));
                        uint2 _25648 = (uint2(_25595) * uint2(1664525u)) + uint2(1013904223u);
                        uint _25650 = _25648.y;
                        uint _25654 = _25648.x + (_25650 * 1664525u);
                        uint2 _39541 = uint2(_25654, _25650 + (_25654 * 1664525u));
                        uint2 _25667 = _39541 ^ (_39541 >> uint2(16u));
                        uint _25669 = _25667.y;
                        uint _25673 = _25667.x + (_25669 * 1664525u);
                        uint2 _39542 = uint2(_25673, _25669 + (_25673 * 1664525u));
                        uint2 _25686 = _39542 ^ (_39542 >> uint2(16u));
                        uint2 _25700 = (uint2(_25595 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _25702 = _25700.y;
                        uint _25706 = _25700.x + (_25702 * 1664525u);
                        uint2 _39543 = uint2(_25706, _25702 + (_25706 * 1664525u));
                        uint2 _25719 = _39543 ^ (_39543 >> uint2(16u));
                        uint _25721 = _25719.y;
                        uint _25725 = _25719.x + (_25721 * 1664525u);
                        uint2 _39544 = uint2(_25725, _25721 + (_25725 * 1664525u));
                        uint2 _25738 = _39544 ^ (_39544 >> uint2(16u));
                        uint2 _25752 = (uint2(_25595 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _25754 = _25752.y;
                        uint _25758 = _25752.x + (_25754 * 1664525u);
                        uint2 _39545 = uint2(_25758, _25754 + (_25758 * 1664525u));
                        uint2 _25771 = _39545 ^ (_39545 >> uint2(16u));
                        uint _25773 = _25771.y;
                        uint _25777 = _25771.x + (_25773 * 1664525u);
                        uint2 _39546 = uint2(_25777, _25773 + (_25777 * 1664525u));
                        uint2 _25790 = _39546 ^ (_39546 >> uint2(16u));
                        uint2 _25804 = (uint2(_25595 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _25806 = _25804.y;
                        uint _25810 = _25804.x + (_25806 * 1664525u);
                        uint2 _39547 = uint2(_25810, _25806 + (_25810 * 1664525u));
                        uint2 _25823 = _39547 ^ (_39547 >> uint2(16u));
                        uint _25825 = _25823.y;
                        uint _25829 = _25823.x + (_25825 * 1664525u);
                        uint2 _39548 = uint2(_25829, _25825 + (_25829 * 1664525u));
                        uint2 _25842 = _39548 ^ (_39548 >> uint2(16u));
                        float _25630 = _25603.x;
                        float3 _19780 = ((float3(0.62000000476837158203125, 0.569999992847442626953125, 0.5) * (0.300000011920928955078125 + (1.5 * dot(mix(mix(_1246.sample(_1246Smplr, float2(_23585.x, (_23585.y + 1.0) / _23561), gradient2d(_23548 * _23599, _23550 * _23599)).xyz, _1246.sample(_1246Smplr, float2(_23655.x, (_23655.y + 1.0) / _23631), gradient2d(_23618 * _23669, _23620 * _23669)).xyz, _19627), _1246.sample(_1246Smplr, float2(_23725.x, (_23725.y + 1.0) / _23701), gradient2d(_23688 * _23739, _23690 * _23739)).xyz, _19633), float3(0.333000004291534423828125))))) * (0.64999997615814208984375 + (0.699999988079071044921875 * dot(mix(mix(_1246.sample(_1246Smplr, float2(_23795.x, (_23795.y + 1.0) / _23771), gradient2d(_23758 * _23809, _23760 * _23809)).xyz, _1246.sample(_1246Smplr, float2(_23865.x, (_23865.y + 1.0) / _23841), gradient2d(_23828 * _23879, _23830 * _23879)).xyz, _19627), _1246.sample(_1246Smplr, float2(_23935.x, (_23935.y + 1.0) / _23911), gradient2d(_23898 * _23949, _23900 * _23949)).xyz, _19633), float3(0.333000004291534423828125))))) * (1.0 - (0.5 * ((((smoothstep(0.0, 0.0500000007450580596923828125, _19719) * (1.0 - smoothstep(0.0500000007450580596923828125, 0.119999997317790985107421875, _19719))) * 0.550000011920928955078125) + (smoothstep(0.89999997615814208984375, 1.0, _19719) * 0.4000000059604644775390625)) * smoothstep(0.4000000059604644775390625, 0.62000000476837158203125, mix(mix(float((_25146.x ^ _25146.y) >> 8u) * 5.9604644775390625e-08, float((_25198.x ^ _25198.y) >> 8u) * 5.9604644775390625e-08, _25090), mix(float((_25250.x ^ _25250.y) >> 8u) * 5.9604644775390625e-08, float((_25302.x ^ _25302.y) >> 8u) * 5.9604644775390625e-08, _25090), _25063.y)))));
                        float _19785 = 0.550000011920928955078125 * fast::max(1.0 - smoothstep(0.0, 0.01200000010430812835693359375, abs(mix(mix(float((_25416.x ^ _25416.y) >> 8u) * 5.9604644775390625e-08, float((_25468.x ^ _25468.y) >> 8u) * 5.9604644775390625e-08, _25360), mix(float((_25520.x ^ _25520.y) >> 8u) * 5.9604644775390625e-08, float((_25572.x ^ _25572.y) >> 8u) * 5.9604644775390625e-08, _25360), _25333.y) - 0.5)), 0.60000002384185791015625 * (1.0 - smoothstep(0.0, 0.017999999225139617919921875, abs(mix(mix(float((_25686.x ^ _25686.y) >> 8u) * 5.9604644775390625e-08, float((_25738.x ^ _25738.y) >> 8u) * 5.9604644775390625e-08, _25630), mix(float((_25790.x ^ _25790.y) >> 8u) * 5.9604644775390625e-08, float((_25842.x ^ _25842.y) >> 8u) * 5.9604644775390625e-08, _25630), _25603.y) - 0.5))));
                        float _19790 = 0.4000000059604644775390625 * ((0.60000002384185791015625 * mix(mix(float((_24066.x ^ _24066.y) >> 8u) * 5.9604644775390625e-08, float((_24118.x ^ _24118.y) >> 8u) * 5.9604644775390625e-08, _24010), mix(float((_24170.x ^ _24170.y) >> 8u) * 5.9604644775390625e-08, float((_24222.x ^ _24222.y) >> 8u) * 5.9604644775390625e-08, _24010), _23983.y)) + (0.4000000059604644775390625 * mix(mix(float((_24336.x ^ _24336.y) >> 8u) * 5.9604644775390625e-08, float((_24388.x ^ _24388.y) >> 8u) * 5.9604644775390625e-08, _24280), mix(float((_24440.x ^ _24440.y) >> 8u) * 5.9604644775390625e-08, float((_24492.x ^ _24492.y) >> 8u) * 5.9604644775390625e-08, _24280), _24253.y)));
                        float _19807 = fast::max(fast::max(_36745, _19543 * 0.4000000059604644775390625), smoothstep(0.0500000007450580596923828125, 0.5, _19584));
                        if ((_19807 * _5118._m8.w) < 0.0040000001899898052215576171875)
                        {
                            out.m_5150 = float4(0.0);
                            break;
                        }
                        _36750 = float4(mix(mix(_36744, _21167 * float3(0.300000011920928955078125, 0.2700000107288360595703125, 0.189999997615814208984375), float3(_19543)), ((_19780 * (1.0 - _19785)) * (0.800000011920928955078125 + _19790)) / fast::max(_1084._m0.xyz, float3(0.0500000007450580596923828125)), float3(_19584)), _19807);
                    }
                    else
                    {
                        float4 _36728;
                        do
                        {
                            if ((_1084._m14 & 2048) == 2048)
                            {
                                _36728 = mix(_1246.sample(_1246Smplr, _36727), _1250.sample(_1250Smplr, _36727), float4(_1084._m21));
                                break;
                            }
                            _36728 = _1246.sample(_1246Smplr, _36727);
                            break;
                        } while(false);
                        _36750 = _36728;
                    }
                    _36749 = _36750;
                }
                _36748 = _36749;
            }
            float4 _5718 = _36748 * _5118._m8;
            float4 _36753;
            if (_383._m26 == 2)
            {
                float3 _36751;
                do
                {
                    int3 _25933 = clamp(int3(floor(((_5118._m0 - _383._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_383._m5._m3.xyz) - int3(1));
                    int _25960 = (((((_25933.z * int(_383._m5._m3.y)) + _25933.y) * int(_383._m5._m3.x)) + _25933.x) * 2) + 1;
                    if (_1436._m0[_25960] < 3)
                    {
                        _36751 = float3(0.0, 0.20000000298023223876953125, 1.0);
                        break;
                    }
                    else
                    {
                        if (_1436._m0[_25960] < 6)
                        {
                            _36751 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                            break;
                        }
                        else
                        {
                            if (_1436._m0[_25960] < 9)
                            {
                                _36751 = float3(1.0, 0.60000002384185791015625, 0.0);
                                break;
                            }
                        }
                    }
                    _36751 = float3(1.0, 0.100000001490116119384765625, 0.0);
                    break;
                } while(false);
                float3 _25882 = _36751 * (0.5 + dot(_5718.xyz, float3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625)));
                float4 _36351 = _5718;
                _36351.x = _25882.x;
                _36351.y = _25882.y;
                _36351.z = _25882.z;
                _36753 = _36351;
            }
            else
            {
                _36753 = _5718;
            }
            out.m_5150 = _36753;
            if ((_1084._m14 & 65536) == 65536)
            {
                float _25979 = _5375 - _383._m17;
                float _25981 = fast::clamp(_25979 * 0.0078125, 0.0, 1.0);
                float3 _37287;
                float3 _37288;
                float3 _37293;
                if (_25981 < 1.0)
                {
                    float4 _37214;
                    float3 _37215;
                    if ((_1084._m14 & 131072) == 131072)
                    {
                        _37215 = fast::normalize(_5118._m3);
                        _37214 = float4(_36753.xyz, powr(1.0 + _1084._m11, 4.0));
                    }
                    else
                    {
                        float3 _26113 = float3(_36716, 1.0);
                        float4 _26114 = _1060.sample(_1060Smplr, _26113.xy, uint(rint(_26113.z)));
                        float3 _26124 = float3(_1084._m9, _1084._m9, 1.0);
                        float3 _26149 = float3(_36716, 2.0);
                        float4 _26150 = _1060.sample(_1060Smplr, _26149.xy, uint(rint(_26149.z)));
                        float3 _26155 = _26150.xyz * _1084._m10;
                        float4 _36357;
                        _36357.x = _26155.x;
                        _36357.y = _26155.y;
                        _36357.z = _26155.z;
                        float2 _26182;
                        _26182.x = _1060.calculate_clamped_lod(_1060Smplr, _36716);
                        _26182.y = _1060.calculate_unclamped_lod(_1060Smplr, _36716);
                        float _26204 = powr(1.0 + (_1084._m11 * _26150.w), 4.0);
                        float4 _37213;
                        if ((_1084._m7 & 65536) != int(0u))
                        {
                            float3 _26222 = _36357.xyz * powr((_26204 + 8.0) / (powr(1.0 + _1084._m11, 4.0) + 8.0), 0.4545454680919647216796875);
                            float4 _36364;
                            _36364.x = _26222.x;
                            _36364.y = _26222.y;
                            _36364.z = _26222.z;
                            _37213 = _36364;
                        }
                        else
                        {
                            _37213 = _36357;
                        }
                        float4 _36370 = _37213;
                        _36370.w = _26204 * fast::min(1.0 / (1.0 + (_26204 * ((1.0 / fast::clamp(length(((_1060.sample(_1060Smplr, _26113.xy, uint(rint(_26113.z)), level(0.0)).xyz * 2.0) - float3(1.0)) * _26124), 0.0, 1.0)) - 1.0))), 1.0 / (1.0 + (_26204 * ((1.0 / fast::clamp(length(((_1060.sample(_1060Smplr, _26113.xy, uint(rint(_26113.z)), level(fast::max(1.0, _26182.x))).xyz * 2.0) - float3(1.0)) * _26124), 0.0, 1.0)) - 1.0))));
                        _37215 = fast::normalize(float3x3(_5118._m4, _5118._m5, _5118._m3) * (((_26114.xyz * 2.0) - float3(1.0)) * _26124));
                        _37214 = _36370;
                    }
                    float3 _26281 = powr(fast::max(_37214.xyz, float3(0.0)), float3(2.2000000476837158203125));
                    float4 _36372;
                    _36372.x = _26281.x;
                    _36372.y = _26281.y;
                    _36372.z = _26281.z;
                    float _26289 = fract(sin(dot(_5118._m0, float3(12.98980045318603515625, 78.233001708984375, 45.16400146484375))) * 43758.546875) * 6.28318500518798828125;
                    float _25993 = sin(_26289);
                    float _25995 = cos(_26289);
                    float3 _26404 = fast::normalize(_5118._m1);
                    float _26425 = 0.5 * _26404.z;
                    float4 _26463 = _1525.sample(_1525Smplr, _5118._m7);
                    float4 _26470 = _1525.sample(_1525Smplr, _5118._m7);
                    float _26435 = fast::max(0.25, _26463.y) * (1.0 - (_26470.x * _383._m16));
                    float3 _37218;
                    _37218 = float3(0.0);
                    for (int _37217 = 0; _37217 < _383._m27; )
                    {
                        float3 _26523 = (_383._m29[_37217]._m1.xyz * _383._m29[_37217]._m1.w) * _383._m13;
                        _37218 += (powr(fast::max(mix(float3(dot(_26523, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _26523, float3(_383._m14)), float3(0.0)), float3(2.2000000476837158203125)) * fast::max(_383._m29[_37217]._m0.z, 0.0));
                        _37217++;
                        continue;
                    }
                    float3 _26458 = (powr(fast::max((powr(float3(2.0) + _955.sample(_955Smplr, _26404, level(6.0)).xyz, float3(2.0)) * float3(_383._m12)) * _26435, float3(0.0)), float3(2.2000000476837158203125)) * mix(0.5, 1.0, 0.5 + _26425)) + (((_37218 * float3(0.1500000059604644775390625, 0.1599999964237213134765625, 0.0900000035762786865234375)) * powr(fast::max(float3(_26435), float3(0.0)), float3(2.2000000476837158203125))) * (0.5 - _26425));
                    float3 _37230;
                    float3 _37233;
                    if (_383._m23 == 0)
                    {
                        int3 _26564 = clamp(int3(floor(((_5118._m0 - _383._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_383._m5._m3.xyz) - int3(1));
                        int _26585 = ((((_26564.z * int(_383._m5._m3.y)) + _26564.y) * int(_383._m5._m3.x)) + _26564.x) * 2;
                        int _26591 = _26585 + 1;
                        float3 _37231;
                        float3 _37234;
                        _37234 = float3(0.0);
                        _37231 = float3(0.0);
                        float3 _37987;
                        float3 _37988;
                        for (int _37219 = 0; _37219 < _1436._m0[_26591]; _37234 = _37988, _37231 = _37987, _37219++)
                        {
                            int _26334 = _1436._m0[_26585] + _37219;
                            do
                            {
                                float3 _26631 = _4248._m1[_1453._m0[_26334]]._m0.xyz - _5118._m0;
                                float _26640 = fast::clamp(1.0 - (length(_26631) / _4248._m1[_1453._m0[_26334]]._m0.w), 0.0, 1.0);
                                if (_26640 <= 0.0)
                                {
                                    _37988 = _37234;
                                    _37987 = _37231;
                                    break;
                                }
                                float3 _26654 = fast::normalize(_383._m2 * float4(_26631, 0.0)).xyz;
                                bool _26665 = _1084._m14 != 0;
                                float _26669 = dot(_26654, _37215);
                                float _37803;
                                if ((((_1084._m7 & 112) != int(0u)) || ((_1084._m7 & 8) != int(0u))) || _26665)
                                {
                                    _37803 = abs(_26669);
                                }
                                else
                                {
                                    _37803 = fast::max(0.0, _26669);
                                }
                                if ((_26640 * _37803) <= 0.0)
                                {
                                    _37988 = _37234;
                                    _37987 = _37231;
                                    break;
                                }
                                float3 _26761 = (_4248._m1[_1453._m0[_26334]]._m1.xyz * _4248._m1[_1453._m0[_26334]]._m1.w) * _383._m13;
                                float3 _26774 = powr(fast::max(mix(float3(dot(_26761, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _26761, float3(_383._m14)) * _26640, float3(0.0)), float3(2.2000000476837158203125));
                                float _37861;
                                do
                                {
                                    if (_4248._m1[_1453._m0[_26334]]._m2.x < 0.0)
                                    {
                                        _37861 = 1.0;
                                        break;
                                    }
                                    float2 _26837 = float2(int2(_3432.get_width(), _3432.get_height()));
                                    float2 _26844 = _4248._m1[_1453._m0[_26334]]._m2 / _26837;
                                    float3 _26854 = _5118._m0 - _4248._m1[_1453._m0[_26334]]._m0.xyz;
                                    float _26866 = ((_4248._m1[_1453._m0[_26334]]._m0.w * 3.0) * (length(_26854) / _4248._m1[_1453._m0[_26334]]._m0.w)) * 0.004999999888241291046142578125;
                                    float3 _26888 = (_5118._m0 + ((_5118._m1 * _26866) * (1.0 - fast::max(dot(_5118._m1, fast::normalize(-_26854)), 0.0)))) - _4248._m1[_1453._m0[_26334]]._m0.xyz;
                                    float _26894 = length(_26888) / _4248._m1[_1453._m0[_26334]]._m0.w;
                                    float3 _27025 = abs(_26888);
                                    float _27027 = _27025.x;
                                    float _27029 = _27025.y;
                                    bool _27030 = _27027 >= _27029;
                                    bool _27038;
                                    if (_27030)
                                    {
                                        _27038 = _27027 >= _27025.z;
                                    }
                                    else
                                    {
                                        _27038 = _27030;
                                    }
                                    int _37806;
                                    if (_27038)
                                    {
                                        _37806 = (_26888.x > 0.0) ? 0 : 1;
                                    }
                                    else
                                    {
                                        bool _27064 = _27029 >= _27027;
                                        bool _27072;
                                        if (_27064)
                                        {
                                            _27072 = _27029 >= _27025.z;
                                        }
                                        else
                                        {
                                            _27072 = _27064;
                                        }
                                        int _37808;
                                        if (_27072)
                                        {
                                            _37808 = (_26888.y > 0.0) ? 2 : 3;
                                        }
                                        else
                                        {
                                            _37808 = (_26888.z > 0.0) ? 4 : 5;
                                        }
                                        _37806 = _37808;
                                    }
                                    float3 _37811;
                                    float3 _37816;
                                    if (_37806 == 0)
                                    {
                                        _37816 = float3(0.0, -1.0, 0.0);
                                        _37811 = float3(0.0, 0.0, -1.0);
                                    }
                                    else
                                    {
                                        float3 _37812;
                                        float3 _37817;
                                        if (_37806 == 1)
                                        {
                                            _37817 = float3(0.0, -1.0, 0.0);
                                            _37812 = float3(0.0, 0.0, 1.0);
                                        }
                                        else
                                        {
                                            float3 _37813;
                                            float3 _37818;
                                            if (_37806 == 2)
                                            {
                                                _37818 = float3(0.0, 0.0, 1.0);
                                                _37813 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                bool _27136 = _37806 == 3;
                                                float3 _37814;
                                                if (_27136)
                                                {
                                                    _37814 = float3(1.0, 0.0, 0.0);
                                                }
                                                else
                                                {
                                                    _37814 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_37806 == 4));
                                                }
                                                _37818 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_27136));
                                                _37813 = _37814;
                                            }
                                            _37817 = _37818;
                                            _37812 = _37813;
                                        }
                                        _37816 = _37817;
                                        _37811 = _37812;
                                    }
                                    float2 _26906 = float2(0.5) / _26837;
                                    float2 _26909 = _26844 + _26906;
                                    float2 _26915 = (_26844 + float2(0.03125)) - _26906;
                                    float _26922 = _26640 * fast::clamp(1.0 - (_5375 * 0.00048828125), 0.0, 1.0);
                                    int _37821;
                                    if (_26922 > 0.300000011920928955078125)
                                    {
                                        _37821 = 1;
                                    }
                                    else
                                    {
                                        _37821 = (_26922 > 0.100000001490116119384765625) ? 2 : 4;
                                    }
                                    int _26935 = max(1, (_383._m18 / _37821));
                                    float _37823;
                                    _37823 = 0.0;
                                    float _27009;
                                    for (int _37822 = 0; _37822 < _26935; _37823 = _27009, _37822++)
                                    {
                                        float3 _26981 = _26888 + (((_37811 * ((_25995 * _3697[_37822].x) - (_25993 * _3697[_37822].y))) - (_37816 * ((_25993 * _3697[_37822].x) + (_25995 * _3697[_37822].y)))) * _26866);
                                        float3 _27153 = abs(_26981);
                                        float _27155 = _27153.x;
                                        float _27157 = _27153.y;
                                        bool _27158 = _27155 >= _27157;
                                        bool _27166;
                                        if (_27158)
                                        {
                                            _27166 = _27155 >= _27153.z;
                                        }
                                        else
                                        {
                                            _27166 = _27158;
                                        }
                                        float _37824;
                                        float _37829;
                                        float _37834;
                                        int _37839;
                                        if (_27166)
                                        {
                                            bool _27172 = _26981.x > 0.0;
                                            float _37825;
                                            if (_27172)
                                            {
                                                _37825 = -_26981.z;
                                            }
                                            else
                                            {
                                                _37825 = _26981.z;
                                            }
                                            _37839 = _27172 ? 0 : 1;
                                            _37834 = _27155;
                                            _37829 = -_26981.y;
                                            _37824 = _37825;
                                        }
                                        else
                                        {
                                            bool _27192 = _27157 >= _27155;
                                            bool _27200;
                                            if (_27192)
                                            {
                                                _27200 = _27157 >= _27153.z;
                                            }
                                            else
                                            {
                                                _27200 = _27192;
                                            }
                                            float _37826;
                                            float _37831;
                                            float _37836;
                                            int _37841;
                                            if (_27200)
                                            {
                                                bool _27206 = _26981.y > 0.0;
                                                float _37832;
                                                if (_27206)
                                                {
                                                    _37832 = _26981.z;
                                                }
                                                else
                                                {
                                                    _37832 = -_26981.z;
                                                }
                                                _37841 = _27206 ? 2 : 3;
                                                _37836 = _27157;
                                                _37831 = _37832;
                                                _37826 = _26981.x;
                                            }
                                            else
                                            {
                                                bool _27224 = _26981.z > 0.0;
                                                float _37828;
                                                if (_27224)
                                                {
                                                    _37828 = _26981.x;
                                                }
                                                else
                                                {
                                                    _37828 = -_26981.x;
                                                }
                                                _37841 = _27224 ? 4 : 5;
                                                _37836 = _27153.z;
                                                _37831 = -_26981.y;
                                                _37826 = _37828;
                                            }
                                            _37839 = _37841;
                                            _37834 = _37836;
                                            _37829 = _37831;
                                            _37824 = _37826;
                                        }
                                        float2 _27249 = (float2(_37824, _37829) / float2(2.0 * _37834)) + float2(0.5);
                                        _27249.y = 1.0 - _27249.y;
                                        float3 _27005 = float3(fast::clamp(_26844 + (_27249 * float2(0.03125)), _26909, _26915), _26894);
                                        float _37844;
                                        do
                                        {
                                            if (_37839 == 0)
                                            {
                                                _37844 = _3432.sample_compare(_3432Smplr, _27005.xy, _26894);
                                                break;
                                            }
                                            else
                                            {
                                                if (_37839 == 1)
                                                {
                                                    _37844 = _3443.sample_compare(_3443Smplr, _27005.xy, _26894);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_37839 == 2)
                                                    {
                                                        _37844 = _3454.sample_compare(_3454Smplr, _27005.xy, _26894);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_37839 == 3)
                                                        {
                                                            _37844 = _3465.sample_compare(_3465Smplr, _27005.xy, _26894);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            if (_37839 == 4)
                                                            {
                                                                _37844 = _3476.sample_compare(_3476Smplr, _27005.xy, _26894);
                                                                break;
                                                            }
                                                            else
                                                            {
                                                                _37844 = _3483.sample_compare(_3483Smplr, _27005.xy, _26894);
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
                                        _27009 = _37823 + _37844;
                                    }
                                    _37861 = _37823 / float(_26935);
                                    break;
                                } while(false);
                                if (_37861 <= 0.0)
                                {
                                    _37988 = _37234;
                                    _37987 = _37231;
                                    break;
                                }
                                bool _26702 = !_26665;
                                bool _26708;
                                if (_26702)
                                {
                                    _26708 = _383._m19 != 0;
                                }
                                else
                                {
                                    _26708 = _26702;
                                }
                                float _37974;
                                if (_26708)
                                {
                                    float _37941;
                                    do
                                    {
                                        float3 _27343 = fast::normalize(float3(dot(_26654, _5118._m4), dot(_26654, _5118._m5), dot(_26654, _5118._m3)));
                                        float2 _27356 = ((_27343.xy / float2(fast::max(_27343.z, 0.100000001490116119384765625))) * _5957) * _5957;
                                        float _27362 = length(_27356) / exp2(_5380.y);
                                        float _27464 = fast::clamp((_27362 - 0.5) * 0.666666686534881591796875, 0.0, 1.0);
                                        if (_27464 <= 0.0)
                                        {
                                            _37941 = 1.0;
                                            break;
                                        }
                                        float3 _27471 = float3(_36716, 1.0);
                                        float4 _27473 = _1060.sample(_1060Smplr, _27471.xy, uint(rint(_27471.z)), level(_5380.y));
                                        float _27474 = _27473.w;
                                        float _27375 = 1.0 - _27474;
                                        float _27378 = _27464 * _27375;
                                        float _27395 = fast::clamp(ceil(((_27362 * _27378) * 2.0) * _383._m21), 1.0, 16.0 * _383._m21);
                                        float3 _27412 = float3((_27356 * _27378) * (float2(1.0) / float2(int3(_1060.get_width(), _1060.get_height(), _1060.get_array_size()).xy)), _27375) / float3(_27395);
                                        float _37936;
                                        float3 _37939;
                                        _37939 = float3(_36716, _27474);
                                        _37936 = 0.0;
                                        int _37935 = 0;
                                        for (;;)
                                        {
                                            bool _27424 = _37935 < int(_27395);
                                            bool _27430;
                                            if (_27424)
                                            {
                                                _27430 = (_37936 * 32.0) < 1.0;
                                            }
                                            else
                                            {
                                                _27430 = _27424;
                                            }
                                            if (_27430)
                                            {
                                                float3 _27434 = _37939 + _27412;
                                                float3 _27481 = float3(_27434.xy, 1.0);
                                                _37939 = _27434;
                                                _37936 = fast::max(_37936, _1060.sample(_1060Smplr, _27481.xy, uint(rint(_27481.z)), level(_5380.y)).w - _27434.z);
                                                _37935++;
                                                continue;
                                            }
                                            else
                                            {
                                                break;
                                            }
                                        }
                                        _37941 = fast::clamp(1.0 - (_37936 * 32.0), 0.0, 1.0);
                                        break;
                                    } while(false);
                                    float _26715 = _37861 * _37941;
                                    if (_26715 <= 0.0)
                                    {
                                        _37988 = _37234;
                                        _37987 = _37231;
                                        break;
                                    }
                                    _37974 = _26715;
                                }
                                else
                                {
                                    _37974 = _37861;
                                }
                                _37988 = _37234 + ((_26774 * _37803) * _37974);
                                _37987 = _37231 + (((_26774 * _37974) * _36372.xyz) * powr(fast::max(0.0, dot(fast::normalize(_26654 + _5371), _37215)), _37214.w));
                                break;
                            } while(false);
                        }
                        _37233 = _37234;
                        _37230 = _37231;
                    }
                    else
                    {
                        _37233 = float3(0.0);
                        _37230 = float3(0.0);
                    }
                    float3 _37229;
                    float3 _37232;
                    _37232 = _37233;
                    _37229 = _37230;
                    spvUnsafeArray<uint4, 4> _26302;
                    float3 _38977;
                    float3 _38978;
                    for (int _37220 = 0; _37220 < _4278._m0; _37232 = _38978, _37229 = _38977, _37220++)
                    {
                        _26302[0] = _4285._m1[0u];
                        _26302[1] = _4285._m1[1u];
                        _26302[2] = _4285._m1[2u];
                        _26302[3] = _4285._m1[3u];
                        if ((_26302[_37220 >> 7][(_37220 >> 5) & 3] & (1u << uint(_37220 & 31))) != 0u)
                        {
                            float3 _37770;
                            float3 _37771;
                            do
                            {
                                float3 _27557 = _4278._m1[_37220]._m0.xyz - _5118._m0;
                                float _27566 = fast::clamp(1.0 - (length(_27557) / _4278._m1[_37220]._m0.w), 0.0, 1.0);
                                if (_27566 <= 0.0)
                                {
                                    _37771 = _37232;
                                    _37770 = _37229;
                                    break;
                                }
                                float3 _27580 = fast::normalize(_383._m2 * float4(_27557, 0.0)).xyz;
                                bool _27591 = _1084._m14 != 0;
                                float _27595 = dot(_27580, _37215);
                                float _37586;
                                if ((((_1084._m7 & 112) != int(0u)) || ((_1084._m7 & 8) != int(0u))) || _27591)
                                {
                                    _37586 = abs(_27595);
                                }
                                else
                                {
                                    _37586 = fast::max(0.0, _27595);
                                }
                                if ((_27566 * _37586) <= 0.0)
                                {
                                    _37771 = _37232;
                                    _37770 = _37229;
                                    break;
                                }
                                float3 _27687 = (_4278._m1[_37220]._m1.xyz * _4278._m1[_37220]._m1.w) * _383._m13;
                                float3 _27700 = powr(fast::max(mix(float3(dot(_27687, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _27687, float3(_383._m14)) * _27566, float3(0.0)), float3(2.2000000476837158203125));
                                float _37644;
                                do
                                {
                                    if (_4278._m1[_37220]._m2.x < 0.0)
                                    {
                                        _37644 = 1.0;
                                        break;
                                    }
                                    float2 _27763 = float2(int2(_3432.get_width(), _3432.get_height()));
                                    float2 _27770 = _4278._m1[_37220]._m2 / _27763;
                                    float3 _27780 = _5118._m0 - _4278._m1[_37220]._m0.xyz;
                                    float _27792 = ((_4278._m1[_37220]._m0.w * 3.0) * (length(_27780) / _4278._m1[_37220]._m0.w)) * 0.004999999888241291046142578125;
                                    float3 _27814 = (_5118._m0 + ((_5118._m1 * _27792) * (1.0 - fast::max(dot(_5118._m1, fast::normalize(-_27780)), 0.0)))) - _4278._m1[_37220]._m0.xyz;
                                    float _27820 = length(_27814) / _4278._m1[_37220]._m0.w;
                                    float3 _27951 = abs(_27814);
                                    float _27953 = _27951.x;
                                    float _27955 = _27951.y;
                                    bool _27956 = _27953 >= _27955;
                                    bool _27964;
                                    if (_27956)
                                    {
                                        _27964 = _27953 >= _27951.z;
                                    }
                                    else
                                    {
                                        _27964 = _27956;
                                    }
                                    int _37589;
                                    if (_27964)
                                    {
                                        _37589 = (_27814.x > 0.0) ? 0 : 1;
                                    }
                                    else
                                    {
                                        bool _27990 = _27955 >= _27953;
                                        bool _27998;
                                        if (_27990)
                                        {
                                            _27998 = _27955 >= _27951.z;
                                        }
                                        else
                                        {
                                            _27998 = _27990;
                                        }
                                        int _37591;
                                        if (_27998)
                                        {
                                            _37591 = (_27814.y > 0.0) ? 2 : 3;
                                        }
                                        else
                                        {
                                            _37591 = (_27814.z > 0.0) ? 4 : 5;
                                        }
                                        _37589 = _37591;
                                    }
                                    float3 _37594;
                                    float3 _37599;
                                    if (_37589 == 0)
                                    {
                                        _37599 = float3(0.0, -1.0, 0.0);
                                        _37594 = float3(0.0, 0.0, -1.0);
                                    }
                                    else
                                    {
                                        float3 _37595;
                                        float3 _37600;
                                        if (_37589 == 1)
                                        {
                                            _37600 = float3(0.0, -1.0, 0.0);
                                            _37595 = float3(0.0, 0.0, 1.0);
                                        }
                                        else
                                        {
                                            float3 _37596;
                                            float3 _37601;
                                            if (_37589 == 2)
                                            {
                                                _37601 = float3(0.0, 0.0, 1.0);
                                                _37596 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                bool _28062 = _37589 == 3;
                                                float3 _37597;
                                                if (_28062)
                                                {
                                                    _37597 = float3(1.0, 0.0, 0.0);
                                                }
                                                else
                                                {
                                                    _37597 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_37589 == 4));
                                                }
                                                _37601 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_28062));
                                                _37596 = _37597;
                                            }
                                            _37600 = _37601;
                                            _37595 = _37596;
                                        }
                                        _37599 = _37600;
                                        _37594 = _37595;
                                    }
                                    float2 _27832 = float2(0.5) / _27763;
                                    float2 _27835 = _27770 + _27832;
                                    float2 _27841 = (_27770 + float2(0.03125)) - _27832;
                                    float _27848 = _27566 * fast::clamp(1.0 - (_5375 * 0.00048828125), 0.0, 1.0);
                                    int _37604;
                                    if (_27848 > 0.300000011920928955078125)
                                    {
                                        _37604 = 1;
                                    }
                                    else
                                    {
                                        _37604 = (_27848 > 0.100000001490116119384765625) ? 2 : 4;
                                    }
                                    int _27861 = max(1, (_383._m18 / _37604));
                                    float _37606;
                                    _37606 = 0.0;
                                    float _27935;
                                    for (int _37605 = 0; _37605 < _27861; _37606 = _27935, _37605++)
                                    {
                                        float3 _27907 = _27814 + (((_37594 * ((_25995 * _3697[_37605].x) - (_25993 * _3697[_37605].y))) - (_37599 * ((_25993 * _3697[_37605].x) + (_25995 * _3697[_37605].y)))) * _27792);
                                        float3 _28079 = abs(_27907);
                                        float _28081 = _28079.x;
                                        float _28083 = _28079.y;
                                        bool _28084 = _28081 >= _28083;
                                        bool _28092;
                                        if (_28084)
                                        {
                                            _28092 = _28081 >= _28079.z;
                                        }
                                        else
                                        {
                                            _28092 = _28084;
                                        }
                                        float _37607;
                                        float _37612;
                                        float _37617;
                                        int _37622;
                                        if (_28092)
                                        {
                                            bool _28098 = _27907.x > 0.0;
                                            float _37608;
                                            if (_28098)
                                            {
                                                _37608 = -_27907.z;
                                            }
                                            else
                                            {
                                                _37608 = _27907.z;
                                            }
                                            _37622 = _28098 ? 0 : 1;
                                            _37617 = _28081;
                                            _37612 = -_27907.y;
                                            _37607 = _37608;
                                        }
                                        else
                                        {
                                            bool _28118 = _28083 >= _28081;
                                            bool _28126;
                                            if (_28118)
                                            {
                                                _28126 = _28083 >= _28079.z;
                                            }
                                            else
                                            {
                                                _28126 = _28118;
                                            }
                                            float _37609;
                                            float _37614;
                                            float _37619;
                                            int _37624;
                                            if (_28126)
                                            {
                                                bool _28132 = _27907.y > 0.0;
                                                float _37615;
                                                if (_28132)
                                                {
                                                    _37615 = _27907.z;
                                                }
                                                else
                                                {
                                                    _37615 = -_27907.z;
                                                }
                                                _37624 = _28132 ? 2 : 3;
                                                _37619 = _28083;
                                                _37614 = _37615;
                                                _37609 = _27907.x;
                                            }
                                            else
                                            {
                                                bool _28150 = _27907.z > 0.0;
                                                float _37611;
                                                if (_28150)
                                                {
                                                    _37611 = _27907.x;
                                                }
                                                else
                                                {
                                                    _37611 = -_27907.x;
                                                }
                                                _37624 = _28150 ? 4 : 5;
                                                _37619 = _28079.z;
                                                _37614 = -_27907.y;
                                                _37609 = _37611;
                                            }
                                            _37622 = _37624;
                                            _37617 = _37619;
                                            _37612 = _37614;
                                            _37607 = _37609;
                                        }
                                        float2 _28175 = (float2(_37607, _37612) / float2(2.0 * _37617)) + float2(0.5);
                                        _28175.y = 1.0 - _28175.y;
                                        float3 _27931 = float3(fast::clamp(_27770 + (_28175 * float2(0.03125)), _27835, _27841), _27820);
                                        float _37627;
                                        do
                                        {
                                            if (_37622 == 0)
                                            {
                                                _37627 = _3432.sample_compare(_3432Smplr, _27931.xy, _27820);
                                                break;
                                            }
                                            else
                                            {
                                                if (_37622 == 1)
                                                {
                                                    _37627 = _3443.sample_compare(_3443Smplr, _27931.xy, _27820);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_37622 == 2)
                                                    {
                                                        _37627 = _3454.sample_compare(_3454Smplr, _27931.xy, _27820);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_37622 == 3)
                                                        {
                                                            _37627 = _3465.sample_compare(_3465Smplr, _27931.xy, _27820);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            if (_37622 == 4)
                                                            {
                                                                _37627 = _3476.sample_compare(_3476Smplr, _27931.xy, _27820);
                                                                break;
                                                            }
                                                            else
                                                            {
                                                                _37627 = _3483.sample_compare(_3483Smplr, _27931.xy, _27820);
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
                                        _27935 = _37606 + _37627;
                                    }
                                    _37644 = _37606 / float(_27861);
                                    break;
                                } while(false);
                                if (_37644 <= 0.0)
                                {
                                    _37771 = _37232;
                                    _37770 = _37229;
                                    break;
                                }
                                bool _27628 = !_27591;
                                bool _27634;
                                if (_27628)
                                {
                                    _27634 = _383._m19 != 0;
                                }
                                else
                                {
                                    _27634 = _27628;
                                }
                                float _37757;
                                if (_27634)
                                {
                                    float _37724;
                                    do
                                    {
                                        float3 _28269 = fast::normalize(float3(dot(_27580, _5118._m4), dot(_27580, _5118._m5), dot(_27580, _5118._m3)));
                                        float2 _28282 = ((_28269.xy / float2(fast::max(_28269.z, 0.100000001490116119384765625))) * _5957) * _5957;
                                        float _28288 = length(_28282) / exp2(_5380.y);
                                        float _28390 = fast::clamp((_28288 - 0.5) * 0.666666686534881591796875, 0.0, 1.0);
                                        if (_28390 <= 0.0)
                                        {
                                            _37724 = 1.0;
                                            break;
                                        }
                                        float3 _28397 = float3(_36716, 1.0);
                                        float4 _28399 = _1060.sample(_1060Smplr, _28397.xy, uint(rint(_28397.z)), level(_5380.y));
                                        float _28400 = _28399.w;
                                        float _28301 = 1.0 - _28400;
                                        float _28304 = _28390 * _28301;
                                        float _28321 = fast::clamp(ceil(((_28288 * _28304) * 2.0) * _383._m21), 1.0, 16.0 * _383._m21);
                                        float3 _28338 = float3((_28282 * _28304) * (float2(1.0) / float2(int3(_1060.get_width(), _1060.get_height(), _1060.get_array_size()).xy)), _28301) / float3(_28321);
                                        float _37719;
                                        float3 _37722;
                                        _37722 = float3(_36716, _28400);
                                        _37719 = 0.0;
                                        int _37718 = 0;
                                        for (;;)
                                        {
                                            bool _28350 = _37718 < int(_28321);
                                            bool _28356;
                                            if (_28350)
                                            {
                                                _28356 = (_37719 * 32.0) < 1.0;
                                            }
                                            else
                                            {
                                                _28356 = _28350;
                                            }
                                            if (_28356)
                                            {
                                                float3 _28360 = _37722 + _28338;
                                                float3 _28407 = float3(_28360.xy, 1.0);
                                                _37722 = _28360;
                                                _37719 = fast::max(_37719, _1060.sample(_1060Smplr, _28407.xy, uint(rint(_28407.z)), level(_5380.y)).w - _28360.z);
                                                _37718++;
                                                continue;
                                            }
                                            else
                                            {
                                                break;
                                            }
                                        }
                                        _37724 = fast::clamp(1.0 - (_37719 * 32.0), 0.0, 1.0);
                                        break;
                                    } while(false);
                                    float _27641 = _37644 * _37724;
                                    if (_27641 <= 0.0)
                                    {
                                        _37771 = _37232;
                                        _37770 = _37229;
                                        break;
                                    }
                                    _37757 = _27641;
                                }
                                else
                                {
                                    _37757 = _37644;
                                }
                                _37771 = _37232 + ((_27700 * _37586) * _37757);
                                _37770 = _37229 + (((_27700 * _37757) * _36372.xyz) * powr(fast::max(0.0, dot(fast::normalize(_27580 + _5371), _37215)), _37214.w));
                                break;
                            } while(false);
                            _38978 = _37771;
                            _38977 = _37770;
                        }
                        else
                        {
                            _38978 = _37232;
                            _38977 = _37229;
                        }
                    }
                    float3 _37283;
                    do
                    {
                        float4 _28530 = _1510.sample(_1510Smplr, _5118._m7);
                        float3 _28538 = ((_28530.xyz * 2.0) - float3(1.0)) * _383._m15;
                        float _28456 = length(_28538);
                        if (_28456 == 0.0)
                        {
                            _37283 = _37232;
                            break;
                        }
                        float _28482 = _28456 * ((dot(_5118._m3, fast::normalize(float3x3(_383._m2[0].xyz, _383._m2[1].xyz, _383._m2[2].xyz) * _28538)) < (-0.25)) ? 0.25 : 1.0);
                        if (_28482 == 0.0)
                        {
                            _37283 = _37232;
                            break;
                        }
                        float3 _28498 = (_5118._m0 * 0.0500000007450580596923828125) + float3(float(_383._m11) * 0.0005000000237487256526947021484375);
                        float3 _28553 = floor(_28498);
                        float3 _28556 = _28498 - _28553;
                        float3 _28564 = (_28556 * _28556) * (float3(3.0) - (_28556 * 2.0));
                        float3 _28638 = fract(_28553 * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _28647 = _28638 + float3(dot(_28638, _28638.yxz + float3(19.1900005340576171875)));
                        float _28649 = _28647.x;
                        float _28651 = _28647.y;
                        float _28654 = _28647.z;
                        float3 _28681 = fract((_28553 + float3(1.0, 0.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _28690 = _28681 + float3(dot(_28681, _28681.yxz + float3(19.1900005340576171875)));
                        float _28692 = _28690.x;
                        float _28694 = _28690.y;
                        float _28697 = _28690.z;
                        float _28578 = _28564.x;
                        float3 _28724 = fract((_28553 + float3(0.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _28733 = _28724 + float3(dot(_28724, _28724.yxz + float3(19.1900005340576171875)));
                        float _28735 = _28733.x;
                        float _28737 = _28733.y;
                        float _28740 = _28733.z;
                        float3 _28767 = fract((_28553 + float3(1.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _28776 = _28767 + float3(dot(_28767, _28767.yxz + float3(19.1900005340576171875)));
                        float _28778 = _28776.x;
                        float _28780 = _28776.y;
                        float _28783 = _28776.z;
                        float _28596 = _28564.z;
                        float3 _28810 = fract((_28553 + float3(0.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _28819 = _28810 + float3(dot(_28810, _28810.yxz + float3(19.1900005340576171875)));
                        float _28821 = _28819.x;
                        float _28823 = _28819.y;
                        float _28826 = _28819.z;
                        float3 _28853 = fract((_28553 + float3(1.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _28862 = _28853 + float3(dot(_28853, _28853.yxz + float3(19.1900005340576171875)));
                        float _28864 = _28862.x;
                        float _28866 = _28862.y;
                        float _28869 = _28862.z;
                        float3 _28896 = fract((_28553 + float3(0.0, 1.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _28905 = _28896 + float3(dot(_28896, _28896.yxz + float3(19.1900005340576171875)));
                        float _28907 = _28905.x;
                        float _28909 = _28905.y;
                        float _28912 = _28905.z;
                        float3 _28939 = fract((_28553 + float3(1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _28948 = _28939 + float3(dot(_28939, _28939.yxz + float3(19.1900005340576171875)));
                        float _28950 = _28948.x;
                        float _28952 = _28948.y;
                        float _28955 = _28948.z;
                        float _28633 = mix(mix(mix(dot(_28556, float3(-1.0) + (fract(float3((_28649 + _28651) * _28654, (_28649 + _28654) * _28651, (_28651 + _28654) * _28649)) * 2.0)), dot(_28556 - float3(1.0, 0.0, 0.0), float3(-1.0) + (fract(float3((_28692 + _28694) * _28697, (_28692 + _28697) * _28694, (_28694 + _28697) * _28692)) * 2.0)), _28578), mix(dot(_28556 - float3(0.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_28735 + _28737) * _28740, (_28735 + _28740) * _28737, (_28737 + _28740) * _28735)) * 2.0)), dot(_28556 - float3(1.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_28778 + _28780) * _28783, (_28778 + _28783) * _28780, (_28780 + _28783) * _28778)) * 2.0)), _28578), _28596), mix(mix(dot(_28556 - float3(0.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_28821 + _28823) * _28826, (_28821 + _28826) * _28823, (_28823 + _28826) * _28821)) * 2.0)), dot(_28556 - float3(1.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_28864 + _28866) * _28869, (_28864 + _28869) * _28866, (_28866 + _28869) * _28864)) * 2.0)), _28578), mix(dot(_28556 - float3(0.0, 1.0, 1.0), float3(-1.0) + (fract(float3((_28907 + _28909) * _28912, (_28907 + _28912) * _28909, (_28909 + _28912) * _28907)) * 2.0)), dot(_28556 - float3(1.0), float3(-1.0) + (fract(float3((_28950 + _28952) * _28955, (_28950 + _28955) * _28952, (_28952 + _28955) * _28950)) * 2.0)), _28578), _28596), _28564.y);
                        _37283 = _37232 + fast::max(float3(0.0), ((_26458 + _37232) * _28482) * fast::clamp(powr(1.019999980926513671875 - abs(_28633), 5.0), 0.0, 1.0));
                        break;
                    } while(false);
                    bool _29005 = (_1084._m7 & 112) != int(0u);
                    bool _29009 = (_1084._m7 & 8) != int(0u);
                    bool _29012 = _1084._m14 != 0;
                    float _29150 = 1.0 - fast::clamp(_25979 * 0.001953125, 0.0, 1.0);
                    float3 _37285;
                    float3 _37286;
                    _37286 = _37283;
                    _37285 = _37229;
                    float3 _38991;
                    float3 _38992;
                    float _39147;
                    float _37433;
                    for (int _37284 = 0; _37284 < _383._m27; _37433 = _39147, _37286 = _38992, _37285 = _38991, _37284++)
                    {
                        float3 _29034 = fast::normalize(_383._m2 * float4(_383._m29[_37284]._m0.xyz, 0.0)).xyz;
                        float _29038 = dot(_29034, _37215);
                        float _37401;
                        if ((_29005 || _29009) || _29012)
                        {
                            _37401 = abs(_29038);
                        }
                        else
                        {
                            _37401 = fast::max(0.0, _29038);
                        }
                        if (_37401 <= 0.0)
                        {
                            _39147 = _37433;
                            _38992 = _37286;
                            _38991 = _37285;
                            continue;
                        }
                        float _37478;
                        if (_383._m29[_37284]._m5 > 0.0)
                        {
                            float _29194 = mix(1.0, _2876.sample(_2876Smplr, (((_5118._m0.xy + (_383._m41.xy * (_383._m41.z - _5118._m0.z))) - _383._m40.xy) * _383._m40.zw), level(0.0)).x, _383._m29[_37284]._m5 * fast::clamp(1.0 - ((_5118._m0.z - _383._m41.z) * _383._m41.w), 0.0, 1.0));
                            if (_29194 <= 0.0)
                            {
                                _39147 = _37433;
                                _38992 = _37286;
                                _38991 = _37285;
                                continue;
                            }
                            _37478 = _29194;
                        }
                        else
                        {
                            _37478 = 1.0;
                        }
                        float _37428;
                        do
                        {
                            if (_383._m29[_37284]._m3 == 0)
                            {
                                _37428 = 1.0;
                                break;
                            }
                            float2 _29246 = float2(1.0) / float2(int3(_2992.get_width(), _2992.get_height(), _2992.get_array_size()).xy);
                            bool _37420;
                            float _37429;
                            int _37404 = 0;
                            for (;;)
                            {
                                if (_37404 < _383._m29[_37284]._m3)
                                {
                                    int _29329 = _37404 / 4;
                                    int _29331 = spvSMod(_37404, 4);
                                    float4 _29347 = _383._m29[_37284]._m7[_37404] * float4(_5118._m0 + (_26404 * _383._m29[_37284]._m2[_29329][_29331]), 1.0);
                                    float _29350 = _29347.x * 0.5;
                                    float _29351 = _29350 + 0.5;
                                    float _29354 = _29347.y * 0.5;
                                    float _29355 = 0.5 - _29354;
                                    float _29357 = _29347.z;
                                    float3 _29358 = float3(_29351, _29355, _29357);
                                    float _29374 = _29246.x * 2.0;
                                    float _29375 = fast::min(fast::min(_29351, _29355), fast::min(0.5 - _29350, _29354 + 0.5)) - _29374;
                                    if ((isunordered(_29375, 0.0) || _29375 < 0.0))
                                    {
                                        _37404++;
                                        continue;
                                    }
                                    float _29423 = float(_383._m29[_37284]._m4 + _37404);
                                    int _37405;
                                    float _37406;
                                    _37406 = 0.0;
                                    _37405 = -1;
                                    float _37427;
                                    for (; _37405 <= 1; _37406 = _37427, _37405++)
                                    {
                                        _37427 = _37406;
                                        for (int _37425 = -1; _37425 <= 1; )
                                        {
                                            float4 _29450 = float4(_29358.xy + (float2(float(_37405), float(_37425)) * _29246), _29423, _29357);
                                            _37427 += _2992.sample_compare(_2992Smplr, _29450.xy, uint(rint(_29450.z)), _29357);
                                            _37425++;
                                            continue;
                                        }
                                    }
                                    float _29464 = _37406 * 0.111111111938953399658203125;
                                    int _29395 = _37404 + 1;
                                    bool _29401 = _383._m29[_37284]._m6 > 0.0;
                                    float _37407;
                                    if ((_29395 == _383._m29[_37284]._m3) && _29401)
                                    {
                                        _37407 = mix(1.0, _29464, fast::clamp(_29375 / _383._m29[_37284]._m6, 0.0, 1.0));
                                    }
                                    else
                                    {
                                        _37407 = _29464;
                                    }
                                    float _29271 = _29375 * 10.0;
                                    bool _29273 = _29271 < 1.0;
                                    bool _29280;
                                    if (_29273)
                                    {
                                        _29280 = _29395 < _383._m29[_37284]._m3;
                                    }
                                    else
                                    {
                                        _29280 = _29273;
                                    }
                                    float _37417;
                                    if (_29280)
                                    {
                                        float4 _29489 = _383._m29[_37284]._m7[_29395] * float4(_5118._m0 + (_26404 * _383._m29[_37284]._m2[_29395 / 4][spvSMod(_29395, 4)]), 1.0);
                                        float _29492 = _29489.x * 0.5;
                                        float _29493 = _29492 + 0.5;
                                        float _29496 = _29489.y * 0.5;
                                        float _29497 = 0.5 - _29496;
                                        float _29499 = _29489.z;
                                        float3 _29500 = float3(_29493, _29497, _29499);
                                        float _29517 = fast::min(fast::min(_29493, _29497), fast::min(0.5 - _29492, _29496 + 0.5)) - _29374;
                                        float _37418;
                                        if (_29517 >= 0.0)
                                        {
                                            float _29565 = float(_383._m29[_37284]._m4 + _29395);
                                            int _37412;
                                            float _37413;
                                            _37413 = 0.0;
                                            _37412 = -1;
                                            float _37424;
                                            for (; _37412 <= 1; _37413 = _37424, _37412++)
                                            {
                                                _37424 = _37413;
                                                for (int _37422 = -1; _37422 <= 1; )
                                                {
                                                    float4 _29592 = float4(_29500.xy + (float2(float(_37412), float(_37422)) * _29246), _29565, _29499);
                                                    _37424 += _2992.sample_compare(_2992Smplr, _29592.xy, uint(rint(_29592.z)), _29499);
                                                    _37422++;
                                                    continue;
                                                }
                                            }
                                            float _29606 = _37413 * 0.111111111938953399658203125;
                                            float _37414;
                                            if (((_37404 + 2) == _383._m29[_37284]._m3) && _29401)
                                            {
                                                _37414 = mix(1.0, _29606, fast::clamp(_29517 / _383._m29[_37284]._m6, 0.0, 1.0));
                                            }
                                            else
                                            {
                                                _37414 = _29606;
                                            }
                                            _37418 = mix(_37414, _37407, _29271);
                                        }
                                        else
                                        {
                                            float _37419;
                                            if (_29401)
                                            {
                                                _37419 = mix(1.0, _37407, _29271);
                                            }
                                            else
                                            {
                                                _37419 = _37407;
                                            }
                                            _37418 = _37419;
                                        }
                                        _37417 = _37418;
                                    }
                                    else
                                    {
                                        _37417 = _37407;
                                    }
                                    _37429 = _37417;
                                    _37420 = true;
                                    break;
                                }
                                else
                                {
                                    _37429 = _37433;
                                    _37420 = false;
                                    break;
                                }
                            }
                            if (_37420)
                            {
                                _37428 = _37429;
                                break;
                            }
                            _37428 = 1.0;
                            break;
                        } while(false);
                        float _29080 = _37478 * _37428;
                        if (_29080 <= 0.0)
                        {
                            _39147 = _37428;
                            _38992 = _37286;
                            _38991 = _37285;
                            continue;
                        }
                        bool _29086 = !_29012;
                        bool _29092;
                        if (_29086)
                        {
                            _29092 = _383._m19 != 0;
                        }
                        else
                        {
                            _29092 = _29086;
                        }
                        bool _29098;
                        if (_29092)
                        {
                            _29098 = _5957 != 0.0;
                        }
                        else
                        {
                            _29098 = _29092;
                        }
                        float _37576;
                        if (_29098 && (_29150 > 0.0))
                        {
                            float _37531;
                            do
                            {
                                float3 _29644 = fast::normalize(float3(dot(_29034, _5118._m4), dot(_29034, _5118._m5), dot(_29034, _5118._m3)));
                                float2 _29657 = ((_29644.xy / float2(fast::max(_29644.z, 0.100000001490116119384765625))) * _5957) * _5957;
                                float _29663 = length(_29657) / exp2(_5380.y);
                                float _29765 = fast::clamp((_29663 - 0.5) * 0.666666686534881591796875, 0.0, 1.0);
                                if (_29765 <= 0.0)
                                {
                                    _37531 = 1.0;
                                    break;
                                }
                                float3 _29772 = float3(_36716, 1.0);
                                float4 _29774 = _1060.sample(_1060Smplr, _29772.xy, uint(rint(_29772.z)), level(_5380.y));
                                float _29775 = _29774.w;
                                float _29676 = 1.0 - _29775;
                                float _29679 = _29765 * _29676;
                                float _29696 = fast::clamp(ceil(((_29663 * _29679) * 2.0) * _383._m21), 1.0, 16.0 * _383._m21);
                                float3 _29713 = float3((_29657 * _29679) * (float2(1.0) / float2(int3(_1060.get_width(), _1060.get_height(), _1060.get_array_size()).xy)), _29676) / float3(_29696);
                                float _37526;
                                float3 _37529;
                                _37529 = float3(_36716, _29775);
                                _37526 = 0.0;
                                int _37525 = 0;
                                for (;;)
                                {
                                    bool _29725 = _37525 < int(_29696);
                                    bool _29731;
                                    if (_29725)
                                    {
                                        _29731 = (_37526 * 32.0) < 1.0;
                                    }
                                    else
                                    {
                                        _29731 = _29725;
                                    }
                                    if (_29731)
                                    {
                                        float3 _29735 = _37529 + _29713;
                                        float3 _29782 = float3(_29735.xy, 1.0);
                                        _37529 = _29735;
                                        _37526 = fast::max(_37526, _1060.sample(_1060Smplr, _29782.xy, uint(rint(_29782.z)), level(_5380.y)).w - _29735.z);
                                        _37525++;
                                        continue;
                                    }
                                    else
                                    {
                                        break;
                                    }
                                }
                                _37531 = fast::clamp(1.0 - (_37526 * 32.0), 0.0, 1.0);
                                break;
                            } while(false);
                            float _29110 = _29080 * mix(1.0, _37531, _29150);
                            if (_29110 <= 0.0)
                            {
                                _39147 = _37428;
                                _38992 = _37286;
                                _38991 = _37285;
                                continue;
                            }
                            _37576 = _29110;
                        }
                        else
                        {
                            _37576 = _29080;
                        }
                        float3 _29805 = (_383._m29[_37284]._m1.xyz * _383._m29[_37284]._m1.w) * _383._m13;
                        float3 _29818 = powr(fast::max(mix(float3(dot(_29805, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _29805, float3(_383._m14)), float3(0.0)), float3(2.2000000476837158203125));
                        _39147 = _37428;
                        _38992 = _37286 + ((_29818 * _37401) * _37576);
                        _38991 = _37285 + (((_29818 * _37576) * _36372.xyz) * powr(fast::max(0.0, dot(fast::normalize(_29034 + _5371), _37215)), _37214.w));
                    }
                    _37293 = _37285;
                    _37288 = _37286;
                    _37287 = _26458;
                }
                else
                {
                    _37293 = float3(0.0);
                    _37288 = float3(0.0);
                    _37287 = float3(0.0);
                }
                float3 _37302;
                float3 _37303;
                float3 _37304;
                if (_25981 > 0.0)
                {
                    float3 _26019 = float3(_25981);
                    bool _29870;
                    if (_5310)
                    {
                        _29870 = (_1084._m7 & 120) == 0;
                    }
                    else
                    {
                        _29870 = _5310;
                    }
                    float3 _29873 = fast::normalize(_5118._m1);
                    float3 _37290;
                    _37290 = float3(0.0);
                    float3 _38993;
                    for (int _37289 = 0; _37289 < _383._m27; _37290 = _38993, _37289++)
                    {
                        float _29886 = dot(_383._m29[_37289]._m0.xyz, _29873);
                        float _37379;
                        if (_29870)
                        {
                            _37379 = fast::max(0.0, _29886);
                        }
                        else
                        {
                            _37379 = abs(_29886);
                        }
                        if (_37379 <= 0.0)
                        {
                            _38993 = _37290;
                            continue;
                        }
                        float _37381;
                        if (_383._m29[_37289]._m5 > 0.0)
                        {
                            _37381 = mix(1.0, _2876.sample(_2876Smplr, (((_5118._m0.xy + (_383._m41.xy * (_383._m41.z - _5118._m0.z))) - _383._m40.xy) * _383._m40.zw), level(0.0)).x, _383._m29[_37289]._m5 * fast::clamp(1.0 - ((_5118._m0.z - _383._m41.z) * _383._m41.w), 0.0, 1.0));
                        }
                        else
                        {
                            _37381 = 1.0;
                        }
                        float _37394;
                        if (_37381 > 0.0)
                        {
                            float _37384;
                            do
                            {
                                int _30002 = _383._m29[_37289]._m3 - 1;
                                if (_30002 < 0)
                                {
                                    _37384 = 1.0;
                                    break;
                                }
                                float4 _30083 = _383._m29[_37289]._m7[_30002] * float4(_5118._m0 + (_29873 * _383._m29[_37289]._m2[_30002 / 4][spvSMod(_30002, 4)]), 1.0);
                                float _30086 = _30083.x * 0.5;
                                float _30087 = _30086 + 0.5;
                                float _30090 = _30083.y * 0.5;
                                float _30091 = 0.5 - _30090;
                                float _30093 = _30083.z;
                                float _30111 = fast::min(fast::min(_30087, _30091), fast::min(0.5 - _30086, _30090 + 0.5)) - ((float2(1.0) / float2(int3(_2992.get_width(), _2992.get_height(), _2992.get_array_size()).xy)).x * 2.0);
                                if ((isunordered(_30111, 0.0) || _30111 < 0.0))
                                {
                                    _37384 = 1.0;
                                    break;
                                }
                                float4 _30038 = float4(_30087, _30091, float(_383._m29[_37289]._m4 + _30002), _30093);
                                float _30040 = _2992.sample_compare(_2992Smplr, _30038.xy, uint(rint(_30038.z)), _30093);
                                float _37383;
                                if (_383._m29[_37289]._m6 > 0.0)
                                {
                                    _37383 = mix(1.0, _30040, fast::clamp(_30111 / _383._m29[_37289]._m6, 0.0, 1.0));
                                }
                                else
                                {
                                    _37383 = _30040;
                                }
                                _37384 = _37383;
                                break;
                            } while(false);
                            _37394 = _37381 * _37384;
                        }
                        else
                        {
                            _37394 = _37381;
                        }
                        float3 _30133 = (_383._m29[_37289]._m1.xyz * _383._m29[_37289]._m1.w) * _383._m13;
                        _38993 = _37290 + ((powr(fast::max(mix(float3(dot(_30133, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _30133, float3(_383._m14)), float3(0.0)), float3(2.2000000476837158203125)) * _37379) * _37394);
                    }
                    _37304 = mix(_37287, _5118._m9, _26019);
                    _37303 = mix(_37288, _5118._m10 + _37290, _26019);
                    _37302 = _37293 * (1.0 - _25981);
                }
                else
                {
                    _37304 = _37287;
                    _37303 = _37288;
                    _37302 = _37293;
                }
                float4 _5769 = out.m_5150;
                float3 _30167 = powr(fast::max((powr(fast::max(_5769.xyz, float3(0.0)), float3(2.2000000476837158203125)) * mix(float3(1.0), _37304 + _37303, float3(_1084._m19))) + (_37302 * _1084._m19), float3(0.0)), float3(0.4545454680919647216796875));
                out.m_5150.x = _30167.x;
                out.m_5150.y = _30167.y;
                out.m_5150.z = _30167.z;
            }
            if ((_1084._m14 & 262144) == 262144)
            {
                float4 _5794 = out.m_5150;
                float3 _5796 = _5794.xyz + (_36753.xyz * _1084._m20);
                out.m_5150.x = _5796.x;
                out.m_5150.y = _5796.y;
                out.m_5150.z = _5796.z;
            }
            float4 _5804 = out.m_5150;
            float4 _37377;
            do
            {
                float _30295 = _383._m6.w * _383._m34;
                float3 _30369 = transpose(float3x3(_383._m2[0].xyz, _383._m2[1].xyz, _383._m2[2].xyz)) * _383._m2[3].xyz;
                float3 _30370 = -_30369;
                float _30322 = _30370.z;
                float _30326 = fast::min(_30322, _5118._m0.z);
                float _30330 = fast::max(_30322, _5118._m0.z);
                float _30333 = _30330 - _30326;
                float _37354;
                if (_30333 > 1.0)
                {
                    _37354 = ((fast::min(_30330, _383._m35) - fast::min(_30326, _383._m35)) + (_383._m37 * (exp((-fast::max(fast::max(_30326, _383._m35) - _383._m35, 0.0)) / _383._m37) - exp((-fast::max(fast::max(_30330, _383._m35) - _383._m35, 0.0)) / _383._m37)))) / _30333;
                }
                else
                {
                    _37354 = exp((-fast::max((0.5 * (_30326 + _30330)) - _383._m35, 0.0)) / _383._m37);
                }
                float _30309 = _30295 * smoothstep(_383._m7.x, fast::max(_383._m7.y, _383._m7.x + 1.0), _5375 * mix(_37354, 1.0, _383._m36));
                float _37359;
                do
                {
                    if (_383._m6.w <= 0.0)
                    {
                        _37359 = 0.0;
                        break;
                    }
                    float _37355;
                    do
                    {
                        if (_383._m28.y <= 0.0)
                        {
                            _37355 = 0.0;
                            break;
                        }
                        _37355 = smoothstep(_383._m28.x, fast::max(_383._m28.y, _383._m28.x + 1.0), distance(_30370, _5118._m0));
                        break;
                    } while(false);
                    float _37358;
                    do
                    {
                        if (_383._m7.w <= 0.0)
                        {
                            _37358 = 0.0;
                            break;
                        }
                        float _37357;
                        _37357 = 0.0;
                        for (int _37356 = 0; _37356 < 16; )
                        {
                            float2 _30537 = mix(_30370.xy, _5118._m0.xy, float2((float(_37356) + 0.5) * 0.0625));
                            float2 _30548 = fast::min(_30537 - _383._m8.xy, _383._m8.zw - _30537);
                            _37357 += (1.0 - smoothstep(0.0, _383._m7.w, fast::min(_30548.x, _30548.y)));
                            _37356++;
                            continue;
                        }
                        _37358 = 1.0 - exp(-(((_37357 * 0.375) * distance(_30370.xy, _5118._m0.xy)) / _383._m7.w));
                        break;
                    } while(false);
                    _37359 = _383._m6.w * fast::max(_37355, _37358);
                    break;
                } while(false);
                float _37366;
                if ((_1084._m14 & 16777216) == 16777216)
                {
                    _37366 = 1.0 - smoothstep(_1084._m24, _1084._m25, _5375);
                }
                else
                {
                    _37366 = 1.0;
                }
                if ((_1084._m14 & 67108864) == 67108864)
                {
                    float3 _30209 = mix(_5804.xyz, _383._m6.xyz, float3(_30309));
                    float4 _36614;
                    _36614.x = _30209.x;
                    _36614.y = _30209.y;
                    _36614.z = _30209.z;
                    float3 _30588 = fast::normalize(_5118._m0 + _30369);
                    float4 _30622 = _955.sample(_955Smplr, float3(-_30588.x, _30588.yz));
                    float _30645 = fast::max(dot(_30588, _383._m31.xyz), 0.0);
                    float _30649 = 1.0 - abs(_30588.z);
                    float _37372;
                    do
                    {
                        if (_383._m7.z <= 0.0)
                        {
                            _37372 = 0.0;
                            break;
                        }
                        float3 _30704 = fast::normalize(_30588);
                        float _30706 = _30704.z;
                        float _37371;
                        if (_30706 > 0.0)
                        {
                            _37371 = fast::clamp((fast::max(_383._m35 - _30322, 0.0) + (_383._m37 * exp((-fast::max(fast::max(_30322, _383._m35) - _383._m35, 0.0)) / _383._m37))) / (_30706 * _383._m7.y), 0.0, 1.0);
                        }
                        else
                        {
                            _37371 = 1.0;
                        }
                        _37372 = (_30295 * (1.0 - smoothstep(0.0, _383._m7.z, _30706))) * mix(_37371, 1.0, _383._m36);
                        break;
                    } while(false);
                    _37377 = float4(mix(_36614.xyz, mix((_30622.xyz * _383._m30.xyz) + (_383._m33.xyz * ((((((_30645 * _30645) * _30645) * _30645) * _30649) * _30649) + (0.5 * powr(_30645, 64.0)))), _383._m6.xyz, float3(fast::max(_37372, _383._m6.w * _383._m30.w))), float3(_37359)), _5804.w * _37366);
                    break;
                }
                float4 _37378;
                if (_1084._m26 < 0.0)
                {
                    float3 _30246 = mix(_5804.xyz, _383._m6.xyz, float3(_30309));
                    float4 _36636 = _5804;
                    _36636.x = _30246.x;
                    _36636.y = _30246.y;
                    _36636.z = _30246.z;
                    float3 _30789 = fast::normalize(_5118._m0 + _30369);
                    float4 _30823 = _955.sample(_955Smplr, float3(-_30789.x, _30789.yz));
                    float _30846 = fast::max(dot(_30789, _383._m31.xyz), 0.0);
                    float _30850 = 1.0 - abs(_30789.z);
                    float _37368;
                    do
                    {
                        if (_383._m7.z <= 0.0)
                        {
                            _37368 = 0.0;
                            break;
                        }
                        float3 _30905 = fast::normalize(_30789);
                        float _30907 = _30905.z;
                        float _37367;
                        if (_30907 > 0.0)
                        {
                            _37367 = fast::clamp((fast::max(_383._m35 - _30322, 0.0) + (_383._m37 * exp((-fast::max(fast::max(_30322, _383._m35) - _383._m35, 0.0)) / _383._m37))) / (_30907 * _383._m7.y), 0.0, 1.0);
                        }
                        else
                        {
                            _37367 = 1.0;
                        }
                        _37368 = (_30295 * (1.0 - smoothstep(0.0, _383._m7.z, _30907))) * mix(_37367, 1.0, _383._m36);
                        break;
                    } while(false);
                    float3 _30259 = mix(_36636.xyz, mix((_30823.xyz * _383._m30.xyz) + (_383._m33.xyz * ((((((_30846 * _30846) * _30846) * _30846) * _30850) * _30850) + (0.5 * powr(_30846, 64.0)))), _383._m6.xyz, float3(fast::max(_37368, _383._m6.w * _383._m30.w))), float3(_37359));
                    float4 _36649 = _36636;
                    _36649.x = _30259.x;
                    _36649.y = _30259.y;
                    _36649.z = _30259.z;
                    _37378 = _36649;
                }
                else
                {
                    _37378 = mix(float4(_1084._m26, _1084._m26, _1084._m26, _1084._m27), _5804, float4(((1.0 - _30309) * (1.0 - _37359)) * _37366));
                }
                _37377 = _37378;
                break;
            } while(false);
            out.m_5150 = _37377;
        }
        if (_383._m26 == 1)
        {
            float3 _38351;
            do
            {
                int3 _31034 = clamp(int3(floor(((_5118._m0 - _383._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_383._m5._m3.xyz) - int3(1));
                int _31061 = (((((_31034.z * int(_383._m5._m3.y)) + _31034.y) * int(_383._m5._m3.x)) + _31034.x) * 2) + 1;
                if (_1436._m0[_31061] < 3)
                {
                    _38351 = float3(0.0, 0.20000000298023223876953125, 1.0);
                    break;
                }
                else
                {
                    if (_1436._m0[_31061] < 6)
                    {
                        _38351 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                        break;
                    }
                    else
                    {
                        if (_1436._m0[_31061] < 9)
                        {
                            _38351 = float3(1.0, 0.60000002384185791015625, 0.0);
                            break;
                        }
                    }
                }
                _38351 = float3(1.0, 0.100000001490116119384765625, 0.0);
                break;
            } while(false);
            out.m_5150.x = _38351.x;
            out.m_5150.y = _38351.y;
            out.m_5150.z = _38351.z;
        }
        break;
    } while(false);
    return out;
}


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

struct _4245
{
    float4 _m0;
    float4 _m1;
    float2 _m2;
};

struct _4247
{
    int _m0;
    _4245 _m1[1];
};

struct _4277
{
    int _m0;
    _4245 _m1[1];
};

struct _4284
{
    float4x4 _m0;
    uint4 _m1[4];
    int _m2;
    int _m3;
};

constant float _36667 = {};
constant float3 _36671 = {};
constant float4 _36681 = {};
constant float4 _39792 = {};

constant spvUnsafeArray<float2, 16> _3698 = spvUnsafeArray<float2, 16>({ float2(0.2770744860172271728515625, 0.69514548778533935546875), float2(-0.59327852725982666015625, -0.1203283965587615966796875), float2(0.449474990367889404296875, 0.246909797191619873046875), float2(-0.1460638940334320068359375, -0.5679666996002197265625), float2(0.64004981517791748046875, -0.407194793224334716796875), float2(-0.3631913959980010986328125, 0.79357779026031494140625), float2(0.124885700643062591552734375, -0.897523820400238037109375), float2(-0.7720317840576171875, 0.443845808506011962890625), float2(0.88518059253692626953125, 0.1653372943401336669921875), float2(-0.52380120754241943359375, -0.726029574871063232421875), float2(0.3642682135105133056640625, 0.596805393695831298828125), float2(-0.833170115947723388671875, -0.33283460140228271484375), float2(0.552725970745086669921875, -0.698580920696258544921875), float2(-0.24071229994297027587890625, 0.3153156936168670654296875), float2(0.72694051265716552734375, -0.14306400716304779052734375), float2(-0.64446747303009033203125, 0.64446747303009033203125) });

struct main0_out
{
    float4 m_5151 [[color(0)]];
    float m_5297 [[color(1)]];
};

struct main0_in
{
    float3 m_5119_m0 [[user(locn0)]];
    float3 m_5119_m1 [[user(locn1)]];
    float3 m_5119_m2 [[user(locn2)]];
    float3 m_5119_m3 [[user(locn3)]];
    float3 m_5119_m4 [[user(locn4)]];
    float3 m_5119_m5 [[user(locn5)]];
    float2 m_5119_m6 [[user(locn6)]];
    float3 m_5119_m7 [[user(locn7)]];
    float4 m_5119_m8 [[user(locn8)]];
    float3 m_5119_m9 [[user(locn9)]];
    float3 m_5119_m10 [[user(locn10)]];
    float m_5119_m11 [[user(locn11)]];
};

fragment main0_out main0(main0_in in [[stage_in]], constant _381& _383 [[buffer(0)]], constant _4284& _4286 [[buffer(1)]], constant _1082& _1084 [[buffer(2)]], const device _4247& _4249 [[buffer(3)]], const device _4277& _4279 [[buffer(4)]], const device _1434& _1436 [[buffer(5)]], const device _1451& _1453 [[buffer(6)]], texture2d_array<float> _1060 [[texture(0)]], depth2d<float> _3433 [[texture(1)]], depth2d<float> _3444 [[texture(2)]], depth2d<float> _3455 [[texture(3)]], depth2d<float> _3466 [[texture(4)]], depth2d<float> _3477 [[texture(5)]], depth2d<float> _3484 [[texture(6)]], texture3d<float> _1510 [[texture(7)]], texture3d<float> _1525 [[texture(8)]], texturecube<float> _955 [[texture(9)]], texture2d<float> _1246 [[texture(10)]], texture2d<float> _1250 [[texture(11)]], texture2d<float> _5116 [[texture(12)]], texture2d_array<float> _5353 [[texture(13)]], depth2d_array<float> _2993 [[texture(14)]], texture2d<float> _2877 [[texture(15)]], sampler _1060Smplr [[sampler(0)]], sampler _3433Smplr [[sampler(1)]], sampler _3444Smplr [[sampler(2)]], sampler _3455Smplr [[sampler(3)]], sampler _3466Smplr [[sampler(4)]], sampler _3477Smplr [[sampler(5)]], sampler _3484Smplr [[sampler(6)]], sampler _1510Smplr [[sampler(7)]], sampler _1525Smplr [[sampler(8)]], sampler _955Smplr [[sampler(9)]], sampler _1246Smplr [[sampler(10)]], sampler _1250Smplr [[sampler(11)]], sampler _5116Smplr [[sampler(12)]], sampler _5353Smplr [[sampler(13)]], sampler _2993Smplr [[sampler(14)]], sampler _2877Smplr [[sampler(15)]], float4 gl_FragCoord [[position]])
{
    main0_out out = {};
    _297 _5119 = {};
    _5119._m0 = in.m_5119_m0;
    _5119._m1 = in.m_5119_m1;
    _5119._m2 = in.m_5119_m2;
    _5119._m3 = in.m_5119_m3;
    _5119._m4 = in.m_5119_m4;
    _5119._m5 = in.m_5119_m5;
    _5119._m6 = in.m_5119_m6;
    _5119._m7 = in.m_5119_m7;
    _5119._m8 = in.m_5119_m8;
    _5119._m9 = in.m_5119_m9;
    _5119._m10 = in.m_5119_m10;
    _5119._m11 = in.m_5119_m11;
    do
    {
        out.m_5297 = gl_FragCoord.z;
        if (_383._m25 != 0)
        {
            out.m_5151 = float4(1.0);
            break;
        }
        bool _5311 = _1084._m14 == 0;
        bool _5319;
        if (_5311)
        {
            _5319 = (_1084._m7 & 24576) != 0;
        }
        else
        {
            _5319 = _5311;
        }
        bool _5326;
        if (_5319)
        {
            _5326 = (_1084._m7 & 112) == 0;
        }
        else
        {
            _5326 = _5319;
        }
        bool _5332;
        if (_5326)
        {
            _5332 = _4286._m2 >= 0;
        }
        else
        {
            _5332 = _5326;
        }
        if (_5332)
        {
            float2 _5343 = gl_FragCoord.xy / float2(_383._m0.zw);
            float2 _38971;
            if (_4286._m3 != 0)
            {
                float2 _32896 = _5343;
                _32896.x = 1.0 - _5343.x;
                _38971 = _32896;
            }
            else
            {
                _38971 = _5343;
            }
            float3 _5361 = float3(_38971, float(_4286._m2));
            out.m_5151 = float4(_5353.sample(_5353Smplr, _5361.xy, uint(rint(_5361.z))).xyz, 1.0);
            break;
        }
        float _5958;
        float3 _5372 = fast::normalize(-_5119._m2);
        float _5376 = length(_5119._m2);
        float2 _5381;
        _5381.x = _1060.calculate_clamped_lod(_1060Smplr, _5119._m6);
        _5381.y = _1060.calculate_unclamped_lod(_1060Smplr, _5119._m6);
        float2 _36719;
        do
        {
            _5958 = _1084._m12;
            if (_5958 == 0.0)
            {
                _36719 = _5119._m6;
                break;
            }
            float _6157 = 1.0 - fast::clamp((_5376 - _383._m17) * 0.001953125, 0.0, 1.0);
            if (_6157 <= 0.0)
            {
                _36719 = _5119._m6;
                break;
            }
            float3 _5990 = fast::normalize(_5372 * float3x3(_5119._m4, _5119._m5, _5119._m3));
            float2 _6003 = ((_5990.xy / float2(fast::max(_5990.z, 0.100000001490116119384765625))) * _5958) * _5958;
            float _6009 = length(_6003) / exp2(_5381.y);
            float _6013 = fast::clamp((_6009 - 0.5) * 0.666666686534881591796875, 0.0, 1.0) * _6157;
            if (_6013 <= 0.0)
            {
                _36719 = _5119._m6;
                break;
            }
            float _6033 = fast::clamp(ceil(((_6009 * _6013) * 2.0) * _383._m20), 1.0, 64.0 * _383._m20);
            float2 _6043 = (_6003 * _6013) * (float2(1.0) / float2(int3(_1060.get_width(), _1060.get_height(), _1060.get_array_size()).xy));
            float2 _6046 = _6043 / float2(_6033);
            float _6048 = 1.0 / _6033;
            float2 _6058 = _5119._m6 + (_6043 * (1.0 - _1084._m13));
            float3 _6182 = float3(_6058, 1.0);
            float _6175 = 1.0 - _1060.sample(_1060Smplr, _6182.xy, uint(rint(_6182.z)), level(_5381.y)).w;
            float _36705;
            float _36706;
            float _36709;
            float _36711;
            float2 _36715;
            float2 _36717;
            float2 _36717_copy;
            _36717 = _6058;
            _36715 = _6058;
            _36711 = 0.0;
            _36709 = _6175;
            _36706 = _6175;
            _36705 = 0.0;
            for (int _36704 = 0; (_36704 < int(_6033)) && (_36705 < _36706); )
            {
                float2 _6082 = _36717 - _6046;
                float3 _6200 = float3(_6082, 1.0);
                _36717_copy = _36717;
                _36717 = _6082;
                _36715 = _36717_copy;
                _36711 = _36705;
                _36709 = _36706;
                _36706 = 1.0 - _1060.sample(_1060Smplr, _6200.xy, uint(rint(_6200.z)), level(_5381.y)).w;
                _36705 += _6048;
                _36704++;
                continue;
            }
            float _36708;
            float _36710;
            float _36712;
            float _36713;
            float2 _36714;
            float2 _36716;
            _36716 = _36717;
            _36714 = _36715;
            _36713 = _36705;
            _36712 = _36706;
            _36710 = _36711;
            _36708 = _36709;
            for (int _36707 = 0; _36707 < _383._m22; )
            {
                float2 _6103 = _36714 + _36716;
                float2 _6104 = _6103 * 0.5;
                float _6107 = _36710 + _36713;
                float _6108 = _6107 * 0.5;
                float3 _6218 = float3(_6104, 1.0);
                float _6211 = 1.0 - _1060.sample(_1060Smplr, _6218.xy, uint(rint(_6218.z)), level(_5381.y)).w;
                bool _6115 = _6108 < _6211;
                bool2 _39794 = bool2(_6115);
                _36716 = select(_6104, _36716, _39794);
                _36714 = select(_36714, _6104, _39794);
                _36713 = _6115 ? _36713 : _6108;
                _36712 = _6115 ? _36712 : _6211;
                _36710 = _6115 ? _6108 : _36710;
                _36708 = _6115 ? _6211 : _36708;
                _36707++;
                continue;
            }
            float _6131 = _36708 - _36710;
            _36719 = mix(_36714, _36716, float2(fast::clamp(_6131 / fast::max(_6131 - (_36712 - _36713), 9.9999997473787516355514526367188e-06), 0.0, 1.0)));
            break;
        } while(false);
        if (_5311)
        {
            float3 _6228 = float3(_36719, 0.0);
            float4 _6229 = _1060.sample(_1060Smplr, _6228.xy, uint(rint(_6228.z)));
            float4 _38024;
            if (_383._m26 == 2)
            {
                float3 _38022;
                do
                {
                    int3 _6289 = clamp(int3(floor(((_5119._m0 - _383._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_383._m5._m3.xyz) - int3(1));
                    int _6316 = (((((_6289.z * int(_383._m5._m3.y)) + _6289.y) * int(_383._m5._m3.x)) + _6289.x) * 2) + 1;
                    if (_1436._m0[_6316] < 3)
                    {
                        _38022 = float3(0.0, 0.20000000298023223876953125, 1.0);
                        break;
                    }
                    else
                    {
                        if (_1436._m0[_6316] < 6)
                        {
                            _38022 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                            break;
                        }
                        else
                        {
                            if (_1436._m0[_6316] < 9)
                            {
                                _38022 = float3(1.0, 0.60000002384185791015625, 0.0);
                                break;
                            }
                        }
                    }
                    _38022 = float3(1.0, 0.100000001490116119384765625, 0.0);
                    break;
                } while(false);
                float3 _6238 = _38022 * (0.5 + dot(_6229.xyz, float3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625)));
                float4 _32902 = _6229;
                _32902.x = _6238.x;
                _32902.y = _6238.y;
                _32902.z = _6238.z;
                _38024 = _32902;
            }
            else
            {
                _38024 = _6229;
            }
            out.m_5151 = _38024;
            out.m_5151 *= _5119._m8;
            float _6335 = _5376 - _383._m17;
            float _6337 = fast::clamp(_6335 * 0.0078125, 0.0, 1.0);
            float3 _38138;
            float3 _38139;
            float3 _38144;
            float4 _38159;
            float3 _38163;
            if (_6337 < 1.0)
            {
                float4 _38065;
                float3 _38066;
                if ((_1084._m14 & 131072) == 131072)
                {
                    _38066 = fast::normalize(_5119._m3);
                    _38065 = float4(_38024.xyz, powr(1.0 + _1084._m11, 4.0));
                }
                else
                {
                    float3 _6469 = float3(_36719, 1.0);
                    float4 _6470 = _1060.sample(_1060Smplr, _6469.xy, uint(rint(_6469.z)));
                    float3 _6480 = float3(_1084._m9, _1084._m9, 1.0);
                    float3 _6505 = float3(_36719, 2.0);
                    float4 _6506 = _1060.sample(_1060Smplr, _6505.xy, uint(rint(_6505.z)));
                    float3 _6511 = _6506.xyz * _1084._m10;
                    float4 _32908;
                    _32908.x = _6511.x;
                    _32908.y = _6511.y;
                    _32908.z = _6511.z;
                    float2 _6538;
                    _6538.x = _1060.calculate_clamped_lod(_1060Smplr, _36719);
                    _6538.y = _1060.calculate_unclamped_lod(_1060Smplr, _36719);
                    float _6560 = powr(1.0 + (_1084._m11 * _6506.w), 4.0);
                    float4 _38064;
                    if ((_1084._m7 & 65536) != int(0u))
                    {
                        float3 _6578 = _32908.xyz * powr((_6560 + 8.0) / (powr(1.0 + _1084._m11, 4.0) + 8.0), 0.4545454680919647216796875);
                        float4 _32915;
                        _32915.x = _6578.x;
                        _32915.y = _6578.y;
                        _32915.z = _6578.z;
                        _38064 = _32915;
                    }
                    else
                    {
                        _38064 = _32908;
                    }
                    float4 _32921 = _38064;
                    _32921.w = _6560 * fast::min(1.0 / (1.0 + (_6560 * ((1.0 / fast::clamp(length(((_1060.sample(_1060Smplr, _6469.xy, uint(rint(_6469.z)), level(0.0)).xyz * 2.0) - float3(1.0)) * _6480), 0.0, 1.0)) - 1.0))), 1.0 / (1.0 + (_6560 * ((1.0 / fast::clamp(length(((_1060.sample(_1060Smplr, _6469.xy, uint(rint(_6469.z)), level(fast::max(1.0, _6538.x))).xyz * 2.0) - float3(1.0)) * _6480), 0.0, 1.0)) - 1.0))));
                    _38066 = fast::normalize(float3x3(_5119._m4, _5119._m5, _5119._m3) * (((_6470.xyz * 2.0) - float3(1.0)) * _6480));
                    _38065 = _32921;
                }
                float3 _6637 = powr(fast::max(_38065.xyz, float3(0.0)), float3(2.2000000476837158203125));
                float4 _32923 = _38065;
                _32923.x = _6637.x;
                _32923.y = _6637.y;
                _32923.z = _6637.z;
                float _6645 = fract(sin(dot(_5119._m0, float3(12.98980045318603515625, 78.233001708984375, 45.16400146484375))) * 43758.546875) * 6.28318500518798828125;
                float _6349 = sin(_6645);
                float _6351 = cos(_6645);
                float3 _6760 = fast::normalize(_5119._m1);
                float _6781 = 0.5 * _6760.z;
                float4 _6819 = _1525.sample(_1525Smplr, _5119._m7);
                float4 _6826 = _1525.sample(_1525Smplr, _5119._m7);
                float _6791 = fast::max(0.25, _6819.y) * (1.0 - (_6826.x * _383._m16));
                float3 _38069;
                _38069 = float3(0.0);
                for (int _38068 = 0; _38068 < _383._m27; )
                {
                    float3 _6879 = (_383._m29[_38068]._m1.xyz * _383._m29[_38068]._m1.w) * _383._m13;
                    _38069 += (powr(fast::max(mix(float3(dot(_6879, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _6879, float3(_383._m14)), float3(0.0)), float3(2.2000000476837158203125)) * fast::max(_383._m29[_38068]._m0.z, 0.0));
                    _38068++;
                    continue;
                }
                float3 _6814 = (powr(fast::max((powr(float3(2.0) + _955.sample(_955Smplr, _6760, level(6.0)).xyz, float3(2.0)) * float3(_383._m12)) * _6791, float3(0.0)), float3(2.2000000476837158203125)) * mix(0.5, 1.0, 0.5 + _6781)) + (((_38069 * float3(0.1500000059604644775390625, 0.1599999964237213134765625, 0.0900000035762786865234375)) * powr(fast::max(float3(_6791), float3(0.0)), float3(2.2000000476837158203125))) * (0.5 - _6781));
                float3 _38081;
                float3 _38084;
                if (_383._m23 == 0)
                {
                    int3 _6920 = clamp(int3(floor(((_5119._m0 - _383._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_383._m5._m3.xyz) - int3(1));
                    int _6941 = ((((_6920.z * int(_383._m5._m3.y)) + _6920.y) * int(_383._m5._m3.x)) + _6920.x) * 2;
                    int _6947 = _6941 + 1;
                    float3 _38082;
                    float3 _38085;
                    _38085 = float3(0.0);
                    _38082 = float3(0.0);
                    float3 _38939;
                    float3 _38940;
                    for (int _38070 = 0; _38070 < _1436._m0[_6947]; _38085 = _38940, _38082 = _38939, _38070++)
                    {
                        int _6690 = _1436._m0[_6941] + _38070;
                        do
                        {
                            float3 _6987 = _4249._m1[_1453._m0[_6690]]._m0.xyz - _5119._m0;
                            float _6996 = fast::clamp(1.0 - (length(_6987) / _4249._m1[_1453._m0[_6690]]._m0.w), 0.0, 1.0);
                            if (_6996 <= 0.0)
                            {
                                _38940 = _38085;
                                _38939 = _38082;
                                break;
                            }
                            float3 _7010 = fast::normalize(_383._m2 * float4(_6987, 0.0)).xyz;
                            bool _7021 = _1084._m14 != 0;
                            float _7025 = dot(_7010, _38066);
                            float _38755;
                            if ((((_1084._m7 & 112) != int(0u)) || ((_1084._m7 & 8) != int(0u))) || _7021)
                            {
                                _38755 = abs(_7025);
                            }
                            else
                            {
                                _38755 = fast::max(0.0, _7025);
                            }
                            if ((_6996 * _38755) <= 0.0)
                            {
                                _38940 = _38085;
                                _38939 = _38082;
                                break;
                            }
                            float3 _7117 = (_4249._m1[_1453._m0[_6690]]._m1.xyz * _4249._m1[_1453._m0[_6690]]._m1.w) * _383._m13;
                            float3 _7130 = powr(fast::max(mix(float3(dot(_7117, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _7117, float3(_383._m14)) * _6996, float3(0.0)), float3(2.2000000476837158203125));
                            float _38813;
                            do
                            {
                                if (_4249._m1[_1453._m0[_6690]]._m2.x < 0.0)
                                {
                                    _38813 = 1.0;
                                    break;
                                }
                                float2 _7193 = float2(int2(_3433.get_width(), _3433.get_height()));
                                float2 _7200 = _4249._m1[_1453._m0[_6690]]._m2 / _7193;
                                float3 _7210 = _5119._m0 - _4249._m1[_1453._m0[_6690]]._m0.xyz;
                                float _7222 = ((_4249._m1[_1453._m0[_6690]]._m0.w * 3.0) * (length(_7210) / _4249._m1[_1453._m0[_6690]]._m0.w)) * 0.004999999888241291046142578125;
                                float3 _7244 = (_5119._m0 + ((_5119._m1 * _7222) * (1.0 - fast::max(dot(_5119._m1, fast::normalize(-_7210)), 0.0)))) - _4249._m1[_1453._m0[_6690]]._m0.xyz;
                                float _7250 = length(_7244) / _4249._m1[_1453._m0[_6690]]._m0.w;
                                float3 _7381 = abs(_7244);
                                float _7383 = _7381.x;
                                float _7385 = _7381.y;
                                bool _7386 = _7383 >= _7385;
                                bool _7394;
                                if (_7386)
                                {
                                    _7394 = _7383 >= _7381.z;
                                }
                                else
                                {
                                    _7394 = _7386;
                                }
                                int _38758;
                                if (_7394)
                                {
                                    _38758 = (_7244.x > 0.0) ? 0 : 1;
                                }
                                else
                                {
                                    bool _7420 = _7385 >= _7383;
                                    bool _7428;
                                    if (_7420)
                                    {
                                        _7428 = _7385 >= _7381.z;
                                    }
                                    else
                                    {
                                        _7428 = _7420;
                                    }
                                    int _38760;
                                    if (_7428)
                                    {
                                        _38760 = (_7244.y > 0.0) ? 2 : 3;
                                    }
                                    else
                                    {
                                        _38760 = (_7244.z > 0.0) ? 4 : 5;
                                    }
                                    _38758 = _38760;
                                }
                                float3 _38763;
                                float3 _38768;
                                if (_38758 == 0)
                                {
                                    _38768 = float3(0.0, -1.0, 0.0);
                                    _38763 = float3(0.0, 0.0, -1.0);
                                }
                                else
                                {
                                    float3 _38764;
                                    float3 _38769;
                                    if (_38758 == 1)
                                    {
                                        _38769 = float3(0.0, -1.0, 0.0);
                                        _38764 = float3(0.0, 0.0, 1.0);
                                    }
                                    else
                                    {
                                        float3 _38765;
                                        float3 _38770;
                                        if (_38758 == 2)
                                        {
                                            _38770 = float3(0.0, 0.0, 1.0);
                                            _38765 = float3(1.0, 0.0, 0.0);
                                        }
                                        else
                                        {
                                            bool _7492 = _38758 == 3;
                                            float3 _38766;
                                            if (_7492)
                                            {
                                                _38766 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                _38766 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_38758 == 4));
                                            }
                                            _38770 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_7492));
                                            _38765 = _38766;
                                        }
                                        _38769 = _38770;
                                        _38764 = _38765;
                                    }
                                    _38768 = _38769;
                                    _38763 = _38764;
                                }
                                float2 _7262 = float2(0.5) / _7193;
                                float2 _7265 = _7200 + _7262;
                                float2 _7271 = (_7200 + float2(0.03125)) - _7262;
                                float _7278 = _6996 * fast::clamp(1.0 - (_5376 * 0.00048828125), 0.0, 1.0);
                                int _38773;
                                if (_7278 > 0.300000011920928955078125)
                                {
                                    _38773 = 1;
                                }
                                else
                                {
                                    _38773 = (_7278 > 0.100000001490116119384765625) ? 2 : 4;
                                }
                                int _7291 = max(1, (_383._m18 / _38773));
                                float _38775;
                                _38775 = 0.0;
                                float _7365;
                                for (int _38774 = 0; _38774 < _7291; _38775 = _7365, _38774++)
                                {
                                    float3 _7337 = _7244 + (((_38763 * ((_6351 * _3698[_38774].x) - (_6349 * _3698[_38774].y))) - (_38768 * ((_6349 * _3698[_38774].x) + (_6351 * _3698[_38774].y)))) * _7222);
                                    float3 _7509 = abs(_7337);
                                    float _7511 = _7509.x;
                                    float _7513 = _7509.y;
                                    bool _7514 = _7511 >= _7513;
                                    bool _7522;
                                    if (_7514)
                                    {
                                        _7522 = _7511 >= _7509.z;
                                    }
                                    else
                                    {
                                        _7522 = _7514;
                                    }
                                    float _38776;
                                    float _38781;
                                    float _38786;
                                    int _38791;
                                    if (_7522)
                                    {
                                        bool _7528 = _7337.x > 0.0;
                                        float _38777;
                                        if (_7528)
                                        {
                                            _38777 = -_7337.z;
                                        }
                                        else
                                        {
                                            _38777 = _7337.z;
                                        }
                                        _38791 = _7528 ? 0 : 1;
                                        _38786 = _7511;
                                        _38781 = -_7337.y;
                                        _38776 = _38777;
                                    }
                                    else
                                    {
                                        bool _7548 = _7513 >= _7511;
                                        bool _7556;
                                        if (_7548)
                                        {
                                            _7556 = _7513 >= _7509.z;
                                        }
                                        else
                                        {
                                            _7556 = _7548;
                                        }
                                        float _38778;
                                        float _38783;
                                        float _38788;
                                        int _38793;
                                        if (_7556)
                                        {
                                            bool _7562 = _7337.y > 0.0;
                                            float _38784;
                                            if (_7562)
                                            {
                                                _38784 = _7337.z;
                                            }
                                            else
                                            {
                                                _38784 = -_7337.z;
                                            }
                                            _38793 = _7562 ? 2 : 3;
                                            _38788 = _7513;
                                            _38783 = _38784;
                                            _38778 = _7337.x;
                                        }
                                        else
                                        {
                                            bool _7580 = _7337.z > 0.0;
                                            float _38780;
                                            if (_7580)
                                            {
                                                _38780 = _7337.x;
                                            }
                                            else
                                            {
                                                _38780 = -_7337.x;
                                            }
                                            _38793 = _7580 ? 4 : 5;
                                            _38788 = _7509.z;
                                            _38783 = -_7337.y;
                                            _38778 = _38780;
                                        }
                                        _38791 = _38793;
                                        _38786 = _38788;
                                        _38781 = _38783;
                                        _38776 = _38778;
                                    }
                                    float2 _7605 = (float2(_38776, _38781) / float2(2.0 * _38786)) + float2(0.5);
                                    _7605.y = 1.0 - _7605.y;
                                    float3 _7361 = float3(fast::clamp(_7200 + (_7605 * float2(0.03125)), _7265, _7271), _7250);
                                    float _38796;
                                    do
                                    {
                                        if (_38791 == 0)
                                        {
                                            _38796 = _3433.sample_compare(_3433Smplr, _7361.xy, _7250);
                                            break;
                                        }
                                        else
                                        {
                                            if (_38791 == 1)
                                            {
                                                _38796 = _3444.sample_compare(_3444Smplr, _7361.xy, _7250);
                                                break;
                                            }
                                            else
                                            {
                                                if (_38791 == 2)
                                                {
                                                    _38796 = _3455.sample_compare(_3455Smplr, _7361.xy, _7250);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_38791 == 3)
                                                    {
                                                        _38796 = _3466.sample_compare(_3466Smplr, _7361.xy, _7250);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_38791 == 4)
                                                        {
                                                            _38796 = _3477.sample_compare(_3477Smplr, _7361.xy, _7250);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            _38796 = _3484.sample_compare(_3484Smplr, _7361.xy, _7250);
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
                                    _7365 = _38775 + _38796;
                                }
                                _38813 = _38775 / float(_7291);
                                break;
                            } while(false);
                            if (_38813 <= 0.0)
                            {
                                _38940 = _38085;
                                _38939 = _38082;
                                break;
                            }
                            bool _7058 = !_7021;
                            bool _7064;
                            if (_7058)
                            {
                                _7064 = _383._m19 != 0;
                            }
                            else
                            {
                                _7064 = _7058;
                            }
                            float _38926;
                            if (_7064)
                            {
                                float _38893;
                                do
                                {
                                    float3 _7699 = fast::normalize(float3(dot(_7010, _5119._m4), dot(_7010, _5119._m5), dot(_7010, _5119._m3)));
                                    float2 _7712 = ((_7699.xy / float2(fast::max(_7699.z, 0.100000001490116119384765625))) * _5958) * _5958;
                                    float _7718 = length(_7712) / exp2(_5381.y);
                                    float _7820 = fast::clamp((_7718 - 0.5) * 0.666666686534881591796875, 0.0, 1.0);
                                    if (_7820 <= 0.0)
                                    {
                                        _38893 = 1.0;
                                        break;
                                    }
                                    float3 _7827 = float3(_36719, 1.0);
                                    float4 _7829 = _1060.sample(_1060Smplr, _7827.xy, uint(rint(_7827.z)), level(_5381.y));
                                    float _7830 = _7829.w;
                                    float _7731 = 1.0 - _7830;
                                    float _7734 = _7820 * _7731;
                                    float _7751 = fast::clamp(ceil(((_7718 * _7734) * 2.0) * _383._m21), 1.0, 16.0 * _383._m21);
                                    float3 _7768 = float3((_7712 * _7734) * (float2(1.0) / float2(int3(_1060.get_width(), _1060.get_height(), _1060.get_array_size()).xy)), _7731) / float3(_7751);
                                    float _38888;
                                    float3 _38891;
                                    _38891 = float3(_36719, _7830);
                                    _38888 = 0.0;
                                    int _38887 = 0;
                                    for (;;)
                                    {
                                        bool _7780 = _38887 < int(_7751);
                                        bool _7786;
                                        if (_7780)
                                        {
                                            _7786 = (_38888 * 32.0) < 1.0;
                                        }
                                        else
                                        {
                                            _7786 = _7780;
                                        }
                                        if (_7786)
                                        {
                                            float3 _7790 = _38891 + _7768;
                                            float3 _7837 = float3(_7790.xy, 1.0);
                                            _38891 = _7790;
                                            _38888 = fast::max(_38888, _1060.sample(_1060Smplr, _7837.xy, uint(rint(_7837.z)), level(_5381.y)).w - _7790.z);
                                            _38887++;
                                            continue;
                                        }
                                        else
                                        {
                                            break;
                                        }
                                    }
                                    _38893 = fast::clamp(1.0 - (_38888 * 32.0), 0.0, 1.0);
                                    break;
                                } while(false);
                                float _7071 = _38813 * _38893;
                                if (_7071 <= 0.0)
                                {
                                    _38940 = _38085;
                                    _38939 = _38082;
                                    break;
                                }
                                _38926 = _7071;
                            }
                            else
                            {
                                _38926 = _38813;
                            }
                            _38940 = _38085 + ((_7130 * _38755) * _38926);
                            _38939 = _38082 + (((_7130 * _38926) * _32923.xyz) * powr(fast::max(0.0, dot(fast::normalize(_7010 + _5372), _38066)), _38065.w));
                            break;
                        } while(false);
                    }
                    _38084 = _38085;
                    _38081 = _38082;
                }
                else
                {
                    _38084 = float3(0.0);
                    _38081 = float3(0.0);
                }
                float3 _38080;
                float3 _38083;
                _38083 = _38084;
                _38080 = _38081;
                spvUnsafeArray<uint4, 4> _6658;
                float3 _39160;
                float3 _39161;
                for (int _38071 = 0; _38071 < _4279._m0; _38083 = _39161, _38080 = _39160, _38071++)
                {
                    _6658[0] = _4286._m1[0u];
                    _6658[1] = _4286._m1[1u];
                    _6658[2] = _4286._m1[2u];
                    _6658[3] = _4286._m1[3u];
                    if ((_6658[_38071 >> 7][(_38071 >> 5) & 3] & (1u << uint(_38071 & 31))) != 0u)
                    {
                        float3 _38722;
                        float3 _38723;
                        do
                        {
                            float3 _7913 = _4279._m1[_38071]._m0.xyz - _5119._m0;
                            float _7922 = fast::clamp(1.0 - (length(_7913) / _4279._m1[_38071]._m0.w), 0.0, 1.0);
                            if (_7922 <= 0.0)
                            {
                                _38723 = _38083;
                                _38722 = _38080;
                                break;
                            }
                            float3 _7936 = fast::normalize(_383._m2 * float4(_7913, 0.0)).xyz;
                            bool _7947 = _1084._m14 != 0;
                            float _7951 = dot(_7936, _38066);
                            float _38538;
                            if ((((_1084._m7 & 112) != int(0u)) || ((_1084._m7 & 8) != int(0u))) || _7947)
                            {
                                _38538 = abs(_7951);
                            }
                            else
                            {
                                _38538 = fast::max(0.0, _7951);
                            }
                            if ((_7922 * _38538) <= 0.0)
                            {
                                _38723 = _38083;
                                _38722 = _38080;
                                break;
                            }
                            float3 _8043 = (_4279._m1[_38071]._m1.xyz * _4279._m1[_38071]._m1.w) * _383._m13;
                            float3 _8056 = powr(fast::max(mix(float3(dot(_8043, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _8043, float3(_383._m14)) * _7922, float3(0.0)), float3(2.2000000476837158203125));
                            float _38596;
                            do
                            {
                                if (_4279._m1[_38071]._m2.x < 0.0)
                                {
                                    _38596 = 1.0;
                                    break;
                                }
                                float2 _8119 = float2(int2(_3433.get_width(), _3433.get_height()));
                                float2 _8126 = _4279._m1[_38071]._m2 / _8119;
                                float3 _8136 = _5119._m0 - _4279._m1[_38071]._m0.xyz;
                                float _8148 = ((_4279._m1[_38071]._m0.w * 3.0) * (length(_8136) / _4279._m1[_38071]._m0.w)) * 0.004999999888241291046142578125;
                                float3 _8170 = (_5119._m0 + ((_5119._m1 * _8148) * (1.0 - fast::max(dot(_5119._m1, fast::normalize(-_8136)), 0.0)))) - _4279._m1[_38071]._m0.xyz;
                                float _8176 = length(_8170) / _4279._m1[_38071]._m0.w;
                                float3 _8307 = abs(_8170);
                                float _8309 = _8307.x;
                                float _8311 = _8307.y;
                                bool _8312 = _8309 >= _8311;
                                bool _8320;
                                if (_8312)
                                {
                                    _8320 = _8309 >= _8307.z;
                                }
                                else
                                {
                                    _8320 = _8312;
                                }
                                int _38541;
                                if (_8320)
                                {
                                    _38541 = (_8170.x > 0.0) ? 0 : 1;
                                }
                                else
                                {
                                    bool _8346 = _8311 >= _8309;
                                    bool _8354;
                                    if (_8346)
                                    {
                                        _8354 = _8311 >= _8307.z;
                                    }
                                    else
                                    {
                                        _8354 = _8346;
                                    }
                                    int _38543;
                                    if (_8354)
                                    {
                                        _38543 = (_8170.y > 0.0) ? 2 : 3;
                                    }
                                    else
                                    {
                                        _38543 = (_8170.z > 0.0) ? 4 : 5;
                                    }
                                    _38541 = _38543;
                                }
                                float3 _38546;
                                float3 _38551;
                                if (_38541 == 0)
                                {
                                    _38551 = float3(0.0, -1.0, 0.0);
                                    _38546 = float3(0.0, 0.0, -1.0);
                                }
                                else
                                {
                                    float3 _38547;
                                    float3 _38552;
                                    if (_38541 == 1)
                                    {
                                        _38552 = float3(0.0, -1.0, 0.0);
                                        _38547 = float3(0.0, 0.0, 1.0);
                                    }
                                    else
                                    {
                                        float3 _38548;
                                        float3 _38553;
                                        if (_38541 == 2)
                                        {
                                            _38553 = float3(0.0, 0.0, 1.0);
                                            _38548 = float3(1.0, 0.0, 0.0);
                                        }
                                        else
                                        {
                                            bool _8418 = _38541 == 3;
                                            float3 _38549;
                                            if (_8418)
                                            {
                                                _38549 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                _38549 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_38541 == 4));
                                            }
                                            _38553 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_8418));
                                            _38548 = _38549;
                                        }
                                        _38552 = _38553;
                                        _38547 = _38548;
                                    }
                                    _38551 = _38552;
                                    _38546 = _38547;
                                }
                                float2 _8188 = float2(0.5) / _8119;
                                float2 _8191 = _8126 + _8188;
                                float2 _8197 = (_8126 + float2(0.03125)) - _8188;
                                float _8204 = _7922 * fast::clamp(1.0 - (_5376 * 0.00048828125), 0.0, 1.0);
                                int _38556;
                                if (_8204 > 0.300000011920928955078125)
                                {
                                    _38556 = 1;
                                }
                                else
                                {
                                    _38556 = (_8204 > 0.100000001490116119384765625) ? 2 : 4;
                                }
                                int _8217 = max(1, (_383._m18 / _38556));
                                float _38558;
                                _38558 = 0.0;
                                float _8291;
                                for (int _38557 = 0; _38557 < _8217; _38558 = _8291, _38557++)
                                {
                                    float3 _8263 = _8170 + (((_38546 * ((_6351 * _3698[_38557].x) - (_6349 * _3698[_38557].y))) - (_38551 * ((_6349 * _3698[_38557].x) + (_6351 * _3698[_38557].y)))) * _8148);
                                    float3 _8435 = abs(_8263);
                                    float _8437 = _8435.x;
                                    float _8439 = _8435.y;
                                    bool _8440 = _8437 >= _8439;
                                    bool _8448;
                                    if (_8440)
                                    {
                                        _8448 = _8437 >= _8435.z;
                                    }
                                    else
                                    {
                                        _8448 = _8440;
                                    }
                                    float _38559;
                                    float _38564;
                                    float _38569;
                                    int _38574;
                                    if (_8448)
                                    {
                                        bool _8454 = _8263.x > 0.0;
                                        float _38560;
                                        if (_8454)
                                        {
                                            _38560 = -_8263.z;
                                        }
                                        else
                                        {
                                            _38560 = _8263.z;
                                        }
                                        _38574 = _8454 ? 0 : 1;
                                        _38569 = _8437;
                                        _38564 = -_8263.y;
                                        _38559 = _38560;
                                    }
                                    else
                                    {
                                        bool _8474 = _8439 >= _8437;
                                        bool _8482;
                                        if (_8474)
                                        {
                                            _8482 = _8439 >= _8435.z;
                                        }
                                        else
                                        {
                                            _8482 = _8474;
                                        }
                                        float _38561;
                                        float _38566;
                                        float _38571;
                                        int _38576;
                                        if (_8482)
                                        {
                                            bool _8488 = _8263.y > 0.0;
                                            float _38567;
                                            if (_8488)
                                            {
                                                _38567 = _8263.z;
                                            }
                                            else
                                            {
                                                _38567 = -_8263.z;
                                            }
                                            _38576 = _8488 ? 2 : 3;
                                            _38571 = _8439;
                                            _38566 = _38567;
                                            _38561 = _8263.x;
                                        }
                                        else
                                        {
                                            bool _8506 = _8263.z > 0.0;
                                            float _38563;
                                            if (_8506)
                                            {
                                                _38563 = _8263.x;
                                            }
                                            else
                                            {
                                                _38563 = -_8263.x;
                                            }
                                            _38576 = _8506 ? 4 : 5;
                                            _38571 = _8435.z;
                                            _38566 = -_8263.y;
                                            _38561 = _38563;
                                        }
                                        _38574 = _38576;
                                        _38569 = _38571;
                                        _38564 = _38566;
                                        _38559 = _38561;
                                    }
                                    float2 _8531 = (float2(_38559, _38564) / float2(2.0 * _38569)) + float2(0.5);
                                    _8531.y = 1.0 - _8531.y;
                                    float3 _8287 = float3(fast::clamp(_8126 + (_8531 * float2(0.03125)), _8191, _8197), _8176);
                                    float _38579;
                                    do
                                    {
                                        if (_38574 == 0)
                                        {
                                            _38579 = _3433.sample_compare(_3433Smplr, _8287.xy, _8176);
                                            break;
                                        }
                                        else
                                        {
                                            if (_38574 == 1)
                                            {
                                                _38579 = _3444.sample_compare(_3444Smplr, _8287.xy, _8176);
                                                break;
                                            }
                                            else
                                            {
                                                if (_38574 == 2)
                                                {
                                                    _38579 = _3455.sample_compare(_3455Smplr, _8287.xy, _8176);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_38574 == 3)
                                                    {
                                                        _38579 = _3466.sample_compare(_3466Smplr, _8287.xy, _8176);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_38574 == 4)
                                                        {
                                                            _38579 = _3477.sample_compare(_3477Smplr, _8287.xy, _8176);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            _38579 = _3484.sample_compare(_3484Smplr, _8287.xy, _8176);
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
                                    _8291 = _38558 + _38579;
                                }
                                _38596 = _38558 / float(_8217);
                                break;
                            } while(false);
                            if (_38596 <= 0.0)
                            {
                                _38723 = _38083;
                                _38722 = _38080;
                                break;
                            }
                            bool _7984 = !_7947;
                            bool _7990;
                            if (_7984)
                            {
                                _7990 = _383._m19 != 0;
                            }
                            else
                            {
                                _7990 = _7984;
                            }
                            float _38709;
                            if (_7990)
                            {
                                float _38676;
                                do
                                {
                                    float3 _8625 = fast::normalize(float3(dot(_7936, _5119._m4), dot(_7936, _5119._m5), dot(_7936, _5119._m3)));
                                    float2 _8638 = ((_8625.xy / float2(fast::max(_8625.z, 0.100000001490116119384765625))) * _5958) * _5958;
                                    float _8644 = length(_8638) / exp2(_5381.y);
                                    float _8746 = fast::clamp((_8644 - 0.5) * 0.666666686534881591796875, 0.0, 1.0);
                                    if (_8746 <= 0.0)
                                    {
                                        _38676 = 1.0;
                                        break;
                                    }
                                    float3 _8753 = float3(_36719, 1.0);
                                    float4 _8755 = _1060.sample(_1060Smplr, _8753.xy, uint(rint(_8753.z)), level(_5381.y));
                                    float _8756 = _8755.w;
                                    float _8657 = 1.0 - _8756;
                                    float _8660 = _8746 * _8657;
                                    float _8677 = fast::clamp(ceil(((_8644 * _8660) * 2.0) * _383._m21), 1.0, 16.0 * _383._m21);
                                    float3 _8694 = float3((_8638 * _8660) * (float2(1.0) / float2(int3(_1060.get_width(), _1060.get_height(), _1060.get_array_size()).xy)), _8657) / float3(_8677);
                                    float _38671;
                                    float3 _38674;
                                    _38674 = float3(_36719, _8756);
                                    _38671 = 0.0;
                                    int _38670 = 0;
                                    for (;;)
                                    {
                                        bool _8706 = _38670 < int(_8677);
                                        bool _8712;
                                        if (_8706)
                                        {
                                            _8712 = (_38671 * 32.0) < 1.0;
                                        }
                                        else
                                        {
                                            _8712 = _8706;
                                        }
                                        if (_8712)
                                        {
                                            float3 _8716 = _38674 + _8694;
                                            float3 _8763 = float3(_8716.xy, 1.0);
                                            _38674 = _8716;
                                            _38671 = fast::max(_38671, _1060.sample(_1060Smplr, _8763.xy, uint(rint(_8763.z)), level(_5381.y)).w - _8716.z);
                                            _38670++;
                                            continue;
                                        }
                                        else
                                        {
                                            break;
                                        }
                                    }
                                    _38676 = fast::clamp(1.0 - (_38671 * 32.0), 0.0, 1.0);
                                    break;
                                } while(false);
                                float _7997 = _38596 * _38676;
                                if (_7997 <= 0.0)
                                {
                                    _38723 = _38083;
                                    _38722 = _38080;
                                    break;
                                }
                                _38709 = _7997;
                            }
                            else
                            {
                                _38709 = _38596;
                            }
                            _38723 = _38083 + ((_8056 * _38538) * _38709);
                            _38722 = _38080 + (((_8056 * _38709) * _32923.xyz) * powr(fast::max(0.0, dot(fast::normalize(_7936 + _5372), _38066)), _38065.w));
                            break;
                        } while(false);
                        _39161 = _38723;
                        _39160 = _38722;
                    }
                    else
                    {
                        _39161 = _38083;
                        _39160 = _38080;
                    }
                }
                float3 _38134;
                do
                {
                    float4 _8886 = _1510.sample(_1510Smplr, _5119._m7);
                    float3 _8894 = ((_8886.xyz * 2.0) - float3(1.0)) * _383._m15;
                    float _8812 = length(_8894);
                    if (_8812 == 0.0)
                    {
                        _38134 = _38083;
                        break;
                    }
                    float _8838 = _8812 * ((dot(_5119._m3, fast::normalize(float3x3(_383._m2[0].xyz, _383._m2[1].xyz, _383._m2[2].xyz) * _8894)) < (-0.25)) ? 0.25 : 1.0);
                    if (_8838 == 0.0)
                    {
                        _38134 = _38083;
                        break;
                    }
                    float3 _8854 = (_5119._m0 * 0.0500000007450580596923828125) + float3(float(_383._m11) * 0.0005000000237487256526947021484375);
                    float3 _8909 = floor(_8854);
                    float3 _8912 = _8854 - _8909;
                    float3 _8920 = (_8912 * _8912) * (float3(3.0) - (_8912 * 2.0));
                    float3 _8994 = fract(_8909 * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _9003 = _8994 + float3(dot(_8994, _8994.yxz + float3(19.1900005340576171875)));
                    float _9005 = _9003.x;
                    float _9007 = _9003.y;
                    float _9010 = _9003.z;
                    float3 _9037 = fract((_8909 + float3(1.0, 0.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _9046 = _9037 + float3(dot(_9037, _9037.yxz + float3(19.1900005340576171875)));
                    float _9048 = _9046.x;
                    float _9050 = _9046.y;
                    float _9053 = _9046.z;
                    float _8934 = _8920.x;
                    float3 _9080 = fract((_8909 + float3(0.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _9089 = _9080 + float3(dot(_9080, _9080.yxz + float3(19.1900005340576171875)));
                    float _9091 = _9089.x;
                    float _9093 = _9089.y;
                    float _9096 = _9089.z;
                    float3 _9123 = fract((_8909 + float3(1.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _9132 = _9123 + float3(dot(_9123, _9123.yxz + float3(19.1900005340576171875)));
                    float _9134 = _9132.x;
                    float _9136 = _9132.y;
                    float _9139 = _9132.z;
                    float _8952 = _8920.z;
                    float3 _9166 = fract((_8909 + float3(0.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _9175 = _9166 + float3(dot(_9166, _9166.yxz + float3(19.1900005340576171875)));
                    float _9177 = _9175.x;
                    float _9179 = _9175.y;
                    float _9182 = _9175.z;
                    float3 _9209 = fract((_8909 + float3(1.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _9218 = _9209 + float3(dot(_9209, _9209.yxz + float3(19.1900005340576171875)));
                    float _9220 = _9218.x;
                    float _9222 = _9218.y;
                    float _9225 = _9218.z;
                    float3 _9252 = fract((_8909 + float3(0.0, 1.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _9261 = _9252 + float3(dot(_9252, _9252.yxz + float3(19.1900005340576171875)));
                    float _9263 = _9261.x;
                    float _9265 = _9261.y;
                    float _9268 = _9261.z;
                    float3 _9295 = fract((_8909 + float3(1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _9304 = _9295 + float3(dot(_9295, _9295.yxz + float3(19.1900005340576171875)));
                    float _9306 = _9304.x;
                    float _9308 = _9304.y;
                    float _9311 = _9304.z;
                    float _8989 = mix(mix(mix(dot(_8912, float3(-1.0) + (fract(float3((_9005 + _9007) * _9010, (_9005 + _9010) * _9007, (_9007 + _9010) * _9005)) * 2.0)), dot(_8912 - float3(1.0, 0.0, 0.0), float3(-1.0) + (fract(float3((_9048 + _9050) * _9053, (_9048 + _9053) * _9050, (_9050 + _9053) * _9048)) * 2.0)), _8934), mix(dot(_8912 - float3(0.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_9091 + _9093) * _9096, (_9091 + _9096) * _9093, (_9093 + _9096) * _9091)) * 2.0)), dot(_8912 - float3(1.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_9134 + _9136) * _9139, (_9134 + _9139) * _9136, (_9136 + _9139) * _9134)) * 2.0)), _8934), _8952), mix(mix(dot(_8912 - float3(0.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_9177 + _9179) * _9182, (_9177 + _9182) * _9179, (_9179 + _9182) * _9177)) * 2.0)), dot(_8912 - float3(1.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_9220 + _9222) * _9225, (_9220 + _9225) * _9222, (_9222 + _9225) * _9220)) * 2.0)), _8934), mix(dot(_8912 - float3(0.0, 1.0, 1.0), float3(-1.0) + (fract(float3((_9263 + _9265) * _9268, (_9263 + _9268) * _9265, (_9265 + _9268) * _9263)) * 2.0)), dot(_8912 - float3(1.0), float3(-1.0) + (fract(float3((_9306 + _9308) * _9311, (_9306 + _9311) * _9308, (_9308 + _9311) * _9306)) * 2.0)), _8934), _8952), _8920.y);
                    _38134 = _38083 + fast::max(float3(0.0), ((_6814 + _38083) * _8838) * fast::clamp(powr(1.019999980926513671875 - abs(_8989), 5.0), 0.0, 1.0));
                    break;
                } while(false);
                bool _9361 = (_1084._m7 & 112) != int(0u);
                bool _9365 = (_1084._m7 & 8) != int(0u);
                bool _9368 = _1084._m14 != 0;
                float _9506 = 1.0 - fast::clamp(_6335 * 0.001953125, 0.0, 1.0);
                float3 _38136;
                float3 _38137;
                _38137 = _38134;
                _38136 = _38080;
                float3 _39174;
                float3 _39175;
                float _39338;
                float _38412;
                for (int _38135 = 0; _38135 < _383._m27; _38412 = _39338, _38137 = _39175, _38136 = _39174, _38135++)
                {
                    float3 _9390 = fast::normalize(_383._m2 * float4(_383._m29[_38135]._m0.xyz, 0.0)).xyz;
                    float _9394 = dot(_9390, _38066);
                    float _38380;
                    if ((_9361 || _9365) || _9368)
                    {
                        _38380 = abs(_9394);
                    }
                    else
                    {
                        _38380 = fast::max(0.0, _9394);
                    }
                    if (_38380 <= 0.0)
                    {
                        _39338 = _38412;
                        _39175 = _38137;
                        _39174 = _38136;
                        continue;
                    }
                    float _38430;
                    if (_383._m29[_38135]._m5 > 0.0)
                    {
                        float _9550 = mix(1.0, _2877.sample(_2877Smplr, (((_5119._m0.xy + (_383._m41.xy * (_383._m41.z - _5119._m0.z))) - _383._m40.xy) * _383._m40.zw), level(0.0)).x, _383._m29[_38135]._m5 * fast::clamp(1.0 - ((_5119._m0.z - _383._m41.z) * _383._m41.w), 0.0, 1.0));
                        if (_9550 <= 0.0)
                        {
                            _39338 = _38412;
                            _39175 = _38137;
                            _39174 = _38136;
                            continue;
                        }
                        _38430 = _9550;
                    }
                    else
                    {
                        _38430 = 1.0;
                    }
                    float _38407;
                    do
                    {
                        if (_383._m29[_38135]._m3 == 0)
                        {
                            _38407 = 1.0;
                            break;
                        }
                        float2 _9602 = float2(1.0) / float2(int3(_2993.get_width(), _2993.get_height(), _2993.get_array_size()).xy);
                        bool _38399;
                        float _38408;
                        int _38383 = 0;
                        for (;;)
                        {
                            if (_38383 < _383._m29[_38135]._m3)
                            {
                                int _9685 = _38383 / 4;
                                int _9687 = spvSMod(_38383, 4);
                                float4 _9703 = _383._m29[_38135]._m7[_38383] * float4(_5119._m0 + (_6760 * _383._m29[_38135]._m2[_9685][_9687]), 1.0);
                                float _9706 = _9703.x * 0.5;
                                float _9707 = _9706 + 0.5;
                                float _9710 = _9703.y * 0.5;
                                float _9711 = 0.5 - _9710;
                                float _9713 = _9703.z;
                                float3 _9714 = float3(_9707, _9711, _9713);
                                float _9730 = _9602.x * 2.0;
                                float _9731 = fast::min(fast::min(_9707, _9711), fast::min(0.5 - _9706, _9710 + 0.5)) - _9730;
                                if ((isunordered(_9731, 0.0) || _9731 < 0.0))
                                {
                                    _38383++;
                                    continue;
                                }
                                float _9779 = float(_383._m29[_38135]._m4 + _38383);
                                int _38384;
                                float _38385;
                                _38385 = 0.0;
                                _38384 = -1;
                                float _38406;
                                for (; _38384 <= 1; _38385 = _38406, _38384++)
                                {
                                    _38406 = _38385;
                                    for (int _38404 = -1; _38404 <= 1; )
                                    {
                                        float4 _9806 = float4(_9714.xy + (float2(float(_38384), float(_38404)) * _9602), _9779, _9713);
                                        _38406 += _2993.sample_compare(_2993Smplr, _9806.xy, uint(rint(_9806.z)), _9713);
                                        _38404++;
                                        continue;
                                    }
                                }
                                float _9820 = _38385 * 0.111111111938953399658203125;
                                int _9751 = _38383 + 1;
                                bool _9757 = _383._m29[_38135]._m6 > 0.0;
                                float _38386;
                                if ((_9751 == _383._m29[_38135]._m3) && _9757)
                                {
                                    _38386 = mix(1.0, _9820, fast::clamp(_9731 / _383._m29[_38135]._m6, 0.0, 1.0));
                                }
                                else
                                {
                                    _38386 = _9820;
                                }
                                float _9627 = _9731 * 10.0;
                                bool _9629 = _9627 < 1.0;
                                bool _9636;
                                if (_9629)
                                {
                                    _9636 = _9751 < _383._m29[_38135]._m3;
                                }
                                else
                                {
                                    _9636 = _9629;
                                }
                                float _38396;
                                if (_9636)
                                {
                                    float4 _9845 = _383._m29[_38135]._m7[_9751] * float4(_5119._m0 + (_6760 * _383._m29[_38135]._m2[_9751 / 4][spvSMod(_9751, 4)]), 1.0);
                                    float _9848 = _9845.x * 0.5;
                                    float _9849 = _9848 + 0.5;
                                    float _9852 = _9845.y * 0.5;
                                    float _9853 = 0.5 - _9852;
                                    float _9855 = _9845.z;
                                    float3 _9856 = float3(_9849, _9853, _9855);
                                    float _9873 = fast::min(fast::min(_9849, _9853), fast::min(0.5 - _9848, _9852 + 0.5)) - _9730;
                                    float _38397;
                                    if (_9873 >= 0.0)
                                    {
                                        float _9921 = float(_383._m29[_38135]._m4 + _9751);
                                        int _38391;
                                        float _38392;
                                        _38392 = 0.0;
                                        _38391 = -1;
                                        float _38403;
                                        for (; _38391 <= 1; _38392 = _38403, _38391++)
                                        {
                                            _38403 = _38392;
                                            for (int _38401 = -1; _38401 <= 1; )
                                            {
                                                float4 _9948 = float4(_9856.xy + (float2(float(_38391), float(_38401)) * _9602), _9921, _9855);
                                                _38403 += _2993.sample_compare(_2993Smplr, _9948.xy, uint(rint(_9948.z)), _9855);
                                                _38401++;
                                                continue;
                                            }
                                        }
                                        float _9962 = _38392 * 0.111111111938953399658203125;
                                        float _38393;
                                        if (((_38383 + 2) == _383._m29[_38135]._m3) && _9757)
                                        {
                                            _38393 = mix(1.0, _9962, fast::clamp(_9873 / _383._m29[_38135]._m6, 0.0, 1.0));
                                        }
                                        else
                                        {
                                            _38393 = _9962;
                                        }
                                        _38397 = mix(_38393, _38386, _9627);
                                    }
                                    else
                                    {
                                        float _38398;
                                        if (_9757)
                                        {
                                            _38398 = mix(1.0, _38386, _9627);
                                        }
                                        else
                                        {
                                            _38398 = _38386;
                                        }
                                        _38397 = _38398;
                                    }
                                    _38396 = _38397;
                                }
                                else
                                {
                                    _38396 = _38386;
                                }
                                _38408 = _38396;
                                _38399 = true;
                                break;
                            }
                            else
                            {
                                _38408 = _38412;
                                _38399 = false;
                                break;
                            }
                        }
                        if (_38399)
                        {
                            _38407 = _38408;
                            break;
                        }
                        _38407 = 1.0;
                        break;
                    } while(false);
                    float _9436 = _38430 * _38407;
                    if (_9436 <= 0.0)
                    {
                        _39338 = _38407;
                        _39175 = _38137;
                        _39174 = _38136;
                        continue;
                    }
                    bool _9442 = !_9368;
                    bool _9448;
                    if (_9442)
                    {
                        _9448 = _383._m19 != 0;
                    }
                    else
                    {
                        _9448 = _9442;
                    }
                    bool _9454;
                    if (_9448)
                    {
                        _9454 = _5958 != 0.0;
                    }
                    else
                    {
                        _9454 = _9448;
                    }
                    float _38528;
                    if (_9454 && (_9506 > 0.0))
                    {
                        float _38483;
                        do
                        {
                            float3 _10000 = fast::normalize(float3(dot(_9390, _5119._m4), dot(_9390, _5119._m5), dot(_9390, _5119._m3)));
                            float2 _10013 = ((_10000.xy / float2(fast::max(_10000.z, 0.100000001490116119384765625))) * _5958) * _5958;
                            float _10019 = length(_10013) / exp2(_5381.y);
                            float _10121 = fast::clamp((_10019 - 0.5) * 0.666666686534881591796875, 0.0, 1.0);
                            if (_10121 <= 0.0)
                            {
                                _38483 = 1.0;
                                break;
                            }
                            float3 _10128 = float3(_36719, 1.0);
                            float4 _10130 = _1060.sample(_1060Smplr, _10128.xy, uint(rint(_10128.z)), level(_5381.y));
                            float _10131 = _10130.w;
                            float _10032 = 1.0 - _10131;
                            float _10035 = _10121 * _10032;
                            float _10052 = fast::clamp(ceil(((_10019 * _10035) * 2.0) * _383._m21), 1.0, 16.0 * _383._m21);
                            float3 _10069 = float3((_10013 * _10035) * (float2(1.0) / float2(int3(_1060.get_width(), _1060.get_height(), _1060.get_array_size()).xy)), _10032) / float3(_10052);
                            float _38478;
                            float3 _38481;
                            _38481 = float3(_36719, _10131);
                            _38478 = 0.0;
                            int _38477 = 0;
                            for (;;)
                            {
                                bool _10081 = _38477 < int(_10052);
                                bool _10087;
                                if (_10081)
                                {
                                    _10087 = (_38478 * 32.0) < 1.0;
                                }
                                else
                                {
                                    _10087 = _10081;
                                }
                                if (_10087)
                                {
                                    float3 _10091 = _38481 + _10069;
                                    float3 _10138 = float3(_10091.xy, 1.0);
                                    _38481 = _10091;
                                    _38478 = fast::max(_38478, _1060.sample(_1060Smplr, _10138.xy, uint(rint(_10138.z)), level(_5381.y)).w - _10091.z);
                                    _38477++;
                                    continue;
                                }
                                else
                                {
                                    break;
                                }
                            }
                            _38483 = fast::clamp(1.0 - (_38478 * 32.0), 0.0, 1.0);
                            break;
                        } while(false);
                        float _9466 = _9436 * mix(1.0, _38483, _9506);
                        if (_9466 <= 0.0)
                        {
                            _39338 = _38407;
                            _39175 = _38137;
                            _39174 = _38136;
                            continue;
                        }
                        _38528 = _9466;
                    }
                    else
                    {
                        _38528 = _9436;
                    }
                    float3 _10161 = (_383._m29[_38135]._m1.xyz * _383._m29[_38135]._m1.w) * _383._m13;
                    float3 _10174 = powr(fast::max(mix(float3(dot(_10161, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _10161, float3(_383._m14)), float3(0.0)), float3(2.2000000476837158203125));
                    _39338 = _38407;
                    _39175 = _38137 + ((_10174 * _38380) * _38528);
                    _39174 = _38136 + (((_10174 * _38528) * _32923.xyz) * powr(fast::max(0.0, dot(fast::normalize(_9390 + _5372), _38066)), _38065.w));
                }
                _38163 = _38066;
                _38159 = _32923;
                _38144 = _38136;
                _38139 = _38137;
                _38138 = _6814;
            }
            else
            {
                _38163 = _36671;
                _38159 = _36681;
                _38144 = float3(0.0);
                _38139 = float3(0.0);
                _38138 = float3(0.0);
            }
            float3 _38153;
            float3 _38154;
            float3 _38155;
            if (_6337 > 0.0)
            {
                float3 _6375 = float3(_6337);
                bool _10226;
                if (_5311)
                {
                    _10226 = (_1084._m7 & 120) == 0;
                }
                else
                {
                    _10226 = _5311;
                }
                float3 _10229 = fast::normalize(_5119._m1);
                float3 _38141;
                _38141 = float3(0.0);
                float3 _39176;
                for (int _38140 = 0; _38140 < _383._m27; _38141 = _39176, _38140++)
                {
                    float _10242 = dot(_383._m29[_38140]._m0.xyz, _10229);
                    float _38358;
                    if (_10226)
                    {
                        _38358 = fast::max(0.0, _10242);
                    }
                    else
                    {
                        _38358 = abs(_10242);
                    }
                    if (_38358 <= 0.0)
                    {
                        _39176 = _38141;
                        continue;
                    }
                    float _38360;
                    if (_383._m29[_38140]._m5 > 0.0)
                    {
                        _38360 = mix(1.0, _2877.sample(_2877Smplr, (((_5119._m0.xy + (_383._m41.xy * (_383._m41.z - _5119._m0.z))) - _383._m40.xy) * _383._m40.zw), level(0.0)).x, _383._m29[_38140]._m5 * fast::clamp(1.0 - ((_5119._m0.z - _383._m41.z) * _383._m41.w), 0.0, 1.0));
                    }
                    else
                    {
                        _38360 = 1.0;
                    }
                    float _38373;
                    if (_38360 > 0.0)
                    {
                        float _38363;
                        do
                        {
                            int _10358 = _383._m29[_38140]._m3 - 1;
                            if (_10358 < 0)
                            {
                                _38363 = 1.0;
                                break;
                            }
                            float4 _10439 = _383._m29[_38140]._m7[_10358] * float4(_5119._m0 + (_10229 * _383._m29[_38140]._m2[_10358 / 4][spvSMod(_10358, 4)]), 1.0);
                            float _10442 = _10439.x * 0.5;
                            float _10443 = _10442 + 0.5;
                            float _10446 = _10439.y * 0.5;
                            float _10447 = 0.5 - _10446;
                            float _10449 = _10439.z;
                            float _10467 = fast::min(fast::min(_10443, _10447), fast::min(0.5 - _10442, _10446 + 0.5)) - ((float2(1.0) / float2(int3(_2993.get_width(), _2993.get_height(), _2993.get_array_size()).xy)).x * 2.0);
                            if ((isunordered(_10467, 0.0) || _10467 < 0.0))
                            {
                                _38363 = 1.0;
                                break;
                            }
                            float4 _10394 = float4(_10443, _10447, float(_383._m29[_38140]._m4 + _10358), _10449);
                            float _10396 = _2993.sample_compare(_2993Smplr, _10394.xy, uint(rint(_10394.z)), _10449);
                            float _38362;
                            if (_383._m29[_38140]._m6 > 0.0)
                            {
                                _38362 = mix(1.0, _10396, fast::clamp(_10467 / _383._m29[_38140]._m6, 0.0, 1.0));
                            }
                            else
                            {
                                _38362 = _10396;
                            }
                            _38363 = _38362;
                            break;
                        } while(false);
                        _38373 = _38360 * _38363;
                    }
                    else
                    {
                        _38373 = _38360;
                    }
                    float3 _10489 = (_383._m29[_38140]._m1.xyz * _383._m29[_38140]._m1.w) * _383._m13;
                    _39176 = _38141 + ((powr(fast::max(mix(float3(dot(_10489, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _10489, float3(_383._m14)), float3(0.0)), float3(2.2000000476837158203125)) * _38358) * _38373);
                }
                _38155 = mix(_38138, _5119._m9, _6375);
                _38154 = mix(_38139, _5119._m10 + _38141, _6375);
                _38153 = _38144 * (1.0 - _6337);
            }
            else
            {
                _38155 = _38138;
                _38154 = _38139;
                _38153 = _38144;
            }
            float3 _5437 = _38155 + _38154;
            float4 _5439 = out.m_5151;
            float3 _10523 = powr(fast::max((powr(fast::max(_5439.xyz, float3(0.0)), float3(2.2000000476837158203125)) * _5437) + _38153, float3(0.0)), float3(0.4545454680919647216796875));
            out.m_5151.x = _10523.x;
            out.m_5151.y = _10523.y;
            out.m_5151.z = _10523.z;
            if ((_1084._m7 & 65536) != int(0u))
            {
                float4 _10528 = _1525.sample(_1525Smplr, _5119._m7);
                float3 _38206;
                do
                {
                    float _10560 = 1.0 - _6337;
                    if (_10560 <= 0.0)
                    {
                        _38206 = out.m_5151.xyz;
                        break;
                    }
                    float3 _10571 = float3(_36719, 2.0);
                    float4 _10572 = _1060.sample(_1060Smplr, _10571.xy, uint(rint(_10571.z)));
                    float3x3 _10585 = transpose(float3x3(_383._m2[0].xyz, _383._m2[1].xyz, _383._m2[2].xyz));
                    float3 _10592 = _10585 * reflect(-_5372, _38163);
                    float _10674 = _10592.z;
                    float _10700 = fast::max(dot(_10592, _383._m31.xyz), 0.0);
                    float _10704 = 1.0 - abs(_10674);
                    float _38203;
                    do
                    {
                        if (_383._m7.z <= 0.0)
                        {
                            _38203 = 0.0;
                            break;
                        }
                        float3 _10759 = fast::normalize(_10592);
                        float _10761 = _10759.z;
                        float _38202;
                        if (_10761 > 0.0)
                        {
                            float3 _10825 = -(_10585 * _383._m2[3].xyz);
                            float _10765 = _10825.z;
                            _38202 = fast::clamp((fast::max(_383._m35 - _10765, 0.0) + (_383._m37 * exp((-fast::max(fast::max(_10765, _383._m35) - _383._m35, 0.0)) / _383._m37))) / (_10761 * _383._m7.y), 0.0, 1.0);
                        }
                        else
                        {
                            _38202 = 1.0;
                        }
                        _38203 = ((_383._m6.w * _383._m34) * (1.0 - smoothstep(0.0, _383._m7.z, _10761))) * mix(_38202, 1.0, _383._m36);
                        break;
                    } while(false);
                    float3 _38205;
                    _38205 = float3(0.0);
                    for (int _38204 = 0; _38204 < _383._m27; )
                    {
                        float3 _10889 = (_383._m29[_38204]._m1.xyz * _383._m29[_38204]._m1.w) * _383._m13;
                        _38205 += (powr(fast::max(mix(float3(dot(_10889, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _10889, float3(_383._m14)), float3(0.0)), float3(2.2000000476837158203125)) * fast::max(_383._m29[_38204]._m0.z, 0.0));
                        _38204++;
                        continue;
                    }
                    float3 _10609 = mix(_38205 * float3(0.1500000059604644775390625, 0.1599999964237213134765625, 0.0900000035762786865234375), powr(fast::max(mix((_955.sample(_955Smplr, float3(-_10592.x, _10592.y, _10674), level(fast::clamp(7.0 - log2(_38159.w + 1.0), 0.0, 6.0))).xyz * _383._m30.xyz) + (_383._m33.xyz * ((((((_10700 * _10700) * _10700) * _10700) * _10704) * _10704) + (0.5 * powr(_10700, 64.0)))), _383._m6.xyz, float3(fast::max(_38203, _383._m6.w * _383._m30.w))), float3(0.0)), float3(2.2000000476837158203125)), float3(smoothstep(-0.100000001490116119384765625, 0.100000001490116119384765625, _10674)));
                    float _10622 = 1.0 - fast::clamp(dot(_38163, _5372), 0.0, 1.0);
                    float _10625 = _10622 * _10622;
                    float3 _10630 = fast::clamp(powr(fast::max(_10572.xyz, float3(0.0)), float3(2.2000000476837158203125)) * 2.0, float3(0.0), float3(1.0));
                    _38206 = powr(fast::max(powr(fast::max(out.m_5151.xyz, float3(0.0)), float3(2.2000000476837158203125)) + (((((_10630 + ((float3(1.0) - _10630) * ((_10625 * _10625) * _10622))) * mix(float3(dot(_10609, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _10609, float3(0.1500000059604644775390625))) * powr(_10572.w, 4.0)) * (1.0 - (_10528.x * _383._m16))) * _10560), float3(0.0)), float3(0.4545454680919647216796875));
                    break;
                } while(false);
                out.m_5151.x = _38206.x;
                out.m_5151.y = _38206.y;
                out.m_5151.z = _38206.z;
            }
            float _10925 = _383._m6.w * _383._m34;
            float3 _10999 = transpose(float3x3(_383._m2[0].xyz, _383._m2[1].xyz, _383._m2[2].xyz)) * _383._m2[3].xyz;
            float3 _11000 = -_10999;
            float _10952 = _11000.z;
            float _10956 = fast::min(_10952, _5119._m0.z);
            float _10960 = fast::max(_10952, _5119._m0.z);
            float _10963 = _10960 - _10956;
            float _38212;
            if (_10963 > 1.0)
            {
                _38212 = ((fast::min(_10960, _383._m35) - fast::min(_10956, _383._m35)) + (_383._m37 * (exp((-fast::max(fast::max(_10956, _383._m35) - _383._m35, 0.0)) / _383._m37) - exp((-fast::max(fast::max(_10960, _383._m35) - _383._m35, 0.0)) / _383._m37)))) / _10963;
            }
            else
            {
                _38212 = exp((-fast::max((0.5 * (_10956 + _10960)) - _383._m35, 0.0)) / _383._m37);
            }
            float _10939 = _10925 * smoothstep(_383._m7.x, fast::max(_383._m7.y, _383._m7.x + 1.0), _5376 * mix(_38212, 1.0, _383._m36));
            float4 _5483 = out.m_5151;
            float3 _5489 = float3(_10939);
            float3 _5490 = mix(_5483.xyz, _383._m6.xyz, _5489);
            out.m_5151.x = _5490.x;
            out.m_5151.y = _5490.y;
            out.m_5151.z = _5490.z;
            float _38217;
            do
            {
                if (_383._m6.w <= 0.0)
                {
                    _38217 = 0.0;
                    break;
                }
                float _38213;
                do
                {
                    if (_383._m28.y <= 0.0)
                    {
                        _38213 = 0.0;
                        break;
                    }
                    _38213 = smoothstep(_383._m28.x, fast::max(_383._m28.y, _383._m28.x + 1.0), distance(_11000, _5119._m0));
                    break;
                } while(false);
                float _38216;
                do
                {
                    if (_383._m7.w <= 0.0)
                    {
                        _38216 = 0.0;
                        break;
                    }
                    float _38215;
                    _38215 = 0.0;
                    for (int _38214 = 0; _38214 < 16; )
                    {
                        float2 _11167 = mix(_11000.xy, _5119._m0.xy, float2((float(_38214) + 0.5) * 0.0625));
                        float2 _11178 = fast::min(_11167 - _383._m8.xy, _383._m8.zw - _11167);
                        _38215 += (1.0 - smoothstep(0.0, _383._m7.w, fast::min(_11178.x, _11178.y)));
                        _38214++;
                        continue;
                    }
                    _38216 = 1.0 - exp(-(((_38215 * 0.375) * distance(_11000.xy, _5119._m0.xy)) / _383._m7.w));
                    break;
                } while(false);
                _38217 = _383._m6.w * fast::max(_38213, _38216);
                break;
            } while(false);
            bool _5503 = _38217 > 0.0;
            if (_5503)
            {
                float4 _5506 = out.m_5151;
                float3 _11218 = fast::normalize(_5119._m0 + _10999);
                float4 _11252 = _955.sample(_955Smplr, float3(-_11218.x, _11218.yz));
                float _11275 = fast::max(dot(_11218, _383._m31.xyz), 0.0);
                float _11279 = 1.0 - abs(_11218.z);
                float _38219;
                do
                {
                    if (_383._m7.z <= 0.0)
                    {
                        _38219 = 0.0;
                        break;
                    }
                    float3 _11334 = fast::normalize(_11218);
                    float _11336 = _11334.z;
                    float _38218;
                    if (_11336 > 0.0)
                    {
                        _38218 = fast::clamp((fast::max(_383._m35 - _10952, 0.0) + (_383._m37 * exp((-fast::max(fast::max(_10952, _383._m35) - _383._m35, 0.0)) / _383._m37))) / (_11336 * _383._m7.y), 0.0, 1.0);
                    }
                    else
                    {
                        _38218 = 1.0;
                    }
                    _38219 = (_10925 * (1.0 - smoothstep(0.0, _383._m7.z, _11336))) * mix(_38218, 1.0, _383._m36);
                    break;
                } while(false);
                float3 _5514 = mix(_5506.xyz, mix((_11252.xyz * _383._m30.xyz) + (_383._m33.xyz * ((((((_11275 * _11275) * _11275) * _11275) * _11279) * _11279) + (0.5 * powr(_11275, 64.0)))), _383._m6.xyz, float3(fast::max(_38219, _383._m6.w * _383._m30.w))), float3(_38217));
                out.m_5151.x = _5514.x;
                out.m_5151.y = _5514.y;
                out.m_5151.z = _5514.z;
            }
            if (_1084._m31 != 0)
            {
                do
                {
                    float _11435 = (1.0 - _10939) * (1.0 - _38217);
                    for (int _38220 = 0; _38220 < 2; _38220++)
                    {
                        if ((_1084._m31 & (1 << _38220)) == 0)
                        {
                            continue;
                        }
                        float4 _11458 = _5116.sample(_5116Smplr, (_5119._m6 * _1084._m32[_38220].xy));
                        float _38355;
                        if (_1084._m32[_38220].w > 0.0)
                        {
                            _38355 = 1.0 - smoothstep(_1084._m32[_38220].z, _1084._m32[_38220].w, _5376);
                        }
                        else
                        {
                            _38355 = 1.0;
                        }
                        float4 _11484 = out.m_5151;
                        float3 _11486 = _11484.xyz * (float3(1.0) - ((_11458.xyz * _5119._m8.xyz) * (_11435 * _38355)));
                        out.m_5151.x = _11486.x;
                        out.m_5151.y = _11486.y;
                        out.m_5151.z = _11486.z;
                    }
                    if ((_1084._m31 & 4) == 0)
                    {
                        break;
                    }
                    bool _11505 = _1084._m25 > 0.0;
                    bool _11513;
                    if (_11505)
                    {
                        _11513 = _5376 >= _1084._m25;
                    }
                    else
                    {
                        _11513 = _11505;
                    }
                    if (_11513)
                    {
                        break;
                    }
                    float2 _11749 = float2(_5119._m0.x - _1084._m28, _1084._m29 - _5119._m0.y) * _1084._m30;
                    float2 _11753 = fast::clamp(_11749, float2(0.0), float2(1.0));
                    float2 _11761 = (_11753 * float2(int2(_1250.get_width(), _1250.get_height()))) - float2(0.5);
                    int2 _11764 = int2(floor(_11761));
                    float2 _11766 = fract(_11761);
                    float4 _12472 = _1250.read(uint2(clamp(_11764, int2(0), int2(_1250.get_width(), _1250.get_height()) - int2(1))), 0);
                    float _12475 = _12472.z * 255.0;
                    bool _12476 = _12475 > 254.5;
                    bool _12483;
                    if (_12476)
                    {
                        _12483 = (_12472.x * 255.0) < 254.5;
                    }
                    else
                    {
                        _12483 = _12476;
                    }
                    float _38230;
                    if (_12483)
                    {
                        _38230 = _12472.x * 255.0;
                    }
                    else
                    {
                        _38230 = _12475;
                    }
                    float4 _38231;
                    if (_12483)
                    {
                        _38231 = float4(0.0, 0.0, 0.0, _12472.w);
                    }
                    else
                    {
                        _38231 = _12472;
                    }
                    float4 _12523 = _1250.read(uint2(clamp(_11764 + int2(1, 0), int2(0), int2(_1250.get_width(), _1250.get_height()) - int2(1))), 0);
                    float _12526 = _12523.z * 255.0;
                    bool _12527 = _12526 > 254.5;
                    bool _12534;
                    if (_12527)
                    {
                        _12534 = (_12523.x * 255.0) < 254.5;
                    }
                    else
                    {
                        _12534 = _12527;
                    }
                    float _38232;
                    if (_12534)
                    {
                        _38232 = _12523.x * 255.0;
                    }
                    else
                    {
                        _38232 = _12526;
                    }
                    float4 _38233;
                    if (_12534)
                    {
                        _38233 = float4(0.0, 0.0, 0.0, _12523.w);
                    }
                    else
                    {
                        _38233 = _12523;
                    }
                    float4 _12574 = _1250.read(uint2(clamp(_11764 + int2(0, 1), int2(0), int2(_1250.get_width(), _1250.get_height()) - int2(1))), 0);
                    float _12577 = _12574.z * 255.0;
                    bool _12578 = _12577 > 254.5;
                    bool _12585;
                    if (_12578)
                    {
                        _12585 = (_12574.x * 255.0) < 254.5;
                    }
                    else
                    {
                        _12585 = _12578;
                    }
                    float _38234;
                    if (_12585)
                    {
                        _38234 = _12574.x * 255.0;
                    }
                    else
                    {
                        _38234 = _12577;
                    }
                    float4 _38235;
                    if (_12585)
                    {
                        _38235 = float4(0.0, 0.0, 0.0, _12574.w);
                    }
                    else
                    {
                        _38235 = _12574;
                    }
                    float4 _12625 = _1250.read(uint2(clamp(_11764 + int2(1), int2(0), int2(_1250.get_width(), _1250.get_height()) - int2(1))), 0);
                    float _12628 = _12625.z * 255.0;
                    bool _12629 = _12628 > 254.5;
                    bool _12636;
                    if (_12629)
                    {
                        _12636 = (_12625.x * 255.0) < 254.5;
                    }
                    else
                    {
                        _12636 = _12629;
                    }
                    float _38236;
                    if (_12636)
                    {
                        _38236 = _12625.x * 255.0;
                    }
                    else
                    {
                        _38236 = _12628;
                    }
                    float4 _38237;
                    if (_12636)
                    {
                        _38237 = float4(0.0, 0.0, 0.0, _12625.w);
                    }
                    else
                    {
                        _38237 = _12625;
                    }
                    float _11789 = _11766.x;
                    float4 _11790 = float4(_11789);
                    float _11799 = _11766.y;
                    float4 _11801 = mix(mix(_38231, _38233, _11790), mix(_38235, _38237, _11790), float4(_11799));
                    float _11827 = mix(mix(float(_12483), float(_12534), _11789), mix(float(_12585), float(_12636), _11789), _11799);
                    float2 _11829 = _5119._m0.xy * 1.7000000476837158203125;
                    float2 _12674 = fract(_11829);
                    int2 _12677 = int2(floor(_11829));
                    float2 _12685 = (_12674 * _12674) * (float2(3.0) - (_12674 * 2.0));
                    uint2 _12730 = (uint2(_12677) * uint2(1664525u)) + uint2(1013904223u);
                    uint _12732 = _12730.y;
                    uint _12736 = _12730.x + (_12732 * 1664525u);
                    uint2 _39620 = uint2(_12736, _12732 + (_12736 * 1664525u));
                    uint2 _12749 = _39620 ^ (_39620 >> uint2(16u));
                    uint _12751 = _12749.y;
                    uint _12755 = _12749.x + (_12751 * 1664525u);
                    uint2 _39621 = uint2(_12755, _12751 + (_12755 * 1664525u));
                    uint2 _12768 = _39621 ^ (_39621 >> uint2(16u));
                    uint2 _12782 = (uint2(_12677 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _12784 = _12782.y;
                    uint _12788 = _12782.x + (_12784 * 1664525u);
                    uint2 _39622 = uint2(_12788, _12784 + (_12788 * 1664525u));
                    uint2 _12801 = _39622 ^ (_39622 >> uint2(16u));
                    uint _12803 = _12801.y;
                    uint _12807 = _12801.x + (_12803 * 1664525u);
                    uint2 _39623 = uint2(_12807, _12803 + (_12807 * 1664525u));
                    uint2 _12820 = _39623 ^ (_39623 >> uint2(16u));
                    uint2 _12834 = (uint2(_12677 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _12836 = _12834.y;
                    uint _12840 = _12834.x + (_12836 * 1664525u);
                    uint2 _39624 = uint2(_12840, _12836 + (_12840 * 1664525u));
                    uint2 _12853 = _39624 ^ (_39624 >> uint2(16u));
                    uint _12855 = _12853.y;
                    uint _12859 = _12853.x + (_12855 * 1664525u);
                    uint2 _39625 = uint2(_12859, _12855 + (_12859 * 1664525u));
                    uint2 _12872 = _39625 ^ (_39625 >> uint2(16u));
                    uint2 _12886 = (uint2(_12677 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _12888 = _12886.y;
                    uint _12892 = _12886.x + (_12888 * 1664525u);
                    uint2 _39626 = uint2(_12892, _12888 + (_12892 * 1664525u));
                    uint2 _12905 = _39626 ^ (_39626 >> uint2(16u));
                    uint _12907 = _12905.y;
                    uint _12911 = _12905.x + (_12907 * 1664525u);
                    uint2 _39627 = uint2(_12911, _12907 + (_12911 * 1664525u));
                    uint2 _12924 = _39627 ^ (_39627 >> uint2(16u));
                    float _12712 = _12685.x;
                    float2 _11836 = (_5119._m0.xy * 0.449999988079071044921875) + float2(17.0);
                    float2 _12944 = fract(_11836);
                    int2 _12947 = int2(floor(_11836));
                    float2 _12955 = (_12944 * _12944) * (float2(3.0) - (_12944 * 2.0));
                    uint2 _13000 = (uint2(_12947) * uint2(1664525u)) + uint2(1013904223u);
                    uint _13002 = _13000.y;
                    uint _13006 = _13000.x + (_13002 * 1664525u);
                    uint2 _39628 = uint2(_13006, _13002 + (_13006 * 1664525u));
                    uint2 _13019 = _39628 ^ (_39628 >> uint2(16u));
                    uint _13021 = _13019.y;
                    uint _13025 = _13019.x + (_13021 * 1664525u);
                    uint2 _39629 = uint2(_13025, _13021 + (_13025 * 1664525u));
                    uint2 _13038 = _39629 ^ (_39629 >> uint2(16u));
                    uint2 _13052 = (uint2(_12947 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _13054 = _13052.y;
                    uint _13058 = _13052.x + (_13054 * 1664525u);
                    uint2 _39630 = uint2(_13058, _13054 + (_13058 * 1664525u));
                    uint2 _13071 = _39630 ^ (_39630 >> uint2(16u));
                    uint _13073 = _13071.y;
                    uint _13077 = _13071.x + (_13073 * 1664525u);
                    uint2 _39631 = uint2(_13077, _13073 + (_13077 * 1664525u));
                    uint2 _13090 = _39631 ^ (_39631 >> uint2(16u));
                    uint2 _13104 = (uint2(_12947 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _13106 = _13104.y;
                    uint _13110 = _13104.x + (_13106 * 1664525u);
                    uint2 _39632 = uint2(_13110, _13106 + (_13110 * 1664525u));
                    uint2 _13123 = _39632 ^ (_39632 >> uint2(16u));
                    uint _13125 = _13123.y;
                    uint _13129 = _13123.x + (_13125 * 1664525u);
                    uint2 _39633 = uint2(_13129, _13125 + (_13129 * 1664525u));
                    uint2 _13142 = _39633 ^ (_39633 >> uint2(16u));
                    uint2 _13156 = (uint2(_12947 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _13158 = _13156.y;
                    uint _13162 = _13156.x + (_13158 * 1664525u);
                    uint2 _39634 = uint2(_13162, _13158 + (_13162 * 1664525u));
                    uint2 _13175 = _39634 ^ (_39634 >> uint2(16u));
                    uint _13177 = _13175.y;
                    uint _13181 = _13175.x + (_13177 * 1664525u);
                    uint2 _39635 = uint2(_13181, _13177 + (_13181 * 1664525u));
                    uint2 _13194 = _39635 ^ (_39635 >> uint2(16u));
                    float _12982 = _12955.x;
                    float _11840 = ((mix(mix(float((_12768.x ^ _12768.y) >> 8u) * 5.9604644775390625e-08, float((_12820.x ^ _12820.y) >> 8u) * 5.9604644775390625e-08, _12712), mix(float((_12872.x ^ _12872.y) >> 8u) * 5.9604644775390625e-08, float((_12924.x ^ _12924.y) >> 8u) * 5.9604644775390625e-08, _12712), _12685.y) - 0.5) * 0.5) + ((mix(mix(float((_13038.x ^ _13038.y) >> 8u) * 5.9604644775390625e-08, float((_13090.x ^ _13090.y) >> 8u) * 5.9604644775390625e-08, _12982), mix(float((_13142.x ^ _13142.y) >> 8u) * 5.9604644775390625e-08, float((_13194.x ^ _13194.y) >> 8u) * 5.9604644775390625e-08, _12982), _12955.y) - 0.5) * 0.89999997615814208984375);
                    float _11845 = ((_11801.z * 255.0) - 128.0) * 0.25;
                    float _11848 = _11845 + _11840;
                    float _11850 = fwidth(_11848);
                    float _11851 = fast::max(_11850, 0.0199999995529651641845703125);
                    float _11855 = _11801.x * 15.9375;
                    float _11860 = smoothstep(-_11851, _11851, _11848);
                    float2 _11864 = (_5119._m0.xy * 3.099999904632568359375) + float2(5.0);
                    float2 _13214 = fract(_11864);
                    int2 _13217 = int2(floor(_11864));
                    float2 _13225 = (_13214 * _13214) * (float2(3.0) - (_13214 * 2.0));
                    uint2 _13270 = (uint2(_13217) * uint2(1664525u)) + uint2(1013904223u);
                    uint _13272 = _13270.y;
                    uint _13276 = _13270.x + (_13272 * 1664525u);
                    uint2 _39636 = uint2(_13276, _13272 + (_13276 * 1664525u));
                    uint2 _13289 = _39636 ^ (_39636 >> uint2(16u));
                    uint _13291 = _13289.y;
                    uint _13295 = _13289.x + (_13291 * 1664525u);
                    uint2 _39637 = uint2(_13295, _13291 + (_13295 * 1664525u));
                    uint2 _13308 = _39637 ^ (_39637 >> uint2(16u));
                    uint2 _13322 = (uint2(_13217 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _13324 = _13322.y;
                    uint _13328 = _13322.x + (_13324 * 1664525u);
                    uint2 _39638 = uint2(_13328, _13324 + (_13328 * 1664525u));
                    uint2 _13341 = _39638 ^ (_39638 >> uint2(16u));
                    uint _13343 = _13341.y;
                    uint _13347 = _13341.x + (_13343 * 1664525u);
                    uint2 _39639 = uint2(_13347, _13343 + (_13347 * 1664525u));
                    uint2 _13360 = _39639 ^ (_39639 >> uint2(16u));
                    uint2 _13374 = (uint2(_13217 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _13376 = _13374.y;
                    uint _13380 = _13374.x + (_13376 * 1664525u);
                    uint2 _39640 = uint2(_13380, _13376 + (_13380 * 1664525u));
                    uint2 _13393 = _39640 ^ (_39640 >> uint2(16u));
                    uint _13395 = _13393.y;
                    uint _13399 = _13393.x + (_13395 * 1664525u);
                    uint2 _39641 = uint2(_13399, _13395 + (_13399 * 1664525u));
                    uint2 _13412 = _39641 ^ (_39641 >> uint2(16u));
                    uint2 _13426 = (uint2(_13217 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _13428 = _13426.y;
                    uint _13432 = _13426.x + (_13428 * 1664525u);
                    uint2 _39642 = uint2(_13432, _13428 + (_13432 * 1664525u));
                    uint2 _13445 = _39642 ^ (_39642 >> uint2(16u));
                    uint _13447 = _13445.y;
                    uint _13451 = _13445.x + (_13447 * 1664525u);
                    uint2 _39643 = uint2(_13451, _13447 + (_13451 * 1664525u));
                    uint2 _13464 = _39643 ^ (_39643 >> uint2(16u));
                    float _13252 = _13225.x;
                    float _13261 = mix(mix(float((_13308.x ^ _13308.y) >> 8u) * 5.9604644775390625e-08, float((_13360.x ^ _13360.y) >> 8u) * 5.9604644775390625e-08, _13252), mix(float((_13412.x ^ _13412.y) >> 8u) * 5.9604644775390625e-08, float((_13464.x ^ _13464.y) >> 8u) * 5.9604644775390625e-08, _13252), _13225.y);
                    float2 _11880 = (_5119._m0.xy * 0.89999997615814208984375) + float2(9.0);
                    float2 _13484 = fract(_11880);
                    int2 _13487 = int2(floor(_11880));
                    float2 _13495 = (_13484 * _13484) * (float2(3.0) - (_13484 * 2.0));
                    uint2 _13540 = (uint2(_13487) * uint2(1664525u)) + uint2(1013904223u);
                    uint _13542 = _13540.y;
                    uint _13546 = _13540.x + (_13542 * 1664525u);
                    uint2 _39644 = uint2(_13546, _13542 + (_13546 * 1664525u));
                    uint2 _13559 = _39644 ^ (_39644 >> uint2(16u));
                    uint _13561 = _13559.y;
                    uint _13565 = _13559.x + (_13561 * 1664525u);
                    uint2 _39645 = uint2(_13565, _13561 + (_13565 * 1664525u));
                    uint2 _13578 = _39645 ^ (_39645 >> uint2(16u));
                    uint2 _13592 = (uint2(_13487 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _13594 = _13592.y;
                    uint _13598 = _13592.x + (_13594 * 1664525u);
                    uint2 _39646 = uint2(_13598, _13594 + (_13598 * 1664525u));
                    uint2 _13611 = _39646 ^ (_39646 >> uint2(16u));
                    uint _13613 = _13611.y;
                    uint _13617 = _13611.x + (_13613 * 1664525u);
                    uint2 _39647 = uint2(_13617, _13613 + (_13617 * 1664525u));
                    uint2 _13630 = _39647 ^ (_39647 >> uint2(16u));
                    uint2 _13644 = (uint2(_13487 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _13646 = _13644.y;
                    uint _13650 = _13644.x + (_13646 * 1664525u);
                    uint2 _39648 = uint2(_13650, _13646 + (_13650 * 1664525u));
                    uint2 _13663 = _39648 ^ (_39648 >> uint2(16u));
                    uint _13665 = _13663.y;
                    uint _13669 = _13663.x + (_13665 * 1664525u);
                    uint2 _39649 = uint2(_13669, _13665 + (_13669 * 1664525u));
                    uint2 _13682 = _39649 ^ (_39649 >> uint2(16u));
                    uint2 _13696 = (uint2(_13487 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _13698 = _13696.y;
                    uint _13702 = _13696.x + (_13698 * 1664525u);
                    uint2 _39650 = uint2(_13702, _13698 + (_13702 * 1664525u));
                    uint2 _13715 = _39650 ^ (_39650 >> uint2(16u));
                    uint _13717 = _13715.y;
                    uint _13721 = _13715.x + (_13717 * 1664525u);
                    uint2 _39651 = uint2(_13721, _13717 + (_13721 * 1664525u));
                    uint2 _13734 = _39651 ^ (_39651 >> uint2(16u));
                    float _13522 = _13495.x;
                    float _11884 = (smoothstep((-2.400000095367431640625) + (1.60000002384185791015625 * _13261), (-0.20000000298023223876953125) + (0.60000002384185791015625 * _13261), _11848) * (1.0 - _11860)) * (0.300000011920928955078125 + (0.699999988079071044921875 * mix(mix(float((_13578.x ^ _13578.y) >> 8u) * 5.9604644775390625e-08, float((_13630.x ^ _13630.y) >> 8u) * 5.9604644775390625e-08, _13522), mix(float((_13682.x ^ _13682.y) >> 8u) * 5.9604644775390625e-08, float((_13734.x ^ _13734.y) >> 8u) * 5.9604644775390625e-08, _13522), _13495.y)));
                    float2 _11886 = _5119._m0.xy * 0.23299999535083770751953125;
                    float2 _13750 = dfdx(_11886);
                    float2 _13752 = dfdy(_11886);
                    float2 _13756 = float2(int2(_1246.get_width(), _1246.get_height()));
                    float _13760 = _13756.x;
                    float _13763 = floor((_13756.y / _13760) + 0.5);
                    float _13779 = (0.5 * exp2(log2(fast::max(fast::max(length(_13750), length(_13752)) * _13760, 1.0)))) / _13760;
                    float2 _13787 = fast::clamp(fract(_11886), float2(_13779), float2(1.0 - _13779));
                    float2 _13801 = float2(1.0, 1.0 / _13763);
                    float3 _13809 = _1246.sample(_1246Smplr, float2(_13787.x, _13787.y / _13763), gradient2d(_13750 * _13801, _13752 * _13801)).xyz;
                    float2 _11893 = float2(_5119._m0.y, -_5119._m0.x);
                    float2 _11896 = (_11893 * 0.06170000135898590087890625) + float2(0.310000002384185791015625);
                    float2 _13820 = dfdx(_11896);
                    float2 _13822 = dfdy(_11896);
                    float2 _13826 = float2(int2(_1246.get_width(), _1246.get_height()));
                    float _13830 = _13826.x;
                    float _13833 = floor((_13826.y / _13830) + 0.5);
                    float _13849 = (0.5 * exp2(log2(fast::max(fast::max(length(_13820), length(_13822)) * _13830, 1.0)))) / _13830;
                    float2 _13857 = fast::clamp(fract(_11896), float2(_13849), float2(1.0 - _13849));
                    float2 _13871 = float2(1.0, 1.0 / _13833);
                    float2 _11910 = float2(1.0) / float2(int2(_1250.get_width(), _1250.get_height()));
                    float2 _11915 = float2(_11910.x, 0.0);
                    float2 _11932 = float2(0.0, _11910.y);
                    float _11950 = floor((_11801.y * 255.0) + 0.5) * 0.012271846644580364227294921875;
                    float2 _11971 = (_5119._m0.xy * 0.10999999940395355224609375) + float2(3.0);
                    float2 _13894 = fract(_11971);
                    int2 _13897 = int2(floor(_11971));
                    float2 _13905 = (_13894 * _13894) * (float2(3.0) - (_13894 * 2.0));
                    uint2 _13950 = (uint2(_13897) * uint2(1664525u)) + uint2(1013904223u);
                    uint _13952 = _13950.y;
                    uint _13956 = _13950.x + (_13952 * 1664525u);
                    uint2 _39652 = uint2(_13956, _13952 + (_13956 * 1664525u));
                    uint2 _13969 = _39652 ^ (_39652 >> uint2(16u));
                    uint _13971 = _13969.y;
                    uint _13975 = _13969.x + (_13971 * 1664525u);
                    uint2 _39653 = uint2(_13975, _13971 + (_13975 * 1664525u));
                    uint2 _13988 = _39653 ^ (_39653 >> uint2(16u));
                    uint2 _14002 = (uint2(_13897 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _14004 = _14002.y;
                    uint _14008 = _14002.x + (_14004 * 1664525u);
                    uint2 _39654 = uint2(_14008, _14004 + (_14008 * 1664525u));
                    uint2 _14021 = _39654 ^ (_39654 >> uint2(16u));
                    uint _14023 = _14021.y;
                    uint _14027 = _14021.x + (_14023 * 1664525u);
                    uint2 _39655 = uint2(_14027, _14023 + (_14027 * 1664525u));
                    uint2 _14040 = _39655 ^ (_39655 >> uint2(16u));
                    uint2 _14054 = (uint2(_13897 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _14056 = _14054.y;
                    uint _14060 = _14054.x + (_14056 * 1664525u);
                    uint2 _39656 = uint2(_14060, _14056 + (_14060 * 1664525u));
                    uint2 _14073 = _39656 ^ (_39656 >> uint2(16u));
                    uint _14075 = _14073.y;
                    uint _14079 = _14073.x + (_14075 * 1664525u);
                    uint2 _39657 = uint2(_14079, _14075 + (_14079 * 1664525u));
                    uint2 _14092 = _39657 ^ (_39657 >> uint2(16u));
                    uint2 _14106 = (uint2(_13897 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _14108 = _14106.y;
                    uint _14112 = _14106.x + (_14108 * 1664525u);
                    uint2 _39658 = uint2(_14112, _14108 + (_14112 * 1664525u));
                    uint2 _14125 = _39658 ^ (_39658 >> uint2(16u));
                    uint _14127 = _14125.y;
                    uint _14131 = _14125.x + (_14127 * 1664525u);
                    uint2 _39659 = uint2(_14131, _14127 + (_14131 * 1664525u));
                    uint2 _14144 = _39659 ^ (_39659 >> uint2(16u));
                    float _13932 = _13905.x;
                    float _11975 = ((_11855 - _11845) * ((dot(float2(_1250.sample(_1250Smplr, (_11753 + _11915)).z - _1250.sample(_1250Smplr, (_11753 - _11915)).z, _1250.sample(_1250Smplr, (_11753 - _11932)).z - _1250.sample(_1250Smplr, (_11753 + _11932)).z), float2(-sin(_11950), cos(_11950))) > 0.0) ? (-1.0) : 1.0)) - (0.4000000059604644775390625 * (mix(mix(float((_13988.x ^ _13988.y) >> 8u) * 5.9604644775390625e-08, float((_14040.x ^ _14040.y) >> 8u) * 5.9604644775390625e-08, _13932), mix(float((_14092.x ^ _14092.y) >> 8u) * 5.9604644775390625e-08, float((_14144.x ^ _14144.y) >> 8u) * 5.9604644775390625e-08, _13932), _13905.y) - 0.5));
                    float _11978 = 1.0 - smoothstep(3.599999904632568359375, 5.0, _11855);
                    float2 _11992 = (_5119._m0.xy * 0.070000000298023223876953125) + float2(41.0);
                    float2 _14164 = fract(_11992);
                    int2 _14167 = int2(floor(_11992));
                    float2 _14175 = (_14164 * _14164) * (float2(3.0) - (_14164 * 2.0));
                    uint2 _14220 = (uint2(_14167) * uint2(1664525u)) + uint2(1013904223u);
                    uint _14222 = _14220.y;
                    uint _14226 = _14220.x + (_14222 * 1664525u);
                    uint2 _39660 = uint2(_14226, _14222 + (_14226 * 1664525u));
                    uint2 _14239 = _39660 ^ (_39660 >> uint2(16u));
                    uint _14241 = _14239.y;
                    uint _14245 = _14239.x + (_14241 * 1664525u);
                    uint2 _39661 = uint2(_14245, _14241 + (_14245 * 1664525u));
                    uint2 _14258 = _39661 ^ (_39661 >> uint2(16u));
                    uint2 _14272 = (uint2(_14167 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _14274 = _14272.y;
                    uint _14278 = _14272.x + (_14274 * 1664525u);
                    uint2 _39662 = uint2(_14278, _14274 + (_14278 * 1664525u));
                    uint2 _14291 = _39662 ^ (_39662 >> uint2(16u));
                    uint _14293 = _14291.y;
                    uint _14297 = _14291.x + (_14293 * 1664525u);
                    uint2 _39663 = uint2(_14297, _14293 + (_14297 * 1664525u));
                    uint2 _14310 = _39663 ^ (_39663 >> uint2(16u));
                    uint2 _14324 = (uint2(_14167 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _14326 = _14324.y;
                    uint _14330 = _14324.x + (_14326 * 1664525u);
                    uint2 _39664 = uint2(_14330, _14326 + (_14330 * 1664525u));
                    uint2 _14343 = _39664 ^ (_39664 >> uint2(16u));
                    uint _14345 = _14343.y;
                    uint _14349 = _14343.x + (_14345 * 1664525u);
                    uint2 _39665 = uint2(_14349, _14345 + (_14349 * 1664525u));
                    uint2 _14362 = _39665 ^ (_39665 >> uint2(16u));
                    uint2 _14376 = (uint2(_14167 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _14378 = _14376.y;
                    uint _14382 = _14376.x + (_14378 * 1664525u);
                    uint2 _39666 = uint2(_14382, _14378 + (_14382 * 1664525u));
                    uint2 _14395 = _39666 ^ (_39666 >> uint2(16u));
                    uint _14397 = _14395.y;
                    uint _14401 = _14395.x + (_14397 * 1664525u);
                    uint2 _39667 = uint2(_14401, _14397 + (_14401 * 1664525u));
                    uint2 _14414 = _39667 ^ (_39667 >> uint2(16u));
                    float _14202 = _14175.x;
                    float2 _12007 = (_5119._m0.xy * 0.800000011920928955078125) + float2(71.0);
                    float2 _14434 = fract(_12007);
                    int2 _14437 = int2(floor(_12007));
                    float2 _14445 = (_14434 * _14434) * (float2(3.0) - (_14434 * 2.0));
                    uint2 _14490 = (uint2(_14437) * uint2(1664525u)) + uint2(1013904223u);
                    uint _14492 = _14490.y;
                    uint _14496 = _14490.x + (_14492 * 1664525u);
                    uint2 _39668 = uint2(_14496, _14492 + (_14496 * 1664525u));
                    uint2 _14509 = _39668 ^ (_39668 >> uint2(16u));
                    uint _14511 = _14509.y;
                    uint _14515 = _14509.x + (_14511 * 1664525u);
                    uint2 _39669 = uint2(_14515, _14511 + (_14515 * 1664525u));
                    uint2 _14528 = _39669 ^ (_39669 >> uint2(16u));
                    uint2 _14542 = (uint2(_14437 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _14544 = _14542.y;
                    uint _14548 = _14542.x + (_14544 * 1664525u);
                    uint2 _39670 = uint2(_14548, _14544 + (_14548 * 1664525u));
                    uint2 _14561 = _39670 ^ (_39670 >> uint2(16u));
                    uint _14563 = _14561.y;
                    uint _14567 = _14561.x + (_14563 * 1664525u);
                    uint2 _39671 = uint2(_14567, _14563 + (_14567 * 1664525u));
                    uint2 _14580 = _39671 ^ (_39671 >> uint2(16u));
                    uint2 _14594 = (uint2(_14437 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _14596 = _14594.y;
                    uint _14600 = _14594.x + (_14596 * 1664525u);
                    uint2 _39672 = uint2(_14600, _14596 + (_14600 * 1664525u));
                    uint2 _14613 = _39672 ^ (_39672 >> uint2(16u));
                    uint _14615 = _14613.y;
                    uint _14619 = _14613.x + (_14615 * 1664525u);
                    uint2 _39673 = uint2(_14619, _14615 + (_14619 * 1664525u));
                    uint2 _14632 = _39673 ^ (_39673 >> uint2(16u));
                    uint2 _14646 = (uint2(_14437 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _14648 = _14646.y;
                    uint _14652 = _14646.x + (_14648 * 1664525u);
                    uint2 _39674 = uint2(_14652, _14648 + (_14652 * 1664525u));
                    uint2 _14665 = _39674 ^ (_39674 >> uint2(16u));
                    uint _14667 = _14665.y;
                    uint _14671 = _14665.x + (_14667 * 1664525u);
                    uint2 _39675 = uint2(_14671, _14667 + (_14671 * 1664525u));
                    uint2 _14684 = _39675 ^ (_39675 >> uint2(16u));
                    float _14472 = _14445.x;
                    float2 _12013 = (_5119._m0.xy * 0.12999999523162841796875) + float2(5.0);
                    float2 _14704 = fract(_12013);
                    int2 _14707 = int2(floor(_12013));
                    float2 _14715 = (_14704 * _14704) * (float2(3.0) - (_14704 * 2.0));
                    uint2 _14760 = (uint2(_14707) * uint2(1664525u)) + uint2(1013904223u);
                    uint _14762 = _14760.y;
                    uint _14766 = _14760.x + (_14762 * 1664525u);
                    uint2 _39676 = uint2(_14766, _14762 + (_14766 * 1664525u));
                    uint2 _14779 = _39676 ^ (_39676 >> uint2(16u));
                    uint _14781 = _14779.y;
                    uint _14785 = _14779.x + (_14781 * 1664525u);
                    uint2 _39677 = uint2(_14785, _14781 + (_14785 * 1664525u));
                    uint2 _14798 = _39677 ^ (_39677 >> uint2(16u));
                    uint2 _14812 = (uint2(_14707 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _14814 = _14812.y;
                    uint _14818 = _14812.x + (_14814 * 1664525u);
                    uint2 _39678 = uint2(_14818, _14814 + (_14818 * 1664525u));
                    uint2 _14831 = _39678 ^ (_39678 >> uint2(16u));
                    uint _14833 = _14831.y;
                    uint _14837 = _14831.x + (_14833 * 1664525u);
                    uint2 _39679 = uint2(_14837, _14833 + (_14837 * 1664525u));
                    uint2 _14850 = _39679 ^ (_39679 >> uint2(16u));
                    uint2 _14864 = (uint2(_14707 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _14866 = _14864.y;
                    uint _14870 = _14864.x + (_14866 * 1664525u);
                    uint2 _39680 = uint2(_14870, _14866 + (_14870 * 1664525u));
                    uint2 _14883 = _39680 ^ (_39680 >> uint2(16u));
                    uint _14885 = _14883.y;
                    uint _14889 = _14883.x + (_14885 * 1664525u);
                    uint2 _39681 = uint2(_14889, _14885 + (_14889 * 1664525u));
                    uint2 _14902 = _39681 ^ (_39681 >> uint2(16u));
                    uint2 _14916 = (uint2(_14707 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _14918 = _14916.y;
                    uint _14922 = _14916.x + (_14918 * 1664525u);
                    uint2 _39682 = uint2(_14922, _14918 + (_14922 * 1664525u));
                    uint2 _14935 = _39682 ^ (_39682 >> uint2(16u));
                    uint _14937 = _14935.y;
                    uint _14941 = _14935.x + (_14937 * 1664525u);
                    uint2 _39683 = uint2(_14941, _14937 + (_14941 * 1664525u));
                    uint2 _14954 = _39683 ^ (_39683 >> uint2(16u));
                    float _14742 = _14715.x;
                    float _12030 = ((((1.0 - smoothstep(0.25, 0.64999997615814208984375, abs(_11975))) * (1.0 - smoothstep(3.400000095367431640625, 3.7999999523162841796875, _11855))) * _11978) * _11860) * (smoothstep(0.449999988079071044921875, 0.699999988079071044921875, mix(mix(float((_14528.x ^ _14528.y) >> 8u) * 5.9604644775390625e-08, float((_14580.x ^ _14580.y) >> 8u) * 5.9604644775390625e-08, _14472), mix(float((_14632.x ^ _14632.y) >> 8u) * 5.9604644775390625e-08, float((_14684.x ^ _14684.y) >> 8u) * 5.9604644775390625e-08, _14472), _14445.y)) * smoothstep(0.300000011920928955078125, 0.60000002384185791015625, mix(mix(float((_14798.x ^ _14798.y) >> 8u) * 5.9604644775390625e-08, float((_14850.x ^ _14850.y) >> 8u) * 5.9604644775390625e-08, _14742), mix(float((_14902.x ^ _14902.y) >> 8u) * 5.9604644775390625e-08, float((_14954.x ^ _14954.y) >> 8u) * 5.9604644775390625e-08, _14742), _14715.y)));
                    float3 _12035 = (_13809 * (0.64999997615814208984375 + (0.699999988079071044921875 * dot(_1246.sample(_1246Smplr, float2(_13857.x, _13857.y / _13833), gradient2d(_13820 * _13871, _13822 * _13871)).xyz, float3(0.333000004291534423828125))))) * (1.0 - (0.12999999523162841796875 * (((fast::max(1.0 - smoothstep(0.0, 0.300000011920928955078125, abs(_11975 + 0.75)), 1.0 - smoothstep(0.0, 0.300000011920928955078125, abs(_11975 - 0.75))) * smoothstep(0.25, 0.64999997615814208984375, mix(mix(float((_14258.x ^ _14258.y) >> 8u) * 5.9604644775390625e-08, float((_14310.x ^ _14310.y) >> 8u) * 5.9604644775390625e-08, _14202), mix(float((_14362.x ^ _14362.y) >> 8u) * 5.9604644775390625e-08, float((_14414.x ^ _14414.y) >> 8u) * 5.9604644775390625e-08, _14202), _14175.y))) * _11978) * _11860)));
                    float3 _12042 = mix(_12035, _12035 * float3(0.7200000286102294921875, 0.800000011920928955078125, 0.5), float3(0.60000002384185791015625 * _12030));
                    float3 _12049 = mix(_12042, _12042 * float3(0.7200000286102294921875, 0.800000011920928955078125, 0.5), float3(_11884 * 0.89999997615814208984375));
                    float _12056 = _11749.x;
                    float _12057 = step(0.0, _12056);
                    float _12060 = step(_12056, 1.0);
                    float _12063 = _11749.y;
                    float _12064 = step(0.0, _12063);
                    float _12068 = step(_12063, 1.0);
                    float _12071 = fast::max(_11860 * 0.949999988079071044921875, _11884 * 0.550000011920928955078125) * (((_12057 * _12060) * _12064) * _12068);
                    float3 _38238;
                    float _38239;
                    if ((floor((float(int2(_1246.get_width(), _1246.get_height()).y) / float(int2(_1246.get_width(), _1246.get_height()).x)) + 0.5) > 2.5) && (_11827 > 0.00999999977648258209228515625))
                    {
                        float _12096 = ((mix(mix(_38230, _38232, _11789), mix(_38234, _38236, _11789), _11799) - 128.0) * 0.25) + (0.300000011920928955078125 * _11840);
                        float _12099 = fast::max(fwidth(_12096), 0.0199999995529651641845703125);
                        float _12124 = ((((smoothstep(-_12099, _12099, _12096) * smoothstep(0.0199999995529651641845703125, 0.25, _11827)) * _12057) * _12060) * _12064) * _12068;
                        float2 _12128 = (_5119._m0.xy * 0.85000002384185791015625) + float2(0.12999999523162841796875);
                        float2 _14970 = dfdx(_12128);
                        float2 _14972 = dfdy(_12128);
                        float2 _14976 = float2(int2(_1246.get_width(), _1246.get_height()));
                        float _14980 = _14976.x;
                        float _14983 = floor((_14976.y / _14980) + 0.5);
                        float _14999 = (0.5 * exp2(log2(fast::max(fast::max(length(_14970), length(_14972)) * _14980, 1.0)))) / _14980;
                        float2 _15007 = fast::clamp(fract(_12128), float2(_14999), float2(1.0 - _14999));
                        float2 _15021 = float2(1.0, 1.0 / _14983);
                        float2 _12138 = (_11893 * 0.23090000450611114501953125) + float2(0.4099999964237213134765625);
                        float2 _15040 = dfdx(_12138);
                        float2 _15042 = dfdy(_12138);
                        float2 _15046 = float2(int2(_1246.get_width(), _1246.get_height()));
                        float _15050 = _15046.x;
                        float _15053 = floor((_15046.y / _15050) + 0.5);
                        float _15069 = (0.5 * exp2(log2(fast::max(fast::max(length(_15040), length(_15042)) * _15050, 1.0)))) / _15050;
                        float2 _15077 = fast::clamp(fract(_12138), float2(_15069), float2(1.0 - _15069));
                        float2 _15091 = float2(1.0, 1.0 / _15053);
                        _38239 = fast::max(_12071 * (1.0 - _12124), _12124 * 0.9700000286102294921875);
                        _38238 = mix(_12049, (_1246.sample(_1246Smplr, float2(_15007.x, (_15007.y + 2.0) / _14983), gradient2d(_14970 * _15021, _14972 * _15021)).xyz * (0.699999988079071044921875 + (0.60000002384185791015625 * dot(_1246.sample(_1246Smplr, float2(_15077.x, (_15077.y + 2.0) / _15053), gradient2d(_15040 * _15091, _15042 * _15091)).xyz, float3(0.333000004291534423828125))))) / fast::max(_1084._m0.xyz, float3(0.0500000007450580596923828125)), float3(_12124));
                    }
                    else
                    {
                        _38239 = _12071;
                        _38238 = _12049;
                    }
                    float _12167 = _11801.w * 63.75;
                    float2 _12171 = (_5119._m0.xy * 0.699999988079071044921875) + float2(83.0);
                    float2 _15114 = fract(_12171);
                    int2 _15117 = int2(floor(_12171));
                    float2 _15125 = (_15114 * _15114) * (float2(3.0) - (_15114 * 2.0));
                    uint2 _15170 = (uint2(_15117) * uint2(1664525u)) + uint2(1013904223u);
                    uint _15172 = _15170.y;
                    uint _15176 = _15170.x + (_15172 * 1664525u);
                    uint2 _39684 = uint2(_15176, _15172 + (_15176 * 1664525u));
                    uint2 _15189 = _39684 ^ (_39684 >> uint2(16u));
                    uint _15191 = _15189.y;
                    uint _15195 = _15189.x + (_15191 * 1664525u);
                    uint2 _39685 = uint2(_15195, _15191 + (_15195 * 1664525u));
                    uint2 _15208 = _39685 ^ (_39685 >> uint2(16u));
                    uint2 _15222 = (uint2(_15117 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _15224 = _15222.y;
                    uint _15228 = _15222.x + (_15224 * 1664525u);
                    uint2 _39686 = uint2(_15228, _15224 + (_15228 * 1664525u));
                    uint2 _15241 = _39686 ^ (_39686 >> uint2(16u));
                    uint _15243 = _15241.y;
                    uint _15247 = _15241.x + (_15243 * 1664525u);
                    uint2 _39687 = uint2(_15247, _15243 + (_15247 * 1664525u));
                    uint2 _15260 = _39687 ^ (_39687 >> uint2(16u));
                    uint2 _15274 = (uint2(_15117 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _15276 = _15274.y;
                    uint _15280 = _15274.x + (_15276 * 1664525u);
                    uint2 _39688 = uint2(_15280, _15276 + (_15280 * 1664525u));
                    uint2 _15293 = _39688 ^ (_39688 >> uint2(16u));
                    uint _15295 = _15293.y;
                    uint _15299 = _15293.x + (_15295 * 1664525u);
                    uint2 _39689 = uint2(_15299, _15295 + (_15299 * 1664525u));
                    uint2 _15312 = _39689 ^ (_39689 >> uint2(16u));
                    uint2 _15326 = (uint2(_15117 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _15328 = _15326.y;
                    uint _15332 = _15326.x + (_15328 * 1664525u);
                    uint2 _39690 = uint2(_15332, _15328 + (_15332 * 1664525u));
                    uint2 _15345 = _39690 ^ (_39690 >> uint2(16u));
                    uint _15347 = _15345.y;
                    uint _15351 = _15345.x + (_15347 * 1664525u);
                    uint2 _39691 = uint2(_15351, _15347 + (_15351 * 1664525u));
                    uint2 _15364 = _39691 ^ (_39691 >> uint2(16u));
                    float _15152 = _15125.x;
                    float _12174 = (mix(mix(float((_15208.x ^ _15208.y) >> 8u) * 5.9604644775390625e-08, float((_15260.x ^ _15260.y) >> 8u) * 5.9604644775390625e-08, _15152), mix(float((_15312.x ^ _15312.y) >> 8u) * 5.9604644775390625e-08, float((_15364.x ^ _15364.y) >> 8u) * 5.9604644775390625e-08, _15152), _15125.y) - 0.5) * 1.60000002384185791015625;
                    float _12185 = (1.0 - smoothstep(1.0 + _12174, 3.0 + _12174, _12167)) * (1.0 - step(60.0, _12167));
                    float3 _12197 = fast::normalize(_5119._m1);
                    float2 _12201 = (_5119._m0.xy * 0.60000002384185791015625) + float2(23.0);
                    float2 _15384 = fract(_12201);
                    int2 _15387 = int2(floor(_12201));
                    float2 _15395 = (_15384 * _15384) * (float2(3.0) - (_15384 * 2.0));
                    uint2 _15440 = (uint2(_15387) * uint2(1664525u)) + uint2(1013904223u);
                    uint _15442 = _15440.y;
                    uint _15446 = _15440.x + (_15442 * 1664525u);
                    uint2 _39692 = uint2(_15446, _15442 + (_15446 * 1664525u));
                    uint2 _15459 = _39692 ^ (_39692 >> uint2(16u));
                    uint _15461 = _15459.y;
                    uint _15465 = _15459.x + (_15461 * 1664525u);
                    uint2 _39693 = uint2(_15465, _15461 + (_15465 * 1664525u));
                    uint2 _15478 = _39693 ^ (_39693 >> uint2(16u));
                    uint2 _15492 = (uint2(_15387 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _15494 = _15492.y;
                    uint _15498 = _15492.x + (_15494 * 1664525u);
                    uint2 _39694 = uint2(_15498, _15494 + (_15498 * 1664525u));
                    uint2 _15511 = _39694 ^ (_39694 >> uint2(16u));
                    uint _15513 = _15511.y;
                    uint _15517 = _15511.x + (_15513 * 1664525u);
                    uint2 _39695 = uint2(_15517, _15513 + (_15517 * 1664525u));
                    uint2 _15530 = _39695 ^ (_39695 >> uint2(16u));
                    uint2 _15544 = (uint2(_15387 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _15546 = _15544.y;
                    uint _15550 = _15544.x + (_15546 * 1664525u);
                    uint2 _39696 = uint2(_15550, _15546 + (_15550 * 1664525u));
                    uint2 _15563 = _39696 ^ (_39696 >> uint2(16u));
                    uint _15565 = _15563.y;
                    uint _15569 = _15563.x + (_15565 * 1664525u);
                    uint2 _39697 = uint2(_15569, _15565 + (_15569 * 1664525u));
                    uint2 _15582 = _39697 ^ (_39697 >> uint2(16u));
                    uint2 _15596 = (uint2(_15387 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _15598 = _15596.y;
                    uint _15602 = _15596.x + (_15598 * 1664525u);
                    uint2 _39698 = uint2(_15602, _15598 + (_15602 * 1664525u));
                    uint2 _15615 = _39698 ^ (_39698 >> uint2(16u));
                    uint _15617 = _15615.y;
                    uint _15621 = _15615.x + (_15617 * 1664525u);
                    uint2 _39699 = uint2(_15621, _15617 + (_15621 * 1664525u));
                    uint2 _15634 = _39699 ^ (_39699 >> uint2(16u));
                    float _15422 = _15395.x;
                    float2 _12208 = (_5119._m0.xy * 2.7000000476837158203125) + float2(5.0);
                    float2 _15654 = fract(_12208);
                    int2 _15657 = int2(floor(_12208));
                    float2 _15665 = (_15654 * _15654) * (float2(3.0) - (_15654 * 2.0));
                    uint2 _15710 = (uint2(_15657) * uint2(1664525u)) + uint2(1013904223u);
                    uint _15712 = _15710.y;
                    uint _15716 = _15710.x + (_15712 * 1664525u);
                    uint2 _39700 = uint2(_15716, _15712 + (_15716 * 1664525u));
                    uint2 _15729 = _39700 ^ (_39700 >> uint2(16u));
                    uint _15731 = _15729.y;
                    uint _15735 = _15729.x + (_15731 * 1664525u);
                    uint2 _39701 = uint2(_15735, _15731 + (_15735 * 1664525u));
                    uint2 _15748 = _39701 ^ (_39701 >> uint2(16u));
                    uint2 _15762 = (uint2(_15657 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _15764 = _15762.y;
                    uint _15768 = _15762.x + (_15764 * 1664525u);
                    uint2 _39702 = uint2(_15768, _15764 + (_15768 * 1664525u));
                    uint2 _15781 = _39702 ^ (_39702 >> uint2(16u));
                    uint _15783 = _15781.y;
                    uint _15787 = _15781.x + (_15783 * 1664525u);
                    uint2 _39703 = uint2(_15787, _15783 + (_15787 * 1664525u));
                    uint2 _15800 = _39703 ^ (_39703 >> uint2(16u));
                    uint2 _15814 = (uint2(_15657 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _15816 = _15814.y;
                    uint _15820 = _15814.x + (_15816 * 1664525u);
                    uint2 _39704 = uint2(_15820, _15816 + (_15820 * 1664525u));
                    uint2 _15833 = _39704 ^ (_39704 >> uint2(16u));
                    uint _15835 = _15833.y;
                    uint _15839 = _15833.x + (_15835 * 1664525u);
                    uint2 _39705 = uint2(_15839, _15835 + (_15839 * 1664525u));
                    uint2 _15852 = _39705 ^ (_39705 >> uint2(16u));
                    uint2 _15866 = (uint2(_15657 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _15868 = _15866.y;
                    uint _15872 = _15866.x + (_15868 * 1664525u);
                    uint2 _39706 = uint2(_15872, _15868 + (_15872 * 1664525u));
                    uint2 _15885 = _39706 ^ (_39706 >> uint2(16u));
                    uint _15887 = _15885.y;
                    uint _15891 = _15885.x + (_15887 * 1664525u);
                    uint2 _39707 = uint2(_15891, _15887 + (_15891 * 1664525u));
                    uint2 _15904 = _39707 ^ (_39707 >> uint2(16u));
                    float _15692 = _15665.x;
                    float2 _12216 = (_5119._m0.xy * 9.0) + float2(71.0);
                    float2 _15924 = fract(_12216);
                    int2 _15927 = int2(floor(_12216));
                    float2 _15935 = (_15924 * _15924) * (float2(3.0) - (_15924 * 2.0));
                    uint2 _15980 = (uint2(_15927) * uint2(1664525u)) + uint2(1013904223u);
                    uint _15982 = _15980.y;
                    uint _15986 = _15980.x + (_15982 * 1664525u);
                    uint2 _39708 = uint2(_15986, _15982 + (_15986 * 1664525u));
                    uint2 _15999 = _39708 ^ (_39708 >> uint2(16u));
                    uint _16001 = _15999.y;
                    uint _16005 = _15999.x + (_16001 * 1664525u);
                    uint2 _39709 = uint2(_16005, _16001 + (_16005 * 1664525u));
                    uint2 _16018 = _39709 ^ (_39709 >> uint2(16u));
                    uint2 _16032 = (uint2(_15927 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _16034 = _16032.y;
                    uint _16038 = _16032.x + (_16034 * 1664525u);
                    uint2 _39710 = uint2(_16038, _16034 + (_16038 * 1664525u));
                    uint2 _16051 = _39710 ^ (_39710 >> uint2(16u));
                    uint _16053 = _16051.y;
                    uint _16057 = _16051.x + (_16053 * 1664525u);
                    uint2 _39711 = uint2(_16057, _16053 + (_16057 * 1664525u));
                    uint2 _16070 = _39711 ^ (_39711 >> uint2(16u));
                    uint2 _16084 = (uint2(_15927 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _16086 = _16084.y;
                    uint _16090 = _16084.x + (_16086 * 1664525u);
                    uint2 _39712 = uint2(_16090, _16086 + (_16090 * 1664525u));
                    uint2 _16103 = _39712 ^ (_39712 >> uint2(16u));
                    uint _16105 = _16103.y;
                    uint _16109 = _16103.x + (_16105 * 1664525u);
                    uint2 _39713 = uint2(_16109, _16105 + (_16109 * 1664525u));
                    uint2 _16122 = _39713 ^ (_39713 >> uint2(16u));
                    uint2 _16136 = (uint2(_15927 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _16138 = _16136.y;
                    uint _16142 = _16136.x + (_16138 * 1664525u);
                    uint2 _39714 = uint2(_16142, _16138 + (_16142 * 1664525u));
                    uint2 _16155 = _39714 ^ (_39714 >> uint2(16u));
                    uint _16157 = _16155.y;
                    uint _16161 = _16155.x + (_16157 * 1664525u);
                    uint2 _39715 = uint2(_16161, _16157 + (_16161 * 1664525u));
                    uint2 _16174 = _39715 ^ (_39715 >> uint2(16u));
                    float _15962 = _15935.x;
                    float _12220 = (((mix(mix(float((_15478.x ^ _15478.y) >> 8u) * 5.9604644775390625e-08, float((_15530.x ^ _15530.y) >> 8u) * 5.9604644775390625e-08, _15422), mix(float((_15582.x ^ _15582.y) >> 8u) * 5.9604644775390625e-08, float((_15634.x ^ _15634.y) >> 8u) * 5.9604644775390625e-08, _15422), _15395.y) - 0.5) * 0.0500000007450580596923828125) + ((mix(mix(float((_15748.x ^ _15748.y) >> 8u) * 5.9604644775390625e-08, float((_15800.x ^ _15800.y) >> 8u) * 5.9604644775390625e-08, _15692), mix(float((_15852.x ^ _15852.y) >> 8u) * 5.9604644775390625e-08, float((_15904.x ^ _15904.y) >> 8u) * 5.9604644775390625e-08, _15692), _15665.y) - 0.5) * 0.039999999105930328369140625)) + ((mix(mix(float((_16018.x ^ _16018.y) >> 8u) * 5.9604644775390625e-08, float((_16070.x ^ _16070.y) >> 8u) * 5.9604644775390625e-08, _15962), mix(float((_16122.x ^ _16122.y) >> 8u) * 5.9604644775390625e-08, float((_16174.x ^ _16174.y) >> 8u) * 5.9604644775390625e-08, _15962), _15935.y) - 0.5) * 0.02999999932944774627685546875);
                    float _12223 = _12197.z;
                    float _12226 = smoothstep(0.819999992847442626953125, 0.699999988079071044921875, _12223 + fast::clamp(_12220, -0.0350000001490116119384765625, 0.0350000001490116119384765625));
                    float2 _12230 = powr(abs(_12197.xy), float2(4.0));
                    float2 _12239 = _12230 / float2((_12230.x + _12230.y) + 9.9999997473787516355514526367188e-05);
                    float _12245 = _12239.x;
                    float _12246 = mix(_5119._m0.y, _5119._m0.x, _12245);
                    float2 _12257 = float2(_5119._m0.xz);
                    float2 _12258 = _12257 * 0.20000000298023223876953125;
                    float2 _16190 = dfdx(_12258);
                    float2 _16192 = dfdy(_12258);
                    float2 _16196 = float2(int2(_1246.get_width(), _1246.get_height()));
                    float _16200 = _16196.x;
                    float _16203 = floor((_16196.y / _16200) + 0.5);
                    float _16219 = (0.5 * exp2(log2(fast::max(fast::max(length(_16190), length(_16192)) * _16200, 1.0)))) / _16200;
                    float2 _16227 = fast::clamp(fract(_12258), float2(_16219), float2(1.0 - _16219));
                    float2 _16241 = float2(1.0, 1.0 / _16203);
                    float2 _12264 = float2(_5119._m0.yz);
                    float2 _12265 = _12264 * 0.20000000298023223876953125;
                    float2 _16260 = dfdx(_12265);
                    float2 _16262 = dfdy(_12265);
                    float2 _16266 = float2(int2(_1246.get_width(), _1246.get_height()));
                    float _16270 = _16266.x;
                    float _16273 = floor((_16266.y / _16270) + 0.5);
                    float _16289 = (0.5 * exp2(log2(fast::max(fast::max(length(_16260), length(_16262)) * _16270, 1.0)))) / _16270;
                    float2 _16297 = fast::clamp(fract(_12265), float2(_16289), float2(1.0 - _16289));
                    float2 _16311 = float2(1.0, 1.0 / _16273);
                    float3 _12269 = float3(_12245);
                    float2 _12272 = _5119._m0.xy * 0.20000000298023223876953125;
                    float2 _16330 = dfdx(_12272);
                    float2 _16332 = dfdy(_12272);
                    float2 _16336 = float2(int2(_1246.get_width(), _1246.get_height()));
                    float _16340 = _16336.x;
                    float _16343 = floor((_16336.y / _16340) + 0.5);
                    float _16359 = (0.5 * exp2(log2(fast::max(fast::max(length(_16330), length(_16332)) * _16340, 1.0)))) / _16340;
                    float2 _16367 = fast::clamp(fract(_12272), float2(_16359), float2(1.0 - _16359));
                    float2 _16381 = float2(1.0, 1.0 / _16343);
                    float3 _12275 = float3(smoothstep(0.5, 0.800000011920928955078125, _12223));
                    float2 _12284 = (_12257 * 0.0430000014603137969970703125) + float2(0.37000000476837158203125);
                    float2 _16400 = dfdx(_12284);
                    float2 _16402 = dfdy(_12284);
                    float2 _16406 = float2(int2(_1246.get_width(), _1246.get_height()));
                    float _16410 = _16406.x;
                    float _16413 = floor((_16406.y / _16410) + 0.5);
                    float _16429 = (0.5 * exp2(log2(fast::max(fast::max(length(_16400), length(_16402)) * _16410, 1.0)))) / _16410;
                    float2 _16437 = fast::clamp(fract(_12284), float2(_16429), float2(1.0 - _16429));
                    float2 _16451 = float2(1.0, 1.0 / _16413);
                    float2 _12293 = (_12264 * 0.0430000014603137969970703125) + float2(0.37000000476837158203125);
                    float2 _16470 = dfdx(_12293);
                    float2 _16472 = dfdy(_12293);
                    float2 _16476 = float2(int2(_1246.get_width(), _1246.get_height()));
                    float _16480 = _16476.x;
                    float _16483 = floor((_16476.y / _16480) + 0.5);
                    float _16499 = (0.5 * exp2(log2(fast::max(fast::max(length(_16470), length(_16472)) * _16480, 1.0)))) / _16480;
                    float2 _16507 = fast::clamp(fract(_12293), float2(_16499), float2(1.0 - _16499));
                    float2 _16521 = float2(1.0, 1.0 / _16483);
                    float2 _12302 = (_5119._m0.xy * 0.0430000014603137969970703125) + float2(0.37000000476837158203125);
                    float2 _16540 = dfdx(_12302);
                    float2 _16542 = dfdy(_12302);
                    float2 _16546 = float2(int2(_1246.get_width(), _1246.get_height()));
                    float _16550 = _16546.x;
                    float _16553 = floor((_16546.y / _16550) + 0.5);
                    float _16569 = (0.5 * exp2(log2(fast::max(fast::max(length(_16540), length(_16542)) * _16550, 1.0)))) / _16550;
                    float2 _16577 = fast::clamp(fract(_12302), float2(_16569), float2(1.0 - _16569));
                    float2 _16591 = float2(1.0, 1.0 / _16553);
                    float2 _12310 = (_5119._m0.xy * 0.3499999940395355224609375) + float2(61.0);
                    float2 _16614 = fract(_12310);
                    int2 _16617 = int2(floor(_12310));
                    float2 _16625 = (_16614 * _16614) * (float2(3.0) - (_16614 * 2.0));
                    uint2 _16670 = (uint2(_16617) * uint2(1664525u)) + uint2(1013904223u);
                    uint _16672 = _16670.y;
                    uint _16676 = _16670.x + (_16672 * 1664525u);
                    uint2 _39716 = uint2(_16676, _16672 + (_16676 * 1664525u));
                    uint2 _16689 = _39716 ^ (_39716 >> uint2(16u));
                    uint _16691 = _16689.y;
                    uint _16695 = _16689.x + (_16691 * 1664525u);
                    uint2 _39717 = uint2(_16695, _16691 + (_16695 * 1664525u));
                    uint2 _16708 = _39717 ^ (_39717 >> uint2(16u));
                    uint2 _16722 = (uint2(_16617 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _16724 = _16722.y;
                    uint _16728 = _16722.x + (_16724 * 1664525u);
                    uint2 _39718 = uint2(_16728, _16724 + (_16728 * 1664525u));
                    uint2 _16741 = _39718 ^ (_39718 >> uint2(16u));
                    uint _16743 = _16741.y;
                    uint _16747 = _16741.x + (_16743 * 1664525u);
                    uint2 _39719 = uint2(_16747, _16743 + (_16747 * 1664525u));
                    uint2 _16760 = _39719 ^ (_39719 >> uint2(16u));
                    uint2 _16774 = (uint2(_16617 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _16776 = _16774.y;
                    uint _16780 = _16774.x + (_16776 * 1664525u);
                    uint2 _39720 = uint2(_16780, _16776 + (_16780 * 1664525u));
                    uint2 _16793 = _39720 ^ (_39720 >> uint2(16u));
                    uint _16795 = _16793.y;
                    uint _16799 = _16793.x + (_16795 * 1664525u);
                    uint2 _39721 = uint2(_16799, _16795 + (_16799 * 1664525u));
                    uint2 _16812 = _39721 ^ (_39721 >> uint2(16u));
                    uint2 _16826 = (uint2(_16617 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _16828 = _16826.y;
                    uint _16832 = _16826.x + (_16828 * 1664525u);
                    uint2 _39722 = uint2(_16832, _16828 + (_16832 * 1664525u));
                    uint2 _16845 = _39722 ^ (_39722 >> uint2(16u));
                    uint _16847 = _16845.y;
                    uint _16851 = _16845.x + (_16847 * 1664525u);
                    uint2 _39723 = uint2(_16851, _16847 + (_16851 * 1664525u));
                    uint2 _16864 = _39723 ^ (_39723 >> uint2(16u));
                    float _16652 = _16625.x;
                    float2 _12323 = (float2(_5119._m0.x + _5119._m0.y, _5119._m0.z) * 0.89999997615814208984375) + float2(37.0);
                    float2 _16884 = fract(_12323);
                    int2 _16887 = int2(floor(_12323));
                    float2 _16895 = (_16884 * _16884) * (float2(3.0) - (_16884 * 2.0));
                    uint2 _16940 = (uint2(_16887) * uint2(1664525u)) + uint2(1013904223u);
                    uint _16942 = _16940.y;
                    uint _16946 = _16940.x + (_16942 * 1664525u);
                    uint2 _39724 = uint2(_16946, _16942 + (_16946 * 1664525u));
                    uint2 _16959 = _39724 ^ (_39724 >> uint2(16u));
                    uint _16961 = _16959.y;
                    uint _16965 = _16959.x + (_16961 * 1664525u);
                    uint2 _39725 = uint2(_16965, _16961 + (_16965 * 1664525u));
                    uint2 _16978 = _39725 ^ (_39725 >> uint2(16u));
                    uint2 _16992 = (uint2(_16887 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _16994 = _16992.y;
                    uint _16998 = _16992.x + (_16994 * 1664525u);
                    uint2 _39726 = uint2(_16998, _16994 + (_16998 * 1664525u));
                    uint2 _17011 = _39726 ^ (_39726 >> uint2(16u));
                    uint _17013 = _17011.y;
                    uint _17017 = _17011.x + (_17013 * 1664525u);
                    uint2 _39727 = uint2(_17017, _17013 + (_17017 * 1664525u));
                    uint2 _17030 = _39727 ^ (_39727 >> uint2(16u));
                    uint2 _17044 = (uint2(_16887 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _17046 = _17044.y;
                    uint _17050 = _17044.x + (_17046 * 1664525u);
                    uint2 _39728 = uint2(_17050, _17046 + (_17050 * 1664525u));
                    uint2 _17063 = _39728 ^ (_39728 >> uint2(16u));
                    uint _17065 = _17063.y;
                    uint _17069 = _17063.x + (_17065 * 1664525u);
                    uint2 _39729 = uint2(_17069, _17065 + (_17069 * 1664525u));
                    uint2 _17082 = _39729 ^ (_39729 >> uint2(16u));
                    uint2 _17096 = (uint2(_16887 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _17098 = _17096.y;
                    uint _17102 = _17096.x + (_17098 * 1664525u);
                    uint2 _39730 = uint2(_17102, _17098 + (_17102 * 1664525u));
                    uint2 _17115 = _39730 ^ (_39730 >> uint2(16u));
                    uint _17117 = _17115.y;
                    uint _17121 = _17115.x + (_17117 * 1664525u);
                    uint2 _39731 = uint2(_17121, _17117 + (_17121 * 1664525u));
                    uint2 _17134 = _39731 ^ (_39731 >> uint2(16u));
                    float _16922 = _16895.x;
                    float2 _12346 = float2(_12246 * 0.17000000178813934326171875, _5119._m0.z * 0.0500000007450580596923828125) + float2(13.0);
                    float2 _17154 = fract(_12346);
                    int2 _17157 = int2(floor(_12346));
                    float2 _17165 = (_17154 * _17154) * (float2(3.0) - (_17154 * 2.0));
                    uint2 _17210 = (uint2(_17157) * uint2(1664525u)) + uint2(1013904223u);
                    uint _17212 = _17210.y;
                    uint _17216 = _17210.x + (_17212 * 1664525u);
                    uint2 _39732 = uint2(_17216, _17212 + (_17216 * 1664525u));
                    uint2 _17229 = _39732 ^ (_39732 >> uint2(16u));
                    uint _17231 = _17229.y;
                    uint _17235 = _17229.x + (_17231 * 1664525u);
                    uint2 _39733 = uint2(_17235, _17231 + (_17235 * 1664525u));
                    uint2 _17248 = _39733 ^ (_39733 >> uint2(16u));
                    uint2 _17262 = (uint2(_17157 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _17264 = _17262.y;
                    uint _17268 = _17262.x + (_17264 * 1664525u);
                    uint2 _39734 = uint2(_17268, _17264 + (_17268 * 1664525u));
                    uint2 _17281 = _39734 ^ (_39734 >> uint2(16u));
                    uint _17283 = _17281.y;
                    uint _17287 = _17281.x + (_17283 * 1664525u);
                    uint2 _39735 = uint2(_17287, _17283 + (_17287 * 1664525u));
                    uint2 _17300 = _39735 ^ (_39735 >> uint2(16u));
                    uint2 _17314 = (uint2(_17157 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _17316 = _17314.y;
                    uint _17320 = _17314.x + (_17316 * 1664525u);
                    uint2 _39736 = uint2(_17320, _17316 + (_17320 * 1664525u));
                    uint2 _17333 = _39736 ^ (_39736 >> uint2(16u));
                    uint _17335 = _17333.y;
                    uint _17339 = _17333.x + (_17335 * 1664525u);
                    uint2 _39737 = uint2(_17339, _17335 + (_17339 * 1664525u));
                    uint2 _17352 = _39737 ^ (_39737 >> uint2(16u));
                    uint2 _17366 = (uint2(_17157 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _17368 = _17366.y;
                    uint _17372 = _17366.x + (_17368 * 1664525u);
                    uint2 _39738 = uint2(_17372, _17368 + (_17372 * 1664525u));
                    uint2 _17385 = _39738 ^ (_39738 >> uint2(16u));
                    uint _17387 = _17385.y;
                    uint _17391 = _17385.x + (_17387 * 1664525u);
                    uint2 _39739 = uint2(_17391, _17387 + (_17391 * 1664525u));
                    uint2 _17404 = _39739 ^ (_39739 >> uint2(16u));
                    float _17192 = _17165.x;
                    float2 _12357 = float2(_12246 * 0.300000011920928955078125, 3.0);
                    float2 _17424 = fract(_12357);
                    int2 _17427 = int2(floor(_12357));
                    float2 _17435 = (_17424 * _17424) * (float2(3.0) - (_17424 * 2.0));
                    uint2 _17480 = (uint2(_17427) * uint2(1664525u)) + uint2(1013904223u);
                    uint _17482 = _17480.y;
                    uint _17486 = _17480.x + (_17482 * 1664525u);
                    uint2 _39740 = uint2(_17486, _17482 + (_17486 * 1664525u));
                    uint2 _17499 = _39740 ^ (_39740 >> uint2(16u));
                    uint _17501 = _17499.y;
                    uint _17505 = _17499.x + (_17501 * 1664525u);
                    uint2 _39741 = uint2(_17505, _17501 + (_17505 * 1664525u));
                    uint2 _17518 = _39741 ^ (_39741 >> uint2(16u));
                    uint2 _17532 = (uint2(_17427 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _17534 = _17532.y;
                    uint _17538 = _17532.x + (_17534 * 1664525u);
                    uint2 _39742 = uint2(_17538, _17534 + (_17538 * 1664525u));
                    uint2 _17551 = _39742 ^ (_39742 >> uint2(16u));
                    uint _17553 = _17551.y;
                    uint _17557 = _17551.x + (_17553 * 1664525u);
                    uint2 _39743 = uint2(_17557, _17553 + (_17557 * 1664525u));
                    uint2 _17570 = _39743 ^ (_39743 >> uint2(16u));
                    uint2 _17584 = (uint2(_17427 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _17586 = _17584.y;
                    uint _17590 = _17584.x + (_17586 * 1664525u);
                    uint2 _39744 = uint2(_17590, _17586 + (_17590 * 1664525u));
                    uint2 _17603 = _39744 ^ (_39744 >> uint2(16u));
                    uint _17605 = _17603.y;
                    uint _17609 = _17603.x + (_17605 * 1664525u);
                    uint2 _39745 = uint2(_17609, _17605 + (_17609 * 1664525u));
                    uint2 _17622 = _39745 ^ (_39745 >> uint2(16u));
                    uint2 _17636 = (uint2(_17427 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _17638 = _17636.y;
                    uint _17642 = _17636.x + (_17638 * 1664525u);
                    uint2 _39746 = uint2(_17642, _17638 + (_17642 * 1664525u));
                    uint2 _17655 = _39746 ^ (_39746 >> uint2(16u));
                    uint _17657 = _17655.y;
                    uint _17661 = _17655.x + (_17657 * 1664525u);
                    uint2 _39747 = uint2(_17661, _17657 + (_17661 * 1664525u));
                    uint2 _17674 = _39747 ^ (_39747 >> uint2(16u));
                    float _17462 = _17435.x;
                    float _12361 = fract(((_5119._m0.z * 0.20000000298023223876953125) + (2.0 * mix(mix(float((_17248.x ^ _17248.y) >> 8u) * 5.9604644775390625e-08, float((_17300.x ^ _17300.y) >> 8u) * 5.9604644775390625e-08, _17192), mix(float((_17352.x ^ _17352.y) >> 8u) * 5.9604644775390625e-08, float((_17404.x ^ _17404.y) >> 8u) * 5.9604644775390625e-08, _17192), _17165.y))) + (0.5 * mix(mix(float((_17518.x ^ _17518.y) >> 8u) * 5.9604644775390625e-08, float((_17570.x ^ _17570.y) >> 8u) * 5.9604644775390625e-08, _17462), mix(float((_17622.x ^ _17622.y) >> 8u) * 5.9604644775390625e-08, float((_17674.x ^ _17674.y) >> 8u) * 5.9604644775390625e-08, _17462), _17435.y)));
                    float2 _12370 = float2(_12246 * 0.3300000131130218505859375, _5119._m0.z * 0.2700000107288360595703125) + float2(29.0);
                    float2 _17694 = fract(_12370);
                    int2 _17697 = int2(floor(_12370));
                    float2 _17705 = (_17694 * _17694) * (float2(3.0) - (_17694 * 2.0));
                    uint2 _17750 = (uint2(_17697) * uint2(1664525u)) + uint2(1013904223u);
                    uint _17752 = _17750.y;
                    uint _17756 = _17750.x + (_17752 * 1664525u);
                    uint2 _39748 = uint2(_17756, _17752 + (_17756 * 1664525u));
                    uint2 _17769 = _39748 ^ (_39748 >> uint2(16u));
                    uint _17771 = _17769.y;
                    uint _17775 = _17769.x + (_17771 * 1664525u);
                    uint2 _39749 = uint2(_17775, _17771 + (_17775 * 1664525u));
                    uint2 _17788 = _39749 ^ (_39749 >> uint2(16u));
                    uint2 _17802 = (uint2(_17697 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _17804 = _17802.y;
                    uint _17808 = _17802.x + (_17804 * 1664525u);
                    uint2 _39750 = uint2(_17808, _17804 + (_17808 * 1664525u));
                    uint2 _17821 = _39750 ^ (_39750 >> uint2(16u));
                    uint _17823 = _17821.y;
                    uint _17827 = _17821.x + (_17823 * 1664525u);
                    uint2 _39751 = uint2(_17827, _17823 + (_17827 * 1664525u));
                    uint2 _17840 = _39751 ^ (_39751 >> uint2(16u));
                    uint2 _17854 = (uint2(_17697 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _17856 = _17854.y;
                    uint _17860 = _17854.x + (_17856 * 1664525u);
                    uint2 _39752 = uint2(_17860, _17856 + (_17860 * 1664525u));
                    uint2 _17873 = _39752 ^ (_39752 >> uint2(16u));
                    uint _17875 = _17873.y;
                    uint _17879 = _17873.x + (_17875 * 1664525u);
                    uint2 _39753 = uint2(_17879, _17875 + (_17879 * 1664525u));
                    uint2 _17892 = _39753 ^ (_39753 >> uint2(16u));
                    uint2 _17906 = (uint2(_17697 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _17908 = _17906.y;
                    uint _17912 = _17906.x + (_17908 * 1664525u);
                    uint2 _39754 = uint2(_17912, _17908 + (_17912 * 1664525u));
                    uint2 _17925 = _39754 ^ (_39754 >> uint2(16u));
                    uint _17927 = _17925.y;
                    uint _17931 = _17925.x + (_17927 * 1664525u);
                    uint2 _39755 = uint2(_17931, _17927 + (_17931 * 1664525u));
                    uint2 _17944 = _39755 ^ (_39755 >> uint2(16u));
                    float _17732 = _17705.x;
                    float2 _12398 = float2((_12246 * 0.800000011920928955078125) + (0.300000011920928955078125 * _5119._m0.z), _5119._m0.z * 0.3499999940395355224609375) + float2(91.0);
                    float2 _17964 = fract(_12398);
                    int2 _17967 = int2(floor(_12398));
                    float2 _17975 = (_17964 * _17964) * (float2(3.0) - (_17964 * 2.0));
                    uint2 _18020 = (uint2(_17967) * uint2(1664525u)) + uint2(1013904223u);
                    uint _18022 = _18020.y;
                    uint _18026 = _18020.x + (_18022 * 1664525u);
                    uint2 _39756 = uint2(_18026, _18022 + (_18026 * 1664525u));
                    uint2 _18039 = _39756 ^ (_39756 >> uint2(16u));
                    uint _18041 = _18039.y;
                    uint _18045 = _18039.x + (_18041 * 1664525u);
                    uint2 _39757 = uint2(_18045, _18041 + (_18045 * 1664525u));
                    uint2 _18058 = _39757 ^ (_39757 >> uint2(16u));
                    uint2 _18072 = (uint2(_17967 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _18074 = _18072.y;
                    uint _18078 = _18072.x + (_18074 * 1664525u);
                    uint2 _39758 = uint2(_18078, _18074 + (_18078 * 1664525u));
                    uint2 _18091 = _39758 ^ (_39758 >> uint2(16u));
                    uint _18093 = _18091.y;
                    uint _18097 = _18091.x + (_18093 * 1664525u);
                    uint2 _39759 = uint2(_18097, _18093 + (_18097 * 1664525u));
                    uint2 _18110 = _39759 ^ (_39759 >> uint2(16u));
                    uint2 _18124 = (uint2(_17967 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _18126 = _18124.y;
                    uint _18130 = _18124.x + (_18126 * 1664525u);
                    uint2 _39760 = uint2(_18130, _18126 + (_18130 * 1664525u));
                    uint2 _18143 = _39760 ^ (_39760 >> uint2(16u));
                    uint _18145 = _18143.y;
                    uint _18149 = _18143.x + (_18145 * 1664525u);
                    uint2 _39761 = uint2(_18149, _18145 + (_18149 * 1664525u));
                    uint2 _18162 = _39761 ^ (_39761 >> uint2(16u));
                    uint2 _18176 = (uint2(_17967 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _18178 = _18176.y;
                    uint _18182 = _18176.x + (_18178 * 1664525u);
                    uint2 _39762 = uint2(_18182, _18178 + (_18182 * 1664525u));
                    uint2 _18195 = _39762 ^ (_39762 >> uint2(16u));
                    uint _18197 = _18195.y;
                    uint _18201 = _18195.x + (_18197 * 1664525u);
                    uint2 _39763 = uint2(_18201, _18197 + (_18201 * 1664525u));
                    uint2 _18214 = _39763 ^ (_39763 >> uint2(16u));
                    float _18002 = _17975.x;
                    float2 _12412 = float2(_12246 * 2.099999904632568359375, _5119._m0.z * 1.2999999523162841796875) + float2(47.0);
                    float2 _18234 = fract(_12412);
                    int2 _18237 = int2(floor(_12412));
                    float2 _18245 = (_18234 * _18234) * (float2(3.0) - (_18234 * 2.0));
                    uint2 _18290 = (uint2(_18237) * uint2(1664525u)) + uint2(1013904223u);
                    uint _18292 = _18290.y;
                    uint _18296 = _18290.x + (_18292 * 1664525u);
                    uint2 _39764 = uint2(_18296, _18292 + (_18296 * 1664525u));
                    uint2 _18309 = _39764 ^ (_39764 >> uint2(16u));
                    uint _18311 = _18309.y;
                    uint _18315 = _18309.x + (_18311 * 1664525u);
                    uint2 _39765 = uint2(_18315, _18311 + (_18315 * 1664525u));
                    uint2 _18328 = _39765 ^ (_39765 >> uint2(16u));
                    uint2 _18342 = (uint2(_18237 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _18344 = _18342.y;
                    uint _18348 = _18342.x + (_18344 * 1664525u);
                    uint2 _39766 = uint2(_18348, _18344 + (_18348 * 1664525u));
                    uint2 _18361 = _39766 ^ (_39766 >> uint2(16u));
                    uint _18363 = _18361.y;
                    uint _18367 = _18361.x + (_18363 * 1664525u);
                    uint2 _39767 = uint2(_18367, _18363 + (_18367 * 1664525u));
                    uint2 _18380 = _39767 ^ (_39767 >> uint2(16u));
                    uint2 _18394 = (uint2(_18237 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _18396 = _18394.y;
                    uint _18400 = _18394.x + (_18396 * 1664525u);
                    uint2 _39768 = uint2(_18400, _18396 + (_18400 * 1664525u));
                    uint2 _18413 = _39768 ^ (_39768 >> uint2(16u));
                    uint _18415 = _18413.y;
                    uint _18419 = _18413.x + (_18415 * 1664525u);
                    uint2 _39769 = uint2(_18419, _18415 + (_18419 * 1664525u));
                    uint2 _18432 = _39769 ^ (_39769 >> uint2(16u));
                    uint2 _18446 = (uint2(_18237 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _18448 = _18446.y;
                    uint _18452 = _18446.x + (_18448 * 1664525u);
                    uint2 _39770 = uint2(_18452, _18448 + (_18452 * 1664525u));
                    uint2 _18465 = _39770 ^ (_39770 >> uint2(16u));
                    uint _18467 = _18465.y;
                    uint _18471 = _18465.x + (_18467 * 1664525u);
                    uint2 _39771 = uint2(_18471, _18467 + (_18471 * 1664525u));
                    uint2 _18484 = _39771 ^ (_39771 >> uint2(16u));
                    float _18272 = _18245.x;
                    float3 _12422 = ((float3(0.62000000476837158203125, 0.569999992847442626953125, 0.5) * (0.300000011920928955078125 + (1.5 * dot(mix(mix(_1246.sample(_1246Smplr, float2(_16227.x, (_16227.y + 1.0) / _16203), gradient2d(_16190 * _16241, _16192 * _16241)).xyz, _1246.sample(_1246Smplr, float2(_16297.x, (_16297.y + 1.0) / _16273), gradient2d(_16260 * _16311, _16262 * _16311)).xyz, _12269), _1246.sample(_1246Smplr, float2(_16367.x, (_16367.y + 1.0) / _16343), gradient2d(_16330 * _16381, _16332 * _16381)).xyz, _12275), float3(0.333000004291534423828125))))) * (0.64999997615814208984375 + (0.699999988079071044921875 * dot(mix(mix(_1246.sample(_1246Smplr, float2(_16437.x, (_16437.y + 1.0) / _16413), gradient2d(_16400 * _16451, _16402 * _16451)).xyz, _1246.sample(_1246Smplr, float2(_16507.x, (_16507.y + 1.0) / _16483), gradient2d(_16470 * _16521, _16472 * _16521)).xyz, _12269), _1246.sample(_1246Smplr, float2(_16577.x, (_16577.y + 1.0) / _16553), gradient2d(_16540 * _16591, _16542 * _16591)).xyz, _12275), float3(0.333000004291534423828125))))) * (1.0 - (0.5 * ((((smoothstep(0.0, 0.0500000007450580596923828125, _12361) * (1.0 - smoothstep(0.0500000007450580596923828125, 0.119999997317790985107421875, _12361))) * 0.550000011920928955078125) + (smoothstep(0.89999997615814208984375, 1.0, _12361) * 0.4000000059604644775390625)) * smoothstep(0.4000000059604644775390625, 0.62000000476837158203125, mix(mix(float((_17788.x ^ _17788.y) >> 8u) * 5.9604644775390625e-08, float((_17840.x ^ _17840.y) >> 8u) * 5.9604644775390625e-08, _17732), mix(float((_17892.x ^ _17892.y) >> 8u) * 5.9604644775390625e-08, float((_17944.x ^ _17944.y) >> 8u) * 5.9604644775390625e-08, _17732), _17705.y)))));
                    float _12427 = 0.550000011920928955078125 * fast::max(1.0 - smoothstep(0.0, 0.01200000010430812835693359375, abs(mix(mix(float((_18058.x ^ _18058.y) >> 8u) * 5.9604644775390625e-08, float((_18110.x ^ _18110.y) >> 8u) * 5.9604644775390625e-08, _18002), mix(float((_18162.x ^ _18162.y) >> 8u) * 5.9604644775390625e-08, float((_18214.x ^ _18214.y) >> 8u) * 5.9604644775390625e-08, _18002), _17975.y) - 0.5)), 0.60000002384185791015625 * (1.0 - smoothstep(0.0, 0.017999999225139617919921875, abs(mix(mix(float((_18328.x ^ _18328.y) >> 8u) * 5.9604644775390625e-08, float((_18380.x ^ _18380.y) >> 8u) * 5.9604644775390625e-08, _18272), mix(float((_18432.x ^ _18432.y) >> 8u) * 5.9604644775390625e-08, float((_18484.x ^ _18484.y) >> 8u) * 5.9604644775390625e-08, _18272), _18245.y) - 0.5))));
                    float _12432 = 0.4000000059604644775390625 * ((0.60000002384185791015625 * mix(mix(float((_16708.x ^ _16708.y) >> 8u) * 5.9604644775390625e-08, float((_16760.x ^ _16760.y) >> 8u) * 5.9604644775390625e-08, _16652), mix(float((_16812.x ^ _16812.y) >> 8u) * 5.9604644775390625e-08, float((_16864.x ^ _16864.y) >> 8u) * 5.9604644775390625e-08, _16652), _16625.y)) + (0.4000000059604644775390625 * mix(mix(float((_16978.x ^ _16978.y) >> 8u) * 5.9604644775390625e-08, float((_17030.x ^ _17030.y) >> 8u) * 5.9604644775390625e-08, _16922), mix(float((_17082.x ^ _17082.y) >> 8u) * 5.9604644775390625e-08, float((_17134.x ^ _17134.y) >> 8u) * 5.9604644775390625e-08, _16922), _16895.y)));
                    float4 _11534 = float4(mix(mix(_38238, _13809 * float3(0.300000011920928955078125, 0.2700000107288360595703125, 0.189999997615814208984375), float3(_12185)), ((_12422 * (1.0 - _12427)) * (0.800000011920928955078125 + _12432)) / fast::max(_1084._m0.xyz, float3(0.0500000007450580596923828125)), float3(_12226)), fast::max(fast::max(_38239, _12185 * 0.4000000059604644775390625), smoothstep(0.0500000007450580596923828125, 0.5, _12226))) * select(_5119._m8, _1084._m0, bool4((_1084._m31 & 8) != 0));
                    float4 _38257;
                    if (_11505)
                    {
                        float4 _34755 = _11534;
                        _34755.w = _11534.w * (1.0 - smoothstep(_1084._m24, _1084._m25, _5376));
                        _38257 = _34755;
                    }
                    else
                    {
                        _38257 = _11534;
                    }
                    if ((isunordered(_38257.w, 0.0040000001899898052215576171875) || _38257.w < 0.0040000001899898052215576171875))
                    {
                        break;
                    }
                    float3 _11582 = mix(powr(fast::max((powr(fast::max(_38257.xyz, float3(0.0)), float3(2.2000000476837158203125)) * mix(float3(1.0), _5437, float3(_1084._m19))) + (_38153 * _1084._m19), float3(0.0)), float3(0.4545454680919647216796875)), _383._m6.xyz, _5489);
                    float3 _38350;
                    if (_5503)
                    {
                        float3 _18517 = fast::normalize(_5119._m0 + _10999);
                        float4 _18551 = _955.sample(_955Smplr, float3(-_18517.x, _18517.yz));
                        float _18574 = fast::max(dot(_18517, _383._m31.xyz), 0.0);
                        float _18578 = 1.0 - abs(_18517.z);
                        float _38349;
                        do
                        {
                            if (_383._m7.z <= 0.0)
                            {
                                _38349 = 0.0;
                                break;
                            }
                            float3 _18633 = fast::normalize(_18517);
                            float _18635 = _18633.z;
                            float _38348;
                            if (_18635 > 0.0)
                            {
                                _38348 = fast::clamp((fast::max(_383._m35 - _10952, 0.0) + (_383._m37 * exp((-fast::max(fast::max(_10952, _383._m35) - _383._m35, 0.0)) / _383._m37))) / (_18635 * _383._m7.y), 0.0, 1.0);
                            }
                            else
                            {
                                _38348 = 1.0;
                            }
                            _38349 = (_10925 * (1.0 - smoothstep(0.0, _383._m7.z, _18635))) * mix(_38348, 1.0, _383._m36);
                            break;
                        } while(false);
                        _38350 = mix(_11582, mix((_18551.xyz * _383._m30.xyz) + (_383._m33.xyz * ((((((_18574 * _18574) * _18574) * _18574) * _18578) * _18578) + (0.5 * powr(_18574, 64.0)))), _383._m6.xyz, float3(fast::max(_38349, _383._m6.w * _383._m30.w))), float3(_38217));
                    }
                    else
                    {
                        _38350 = _11582;
                    }
                    float4 _11594 = out.m_5151;
                    float3 _11600 = mix(_11594.xyz, _38350, float3(_38257.w));
                    out.m_5151.x = _11600.x;
                    out.m_5151.y = _11600.y;
                    out.m_5151.z = _11600.z;
                    break;
                } while(false);
            }
        }
        else
        {
            bool _5537 = (_1084._m14 & 6291456) != 0;
            bool _5543;
            if (_5537)
            {
                _5543 = _4286._m2 >= 0;
            }
            else
            {
                _5543 = _5537;
            }
            bool _5551;
            if (_5543)
            {
                _5551 = _4286._m3 != 0;
            }
            else
            {
                _5551 = _5543;
            }
            float2 _36722;
            if (_5543)
            {
                _36722 = gl_FragCoord.xy / float2(_383._m0.zw);
            }
            else
            {
                _36722 = _36719;
            }
            float2 _36729;
            if (_5551)
            {
                float2 _34767 = _36722;
                _34767.x = 1.0 - _36722.x;
                _36729 = _34767;
            }
            else
            {
                _36729 = _36722;
            }
            bool _5583;
            if (_5543)
            {
                _5583 = (_1084._m14 & 16384) == 16384;
            }
            else
            {
                _5583 = _5543;
            }
            float2 _36730;
            if (_5583)
            {
                float3 _5589 = fast::normalize(_5119._m3);
                float3 _18720 = float3(_36719, 1.0);
                float4 _18721 = _1060.sample(_1060Smplr, _18720.xy, uint(rint(_18720.z)));
                float2 _5621 = (fast::normalize(float3x3(_5119._m4, _5119._m5, _5589) * (((_18721.xyz * 2.0) - float3(1.0)) * float3(_1084._m9, _1084._m9, 1.0))) - _5589).xy * _1084._m23;
                float _5624 = -_5621.y;
                float2 _34770 = _5621;
                _34770.y = _5624;
                float2 _36726;
                if (_5551)
                {
                    _36726 = float2(-_5621.x, _5624);
                }
                else
                {
                    _36726 = _34770;
                }
                _36730 = _36729 + _36726;
            }
            else
            {
                _36730 = _36729;
            }
            float4 _36751;
            if (_5543)
            {
                float3 _5646 = float3(_36730, float(_4286._m2));
                _36751 = float4(_5353.sample(_5353Smplr, _5646.xy, uint(rint(_5646.z))).xyz, 1.0);
            }
            else
            {
                float4 _36752;
                if ((_1084._m14 & 33554432) == 33554432)
                {
                    float3 _18791 = transpose(float3x3(_383._m2[0].xyz, _383._m2[1].xyz, _383._m2[2].xyz)) * _383._m2[3].xyz;
                    float3 _18792 = -_18791;
                    float3 _18747 = fast::normalize(_5119._m0 + _18791);
                    float3 _18752 = faceforward(fast::normalize(_5119._m1), _18747, _5119._m1);
                    float _18757 = fast::clamp(1.0 + dot(_18752, _18747), 0.0, 1.0);
                    float3 _18760 = reflect(_18747, _18752);
                    float4 _18808 = _955.sample(_955Smplr, float3(-_18760.x, _18760.yz));
                    float _18831 = fast::max(dot(_18760, _383._m31.xyz), 0.0);
                    float _18835 = 1.0 - abs(_18760.z);
                    float _36750;
                    do
                    {
                        if (_383._m7.z <= 0.0)
                        {
                            _36750 = 0.0;
                            break;
                        }
                        float3 _18890 = fast::normalize(_18760);
                        float _18892 = _18890.z;
                        float _36749;
                        if (_18892 > 0.0)
                        {
                            float _18896 = _18792.z;
                            _36749 = fast::clamp((fast::max(_383._m35 - _18896, 0.0) + (_383._m37 * exp((-fast::max(fast::max(_18896, _383._m35) - _383._m35, 0.0)) / _383._m37))) / (_18892 * _383._m7.y), 0.0, 1.0);
                        }
                        else
                        {
                            _36749 = 1.0;
                        }
                        _36750 = ((_383._m6.w * _383._m34) * (1.0 - smoothstep(0.0, _383._m7.z, _18892))) * mix(_36749, 1.0, _383._m36);
                        break;
                    } while(false);
                    float3 _18819 = mix((_18808.xyz * _383._m30.xyz) + (_383._m33.xyz * ((((((_18831 * _18831) * _18831) * _18831) * _18835) * _18835) + (0.5 * powr(_18831, 64.0)))), _383._m6.xyz, float3(fast::max(_36750, _383._m6.w * _383._m30.w)));
                    _36752 = float4(_18819, mix(0.07999999821186065673828125, 1.0, (((_18757 * _18757) * _18757) * _18757) * _18757));
                }
                else
                {
                    float4 _36753;
                    if ((_1084._m14 & 67108864) == 67108864)
                    {
                        bool _5680 = (_1084._m14 & 16777216) == 16777216;
                        bool _5688;
                        if (_5680)
                        {
                            _5688 = _5376 >= _1084._m25;
                        }
                        else
                        {
                            _5688 = _5680;
                        }
                        if (_5688)
                        {
                            out.m_5151 = float4(0.0);
                            break;
                        }
                        float2 _19110 = float2(_5119._m0.x - _1084._m28, _1084._m29 - _5119._m0.y) * _1084._m30;
                        float2 _19114 = fast::clamp(_19110, float2(0.0), float2(1.0));
                        float2 _19122 = (_19114 * float2(int2(_1250.get_width(), _1250.get_height()))) - float2(0.5);
                        int2 _19125 = int2(floor(_19122));
                        float2 _19127 = fract(_19122);
                        float4 _19833 = _1250.read(uint2(clamp(_19125, int2(0), int2(_1250.get_width(), _1250.get_height()) - int2(1))), 0);
                        float _19836 = _19833.z * 255.0;
                        bool _19837 = _19836 > 254.5;
                        bool _19844;
                        if (_19837)
                        {
                            _19844 = (_19833.x * 255.0) < 254.5;
                        }
                        else
                        {
                            _19844 = _19837;
                        }
                        float _36739;
                        if (_19844)
                        {
                            _36739 = _19833.x * 255.0;
                        }
                        else
                        {
                            _36739 = _19836;
                        }
                        float4 _36740;
                        if (_19844)
                        {
                            _36740 = float4(0.0, 0.0, 0.0, _19833.w);
                        }
                        else
                        {
                            _36740 = _19833;
                        }
                        float4 _19884 = _1250.read(uint2(clamp(_19125 + int2(1, 0), int2(0), int2(_1250.get_width(), _1250.get_height()) - int2(1))), 0);
                        float _19887 = _19884.z * 255.0;
                        bool _19888 = _19887 > 254.5;
                        bool _19895;
                        if (_19888)
                        {
                            _19895 = (_19884.x * 255.0) < 254.5;
                        }
                        else
                        {
                            _19895 = _19888;
                        }
                        float _36741;
                        if (_19895)
                        {
                            _36741 = _19884.x * 255.0;
                        }
                        else
                        {
                            _36741 = _19887;
                        }
                        float4 _36742;
                        if (_19895)
                        {
                            _36742 = float4(0.0, 0.0, 0.0, _19884.w);
                        }
                        else
                        {
                            _36742 = _19884;
                        }
                        float4 _19935 = _1250.read(uint2(clamp(_19125 + int2(0, 1), int2(0), int2(_1250.get_width(), _1250.get_height()) - int2(1))), 0);
                        float _19938 = _19935.z * 255.0;
                        bool _19939 = _19938 > 254.5;
                        bool _19946;
                        if (_19939)
                        {
                            _19946 = (_19935.x * 255.0) < 254.5;
                        }
                        else
                        {
                            _19946 = _19939;
                        }
                        float _36743;
                        if (_19946)
                        {
                            _36743 = _19935.x * 255.0;
                        }
                        else
                        {
                            _36743 = _19938;
                        }
                        float4 _36744;
                        if (_19946)
                        {
                            _36744 = float4(0.0, 0.0, 0.0, _19935.w);
                        }
                        else
                        {
                            _36744 = _19935;
                        }
                        float4 _19986 = _1250.read(uint2(clamp(_19125 + int2(1), int2(0), int2(_1250.get_width(), _1250.get_height()) - int2(1))), 0);
                        float _19989 = _19986.z * 255.0;
                        bool _19990 = _19989 > 254.5;
                        bool _19997;
                        if (_19990)
                        {
                            _19997 = (_19986.x * 255.0) < 254.5;
                        }
                        else
                        {
                            _19997 = _19990;
                        }
                        float _36745;
                        if (_19997)
                        {
                            _36745 = _19986.x * 255.0;
                        }
                        else
                        {
                            _36745 = _19989;
                        }
                        float4 _36746;
                        if (_19997)
                        {
                            _36746 = float4(0.0, 0.0, 0.0, _19986.w);
                        }
                        else
                        {
                            _36746 = _19986;
                        }
                        float _19150 = _19127.x;
                        float4 _19151 = float4(_19150);
                        float _19160 = _19127.y;
                        float4 _19162 = mix(mix(_36740, _36742, _19151), mix(_36744, _36746, _19151), float4(_19160));
                        float _19188 = mix(mix(float(_19844), float(_19895), _19150), mix(float(_19946), float(_19997), _19150), _19160);
                        float2 _19190 = _5119._m0.xy * 1.7000000476837158203125;
                        float2 _20035 = fract(_19190);
                        int2 _20038 = int2(floor(_19190));
                        float2 _20046 = (_20035 * _20035) * (float2(3.0) - (_20035 * 2.0));
                        uint2 _20091 = (uint2(_20038) * uint2(1664525u)) + uint2(1013904223u);
                        uint _20093 = _20091.y;
                        uint _20097 = _20091.x + (_20093 * 1664525u);
                        uint2 _39397 = uint2(_20097, _20093 + (_20097 * 1664525u));
                        uint2 _20110 = _39397 ^ (_39397 >> uint2(16u));
                        uint _20112 = _20110.y;
                        uint _20116 = _20110.x + (_20112 * 1664525u);
                        uint2 _39398 = uint2(_20116, _20112 + (_20116 * 1664525u));
                        uint2 _20129 = _39398 ^ (_39398 >> uint2(16u));
                        uint2 _20143 = (uint2(_20038 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _20145 = _20143.y;
                        uint _20149 = _20143.x + (_20145 * 1664525u);
                        uint2 _39399 = uint2(_20149, _20145 + (_20149 * 1664525u));
                        uint2 _20162 = _39399 ^ (_39399 >> uint2(16u));
                        uint _20164 = _20162.y;
                        uint _20168 = _20162.x + (_20164 * 1664525u);
                        uint2 _39400 = uint2(_20168, _20164 + (_20168 * 1664525u));
                        uint2 _20181 = _39400 ^ (_39400 >> uint2(16u));
                        uint2 _20195 = (uint2(_20038 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _20197 = _20195.y;
                        uint _20201 = _20195.x + (_20197 * 1664525u);
                        uint2 _39401 = uint2(_20201, _20197 + (_20201 * 1664525u));
                        uint2 _20214 = _39401 ^ (_39401 >> uint2(16u));
                        uint _20216 = _20214.y;
                        uint _20220 = _20214.x + (_20216 * 1664525u);
                        uint2 _39402 = uint2(_20220, _20216 + (_20220 * 1664525u));
                        uint2 _20233 = _39402 ^ (_39402 >> uint2(16u));
                        uint2 _20247 = (uint2(_20038 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _20249 = _20247.y;
                        uint _20253 = _20247.x + (_20249 * 1664525u);
                        uint2 _39403 = uint2(_20253, _20249 + (_20253 * 1664525u));
                        uint2 _20266 = _39403 ^ (_39403 >> uint2(16u));
                        uint _20268 = _20266.y;
                        uint _20272 = _20266.x + (_20268 * 1664525u);
                        uint2 _39404 = uint2(_20272, _20268 + (_20272 * 1664525u));
                        uint2 _20285 = _39404 ^ (_39404 >> uint2(16u));
                        float _20073 = _20046.x;
                        float2 _19197 = (_5119._m0.xy * 0.449999988079071044921875) + float2(17.0);
                        float2 _20305 = fract(_19197);
                        int2 _20308 = int2(floor(_19197));
                        float2 _20316 = (_20305 * _20305) * (float2(3.0) - (_20305 * 2.0));
                        uint2 _20361 = (uint2(_20308) * uint2(1664525u)) + uint2(1013904223u);
                        uint _20363 = _20361.y;
                        uint _20367 = _20361.x + (_20363 * 1664525u);
                        uint2 _39405 = uint2(_20367, _20363 + (_20367 * 1664525u));
                        uint2 _20380 = _39405 ^ (_39405 >> uint2(16u));
                        uint _20382 = _20380.y;
                        uint _20386 = _20380.x + (_20382 * 1664525u);
                        uint2 _39406 = uint2(_20386, _20382 + (_20386 * 1664525u));
                        uint2 _20399 = _39406 ^ (_39406 >> uint2(16u));
                        uint2 _20413 = (uint2(_20308 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _20415 = _20413.y;
                        uint _20419 = _20413.x + (_20415 * 1664525u);
                        uint2 _39407 = uint2(_20419, _20415 + (_20419 * 1664525u));
                        uint2 _20432 = _39407 ^ (_39407 >> uint2(16u));
                        uint _20434 = _20432.y;
                        uint _20438 = _20432.x + (_20434 * 1664525u);
                        uint2 _39408 = uint2(_20438, _20434 + (_20438 * 1664525u));
                        uint2 _20451 = _39408 ^ (_39408 >> uint2(16u));
                        uint2 _20465 = (uint2(_20308 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _20467 = _20465.y;
                        uint _20471 = _20465.x + (_20467 * 1664525u);
                        uint2 _39409 = uint2(_20471, _20467 + (_20471 * 1664525u));
                        uint2 _20484 = _39409 ^ (_39409 >> uint2(16u));
                        uint _20486 = _20484.y;
                        uint _20490 = _20484.x + (_20486 * 1664525u);
                        uint2 _39410 = uint2(_20490, _20486 + (_20490 * 1664525u));
                        uint2 _20503 = _39410 ^ (_39410 >> uint2(16u));
                        uint2 _20517 = (uint2(_20308 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _20519 = _20517.y;
                        uint _20523 = _20517.x + (_20519 * 1664525u);
                        uint2 _39411 = uint2(_20523, _20519 + (_20523 * 1664525u));
                        uint2 _20536 = _39411 ^ (_39411 >> uint2(16u));
                        uint _20538 = _20536.y;
                        uint _20542 = _20536.x + (_20538 * 1664525u);
                        uint2 _39412 = uint2(_20542, _20538 + (_20542 * 1664525u));
                        uint2 _20555 = _39412 ^ (_39412 >> uint2(16u));
                        float _20343 = _20316.x;
                        float _19201 = ((mix(mix(float((_20129.x ^ _20129.y) >> 8u) * 5.9604644775390625e-08, float((_20181.x ^ _20181.y) >> 8u) * 5.9604644775390625e-08, _20073), mix(float((_20233.x ^ _20233.y) >> 8u) * 5.9604644775390625e-08, float((_20285.x ^ _20285.y) >> 8u) * 5.9604644775390625e-08, _20073), _20046.y) - 0.5) * 0.5) + ((mix(mix(float((_20399.x ^ _20399.y) >> 8u) * 5.9604644775390625e-08, float((_20451.x ^ _20451.y) >> 8u) * 5.9604644775390625e-08, _20343), mix(float((_20503.x ^ _20503.y) >> 8u) * 5.9604644775390625e-08, float((_20555.x ^ _20555.y) >> 8u) * 5.9604644775390625e-08, _20343), _20316.y) - 0.5) * 0.89999997615814208984375);
                        float _19206 = ((_19162.z * 255.0) - 128.0) * 0.25;
                        float _19209 = _19206 + _19201;
                        float _19211 = fwidth(_19209);
                        float _19212 = fast::max(_19211, 0.0199999995529651641845703125);
                        float _19216 = _19162.x * 15.9375;
                        float _19221 = smoothstep(-_19212, _19212, _19209);
                        float2 _19225 = (_5119._m0.xy * 3.099999904632568359375) + float2(5.0);
                        float2 _20575 = fract(_19225);
                        int2 _20578 = int2(floor(_19225));
                        float2 _20586 = (_20575 * _20575) * (float2(3.0) - (_20575 * 2.0));
                        uint2 _20631 = (uint2(_20578) * uint2(1664525u)) + uint2(1013904223u);
                        uint _20633 = _20631.y;
                        uint _20637 = _20631.x + (_20633 * 1664525u);
                        uint2 _39415 = uint2(_20637, _20633 + (_20637 * 1664525u));
                        uint2 _20650 = _39415 ^ (_39415 >> uint2(16u));
                        uint _20652 = _20650.y;
                        uint _20656 = _20650.x + (_20652 * 1664525u);
                        uint2 _39416 = uint2(_20656, _20652 + (_20656 * 1664525u));
                        uint2 _20669 = _39416 ^ (_39416 >> uint2(16u));
                        uint2 _20683 = (uint2(_20578 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _20685 = _20683.y;
                        uint _20689 = _20683.x + (_20685 * 1664525u);
                        uint2 _39417 = uint2(_20689, _20685 + (_20689 * 1664525u));
                        uint2 _20702 = _39417 ^ (_39417 >> uint2(16u));
                        uint _20704 = _20702.y;
                        uint _20708 = _20702.x + (_20704 * 1664525u);
                        uint2 _39418 = uint2(_20708, _20704 + (_20708 * 1664525u));
                        uint2 _20721 = _39418 ^ (_39418 >> uint2(16u));
                        uint2 _20735 = (uint2(_20578 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _20737 = _20735.y;
                        uint _20741 = _20735.x + (_20737 * 1664525u);
                        uint2 _39419 = uint2(_20741, _20737 + (_20741 * 1664525u));
                        uint2 _20754 = _39419 ^ (_39419 >> uint2(16u));
                        uint _20756 = _20754.y;
                        uint _20760 = _20754.x + (_20756 * 1664525u);
                        uint2 _39420 = uint2(_20760, _20756 + (_20760 * 1664525u));
                        uint2 _20773 = _39420 ^ (_39420 >> uint2(16u));
                        uint2 _20787 = (uint2(_20578 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _20789 = _20787.y;
                        uint _20793 = _20787.x + (_20789 * 1664525u);
                        uint2 _39421 = uint2(_20793, _20789 + (_20793 * 1664525u));
                        uint2 _20806 = _39421 ^ (_39421 >> uint2(16u));
                        uint _20808 = _20806.y;
                        uint _20812 = _20806.x + (_20808 * 1664525u);
                        uint2 _39422 = uint2(_20812, _20808 + (_20812 * 1664525u));
                        uint2 _20825 = _39422 ^ (_39422 >> uint2(16u));
                        float _20613 = _20586.x;
                        float _20622 = mix(mix(float((_20669.x ^ _20669.y) >> 8u) * 5.9604644775390625e-08, float((_20721.x ^ _20721.y) >> 8u) * 5.9604644775390625e-08, _20613), mix(float((_20773.x ^ _20773.y) >> 8u) * 5.9604644775390625e-08, float((_20825.x ^ _20825.y) >> 8u) * 5.9604644775390625e-08, _20613), _20586.y);
                        float2 _19241 = (_5119._m0.xy * 0.89999997615814208984375) + float2(9.0);
                        float2 _20845 = fract(_19241);
                        int2 _20848 = int2(floor(_19241));
                        float2 _20856 = (_20845 * _20845) * (float2(3.0) - (_20845 * 2.0));
                        uint2 _20901 = (uint2(_20848) * uint2(1664525u)) + uint2(1013904223u);
                        uint _20903 = _20901.y;
                        uint _20907 = _20901.x + (_20903 * 1664525u);
                        uint2 _39423 = uint2(_20907, _20903 + (_20907 * 1664525u));
                        uint2 _20920 = _39423 ^ (_39423 >> uint2(16u));
                        uint _20922 = _20920.y;
                        uint _20926 = _20920.x + (_20922 * 1664525u);
                        uint2 _39424 = uint2(_20926, _20922 + (_20926 * 1664525u));
                        uint2 _20939 = _39424 ^ (_39424 >> uint2(16u));
                        uint2 _20953 = (uint2(_20848 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _20955 = _20953.y;
                        uint _20959 = _20953.x + (_20955 * 1664525u);
                        uint2 _39425 = uint2(_20959, _20955 + (_20959 * 1664525u));
                        uint2 _20972 = _39425 ^ (_39425 >> uint2(16u));
                        uint _20974 = _20972.y;
                        uint _20978 = _20972.x + (_20974 * 1664525u);
                        uint2 _39426 = uint2(_20978, _20974 + (_20978 * 1664525u));
                        uint2 _20991 = _39426 ^ (_39426 >> uint2(16u));
                        uint2 _21005 = (uint2(_20848 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _21007 = _21005.y;
                        uint _21011 = _21005.x + (_21007 * 1664525u);
                        uint2 _39427 = uint2(_21011, _21007 + (_21011 * 1664525u));
                        uint2 _21024 = _39427 ^ (_39427 >> uint2(16u));
                        uint _21026 = _21024.y;
                        uint _21030 = _21024.x + (_21026 * 1664525u);
                        uint2 _39428 = uint2(_21030, _21026 + (_21030 * 1664525u));
                        uint2 _21043 = _39428 ^ (_39428 >> uint2(16u));
                        uint2 _21057 = (uint2(_20848 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _21059 = _21057.y;
                        uint _21063 = _21057.x + (_21059 * 1664525u);
                        uint2 _39429 = uint2(_21063, _21059 + (_21063 * 1664525u));
                        uint2 _21076 = _39429 ^ (_39429 >> uint2(16u));
                        uint _21078 = _21076.y;
                        uint _21082 = _21076.x + (_21078 * 1664525u);
                        uint2 _39430 = uint2(_21082, _21078 + (_21082 * 1664525u));
                        uint2 _21095 = _39430 ^ (_39430 >> uint2(16u));
                        float _20883 = _20856.x;
                        float _19245 = (smoothstep((-2.400000095367431640625) + (1.60000002384185791015625 * _20622), (-0.20000000298023223876953125) + (0.60000002384185791015625 * _20622), _19209) * (1.0 - _19221)) * (0.300000011920928955078125 + (0.699999988079071044921875 * mix(mix(float((_20939.x ^ _20939.y) >> 8u) * 5.9604644775390625e-08, float((_20991.x ^ _20991.y) >> 8u) * 5.9604644775390625e-08, _20883), mix(float((_21043.x ^ _21043.y) >> 8u) * 5.9604644775390625e-08, float((_21095.x ^ _21095.y) >> 8u) * 5.9604644775390625e-08, _20883), _20856.y)));
                        float2 _19247 = _5119._m0.xy * 0.23299999535083770751953125;
                        float2 _21111 = dfdx(_19247);
                        float2 _21113 = dfdy(_19247);
                        float2 _21117 = float2(int2(_1246.get_width(), _1246.get_height()));
                        float _21121 = _21117.x;
                        float _21124 = floor((_21117.y / _21121) + 0.5);
                        float _21140 = (0.5 * exp2(log2(fast::max(fast::max(length(_21111), length(_21113)) * _21121, 1.0)))) / _21121;
                        float2 _21148 = fast::clamp(fract(_19247), float2(_21140), float2(1.0 - _21140));
                        float2 _21162 = float2(1.0, 1.0 / _21124);
                        float3 _21170 = _1246.sample(_1246Smplr, float2(_21148.x, _21148.y / _21124), gradient2d(_21111 * _21162, _21113 * _21162)).xyz;
                        float2 _19254 = float2(_5119._m0.y, -_5119._m0.x);
                        float2 _19257 = (_19254 * 0.06170000135898590087890625) + float2(0.310000002384185791015625);
                        float2 _21181 = dfdx(_19257);
                        float2 _21183 = dfdy(_19257);
                        float2 _21187 = float2(int2(_1246.get_width(), _1246.get_height()));
                        float _21191 = _21187.x;
                        float _21194 = floor((_21187.y / _21191) + 0.5);
                        float _21210 = (0.5 * exp2(log2(fast::max(fast::max(length(_21181), length(_21183)) * _21191, 1.0)))) / _21191;
                        float2 _21218 = fast::clamp(fract(_19257), float2(_21210), float2(1.0 - _21210));
                        float2 _21232 = float2(1.0, 1.0 / _21194);
                        float2 _19271 = float2(1.0) / float2(int2(_1250.get_width(), _1250.get_height()));
                        float2 _19276 = float2(_19271.x, 0.0);
                        float2 _19293 = float2(0.0, _19271.y);
                        float _19311 = floor((_19162.y * 255.0) + 0.5) * 0.012271846644580364227294921875;
                        float2 _19332 = (_5119._m0.xy * 0.10999999940395355224609375) + float2(3.0);
                        float2 _21255 = fract(_19332);
                        int2 _21258 = int2(floor(_19332));
                        float2 _21266 = (_21255 * _21255) * (float2(3.0) - (_21255 * 2.0));
                        uint2 _21311 = (uint2(_21258) * uint2(1664525u)) + uint2(1013904223u);
                        uint _21313 = _21311.y;
                        uint _21317 = _21311.x + (_21313 * 1664525u);
                        uint2 _39431 = uint2(_21317, _21313 + (_21317 * 1664525u));
                        uint2 _21330 = _39431 ^ (_39431 >> uint2(16u));
                        uint _21332 = _21330.y;
                        uint _21336 = _21330.x + (_21332 * 1664525u);
                        uint2 _39432 = uint2(_21336, _21332 + (_21336 * 1664525u));
                        uint2 _21349 = _39432 ^ (_39432 >> uint2(16u));
                        uint2 _21363 = (uint2(_21258 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _21365 = _21363.y;
                        uint _21369 = _21363.x + (_21365 * 1664525u);
                        uint2 _39433 = uint2(_21369, _21365 + (_21369 * 1664525u));
                        uint2 _21382 = _39433 ^ (_39433 >> uint2(16u));
                        uint _21384 = _21382.y;
                        uint _21388 = _21382.x + (_21384 * 1664525u);
                        uint2 _39434 = uint2(_21388, _21384 + (_21388 * 1664525u));
                        uint2 _21401 = _39434 ^ (_39434 >> uint2(16u));
                        uint2 _21415 = (uint2(_21258 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _21417 = _21415.y;
                        uint _21421 = _21415.x + (_21417 * 1664525u);
                        uint2 _39435 = uint2(_21421, _21417 + (_21421 * 1664525u));
                        uint2 _21434 = _39435 ^ (_39435 >> uint2(16u));
                        uint _21436 = _21434.y;
                        uint _21440 = _21434.x + (_21436 * 1664525u);
                        uint2 _39436 = uint2(_21440, _21436 + (_21440 * 1664525u));
                        uint2 _21453 = _39436 ^ (_39436 >> uint2(16u));
                        uint2 _21467 = (uint2(_21258 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _21469 = _21467.y;
                        uint _21473 = _21467.x + (_21469 * 1664525u);
                        uint2 _39437 = uint2(_21473, _21469 + (_21473 * 1664525u));
                        uint2 _21486 = _39437 ^ (_39437 >> uint2(16u));
                        uint _21488 = _21486.y;
                        uint _21492 = _21486.x + (_21488 * 1664525u);
                        uint2 _39438 = uint2(_21492, _21488 + (_21492 * 1664525u));
                        uint2 _21505 = _39438 ^ (_39438 >> uint2(16u));
                        float _21293 = _21266.x;
                        float _19336 = ((_19216 - _19206) * ((dot(float2(_1250.sample(_1250Smplr, (_19114 + _19276)).z - _1250.sample(_1250Smplr, (_19114 - _19276)).z, _1250.sample(_1250Smplr, (_19114 - _19293)).z - _1250.sample(_1250Smplr, (_19114 + _19293)).z), float2(-sin(_19311), cos(_19311))) > 0.0) ? (-1.0) : 1.0)) - (0.4000000059604644775390625 * (mix(mix(float((_21349.x ^ _21349.y) >> 8u) * 5.9604644775390625e-08, float((_21401.x ^ _21401.y) >> 8u) * 5.9604644775390625e-08, _21293), mix(float((_21453.x ^ _21453.y) >> 8u) * 5.9604644775390625e-08, float((_21505.x ^ _21505.y) >> 8u) * 5.9604644775390625e-08, _21293), _21266.y) - 0.5));
                        float _19339 = 1.0 - smoothstep(3.599999904632568359375, 5.0, _19216);
                        float2 _19353 = (_5119._m0.xy * 0.070000000298023223876953125) + float2(41.0);
                        float2 _21525 = fract(_19353);
                        int2 _21528 = int2(floor(_19353));
                        float2 _21536 = (_21525 * _21525) * (float2(3.0) - (_21525 * 2.0));
                        uint2 _21581 = (uint2(_21528) * uint2(1664525u)) + uint2(1013904223u);
                        uint _21583 = _21581.y;
                        uint _21587 = _21581.x + (_21583 * 1664525u);
                        uint2 _39439 = uint2(_21587, _21583 + (_21587 * 1664525u));
                        uint2 _21600 = _39439 ^ (_39439 >> uint2(16u));
                        uint _21602 = _21600.y;
                        uint _21606 = _21600.x + (_21602 * 1664525u);
                        uint2 _39440 = uint2(_21606, _21602 + (_21606 * 1664525u));
                        uint2 _21619 = _39440 ^ (_39440 >> uint2(16u));
                        uint2 _21633 = (uint2(_21528 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _21635 = _21633.y;
                        uint _21639 = _21633.x + (_21635 * 1664525u);
                        uint2 _39441 = uint2(_21639, _21635 + (_21639 * 1664525u));
                        uint2 _21652 = _39441 ^ (_39441 >> uint2(16u));
                        uint _21654 = _21652.y;
                        uint _21658 = _21652.x + (_21654 * 1664525u);
                        uint2 _39442 = uint2(_21658, _21654 + (_21658 * 1664525u));
                        uint2 _21671 = _39442 ^ (_39442 >> uint2(16u));
                        uint2 _21685 = (uint2(_21528 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _21687 = _21685.y;
                        uint _21691 = _21685.x + (_21687 * 1664525u);
                        uint2 _39443 = uint2(_21691, _21687 + (_21691 * 1664525u));
                        uint2 _21704 = _39443 ^ (_39443 >> uint2(16u));
                        uint _21706 = _21704.y;
                        uint _21710 = _21704.x + (_21706 * 1664525u);
                        uint2 _39444 = uint2(_21710, _21706 + (_21710 * 1664525u));
                        uint2 _21723 = _39444 ^ (_39444 >> uint2(16u));
                        uint2 _21737 = (uint2(_21528 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _21739 = _21737.y;
                        uint _21743 = _21737.x + (_21739 * 1664525u);
                        uint2 _39445 = uint2(_21743, _21739 + (_21743 * 1664525u));
                        uint2 _21756 = _39445 ^ (_39445 >> uint2(16u));
                        uint _21758 = _21756.y;
                        uint _21762 = _21756.x + (_21758 * 1664525u);
                        uint2 _39446 = uint2(_21762, _21758 + (_21762 * 1664525u));
                        uint2 _21775 = _39446 ^ (_39446 >> uint2(16u));
                        float _21563 = _21536.x;
                        float2 _19368 = (_5119._m0.xy * 0.800000011920928955078125) + float2(71.0);
                        float2 _21795 = fract(_19368);
                        int2 _21798 = int2(floor(_19368));
                        float2 _21806 = (_21795 * _21795) * (float2(3.0) - (_21795 * 2.0));
                        uint2 _21851 = (uint2(_21798) * uint2(1664525u)) + uint2(1013904223u);
                        uint _21853 = _21851.y;
                        uint _21857 = _21851.x + (_21853 * 1664525u);
                        uint2 _39447 = uint2(_21857, _21853 + (_21857 * 1664525u));
                        uint2 _21870 = _39447 ^ (_39447 >> uint2(16u));
                        uint _21872 = _21870.y;
                        uint _21876 = _21870.x + (_21872 * 1664525u);
                        uint2 _39448 = uint2(_21876, _21872 + (_21876 * 1664525u));
                        uint2 _21889 = _39448 ^ (_39448 >> uint2(16u));
                        uint2 _21903 = (uint2(_21798 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _21905 = _21903.y;
                        uint _21909 = _21903.x + (_21905 * 1664525u);
                        uint2 _39449 = uint2(_21909, _21905 + (_21909 * 1664525u));
                        uint2 _21922 = _39449 ^ (_39449 >> uint2(16u));
                        uint _21924 = _21922.y;
                        uint _21928 = _21922.x + (_21924 * 1664525u);
                        uint2 _39450 = uint2(_21928, _21924 + (_21928 * 1664525u));
                        uint2 _21941 = _39450 ^ (_39450 >> uint2(16u));
                        uint2 _21955 = (uint2(_21798 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _21957 = _21955.y;
                        uint _21961 = _21955.x + (_21957 * 1664525u);
                        uint2 _39451 = uint2(_21961, _21957 + (_21961 * 1664525u));
                        uint2 _21974 = _39451 ^ (_39451 >> uint2(16u));
                        uint _21976 = _21974.y;
                        uint _21980 = _21974.x + (_21976 * 1664525u);
                        uint2 _39452 = uint2(_21980, _21976 + (_21980 * 1664525u));
                        uint2 _21993 = _39452 ^ (_39452 >> uint2(16u));
                        uint2 _22007 = (uint2(_21798 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _22009 = _22007.y;
                        uint _22013 = _22007.x + (_22009 * 1664525u);
                        uint2 _39453 = uint2(_22013, _22009 + (_22013 * 1664525u));
                        uint2 _22026 = _39453 ^ (_39453 >> uint2(16u));
                        uint _22028 = _22026.y;
                        uint _22032 = _22026.x + (_22028 * 1664525u);
                        uint2 _39454 = uint2(_22032, _22028 + (_22032 * 1664525u));
                        uint2 _22045 = _39454 ^ (_39454 >> uint2(16u));
                        float _21833 = _21806.x;
                        float2 _19374 = (_5119._m0.xy * 0.12999999523162841796875) + float2(5.0);
                        float2 _22065 = fract(_19374);
                        int2 _22068 = int2(floor(_19374));
                        float2 _22076 = (_22065 * _22065) * (float2(3.0) - (_22065 * 2.0));
                        uint2 _22121 = (uint2(_22068) * uint2(1664525u)) + uint2(1013904223u);
                        uint _22123 = _22121.y;
                        uint _22127 = _22121.x + (_22123 * 1664525u);
                        uint2 _39455 = uint2(_22127, _22123 + (_22127 * 1664525u));
                        uint2 _22140 = _39455 ^ (_39455 >> uint2(16u));
                        uint _22142 = _22140.y;
                        uint _22146 = _22140.x + (_22142 * 1664525u);
                        uint2 _39456 = uint2(_22146, _22142 + (_22146 * 1664525u));
                        uint2 _22159 = _39456 ^ (_39456 >> uint2(16u));
                        uint2 _22173 = (uint2(_22068 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _22175 = _22173.y;
                        uint _22179 = _22173.x + (_22175 * 1664525u);
                        uint2 _39457 = uint2(_22179, _22175 + (_22179 * 1664525u));
                        uint2 _22192 = _39457 ^ (_39457 >> uint2(16u));
                        uint _22194 = _22192.y;
                        uint _22198 = _22192.x + (_22194 * 1664525u);
                        uint2 _39458 = uint2(_22198, _22194 + (_22198 * 1664525u));
                        uint2 _22211 = _39458 ^ (_39458 >> uint2(16u));
                        uint2 _22225 = (uint2(_22068 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _22227 = _22225.y;
                        uint _22231 = _22225.x + (_22227 * 1664525u);
                        uint2 _39459 = uint2(_22231, _22227 + (_22231 * 1664525u));
                        uint2 _22244 = _39459 ^ (_39459 >> uint2(16u));
                        uint _22246 = _22244.y;
                        uint _22250 = _22244.x + (_22246 * 1664525u);
                        uint2 _39460 = uint2(_22250, _22246 + (_22250 * 1664525u));
                        uint2 _22263 = _39460 ^ (_39460 >> uint2(16u));
                        uint2 _22277 = (uint2(_22068 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _22279 = _22277.y;
                        uint _22283 = _22277.x + (_22279 * 1664525u);
                        uint2 _39461 = uint2(_22283, _22279 + (_22283 * 1664525u));
                        uint2 _22296 = _39461 ^ (_39461 >> uint2(16u));
                        uint _22298 = _22296.y;
                        uint _22302 = _22296.x + (_22298 * 1664525u);
                        uint2 _39462 = uint2(_22302, _22298 + (_22302 * 1664525u));
                        uint2 _22315 = _39462 ^ (_39462 >> uint2(16u));
                        float _22103 = _22076.x;
                        float _19391 = ((((1.0 - smoothstep(0.25, 0.64999997615814208984375, abs(_19336))) * (1.0 - smoothstep(3.400000095367431640625, 3.7999999523162841796875, _19216))) * _19339) * _19221) * (smoothstep(0.449999988079071044921875, 0.699999988079071044921875, mix(mix(float((_21889.x ^ _21889.y) >> 8u) * 5.9604644775390625e-08, float((_21941.x ^ _21941.y) >> 8u) * 5.9604644775390625e-08, _21833), mix(float((_21993.x ^ _21993.y) >> 8u) * 5.9604644775390625e-08, float((_22045.x ^ _22045.y) >> 8u) * 5.9604644775390625e-08, _21833), _21806.y)) * smoothstep(0.300000011920928955078125, 0.60000002384185791015625, mix(mix(float((_22159.x ^ _22159.y) >> 8u) * 5.9604644775390625e-08, float((_22211.x ^ _22211.y) >> 8u) * 5.9604644775390625e-08, _22103), mix(float((_22263.x ^ _22263.y) >> 8u) * 5.9604644775390625e-08, float((_22315.x ^ _22315.y) >> 8u) * 5.9604644775390625e-08, _22103), _22076.y)));
                        float3 _19396 = (_21170 * (0.64999997615814208984375 + (0.699999988079071044921875 * dot(_1246.sample(_1246Smplr, float2(_21218.x, _21218.y / _21194), gradient2d(_21181 * _21232, _21183 * _21232)).xyz, float3(0.333000004291534423828125))))) * (1.0 - (0.12999999523162841796875 * (((fast::max(1.0 - smoothstep(0.0, 0.300000011920928955078125, abs(_19336 + 0.75)), 1.0 - smoothstep(0.0, 0.300000011920928955078125, abs(_19336 - 0.75))) * smoothstep(0.25, 0.64999997615814208984375, mix(mix(float((_21619.x ^ _21619.y) >> 8u) * 5.9604644775390625e-08, float((_21671.x ^ _21671.y) >> 8u) * 5.9604644775390625e-08, _21563), mix(float((_21723.x ^ _21723.y) >> 8u) * 5.9604644775390625e-08, float((_21775.x ^ _21775.y) >> 8u) * 5.9604644775390625e-08, _21563), _21536.y))) * _19339) * _19221)));
                        float3 _19403 = mix(_19396, _19396 * float3(0.7200000286102294921875, 0.800000011920928955078125, 0.5), float3(0.60000002384185791015625 * _19391));
                        float3 _19410 = mix(_19403, _19403 * float3(0.7200000286102294921875, 0.800000011920928955078125, 0.5), float3(_19245 * 0.89999997615814208984375));
                        float _19417 = _19110.x;
                        float _19418 = step(0.0, _19417);
                        float _19421 = step(_19417, 1.0);
                        float _19424 = _19110.y;
                        float _19425 = step(0.0, _19424);
                        float _19429 = step(_19424, 1.0);
                        float _19432 = fast::max(_19221 * 0.949999988079071044921875, _19245 * 0.550000011920928955078125) * (((_19418 * _19421) * _19425) * _19429);
                        float3 _36747;
                        float _36748;
                        if ((floor((float(int2(_1246.get_width(), _1246.get_height()).y) / float(int2(_1246.get_width(), _1246.get_height()).x)) + 0.5) > 2.5) && (_19188 > 0.00999999977648258209228515625))
                        {
                            float _19457 = ((mix(mix(_36739, _36741, _19150), mix(_36743, _36745, _19150), _19160) - 128.0) * 0.25) + (0.300000011920928955078125 * _19201);
                            float _19460 = fast::max(fwidth(_19457), 0.0199999995529651641845703125);
                            float _19485 = ((((smoothstep(-_19460, _19460, _19457) * smoothstep(0.0199999995529651641845703125, 0.25, _19188)) * _19418) * _19421) * _19425) * _19429;
                            float2 _19489 = (_5119._m0.xy * 0.85000002384185791015625) + float2(0.12999999523162841796875);
                            float2 _22331 = dfdx(_19489);
                            float2 _22333 = dfdy(_19489);
                            float2 _22337 = float2(int2(_1246.get_width(), _1246.get_height()));
                            float _22341 = _22337.x;
                            float _22344 = floor((_22337.y / _22341) + 0.5);
                            float _22360 = (0.5 * exp2(log2(fast::max(fast::max(length(_22331), length(_22333)) * _22341, 1.0)))) / _22341;
                            float2 _22368 = fast::clamp(fract(_19489), float2(_22360), float2(1.0 - _22360));
                            float2 _22382 = float2(1.0, 1.0 / _22344);
                            float2 _19499 = (_19254 * 0.23090000450611114501953125) + float2(0.4099999964237213134765625);
                            float2 _22401 = dfdx(_19499);
                            float2 _22403 = dfdy(_19499);
                            float2 _22407 = float2(int2(_1246.get_width(), _1246.get_height()));
                            float _22411 = _22407.x;
                            float _22414 = floor((_22407.y / _22411) + 0.5);
                            float _22430 = (0.5 * exp2(log2(fast::max(fast::max(length(_22401), length(_22403)) * _22411, 1.0)))) / _22411;
                            float2 _22438 = fast::clamp(fract(_19499), float2(_22430), float2(1.0 - _22430));
                            float2 _22452 = float2(1.0, 1.0 / _22414);
                            _36748 = fast::max(_19432 * (1.0 - _19485), _19485 * 0.9700000286102294921875);
                            _36747 = mix(_19410, (_1246.sample(_1246Smplr, float2(_22368.x, (_22368.y + 2.0) / _22344), gradient2d(_22331 * _22382, _22333 * _22382)).xyz * (0.699999988079071044921875 + (0.60000002384185791015625 * dot(_1246.sample(_1246Smplr, float2(_22438.x, (_22438.y + 2.0) / _22414), gradient2d(_22401 * _22452, _22403 * _22452)).xyz, float3(0.333000004291534423828125))))) / fast::max(_1084._m0.xyz, float3(0.0500000007450580596923828125)), float3(_19485));
                        }
                        else
                        {
                            _36748 = _19432;
                            _36747 = _19410;
                        }
                        float _19528 = _19162.w * 63.75;
                        float2 _19532 = (_5119._m0.xy * 0.699999988079071044921875) + float2(83.0);
                        float2 _22475 = fract(_19532);
                        int2 _22478 = int2(floor(_19532));
                        float2 _22486 = (_22475 * _22475) * (float2(3.0) - (_22475 * 2.0));
                        uint2 _22531 = (uint2(_22478) * uint2(1664525u)) + uint2(1013904223u);
                        uint _22533 = _22531.y;
                        uint _22537 = _22531.x + (_22533 * 1664525u);
                        uint2 _39464 = uint2(_22537, _22533 + (_22537 * 1664525u));
                        uint2 _22550 = _39464 ^ (_39464 >> uint2(16u));
                        uint _22552 = _22550.y;
                        uint _22556 = _22550.x + (_22552 * 1664525u);
                        uint2 _39465 = uint2(_22556, _22552 + (_22556 * 1664525u));
                        uint2 _22569 = _39465 ^ (_39465 >> uint2(16u));
                        uint2 _22583 = (uint2(_22478 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _22585 = _22583.y;
                        uint _22589 = _22583.x + (_22585 * 1664525u);
                        uint2 _39466 = uint2(_22589, _22585 + (_22589 * 1664525u));
                        uint2 _22602 = _39466 ^ (_39466 >> uint2(16u));
                        uint _22604 = _22602.y;
                        uint _22608 = _22602.x + (_22604 * 1664525u);
                        uint2 _39467 = uint2(_22608, _22604 + (_22608 * 1664525u));
                        uint2 _22621 = _39467 ^ (_39467 >> uint2(16u));
                        uint2 _22635 = (uint2(_22478 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _22637 = _22635.y;
                        uint _22641 = _22635.x + (_22637 * 1664525u);
                        uint2 _39468 = uint2(_22641, _22637 + (_22641 * 1664525u));
                        uint2 _22654 = _39468 ^ (_39468 >> uint2(16u));
                        uint _22656 = _22654.y;
                        uint _22660 = _22654.x + (_22656 * 1664525u);
                        uint2 _39469 = uint2(_22660, _22656 + (_22660 * 1664525u));
                        uint2 _22673 = _39469 ^ (_39469 >> uint2(16u));
                        uint2 _22687 = (uint2(_22478 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _22689 = _22687.y;
                        uint _22693 = _22687.x + (_22689 * 1664525u);
                        uint2 _39470 = uint2(_22693, _22689 + (_22693 * 1664525u));
                        uint2 _22706 = _39470 ^ (_39470 >> uint2(16u));
                        uint _22708 = _22706.y;
                        uint _22712 = _22706.x + (_22708 * 1664525u);
                        uint2 _39471 = uint2(_22712, _22708 + (_22712 * 1664525u));
                        uint2 _22725 = _39471 ^ (_39471 >> uint2(16u));
                        float _22513 = _22486.x;
                        float _19535 = (mix(mix(float((_22569.x ^ _22569.y) >> 8u) * 5.9604644775390625e-08, float((_22621.x ^ _22621.y) >> 8u) * 5.9604644775390625e-08, _22513), mix(float((_22673.x ^ _22673.y) >> 8u) * 5.9604644775390625e-08, float((_22725.x ^ _22725.y) >> 8u) * 5.9604644775390625e-08, _22513), _22486.y) - 0.5) * 1.60000002384185791015625;
                        float _19546 = (1.0 - smoothstep(1.0 + _19535, 3.0 + _19535, _19528)) * (1.0 - step(60.0, _19528));
                        float3 _19558 = fast::normalize(_5119._m1);
                        float2 _19562 = (_5119._m0.xy * 0.60000002384185791015625) + float2(23.0);
                        float2 _22745 = fract(_19562);
                        int2 _22748 = int2(floor(_19562));
                        float2 _22756 = (_22745 * _22745) * (float2(3.0) - (_22745 * 2.0));
                        uint2 _22801 = (uint2(_22748) * uint2(1664525u)) + uint2(1013904223u);
                        uint _22803 = _22801.y;
                        uint _22807 = _22801.x + (_22803 * 1664525u);
                        uint2 _39472 = uint2(_22807, _22803 + (_22807 * 1664525u));
                        uint2 _22820 = _39472 ^ (_39472 >> uint2(16u));
                        uint _22822 = _22820.y;
                        uint _22826 = _22820.x + (_22822 * 1664525u);
                        uint2 _39473 = uint2(_22826, _22822 + (_22826 * 1664525u));
                        uint2 _22839 = _39473 ^ (_39473 >> uint2(16u));
                        uint2 _22853 = (uint2(_22748 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _22855 = _22853.y;
                        uint _22859 = _22853.x + (_22855 * 1664525u);
                        uint2 _39474 = uint2(_22859, _22855 + (_22859 * 1664525u));
                        uint2 _22872 = _39474 ^ (_39474 >> uint2(16u));
                        uint _22874 = _22872.y;
                        uint _22878 = _22872.x + (_22874 * 1664525u);
                        uint2 _39475 = uint2(_22878, _22874 + (_22878 * 1664525u));
                        uint2 _22891 = _39475 ^ (_39475 >> uint2(16u));
                        uint2 _22905 = (uint2(_22748 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _22907 = _22905.y;
                        uint _22911 = _22905.x + (_22907 * 1664525u);
                        uint2 _39476 = uint2(_22911, _22907 + (_22911 * 1664525u));
                        uint2 _22924 = _39476 ^ (_39476 >> uint2(16u));
                        uint _22926 = _22924.y;
                        uint _22930 = _22924.x + (_22926 * 1664525u);
                        uint2 _39477 = uint2(_22930, _22926 + (_22930 * 1664525u));
                        uint2 _22943 = _39477 ^ (_39477 >> uint2(16u));
                        uint2 _22957 = (uint2(_22748 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _22959 = _22957.y;
                        uint _22963 = _22957.x + (_22959 * 1664525u);
                        uint2 _39478 = uint2(_22963, _22959 + (_22963 * 1664525u));
                        uint2 _22976 = _39478 ^ (_39478 >> uint2(16u));
                        uint _22978 = _22976.y;
                        uint _22982 = _22976.x + (_22978 * 1664525u);
                        uint2 _39479 = uint2(_22982, _22978 + (_22982 * 1664525u));
                        uint2 _22995 = _39479 ^ (_39479 >> uint2(16u));
                        float _22783 = _22756.x;
                        float2 _19569 = (_5119._m0.xy * 2.7000000476837158203125) + float2(5.0);
                        float2 _23015 = fract(_19569);
                        int2 _23018 = int2(floor(_19569));
                        float2 _23026 = (_23015 * _23015) * (float2(3.0) - (_23015 * 2.0));
                        uint2 _23071 = (uint2(_23018) * uint2(1664525u)) + uint2(1013904223u);
                        uint _23073 = _23071.y;
                        uint _23077 = _23071.x + (_23073 * 1664525u);
                        uint2 _39480 = uint2(_23077, _23073 + (_23077 * 1664525u));
                        uint2 _23090 = _39480 ^ (_39480 >> uint2(16u));
                        uint _23092 = _23090.y;
                        uint _23096 = _23090.x + (_23092 * 1664525u);
                        uint2 _39481 = uint2(_23096, _23092 + (_23096 * 1664525u));
                        uint2 _23109 = _39481 ^ (_39481 >> uint2(16u));
                        uint2 _23123 = (uint2(_23018 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _23125 = _23123.y;
                        uint _23129 = _23123.x + (_23125 * 1664525u);
                        uint2 _39482 = uint2(_23129, _23125 + (_23129 * 1664525u));
                        uint2 _23142 = _39482 ^ (_39482 >> uint2(16u));
                        uint _23144 = _23142.y;
                        uint _23148 = _23142.x + (_23144 * 1664525u);
                        uint2 _39483 = uint2(_23148, _23144 + (_23148 * 1664525u));
                        uint2 _23161 = _39483 ^ (_39483 >> uint2(16u));
                        uint2 _23175 = (uint2(_23018 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _23177 = _23175.y;
                        uint _23181 = _23175.x + (_23177 * 1664525u);
                        uint2 _39484 = uint2(_23181, _23177 + (_23181 * 1664525u));
                        uint2 _23194 = _39484 ^ (_39484 >> uint2(16u));
                        uint _23196 = _23194.y;
                        uint _23200 = _23194.x + (_23196 * 1664525u);
                        uint2 _39485 = uint2(_23200, _23196 + (_23200 * 1664525u));
                        uint2 _23213 = _39485 ^ (_39485 >> uint2(16u));
                        uint2 _23227 = (uint2(_23018 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _23229 = _23227.y;
                        uint _23233 = _23227.x + (_23229 * 1664525u);
                        uint2 _39486 = uint2(_23233, _23229 + (_23233 * 1664525u));
                        uint2 _23246 = _39486 ^ (_39486 >> uint2(16u));
                        uint _23248 = _23246.y;
                        uint _23252 = _23246.x + (_23248 * 1664525u);
                        uint2 _39487 = uint2(_23252, _23248 + (_23252 * 1664525u));
                        uint2 _23265 = _39487 ^ (_39487 >> uint2(16u));
                        float _23053 = _23026.x;
                        float2 _19577 = (_5119._m0.xy * 9.0) + float2(71.0);
                        float2 _23285 = fract(_19577);
                        int2 _23288 = int2(floor(_19577));
                        float2 _23296 = (_23285 * _23285) * (float2(3.0) - (_23285 * 2.0));
                        uint2 _23341 = (uint2(_23288) * uint2(1664525u)) + uint2(1013904223u);
                        uint _23343 = _23341.y;
                        uint _23347 = _23341.x + (_23343 * 1664525u);
                        uint2 _39488 = uint2(_23347, _23343 + (_23347 * 1664525u));
                        uint2 _23360 = _39488 ^ (_39488 >> uint2(16u));
                        uint _23362 = _23360.y;
                        uint _23366 = _23360.x + (_23362 * 1664525u);
                        uint2 _39489 = uint2(_23366, _23362 + (_23366 * 1664525u));
                        uint2 _23379 = _39489 ^ (_39489 >> uint2(16u));
                        uint2 _23393 = (uint2(_23288 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _23395 = _23393.y;
                        uint _23399 = _23393.x + (_23395 * 1664525u);
                        uint2 _39490 = uint2(_23399, _23395 + (_23399 * 1664525u));
                        uint2 _23412 = _39490 ^ (_39490 >> uint2(16u));
                        uint _23414 = _23412.y;
                        uint _23418 = _23412.x + (_23414 * 1664525u);
                        uint2 _39491 = uint2(_23418, _23414 + (_23418 * 1664525u));
                        uint2 _23431 = _39491 ^ (_39491 >> uint2(16u));
                        uint2 _23445 = (uint2(_23288 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _23447 = _23445.y;
                        uint _23451 = _23445.x + (_23447 * 1664525u);
                        uint2 _39492 = uint2(_23451, _23447 + (_23451 * 1664525u));
                        uint2 _23464 = _39492 ^ (_39492 >> uint2(16u));
                        uint _23466 = _23464.y;
                        uint _23470 = _23464.x + (_23466 * 1664525u);
                        uint2 _39493 = uint2(_23470, _23466 + (_23470 * 1664525u));
                        uint2 _23483 = _39493 ^ (_39493 >> uint2(16u));
                        uint2 _23497 = (uint2(_23288 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _23499 = _23497.y;
                        uint _23503 = _23497.x + (_23499 * 1664525u);
                        uint2 _39494 = uint2(_23503, _23499 + (_23503 * 1664525u));
                        uint2 _23516 = _39494 ^ (_39494 >> uint2(16u));
                        uint _23518 = _23516.y;
                        uint _23522 = _23516.x + (_23518 * 1664525u);
                        uint2 _39495 = uint2(_23522, _23518 + (_23522 * 1664525u));
                        uint2 _23535 = _39495 ^ (_39495 >> uint2(16u));
                        float _23323 = _23296.x;
                        float _19581 = (((mix(mix(float((_22839.x ^ _22839.y) >> 8u) * 5.9604644775390625e-08, float((_22891.x ^ _22891.y) >> 8u) * 5.9604644775390625e-08, _22783), mix(float((_22943.x ^ _22943.y) >> 8u) * 5.9604644775390625e-08, float((_22995.x ^ _22995.y) >> 8u) * 5.9604644775390625e-08, _22783), _22756.y) - 0.5) * 0.0500000007450580596923828125) + ((mix(mix(float((_23109.x ^ _23109.y) >> 8u) * 5.9604644775390625e-08, float((_23161.x ^ _23161.y) >> 8u) * 5.9604644775390625e-08, _23053), mix(float((_23213.x ^ _23213.y) >> 8u) * 5.9604644775390625e-08, float((_23265.x ^ _23265.y) >> 8u) * 5.9604644775390625e-08, _23053), _23026.y) - 0.5) * 0.039999999105930328369140625)) + ((mix(mix(float((_23379.x ^ _23379.y) >> 8u) * 5.9604644775390625e-08, float((_23431.x ^ _23431.y) >> 8u) * 5.9604644775390625e-08, _23323), mix(float((_23483.x ^ _23483.y) >> 8u) * 5.9604644775390625e-08, float((_23535.x ^ _23535.y) >> 8u) * 5.9604644775390625e-08, _23323), _23296.y) - 0.5) * 0.02999999932944774627685546875);
                        float _19584 = _19558.z;
                        float _19587 = smoothstep(0.819999992847442626953125, 0.699999988079071044921875, _19584 + fast::clamp(_19581, -0.0350000001490116119384765625, 0.0350000001490116119384765625));
                        float2 _19591 = powr(abs(_19558.xy), float2(4.0));
                        float2 _19600 = _19591 / float2((_19591.x + _19591.y) + 9.9999997473787516355514526367188e-05);
                        float _19606 = _19600.x;
                        float _19607 = mix(_5119._m0.y, _5119._m0.x, _19606);
                        float2 _19618 = float2(_5119._m0.xz);
                        float2 _19619 = _19618 * 0.20000000298023223876953125;
                        float2 _23551 = dfdx(_19619);
                        float2 _23553 = dfdy(_19619);
                        float2 _23557 = float2(int2(_1246.get_width(), _1246.get_height()));
                        float _23561 = _23557.x;
                        float _23564 = floor((_23557.y / _23561) + 0.5);
                        float _23580 = (0.5 * exp2(log2(fast::max(fast::max(length(_23551), length(_23553)) * _23561, 1.0)))) / _23561;
                        float2 _23588 = fast::clamp(fract(_19619), float2(_23580), float2(1.0 - _23580));
                        float2 _23602 = float2(1.0, 1.0 / _23564);
                        float2 _19625 = float2(_5119._m0.yz);
                        float2 _19626 = _19625 * 0.20000000298023223876953125;
                        float2 _23621 = dfdx(_19626);
                        float2 _23623 = dfdy(_19626);
                        float2 _23627 = float2(int2(_1246.get_width(), _1246.get_height()));
                        float _23631 = _23627.x;
                        float _23634 = floor((_23627.y / _23631) + 0.5);
                        float _23650 = (0.5 * exp2(log2(fast::max(fast::max(length(_23621), length(_23623)) * _23631, 1.0)))) / _23631;
                        float2 _23658 = fast::clamp(fract(_19626), float2(_23650), float2(1.0 - _23650));
                        float2 _23672 = float2(1.0, 1.0 / _23634);
                        float3 _19630 = float3(_19606);
                        float2 _19633 = _5119._m0.xy * 0.20000000298023223876953125;
                        float2 _23691 = dfdx(_19633);
                        float2 _23693 = dfdy(_19633);
                        float2 _23697 = float2(int2(_1246.get_width(), _1246.get_height()));
                        float _23701 = _23697.x;
                        float _23704 = floor((_23697.y / _23701) + 0.5);
                        float _23720 = (0.5 * exp2(log2(fast::max(fast::max(length(_23691), length(_23693)) * _23701, 1.0)))) / _23701;
                        float2 _23728 = fast::clamp(fract(_19633), float2(_23720), float2(1.0 - _23720));
                        float2 _23742 = float2(1.0, 1.0 / _23704);
                        float3 _19636 = float3(smoothstep(0.5, 0.800000011920928955078125, _19584));
                        float2 _19645 = (_19618 * 0.0430000014603137969970703125) + float2(0.37000000476837158203125);
                        float2 _23761 = dfdx(_19645);
                        float2 _23763 = dfdy(_19645);
                        float2 _23767 = float2(int2(_1246.get_width(), _1246.get_height()));
                        float _23771 = _23767.x;
                        float _23774 = floor((_23767.y / _23771) + 0.5);
                        float _23790 = (0.5 * exp2(log2(fast::max(fast::max(length(_23761), length(_23763)) * _23771, 1.0)))) / _23771;
                        float2 _23798 = fast::clamp(fract(_19645), float2(_23790), float2(1.0 - _23790));
                        float2 _23812 = float2(1.0, 1.0 / _23774);
                        float2 _19654 = (_19625 * 0.0430000014603137969970703125) + float2(0.37000000476837158203125);
                        float2 _23831 = dfdx(_19654);
                        float2 _23833 = dfdy(_19654);
                        float2 _23837 = float2(int2(_1246.get_width(), _1246.get_height()));
                        float _23841 = _23837.x;
                        float _23844 = floor((_23837.y / _23841) + 0.5);
                        float _23860 = (0.5 * exp2(log2(fast::max(fast::max(length(_23831), length(_23833)) * _23841, 1.0)))) / _23841;
                        float2 _23868 = fast::clamp(fract(_19654), float2(_23860), float2(1.0 - _23860));
                        float2 _23882 = float2(1.0, 1.0 / _23844);
                        float2 _19663 = (_5119._m0.xy * 0.0430000014603137969970703125) + float2(0.37000000476837158203125);
                        float2 _23901 = dfdx(_19663);
                        float2 _23903 = dfdy(_19663);
                        float2 _23907 = float2(int2(_1246.get_width(), _1246.get_height()));
                        float _23911 = _23907.x;
                        float _23914 = floor((_23907.y / _23911) + 0.5);
                        float _23930 = (0.5 * exp2(log2(fast::max(fast::max(length(_23901), length(_23903)) * _23911, 1.0)))) / _23911;
                        float2 _23938 = fast::clamp(fract(_19663), float2(_23930), float2(1.0 - _23930));
                        float2 _23952 = float2(1.0, 1.0 / _23914);
                        float2 _19671 = (_5119._m0.xy * 0.3499999940395355224609375) + float2(61.0);
                        float2 _23975 = fract(_19671);
                        int2 _23978 = int2(floor(_19671));
                        float2 _23986 = (_23975 * _23975) * (float2(3.0) - (_23975 * 2.0));
                        uint2 _24031 = (uint2(_23978) * uint2(1664525u)) + uint2(1013904223u);
                        uint _24033 = _24031.y;
                        uint _24037 = _24031.x + (_24033 * 1664525u);
                        uint2 _39496 = uint2(_24037, _24033 + (_24037 * 1664525u));
                        uint2 _24050 = _39496 ^ (_39496 >> uint2(16u));
                        uint _24052 = _24050.y;
                        uint _24056 = _24050.x + (_24052 * 1664525u);
                        uint2 _39497 = uint2(_24056, _24052 + (_24056 * 1664525u));
                        uint2 _24069 = _39497 ^ (_39497 >> uint2(16u));
                        uint2 _24083 = (uint2(_23978 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _24085 = _24083.y;
                        uint _24089 = _24083.x + (_24085 * 1664525u);
                        uint2 _39498 = uint2(_24089, _24085 + (_24089 * 1664525u));
                        uint2 _24102 = _39498 ^ (_39498 >> uint2(16u));
                        uint _24104 = _24102.y;
                        uint _24108 = _24102.x + (_24104 * 1664525u);
                        uint2 _39499 = uint2(_24108, _24104 + (_24108 * 1664525u));
                        uint2 _24121 = _39499 ^ (_39499 >> uint2(16u));
                        uint2 _24135 = (uint2(_23978 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _24137 = _24135.y;
                        uint _24141 = _24135.x + (_24137 * 1664525u);
                        uint2 _39500 = uint2(_24141, _24137 + (_24141 * 1664525u));
                        uint2 _24154 = _39500 ^ (_39500 >> uint2(16u));
                        uint _24156 = _24154.y;
                        uint _24160 = _24154.x + (_24156 * 1664525u);
                        uint2 _39501 = uint2(_24160, _24156 + (_24160 * 1664525u));
                        uint2 _24173 = _39501 ^ (_39501 >> uint2(16u));
                        uint2 _24187 = (uint2(_23978 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _24189 = _24187.y;
                        uint _24193 = _24187.x + (_24189 * 1664525u);
                        uint2 _39502 = uint2(_24193, _24189 + (_24193 * 1664525u));
                        uint2 _24206 = _39502 ^ (_39502 >> uint2(16u));
                        uint _24208 = _24206.y;
                        uint _24212 = _24206.x + (_24208 * 1664525u);
                        uint2 _39503 = uint2(_24212, _24208 + (_24212 * 1664525u));
                        uint2 _24225 = _39503 ^ (_39503 >> uint2(16u));
                        float _24013 = _23986.x;
                        float2 _19684 = (float2(_5119._m0.x + _5119._m0.y, _5119._m0.z) * 0.89999997615814208984375) + float2(37.0);
                        float2 _24245 = fract(_19684);
                        int2 _24248 = int2(floor(_19684));
                        float2 _24256 = (_24245 * _24245) * (float2(3.0) - (_24245 * 2.0));
                        uint2 _24301 = (uint2(_24248) * uint2(1664525u)) + uint2(1013904223u);
                        uint _24303 = _24301.y;
                        uint _24307 = _24301.x + (_24303 * 1664525u);
                        uint2 _39504 = uint2(_24307, _24303 + (_24307 * 1664525u));
                        uint2 _24320 = _39504 ^ (_39504 >> uint2(16u));
                        uint _24322 = _24320.y;
                        uint _24326 = _24320.x + (_24322 * 1664525u);
                        uint2 _39505 = uint2(_24326, _24322 + (_24326 * 1664525u));
                        uint2 _24339 = _39505 ^ (_39505 >> uint2(16u));
                        uint2 _24353 = (uint2(_24248 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _24355 = _24353.y;
                        uint _24359 = _24353.x + (_24355 * 1664525u);
                        uint2 _39506 = uint2(_24359, _24355 + (_24359 * 1664525u));
                        uint2 _24372 = _39506 ^ (_39506 >> uint2(16u));
                        uint _24374 = _24372.y;
                        uint _24378 = _24372.x + (_24374 * 1664525u);
                        uint2 _39507 = uint2(_24378, _24374 + (_24378 * 1664525u));
                        uint2 _24391 = _39507 ^ (_39507 >> uint2(16u));
                        uint2 _24405 = (uint2(_24248 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _24407 = _24405.y;
                        uint _24411 = _24405.x + (_24407 * 1664525u);
                        uint2 _39508 = uint2(_24411, _24407 + (_24411 * 1664525u));
                        uint2 _24424 = _39508 ^ (_39508 >> uint2(16u));
                        uint _24426 = _24424.y;
                        uint _24430 = _24424.x + (_24426 * 1664525u);
                        uint2 _39509 = uint2(_24430, _24426 + (_24430 * 1664525u));
                        uint2 _24443 = _39509 ^ (_39509 >> uint2(16u));
                        uint2 _24457 = (uint2(_24248 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _24459 = _24457.y;
                        uint _24463 = _24457.x + (_24459 * 1664525u);
                        uint2 _39510 = uint2(_24463, _24459 + (_24463 * 1664525u));
                        uint2 _24476 = _39510 ^ (_39510 >> uint2(16u));
                        uint _24478 = _24476.y;
                        uint _24482 = _24476.x + (_24478 * 1664525u);
                        uint2 _39511 = uint2(_24482, _24478 + (_24482 * 1664525u));
                        uint2 _24495 = _39511 ^ (_39511 >> uint2(16u));
                        float _24283 = _24256.x;
                        float2 _19707 = float2(_19607 * 0.17000000178813934326171875, _5119._m0.z * 0.0500000007450580596923828125) + float2(13.0);
                        float2 _24515 = fract(_19707);
                        int2 _24518 = int2(floor(_19707));
                        float2 _24526 = (_24515 * _24515) * (float2(3.0) - (_24515 * 2.0));
                        uint2 _24571 = (uint2(_24518) * uint2(1664525u)) + uint2(1013904223u);
                        uint _24573 = _24571.y;
                        uint _24577 = _24571.x + (_24573 * 1664525u);
                        uint2 _39512 = uint2(_24577, _24573 + (_24577 * 1664525u));
                        uint2 _24590 = _39512 ^ (_39512 >> uint2(16u));
                        uint _24592 = _24590.y;
                        uint _24596 = _24590.x + (_24592 * 1664525u);
                        uint2 _39513 = uint2(_24596, _24592 + (_24596 * 1664525u));
                        uint2 _24609 = _39513 ^ (_39513 >> uint2(16u));
                        uint2 _24623 = (uint2(_24518 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _24625 = _24623.y;
                        uint _24629 = _24623.x + (_24625 * 1664525u);
                        uint2 _39514 = uint2(_24629, _24625 + (_24629 * 1664525u));
                        uint2 _24642 = _39514 ^ (_39514 >> uint2(16u));
                        uint _24644 = _24642.y;
                        uint _24648 = _24642.x + (_24644 * 1664525u);
                        uint2 _39515 = uint2(_24648, _24644 + (_24648 * 1664525u));
                        uint2 _24661 = _39515 ^ (_39515 >> uint2(16u));
                        uint2 _24675 = (uint2(_24518 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _24677 = _24675.y;
                        uint _24681 = _24675.x + (_24677 * 1664525u);
                        uint2 _39516 = uint2(_24681, _24677 + (_24681 * 1664525u));
                        uint2 _24694 = _39516 ^ (_39516 >> uint2(16u));
                        uint _24696 = _24694.y;
                        uint _24700 = _24694.x + (_24696 * 1664525u);
                        uint2 _39517 = uint2(_24700, _24696 + (_24700 * 1664525u));
                        uint2 _24713 = _39517 ^ (_39517 >> uint2(16u));
                        uint2 _24727 = (uint2(_24518 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _24729 = _24727.y;
                        uint _24733 = _24727.x + (_24729 * 1664525u);
                        uint2 _39518 = uint2(_24733, _24729 + (_24733 * 1664525u));
                        uint2 _24746 = _39518 ^ (_39518 >> uint2(16u));
                        uint _24748 = _24746.y;
                        uint _24752 = _24746.x + (_24748 * 1664525u);
                        uint2 _39519 = uint2(_24752, _24748 + (_24752 * 1664525u));
                        uint2 _24765 = _39519 ^ (_39519 >> uint2(16u));
                        float _24553 = _24526.x;
                        float2 _19718 = float2(_19607 * 0.300000011920928955078125, 3.0);
                        float2 _24785 = fract(_19718);
                        int2 _24788 = int2(floor(_19718));
                        float2 _24796 = (_24785 * _24785) * (float2(3.0) - (_24785 * 2.0));
                        uint2 _24841 = (uint2(_24788) * uint2(1664525u)) + uint2(1013904223u);
                        uint _24843 = _24841.y;
                        uint _24847 = _24841.x + (_24843 * 1664525u);
                        uint2 _39520 = uint2(_24847, _24843 + (_24847 * 1664525u));
                        uint2 _24860 = _39520 ^ (_39520 >> uint2(16u));
                        uint _24862 = _24860.y;
                        uint _24866 = _24860.x + (_24862 * 1664525u);
                        uint2 _39521 = uint2(_24866, _24862 + (_24866 * 1664525u));
                        uint2 _24879 = _39521 ^ (_39521 >> uint2(16u));
                        uint2 _24893 = (uint2(_24788 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _24895 = _24893.y;
                        uint _24899 = _24893.x + (_24895 * 1664525u);
                        uint2 _39522 = uint2(_24899, _24895 + (_24899 * 1664525u));
                        uint2 _24912 = _39522 ^ (_39522 >> uint2(16u));
                        uint _24914 = _24912.y;
                        uint _24918 = _24912.x + (_24914 * 1664525u);
                        uint2 _39523 = uint2(_24918, _24914 + (_24918 * 1664525u));
                        uint2 _24931 = _39523 ^ (_39523 >> uint2(16u));
                        uint2 _24945 = (uint2(_24788 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _24947 = _24945.y;
                        uint _24951 = _24945.x + (_24947 * 1664525u);
                        uint2 _39524 = uint2(_24951, _24947 + (_24951 * 1664525u));
                        uint2 _24964 = _39524 ^ (_39524 >> uint2(16u));
                        uint _24966 = _24964.y;
                        uint _24970 = _24964.x + (_24966 * 1664525u);
                        uint2 _39525 = uint2(_24970, _24966 + (_24970 * 1664525u));
                        uint2 _24983 = _39525 ^ (_39525 >> uint2(16u));
                        uint2 _24997 = (uint2(_24788 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _24999 = _24997.y;
                        uint _25003 = _24997.x + (_24999 * 1664525u);
                        uint2 _39526 = uint2(_25003, _24999 + (_25003 * 1664525u));
                        uint2 _25016 = _39526 ^ (_39526 >> uint2(16u));
                        uint _25018 = _25016.y;
                        uint _25022 = _25016.x + (_25018 * 1664525u);
                        uint2 _39527 = uint2(_25022, _25018 + (_25022 * 1664525u));
                        uint2 _25035 = _39527 ^ (_39527 >> uint2(16u));
                        float _24823 = _24796.x;
                        float _19722 = fract(((_5119._m0.z * 0.20000000298023223876953125) + (2.0 * mix(mix(float((_24609.x ^ _24609.y) >> 8u) * 5.9604644775390625e-08, float((_24661.x ^ _24661.y) >> 8u) * 5.9604644775390625e-08, _24553), mix(float((_24713.x ^ _24713.y) >> 8u) * 5.9604644775390625e-08, float((_24765.x ^ _24765.y) >> 8u) * 5.9604644775390625e-08, _24553), _24526.y))) + (0.5 * mix(mix(float((_24879.x ^ _24879.y) >> 8u) * 5.9604644775390625e-08, float((_24931.x ^ _24931.y) >> 8u) * 5.9604644775390625e-08, _24823), mix(float((_24983.x ^ _24983.y) >> 8u) * 5.9604644775390625e-08, float((_25035.x ^ _25035.y) >> 8u) * 5.9604644775390625e-08, _24823), _24796.y)));
                        float2 _19731 = float2(_19607 * 0.3300000131130218505859375, _5119._m0.z * 0.2700000107288360595703125) + float2(29.0);
                        float2 _25055 = fract(_19731);
                        int2 _25058 = int2(floor(_19731));
                        float2 _25066 = (_25055 * _25055) * (float2(3.0) - (_25055 * 2.0));
                        uint2 _25111 = (uint2(_25058) * uint2(1664525u)) + uint2(1013904223u);
                        uint _25113 = _25111.y;
                        uint _25117 = _25111.x + (_25113 * 1664525u);
                        uint2 _39528 = uint2(_25117, _25113 + (_25117 * 1664525u));
                        uint2 _25130 = _39528 ^ (_39528 >> uint2(16u));
                        uint _25132 = _25130.y;
                        uint _25136 = _25130.x + (_25132 * 1664525u);
                        uint2 _39529 = uint2(_25136, _25132 + (_25136 * 1664525u));
                        uint2 _25149 = _39529 ^ (_39529 >> uint2(16u));
                        uint2 _25163 = (uint2(_25058 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _25165 = _25163.y;
                        uint _25169 = _25163.x + (_25165 * 1664525u);
                        uint2 _39530 = uint2(_25169, _25165 + (_25169 * 1664525u));
                        uint2 _25182 = _39530 ^ (_39530 >> uint2(16u));
                        uint _25184 = _25182.y;
                        uint _25188 = _25182.x + (_25184 * 1664525u);
                        uint2 _39531 = uint2(_25188, _25184 + (_25188 * 1664525u));
                        uint2 _25201 = _39531 ^ (_39531 >> uint2(16u));
                        uint2 _25215 = (uint2(_25058 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _25217 = _25215.y;
                        uint _25221 = _25215.x + (_25217 * 1664525u);
                        uint2 _39532 = uint2(_25221, _25217 + (_25221 * 1664525u));
                        uint2 _25234 = _39532 ^ (_39532 >> uint2(16u));
                        uint _25236 = _25234.y;
                        uint _25240 = _25234.x + (_25236 * 1664525u);
                        uint2 _39533 = uint2(_25240, _25236 + (_25240 * 1664525u));
                        uint2 _25253 = _39533 ^ (_39533 >> uint2(16u));
                        uint2 _25267 = (uint2(_25058 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _25269 = _25267.y;
                        uint _25273 = _25267.x + (_25269 * 1664525u);
                        uint2 _39534 = uint2(_25273, _25269 + (_25273 * 1664525u));
                        uint2 _25286 = _39534 ^ (_39534 >> uint2(16u));
                        uint _25288 = _25286.y;
                        uint _25292 = _25286.x + (_25288 * 1664525u);
                        uint2 _39535 = uint2(_25292, _25288 + (_25292 * 1664525u));
                        uint2 _25305 = _39535 ^ (_39535 >> uint2(16u));
                        float _25093 = _25066.x;
                        float2 _19759 = float2((_19607 * 0.800000011920928955078125) + (0.300000011920928955078125 * _5119._m0.z), _5119._m0.z * 0.3499999940395355224609375) + float2(91.0);
                        float2 _25325 = fract(_19759);
                        int2 _25328 = int2(floor(_19759));
                        float2 _25336 = (_25325 * _25325) * (float2(3.0) - (_25325 * 2.0));
                        uint2 _25381 = (uint2(_25328) * uint2(1664525u)) + uint2(1013904223u);
                        uint _25383 = _25381.y;
                        uint _25387 = _25381.x + (_25383 * 1664525u);
                        uint2 _39536 = uint2(_25387, _25383 + (_25387 * 1664525u));
                        uint2 _25400 = _39536 ^ (_39536 >> uint2(16u));
                        uint _25402 = _25400.y;
                        uint _25406 = _25400.x + (_25402 * 1664525u);
                        uint2 _39537 = uint2(_25406, _25402 + (_25406 * 1664525u));
                        uint2 _25419 = _39537 ^ (_39537 >> uint2(16u));
                        uint2 _25433 = (uint2(_25328 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _25435 = _25433.y;
                        uint _25439 = _25433.x + (_25435 * 1664525u);
                        uint2 _39538 = uint2(_25439, _25435 + (_25439 * 1664525u));
                        uint2 _25452 = _39538 ^ (_39538 >> uint2(16u));
                        uint _25454 = _25452.y;
                        uint _25458 = _25452.x + (_25454 * 1664525u);
                        uint2 _39539 = uint2(_25458, _25454 + (_25458 * 1664525u));
                        uint2 _25471 = _39539 ^ (_39539 >> uint2(16u));
                        uint2 _25485 = (uint2(_25328 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _25487 = _25485.y;
                        uint _25491 = _25485.x + (_25487 * 1664525u);
                        uint2 _39540 = uint2(_25491, _25487 + (_25491 * 1664525u));
                        uint2 _25504 = _39540 ^ (_39540 >> uint2(16u));
                        uint _25506 = _25504.y;
                        uint _25510 = _25504.x + (_25506 * 1664525u);
                        uint2 _39541 = uint2(_25510, _25506 + (_25510 * 1664525u));
                        uint2 _25523 = _39541 ^ (_39541 >> uint2(16u));
                        uint2 _25537 = (uint2(_25328 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _25539 = _25537.y;
                        uint _25543 = _25537.x + (_25539 * 1664525u);
                        uint2 _39542 = uint2(_25543, _25539 + (_25543 * 1664525u));
                        uint2 _25556 = _39542 ^ (_39542 >> uint2(16u));
                        uint _25558 = _25556.y;
                        uint _25562 = _25556.x + (_25558 * 1664525u);
                        uint2 _39543 = uint2(_25562, _25558 + (_25562 * 1664525u));
                        uint2 _25575 = _39543 ^ (_39543 >> uint2(16u));
                        float _25363 = _25336.x;
                        float2 _19773 = float2(_19607 * 2.099999904632568359375, _5119._m0.z * 1.2999999523162841796875) + float2(47.0);
                        float2 _25595 = fract(_19773);
                        int2 _25598 = int2(floor(_19773));
                        float2 _25606 = (_25595 * _25595) * (float2(3.0) - (_25595 * 2.0));
                        uint2 _25651 = (uint2(_25598) * uint2(1664525u)) + uint2(1013904223u);
                        uint _25653 = _25651.y;
                        uint _25657 = _25651.x + (_25653 * 1664525u);
                        uint2 _39544 = uint2(_25657, _25653 + (_25657 * 1664525u));
                        uint2 _25670 = _39544 ^ (_39544 >> uint2(16u));
                        uint _25672 = _25670.y;
                        uint _25676 = _25670.x + (_25672 * 1664525u);
                        uint2 _39545 = uint2(_25676, _25672 + (_25676 * 1664525u));
                        uint2 _25689 = _39545 ^ (_39545 >> uint2(16u));
                        uint2 _25703 = (uint2(_25598 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _25705 = _25703.y;
                        uint _25709 = _25703.x + (_25705 * 1664525u);
                        uint2 _39546 = uint2(_25709, _25705 + (_25709 * 1664525u));
                        uint2 _25722 = _39546 ^ (_39546 >> uint2(16u));
                        uint _25724 = _25722.y;
                        uint _25728 = _25722.x + (_25724 * 1664525u);
                        uint2 _39547 = uint2(_25728, _25724 + (_25728 * 1664525u));
                        uint2 _25741 = _39547 ^ (_39547 >> uint2(16u));
                        uint2 _25755 = (uint2(_25598 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _25757 = _25755.y;
                        uint _25761 = _25755.x + (_25757 * 1664525u);
                        uint2 _39548 = uint2(_25761, _25757 + (_25761 * 1664525u));
                        uint2 _25774 = _39548 ^ (_39548 >> uint2(16u));
                        uint _25776 = _25774.y;
                        uint _25780 = _25774.x + (_25776 * 1664525u);
                        uint2 _39549 = uint2(_25780, _25776 + (_25780 * 1664525u));
                        uint2 _25793 = _39549 ^ (_39549 >> uint2(16u));
                        uint2 _25807 = (uint2(_25598 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _25809 = _25807.y;
                        uint _25813 = _25807.x + (_25809 * 1664525u);
                        uint2 _39550 = uint2(_25813, _25809 + (_25813 * 1664525u));
                        uint2 _25826 = _39550 ^ (_39550 >> uint2(16u));
                        uint _25828 = _25826.y;
                        uint _25832 = _25826.x + (_25828 * 1664525u);
                        uint2 _39551 = uint2(_25832, _25828 + (_25832 * 1664525u));
                        uint2 _25845 = _39551 ^ (_39551 >> uint2(16u));
                        float _25633 = _25606.x;
                        float3 _19783 = ((float3(0.62000000476837158203125, 0.569999992847442626953125, 0.5) * (0.300000011920928955078125 + (1.5 * dot(mix(mix(_1246.sample(_1246Smplr, float2(_23588.x, (_23588.y + 1.0) / _23564), gradient2d(_23551 * _23602, _23553 * _23602)).xyz, _1246.sample(_1246Smplr, float2(_23658.x, (_23658.y + 1.0) / _23634), gradient2d(_23621 * _23672, _23623 * _23672)).xyz, _19630), _1246.sample(_1246Smplr, float2(_23728.x, (_23728.y + 1.0) / _23704), gradient2d(_23691 * _23742, _23693 * _23742)).xyz, _19636), float3(0.333000004291534423828125))))) * (0.64999997615814208984375 + (0.699999988079071044921875 * dot(mix(mix(_1246.sample(_1246Smplr, float2(_23798.x, (_23798.y + 1.0) / _23774), gradient2d(_23761 * _23812, _23763 * _23812)).xyz, _1246.sample(_1246Smplr, float2(_23868.x, (_23868.y + 1.0) / _23844), gradient2d(_23831 * _23882, _23833 * _23882)).xyz, _19630), _1246.sample(_1246Smplr, float2(_23938.x, (_23938.y + 1.0) / _23914), gradient2d(_23901 * _23952, _23903 * _23952)).xyz, _19636), float3(0.333000004291534423828125))))) * (1.0 - (0.5 * ((((smoothstep(0.0, 0.0500000007450580596923828125, _19722) * (1.0 - smoothstep(0.0500000007450580596923828125, 0.119999997317790985107421875, _19722))) * 0.550000011920928955078125) + (smoothstep(0.89999997615814208984375, 1.0, _19722) * 0.4000000059604644775390625)) * smoothstep(0.4000000059604644775390625, 0.62000000476837158203125, mix(mix(float((_25149.x ^ _25149.y) >> 8u) * 5.9604644775390625e-08, float((_25201.x ^ _25201.y) >> 8u) * 5.9604644775390625e-08, _25093), mix(float((_25253.x ^ _25253.y) >> 8u) * 5.9604644775390625e-08, float((_25305.x ^ _25305.y) >> 8u) * 5.9604644775390625e-08, _25093), _25066.y)))));
                        float _19788 = 0.550000011920928955078125 * fast::max(1.0 - smoothstep(0.0, 0.01200000010430812835693359375, abs(mix(mix(float((_25419.x ^ _25419.y) >> 8u) * 5.9604644775390625e-08, float((_25471.x ^ _25471.y) >> 8u) * 5.9604644775390625e-08, _25363), mix(float((_25523.x ^ _25523.y) >> 8u) * 5.9604644775390625e-08, float((_25575.x ^ _25575.y) >> 8u) * 5.9604644775390625e-08, _25363), _25336.y) - 0.5)), 0.60000002384185791015625 * (1.0 - smoothstep(0.0, 0.017999999225139617919921875, abs(mix(mix(float((_25689.x ^ _25689.y) >> 8u) * 5.9604644775390625e-08, float((_25741.x ^ _25741.y) >> 8u) * 5.9604644775390625e-08, _25633), mix(float((_25793.x ^ _25793.y) >> 8u) * 5.9604644775390625e-08, float((_25845.x ^ _25845.y) >> 8u) * 5.9604644775390625e-08, _25633), _25606.y) - 0.5))));
                        float _19793 = 0.4000000059604644775390625 * ((0.60000002384185791015625 * mix(mix(float((_24069.x ^ _24069.y) >> 8u) * 5.9604644775390625e-08, float((_24121.x ^ _24121.y) >> 8u) * 5.9604644775390625e-08, _24013), mix(float((_24173.x ^ _24173.y) >> 8u) * 5.9604644775390625e-08, float((_24225.x ^ _24225.y) >> 8u) * 5.9604644775390625e-08, _24013), _23986.y)) + (0.4000000059604644775390625 * mix(mix(float((_24339.x ^ _24339.y) >> 8u) * 5.9604644775390625e-08, float((_24391.x ^ _24391.y) >> 8u) * 5.9604644775390625e-08, _24283), mix(float((_24443.x ^ _24443.y) >> 8u) * 5.9604644775390625e-08, float((_24495.x ^ _24495.y) >> 8u) * 5.9604644775390625e-08, _24283), _24256.y)));
                        float _19810 = fast::max(fast::max(_36748, _19546 * 0.4000000059604644775390625), smoothstep(0.0500000007450580596923828125, 0.5, _19587));
                        if ((_19810 * _5119._m8.w) < 0.0040000001899898052215576171875)
                        {
                            out.m_5151 = float4(0.0);
                            break;
                        }
                        _36753 = float4(mix(mix(_36747, _21170 * float3(0.300000011920928955078125, 0.2700000107288360595703125, 0.189999997615814208984375), float3(_19546)), ((_19783 * (1.0 - _19788)) * (0.800000011920928955078125 + _19793)) / fast::max(_1084._m0.xyz, float3(0.0500000007450580596923828125)), float3(_19587)), _19810);
                    }
                    else
                    {
                        float4 _36731;
                        do
                        {
                            if ((_1084._m14 & 2048) == 2048)
                            {
                                _36731 = mix(_1246.sample(_1246Smplr, _36730), _1250.sample(_1250Smplr, _36730), float4(_1084._m21));
                                break;
                            }
                            _36731 = _1246.sample(_1246Smplr, _36730);
                            break;
                        } while(false);
                        _36753 = _36731;
                    }
                    _36752 = _36753;
                }
                _36751 = _36752;
            }
            float4 _5719 = _36751 * _5119._m8;
            float4 _36756;
            if (_383._m26 == 2)
            {
                float3 _36754;
                do
                {
                    int3 _25936 = clamp(int3(floor(((_5119._m0 - _383._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_383._m5._m3.xyz) - int3(1));
                    int _25963 = (((((_25936.z * int(_383._m5._m3.y)) + _25936.y) * int(_383._m5._m3.x)) + _25936.x) * 2) + 1;
                    if (_1436._m0[_25963] < 3)
                    {
                        _36754 = float3(0.0, 0.20000000298023223876953125, 1.0);
                        break;
                    }
                    else
                    {
                        if (_1436._m0[_25963] < 6)
                        {
                            _36754 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                            break;
                        }
                        else
                        {
                            if (_1436._m0[_25963] < 9)
                            {
                                _36754 = float3(1.0, 0.60000002384185791015625, 0.0);
                                break;
                            }
                        }
                    }
                    _36754 = float3(1.0, 0.100000001490116119384765625, 0.0);
                    break;
                } while(false);
                float3 _25885 = _36754 * (0.5 + dot(_5719.xyz, float3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625)));
                float4 _36354 = _5719;
                _36354.x = _25885.x;
                _36354.y = _25885.y;
                _36354.z = _25885.z;
                _36756 = _36354;
            }
            else
            {
                _36756 = _5719;
            }
            out.m_5151 = _36756;
            if ((_1084._m14 & 65536) == 65536)
            {
                float _25982 = _5376 - _383._m17;
                float _25984 = fast::clamp(_25982 * 0.0078125, 0.0, 1.0);
                float3 _37290;
                float3 _37291;
                float3 _37296;
                if (_25984 < 1.0)
                {
                    float4 _37217;
                    float3 _37218;
                    if ((_1084._m14 & 131072) == 131072)
                    {
                        _37218 = fast::normalize(_5119._m3);
                        _37217 = float4(_36756.xyz, powr(1.0 + _1084._m11, 4.0));
                    }
                    else
                    {
                        float3 _26116 = float3(_36719, 1.0);
                        float4 _26117 = _1060.sample(_1060Smplr, _26116.xy, uint(rint(_26116.z)));
                        float3 _26127 = float3(_1084._m9, _1084._m9, 1.0);
                        float3 _26152 = float3(_36719, 2.0);
                        float4 _26153 = _1060.sample(_1060Smplr, _26152.xy, uint(rint(_26152.z)));
                        float3 _26158 = _26153.xyz * _1084._m10;
                        float4 _36360;
                        _36360.x = _26158.x;
                        _36360.y = _26158.y;
                        _36360.z = _26158.z;
                        float2 _26185;
                        _26185.x = _1060.calculate_clamped_lod(_1060Smplr, _36719);
                        _26185.y = _1060.calculate_unclamped_lod(_1060Smplr, _36719);
                        float _26207 = powr(1.0 + (_1084._m11 * _26153.w), 4.0);
                        float4 _37216;
                        if ((_1084._m7 & 65536) != int(0u))
                        {
                            float3 _26225 = _36360.xyz * powr((_26207 + 8.0) / (powr(1.0 + _1084._m11, 4.0) + 8.0), 0.4545454680919647216796875);
                            float4 _36367;
                            _36367.x = _26225.x;
                            _36367.y = _26225.y;
                            _36367.z = _26225.z;
                            _37216 = _36367;
                        }
                        else
                        {
                            _37216 = _36360;
                        }
                        float4 _36373 = _37216;
                        _36373.w = _26207 * fast::min(1.0 / (1.0 + (_26207 * ((1.0 / fast::clamp(length(((_1060.sample(_1060Smplr, _26116.xy, uint(rint(_26116.z)), level(0.0)).xyz * 2.0) - float3(1.0)) * _26127), 0.0, 1.0)) - 1.0))), 1.0 / (1.0 + (_26207 * ((1.0 / fast::clamp(length(((_1060.sample(_1060Smplr, _26116.xy, uint(rint(_26116.z)), level(fast::max(1.0, _26185.x))).xyz * 2.0) - float3(1.0)) * _26127), 0.0, 1.0)) - 1.0))));
                        _37218 = fast::normalize(float3x3(_5119._m4, _5119._m5, _5119._m3) * (((_26117.xyz * 2.0) - float3(1.0)) * _26127));
                        _37217 = _36373;
                    }
                    float3 _26284 = powr(fast::max(_37217.xyz, float3(0.0)), float3(2.2000000476837158203125));
                    float4 _36375;
                    _36375.x = _26284.x;
                    _36375.y = _26284.y;
                    _36375.z = _26284.z;
                    float _26292 = fract(sin(dot(_5119._m0, float3(12.98980045318603515625, 78.233001708984375, 45.16400146484375))) * 43758.546875) * 6.28318500518798828125;
                    float _25996 = sin(_26292);
                    float _25998 = cos(_26292);
                    float3 _26407 = fast::normalize(_5119._m1);
                    float _26428 = 0.5 * _26407.z;
                    float4 _26466 = _1525.sample(_1525Smplr, _5119._m7);
                    float4 _26473 = _1525.sample(_1525Smplr, _5119._m7);
                    float _26438 = fast::max(0.25, _26466.y) * (1.0 - (_26473.x * _383._m16));
                    float3 _37221;
                    _37221 = float3(0.0);
                    for (int _37220 = 0; _37220 < _383._m27; )
                    {
                        float3 _26526 = (_383._m29[_37220]._m1.xyz * _383._m29[_37220]._m1.w) * _383._m13;
                        _37221 += (powr(fast::max(mix(float3(dot(_26526, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _26526, float3(_383._m14)), float3(0.0)), float3(2.2000000476837158203125)) * fast::max(_383._m29[_37220]._m0.z, 0.0));
                        _37220++;
                        continue;
                    }
                    float3 _26461 = (powr(fast::max((powr(float3(2.0) + _955.sample(_955Smplr, _26407, level(6.0)).xyz, float3(2.0)) * float3(_383._m12)) * _26438, float3(0.0)), float3(2.2000000476837158203125)) * mix(0.5, 1.0, 0.5 + _26428)) + (((_37221 * float3(0.1500000059604644775390625, 0.1599999964237213134765625, 0.0900000035762786865234375)) * powr(fast::max(float3(_26438), float3(0.0)), float3(2.2000000476837158203125))) * (0.5 - _26428));
                    float3 _37233;
                    float3 _37236;
                    if (_383._m23 == 0)
                    {
                        int3 _26567 = clamp(int3(floor(((_5119._m0 - _383._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_383._m5._m3.xyz) - int3(1));
                        int _26588 = ((((_26567.z * int(_383._m5._m3.y)) + _26567.y) * int(_383._m5._m3.x)) + _26567.x) * 2;
                        int _26594 = _26588 + 1;
                        float3 _37234;
                        float3 _37237;
                        _37237 = float3(0.0);
                        _37234 = float3(0.0);
                        float3 _37990;
                        float3 _37991;
                        for (int _37222 = 0; _37222 < _1436._m0[_26594]; _37237 = _37991, _37234 = _37990, _37222++)
                        {
                            int _26337 = _1436._m0[_26588] + _37222;
                            do
                            {
                                float3 _26634 = _4249._m1[_1453._m0[_26337]]._m0.xyz - _5119._m0;
                                float _26643 = fast::clamp(1.0 - (length(_26634) / _4249._m1[_1453._m0[_26337]]._m0.w), 0.0, 1.0);
                                if (_26643 <= 0.0)
                                {
                                    _37991 = _37237;
                                    _37990 = _37234;
                                    break;
                                }
                                float3 _26657 = fast::normalize(_383._m2 * float4(_26634, 0.0)).xyz;
                                bool _26668 = _1084._m14 != 0;
                                float _26672 = dot(_26657, _37218);
                                float _37806;
                                if ((((_1084._m7 & 112) != int(0u)) || ((_1084._m7 & 8) != int(0u))) || _26668)
                                {
                                    _37806 = abs(_26672);
                                }
                                else
                                {
                                    _37806 = fast::max(0.0, _26672);
                                }
                                if ((_26643 * _37806) <= 0.0)
                                {
                                    _37991 = _37237;
                                    _37990 = _37234;
                                    break;
                                }
                                float3 _26764 = (_4249._m1[_1453._m0[_26337]]._m1.xyz * _4249._m1[_1453._m0[_26337]]._m1.w) * _383._m13;
                                float3 _26777 = powr(fast::max(mix(float3(dot(_26764, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _26764, float3(_383._m14)) * _26643, float3(0.0)), float3(2.2000000476837158203125));
                                float _37864;
                                do
                                {
                                    if (_4249._m1[_1453._m0[_26337]]._m2.x < 0.0)
                                    {
                                        _37864 = 1.0;
                                        break;
                                    }
                                    float2 _26840 = float2(int2(_3433.get_width(), _3433.get_height()));
                                    float2 _26847 = _4249._m1[_1453._m0[_26337]]._m2 / _26840;
                                    float3 _26857 = _5119._m0 - _4249._m1[_1453._m0[_26337]]._m0.xyz;
                                    float _26869 = ((_4249._m1[_1453._m0[_26337]]._m0.w * 3.0) * (length(_26857) / _4249._m1[_1453._m0[_26337]]._m0.w)) * 0.004999999888241291046142578125;
                                    float3 _26891 = (_5119._m0 + ((_5119._m1 * _26869) * (1.0 - fast::max(dot(_5119._m1, fast::normalize(-_26857)), 0.0)))) - _4249._m1[_1453._m0[_26337]]._m0.xyz;
                                    float _26897 = length(_26891) / _4249._m1[_1453._m0[_26337]]._m0.w;
                                    float3 _27028 = abs(_26891);
                                    float _27030 = _27028.x;
                                    float _27032 = _27028.y;
                                    bool _27033 = _27030 >= _27032;
                                    bool _27041;
                                    if (_27033)
                                    {
                                        _27041 = _27030 >= _27028.z;
                                    }
                                    else
                                    {
                                        _27041 = _27033;
                                    }
                                    int _37809;
                                    if (_27041)
                                    {
                                        _37809 = (_26891.x > 0.0) ? 0 : 1;
                                    }
                                    else
                                    {
                                        bool _27067 = _27032 >= _27030;
                                        bool _27075;
                                        if (_27067)
                                        {
                                            _27075 = _27032 >= _27028.z;
                                        }
                                        else
                                        {
                                            _27075 = _27067;
                                        }
                                        int _37811;
                                        if (_27075)
                                        {
                                            _37811 = (_26891.y > 0.0) ? 2 : 3;
                                        }
                                        else
                                        {
                                            _37811 = (_26891.z > 0.0) ? 4 : 5;
                                        }
                                        _37809 = _37811;
                                    }
                                    float3 _37814;
                                    float3 _37819;
                                    if (_37809 == 0)
                                    {
                                        _37819 = float3(0.0, -1.0, 0.0);
                                        _37814 = float3(0.0, 0.0, -1.0);
                                    }
                                    else
                                    {
                                        float3 _37815;
                                        float3 _37820;
                                        if (_37809 == 1)
                                        {
                                            _37820 = float3(0.0, -1.0, 0.0);
                                            _37815 = float3(0.0, 0.0, 1.0);
                                        }
                                        else
                                        {
                                            float3 _37816;
                                            float3 _37821;
                                            if (_37809 == 2)
                                            {
                                                _37821 = float3(0.0, 0.0, 1.0);
                                                _37816 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                bool _27139 = _37809 == 3;
                                                float3 _37817;
                                                if (_27139)
                                                {
                                                    _37817 = float3(1.0, 0.0, 0.0);
                                                }
                                                else
                                                {
                                                    _37817 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_37809 == 4));
                                                }
                                                _37821 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_27139));
                                                _37816 = _37817;
                                            }
                                            _37820 = _37821;
                                            _37815 = _37816;
                                        }
                                        _37819 = _37820;
                                        _37814 = _37815;
                                    }
                                    float2 _26909 = float2(0.5) / _26840;
                                    float2 _26912 = _26847 + _26909;
                                    float2 _26918 = (_26847 + float2(0.03125)) - _26909;
                                    float _26925 = _26643 * fast::clamp(1.0 - (_5376 * 0.00048828125), 0.0, 1.0);
                                    int _37824;
                                    if (_26925 > 0.300000011920928955078125)
                                    {
                                        _37824 = 1;
                                    }
                                    else
                                    {
                                        _37824 = (_26925 > 0.100000001490116119384765625) ? 2 : 4;
                                    }
                                    int _26938 = max(1, (_383._m18 / _37824));
                                    float _37826;
                                    _37826 = 0.0;
                                    float _27012;
                                    for (int _37825 = 0; _37825 < _26938; _37826 = _27012, _37825++)
                                    {
                                        float3 _26984 = _26891 + (((_37814 * ((_25998 * _3698[_37825].x) - (_25996 * _3698[_37825].y))) - (_37819 * ((_25996 * _3698[_37825].x) + (_25998 * _3698[_37825].y)))) * _26869);
                                        float3 _27156 = abs(_26984);
                                        float _27158 = _27156.x;
                                        float _27160 = _27156.y;
                                        bool _27161 = _27158 >= _27160;
                                        bool _27169;
                                        if (_27161)
                                        {
                                            _27169 = _27158 >= _27156.z;
                                        }
                                        else
                                        {
                                            _27169 = _27161;
                                        }
                                        float _37827;
                                        float _37832;
                                        float _37837;
                                        int _37842;
                                        if (_27169)
                                        {
                                            bool _27175 = _26984.x > 0.0;
                                            float _37828;
                                            if (_27175)
                                            {
                                                _37828 = -_26984.z;
                                            }
                                            else
                                            {
                                                _37828 = _26984.z;
                                            }
                                            _37842 = _27175 ? 0 : 1;
                                            _37837 = _27158;
                                            _37832 = -_26984.y;
                                            _37827 = _37828;
                                        }
                                        else
                                        {
                                            bool _27195 = _27160 >= _27158;
                                            bool _27203;
                                            if (_27195)
                                            {
                                                _27203 = _27160 >= _27156.z;
                                            }
                                            else
                                            {
                                                _27203 = _27195;
                                            }
                                            float _37829;
                                            float _37834;
                                            float _37839;
                                            int _37844;
                                            if (_27203)
                                            {
                                                bool _27209 = _26984.y > 0.0;
                                                float _37835;
                                                if (_27209)
                                                {
                                                    _37835 = _26984.z;
                                                }
                                                else
                                                {
                                                    _37835 = -_26984.z;
                                                }
                                                _37844 = _27209 ? 2 : 3;
                                                _37839 = _27160;
                                                _37834 = _37835;
                                                _37829 = _26984.x;
                                            }
                                            else
                                            {
                                                bool _27227 = _26984.z > 0.0;
                                                float _37831;
                                                if (_27227)
                                                {
                                                    _37831 = _26984.x;
                                                }
                                                else
                                                {
                                                    _37831 = -_26984.x;
                                                }
                                                _37844 = _27227 ? 4 : 5;
                                                _37839 = _27156.z;
                                                _37834 = -_26984.y;
                                                _37829 = _37831;
                                            }
                                            _37842 = _37844;
                                            _37837 = _37839;
                                            _37832 = _37834;
                                            _37827 = _37829;
                                        }
                                        float2 _27252 = (float2(_37827, _37832) / float2(2.0 * _37837)) + float2(0.5);
                                        _27252.y = 1.0 - _27252.y;
                                        float3 _27008 = float3(fast::clamp(_26847 + (_27252 * float2(0.03125)), _26912, _26918), _26897);
                                        float _37847;
                                        do
                                        {
                                            if (_37842 == 0)
                                            {
                                                _37847 = _3433.sample_compare(_3433Smplr, _27008.xy, _26897);
                                                break;
                                            }
                                            else
                                            {
                                                if (_37842 == 1)
                                                {
                                                    _37847 = _3444.sample_compare(_3444Smplr, _27008.xy, _26897);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_37842 == 2)
                                                    {
                                                        _37847 = _3455.sample_compare(_3455Smplr, _27008.xy, _26897);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_37842 == 3)
                                                        {
                                                            _37847 = _3466.sample_compare(_3466Smplr, _27008.xy, _26897);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            if (_37842 == 4)
                                                            {
                                                                _37847 = _3477.sample_compare(_3477Smplr, _27008.xy, _26897);
                                                                break;
                                                            }
                                                            else
                                                            {
                                                                _37847 = _3484.sample_compare(_3484Smplr, _27008.xy, _26897);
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
                                        _27012 = _37826 + _37847;
                                    }
                                    _37864 = _37826 / float(_26938);
                                    break;
                                } while(false);
                                if (_37864 <= 0.0)
                                {
                                    _37991 = _37237;
                                    _37990 = _37234;
                                    break;
                                }
                                bool _26705 = !_26668;
                                bool _26711;
                                if (_26705)
                                {
                                    _26711 = _383._m19 != 0;
                                }
                                else
                                {
                                    _26711 = _26705;
                                }
                                float _37977;
                                if (_26711)
                                {
                                    float _37944;
                                    do
                                    {
                                        float3 _27346 = fast::normalize(float3(dot(_26657, _5119._m4), dot(_26657, _5119._m5), dot(_26657, _5119._m3)));
                                        float2 _27359 = ((_27346.xy / float2(fast::max(_27346.z, 0.100000001490116119384765625))) * _5958) * _5958;
                                        float _27365 = length(_27359) / exp2(_5381.y);
                                        float _27467 = fast::clamp((_27365 - 0.5) * 0.666666686534881591796875, 0.0, 1.0);
                                        if (_27467 <= 0.0)
                                        {
                                            _37944 = 1.0;
                                            break;
                                        }
                                        float3 _27474 = float3(_36719, 1.0);
                                        float4 _27476 = _1060.sample(_1060Smplr, _27474.xy, uint(rint(_27474.z)), level(_5381.y));
                                        float _27477 = _27476.w;
                                        float _27378 = 1.0 - _27477;
                                        float _27381 = _27467 * _27378;
                                        float _27398 = fast::clamp(ceil(((_27365 * _27381) * 2.0) * _383._m21), 1.0, 16.0 * _383._m21);
                                        float3 _27415 = float3((_27359 * _27381) * (float2(1.0) / float2(int3(_1060.get_width(), _1060.get_height(), _1060.get_array_size()).xy)), _27378) / float3(_27398);
                                        float _37939;
                                        float3 _37942;
                                        _37942 = float3(_36719, _27477);
                                        _37939 = 0.0;
                                        int _37938 = 0;
                                        for (;;)
                                        {
                                            bool _27427 = _37938 < int(_27398);
                                            bool _27433;
                                            if (_27427)
                                            {
                                                _27433 = (_37939 * 32.0) < 1.0;
                                            }
                                            else
                                            {
                                                _27433 = _27427;
                                            }
                                            if (_27433)
                                            {
                                                float3 _27437 = _37942 + _27415;
                                                float3 _27484 = float3(_27437.xy, 1.0);
                                                _37942 = _27437;
                                                _37939 = fast::max(_37939, _1060.sample(_1060Smplr, _27484.xy, uint(rint(_27484.z)), level(_5381.y)).w - _27437.z);
                                                _37938++;
                                                continue;
                                            }
                                            else
                                            {
                                                break;
                                            }
                                        }
                                        _37944 = fast::clamp(1.0 - (_37939 * 32.0), 0.0, 1.0);
                                        break;
                                    } while(false);
                                    float _26718 = _37864 * _37944;
                                    if (_26718 <= 0.0)
                                    {
                                        _37991 = _37237;
                                        _37990 = _37234;
                                        break;
                                    }
                                    _37977 = _26718;
                                }
                                else
                                {
                                    _37977 = _37864;
                                }
                                _37991 = _37237 + ((_26777 * _37806) * _37977);
                                _37990 = _37234 + (((_26777 * _37977) * _36375.xyz) * powr(fast::max(0.0, dot(fast::normalize(_26657 + _5372), _37218)), _37217.w));
                                break;
                            } while(false);
                        }
                        _37236 = _37237;
                        _37233 = _37234;
                    }
                    else
                    {
                        _37236 = float3(0.0);
                        _37233 = float3(0.0);
                    }
                    float3 _37232;
                    float3 _37235;
                    _37235 = _37236;
                    _37232 = _37233;
                    spvUnsafeArray<uint4, 4> _26305;
                    float3 _38980;
                    float3 _38981;
                    for (int _37223 = 0; _37223 < _4279._m0; _37235 = _38981, _37232 = _38980, _37223++)
                    {
                        _26305[0] = _4286._m1[0u];
                        _26305[1] = _4286._m1[1u];
                        _26305[2] = _4286._m1[2u];
                        _26305[3] = _4286._m1[3u];
                        if ((_26305[_37223 >> 7][(_37223 >> 5) & 3] & (1u << uint(_37223 & 31))) != 0u)
                        {
                            float3 _37773;
                            float3 _37774;
                            do
                            {
                                float3 _27560 = _4279._m1[_37223]._m0.xyz - _5119._m0;
                                float _27569 = fast::clamp(1.0 - (length(_27560) / _4279._m1[_37223]._m0.w), 0.0, 1.0);
                                if (_27569 <= 0.0)
                                {
                                    _37774 = _37235;
                                    _37773 = _37232;
                                    break;
                                }
                                float3 _27583 = fast::normalize(_383._m2 * float4(_27560, 0.0)).xyz;
                                bool _27594 = _1084._m14 != 0;
                                float _27598 = dot(_27583, _37218);
                                float _37589;
                                if ((((_1084._m7 & 112) != int(0u)) || ((_1084._m7 & 8) != int(0u))) || _27594)
                                {
                                    _37589 = abs(_27598);
                                }
                                else
                                {
                                    _37589 = fast::max(0.0, _27598);
                                }
                                if ((_27569 * _37589) <= 0.0)
                                {
                                    _37774 = _37235;
                                    _37773 = _37232;
                                    break;
                                }
                                float3 _27690 = (_4279._m1[_37223]._m1.xyz * _4279._m1[_37223]._m1.w) * _383._m13;
                                float3 _27703 = powr(fast::max(mix(float3(dot(_27690, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _27690, float3(_383._m14)) * _27569, float3(0.0)), float3(2.2000000476837158203125));
                                float _37647;
                                do
                                {
                                    if (_4279._m1[_37223]._m2.x < 0.0)
                                    {
                                        _37647 = 1.0;
                                        break;
                                    }
                                    float2 _27766 = float2(int2(_3433.get_width(), _3433.get_height()));
                                    float2 _27773 = _4279._m1[_37223]._m2 / _27766;
                                    float3 _27783 = _5119._m0 - _4279._m1[_37223]._m0.xyz;
                                    float _27795 = ((_4279._m1[_37223]._m0.w * 3.0) * (length(_27783) / _4279._m1[_37223]._m0.w)) * 0.004999999888241291046142578125;
                                    float3 _27817 = (_5119._m0 + ((_5119._m1 * _27795) * (1.0 - fast::max(dot(_5119._m1, fast::normalize(-_27783)), 0.0)))) - _4279._m1[_37223]._m0.xyz;
                                    float _27823 = length(_27817) / _4279._m1[_37223]._m0.w;
                                    float3 _27954 = abs(_27817);
                                    float _27956 = _27954.x;
                                    float _27958 = _27954.y;
                                    bool _27959 = _27956 >= _27958;
                                    bool _27967;
                                    if (_27959)
                                    {
                                        _27967 = _27956 >= _27954.z;
                                    }
                                    else
                                    {
                                        _27967 = _27959;
                                    }
                                    int _37592;
                                    if (_27967)
                                    {
                                        _37592 = (_27817.x > 0.0) ? 0 : 1;
                                    }
                                    else
                                    {
                                        bool _27993 = _27958 >= _27956;
                                        bool _28001;
                                        if (_27993)
                                        {
                                            _28001 = _27958 >= _27954.z;
                                        }
                                        else
                                        {
                                            _28001 = _27993;
                                        }
                                        int _37594;
                                        if (_28001)
                                        {
                                            _37594 = (_27817.y > 0.0) ? 2 : 3;
                                        }
                                        else
                                        {
                                            _37594 = (_27817.z > 0.0) ? 4 : 5;
                                        }
                                        _37592 = _37594;
                                    }
                                    float3 _37597;
                                    float3 _37602;
                                    if (_37592 == 0)
                                    {
                                        _37602 = float3(0.0, -1.0, 0.0);
                                        _37597 = float3(0.0, 0.0, -1.0);
                                    }
                                    else
                                    {
                                        float3 _37598;
                                        float3 _37603;
                                        if (_37592 == 1)
                                        {
                                            _37603 = float3(0.0, -1.0, 0.0);
                                            _37598 = float3(0.0, 0.0, 1.0);
                                        }
                                        else
                                        {
                                            float3 _37599;
                                            float3 _37604;
                                            if (_37592 == 2)
                                            {
                                                _37604 = float3(0.0, 0.0, 1.0);
                                                _37599 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                bool _28065 = _37592 == 3;
                                                float3 _37600;
                                                if (_28065)
                                                {
                                                    _37600 = float3(1.0, 0.0, 0.0);
                                                }
                                                else
                                                {
                                                    _37600 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_37592 == 4));
                                                }
                                                _37604 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_28065));
                                                _37599 = _37600;
                                            }
                                            _37603 = _37604;
                                            _37598 = _37599;
                                        }
                                        _37602 = _37603;
                                        _37597 = _37598;
                                    }
                                    float2 _27835 = float2(0.5) / _27766;
                                    float2 _27838 = _27773 + _27835;
                                    float2 _27844 = (_27773 + float2(0.03125)) - _27835;
                                    float _27851 = _27569 * fast::clamp(1.0 - (_5376 * 0.00048828125), 0.0, 1.0);
                                    int _37607;
                                    if (_27851 > 0.300000011920928955078125)
                                    {
                                        _37607 = 1;
                                    }
                                    else
                                    {
                                        _37607 = (_27851 > 0.100000001490116119384765625) ? 2 : 4;
                                    }
                                    int _27864 = max(1, (_383._m18 / _37607));
                                    float _37609;
                                    _37609 = 0.0;
                                    float _27938;
                                    for (int _37608 = 0; _37608 < _27864; _37609 = _27938, _37608++)
                                    {
                                        float3 _27910 = _27817 + (((_37597 * ((_25998 * _3698[_37608].x) - (_25996 * _3698[_37608].y))) - (_37602 * ((_25996 * _3698[_37608].x) + (_25998 * _3698[_37608].y)))) * _27795);
                                        float3 _28082 = abs(_27910);
                                        float _28084 = _28082.x;
                                        float _28086 = _28082.y;
                                        bool _28087 = _28084 >= _28086;
                                        bool _28095;
                                        if (_28087)
                                        {
                                            _28095 = _28084 >= _28082.z;
                                        }
                                        else
                                        {
                                            _28095 = _28087;
                                        }
                                        float _37610;
                                        float _37615;
                                        float _37620;
                                        int _37625;
                                        if (_28095)
                                        {
                                            bool _28101 = _27910.x > 0.0;
                                            float _37611;
                                            if (_28101)
                                            {
                                                _37611 = -_27910.z;
                                            }
                                            else
                                            {
                                                _37611 = _27910.z;
                                            }
                                            _37625 = _28101 ? 0 : 1;
                                            _37620 = _28084;
                                            _37615 = -_27910.y;
                                            _37610 = _37611;
                                        }
                                        else
                                        {
                                            bool _28121 = _28086 >= _28084;
                                            bool _28129;
                                            if (_28121)
                                            {
                                                _28129 = _28086 >= _28082.z;
                                            }
                                            else
                                            {
                                                _28129 = _28121;
                                            }
                                            float _37612;
                                            float _37617;
                                            float _37622;
                                            int _37627;
                                            if (_28129)
                                            {
                                                bool _28135 = _27910.y > 0.0;
                                                float _37618;
                                                if (_28135)
                                                {
                                                    _37618 = _27910.z;
                                                }
                                                else
                                                {
                                                    _37618 = -_27910.z;
                                                }
                                                _37627 = _28135 ? 2 : 3;
                                                _37622 = _28086;
                                                _37617 = _37618;
                                                _37612 = _27910.x;
                                            }
                                            else
                                            {
                                                bool _28153 = _27910.z > 0.0;
                                                float _37614;
                                                if (_28153)
                                                {
                                                    _37614 = _27910.x;
                                                }
                                                else
                                                {
                                                    _37614 = -_27910.x;
                                                }
                                                _37627 = _28153 ? 4 : 5;
                                                _37622 = _28082.z;
                                                _37617 = -_27910.y;
                                                _37612 = _37614;
                                            }
                                            _37625 = _37627;
                                            _37620 = _37622;
                                            _37615 = _37617;
                                            _37610 = _37612;
                                        }
                                        float2 _28178 = (float2(_37610, _37615) / float2(2.0 * _37620)) + float2(0.5);
                                        _28178.y = 1.0 - _28178.y;
                                        float3 _27934 = float3(fast::clamp(_27773 + (_28178 * float2(0.03125)), _27838, _27844), _27823);
                                        float _37630;
                                        do
                                        {
                                            if (_37625 == 0)
                                            {
                                                _37630 = _3433.sample_compare(_3433Smplr, _27934.xy, _27823);
                                                break;
                                            }
                                            else
                                            {
                                                if (_37625 == 1)
                                                {
                                                    _37630 = _3444.sample_compare(_3444Smplr, _27934.xy, _27823);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_37625 == 2)
                                                    {
                                                        _37630 = _3455.sample_compare(_3455Smplr, _27934.xy, _27823);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_37625 == 3)
                                                        {
                                                            _37630 = _3466.sample_compare(_3466Smplr, _27934.xy, _27823);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            if (_37625 == 4)
                                                            {
                                                                _37630 = _3477.sample_compare(_3477Smplr, _27934.xy, _27823);
                                                                break;
                                                            }
                                                            else
                                                            {
                                                                _37630 = _3484.sample_compare(_3484Smplr, _27934.xy, _27823);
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
                                        _27938 = _37609 + _37630;
                                    }
                                    _37647 = _37609 / float(_27864);
                                    break;
                                } while(false);
                                if (_37647 <= 0.0)
                                {
                                    _37774 = _37235;
                                    _37773 = _37232;
                                    break;
                                }
                                bool _27631 = !_27594;
                                bool _27637;
                                if (_27631)
                                {
                                    _27637 = _383._m19 != 0;
                                }
                                else
                                {
                                    _27637 = _27631;
                                }
                                float _37760;
                                if (_27637)
                                {
                                    float _37727;
                                    do
                                    {
                                        float3 _28272 = fast::normalize(float3(dot(_27583, _5119._m4), dot(_27583, _5119._m5), dot(_27583, _5119._m3)));
                                        float2 _28285 = ((_28272.xy / float2(fast::max(_28272.z, 0.100000001490116119384765625))) * _5958) * _5958;
                                        float _28291 = length(_28285) / exp2(_5381.y);
                                        float _28393 = fast::clamp((_28291 - 0.5) * 0.666666686534881591796875, 0.0, 1.0);
                                        if (_28393 <= 0.0)
                                        {
                                            _37727 = 1.0;
                                            break;
                                        }
                                        float3 _28400 = float3(_36719, 1.0);
                                        float4 _28402 = _1060.sample(_1060Smplr, _28400.xy, uint(rint(_28400.z)), level(_5381.y));
                                        float _28403 = _28402.w;
                                        float _28304 = 1.0 - _28403;
                                        float _28307 = _28393 * _28304;
                                        float _28324 = fast::clamp(ceil(((_28291 * _28307) * 2.0) * _383._m21), 1.0, 16.0 * _383._m21);
                                        float3 _28341 = float3((_28285 * _28307) * (float2(1.0) / float2(int3(_1060.get_width(), _1060.get_height(), _1060.get_array_size()).xy)), _28304) / float3(_28324);
                                        float _37722;
                                        float3 _37725;
                                        _37725 = float3(_36719, _28403);
                                        _37722 = 0.0;
                                        int _37721 = 0;
                                        for (;;)
                                        {
                                            bool _28353 = _37721 < int(_28324);
                                            bool _28359;
                                            if (_28353)
                                            {
                                                _28359 = (_37722 * 32.0) < 1.0;
                                            }
                                            else
                                            {
                                                _28359 = _28353;
                                            }
                                            if (_28359)
                                            {
                                                float3 _28363 = _37725 + _28341;
                                                float3 _28410 = float3(_28363.xy, 1.0);
                                                _37725 = _28363;
                                                _37722 = fast::max(_37722, _1060.sample(_1060Smplr, _28410.xy, uint(rint(_28410.z)), level(_5381.y)).w - _28363.z);
                                                _37721++;
                                                continue;
                                            }
                                            else
                                            {
                                                break;
                                            }
                                        }
                                        _37727 = fast::clamp(1.0 - (_37722 * 32.0), 0.0, 1.0);
                                        break;
                                    } while(false);
                                    float _27644 = _37647 * _37727;
                                    if (_27644 <= 0.0)
                                    {
                                        _37774 = _37235;
                                        _37773 = _37232;
                                        break;
                                    }
                                    _37760 = _27644;
                                }
                                else
                                {
                                    _37760 = _37647;
                                }
                                _37774 = _37235 + ((_27703 * _37589) * _37760);
                                _37773 = _37232 + (((_27703 * _37760) * _36375.xyz) * powr(fast::max(0.0, dot(fast::normalize(_27583 + _5372), _37218)), _37217.w));
                                break;
                            } while(false);
                            _38981 = _37774;
                            _38980 = _37773;
                        }
                        else
                        {
                            _38981 = _37235;
                            _38980 = _37232;
                        }
                    }
                    float3 _37286;
                    do
                    {
                        float4 _28533 = _1510.sample(_1510Smplr, _5119._m7);
                        float3 _28541 = ((_28533.xyz * 2.0) - float3(1.0)) * _383._m15;
                        float _28459 = length(_28541);
                        if (_28459 == 0.0)
                        {
                            _37286 = _37235;
                            break;
                        }
                        float _28485 = _28459 * ((dot(_5119._m3, fast::normalize(float3x3(_383._m2[0].xyz, _383._m2[1].xyz, _383._m2[2].xyz) * _28541)) < (-0.25)) ? 0.25 : 1.0);
                        if (_28485 == 0.0)
                        {
                            _37286 = _37235;
                            break;
                        }
                        float3 _28501 = (_5119._m0 * 0.0500000007450580596923828125) + float3(float(_383._m11) * 0.0005000000237487256526947021484375);
                        float3 _28556 = floor(_28501);
                        float3 _28559 = _28501 - _28556;
                        float3 _28567 = (_28559 * _28559) * (float3(3.0) - (_28559 * 2.0));
                        float3 _28641 = fract(_28556 * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _28650 = _28641 + float3(dot(_28641, _28641.yxz + float3(19.1900005340576171875)));
                        float _28652 = _28650.x;
                        float _28654 = _28650.y;
                        float _28657 = _28650.z;
                        float3 _28684 = fract((_28556 + float3(1.0, 0.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _28693 = _28684 + float3(dot(_28684, _28684.yxz + float3(19.1900005340576171875)));
                        float _28695 = _28693.x;
                        float _28697 = _28693.y;
                        float _28700 = _28693.z;
                        float _28581 = _28567.x;
                        float3 _28727 = fract((_28556 + float3(0.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _28736 = _28727 + float3(dot(_28727, _28727.yxz + float3(19.1900005340576171875)));
                        float _28738 = _28736.x;
                        float _28740 = _28736.y;
                        float _28743 = _28736.z;
                        float3 _28770 = fract((_28556 + float3(1.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _28779 = _28770 + float3(dot(_28770, _28770.yxz + float3(19.1900005340576171875)));
                        float _28781 = _28779.x;
                        float _28783 = _28779.y;
                        float _28786 = _28779.z;
                        float _28599 = _28567.z;
                        float3 _28813 = fract((_28556 + float3(0.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _28822 = _28813 + float3(dot(_28813, _28813.yxz + float3(19.1900005340576171875)));
                        float _28824 = _28822.x;
                        float _28826 = _28822.y;
                        float _28829 = _28822.z;
                        float3 _28856 = fract((_28556 + float3(1.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _28865 = _28856 + float3(dot(_28856, _28856.yxz + float3(19.1900005340576171875)));
                        float _28867 = _28865.x;
                        float _28869 = _28865.y;
                        float _28872 = _28865.z;
                        float3 _28899 = fract((_28556 + float3(0.0, 1.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _28908 = _28899 + float3(dot(_28899, _28899.yxz + float3(19.1900005340576171875)));
                        float _28910 = _28908.x;
                        float _28912 = _28908.y;
                        float _28915 = _28908.z;
                        float3 _28942 = fract((_28556 + float3(1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _28951 = _28942 + float3(dot(_28942, _28942.yxz + float3(19.1900005340576171875)));
                        float _28953 = _28951.x;
                        float _28955 = _28951.y;
                        float _28958 = _28951.z;
                        float _28636 = mix(mix(mix(dot(_28559, float3(-1.0) + (fract(float3((_28652 + _28654) * _28657, (_28652 + _28657) * _28654, (_28654 + _28657) * _28652)) * 2.0)), dot(_28559 - float3(1.0, 0.0, 0.0), float3(-1.0) + (fract(float3((_28695 + _28697) * _28700, (_28695 + _28700) * _28697, (_28697 + _28700) * _28695)) * 2.0)), _28581), mix(dot(_28559 - float3(0.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_28738 + _28740) * _28743, (_28738 + _28743) * _28740, (_28740 + _28743) * _28738)) * 2.0)), dot(_28559 - float3(1.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_28781 + _28783) * _28786, (_28781 + _28786) * _28783, (_28783 + _28786) * _28781)) * 2.0)), _28581), _28599), mix(mix(dot(_28559 - float3(0.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_28824 + _28826) * _28829, (_28824 + _28829) * _28826, (_28826 + _28829) * _28824)) * 2.0)), dot(_28559 - float3(1.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_28867 + _28869) * _28872, (_28867 + _28872) * _28869, (_28869 + _28872) * _28867)) * 2.0)), _28581), mix(dot(_28559 - float3(0.0, 1.0, 1.0), float3(-1.0) + (fract(float3((_28910 + _28912) * _28915, (_28910 + _28915) * _28912, (_28912 + _28915) * _28910)) * 2.0)), dot(_28559 - float3(1.0), float3(-1.0) + (fract(float3((_28953 + _28955) * _28958, (_28953 + _28958) * _28955, (_28955 + _28958) * _28953)) * 2.0)), _28581), _28599), _28567.y);
                        _37286 = _37235 + fast::max(float3(0.0), ((_26461 + _37235) * _28485) * fast::clamp(powr(1.019999980926513671875 - abs(_28636), 5.0), 0.0, 1.0));
                        break;
                    } while(false);
                    bool _29008 = (_1084._m7 & 112) != int(0u);
                    bool _29012 = (_1084._m7 & 8) != int(0u);
                    bool _29015 = _1084._m14 != 0;
                    float _29153 = 1.0 - fast::clamp(_25982 * 0.001953125, 0.0, 1.0);
                    float3 _37288;
                    float3 _37289;
                    _37289 = _37286;
                    _37288 = _37232;
                    float3 _38994;
                    float3 _38995;
                    float _39150;
                    float _37436;
                    for (int _37287 = 0; _37287 < _383._m27; _37436 = _39150, _37289 = _38995, _37288 = _38994, _37287++)
                    {
                        float3 _29037 = fast::normalize(_383._m2 * float4(_383._m29[_37287]._m0.xyz, 0.0)).xyz;
                        float _29041 = dot(_29037, _37218);
                        float _37404;
                        if ((_29008 || _29012) || _29015)
                        {
                            _37404 = abs(_29041);
                        }
                        else
                        {
                            _37404 = fast::max(0.0, _29041);
                        }
                        if (_37404 <= 0.0)
                        {
                            _39150 = _37436;
                            _38995 = _37289;
                            _38994 = _37288;
                            continue;
                        }
                        float _37481;
                        if (_383._m29[_37287]._m5 > 0.0)
                        {
                            float _29197 = mix(1.0, _2877.sample(_2877Smplr, (((_5119._m0.xy + (_383._m41.xy * (_383._m41.z - _5119._m0.z))) - _383._m40.xy) * _383._m40.zw), level(0.0)).x, _383._m29[_37287]._m5 * fast::clamp(1.0 - ((_5119._m0.z - _383._m41.z) * _383._m41.w), 0.0, 1.0));
                            if (_29197 <= 0.0)
                            {
                                _39150 = _37436;
                                _38995 = _37289;
                                _38994 = _37288;
                                continue;
                            }
                            _37481 = _29197;
                        }
                        else
                        {
                            _37481 = 1.0;
                        }
                        float _37431;
                        do
                        {
                            if (_383._m29[_37287]._m3 == 0)
                            {
                                _37431 = 1.0;
                                break;
                            }
                            float2 _29249 = float2(1.0) / float2(int3(_2993.get_width(), _2993.get_height(), _2993.get_array_size()).xy);
                            bool _37423;
                            float _37432;
                            int _37407 = 0;
                            for (;;)
                            {
                                if (_37407 < _383._m29[_37287]._m3)
                                {
                                    int _29332 = _37407 / 4;
                                    int _29334 = spvSMod(_37407, 4);
                                    float4 _29350 = _383._m29[_37287]._m7[_37407] * float4(_5119._m0 + (_26407 * _383._m29[_37287]._m2[_29332][_29334]), 1.0);
                                    float _29353 = _29350.x * 0.5;
                                    float _29354 = _29353 + 0.5;
                                    float _29357 = _29350.y * 0.5;
                                    float _29358 = 0.5 - _29357;
                                    float _29360 = _29350.z;
                                    float3 _29361 = float3(_29354, _29358, _29360);
                                    float _29377 = _29249.x * 2.0;
                                    float _29378 = fast::min(fast::min(_29354, _29358), fast::min(0.5 - _29353, _29357 + 0.5)) - _29377;
                                    if ((isunordered(_29378, 0.0) || _29378 < 0.0))
                                    {
                                        _37407++;
                                        continue;
                                    }
                                    float _29426 = float(_383._m29[_37287]._m4 + _37407);
                                    int _37408;
                                    float _37409;
                                    _37409 = 0.0;
                                    _37408 = -1;
                                    float _37430;
                                    for (; _37408 <= 1; _37409 = _37430, _37408++)
                                    {
                                        _37430 = _37409;
                                        for (int _37428 = -1; _37428 <= 1; )
                                        {
                                            float4 _29453 = float4(_29361.xy + (float2(float(_37408), float(_37428)) * _29249), _29426, _29360);
                                            _37430 += _2993.sample_compare(_2993Smplr, _29453.xy, uint(rint(_29453.z)), _29360);
                                            _37428++;
                                            continue;
                                        }
                                    }
                                    float _29467 = _37409 * 0.111111111938953399658203125;
                                    int _29398 = _37407 + 1;
                                    bool _29404 = _383._m29[_37287]._m6 > 0.0;
                                    float _37410;
                                    if ((_29398 == _383._m29[_37287]._m3) && _29404)
                                    {
                                        _37410 = mix(1.0, _29467, fast::clamp(_29378 / _383._m29[_37287]._m6, 0.0, 1.0));
                                    }
                                    else
                                    {
                                        _37410 = _29467;
                                    }
                                    float _29274 = _29378 * 10.0;
                                    bool _29276 = _29274 < 1.0;
                                    bool _29283;
                                    if (_29276)
                                    {
                                        _29283 = _29398 < _383._m29[_37287]._m3;
                                    }
                                    else
                                    {
                                        _29283 = _29276;
                                    }
                                    float _37420;
                                    if (_29283)
                                    {
                                        float4 _29492 = _383._m29[_37287]._m7[_29398] * float4(_5119._m0 + (_26407 * _383._m29[_37287]._m2[_29398 / 4][spvSMod(_29398, 4)]), 1.0);
                                        float _29495 = _29492.x * 0.5;
                                        float _29496 = _29495 + 0.5;
                                        float _29499 = _29492.y * 0.5;
                                        float _29500 = 0.5 - _29499;
                                        float _29502 = _29492.z;
                                        float3 _29503 = float3(_29496, _29500, _29502);
                                        float _29520 = fast::min(fast::min(_29496, _29500), fast::min(0.5 - _29495, _29499 + 0.5)) - _29377;
                                        float _37421;
                                        if (_29520 >= 0.0)
                                        {
                                            float _29568 = float(_383._m29[_37287]._m4 + _29398);
                                            int _37415;
                                            float _37416;
                                            _37416 = 0.0;
                                            _37415 = -1;
                                            float _37427;
                                            for (; _37415 <= 1; _37416 = _37427, _37415++)
                                            {
                                                _37427 = _37416;
                                                for (int _37425 = -1; _37425 <= 1; )
                                                {
                                                    float4 _29595 = float4(_29503.xy + (float2(float(_37415), float(_37425)) * _29249), _29568, _29502);
                                                    _37427 += _2993.sample_compare(_2993Smplr, _29595.xy, uint(rint(_29595.z)), _29502);
                                                    _37425++;
                                                    continue;
                                                }
                                            }
                                            float _29609 = _37416 * 0.111111111938953399658203125;
                                            float _37417;
                                            if (((_37407 + 2) == _383._m29[_37287]._m3) && _29404)
                                            {
                                                _37417 = mix(1.0, _29609, fast::clamp(_29520 / _383._m29[_37287]._m6, 0.0, 1.0));
                                            }
                                            else
                                            {
                                                _37417 = _29609;
                                            }
                                            _37421 = mix(_37417, _37410, _29274);
                                        }
                                        else
                                        {
                                            float _37422;
                                            if (_29404)
                                            {
                                                _37422 = mix(1.0, _37410, _29274);
                                            }
                                            else
                                            {
                                                _37422 = _37410;
                                            }
                                            _37421 = _37422;
                                        }
                                        _37420 = _37421;
                                    }
                                    else
                                    {
                                        _37420 = _37410;
                                    }
                                    _37432 = _37420;
                                    _37423 = true;
                                    break;
                                }
                                else
                                {
                                    _37432 = _37436;
                                    _37423 = false;
                                    break;
                                }
                            }
                            if (_37423)
                            {
                                _37431 = _37432;
                                break;
                            }
                            _37431 = 1.0;
                            break;
                        } while(false);
                        float _29083 = _37481 * _37431;
                        if (_29083 <= 0.0)
                        {
                            _39150 = _37431;
                            _38995 = _37289;
                            _38994 = _37288;
                            continue;
                        }
                        bool _29089 = !_29015;
                        bool _29095;
                        if (_29089)
                        {
                            _29095 = _383._m19 != 0;
                        }
                        else
                        {
                            _29095 = _29089;
                        }
                        bool _29101;
                        if (_29095)
                        {
                            _29101 = _5958 != 0.0;
                        }
                        else
                        {
                            _29101 = _29095;
                        }
                        float _37579;
                        if (_29101 && (_29153 > 0.0))
                        {
                            float _37534;
                            do
                            {
                                float3 _29647 = fast::normalize(float3(dot(_29037, _5119._m4), dot(_29037, _5119._m5), dot(_29037, _5119._m3)));
                                float2 _29660 = ((_29647.xy / float2(fast::max(_29647.z, 0.100000001490116119384765625))) * _5958) * _5958;
                                float _29666 = length(_29660) / exp2(_5381.y);
                                float _29768 = fast::clamp((_29666 - 0.5) * 0.666666686534881591796875, 0.0, 1.0);
                                if (_29768 <= 0.0)
                                {
                                    _37534 = 1.0;
                                    break;
                                }
                                float3 _29775 = float3(_36719, 1.0);
                                float4 _29777 = _1060.sample(_1060Smplr, _29775.xy, uint(rint(_29775.z)), level(_5381.y));
                                float _29778 = _29777.w;
                                float _29679 = 1.0 - _29778;
                                float _29682 = _29768 * _29679;
                                float _29699 = fast::clamp(ceil(((_29666 * _29682) * 2.0) * _383._m21), 1.0, 16.0 * _383._m21);
                                float3 _29716 = float3((_29660 * _29682) * (float2(1.0) / float2(int3(_1060.get_width(), _1060.get_height(), _1060.get_array_size()).xy)), _29679) / float3(_29699);
                                float _37529;
                                float3 _37532;
                                _37532 = float3(_36719, _29778);
                                _37529 = 0.0;
                                int _37528 = 0;
                                for (;;)
                                {
                                    bool _29728 = _37528 < int(_29699);
                                    bool _29734;
                                    if (_29728)
                                    {
                                        _29734 = (_37529 * 32.0) < 1.0;
                                    }
                                    else
                                    {
                                        _29734 = _29728;
                                    }
                                    if (_29734)
                                    {
                                        float3 _29738 = _37532 + _29716;
                                        float3 _29785 = float3(_29738.xy, 1.0);
                                        _37532 = _29738;
                                        _37529 = fast::max(_37529, _1060.sample(_1060Smplr, _29785.xy, uint(rint(_29785.z)), level(_5381.y)).w - _29738.z);
                                        _37528++;
                                        continue;
                                    }
                                    else
                                    {
                                        break;
                                    }
                                }
                                _37534 = fast::clamp(1.0 - (_37529 * 32.0), 0.0, 1.0);
                                break;
                            } while(false);
                            float _29113 = _29083 * mix(1.0, _37534, _29153);
                            if (_29113 <= 0.0)
                            {
                                _39150 = _37431;
                                _38995 = _37289;
                                _38994 = _37288;
                                continue;
                            }
                            _37579 = _29113;
                        }
                        else
                        {
                            _37579 = _29083;
                        }
                        float3 _29808 = (_383._m29[_37287]._m1.xyz * _383._m29[_37287]._m1.w) * _383._m13;
                        float3 _29821 = powr(fast::max(mix(float3(dot(_29808, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _29808, float3(_383._m14)), float3(0.0)), float3(2.2000000476837158203125));
                        _39150 = _37431;
                        _38995 = _37289 + ((_29821 * _37404) * _37579);
                        _38994 = _37288 + (((_29821 * _37579) * _36375.xyz) * powr(fast::max(0.0, dot(fast::normalize(_29037 + _5372), _37218)), _37217.w));
                    }
                    _37296 = _37288;
                    _37291 = _37289;
                    _37290 = _26461;
                }
                else
                {
                    _37296 = float3(0.0);
                    _37291 = float3(0.0);
                    _37290 = float3(0.0);
                }
                float3 _37305;
                float3 _37306;
                float3 _37307;
                if (_25984 > 0.0)
                {
                    float3 _26022 = float3(_25984);
                    bool _29873;
                    if (_5311)
                    {
                        _29873 = (_1084._m7 & 120) == 0;
                    }
                    else
                    {
                        _29873 = _5311;
                    }
                    float3 _29876 = fast::normalize(_5119._m1);
                    float3 _37293;
                    _37293 = float3(0.0);
                    float3 _38996;
                    for (int _37292 = 0; _37292 < _383._m27; _37293 = _38996, _37292++)
                    {
                        float _29889 = dot(_383._m29[_37292]._m0.xyz, _29876);
                        float _37382;
                        if (_29873)
                        {
                            _37382 = fast::max(0.0, _29889);
                        }
                        else
                        {
                            _37382 = abs(_29889);
                        }
                        if (_37382 <= 0.0)
                        {
                            _38996 = _37293;
                            continue;
                        }
                        float _37384;
                        if (_383._m29[_37292]._m5 > 0.0)
                        {
                            _37384 = mix(1.0, _2877.sample(_2877Smplr, (((_5119._m0.xy + (_383._m41.xy * (_383._m41.z - _5119._m0.z))) - _383._m40.xy) * _383._m40.zw), level(0.0)).x, _383._m29[_37292]._m5 * fast::clamp(1.0 - ((_5119._m0.z - _383._m41.z) * _383._m41.w), 0.0, 1.0));
                        }
                        else
                        {
                            _37384 = 1.0;
                        }
                        float _37397;
                        if (_37384 > 0.0)
                        {
                            float _37387;
                            do
                            {
                                int _30005 = _383._m29[_37292]._m3 - 1;
                                if (_30005 < 0)
                                {
                                    _37387 = 1.0;
                                    break;
                                }
                                float4 _30086 = _383._m29[_37292]._m7[_30005] * float4(_5119._m0 + (_29876 * _383._m29[_37292]._m2[_30005 / 4][spvSMod(_30005, 4)]), 1.0);
                                float _30089 = _30086.x * 0.5;
                                float _30090 = _30089 + 0.5;
                                float _30093 = _30086.y * 0.5;
                                float _30094 = 0.5 - _30093;
                                float _30096 = _30086.z;
                                float _30114 = fast::min(fast::min(_30090, _30094), fast::min(0.5 - _30089, _30093 + 0.5)) - ((float2(1.0) / float2(int3(_2993.get_width(), _2993.get_height(), _2993.get_array_size()).xy)).x * 2.0);
                                if ((isunordered(_30114, 0.0) || _30114 < 0.0))
                                {
                                    _37387 = 1.0;
                                    break;
                                }
                                float4 _30041 = float4(_30090, _30094, float(_383._m29[_37292]._m4 + _30005), _30096);
                                float _30043 = _2993.sample_compare(_2993Smplr, _30041.xy, uint(rint(_30041.z)), _30096);
                                float _37386;
                                if (_383._m29[_37292]._m6 > 0.0)
                                {
                                    _37386 = mix(1.0, _30043, fast::clamp(_30114 / _383._m29[_37292]._m6, 0.0, 1.0));
                                }
                                else
                                {
                                    _37386 = _30043;
                                }
                                _37387 = _37386;
                                break;
                            } while(false);
                            _37397 = _37384 * _37387;
                        }
                        else
                        {
                            _37397 = _37384;
                        }
                        float3 _30136 = (_383._m29[_37292]._m1.xyz * _383._m29[_37292]._m1.w) * _383._m13;
                        _38996 = _37293 + ((powr(fast::max(mix(float3(dot(_30136, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _30136, float3(_383._m14)), float3(0.0)), float3(2.2000000476837158203125)) * _37382) * _37397);
                    }
                    _37307 = mix(_37290, _5119._m9, _26022);
                    _37306 = mix(_37291, _5119._m10 + _37293, _26022);
                    _37305 = _37296 * (1.0 - _25984);
                }
                else
                {
                    _37307 = _37290;
                    _37306 = _37291;
                    _37305 = _37296;
                }
                float4 _5770 = out.m_5151;
                float3 _30170 = powr(fast::max((powr(fast::max(_5770.xyz, float3(0.0)), float3(2.2000000476837158203125)) * mix(float3(1.0), _37307 + _37306, float3(_1084._m19))) + (_37305 * _1084._m19), float3(0.0)), float3(0.4545454680919647216796875));
                out.m_5151.x = _30170.x;
                out.m_5151.y = _30170.y;
                out.m_5151.z = _30170.z;
            }
            if ((_1084._m14 & 262144) == 262144)
            {
                float4 _5795 = out.m_5151;
                float3 _5797 = _5795.xyz + (_36756.xyz * _1084._m20);
                out.m_5151.x = _5797.x;
                out.m_5151.y = _5797.y;
                out.m_5151.z = _5797.z;
            }
            float4 _5805 = out.m_5151;
            float4 _37380;
            do
            {
                float _30298 = _383._m6.w * _383._m34;
                float3 _30372 = transpose(float3x3(_383._m2[0].xyz, _383._m2[1].xyz, _383._m2[2].xyz)) * _383._m2[3].xyz;
                float3 _30373 = -_30372;
                float _30325 = _30373.z;
                float _30329 = fast::min(_30325, _5119._m0.z);
                float _30333 = fast::max(_30325, _5119._m0.z);
                float _30336 = _30333 - _30329;
                float _37357;
                if (_30336 > 1.0)
                {
                    _37357 = ((fast::min(_30333, _383._m35) - fast::min(_30329, _383._m35)) + (_383._m37 * (exp((-fast::max(fast::max(_30329, _383._m35) - _383._m35, 0.0)) / _383._m37) - exp((-fast::max(fast::max(_30333, _383._m35) - _383._m35, 0.0)) / _383._m37)))) / _30336;
                }
                else
                {
                    _37357 = exp((-fast::max((0.5 * (_30329 + _30333)) - _383._m35, 0.0)) / _383._m37);
                }
                float _30312 = _30298 * smoothstep(_383._m7.x, fast::max(_383._m7.y, _383._m7.x + 1.0), _5376 * mix(_37357, 1.0, _383._m36));
                float _37362;
                do
                {
                    if (_383._m6.w <= 0.0)
                    {
                        _37362 = 0.0;
                        break;
                    }
                    float _37358;
                    do
                    {
                        if (_383._m28.y <= 0.0)
                        {
                            _37358 = 0.0;
                            break;
                        }
                        _37358 = smoothstep(_383._m28.x, fast::max(_383._m28.y, _383._m28.x + 1.0), distance(_30373, _5119._m0));
                        break;
                    } while(false);
                    float _37361;
                    do
                    {
                        if (_383._m7.w <= 0.0)
                        {
                            _37361 = 0.0;
                            break;
                        }
                        float _37360;
                        _37360 = 0.0;
                        for (int _37359 = 0; _37359 < 16; )
                        {
                            float2 _30540 = mix(_30373.xy, _5119._m0.xy, float2((float(_37359) + 0.5) * 0.0625));
                            float2 _30551 = fast::min(_30540 - _383._m8.xy, _383._m8.zw - _30540);
                            _37360 += (1.0 - smoothstep(0.0, _383._m7.w, fast::min(_30551.x, _30551.y)));
                            _37359++;
                            continue;
                        }
                        _37361 = 1.0 - exp(-(((_37360 * 0.375) * distance(_30373.xy, _5119._m0.xy)) / _383._m7.w));
                        break;
                    } while(false);
                    _37362 = _383._m6.w * fast::max(_37358, _37361);
                    break;
                } while(false);
                float _37369;
                if ((_1084._m14 & 16777216) == 16777216)
                {
                    _37369 = 1.0 - smoothstep(_1084._m24, _1084._m25, _5376);
                }
                else
                {
                    _37369 = 1.0;
                }
                if ((_1084._m14 & 67108864) == 67108864)
                {
                    float3 _30212 = mix(_5805.xyz, _383._m6.xyz, float3(_30312));
                    float4 _36617;
                    _36617.x = _30212.x;
                    _36617.y = _30212.y;
                    _36617.z = _30212.z;
                    float3 _30591 = fast::normalize(_5119._m0 + _30372);
                    float4 _30625 = _955.sample(_955Smplr, float3(-_30591.x, _30591.yz));
                    float _30648 = fast::max(dot(_30591, _383._m31.xyz), 0.0);
                    float _30652 = 1.0 - abs(_30591.z);
                    float _37375;
                    do
                    {
                        if (_383._m7.z <= 0.0)
                        {
                            _37375 = 0.0;
                            break;
                        }
                        float3 _30707 = fast::normalize(_30591);
                        float _30709 = _30707.z;
                        float _37374;
                        if (_30709 > 0.0)
                        {
                            _37374 = fast::clamp((fast::max(_383._m35 - _30325, 0.0) + (_383._m37 * exp((-fast::max(fast::max(_30325, _383._m35) - _383._m35, 0.0)) / _383._m37))) / (_30709 * _383._m7.y), 0.0, 1.0);
                        }
                        else
                        {
                            _37374 = 1.0;
                        }
                        _37375 = (_30298 * (1.0 - smoothstep(0.0, _383._m7.z, _30709))) * mix(_37374, 1.0, _383._m36);
                        break;
                    } while(false);
                    _37380 = float4(mix(_36617.xyz, mix((_30625.xyz * _383._m30.xyz) + (_383._m33.xyz * ((((((_30648 * _30648) * _30648) * _30648) * _30652) * _30652) + (0.5 * powr(_30648, 64.0)))), _383._m6.xyz, float3(fast::max(_37375, _383._m6.w * _383._m30.w))), float3(_37362)), _5805.w * _37369);
                    break;
                }
                float4 _37381;
                if (_1084._m26 < 0.0)
                {
                    float3 _30249 = mix(_5805.xyz, _383._m6.xyz, float3(_30312));
                    float4 _36639 = _5805;
                    _36639.x = _30249.x;
                    _36639.y = _30249.y;
                    _36639.z = _30249.z;
                    float3 _30792 = fast::normalize(_5119._m0 + _30372);
                    float4 _30826 = _955.sample(_955Smplr, float3(-_30792.x, _30792.yz));
                    float _30849 = fast::max(dot(_30792, _383._m31.xyz), 0.0);
                    float _30853 = 1.0 - abs(_30792.z);
                    float _37371;
                    do
                    {
                        if (_383._m7.z <= 0.0)
                        {
                            _37371 = 0.0;
                            break;
                        }
                        float3 _30908 = fast::normalize(_30792);
                        float _30910 = _30908.z;
                        float _37370;
                        if (_30910 > 0.0)
                        {
                            _37370 = fast::clamp((fast::max(_383._m35 - _30325, 0.0) + (_383._m37 * exp((-fast::max(fast::max(_30325, _383._m35) - _383._m35, 0.0)) / _383._m37))) / (_30910 * _383._m7.y), 0.0, 1.0);
                        }
                        else
                        {
                            _37370 = 1.0;
                        }
                        _37371 = (_30298 * (1.0 - smoothstep(0.0, _383._m7.z, _30910))) * mix(_37370, 1.0, _383._m36);
                        break;
                    } while(false);
                    float3 _30262 = mix(_36639.xyz, mix((_30826.xyz * _383._m30.xyz) + (_383._m33.xyz * ((((((_30849 * _30849) * _30849) * _30849) * _30853) * _30853) + (0.5 * powr(_30849, 64.0)))), _383._m6.xyz, float3(fast::max(_37371, _383._m6.w * _383._m30.w))), float3(_37362));
                    float4 _36652 = _36639;
                    _36652.x = _30262.x;
                    _36652.y = _30262.y;
                    _36652.z = _30262.z;
                    _37381 = _36652;
                }
                else
                {
                    _37381 = mix(float4(_1084._m26, _1084._m26, _1084._m26, _1084._m27), _5805, float4(((1.0 - _30312) * (1.0 - _37362)) * _37369));
                }
                _37380 = _37381;
                break;
            } while(false);
            out.m_5151 = _37380;
        }
        if (_383._m26 == 1)
        {
            float3 _38354;
            do
            {
                int3 _31037 = clamp(int3(floor(((_5119._m0 - _383._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_383._m5._m3.xyz) - int3(1));
                int _31064 = (((((_31037.z * int(_383._m5._m3.y)) + _31037.y) * int(_383._m5._m3.x)) + _31037.x) * 2) + 1;
                if (_1436._m0[_31064] < 3)
                {
                    _38354 = float3(0.0, 0.20000000298023223876953125, 1.0);
                    break;
                }
                else
                {
                    if (_1436._m0[_31064] < 6)
                    {
                        _38354 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                        break;
                    }
                    else
                    {
                        if (_1436._m0[_31064] < 9)
                        {
                            _38354 = float3(1.0, 0.60000002384185791015625, 0.0);
                            break;
                        }
                    }
                }
                _38354 = float3(1.0, 0.100000001490116119384765625, 0.0);
                break;
            } while(false);
            out.m_5151.x = _38354.x;
            out.m_5151.y = _38354.y;
            out.m_5151.z = _38354.z;
        }
        break;
    } while(false);
    return out;
}


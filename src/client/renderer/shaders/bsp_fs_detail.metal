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

struct _4308
{
    float4 _m0;
    float4 _m1;
    float2 _m2;
};

struct _4310
{
    int _m0;
    _4308 _m1[1];
};

struct _4340
{
    int _m0;
    _4308 _m1[1];
};

struct _4347
{
    float4x4 _m0;
    uint4 _m1[4];
    int _m2;
    int _m3;
};

constant float _37240 = {};
constant float3 _37244 = {};
constant float4 _37254 = {};
constant float4 _40314 = {};

constant spvUnsafeArray<float2, 16> _3661 = spvUnsafeArray<float2, 16>({ float2(0.2770744860172271728515625, 0.69514548778533935546875), float2(-0.59327852725982666015625, -0.1203283965587615966796875), float2(0.449474990367889404296875, 0.246909797191619873046875), float2(-0.1460638940334320068359375, -0.5679666996002197265625), float2(0.64004981517791748046875, -0.407194793224334716796875), float2(-0.3631913959980010986328125, 0.79357779026031494140625), float2(0.124885700643062591552734375, -0.897523820400238037109375), float2(-0.7720317840576171875, 0.443845808506011962890625), float2(0.88518059253692626953125, 0.1653372943401336669921875), float2(-0.52380120754241943359375, -0.726029574871063232421875), float2(0.3642682135105133056640625, 0.596805393695831298828125), float2(-0.833170115947723388671875, -0.33283460140228271484375), float2(0.552725970745086669921875, -0.698580920696258544921875), float2(-0.24071229994297027587890625, 0.3153156936168670654296875), float2(0.72694051265716552734375, -0.14306400716304779052734375), float2(-0.64446747303009033203125, 0.64446747303009033203125) });

struct main0_out
{
    float4 m_5200 [[color(0)]];
    float m_5346 [[color(1)]];
};

struct main0_in
{
    float3 m_5168_m0 [[user(locn0)]];
    float3 m_5168_m1 [[user(locn1)]];
    float3 m_5168_m2 [[user(locn2)]];
    float3 m_5168_m3 [[user(locn3)]];
    float3 m_5168_m4 [[user(locn4)]];
    float3 m_5168_m5 [[user(locn5)]];
    float2 m_5168_m6 [[user(locn6)]];
    float3 m_5168_m7 [[user(locn7)]];
    float4 m_5168_m8 [[user(locn8)]];
    float3 m_5168_m9 [[user(locn9)]];
    float3 m_5168_m10 [[user(locn10)]];
    float m_5168_m11 [[user(locn11)]];
};

fragment main0_out main0(main0_in in [[stage_in]], constant _380& _382 [[buffer(0)]], constant _4347& _4349 [[buffer(1)]], constant _1081& _1083 [[buffer(2)]], const device _4310& _4312 [[buffer(3)]], const device _4340& _4342 [[buffer(4)]], const device _1395& _1397 [[buffer(5)]], const device _1412& _1414 [[buffer(6)]], texture2d_array<float> _1059 [[texture(0)]], depth2d<float> _3396 [[texture(1)]], depth2d<float> _3407 [[texture(2)]], depth2d<float> _3418 [[texture(3)]], depth2d<float> _3429 [[texture(4)]], depth2d<float> _3440 [[texture(5)]], depth2d<float> _3447 [[texture(6)]], texture3d<float> _1471 [[texture(7)]], texture3d<float> _1486 [[texture(8)]], texturecube<float> _954 [[texture(9)]], texture2d<float> _1207 [[texture(10)]], texture2d<float> _1211 [[texture(11)]], texture2d<float> _5165 [[texture(12)]], texture2d_array<float> _5402 [[texture(13)]], depth2d_array<float> _2956 [[texture(14)]], texture2d<float> _2840 [[texture(15)]], sampler _1059Smplr [[sampler(0)]], sampler _3396Smplr [[sampler(1)]], sampler _3407Smplr [[sampler(2)]], sampler _3418Smplr [[sampler(3)]], sampler _3429Smplr [[sampler(4)]], sampler _3440Smplr [[sampler(5)]], sampler _3447Smplr [[sampler(6)]], sampler _1471Smplr [[sampler(7)]], sampler _1486Smplr [[sampler(8)]], sampler _954Smplr [[sampler(9)]], sampler _1207Smplr [[sampler(10)]], sampler _1211Smplr [[sampler(11)]], sampler _5165Smplr [[sampler(12)]], sampler _5402Smplr [[sampler(13)]], sampler _2956Smplr [[sampler(14)]], sampler _2840Smplr [[sampler(15)]], float4 gl_FragCoord [[position]])
{
    main0_out out = {};
    _297 _5168 = {};
    _5168._m0 = in.m_5168_m0;
    _5168._m1 = in.m_5168_m1;
    _5168._m2 = in.m_5168_m2;
    _5168._m3 = in.m_5168_m3;
    _5168._m4 = in.m_5168_m4;
    _5168._m5 = in.m_5168_m5;
    _5168._m6 = in.m_5168_m6;
    _5168._m7 = in.m_5168_m7;
    _5168._m8 = in.m_5168_m8;
    _5168._m9 = in.m_5168_m9;
    _5168._m10 = in.m_5168_m10;
    _5168._m11 = in.m_5168_m11;
    do
    {
        out.m_5346 = gl_FragCoord.z;
        if (_382._m25 != 0)
        {
            out.m_5200 = float4(1.0);
            break;
        }
        bool _5360 = _1083._m13 == 0;
        bool _5368;
        if (_5360)
        {
            _5368 = (_1083._m7 & 24576) != 0;
        }
        else
        {
            _5368 = _5360;
        }
        bool _5375;
        if (_5368)
        {
            _5375 = (_1083._m7 & 112) == 0;
        }
        else
        {
            _5375 = _5368;
        }
        bool _5381;
        if (_5375)
        {
            _5381 = _4349._m2 >= 0;
        }
        else
        {
            _5381 = _5375;
        }
        if (_5381)
        {
            float2 _5392 = gl_FragCoord.xy / float2(_382._m0.zw);
            float2 _39493;
            if (_4349._m3 != 0)
            {
                float2 _33477 = _5392;
                _33477.x = 1.0 - _5392.x;
                _39493 = _33477;
            }
            else
            {
                _39493 = _5392;
            }
            float3 _5410 = float3(_39493, float(_4349._m2));
            out.m_5200 = float4(_5402.sample(_5402Smplr, _5410.xy, uint(rint(_5410.z))).xyz, 1.0);
            break;
        }
        float _6008;
        float3 _5421 = fast::normalize(-_5168._m2);
        float _5425 = length(_5168._m2);
        float2 _5430;
        _5430.x = _1059.calculate_clamped_lod(_1059Smplr, _5168._m6);
        _5430.y = _1059.calculate_unclamped_lod(_1059Smplr, _5168._m6);
        float2 _37292;
        do
        {
            _6008 = _1083._m11;
            if (_6008 == 0.0)
            {
                _37292 = _5168._m6;
                break;
            }
            float _6207 = 1.0 - fast::clamp((_5425 - _382._m17) * 0.001953125, 0.0, 1.0);
            if (_6207 <= 0.0)
            {
                _37292 = _5168._m6;
                break;
            }
            float3 _6040 = fast::normalize(_5421 * float3x3(_5168._m4, _5168._m5, _5168._m3));
            float2 _6053 = ((_6040.xy / float2(fast::max(_6040.z, 0.100000001490116119384765625))) * _6008) * _6008;
            float _6059 = length(_6053) / exp2(_5430.y);
            float _6063 = fast::clamp((_6059 - 0.5) * 0.666666686534881591796875, 0.0, 1.0) * _6207;
            if (_6063 <= 0.0)
            {
                _37292 = _5168._m6;
                break;
            }
            float _6083 = fast::clamp(ceil(((_6059 * _6063) * 2.0) * _382._m20), 1.0, 64.0 * _382._m20);
            float2 _6093 = (_6053 * _6063) * (float2(1.0) / float2(int3(_1059.get_width(), _1059.get_height(), _1059.get_array_size()).xy));
            float2 _6096 = _6093 / float2(_6083);
            float _6098 = 1.0 / _6083;
            float2 _6108 = _5168._m6 + (_6093 * (1.0 - _1083._m12));
            float3 _6232 = float3(_6108, 1.0);
            float _6225 = 1.0 - _1059.sample(_1059Smplr, _6232.xy, uint(rint(_6232.z)), level(_5430.y)).w;
            float _37278;
            float _37279;
            float _37282;
            float _37284;
            float2 _37288;
            float2 _37290;
            float2 _37290_copy;
            _37290 = _6108;
            _37288 = _6108;
            _37284 = 0.0;
            _37282 = _6225;
            _37279 = _6225;
            _37278 = 0.0;
            for (int _37277 = 0; (_37277 < int(_6083)) && (_37278 < _37279); )
            {
                float2 _6132 = _37290 - _6096;
                float3 _6250 = float3(_6132, 1.0);
                _37290_copy = _37290;
                _37290 = _6132;
                _37288 = _37290_copy;
                _37284 = _37278;
                _37282 = _37279;
                _37279 = 1.0 - _1059.sample(_1059Smplr, _6250.xy, uint(rint(_6250.z)), level(_5430.y)).w;
                _37278 += _6098;
                _37277++;
                continue;
            }
            float _37281;
            float _37283;
            float _37285;
            float _37286;
            float2 _37287;
            float2 _37289;
            _37289 = _37290;
            _37287 = _37288;
            _37286 = _37278;
            _37285 = _37279;
            _37283 = _37284;
            _37281 = _37282;
            for (int _37280 = 0; _37280 < _382._m22; )
            {
                float2 _6153 = _37287 + _37289;
                float2 _6154 = _6153 * 0.5;
                float _6157 = _37283 + _37286;
                float _6158 = _6157 * 0.5;
                float3 _6268 = float3(_6154, 1.0);
                float _6261 = 1.0 - _1059.sample(_1059Smplr, _6268.xy, uint(rint(_6268.z)), level(_5430.y)).w;
                bool _6165 = _6158 < _6261;
                bool2 _40316 = bool2(_6165);
                _37289 = select(_6154, _37289, _40316);
                _37287 = select(_37287, _6154, _40316);
                _37286 = _6165 ? _37286 : _6158;
                _37285 = _6165 ? _37285 : _6261;
                _37283 = _6165 ? _6158 : _37283;
                _37281 = _6165 ? _6261 : _37281;
                _37280++;
                continue;
            }
            float _6181 = _37281 - _37283;
            _37292 = mix(_37287, _37289, float2(fast::clamp(_6181 / fast::max(_6181 - (_37285 - _37286), 9.9999997473787516355514526367188e-06), 0.0, 1.0)));
            break;
        } while(false);
        if (_5360)
        {
            float3 _6278 = float3(_37292, 0.0);
            float4 _6279 = _1059.sample(_1059Smplr, _6278.xy, uint(rint(_6278.z)));
            float4 _38558;
            if (_382._m26 == 2)
            {
                float3 _38556;
                do
                {
                    int3 _6339 = clamp(int3(floor(((_5168._m0 - _382._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_382._m5._m3.xyz) - int3(1));
                    int _6366 = (((((_6339.z * int(_382._m5._m3.y)) + _6339.y) * int(_382._m5._m3.x)) + _6339.x) * 2) + 1;
                    if (_1397._m0[_6366] < 3)
                    {
                        _38556 = float3(0.0, 0.20000000298023223876953125, 1.0);
                        break;
                    }
                    else
                    {
                        if (_1397._m0[_6366] < 6)
                        {
                            _38556 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                            break;
                        }
                        else
                        {
                            if (_1397._m0[_6366] < 9)
                            {
                                _38556 = float3(1.0, 0.60000002384185791015625, 0.0);
                                break;
                            }
                        }
                    }
                    _38556 = float3(1.0, 0.100000001490116119384765625, 0.0);
                    break;
                } while(false);
                float3 _6288 = _38556 * (0.5 + dot(_6279.xyz, float3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625)));
                float4 _33483 = _6279;
                _33483.x = _6288.x;
                _33483.y = _6288.y;
                _33483.z = _6288.z;
                _38558 = _33483;
            }
            else
            {
                _38558 = _6279;
            }
            out.m_5200 = _38558;
            out.m_5200 *= _5168._m8;
            float _6385 = _5425 - _382._m17;
            float _6387 = fast::clamp(_6385 * 0.0078125, 0.0, 1.0);
            float3 _38661;
            float3 _38662;
            float3 _38667;
            float4 _38682;
            float3 _38686;
            if (_6387 < 1.0)
            {
                float4 _38589;
                float3 _38590;
                if ((_1083._m13 & 131072) == 131072)
                {
                    float _6464 = powr(1.0 + _1083._m10, 4.0);
                    _38590 = fast::normalize(_5168._m3);
                    _38589 = float4(_38558.xyz * powr(8.0 / (_6464 + 2.0), 0.4545454680919647216796875), _6464);
                }
                else
                {
                    float3 _6526 = float3(_37292, 1.0);
                    float3 _6537 = float3(_1083._m9, _1083._m9, 1.0);
                    float3 _6560 = float3(_37292, 2.0);
                    float4 _6561 = _1059.sample(_1059Smplr, _6560.xy, uint(rint(_6560.z)));
                    float2 _6582;
                    _6582.x = _1059.calculate_clamped_lod(_1059Smplr, _37292);
                    _6582.y = _1059.calculate_unclamped_lod(_1059Smplr, _37292);
                    float _6604 = powr(1.0 + (_1083._m10 * _6561.w), 4.0);
                    _38590 = fast::normalize(float3x3(_5168._m4, _5168._m5, _5168._m3) * (((_1059.sample(_1059Smplr, _6526.xy, uint(rint(_6526.z))).xyz * 2.0) - float3(1.0)) * _6537));
                    _38589 = float4(_6561.xyz, _6604 * fast::min(1.0 / (1.0 + (_6604 * ((1.0 / fast::clamp(length(((_1059.sample(_1059Smplr, _6526.xy, uint(rint(_6526.z)), level(0.0)).xyz * 2.0) - float3(1.0)) * _6537), 0.0, 1.0)) - 1.0))), 1.0 / (1.0 + (_6604 * ((1.0 / fast::clamp(length(((_1059.sample(_1059Smplr, _6526.xy, uint(rint(_6526.z)), level(fast::max(1.0, _6582.x))).xyz * 2.0) - float3(1.0)) * _6537), 0.0, 1.0)) - 1.0)))));
                }
                float3 _6660 = powr(fast::max(_38589.xyz, float3(0.0)), float3(2.2000000476837158203125));
                float _6513 = _6660.x;
                float4 _33490 = _38589;
                _33490.x = _6513;
                float _6515 = _6660.y;
                _33490.y = _6515;
                float _6517 = _6660.z;
                _33490.z = _6517;
                float _6668 = fract(sin(dot(_5168._m0, float3(12.98980045318603515625, 78.233001708984375, 45.16400146484375))) * 43758.546875) * 6.28318500518798828125;
                float _6399 = sin(_6668);
                float _6401 = cos(_6668);
                float3 _6783 = fast::normalize(_5168._m1);
                float _6804 = 0.5 * _6783.z;
                float4 _6842 = _1486.sample(_1486Smplr, _5168._m7);
                float4 _6849 = _1486.sample(_1486Smplr, _5168._m7);
                float _6814 = fast::max(0.25, _6842.y) * (1.0 - (_6849.x * _382._m16));
                float3 _38592;
                _38592 = float3(0.0);
                for (int _38591 = 0; _38591 < _382._m27; )
                {
                    float3 _6902 = (_382._m29[_38591]._m1.xyz * _382._m29[_38591]._m1.w) * _382._m13;
                    _38592 += (powr(fast::max(mix(float3(dot(_6902, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _6902, float3(_382._m14)), float3(0.0)), float3(2.2000000476837158203125)) * fast::max(_382._m29[_38591]._m0.z, 0.0));
                    _38591++;
                    continue;
                }
                float3 _6837 = (powr(fast::max((powr(float3(2.0) + _954.sample(_954Smplr, _6783, level(6.0)).xyz, float3(2.0)) * float3(_382._m12)) * _6814, float3(0.0)), float3(2.2000000476837158203125)) * mix(0.5, 1.0, 0.5 + _6804)) + (((_38592 * float3(0.1500000059604644775390625, 0.1599999964237213134765625, 0.0900000035762786865234375)) * powr(fast::max(float3(_6814), float3(0.0)), float3(2.2000000476837158203125))) * (0.5 - _6804));
                float3 _38604;
                float3 _38607;
                if (_382._m23 == 0)
                {
                    int3 _6943 = clamp(int3(floor(((_5168._m0 - _382._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_382._m5._m3.xyz) - int3(1));
                    int _6964 = ((((_6943.z * int(_382._m5._m3.y)) + _6943.y) * int(_382._m5._m3.x)) + _6943.x) * 2;
                    int _6970 = _6964 + 1;
                    float3 _38605;
                    float3 _38608;
                    _38608 = float3(0.0);
                    _38605 = float3(0.0);
                    float3 _39461;
                    float3 _39462;
                    for (int _38593 = 0; _38593 < _1397._m0[_6970]; _38608 = _39462, _38605 = _39461, _38593++)
                    {
                        int _6713 = _1397._m0[_6964] + _38593;
                        do
                        {
                            float3 _7010 = _4312._m1[_1414._m0[_6713]]._m0.xyz - _5168._m0;
                            float _7019 = fast::clamp(1.0 - (length(_7010) / _4312._m1[_1414._m0[_6713]]._m0.w), 0.0, 1.0);
                            if (_7019 <= 0.0)
                            {
                                _39462 = _38608;
                                _39461 = _38605;
                                break;
                            }
                            float3 _7033 = fast::normalize(_382._m2 * float4(_7010, 0.0)).xyz;
                            bool _7044 = _1083._m13 != 0;
                            float _7048 = dot(_7033, _38590);
                            float _39277;
                            if ((((_1083._m7 & 112) != int(0u)) || ((_1083._m7 & 8) != int(0u))) || _7044)
                            {
                                _39277 = abs(_7048);
                            }
                            else
                            {
                                _39277 = fast::max(0.0, _7048);
                            }
                            if ((_7019 * _39277) <= 0.0)
                            {
                                _39462 = _38608;
                                _39461 = _38605;
                                break;
                            }
                            float3 _7140 = (_4312._m1[_1414._m0[_6713]]._m1.xyz * _4312._m1[_1414._m0[_6713]]._m1.w) * _382._m13;
                            float3 _7153 = powr(fast::max(mix(float3(dot(_7140, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _7140, float3(_382._m14)) * _7019, float3(0.0)), float3(2.2000000476837158203125));
                            float _39335;
                            do
                            {
                                if (_4312._m1[_1414._m0[_6713]]._m2.x < 0.0)
                                {
                                    _39335 = 1.0;
                                    break;
                                }
                                float2 _7216 = float2(int2(_3396.get_width(), _3396.get_height()));
                                float2 _7223 = _4312._m1[_1414._m0[_6713]]._m2 / _7216;
                                float3 _7233 = _5168._m0 - _4312._m1[_1414._m0[_6713]]._m0.xyz;
                                float _7245 = ((_4312._m1[_1414._m0[_6713]]._m0.w * 3.0) * (length(_7233) / _4312._m1[_1414._m0[_6713]]._m0.w)) * 0.004999999888241291046142578125;
                                float3 _7267 = (_5168._m0 + ((_5168._m1 * _7245) * (1.0 - fast::max(dot(_5168._m1, fast::normalize(-_7233)), 0.0)))) - _4312._m1[_1414._m0[_6713]]._m0.xyz;
                                float _7273 = length(_7267) / _4312._m1[_1414._m0[_6713]]._m0.w;
                                float3 _7404 = abs(_7267);
                                float _7406 = _7404.x;
                                float _7408 = _7404.y;
                                bool _7409 = _7406 >= _7408;
                                bool _7417;
                                if (_7409)
                                {
                                    _7417 = _7406 >= _7404.z;
                                }
                                else
                                {
                                    _7417 = _7409;
                                }
                                int _39280;
                                if (_7417)
                                {
                                    _39280 = (_7267.x > 0.0) ? 0 : 1;
                                }
                                else
                                {
                                    bool _7443 = _7408 >= _7406;
                                    bool _7451;
                                    if (_7443)
                                    {
                                        _7451 = _7408 >= _7404.z;
                                    }
                                    else
                                    {
                                        _7451 = _7443;
                                    }
                                    int _39282;
                                    if (_7451)
                                    {
                                        _39282 = (_7267.y > 0.0) ? 2 : 3;
                                    }
                                    else
                                    {
                                        _39282 = (_7267.z > 0.0) ? 4 : 5;
                                    }
                                    _39280 = _39282;
                                }
                                float3 _39285;
                                float3 _39290;
                                if (_39280 == 0)
                                {
                                    _39290 = float3(0.0, -1.0, 0.0);
                                    _39285 = float3(0.0, 0.0, -1.0);
                                }
                                else
                                {
                                    float3 _39286;
                                    float3 _39291;
                                    if (_39280 == 1)
                                    {
                                        _39291 = float3(0.0, -1.0, 0.0);
                                        _39286 = float3(0.0, 0.0, 1.0);
                                    }
                                    else
                                    {
                                        float3 _39287;
                                        float3 _39292;
                                        if (_39280 == 2)
                                        {
                                            _39292 = float3(0.0, 0.0, 1.0);
                                            _39287 = float3(1.0, 0.0, 0.0);
                                        }
                                        else
                                        {
                                            bool _7515 = _39280 == 3;
                                            float3 _39288;
                                            if (_7515)
                                            {
                                                _39288 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                _39288 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_39280 == 4));
                                            }
                                            _39292 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_7515));
                                            _39287 = _39288;
                                        }
                                        _39291 = _39292;
                                        _39286 = _39287;
                                    }
                                    _39290 = _39291;
                                    _39285 = _39286;
                                }
                                float2 _7285 = float2(0.5) / _7216;
                                float2 _7288 = _7223 + _7285;
                                float2 _7294 = (_7223 + float2(0.03125)) - _7285;
                                float _7301 = _7019 * fast::clamp(1.0 - (_5425 * 0.00048828125), 0.0, 1.0);
                                int _39295;
                                if (_7301 > 0.300000011920928955078125)
                                {
                                    _39295 = 1;
                                }
                                else
                                {
                                    _39295 = (_7301 > 0.100000001490116119384765625) ? 2 : 4;
                                }
                                int _7314 = max(1, (_382._m18 / _39295));
                                float _39297;
                                _39297 = 0.0;
                                float _7388;
                                for (int _39296 = 0; _39296 < _7314; _39297 = _7388, _39296++)
                                {
                                    float3 _7360 = _7267 + (((_39285 * ((_6401 * _3661[_39296].x) - (_6399 * _3661[_39296].y))) - (_39290 * ((_6399 * _3661[_39296].x) + (_6401 * _3661[_39296].y)))) * _7245);
                                    float3 _7532 = abs(_7360);
                                    float _7534 = _7532.x;
                                    float _7536 = _7532.y;
                                    bool _7537 = _7534 >= _7536;
                                    bool _7545;
                                    if (_7537)
                                    {
                                        _7545 = _7534 >= _7532.z;
                                    }
                                    else
                                    {
                                        _7545 = _7537;
                                    }
                                    float _39298;
                                    float _39303;
                                    float _39308;
                                    int _39313;
                                    if (_7545)
                                    {
                                        bool _7551 = _7360.x > 0.0;
                                        float _39299;
                                        if (_7551)
                                        {
                                            _39299 = -_7360.z;
                                        }
                                        else
                                        {
                                            _39299 = _7360.z;
                                        }
                                        _39313 = _7551 ? 0 : 1;
                                        _39308 = _7534;
                                        _39303 = -_7360.y;
                                        _39298 = _39299;
                                    }
                                    else
                                    {
                                        bool _7571 = _7536 >= _7534;
                                        bool _7579;
                                        if (_7571)
                                        {
                                            _7579 = _7536 >= _7532.z;
                                        }
                                        else
                                        {
                                            _7579 = _7571;
                                        }
                                        float _39300;
                                        float _39305;
                                        float _39310;
                                        int _39315;
                                        if (_7579)
                                        {
                                            bool _7585 = _7360.y > 0.0;
                                            float _39306;
                                            if (_7585)
                                            {
                                                _39306 = _7360.z;
                                            }
                                            else
                                            {
                                                _39306 = -_7360.z;
                                            }
                                            _39315 = _7585 ? 2 : 3;
                                            _39310 = _7536;
                                            _39305 = _39306;
                                            _39300 = _7360.x;
                                        }
                                        else
                                        {
                                            bool _7603 = _7360.z > 0.0;
                                            float _39302;
                                            if (_7603)
                                            {
                                                _39302 = _7360.x;
                                            }
                                            else
                                            {
                                                _39302 = -_7360.x;
                                            }
                                            _39315 = _7603 ? 4 : 5;
                                            _39310 = _7532.z;
                                            _39305 = -_7360.y;
                                            _39300 = _39302;
                                        }
                                        _39313 = _39315;
                                        _39308 = _39310;
                                        _39303 = _39305;
                                        _39298 = _39300;
                                    }
                                    float2 _7628 = (float2(_39298, _39303) / float2(2.0 * _39308)) + float2(0.5);
                                    _7628.y = 1.0 - _7628.y;
                                    float3 _7384 = float3(fast::clamp(_7223 + (_7628 * float2(0.03125)), _7288, _7294), _7273);
                                    float _39318;
                                    do
                                    {
                                        if (_39313 == 0)
                                        {
                                            _39318 = _3396.sample_compare(_3396Smplr, _7384.xy, _7273);
                                            break;
                                        }
                                        else
                                        {
                                            if (_39313 == 1)
                                            {
                                                _39318 = _3407.sample_compare(_3407Smplr, _7384.xy, _7273);
                                                break;
                                            }
                                            else
                                            {
                                                if (_39313 == 2)
                                                {
                                                    _39318 = _3418.sample_compare(_3418Smplr, _7384.xy, _7273);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_39313 == 3)
                                                    {
                                                        _39318 = _3429.sample_compare(_3429Smplr, _7384.xy, _7273);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_39313 == 4)
                                                        {
                                                            _39318 = _3440.sample_compare(_3440Smplr, _7384.xy, _7273);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            _39318 = _3447.sample_compare(_3447Smplr, _7384.xy, _7273);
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
                                    _7388 = _39297 + _39318;
                                }
                                _39335 = _39297 / float(_7314);
                                break;
                            } while(false);
                            if (_39335 <= 0.0)
                            {
                                _39462 = _38608;
                                _39461 = _38605;
                                break;
                            }
                            bool _7081 = !_7044;
                            bool _7087;
                            if (_7081)
                            {
                                _7087 = _382._m19 != 0;
                            }
                            else
                            {
                                _7087 = _7081;
                            }
                            float _39448;
                            if (_7087)
                            {
                                float _39415;
                                do
                                {
                                    float3 _7722 = fast::normalize(float3(dot(_7033, _5168._m4), dot(_7033, _5168._m5), dot(_7033, _5168._m3)));
                                    float2 _7735 = ((_7722.xy / float2(fast::max(_7722.z, 0.100000001490116119384765625))) * _6008) * _6008;
                                    float _7741 = length(_7735) / exp2(_5430.y);
                                    float _7843 = fast::clamp((_7741 - 0.5) * 0.666666686534881591796875, 0.0, 1.0);
                                    if (_7843 <= 0.0)
                                    {
                                        _39415 = 1.0;
                                        break;
                                    }
                                    float3 _7850 = float3(_37292, 1.0);
                                    float4 _7852 = _1059.sample(_1059Smplr, _7850.xy, uint(rint(_7850.z)), level(_5430.y));
                                    float _7853 = _7852.w;
                                    float _7754 = 1.0 - _7853;
                                    float _7757 = _7843 * _7754;
                                    float _7774 = fast::clamp(ceil(((_7741 * _7757) * 2.0) * _382._m21), 1.0, 16.0 * _382._m21);
                                    float3 _7791 = float3((_7735 * _7757) * (float2(1.0) / float2(int3(_1059.get_width(), _1059.get_height(), _1059.get_array_size()).xy)), _7754) / float3(_7774);
                                    float _39410;
                                    float3 _39413;
                                    _39413 = float3(_37292, _7853);
                                    _39410 = 0.0;
                                    int _39409 = 0;
                                    for (;;)
                                    {
                                        bool _7803 = _39409 < int(_7774);
                                        bool _7809;
                                        if (_7803)
                                        {
                                            _7809 = (_39410 * 32.0) < 1.0;
                                        }
                                        else
                                        {
                                            _7809 = _7803;
                                        }
                                        if (_7809)
                                        {
                                            float3 _7813 = _39413 + _7791;
                                            float3 _7860 = float3(_7813.xy, 1.0);
                                            _39413 = _7813;
                                            _39410 = fast::max(_39410, _1059.sample(_1059Smplr, _7860.xy, uint(rint(_7860.z)), level(_5430.y)).w - _7813.z);
                                            _39409++;
                                            continue;
                                        }
                                        else
                                        {
                                            break;
                                        }
                                    }
                                    _39415 = fast::clamp(1.0 - (_39410 * 32.0), 0.0, 1.0);
                                    break;
                                } while(false);
                                float _7094 = _39335 * _39415;
                                if (_7094 <= 0.0)
                                {
                                    _39462 = _38608;
                                    _39461 = _38605;
                                    break;
                                }
                                _39448 = _7094;
                            }
                            else
                            {
                                _39448 = _39335;
                            }
                            float _7882 = fast::max(0.0, _7048);
                            float3 _7887 = fast::normalize(_7033 + _5421);
                            float _7900 = fast::max(0.0, dot(_5421, _38590));
                            float _7902 = _38589.w + 2.0;
                            float _7903 = 2.0 / _7902;
                            float _7909 = 1.0 - _7903;
                            float _7962 = 1.0 - fast::clamp(fast::max(0.0, dot(_7887, _5421)), 0.0, 1.0);
                            float _7965 = _7962 * _7962;
                            _39462 = _38608 + ((_7153 * _39277) * _39448);
                            _39461 = _38605 + (((_7153 * _39448) * (_33490.xyz + (fast::max(float3(0.0), float3(fast::clamp(50.0 * fast::max(_6513, fast::max(_6515, _6517)), 0.0, 1.0)) - _33490.xyz) * ((_7965 * _7965) * _7962)))) * ((((_7902 * 0.5) * powr(fast::max(0.0, dot(_7887, _38590)), _38589.w)) * (0.5 / fast::max((_7900 * sqrt(((_7882 * _7882) * _7909) + _7903)) + (_7882 * sqrt(((_7900 * _7900) * _7909) + _7903)), 9.9999997473787516355514526367188e-05))) * _7882));
                            break;
                        } while(false);
                    }
                    _38607 = _38608;
                    _38604 = _38605;
                }
                else
                {
                    _38607 = float3(0.0);
                    _38604 = float3(0.0);
                }
                float3 _38603;
                float3 _38606;
                _38606 = _38607;
                _38603 = _38604;
                spvUnsafeArray<uint4, 4> _6681;
                float3 _39682;
                float3 _39683;
                for (int _38594 = 0; _38594 < _4342._m0; _38606 = _39683, _38603 = _39682, _38594++)
                {
                    _6681[0] = _4349._m1[0u];
                    _6681[1] = _4349._m1[1u];
                    _6681[2] = _4349._m1[2u];
                    _6681[3] = _4349._m1[3u];
                    if ((_6681[_38594 >> 7][(_38594 >> 5) & 3] & (1u << uint(_38594 & 31))) != 0u)
                    {
                        float3 _39244;
                        float3 _39245;
                        do
                        {
                            float3 _8034 = _4342._m1[_38594]._m0.xyz - _5168._m0;
                            float _8043 = fast::clamp(1.0 - (length(_8034) / _4342._m1[_38594]._m0.w), 0.0, 1.0);
                            if (_8043 <= 0.0)
                            {
                                _39245 = _38606;
                                _39244 = _38603;
                                break;
                            }
                            float3 _8057 = fast::normalize(_382._m2 * float4(_8034, 0.0)).xyz;
                            bool _8068 = _1083._m13 != 0;
                            float _8072 = dot(_8057, _38590);
                            float _39060;
                            if ((((_1083._m7 & 112) != int(0u)) || ((_1083._m7 & 8) != int(0u))) || _8068)
                            {
                                _39060 = abs(_8072);
                            }
                            else
                            {
                                _39060 = fast::max(0.0, _8072);
                            }
                            if ((_8043 * _39060) <= 0.0)
                            {
                                _39245 = _38606;
                                _39244 = _38603;
                                break;
                            }
                            float3 _8164 = (_4342._m1[_38594]._m1.xyz * _4342._m1[_38594]._m1.w) * _382._m13;
                            float3 _8177 = powr(fast::max(mix(float3(dot(_8164, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _8164, float3(_382._m14)) * _8043, float3(0.0)), float3(2.2000000476837158203125));
                            float _39118;
                            do
                            {
                                if (_4342._m1[_38594]._m2.x < 0.0)
                                {
                                    _39118 = 1.0;
                                    break;
                                }
                                float2 _8240 = float2(int2(_3396.get_width(), _3396.get_height()));
                                float2 _8247 = _4342._m1[_38594]._m2 / _8240;
                                float3 _8257 = _5168._m0 - _4342._m1[_38594]._m0.xyz;
                                float _8269 = ((_4342._m1[_38594]._m0.w * 3.0) * (length(_8257) / _4342._m1[_38594]._m0.w)) * 0.004999999888241291046142578125;
                                float3 _8291 = (_5168._m0 + ((_5168._m1 * _8269) * (1.0 - fast::max(dot(_5168._m1, fast::normalize(-_8257)), 0.0)))) - _4342._m1[_38594]._m0.xyz;
                                float _8297 = length(_8291) / _4342._m1[_38594]._m0.w;
                                float3 _8428 = abs(_8291);
                                float _8430 = _8428.x;
                                float _8432 = _8428.y;
                                bool _8433 = _8430 >= _8432;
                                bool _8441;
                                if (_8433)
                                {
                                    _8441 = _8430 >= _8428.z;
                                }
                                else
                                {
                                    _8441 = _8433;
                                }
                                int _39063;
                                if (_8441)
                                {
                                    _39063 = (_8291.x > 0.0) ? 0 : 1;
                                }
                                else
                                {
                                    bool _8467 = _8432 >= _8430;
                                    bool _8475;
                                    if (_8467)
                                    {
                                        _8475 = _8432 >= _8428.z;
                                    }
                                    else
                                    {
                                        _8475 = _8467;
                                    }
                                    int _39065;
                                    if (_8475)
                                    {
                                        _39065 = (_8291.y > 0.0) ? 2 : 3;
                                    }
                                    else
                                    {
                                        _39065 = (_8291.z > 0.0) ? 4 : 5;
                                    }
                                    _39063 = _39065;
                                }
                                float3 _39068;
                                float3 _39073;
                                if (_39063 == 0)
                                {
                                    _39073 = float3(0.0, -1.0, 0.0);
                                    _39068 = float3(0.0, 0.0, -1.0);
                                }
                                else
                                {
                                    float3 _39069;
                                    float3 _39074;
                                    if (_39063 == 1)
                                    {
                                        _39074 = float3(0.0, -1.0, 0.0);
                                        _39069 = float3(0.0, 0.0, 1.0);
                                    }
                                    else
                                    {
                                        float3 _39070;
                                        float3 _39075;
                                        if (_39063 == 2)
                                        {
                                            _39075 = float3(0.0, 0.0, 1.0);
                                            _39070 = float3(1.0, 0.0, 0.0);
                                        }
                                        else
                                        {
                                            bool _8539 = _39063 == 3;
                                            float3 _39071;
                                            if (_8539)
                                            {
                                                _39071 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                _39071 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_39063 == 4));
                                            }
                                            _39075 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_8539));
                                            _39070 = _39071;
                                        }
                                        _39074 = _39075;
                                        _39069 = _39070;
                                    }
                                    _39073 = _39074;
                                    _39068 = _39069;
                                }
                                float2 _8309 = float2(0.5) / _8240;
                                float2 _8312 = _8247 + _8309;
                                float2 _8318 = (_8247 + float2(0.03125)) - _8309;
                                float _8325 = _8043 * fast::clamp(1.0 - (_5425 * 0.00048828125), 0.0, 1.0);
                                int _39078;
                                if (_8325 > 0.300000011920928955078125)
                                {
                                    _39078 = 1;
                                }
                                else
                                {
                                    _39078 = (_8325 > 0.100000001490116119384765625) ? 2 : 4;
                                }
                                int _8338 = max(1, (_382._m18 / _39078));
                                float _39080;
                                _39080 = 0.0;
                                float _8412;
                                for (int _39079 = 0; _39079 < _8338; _39080 = _8412, _39079++)
                                {
                                    float3 _8384 = _8291 + (((_39068 * ((_6401 * _3661[_39079].x) - (_6399 * _3661[_39079].y))) - (_39073 * ((_6399 * _3661[_39079].x) + (_6401 * _3661[_39079].y)))) * _8269);
                                    float3 _8556 = abs(_8384);
                                    float _8558 = _8556.x;
                                    float _8560 = _8556.y;
                                    bool _8561 = _8558 >= _8560;
                                    bool _8569;
                                    if (_8561)
                                    {
                                        _8569 = _8558 >= _8556.z;
                                    }
                                    else
                                    {
                                        _8569 = _8561;
                                    }
                                    float _39081;
                                    float _39086;
                                    float _39091;
                                    int _39096;
                                    if (_8569)
                                    {
                                        bool _8575 = _8384.x > 0.0;
                                        float _39082;
                                        if (_8575)
                                        {
                                            _39082 = -_8384.z;
                                        }
                                        else
                                        {
                                            _39082 = _8384.z;
                                        }
                                        _39096 = _8575 ? 0 : 1;
                                        _39091 = _8558;
                                        _39086 = -_8384.y;
                                        _39081 = _39082;
                                    }
                                    else
                                    {
                                        bool _8595 = _8560 >= _8558;
                                        bool _8603;
                                        if (_8595)
                                        {
                                            _8603 = _8560 >= _8556.z;
                                        }
                                        else
                                        {
                                            _8603 = _8595;
                                        }
                                        float _39083;
                                        float _39088;
                                        float _39093;
                                        int _39098;
                                        if (_8603)
                                        {
                                            bool _8609 = _8384.y > 0.0;
                                            float _39089;
                                            if (_8609)
                                            {
                                                _39089 = _8384.z;
                                            }
                                            else
                                            {
                                                _39089 = -_8384.z;
                                            }
                                            _39098 = _8609 ? 2 : 3;
                                            _39093 = _8560;
                                            _39088 = _39089;
                                            _39083 = _8384.x;
                                        }
                                        else
                                        {
                                            bool _8627 = _8384.z > 0.0;
                                            float _39085;
                                            if (_8627)
                                            {
                                                _39085 = _8384.x;
                                            }
                                            else
                                            {
                                                _39085 = -_8384.x;
                                            }
                                            _39098 = _8627 ? 4 : 5;
                                            _39093 = _8556.z;
                                            _39088 = -_8384.y;
                                            _39083 = _39085;
                                        }
                                        _39096 = _39098;
                                        _39091 = _39093;
                                        _39086 = _39088;
                                        _39081 = _39083;
                                    }
                                    float2 _8652 = (float2(_39081, _39086) / float2(2.0 * _39091)) + float2(0.5);
                                    _8652.y = 1.0 - _8652.y;
                                    float3 _8408 = float3(fast::clamp(_8247 + (_8652 * float2(0.03125)), _8312, _8318), _8297);
                                    float _39101;
                                    do
                                    {
                                        if (_39096 == 0)
                                        {
                                            _39101 = _3396.sample_compare(_3396Smplr, _8408.xy, _8297);
                                            break;
                                        }
                                        else
                                        {
                                            if (_39096 == 1)
                                            {
                                                _39101 = _3407.sample_compare(_3407Smplr, _8408.xy, _8297);
                                                break;
                                            }
                                            else
                                            {
                                                if (_39096 == 2)
                                                {
                                                    _39101 = _3418.sample_compare(_3418Smplr, _8408.xy, _8297);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_39096 == 3)
                                                    {
                                                        _39101 = _3429.sample_compare(_3429Smplr, _8408.xy, _8297);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_39096 == 4)
                                                        {
                                                            _39101 = _3440.sample_compare(_3440Smplr, _8408.xy, _8297);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            _39101 = _3447.sample_compare(_3447Smplr, _8408.xy, _8297);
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
                                    _8412 = _39080 + _39101;
                                }
                                _39118 = _39080 / float(_8338);
                                break;
                            } while(false);
                            if (_39118 <= 0.0)
                            {
                                _39245 = _38606;
                                _39244 = _38603;
                                break;
                            }
                            bool _8105 = !_8068;
                            bool _8111;
                            if (_8105)
                            {
                                _8111 = _382._m19 != 0;
                            }
                            else
                            {
                                _8111 = _8105;
                            }
                            float _39231;
                            if (_8111)
                            {
                                float _39198;
                                do
                                {
                                    float3 _8746 = fast::normalize(float3(dot(_8057, _5168._m4), dot(_8057, _5168._m5), dot(_8057, _5168._m3)));
                                    float2 _8759 = ((_8746.xy / float2(fast::max(_8746.z, 0.100000001490116119384765625))) * _6008) * _6008;
                                    float _8765 = length(_8759) / exp2(_5430.y);
                                    float _8867 = fast::clamp((_8765 - 0.5) * 0.666666686534881591796875, 0.0, 1.0);
                                    if (_8867 <= 0.0)
                                    {
                                        _39198 = 1.0;
                                        break;
                                    }
                                    float3 _8874 = float3(_37292, 1.0);
                                    float4 _8876 = _1059.sample(_1059Smplr, _8874.xy, uint(rint(_8874.z)), level(_5430.y));
                                    float _8877 = _8876.w;
                                    float _8778 = 1.0 - _8877;
                                    float _8781 = _8867 * _8778;
                                    float _8798 = fast::clamp(ceil(((_8765 * _8781) * 2.0) * _382._m21), 1.0, 16.0 * _382._m21);
                                    float3 _8815 = float3((_8759 * _8781) * (float2(1.0) / float2(int3(_1059.get_width(), _1059.get_height(), _1059.get_array_size()).xy)), _8778) / float3(_8798);
                                    float _39193;
                                    float3 _39196;
                                    _39196 = float3(_37292, _8877);
                                    _39193 = 0.0;
                                    int _39192 = 0;
                                    for (;;)
                                    {
                                        bool _8827 = _39192 < int(_8798);
                                        bool _8833;
                                        if (_8827)
                                        {
                                            _8833 = (_39193 * 32.0) < 1.0;
                                        }
                                        else
                                        {
                                            _8833 = _8827;
                                        }
                                        if (_8833)
                                        {
                                            float3 _8837 = _39196 + _8815;
                                            float3 _8884 = float3(_8837.xy, 1.0);
                                            _39196 = _8837;
                                            _39193 = fast::max(_39193, _1059.sample(_1059Smplr, _8884.xy, uint(rint(_8884.z)), level(_5430.y)).w - _8837.z);
                                            _39192++;
                                            continue;
                                        }
                                        else
                                        {
                                            break;
                                        }
                                    }
                                    _39198 = fast::clamp(1.0 - (_39193 * 32.0), 0.0, 1.0);
                                    break;
                                } while(false);
                                float _8118 = _39118 * _39198;
                                if (_8118 <= 0.0)
                                {
                                    _39245 = _38606;
                                    _39244 = _38603;
                                    break;
                                }
                                _39231 = _8118;
                            }
                            else
                            {
                                _39231 = _39118;
                            }
                            float _8906 = fast::max(0.0, _8072);
                            float3 _8911 = fast::normalize(_8057 + _5421);
                            float _8924 = fast::max(0.0, dot(_5421, _38590));
                            float _8926 = _38589.w + 2.0;
                            float _8927 = 2.0 / _8926;
                            float _8933 = 1.0 - _8927;
                            float _8986 = 1.0 - fast::clamp(fast::max(0.0, dot(_8911, _5421)), 0.0, 1.0);
                            float _8989 = _8986 * _8986;
                            _39245 = _38606 + ((_8177 * _39060) * _39231);
                            _39244 = _38603 + (((_8177 * _39231) * (_33490.xyz + (fast::max(float3(0.0), float3(fast::clamp(50.0 * fast::max(_6513, fast::max(_6515, _6517)), 0.0, 1.0)) - _33490.xyz) * ((_8989 * _8989) * _8986)))) * ((((_8926 * 0.5) * powr(fast::max(0.0, dot(_8911, _38590)), _38589.w)) * (0.5 / fast::max((_8924 * sqrt(((_8906 * _8906) * _8933) + _8927)) + (_8906 * sqrt(((_8924 * _8924) * _8933) + _8927)), 9.9999997473787516355514526367188e-05))) * _8906));
                            break;
                        } while(false);
                        _39683 = _39245;
                        _39682 = _39244;
                    }
                    else
                    {
                        _39683 = _38606;
                        _39682 = _38603;
                    }
                }
                float3 _38657;
                do
                {
                    float4 _9105 = _1471.sample(_1471Smplr, _5168._m7);
                    float3 _9113 = ((_9105.xyz * 2.0) - float3(1.0)) * _382._m15;
                    float _9031 = length(_9113);
                    if (_9031 == 0.0)
                    {
                        _38657 = _38606;
                        break;
                    }
                    float _9057 = _9031 * ((dot(_5168._m3, fast::normalize(float3x3(_382._m2[0].xyz, _382._m2[1].xyz, _382._m2[2].xyz) * _9113)) < (-0.25)) ? 0.25 : 1.0);
                    if (_9057 == 0.0)
                    {
                        _38657 = _38606;
                        break;
                    }
                    float3 _9073 = (_5168._m0 * 0.0500000007450580596923828125) + float3(float(_382._m11) * 0.0005000000237487256526947021484375);
                    float3 _9128 = floor(_9073);
                    float3 _9131 = _9073 - _9128;
                    float3 _9139 = (_9131 * _9131) * (float3(3.0) - (_9131 * 2.0));
                    float3 _9213 = fract(_9128 * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _9222 = _9213 + float3(dot(_9213, _9213.yxz + float3(19.1900005340576171875)));
                    float _9224 = _9222.x;
                    float _9226 = _9222.y;
                    float _9229 = _9222.z;
                    float3 _9256 = fract((_9128 + float3(1.0, 0.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _9265 = _9256 + float3(dot(_9256, _9256.yxz + float3(19.1900005340576171875)));
                    float _9267 = _9265.x;
                    float _9269 = _9265.y;
                    float _9272 = _9265.z;
                    float _9153 = _9139.x;
                    float3 _9299 = fract((_9128 + float3(0.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _9308 = _9299 + float3(dot(_9299, _9299.yxz + float3(19.1900005340576171875)));
                    float _9310 = _9308.x;
                    float _9312 = _9308.y;
                    float _9315 = _9308.z;
                    float3 _9342 = fract((_9128 + float3(1.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _9351 = _9342 + float3(dot(_9342, _9342.yxz + float3(19.1900005340576171875)));
                    float _9353 = _9351.x;
                    float _9355 = _9351.y;
                    float _9358 = _9351.z;
                    float _9171 = _9139.z;
                    float3 _9385 = fract((_9128 + float3(0.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _9394 = _9385 + float3(dot(_9385, _9385.yxz + float3(19.1900005340576171875)));
                    float _9396 = _9394.x;
                    float _9398 = _9394.y;
                    float _9401 = _9394.z;
                    float3 _9428 = fract((_9128 + float3(1.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _9437 = _9428 + float3(dot(_9428, _9428.yxz + float3(19.1900005340576171875)));
                    float _9439 = _9437.x;
                    float _9441 = _9437.y;
                    float _9444 = _9437.z;
                    float3 _9471 = fract((_9128 + float3(0.0, 1.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _9480 = _9471 + float3(dot(_9471, _9471.yxz + float3(19.1900005340576171875)));
                    float _9482 = _9480.x;
                    float _9484 = _9480.y;
                    float _9487 = _9480.z;
                    float3 _9514 = fract((_9128 + float3(1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _9523 = _9514 + float3(dot(_9514, _9514.yxz + float3(19.1900005340576171875)));
                    float _9525 = _9523.x;
                    float _9527 = _9523.y;
                    float _9530 = _9523.z;
                    float _9208 = mix(mix(mix(dot(_9131, float3(-1.0) + (fract(float3((_9224 + _9226) * _9229, (_9224 + _9229) * _9226, (_9226 + _9229) * _9224)) * 2.0)), dot(_9131 - float3(1.0, 0.0, 0.0), float3(-1.0) + (fract(float3((_9267 + _9269) * _9272, (_9267 + _9272) * _9269, (_9269 + _9272) * _9267)) * 2.0)), _9153), mix(dot(_9131 - float3(0.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_9310 + _9312) * _9315, (_9310 + _9315) * _9312, (_9312 + _9315) * _9310)) * 2.0)), dot(_9131 - float3(1.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_9353 + _9355) * _9358, (_9353 + _9358) * _9355, (_9355 + _9358) * _9353)) * 2.0)), _9153), _9171), mix(mix(dot(_9131 - float3(0.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_9396 + _9398) * _9401, (_9396 + _9401) * _9398, (_9398 + _9401) * _9396)) * 2.0)), dot(_9131 - float3(1.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_9439 + _9441) * _9444, (_9439 + _9444) * _9441, (_9441 + _9444) * _9439)) * 2.0)), _9153), mix(dot(_9131 - float3(0.0, 1.0, 1.0), float3(-1.0) + (fract(float3((_9482 + _9484) * _9487, (_9482 + _9487) * _9484, (_9484 + _9487) * _9482)) * 2.0)), dot(_9131 - float3(1.0), float3(-1.0) + (fract(float3((_9525 + _9527) * _9530, (_9525 + _9530) * _9527, (_9527 + _9530) * _9525)) * 2.0)), _9153), _9171), _9139.y);
                    _38657 = _38606 + fast::max(float3(0.0), ((_6837 + _38606) * _9057) * fast::clamp(powr(1.019999980926513671875 - abs(_9208), 5.0), 0.0, 1.0));
                    break;
                } while(false);
                bool _9580 = (_1083._m7 & 112) != int(0u);
                bool _9584 = (_1083._m7 & 8) != int(0u);
                bool _9587 = _1083._m13 != 0;
                float _9725 = 1.0 - fast::clamp(_6385 * 0.001953125, 0.0, 1.0);
                float3 _38659;
                float3 _38660;
                _38660 = _38657;
                _38659 = _38603;
                float3 _39696;
                float3 _39697;
                float _39860;
                float _38935;
                for (int _38658 = 0; _38658 < _382._m27; _38935 = _39860, _38660 = _39697, _38659 = _39696, _38658++)
                {
                    float3 _9609 = fast::normalize(_382._m2 * float4(_382._m29[_38658]._m0.xyz, 0.0)).xyz;
                    float _9613 = dot(_9609, _38590);
                    float _38903;
                    if ((_9580 || _9584) || _9587)
                    {
                        _38903 = abs(_9613);
                    }
                    else
                    {
                        _38903 = fast::max(0.0, _9613);
                    }
                    if (_38903 <= 0.0)
                    {
                        _39860 = _38935;
                        _39697 = _38660;
                        _39696 = _38659;
                        continue;
                    }
                    float _38952;
                    if (_382._m29[_38658]._m5 > 0.0)
                    {
                        float _9769 = mix(1.0, _2840.sample(_2840Smplr, (((_5168._m0.xy + (_382._m41.xy * (_382._m41.z - _5168._m0.z))) - _382._m40.xy) * _382._m40.zw), level(0.0)).x, _382._m29[_38658]._m5 * fast::clamp(1.0 - ((_5168._m0.z - _382._m41.z) * _382._m41.w), 0.0, 1.0));
                        if (_9769 <= 0.0)
                        {
                            _39860 = _38935;
                            _39697 = _38660;
                            _39696 = _38659;
                            continue;
                        }
                        _38952 = _9769;
                    }
                    else
                    {
                        _38952 = 1.0;
                    }
                    float _38930;
                    do
                    {
                        if (_382._m29[_38658]._m3 == 0)
                        {
                            _38930 = 1.0;
                            break;
                        }
                        float2 _9821 = float2(1.0) / float2(int3(_2956.get_width(), _2956.get_height(), _2956.get_array_size()).xy);
                        bool _38922;
                        float _38931;
                        int _38906 = 0;
                        for (;;)
                        {
                            if (_38906 < _382._m29[_38658]._m3)
                            {
                                int _9904 = _38906 / 4;
                                int _9906 = spvSMod(_38906, 4);
                                float4 _9922 = _382._m29[_38658]._m7[_38906] * float4(_5168._m0 + (_6783 * _382._m29[_38658]._m2[_9904][_9906]), 1.0);
                                float _9925 = _9922.x * 0.5;
                                float _9926 = _9925 + 0.5;
                                float _9929 = _9922.y * 0.5;
                                float _9930 = 0.5 - _9929;
                                float _9932 = _9922.z;
                                float3 _9933 = float3(_9926, _9930, _9932);
                                float _9949 = _9821.x * 2.0;
                                float _9950 = fast::min(fast::min(_9926, _9930), fast::min(0.5 - _9925, _9929 + 0.5)) - _9949;
                                if ((isunordered(_9950, 0.0) || _9950 < 0.0))
                                {
                                    _38906++;
                                    continue;
                                }
                                float _9998 = float(_382._m29[_38658]._m4 + _38906);
                                int _38907;
                                float _38908;
                                _38908 = 0.0;
                                _38907 = -1;
                                float _38929;
                                for (; _38907 <= 1; _38908 = _38929, _38907++)
                                {
                                    _38929 = _38908;
                                    for (int _38927 = -1; _38927 <= 1; )
                                    {
                                        float4 _10025 = float4(_9933.xy + (float2(float(_38907), float(_38927)) * _9821), _9998, _9932);
                                        _38929 += _2956.sample_compare(_2956Smplr, _10025.xy, uint(rint(_10025.z)), _9932);
                                        _38927++;
                                        continue;
                                    }
                                }
                                float _10039 = _38908 * 0.111111111938953399658203125;
                                int _9970 = _38906 + 1;
                                bool _9976 = _382._m29[_38658]._m6 > 0.0;
                                float _38909;
                                if ((_9970 == _382._m29[_38658]._m3) && _9976)
                                {
                                    _38909 = mix(1.0, _10039, fast::clamp(_9950 / _382._m29[_38658]._m6, 0.0, 1.0));
                                }
                                else
                                {
                                    _38909 = _10039;
                                }
                                float _9846 = _9950 * 10.0;
                                bool _9848 = _9846 < 1.0;
                                bool _9855;
                                if (_9848)
                                {
                                    _9855 = _9970 < _382._m29[_38658]._m3;
                                }
                                else
                                {
                                    _9855 = _9848;
                                }
                                float _38919;
                                if (_9855)
                                {
                                    float4 _10064 = _382._m29[_38658]._m7[_9970] * float4(_5168._m0 + (_6783 * _382._m29[_38658]._m2[_9970 / 4][spvSMod(_9970, 4)]), 1.0);
                                    float _10067 = _10064.x * 0.5;
                                    float _10068 = _10067 + 0.5;
                                    float _10071 = _10064.y * 0.5;
                                    float _10072 = 0.5 - _10071;
                                    float _10074 = _10064.z;
                                    float3 _10075 = float3(_10068, _10072, _10074);
                                    float _10092 = fast::min(fast::min(_10068, _10072), fast::min(0.5 - _10067, _10071 + 0.5)) - _9949;
                                    float _38920;
                                    if (_10092 >= 0.0)
                                    {
                                        float _10140 = float(_382._m29[_38658]._m4 + _9970);
                                        int _38914;
                                        float _38915;
                                        _38915 = 0.0;
                                        _38914 = -1;
                                        float _38926;
                                        for (; _38914 <= 1; _38915 = _38926, _38914++)
                                        {
                                            _38926 = _38915;
                                            for (int _38924 = -1; _38924 <= 1; )
                                            {
                                                float4 _10167 = float4(_10075.xy + (float2(float(_38914), float(_38924)) * _9821), _10140, _10074);
                                                _38926 += _2956.sample_compare(_2956Smplr, _10167.xy, uint(rint(_10167.z)), _10074);
                                                _38924++;
                                                continue;
                                            }
                                        }
                                        float _10181 = _38915 * 0.111111111938953399658203125;
                                        float _38916;
                                        if (((_38906 + 2) == _382._m29[_38658]._m3) && _9976)
                                        {
                                            _38916 = mix(1.0, _10181, fast::clamp(_10092 / _382._m29[_38658]._m6, 0.0, 1.0));
                                        }
                                        else
                                        {
                                            _38916 = _10181;
                                        }
                                        _38920 = mix(_38916, _38909, _9846);
                                    }
                                    else
                                    {
                                        float _38921;
                                        if (_9976)
                                        {
                                            _38921 = mix(1.0, _38909, _9846);
                                        }
                                        else
                                        {
                                            _38921 = _38909;
                                        }
                                        _38920 = _38921;
                                    }
                                    _38919 = _38920;
                                }
                                else
                                {
                                    _38919 = _38909;
                                }
                                _38931 = _38919;
                                _38922 = true;
                                break;
                            }
                            else
                            {
                                _38931 = _38935;
                                _38922 = false;
                                break;
                            }
                        }
                        if (_38922)
                        {
                            _38930 = _38931;
                            break;
                        }
                        _38930 = 1.0;
                        break;
                    } while(false);
                    float _9655 = _38952 * _38930;
                    if (_9655 <= 0.0)
                    {
                        _39860 = _38930;
                        _39697 = _38660;
                        _39696 = _38659;
                        continue;
                    }
                    bool _9661 = !_9587;
                    bool _9667;
                    if (_9661)
                    {
                        _9667 = _382._m19 != 0;
                    }
                    else
                    {
                        _9667 = _9661;
                    }
                    bool _9673;
                    if (_9667)
                    {
                        _9673 = _6008 != 0.0;
                    }
                    else
                    {
                        _9673 = _9667;
                    }
                    float _39050;
                    if (_9673 && (_9725 > 0.0))
                    {
                        float _39005;
                        do
                        {
                            float3 _10219 = fast::normalize(float3(dot(_9609, _5168._m4), dot(_9609, _5168._m5), dot(_9609, _5168._m3)));
                            float2 _10232 = ((_10219.xy / float2(fast::max(_10219.z, 0.100000001490116119384765625))) * _6008) * _6008;
                            float _10238 = length(_10232) / exp2(_5430.y);
                            float _10340 = fast::clamp((_10238 - 0.5) * 0.666666686534881591796875, 0.0, 1.0);
                            if (_10340 <= 0.0)
                            {
                                _39005 = 1.0;
                                break;
                            }
                            float3 _10347 = float3(_37292, 1.0);
                            float4 _10349 = _1059.sample(_1059Smplr, _10347.xy, uint(rint(_10347.z)), level(_5430.y));
                            float _10350 = _10349.w;
                            float _10251 = 1.0 - _10350;
                            float _10254 = _10340 * _10251;
                            float _10271 = fast::clamp(ceil(((_10238 * _10254) * 2.0) * _382._m21), 1.0, 16.0 * _382._m21);
                            float3 _10288 = float3((_10232 * _10254) * (float2(1.0) / float2(int3(_1059.get_width(), _1059.get_height(), _1059.get_array_size()).xy)), _10251) / float3(_10271);
                            float _39000;
                            float3 _39003;
                            _39003 = float3(_37292, _10350);
                            _39000 = 0.0;
                            int _38999 = 0;
                            for (;;)
                            {
                                bool _10300 = _38999 < int(_10271);
                                bool _10306;
                                if (_10300)
                                {
                                    _10306 = (_39000 * 32.0) < 1.0;
                                }
                                else
                                {
                                    _10306 = _10300;
                                }
                                if (_10306)
                                {
                                    float3 _10310 = _39003 + _10288;
                                    float3 _10357 = float3(_10310.xy, 1.0);
                                    _39003 = _10310;
                                    _39000 = fast::max(_39000, _1059.sample(_1059Smplr, _10357.xy, uint(rint(_10357.z)), level(_5430.y)).w - _10310.z);
                                    _38999++;
                                    continue;
                                }
                                else
                                {
                                    break;
                                }
                            }
                            _39005 = fast::clamp(1.0 - (_39000 * 32.0), 0.0, 1.0);
                            break;
                        } while(false);
                        float _9685 = _9655 * mix(1.0, _39005, _9725);
                        if (_9685 <= 0.0)
                        {
                            _39860 = _38930;
                            _39697 = _38660;
                            _39696 = _38659;
                            continue;
                        }
                        _39050 = _9685;
                    }
                    else
                    {
                        _39050 = _9655;
                    }
                    float3 _10380 = (_382._m29[_38658]._m1.xyz * _382._m29[_38658]._m1.w) * _382._m13;
                    float3 _10393 = powr(fast::max(mix(float3(dot(_10380, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _10380, float3(_382._m14)), float3(0.0)), float3(2.2000000476837158203125));
                    float _10412 = fast::max(0.0, _9613);
                    float3 _10417 = fast::normalize(_9609 + _5421);
                    float _10430 = fast::max(0.0, dot(_5421, _38590));
                    float _10432 = _38589.w + 2.0;
                    float _10433 = 2.0 / _10432;
                    float _10439 = 1.0 - _10433;
                    float _10492 = 1.0 - fast::clamp(fast::max(0.0, dot(_10417, _5421)), 0.0, 1.0);
                    float _10495 = _10492 * _10492;
                    _39860 = _38930;
                    _39697 = _38660 + ((_10393 * _38903) * _39050);
                    _39696 = _38659 + (((_10393 * _39050) * (_33490.xyz + (fast::max(float3(0.0), float3(fast::clamp(50.0 * fast::max(_6513, fast::max(_6515, _6517)), 0.0, 1.0)) - _33490.xyz) * ((_10495 * _10495) * _10492)))) * ((((_10432 * 0.5) * powr(fast::max(0.0, dot(_10417, _38590)), _38589.w)) * (0.5 / fast::max((_10430 * sqrt(((_10412 * _10412) * _10439) + _10433)) + (_10412 * sqrt(((_10430 * _10430) * _10439) + _10433)), 9.9999997473787516355514526367188e-05))) * _10412));
                }
                _38686 = _38590;
                _38682 = _33490;
                _38667 = _38659;
                _38662 = _38660;
                _38661 = _6837;
            }
            else
            {
                _38686 = _37244;
                _38682 = _37254;
                _38667 = float3(0.0);
                _38662 = float3(0.0);
                _38661 = float3(0.0);
            }
            float3 _38676;
            float3 _38677;
            float3 _38678;
            if (_6387 > 0.0)
            {
                float3 _6425 = float3(_6387);
                bool _10543;
                if (_5360)
                {
                    _10543 = (_1083._m7 & 120) == 0;
                }
                else
                {
                    _10543 = _5360;
                }
                float3 _10546 = fast::normalize(_5168._m1);
                float3 _38664;
                _38664 = float3(0.0);
                float3 _39698;
                for (int _38663 = 0; _38663 < _382._m27; _38664 = _39698, _38663++)
                {
                    float _10559 = dot(_382._m29[_38663]._m0.xyz, _10546);
                    float _38881;
                    if (_10543)
                    {
                        _38881 = fast::max(0.0, _10559);
                    }
                    else
                    {
                        _38881 = abs(_10559);
                    }
                    if (_38881 <= 0.0)
                    {
                        _39698 = _38664;
                        continue;
                    }
                    float _38883;
                    if (_382._m29[_38663]._m5 > 0.0)
                    {
                        _38883 = mix(1.0, _2840.sample(_2840Smplr, (((_5168._m0.xy + (_382._m41.xy * (_382._m41.z - _5168._m0.z))) - _382._m40.xy) * _382._m40.zw), level(0.0)).x, _382._m29[_38663]._m5 * fast::clamp(1.0 - ((_5168._m0.z - _382._m41.z) * _382._m41.w), 0.0, 1.0));
                    }
                    else
                    {
                        _38883 = 1.0;
                    }
                    float _38896;
                    if (_38883 > 0.0)
                    {
                        float _38886;
                        do
                        {
                            int _10675 = _382._m29[_38663]._m3 - 1;
                            if (_10675 < 0)
                            {
                                _38886 = 1.0;
                                break;
                            }
                            float4 _10756 = _382._m29[_38663]._m7[_10675] * float4(_5168._m0 + (_10546 * _382._m29[_38663]._m2[_10675 / 4][spvSMod(_10675, 4)]), 1.0);
                            float _10759 = _10756.x * 0.5;
                            float _10760 = _10759 + 0.5;
                            float _10763 = _10756.y * 0.5;
                            float _10764 = 0.5 - _10763;
                            float _10766 = _10756.z;
                            float _10784 = fast::min(fast::min(_10760, _10764), fast::min(0.5 - _10759, _10763 + 0.5)) - ((float2(1.0) / float2(int3(_2956.get_width(), _2956.get_height(), _2956.get_array_size()).xy)).x * 2.0);
                            if ((isunordered(_10784, 0.0) || _10784 < 0.0))
                            {
                                _38886 = 1.0;
                                break;
                            }
                            float4 _10711 = float4(_10760, _10764, float(_382._m29[_38663]._m4 + _10675), _10766);
                            float _10713 = _2956.sample_compare(_2956Smplr, _10711.xy, uint(rint(_10711.z)), _10766);
                            float _38885;
                            if (_382._m29[_38663]._m6 > 0.0)
                            {
                                _38885 = mix(1.0, _10713, fast::clamp(_10784 / _382._m29[_38663]._m6, 0.0, 1.0));
                            }
                            else
                            {
                                _38885 = _10713;
                            }
                            _38886 = _38885;
                            break;
                        } while(false);
                        _38896 = _38883 * _38886;
                    }
                    else
                    {
                        _38896 = _38883;
                    }
                    float3 _10806 = (_382._m29[_38663]._m1.xyz * _382._m29[_38663]._m1.w) * _382._m13;
                    _39698 = _38664 + ((powr(fast::max(mix(float3(dot(_10806, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _10806, float3(_382._m14)), float3(0.0)), float3(2.2000000476837158203125)) * _38881) * _38896);
                }
                _38678 = mix(_38661, _5168._m9, _6425);
                _38677 = mix(_38662, _5168._m10 + _38664, _6425);
                _38676 = _38667 * (1.0 - _6387);
            }
            else
            {
                _38678 = _38661;
                _38677 = _38662;
                _38676 = _38667;
            }
            float3 _5486 = _38678 + _38677;
            float4 _5488 = out.m_5200;
            float3 _10840 = powr(fast::max((powr(fast::max(_5488.xyz, float3(0.0)), float3(2.2000000476837158203125)) * _5486) + _38676, float3(0.0)), float3(0.4545454680919647216796875));
            out.m_5200.x = _10840.x;
            out.m_5200.y = _10840.y;
            out.m_5200.z = _10840.z;
            if ((_1083._m7 & 65536) != int(0u))
            {
                float4 _10845 = _1486.sample(_1486Smplr, _5168._m7);
                float3 _38729;
                do
                {
                    float _10874 = 1.0 - _6387;
                    if (_10874 <= 0.0)
                    {
                        _38729 = out.m_5200.xyz;
                        break;
                    }
                    float3 _10885 = float3(_37292, 2.0);
                    float4 _10886 = _1059.sample(_1059Smplr, _10885.xy, uint(rint(_10885.z)));
                    float3x3 _10898 = transpose(float3x3(_382._m2[0].xyz, _382._m2[1].xyz, _382._m2[2].xyz));
                    float3 _10905 = _10898 * reflect(-_5421, _38686);
                    float _10971 = _10905.z;
                    float _10997 = fast::max(dot(_10905, _382._m31.xyz), 0.0);
                    float _11001 = 1.0 - abs(_10971);
                    float _38726;
                    do
                    {
                        if (_382._m7.z <= 0.0)
                        {
                            _38726 = 0.0;
                            break;
                        }
                        float3 _11056 = fast::normalize(_10905);
                        float _11058 = _11056.z;
                        float _38725;
                        if (_11058 > 0.0)
                        {
                            float3 _11122 = -(_10898 * _382._m2[3].xyz);
                            float _11062 = _11122.z;
                            _38725 = fast::clamp((fast::max(_382._m35 - _11062, 0.0) + (_382._m37 * exp((-fast::max(fast::max(_11062, _382._m35) - _382._m35, 0.0)) / _382._m37))) / (_11058 * _382._m7.y), 0.0, 1.0);
                        }
                        else
                        {
                            _38725 = 1.0;
                        }
                        _38726 = ((_382._m6.w * _382._m34) * (1.0 - smoothstep(0.0, _382._m7.z, _11058))) * mix(_38725, 1.0, _382._m36);
                        break;
                    } while(false);
                    float3 _38728;
                    _38728 = float3(0.0);
                    for (int _38727 = 0; _38727 < _382._m27; )
                    {
                        float3 _11186 = (_382._m29[_38727]._m1.xyz * _382._m29[_38727]._m1.w) * _382._m13;
                        _38728 += (powr(fast::max(mix(float3(dot(_11186, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _11186, float3(_382._m14)), float3(0.0)), float3(2.2000000476837158203125)) * fast::max(_382._m29[_38727]._m0.z, 0.0));
                        _38727++;
                        continue;
                    }
                    float3 _10922 = mix(_38728 * float3(0.1500000059604644775390625, 0.1599999964237213134765625, 0.0900000035762786865234375), powr(fast::max(mix((_954.sample(_954Smplr, float3(-_10905.x, _10905.y, _10971), level(fast::clamp(7.0 - log2(_38682.w + 1.0), 0.0, 6.0))).xyz * _382._m30.xyz) + (_382._m33.xyz * ((((((_10997 * _10997) * _10997) * _10997) * _11001) * _11001) + (0.5 * powr(_10997, 64.0)))), _382._m6.xyz, float3(fast::max(_38726, _382._m6.w * _382._m30.w))), float3(0.0)), float3(2.2000000476837158203125)), float3(smoothstep(-0.100000001490116119384765625, 0.100000001490116119384765625, _10971)));
                    float _11207 = 1.0 - fast::clamp(dot(_38686, _5421), 0.0, 1.0);
                    float _11210 = _11207 * _11207;
                    _38729 = powr(fast::max(powr(fast::max(out.m_5200.xyz, float3(0.0)), float3(2.2000000476837158203125)) + (((((_38682.xyz + (fast::max(float3(0.0), float3(fast::clamp(50.0 * fast::max(_38682.x, fast::max(_38682.y, _38682.z)), 0.0, 1.0)) - _38682.xyz) * ((_11210 * _11210) * _11207))) * mix(float3(dot(_10922, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _10922, float3(0.1500000059604644775390625))) * powr(_10886.w, 4.0)) * (1.0 - (_10845.x * _382._m16))) * _10874), float3(0.0)), float3(0.4545454680919647216796875));
                    break;
                } while(false);
                out.m_5200.x = _38729.x;
                out.m_5200.y = _38729.y;
                out.m_5200.z = _38729.z;
            }
            float _11251 = _382._m6.w * _382._m34;
            float3 _11325 = transpose(float3x3(_382._m2[0].xyz, _382._m2[1].xyz, _382._m2[2].xyz)) * _382._m2[3].xyz;
            float3 _11326 = -_11325;
            float _11278 = _11326.z;
            float _11282 = fast::min(_11278, _5168._m0.z);
            float _11286 = fast::max(_11278, _5168._m0.z);
            float _11289 = _11286 - _11282;
            float _38735;
            if (_11289 > 1.0)
            {
                _38735 = ((fast::min(_11286, _382._m35) - fast::min(_11282, _382._m35)) + (_382._m37 * (exp((-fast::max(fast::max(_11282, _382._m35) - _382._m35, 0.0)) / _382._m37) - exp((-fast::max(fast::max(_11286, _382._m35) - _382._m35, 0.0)) / _382._m37)))) / _11289;
            }
            else
            {
                _38735 = exp((-fast::max((0.5 * (_11282 + _11286)) - _382._m35, 0.0)) / _382._m37);
            }
            float _11265 = _11251 * smoothstep(_382._m7.x, fast::max(_382._m7.y, _382._m7.x + 1.0), _5425 * mix(_38735, 1.0, _382._m36));
            float4 _5533 = out.m_5200;
            float3 _5539 = float3(_11265);
            float3 _5540 = mix(_5533.xyz, _382._m6.xyz, _5539);
            out.m_5200.x = _5540.x;
            out.m_5200.y = _5540.y;
            out.m_5200.z = _5540.z;
            float _38740;
            do
            {
                if (_382._m6.w <= 0.0)
                {
                    _38740 = 0.0;
                    break;
                }
                float _38736;
                do
                {
                    if (_382._m28.y <= 0.0)
                    {
                        _38736 = 0.0;
                        break;
                    }
                    _38736 = smoothstep(_382._m28.x, fast::max(_382._m28.y, _382._m28.x + 1.0), distance(_11326, _5168._m0));
                    break;
                } while(false);
                float _38739;
                do
                {
                    if (_382._m7.w <= 0.0)
                    {
                        _38739 = 0.0;
                        break;
                    }
                    float _38738;
                    _38738 = 0.0;
                    for (int _38737 = 0; _38737 < 16; )
                    {
                        float2 _11493 = mix(_11326.xy, _5168._m0.xy, float2((float(_38737) + 0.5) * 0.0625));
                        float2 _11504 = fast::min(_11493 - _382._m8.xy, _382._m8.zw - _11493);
                        _38738 += (1.0 - smoothstep(0.0, _382._m7.w, fast::min(_11504.x, _11504.y)));
                        _38737++;
                        continue;
                    }
                    _38739 = 1.0 - exp(-(((_38738 * 0.375) * distance(_11326.xy, _5168._m0.xy)) / _382._m7.w));
                    break;
                } while(false);
                _38740 = _382._m6.w * fast::max(_38736, _38739);
                break;
            } while(false);
            bool _5553 = _38740 > 0.0;
            if (_5553)
            {
                float4 _5556 = out.m_5200;
                float3 _11544 = fast::normalize(_5168._m0 + _11325);
                float4 _11578 = _954.sample(_954Smplr, float3(-_11544.x, _11544.yz));
                float _11601 = fast::max(dot(_11544, _382._m31.xyz), 0.0);
                float _11605 = 1.0 - abs(_11544.z);
                float _38742;
                do
                {
                    if (_382._m7.z <= 0.0)
                    {
                        _38742 = 0.0;
                        break;
                    }
                    float3 _11660 = fast::normalize(_11544);
                    float _11662 = _11660.z;
                    float _38741;
                    if (_11662 > 0.0)
                    {
                        _38741 = fast::clamp((fast::max(_382._m35 - _11278, 0.0) + (_382._m37 * exp((-fast::max(fast::max(_11278, _382._m35) - _382._m35, 0.0)) / _382._m37))) / (_11662 * _382._m7.y), 0.0, 1.0);
                    }
                    else
                    {
                        _38741 = 1.0;
                    }
                    _38742 = (_11251 * (1.0 - smoothstep(0.0, _382._m7.z, _11662))) * mix(_38741, 1.0, _382._m36);
                    break;
                } while(false);
                float3 _5564 = mix(_5556.xyz, mix((_11578.xyz * _382._m30.xyz) + (_382._m33.xyz * ((((((_11601 * _11601) * _11601) * _11601) * _11605) * _11605) + (0.5 * powr(_11601, 64.0)))), _382._m6.xyz, float3(fast::max(_38742, _382._m6.w * _382._m30.w))), float3(_38740));
                out.m_5200.x = _5564.x;
                out.m_5200.y = _5564.y;
                out.m_5200.z = _5564.z;
            }
            if (_1083._m30 != 0)
            {
                do
                {
                    float _11761 = (1.0 - _11265) * (1.0 - _38740);
                    for (int _38743 = 0; _38743 < 2; _38743++)
                    {
                        if ((_1083._m30 & (1 << _38743)) == 0)
                        {
                            continue;
                        }
                        float4 _11784 = _5165.sample(_5165Smplr, (_5168._m6 * _1083._m31[_38743].xy));
                        float _38878;
                        if (_1083._m31[_38743].w > 0.0)
                        {
                            _38878 = 1.0 - smoothstep(_1083._m31[_38743].z, _1083._m31[_38743].w, _5425);
                        }
                        else
                        {
                            _38878 = 1.0;
                        }
                        float4 _11810 = out.m_5200;
                        float3 _11812 = _11810.xyz * (float3(1.0) - ((_11784.xyz * _5168._m8.xyz) * (_11761 * _38878)));
                        out.m_5200.x = _11812.x;
                        out.m_5200.y = _11812.y;
                        out.m_5200.z = _11812.z;
                    }
                    if ((_1083._m30 & 4) == 0)
                    {
                        break;
                    }
                    bool _11831 = _1083._m24 > 0.0;
                    bool _11839;
                    if (_11831)
                    {
                        _11839 = _5425 >= _1083._m24;
                    }
                    else
                    {
                        _11839 = _11831;
                    }
                    if (_11839)
                    {
                        break;
                    }
                    float2 _12075 = float2(_5168._m0.x - _1083._m27, _1083._m28 - _5168._m0.y) * _1083._m29;
                    float2 _12079 = fast::clamp(_12075, float2(0.0), float2(1.0));
                    float2 _12087 = (_12079 * float2(int2(_1211.get_width(), _1211.get_height()))) - float2(0.5);
                    int2 _12090 = int2(floor(_12087));
                    float2 _12092 = fract(_12087);
                    float4 _12798 = _1211.read(uint2(clamp(_12090, int2(0), int2(_1211.get_width(), _1211.get_height()) - int2(1))), 0);
                    float _12801 = _12798.z * 255.0;
                    bool _12802 = _12801 > 254.5;
                    bool _12809;
                    if (_12802)
                    {
                        _12809 = (_12798.x * 255.0) < 254.5;
                    }
                    else
                    {
                        _12809 = _12802;
                    }
                    float _38753;
                    if (_12809)
                    {
                        _38753 = _12798.x * 255.0;
                    }
                    else
                    {
                        _38753 = _12801;
                    }
                    float4 _38754;
                    if (_12809)
                    {
                        _38754 = float4(0.0, 0.0, 0.0, _12798.w);
                    }
                    else
                    {
                        _38754 = _12798;
                    }
                    float4 _12849 = _1211.read(uint2(clamp(_12090 + int2(1, 0), int2(0), int2(_1211.get_width(), _1211.get_height()) - int2(1))), 0);
                    float _12852 = _12849.z * 255.0;
                    bool _12853 = _12852 > 254.5;
                    bool _12860;
                    if (_12853)
                    {
                        _12860 = (_12849.x * 255.0) < 254.5;
                    }
                    else
                    {
                        _12860 = _12853;
                    }
                    float _38755;
                    if (_12860)
                    {
                        _38755 = _12849.x * 255.0;
                    }
                    else
                    {
                        _38755 = _12852;
                    }
                    float4 _38756;
                    if (_12860)
                    {
                        _38756 = float4(0.0, 0.0, 0.0, _12849.w);
                    }
                    else
                    {
                        _38756 = _12849;
                    }
                    float4 _12900 = _1211.read(uint2(clamp(_12090 + int2(0, 1), int2(0), int2(_1211.get_width(), _1211.get_height()) - int2(1))), 0);
                    float _12903 = _12900.z * 255.0;
                    bool _12904 = _12903 > 254.5;
                    bool _12911;
                    if (_12904)
                    {
                        _12911 = (_12900.x * 255.0) < 254.5;
                    }
                    else
                    {
                        _12911 = _12904;
                    }
                    float _38757;
                    if (_12911)
                    {
                        _38757 = _12900.x * 255.0;
                    }
                    else
                    {
                        _38757 = _12903;
                    }
                    float4 _38758;
                    if (_12911)
                    {
                        _38758 = float4(0.0, 0.0, 0.0, _12900.w);
                    }
                    else
                    {
                        _38758 = _12900;
                    }
                    float4 _12951 = _1211.read(uint2(clamp(_12090 + int2(1), int2(0), int2(_1211.get_width(), _1211.get_height()) - int2(1))), 0);
                    float _12954 = _12951.z * 255.0;
                    bool _12955 = _12954 > 254.5;
                    bool _12962;
                    if (_12955)
                    {
                        _12962 = (_12951.x * 255.0) < 254.5;
                    }
                    else
                    {
                        _12962 = _12955;
                    }
                    float _38759;
                    if (_12962)
                    {
                        _38759 = _12951.x * 255.0;
                    }
                    else
                    {
                        _38759 = _12954;
                    }
                    float4 _38760;
                    if (_12962)
                    {
                        _38760 = float4(0.0, 0.0, 0.0, _12951.w);
                    }
                    else
                    {
                        _38760 = _12951;
                    }
                    float _12115 = _12092.x;
                    float4 _12116 = float4(_12115);
                    float _12125 = _12092.y;
                    float4 _12127 = mix(mix(_38754, _38756, _12116), mix(_38758, _38760, _12116), float4(_12125));
                    float _12153 = mix(mix(float(_12809), float(_12860), _12115), mix(float(_12911), float(_12962), _12115), _12125);
                    float2 _12155 = _5168._m0.xy * 1.7000000476837158203125;
                    float2 _13000 = fract(_12155);
                    int2 _13003 = int2(floor(_12155));
                    float2 _13011 = (_13000 * _13000) * (float2(3.0) - (_13000 * 2.0));
                    uint2 _13056 = (uint2(_13003) * uint2(1664525u)) + uint2(1013904223u);
                    uint _13058 = _13056.y;
                    uint _13062 = _13056.x + (_13058 * 1664525u);
                    uint2 _40142 = uint2(_13062, _13058 + (_13062 * 1664525u));
                    uint2 _13075 = _40142 ^ (_40142 >> uint2(16u));
                    uint _13077 = _13075.y;
                    uint _13081 = _13075.x + (_13077 * 1664525u);
                    uint2 _40143 = uint2(_13081, _13077 + (_13081 * 1664525u));
                    uint2 _13094 = _40143 ^ (_40143 >> uint2(16u));
                    uint2 _13108 = (uint2(_13003 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _13110 = _13108.y;
                    uint _13114 = _13108.x + (_13110 * 1664525u);
                    uint2 _40144 = uint2(_13114, _13110 + (_13114 * 1664525u));
                    uint2 _13127 = _40144 ^ (_40144 >> uint2(16u));
                    uint _13129 = _13127.y;
                    uint _13133 = _13127.x + (_13129 * 1664525u);
                    uint2 _40145 = uint2(_13133, _13129 + (_13133 * 1664525u));
                    uint2 _13146 = _40145 ^ (_40145 >> uint2(16u));
                    uint2 _13160 = (uint2(_13003 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _13162 = _13160.y;
                    uint _13166 = _13160.x + (_13162 * 1664525u);
                    uint2 _40146 = uint2(_13166, _13162 + (_13166 * 1664525u));
                    uint2 _13179 = _40146 ^ (_40146 >> uint2(16u));
                    uint _13181 = _13179.y;
                    uint _13185 = _13179.x + (_13181 * 1664525u);
                    uint2 _40147 = uint2(_13185, _13181 + (_13185 * 1664525u));
                    uint2 _13198 = _40147 ^ (_40147 >> uint2(16u));
                    uint2 _13212 = (uint2(_13003 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _13214 = _13212.y;
                    uint _13218 = _13212.x + (_13214 * 1664525u);
                    uint2 _40148 = uint2(_13218, _13214 + (_13218 * 1664525u));
                    uint2 _13231 = _40148 ^ (_40148 >> uint2(16u));
                    uint _13233 = _13231.y;
                    uint _13237 = _13231.x + (_13233 * 1664525u);
                    uint2 _40149 = uint2(_13237, _13233 + (_13237 * 1664525u));
                    uint2 _13250 = _40149 ^ (_40149 >> uint2(16u));
                    float _13038 = _13011.x;
                    float2 _12162 = (_5168._m0.xy * 0.449999988079071044921875) + float2(17.0);
                    float2 _13270 = fract(_12162);
                    int2 _13273 = int2(floor(_12162));
                    float2 _13281 = (_13270 * _13270) * (float2(3.0) - (_13270 * 2.0));
                    uint2 _13326 = (uint2(_13273) * uint2(1664525u)) + uint2(1013904223u);
                    uint _13328 = _13326.y;
                    uint _13332 = _13326.x + (_13328 * 1664525u);
                    uint2 _40150 = uint2(_13332, _13328 + (_13332 * 1664525u));
                    uint2 _13345 = _40150 ^ (_40150 >> uint2(16u));
                    uint _13347 = _13345.y;
                    uint _13351 = _13345.x + (_13347 * 1664525u);
                    uint2 _40151 = uint2(_13351, _13347 + (_13351 * 1664525u));
                    uint2 _13364 = _40151 ^ (_40151 >> uint2(16u));
                    uint2 _13378 = (uint2(_13273 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _13380 = _13378.y;
                    uint _13384 = _13378.x + (_13380 * 1664525u);
                    uint2 _40152 = uint2(_13384, _13380 + (_13384 * 1664525u));
                    uint2 _13397 = _40152 ^ (_40152 >> uint2(16u));
                    uint _13399 = _13397.y;
                    uint _13403 = _13397.x + (_13399 * 1664525u);
                    uint2 _40153 = uint2(_13403, _13399 + (_13403 * 1664525u));
                    uint2 _13416 = _40153 ^ (_40153 >> uint2(16u));
                    uint2 _13430 = (uint2(_13273 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _13432 = _13430.y;
                    uint _13436 = _13430.x + (_13432 * 1664525u);
                    uint2 _40154 = uint2(_13436, _13432 + (_13436 * 1664525u));
                    uint2 _13449 = _40154 ^ (_40154 >> uint2(16u));
                    uint _13451 = _13449.y;
                    uint _13455 = _13449.x + (_13451 * 1664525u);
                    uint2 _40155 = uint2(_13455, _13451 + (_13455 * 1664525u));
                    uint2 _13468 = _40155 ^ (_40155 >> uint2(16u));
                    uint2 _13482 = (uint2(_13273 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _13484 = _13482.y;
                    uint _13488 = _13482.x + (_13484 * 1664525u);
                    uint2 _40156 = uint2(_13488, _13484 + (_13488 * 1664525u));
                    uint2 _13501 = _40156 ^ (_40156 >> uint2(16u));
                    uint _13503 = _13501.y;
                    uint _13507 = _13501.x + (_13503 * 1664525u);
                    uint2 _40157 = uint2(_13507, _13503 + (_13507 * 1664525u));
                    uint2 _13520 = _40157 ^ (_40157 >> uint2(16u));
                    float _13308 = _13281.x;
                    float _12166 = ((mix(mix(float((_13094.x ^ _13094.y) >> 8u) * 5.9604644775390625e-08, float((_13146.x ^ _13146.y) >> 8u) * 5.9604644775390625e-08, _13038), mix(float((_13198.x ^ _13198.y) >> 8u) * 5.9604644775390625e-08, float((_13250.x ^ _13250.y) >> 8u) * 5.9604644775390625e-08, _13038), _13011.y) - 0.5) * 0.5) + ((mix(mix(float((_13364.x ^ _13364.y) >> 8u) * 5.9604644775390625e-08, float((_13416.x ^ _13416.y) >> 8u) * 5.9604644775390625e-08, _13308), mix(float((_13468.x ^ _13468.y) >> 8u) * 5.9604644775390625e-08, float((_13520.x ^ _13520.y) >> 8u) * 5.9604644775390625e-08, _13308), _13281.y) - 0.5) * 0.89999997615814208984375);
                    float _12171 = ((_12127.z * 255.0) - 128.0) * 0.25;
                    float _12174 = _12171 + _12166;
                    float _12176 = fwidth(_12174);
                    float _12177 = fast::max(_12176, 0.0199999995529651641845703125);
                    float _12181 = _12127.x * 15.9375;
                    float _12186 = smoothstep(-_12177, _12177, _12174);
                    float2 _12190 = (_5168._m0.xy * 3.099999904632568359375) + float2(5.0);
                    float2 _13540 = fract(_12190);
                    int2 _13543 = int2(floor(_12190));
                    float2 _13551 = (_13540 * _13540) * (float2(3.0) - (_13540 * 2.0));
                    uint2 _13596 = (uint2(_13543) * uint2(1664525u)) + uint2(1013904223u);
                    uint _13598 = _13596.y;
                    uint _13602 = _13596.x + (_13598 * 1664525u);
                    uint2 _40158 = uint2(_13602, _13598 + (_13602 * 1664525u));
                    uint2 _13615 = _40158 ^ (_40158 >> uint2(16u));
                    uint _13617 = _13615.y;
                    uint _13621 = _13615.x + (_13617 * 1664525u);
                    uint2 _40159 = uint2(_13621, _13617 + (_13621 * 1664525u));
                    uint2 _13634 = _40159 ^ (_40159 >> uint2(16u));
                    uint2 _13648 = (uint2(_13543 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _13650 = _13648.y;
                    uint _13654 = _13648.x + (_13650 * 1664525u);
                    uint2 _40160 = uint2(_13654, _13650 + (_13654 * 1664525u));
                    uint2 _13667 = _40160 ^ (_40160 >> uint2(16u));
                    uint _13669 = _13667.y;
                    uint _13673 = _13667.x + (_13669 * 1664525u);
                    uint2 _40161 = uint2(_13673, _13669 + (_13673 * 1664525u));
                    uint2 _13686 = _40161 ^ (_40161 >> uint2(16u));
                    uint2 _13700 = (uint2(_13543 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _13702 = _13700.y;
                    uint _13706 = _13700.x + (_13702 * 1664525u);
                    uint2 _40162 = uint2(_13706, _13702 + (_13706 * 1664525u));
                    uint2 _13719 = _40162 ^ (_40162 >> uint2(16u));
                    uint _13721 = _13719.y;
                    uint _13725 = _13719.x + (_13721 * 1664525u);
                    uint2 _40163 = uint2(_13725, _13721 + (_13725 * 1664525u));
                    uint2 _13738 = _40163 ^ (_40163 >> uint2(16u));
                    uint2 _13752 = (uint2(_13543 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _13754 = _13752.y;
                    uint _13758 = _13752.x + (_13754 * 1664525u);
                    uint2 _40164 = uint2(_13758, _13754 + (_13758 * 1664525u));
                    uint2 _13771 = _40164 ^ (_40164 >> uint2(16u));
                    uint _13773 = _13771.y;
                    uint _13777 = _13771.x + (_13773 * 1664525u);
                    uint2 _40165 = uint2(_13777, _13773 + (_13777 * 1664525u));
                    uint2 _13790 = _40165 ^ (_40165 >> uint2(16u));
                    float _13578 = _13551.x;
                    float _13587 = mix(mix(float((_13634.x ^ _13634.y) >> 8u) * 5.9604644775390625e-08, float((_13686.x ^ _13686.y) >> 8u) * 5.9604644775390625e-08, _13578), mix(float((_13738.x ^ _13738.y) >> 8u) * 5.9604644775390625e-08, float((_13790.x ^ _13790.y) >> 8u) * 5.9604644775390625e-08, _13578), _13551.y);
                    float2 _12206 = (_5168._m0.xy * 0.89999997615814208984375) + float2(9.0);
                    float2 _13810 = fract(_12206);
                    int2 _13813 = int2(floor(_12206));
                    float2 _13821 = (_13810 * _13810) * (float2(3.0) - (_13810 * 2.0));
                    uint2 _13866 = (uint2(_13813) * uint2(1664525u)) + uint2(1013904223u);
                    uint _13868 = _13866.y;
                    uint _13872 = _13866.x + (_13868 * 1664525u);
                    uint2 _40166 = uint2(_13872, _13868 + (_13872 * 1664525u));
                    uint2 _13885 = _40166 ^ (_40166 >> uint2(16u));
                    uint _13887 = _13885.y;
                    uint _13891 = _13885.x + (_13887 * 1664525u);
                    uint2 _40167 = uint2(_13891, _13887 + (_13891 * 1664525u));
                    uint2 _13904 = _40167 ^ (_40167 >> uint2(16u));
                    uint2 _13918 = (uint2(_13813 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _13920 = _13918.y;
                    uint _13924 = _13918.x + (_13920 * 1664525u);
                    uint2 _40168 = uint2(_13924, _13920 + (_13924 * 1664525u));
                    uint2 _13937 = _40168 ^ (_40168 >> uint2(16u));
                    uint _13939 = _13937.y;
                    uint _13943 = _13937.x + (_13939 * 1664525u);
                    uint2 _40169 = uint2(_13943, _13939 + (_13943 * 1664525u));
                    uint2 _13956 = _40169 ^ (_40169 >> uint2(16u));
                    uint2 _13970 = (uint2(_13813 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _13972 = _13970.y;
                    uint _13976 = _13970.x + (_13972 * 1664525u);
                    uint2 _40170 = uint2(_13976, _13972 + (_13976 * 1664525u));
                    uint2 _13989 = _40170 ^ (_40170 >> uint2(16u));
                    uint _13991 = _13989.y;
                    uint _13995 = _13989.x + (_13991 * 1664525u);
                    uint2 _40171 = uint2(_13995, _13991 + (_13995 * 1664525u));
                    uint2 _14008 = _40171 ^ (_40171 >> uint2(16u));
                    uint2 _14022 = (uint2(_13813 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _14024 = _14022.y;
                    uint _14028 = _14022.x + (_14024 * 1664525u);
                    uint2 _40172 = uint2(_14028, _14024 + (_14028 * 1664525u));
                    uint2 _14041 = _40172 ^ (_40172 >> uint2(16u));
                    uint _14043 = _14041.y;
                    uint _14047 = _14041.x + (_14043 * 1664525u);
                    uint2 _40173 = uint2(_14047, _14043 + (_14047 * 1664525u));
                    uint2 _14060 = _40173 ^ (_40173 >> uint2(16u));
                    float _13848 = _13821.x;
                    float _12210 = (smoothstep((-2.400000095367431640625) + (1.60000002384185791015625 * _13587), (-0.20000000298023223876953125) + (0.60000002384185791015625 * _13587), _12174) * (1.0 - _12186)) * (0.300000011920928955078125 + (0.699999988079071044921875 * mix(mix(float((_13904.x ^ _13904.y) >> 8u) * 5.9604644775390625e-08, float((_13956.x ^ _13956.y) >> 8u) * 5.9604644775390625e-08, _13848), mix(float((_14008.x ^ _14008.y) >> 8u) * 5.9604644775390625e-08, float((_14060.x ^ _14060.y) >> 8u) * 5.9604644775390625e-08, _13848), _13821.y)));
                    float2 _12212 = _5168._m0.xy * 0.23299999535083770751953125;
                    float2 _14076 = dfdx(_12212);
                    float2 _14078 = dfdy(_12212);
                    float2 _14082 = float2(int2(_1207.get_width(), _1207.get_height()));
                    float _14086 = _14082.x;
                    float _14089 = floor((_14082.y / _14086) + 0.5);
                    float _14105 = (0.5 * exp2(log2(fast::max(fast::max(length(_14076), length(_14078)) * _14086, 1.0)))) / _14086;
                    float2 _14113 = fast::clamp(fract(_12212), float2(_14105), float2(1.0 - _14105));
                    float2 _14127 = float2(1.0, 1.0 / _14089);
                    float3 _14135 = _1207.sample(_1207Smplr, float2(_14113.x, _14113.y / _14089), gradient2d(_14076 * _14127, _14078 * _14127)).xyz;
                    float2 _12219 = float2(_5168._m0.y, -_5168._m0.x);
                    float2 _12222 = (_12219 * 0.06170000135898590087890625) + float2(0.310000002384185791015625);
                    float2 _14146 = dfdx(_12222);
                    float2 _14148 = dfdy(_12222);
                    float2 _14152 = float2(int2(_1207.get_width(), _1207.get_height()));
                    float _14156 = _14152.x;
                    float _14159 = floor((_14152.y / _14156) + 0.5);
                    float _14175 = (0.5 * exp2(log2(fast::max(fast::max(length(_14146), length(_14148)) * _14156, 1.0)))) / _14156;
                    float2 _14183 = fast::clamp(fract(_12222), float2(_14175), float2(1.0 - _14175));
                    float2 _14197 = float2(1.0, 1.0 / _14159);
                    float2 _12236 = float2(1.0) / float2(int2(_1211.get_width(), _1211.get_height()));
                    float2 _12241 = float2(_12236.x, 0.0);
                    float2 _12258 = float2(0.0, _12236.y);
                    float _12276 = floor((_12127.y * 255.0) + 0.5) * 0.012271846644580364227294921875;
                    float2 _12297 = (_5168._m0.xy * 0.10999999940395355224609375) + float2(3.0);
                    float2 _14220 = fract(_12297);
                    int2 _14223 = int2(floor(_12297));
                    float2 _14231 = (_14220 * _14220) * (float2(3.0) - (_14220 * 2.0));
                    uint2 _14276 = (uint2(_14223) * uint2(1664525u)) + uint2(1013904223u);
                    uint _14278 = _14276.y;
                    uint _14282 = _14276.x + (_14278 * 1664525u);
                    uint2 _40174 = uint2(_14282, _14278 + (_14282 * 1664525u));
                    uint2 _14295 = _40174 ^ (_40174 >> uint2(16u));
                    uint _14297 = _14295.y;
                    uint _14301 = _14295.x + (_14297 * 1664525u);
                    uint2 _40175 = uint2(_14301, _14297 + (_14301 * 1664525u));
                    uint2 _14314 = _40175 ^ (_40175 >> uint2(16u));
                    uint2 _14328 = (uint2(_14223 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _14330 = _14328.y;
                    uint _14334 = _14328.x + (_14330 * 1664525u);
                    uint2 _40176 = uint2(_14334, _14330 + (_14334 * 1664525u));
                    uint2 _14347 = _40176 ^ (_40176 >> uint2(16u));
                    uint _14349 = _14347.y;
                    uint _14353 = _14347.x + (_14349 * 1664525u);
                    uint2 _40177 = uint2(_14353, _14349 + (_14353 * 1664525u));
                    uint2 _14366 = _40177 ^ (_40177 >> uint2(16u));
                    uint2 _14380 = (uint2(_14223 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _14382 = _14380.y;
                    uint _14386 = _14380.x + (_14382 * 1664525u);
                    uint2 _40178 = uint2(_14386, _14382 + (_14386 * 1664525u));
                    uint2 _14399 = _40178 ^ (_40178 >> uint2(16u));
                    uint _14401 = _14399.y;
                    uint _14405 = _14399.x + (_14401 * 1664525u);
                    uint2 _40179 = uint2(_14405, _14401 + (_14405 * 1664525u));
                    uint2 _14418 = _40179 ^ (_40179 >> uint2(16u));
                    uint2 _14432 = (uint2(_14223 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _14434 = _14432.y;
                    uint _14438 = _14432.x + (_14434 * 1664525u);
                    uint2 _40180 = uint2(_14438, _14434 + (_14438 * 1664525u));
                    uint2 _14451 = _40180 ^ (_40180 >> uint2(16u));
                    uint _14453 = _14451.y;
                    uint _14457 = _14451.x + (_14453 * 1664525u);
                    uint2 _40181 = uint2(_14457, _14453 + (_14457 * 1664525u));
                    uint2 _14470 = _40181 ^ (_40181 >> uint2(16u));
                    float _14258 = _14231.x;
                    float _12301 = ((_12181 - _12171) * ((dot(float2(_1211.sample(_1211Smplr, (_12079 + _12241)).z - _1211.sample(_1211Smplr, (_12079 - _12241)).z, _1211.sample(_1211Smplr, (_12079 - _12258)).z - _1211.sample(_1211Smplr, (_12079 + _12258)).z), float2(-sin(_12276), cos(_12276))) > 0.0) ? (-1.0) : 1.0)) - (0.4000000059604644775390625 * (mix(mix(float((_14314.x ^ _14314.y) >> 8u) * 5.9604644775390625e-08, float((_14366.x ^ _14366.y) >> 8u) * 5.9604644775390625e-08, _14258), mix(float((_14418.x ^ _14418.y) >> 8u) * 5.9604644775390625e-08, float((_14470.x ^ _14470.y) >> 8u) * 5.9604644775390625e-08, _14258), _14231.y) - 0.5));
                    float _12304 = 1.0 - smoothstep(3.599999904632568359375, 5.0, _12181);
                    float2 _12318 = (_5168._m0.xy * 0.070000000298023223876953125) + float2(41.0);
                    float2 _14490 = fract(_12318);
                    int2 _14493 = int2(floor(_12318));
                    float2 _14501 = (_14490 * _14490) * (float2(3.0) - (_14490 * 2.0));
                    uint2 _14546 = (uint2(_14493) * uint2(1664525u)) + uint2(1013904223u);
                    uint _14548 = _14546.y;
                    uint _14552 = _14546.x + (_14548 * 1664525u);
                    uint2 _40182 = uint2(_14552, _14548 + (_14552 * 1664525u));
                    uint2 _14565 = _40182 ^ (_40182 >> uint2(16u));
                    uint _14567 = _14565.y;
                    uint _14571 = _14565.x + (_14567 * 1664525u);
                    uint2 _40183 = uint2(_14571, _14567 + (_14571 * 1664525u));
                    uint2 _14584 = _40183 ^ (_40183 >> uint2(16u));
                    uint2 _14598 = (uint2(_14493 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _14600 = _14598.y;
                    uint _14604 = _14598.x + (_14600 * 1664525u);
                    uint2 _40184 = uint2(_14604, _14600 + (_14604 * 1664525u));
                    uint2 _14617 = _40184 ^ (_40184 >> uint2(16u));
                    uint _14619 = _14617.y;
                    uint _14623 = _14617.x + (_14619 * 1664525u);
                    uint2 _40185 = uint2(_14623, _14619 + (_14623 * 1664525u));
                    uint2 _14636 = _40185 ^ (_40185 >> uint2(16u));
                    uint2 _14650 = (uint2(_14493 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _14652 = _14650.y;
                    uint _14656 = _14650.x + (_14652 * 1664525u);
                    uint2 _40186 = uint2(_14656, _14652 + (_14656 * 1664525u));
                    uint2 _14669 = _40186 ^ (_40186 >> uint2(16u));
                    uint _14671 = _14669.y;
                    uint _14675 = _14669.x + (_14671 * 1664525u);
                    uint2 _40187 = uint2(_14675, _14671 + (_14675 * 1664525u));
                    uint2 _14688 = _40187 ^ (_40187 >> uint2(16u));
                    uint2 _14702 = (uint2(_14493 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _14704 = _14702.y;
                    uint _14708 = _14702.x + (_14704 * 1664525u);
                    uint2 _40188 = uint2(_14708, _14704 + (_14708 * 1664525u));
                    uint2 _14721 = _40188 ^ (_40188 >> uint2(16u));
                    uint _14723 = _14721.y;
                    uint _14727 = _14721.x + (_14723 * 1664525u);
                    uint2 _40189 = uint2(_14727, _14723 + (_14727 * 1664525u));
                    uint2 _14740 = _40189 ^ (_40189 >> uint2(16u));
                    float _14528 = _14501.x;
                    float2 _12333 = (_5168._m0.xy * 0.800000011920928955078125) + float2(71.0);
                    float2 _14760 = fract(_12333);
                    int2 _14763 = int2(floor(_12333));
                    float2 _14771 = (_14760 * _14760) * (float2(3.0) - (_14760 * 2.0));
                    uint2 _14816 = (uint2(_14763) * uint2(1664525u)) + uint2(1013904223u);
                    uint _14818 = _14816.y;
                    uint _14822 = _14816.x + (_14818 * 1664525u);
                    uint2 _40190 = uint2(_14822, _14818 + (_14822 * 1664525u));
                    uint2 _14835 = _40190 ^ (_40190 >> uint2(16u));
                    uint _14837 = _14835.y;
                    uint _14841 = _14835.x + (_14837 * 1664525u);
                    uint2 _40191 = uint2(_14841, _14837 + (_14841 * 1664525u));
                    uint2 _14854 = _40191 ^ (_40191 >> uint2(16u));
                    uint2 _14868 = (uint2(_14763 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _14870 = _14868.y;
                    uint _14874 = _14868.x + (_14870 * 1664525u);
                    uint2 _40192 = uint2(_14874, _14870 + (_14874 * 1664525u));
                    uint2 _14887 = _40192 ^ (_40192 >> uint2(16u));
                    uint _14889 = _14887.y;
                    uint _14893 = _14887.x + (_14889 * 1664525u);
                    uint2 _40193 = uint2(_14893, _14889 + (_14893 * 1664525u));
                    uint2 _14906 = _40193 ^ (_40193 >> uint2(16u));
                    uint2 _14920 = (uint2(_14763 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _14922 = _14920.y;
                    uint _14926 = _14920.x + (_14922 * 1664525u);
                    uint2 _40194 = uint2(_14926, _14922 + (_14926 * 1664525u));
                    uint2 _14939 = _40194 ^ (_40194 >> uint2(16u));
                    uint _14941 = _14939.y;
                    uint _14945 = _14939.x + (_14941 * 1664525u);
                    uint2 _40195 = uint2(_14945, _14941 + (_14945 * 1664525u));
                    uint2 _14958 = _40195 ^ (_40195 >> uint2(16u));
                    uint2 _14972 = (uint2(_14763 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _14974 = _14972.y;
                    uint _14978 = _14972.x + (_14974 * 1664525u);
                    uint2 _40196 = uint2(_14978, _14974 + (_14978 * 1664525u));
                    uint2 _14991 = _40196 ^ (_40196 >> uint2(16u));
                    uint _14993 = _14991.y;
                    uint _14997 = _14991.x + (_14993 * 1664525u);
                    uint2 _40197 = uint2(_14997, _14993 + (_14997 * 1664525u));
                    uint2 _15010 = _40197 ^ (_40197 >> uint2(16u));
                    float _14798 = _14771.x;
                    float2 _12339 = (_5168._m0.xy * 0.12999999523162841796875) + float2(5.0);
                    float2 _15030 = fract(_12339);
                    int2 _15033 = int2(floor(_12339));
                    float2 _15041 = (_15030 * _15030) * (float2(3.0) - (_15030 * 2.0));
                    uint2 _15086 = (uint2(_15033) * uint2(1664525u)) + uint2(1013904223u);
                    uint _15088 = _15086.y;
                    uint _15092 = _15086.x + (_15088 * 1664525u);
                    uint2 _40198 = uint2(_15092, _15088 + (_15092 * 1664525u));
                    uint2 _15105 = _40198 ^ (_40198 >> uint2(16u));
                    uint _15107 = _15105.y;
                    uint _15111 = _15105.x + (_15107 * 1664525u);
                    uint2 _40199 = uint2(_15111, _15107 + (_15111 * 1664525u));
                    uint2 _15124 = _40199 ^ (_40199 >> uint2(16u));
                    uint2 _15138 = (uint2(_15033 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _15140 = _15138.y;
                    uint _15144 = _15138.x + (_15140 * 1664525u);
                    uint2 _40200 = uint2(_15144, _15140 + (_15144 * 1664525u));
                    uint2 _15157 = _40200 ^ (_40200 >> uint2(16u));
                    uint _15159 = _15157.y;
                    uint _15163 = _15157.x + (_15159 * 1664525u);
                    uint2 _40201 = uint2(_15163, _15159 + (_15163 * 1664525u));
                    uint2 _15176 = _40201 ^ (_40201 >> uint2(16u));
                    uint2 _15190 = (uint2(_15033 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _15192 = _15190.y;
                    uint _15196 = _15190.x + (_15192 * 1664525u);
                    uint2 _40202 = uint2(_15196, _15192 + (_15196 * 1664525u));
                    uint2 _15209 = _40202 ^ (_40202 >> uint2(16u));
                    uint _15211 = _15209.y;
                    uint _15215 = _15209.x + (_15211 * 1664525u);
                    uint2 _40203 = uint2(_15215, _15211 + (_15215 * 1664525u));
                    uint2 _15228 = _40203 ^ (_40203 >> uint2(16u));
                    uint2 _15242 = (uint2(_15033 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _15244 = _15242.y;
                    uint _15248 = _15242.x + (_15244 * 1664525u);
                    uint2 _40204 = uint2(_15248, _15244 + (_15248 * 1664525u));
                    uint2 _15261 = _40204 ^ (_40204 >> uint2(16u));
                    uint _15263 = _15261.y;
                    uint _15267 = _15261.x + (_15263 * 1664525u);
                    uint2 _40205 = uint2(_15267, _15263 + (_15267 * 1664525u));
                    uint2 _15280 = _40205 ^ (_40205 >> uint2(16u));
                    float _15068 = _15041.x;
                    float _12356 = ((((1.0 - smoothstep(0.25, 0.64999997615814208984375, abs(_12301))) * (1.0 - smoothstep(3.400000095367431640625, 3.7999999523162841796875, _12181))) * _12304) * _12186) * (smoothstep(0.449999988079071044921875, 0.699999988079071044921875, mix(mix(float((_14854.x ^ _14854.y) >> 8u) * 5.9604644775390625e-08, float((_14906.x ^ _14906.y) >> 8u) * 5.9604644775390625e-08, _14798), mix(float((_14958.x ^ _14958.y) >> 8u) * 5.9604644775390625e-08, float((_15010.x ^ _15010.y) >> 8u) * 5.9604644775390625e-08, _14798), _14771.y)) * smoothstep(0.300000011920928955078125, 0.60000002384185791015625, mix(mix(float((_15124.x ^ _15124.y) >> 8u) * 5.9604644775390625e-08, float((_15176.x ^ _15176.y) >> 8u) * 5.9604644775390625e-08, _15068), mix(float((_15228.x ^ _15228.y) >> 8u) * 5.9604644775390625e-08, float((_15280.x ^ _15280.y) >> 8u) * 5.9604644775390625e-08, _15068), _15041.y)));
                    float3 _12361 = (_14135 * (0.64999997615814208984375 + (0.699999988079071044921875 * dot(_1207.sample(_1207Smplr, float2(_14183.x, _14183.y / _14159), gradient2d(_14146 * _14197, _14148 * _14197)).xyz, float3(0.333000004291534423828125))))) * (1.0 - (0.12999999523162841796875 * (((fast::max(1.0 - smoothstep(0.0, 0.300000011920928955078125, abs(_12301 + 0.75)), 1.0 - smoothstep(0.0, 0.300000011920928955078125, abs(_12301 - 0.75))) * smoothstep(0.25, 0.64999997615814208984375, mix(mix(float((_14584.x ^ _14584.y) >> 8u) * 5.9604644775390625e-08, float((_14636.x ^ _14636.y) >> 8u) * 5.9604644775390625e-08, _14528), mix(float((_14688.x ^ _14688.y) >> 8u) * 5.9604644775390625e-08, float((_14740.x ^ _14740.y) >> 8u) * 5.9604644775390625e-08, _14528), _14501.y))) * _12304) * _12186)));
                    float3 _12368 = mix(_12361, _12361 * float3(0.7200000286102294921875, 0.800000011920928955078125, 0.5), float3(0.60000002384185791015625 * _12356));
                    float3 _12375 = mix(_12368, _12368 * float3(0.7200000286102294921875, 0.800000011920928955078125, 0.5), float3(_12210 * 0.89999997615814208984375));
                    float _12382 = _12075.x;
                    float _12383 = step(0.0, _12382);
                    float _12386 = step(_12382, 1.0);
                    float _12389 = _12075.y;
                    float _12390 = step(0.0, _12389);
                    float _12394 = step(_12389, 1.0);
                    float _12397 = fast::max(_12186 * 0.949999988079071044921875, _12210 * 0.550000011920928955078125) * (((_12383 * _12386) * _12390) * _12394);
                    float3 _38761;
                    float _38762;
                    if ((floor((float(int2(_1207.get_width(), _1207.get_height()).y) / float(int2(_1207.get_width(), _1207.get_height()).x)) + 0.5) > 2.5) && (_12153 > 0.00999999977648258209228515625))
                    {
                        float _12422 = ((mix(mix(_38753, _38755, _12115), mix(_38757, _38759, _12115), _12125) - 128.0) * 0.25) + (0.300000011920928955078125 * _12166);
                        float _12425 = fast::max(fwidth(_12422), 0.0199999995529651641845703125);
                        float _12450 = ((((smoothstep(-_12425, _12425, _12422) * smoothstep(0.0199999995529651641845703125, 0.25, _12153)) * _12383) * _12386) * _12390) * _12394;
                        float2 _12454 = (_5168._m0.xy * 0.85000002384185791015625) + float2(0.12999999523162841796875);
                        float2 _15296 = dfdx(_12454);
                        float2 _15298 = dfdy(_12454);
                        float2 _15302 = float2(int2(_1207.get_width(), _1207.get_height()));
                        float _15306 = _15302.x;
                        float _15309 = floor((_15302.y / _15306) + 0.5);
                        float _15325 = (0.5 * exp2(log2(fast::max(fast::max(length(_15296), length(_15298)) * _15306, 1.0)))) / _15306;
                        float2 _15333 = fast::clamp(fract(_12454), float2(_15325), float2(1.0 - _15325));
                        float2 _15347 = float2(1.0, 1.0 / _15309);
                        float2 _12464 = (_12219 * 0.23090000450611114501953125) + float2(0.4099999964237213134765625);
                        float2 _15366 = dfdx(_12464);
                        float2 _15368 = dfdy(_12464);
                        float2 _15372 = float2(int2(_1207.get_width(), _1207.get_height()));
                        float _15376 = _15372.x;
                        float _15379 = floor((_15372.y / _15376) + 0.5);
                        float _15395 = (0.5 * exp2(log2(fast::max(fast::max(length(_15366), length(_15368)) * _15376, 1.0)))) / _15376;
                        float2 _15403 = fast::clamp(fract(_12464), float2(_15395), float2(1.0 - _15395));
                        float2 _15417 = float2(1.0, 1.0 / _15379);
                        _38762 = fast::max(_12397 * (1.0 - _12450), _12450 * 0.9700000286102294921875);
                        _38761 = mix(_12375, (_1207.sample(_1207Smplr, float2(_15333.x, (_15333.y + 2.0) / _15309), gradient2d(_15296 * _15347, _15298 * _15347)).xyz * (0.699999988079071044921875 + (0.60000002384185791015625 * dot(_1207.sample(_1207Smplr, float2(_15403.x, (_15403.y + 2.0) / _15379), gradient2d(_15366 * _15417, _15368 * _15417)).xyz, float3(0.333000004291534423828125))))) / fast::max(_1083._m0.xyz, float3(0.0500000007450580596923828125)), float3(_12450));
                    }
                    else
                    {
                        _38762 = _12397;
                        _38761 = _12375;
                    }
                    float _12493 = _12127.w * 63.75;
                    float2 _12497 = (_5168._m0.xy * 0.699999988079071044921875) + float2(83.0);
                    float2 _15440 = fract(_12497);
                    int2 _15443 = int2(floor(_12497));
                    float2 _15451 = (_15440 * _15440) * (float2(3.0) - (_15440 * 2.0));
                    uint2 _15496 = (uint2(_15443) * uint2(1664525u)) + uint2(1013904223u);
                    uint _15498 = _15496.y;
                    uint _15502 = _15496.x + (_15498 * 1664525u);
                    uint2 _40206 = uint2(_15502, _15498 + (_15502 * 1664525u));
                    uint2 _15515 = _40206 ^ (_40206 >> uint2(16u));
                    uint _15517 = _15515.y;
                    uint _15521 = _15515.x + (_15517 * 1664525u);
                    uint2 _40207 = uint2(_15521, _15517 + (_15521 * 1664525u));
                    uint2 _15534 = _40207 ^ (_40207 >> uint2(16u));
                    uint2 _15548 = (uint2(_15443 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _15550 = _15548.y;
                    uint _15554 = _15548.x + (_15550 * 1664525u);
                    uint2 _40208 = uint2(_15554, _15550 + (_15554 * 1664525u));
                    uint2 _15567 = _40208 ^ (_40208 >> uint2(16u));
                    uint _15569 = _15567.y;
                    uint _15573 = _15567.x + (_15569 * 1664525u);
                    uint2 _40209 = uint2(_15573, _15569 + (_15573 * 1664525u));
                    uint2 _15586 = _40209 ^ (_40209 >> uint2(16u));
                    uint2 _15600 = (uint2(_15443 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _15602 = _15600.y;
                    uint _15606 = _15600.x + (_15602 * 1664525u);
                    uint2 _40210 = uint2(_15606, _15602 + (_15606 * 1664525u));
                    uint2 _15619 = _40210 ^ (_40210 >> uint2(16u));
                    uint _15621 = _15619.y;
                    uint _15625 = _15619.x + (_15621 * 1664525u);
                    uint2 _40211 = uint2(_15625, _15621 + (_15625 * 1664525u));
                    uint2 _15638 = _40211 ^ (_40211 >> uint2(16u));
                    uint2 _15652 = (uint2(_15443 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _15654 = _15652.y;
                    uint _15658 = _15652.x + (_15654 * 1664525u);
                    uint2 _40212 = uint2(_15658, _15654 + (_15658 * 1664525u));
                    uint2 _15671 = _40212 ^ (_40212 >> uint2(16u));
                    uint _15673 = _15671.y;
                    uint _15677 = _15671.x + (_15673 * 1664525u);
                    uint2 _40213 = uint2(_15677, _15673 + (_15677 * 1664525u));
                    uint2 _15690 = _40213 ^ (_40213 >> uint2(16u));
                    float _15478 = _15451.x;
                    float _12500 = (mix(mix(float((_15534.x ^ _15534.y) >> 8u) * 5.9604644775390625e-08, float((_15586.x ^ _15586.y) >> 8u) * 5.9604644775390625e-08, _15478), mix(float((_15638.x ^ _15638.y) >> 8u) * 5.9604644775390625e-08, float((_15690.x ^ _15690.y) >> 8u) * 5.9604644775390625e-08, _15478), _15451.y) - 0.5) * 1.60000002384185791015625;
                    float _12511 = (1.0 - smoothstep(1.0 + _12500, 3.0 + _12500, _12493)) * (1.0 - step(60.0, _12493));
                    float3 _12523 = fast::normalize(_5168._m1);
                    float2 _12527 = (_5168._m0.xy * 0.60000002384185791015625) + float2(23.0);
                    float2 _15710 = fract(_12527);
                    int2 _15713 = int2(floor(_12527));
                    float2 _15721 = (_15710 * _15710) * (float2(3.0) - (_15710 * 2.0));
                    uint2 _15766 = (uint2(_15713) * uint2(1664525u)) + uint2(1013904223u);
                    uint _15768 = _15766.y;
                    uint _15772 = _15766.x + (_15768 * 1664525u);
                    uint2 _40214 = uint2(_15772, _15768 + (_15772 * 1664525u));
                    uint2 _15785 = _40214 ^ (_40214 >> uint2(16u));
                    uint _15787 = _15785.y;
                    uint _15791 = _15785.x + (_15787 * 1664525u);
                    uint2 _40215 = uint2(_15791, _15787 + (_15791 * 1664525u));
                    uint2 _15804 = _40215 ^ (_40215 >> uint2(16u));
                    uint2 _15818 = (uint2(_15713 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _15820 = _15818.y;
                    uint _15824 = _15818.x + (_15820 * 1664525u);
                    uint2 _40216 = uint2(_15824, _15820 + (_15824 * 1664525u));
                    uint2 _15837 = _40216 ^ (_40216 >> uint2(16u));
                    uint _15839 = _15837.y;
                    uint _15843 = _15837.x + (_15839 * 1664525u);
                    uint2 _40217 = uint2(_15843, _15839 + (_15843 * 1664525u));
                    uint2 _15856 = _40217 ^ (_40217 >> uint2(16u));
                    uint2 _15870 = (uint2(_15713 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _15872 = _15870.y;
                    uint _15876 = _15870.x + (_15872 * 1664525u);
                    uint2 _40218 = uint2(_15876, _15872 + (_15876 * 1664525u));
                    uint2 _15889 = _40218 ^ (_40218 >> uint2(16u));
                    uint _15891 = _15889.y;
                    uint _15895 = _15889.x + (_15891 * 1664525u);
                    uint2 _40219 = uint2(_15895, _15891 + (_15895 * 1664525u));
                    uint2 _15908 = _40219 ^ (_40219 >> uint2(16u));
                    uint2 _15922 = (uint2(_15713 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _15924 = _15922.y;
                    uint _15928 = _15922.x + (_15924 * 1664525u);
                    uint2 _40220 = uint2(_15928, _15924 + (_15928 * 1664525u));
                    uint2 _15941 = _40220 ^ (_40220 >> uint2(16u));
                    uint _15943 = _15941.y;
                    uint _15947 = _15941.x + (_15943 * 1664525u);
                    uint2 _40221 = uint2(_15947, _15943 + (_15947 * 1664525u));
                    uint2 _15960 = _40221 ^ (_40221 >> uint2(16u));
                    float _15748 = _15721.x;
                    float2 _12534 = (_5168._m0.xy * 2.7000000476837158203125) + float2(5.0);
                    float2 _15980 = fract(_12534);
                    int2 _15983 = int2(floor(_12534));
                    float2 _15991 = (_15980 * _15980) * (float2(3.0) - (_15980 * 2.0));
                    uint2 _16036 = (uint2(_15983) * uint2(1664525u)) + uint2(1013904223u);
                    uint _16038 = _16036.y;
                    uint _16042 = _16036.x + (_16038 * 1664525u);
                    uint2 _40222 = uint2(_16042, _16038 + (_16042 * 1664525u));
                    uint2 _16055 = _40222 ^ (_40222 >> uint2(16u));
                    uint _16057 = _16055.y;
                    uint _16061 = _16055.x + (_16057 * 1664525u);
                    uint2 _40223 = uint2(_16061, _16057 + (_16061 * 1664525u));
                    uint2 _16074 = _40223 ^ (_40223 >> uint2(16u));
                    uint2 _16088 = (uint2(_15983 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _16090 = _16088.y;
                    uint _16094 = _16088.x + (_16090 * 1664525u);
                    uint2 _40224 = uint2(_16094, _16090 + (_16094 * 1664525u));
                    uint2 _16107 = _40224 ^ (_40224 >> uint2(16u));
                    uint _16109 = _16107.y;
                    uint _16113 = _16107.x + (_16109 * 1664525u);
                    uint2 _40225 = uint2(_16113, _16109 + (_16113 * 1664525u));
                    uint2 _16126 = _40225 ^ (_40225 >> uint2(16u));
                    uint2 _16140 = (uint2(_15983 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _16142 = _16140.y;
                    uint _16146 = _16140.x + (_16142 * 1664525u);
                    uint2 _40226 = uint2(_16146, _16142 + (_16146 * 1664525u));
                    uint2 _16159 = _40226 ^ (_40226 >> uint2(16u));
                    uint _16161 = _16159.y;
                    uint _16165 = _16159.x + (_16161 * 1664525u);
                    uint2 _40227 = uint2(_16165, _16161 + (_16165 * 1664525u));
                    uint2 _16178 = _40227 ^ (_40227 >> uint2(16u));
                    uint2 _16192 = (uint2(_15983 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _16194 = _16192.y;
                    uint _16198 = _16192.x + (_16194 * 1664525u);
                    uint2 _40228 = uint2(_16198, _16194 + (_16198 * 1664525u));
                    uint2 _16211 = _40228 ^ (_40228 >> uint2(16u));
                    uint _16213 = _16211.y;
                    uint _16217 = _16211.x + (_16213 * 1664525u);
                    uint2 _40229 = uint2(_16217, _16213 + (_16217 * 1664525u));
                    uint2 _16230 = _40229 ^ (_40229 >> uint2(16u));
                    float _16018 = _15991.x;
                    float2 _12542 = (_5168._m0.xy * 9.0) + float2(71.0);
                    float2 _16250 = fract(_12542);
                    int2 _16253 = int2(floor(_12542));
                    float2 _16261 = (_16250 * _16250) * (float2(3.0) - (_16250 * 2.0));
                    uint2 _16306 = (uint2(_16253) * uint2(1664525u)) + uint2(1013904223u);
                    uint _16308 = _16306.y;
                    uint _16312 = _16306.x + (_16308 * 1664525u);
                    uint2 _40230 = uint2(_16312, _16308 + (_16312 * 1664525u));
                    uint2 _16325 = _40230 ^ (_40230 >> uint2(16u));
                    uint _16327 = _16325.y;
                    uint _16331 = _16325.x + (_16327 * 1664525u);
                    uint2 _40231 = uint2(_16331, _16327 + (_16331 * 1664525u));
                    uint2 _16344 = _40231 ^ (_40231 >> uint2(16u));
                    uint2 _16358 = (uint2(_16253 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _16360 = _16358.y;
                    uint _16364 = _16358.x + (_16360 * 1664525u);
                    uint2 _40232 = uint2(_16364, _16360 + (_16364 * 1664525u));
                    uint2 _16377 = _40232 ^ (_40232 >> uint2(16u));
                    uint _16379 = _16377.y;
                    uint _16383 = _16377.x + (_16379 * 1664525u);
                    uint2 _40233 = uint2(_16383, _16379 + (_16383 * 1664525u));
                    uint2 _16396 = _40233 ^ (_40233 >> uint2(16u));
                    uint2 _16410 = (uint2(_16253 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _16412 = _16410.y;
                    uint _16416 = _16410.x + (_16412 * 1664525u);
                    uint2 _40234 = uint2(_16416, _16412 + (_16416 * 1664525u));
                    uint2 _16429 = _40234 ^ (_40234 >> uint2(16u));
                    uint _16431 = _16429.y;
                    uint _16435 = _16429.x + (_16431 * 1664525u);
                    uint2 _40235 = uint2(_16435, _16431 + (_16435 * 1664525u));
                    uint2 _16448 = _40235 ^ (_40235 >> uint2(16u));
                    uint2 _16462 = (uint2(_16253 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _16464 = _16462.y;
                    uint _16468 = _16462.x + (_16464 * 1664525u);
                    uint2 _40236 = uint2(_16468, _16464 + (_16468 * 1664525u));
                    uint2 _16481 = _40236 ^ (_40236 >> uint2(16u));
                    uint _16483 = _16481.y;
                    uint _16487 = _16481.x + (_16483 * 1664525u);
                    uint2 _40237 = uint2(_16487, _16483 + (_16487 * 1664525u));
                    uint2 _16500 = _40237 ^ (_40237 >> uint2(16u));
                    float _16288 = _16261.x;
                    float _12546 = (((mix(mix(float((_15804.x ^ _15804.y) >> 8u) * 5.9604644775390625e-08, float((_15856.x ^ _15856.y) >> 8u) * 5.9604644775390625e-08, _15748), mix(float((_15908.x ^ _15908.y) >> 8u) * 5.9604644775390625e-08, float((_15960.x ^ _15960.y) >> 8u) * 5.9604644775390625e-08, _15748), _15721.y) - 0.5) * 0.0500000007450580596923828125) + ((mix(mix(float((_16074.x ^ _16074.y) >> 8u) * 5.9604644775390625e-08, float((_16126.x ^ _16126.y) >> 8u) * 5.9604644775390625e-08, _16018), mix(float((_16178.x ^ _16178.y) >> 8u) * 5.9604644775390625e-08, float((_16230.x ^ _16230.y) >> 8u) * 5.9604644775390625e-08, _16018), _15991.y) - 0.5) * 0.039999999105930328369140625)) + ((mix(mix(float((_16344.x ^ _16344.y) >> 8u) * 5.9604644775390625e-08, float((_16396.x ^ _16396.y) >> 8u) * 5.9604644775390625e-08, _16288), mix(float((_16448.x ^ _16448.y) >> 8u) * 5.9604644775390625e-08, float((_16500.x ^ _16500.y) >> 8u) * 5.9604644775390625e-08, _16288), _16261.y) - 0.5) * 0.02999999932944774627685546875);
                    float _12549 = _12523.z;
                    float _12552 = smoothstep(0.819999992847442626953125, 0.699999988079071044921875, _12549 + fast::clamp(_12546, -0.0350000001490116119384765625, 0.0350000001490116119384765625));
                    float2 _12556 = powr(abs(_12523.xy), float2(4.0));
                    float2 _12565 = _12556 / float2((_12556.x + _12556.y) + 9.9999997473787516355514526367188e-05);
                    float _12571 = _12565.x;
                    float _12572 = mix(_5168._m0.y, _5168._m0.x, _12571);
                    float2 _12583 = float2(_5168._m0.xz);
                    float2 _12584 = _12583 * 0.20000000298023223876953125;
                    float2 _16516 = dfdx(_12584);
                    float2 _16518 = dfdy(_12584);
                    float2 _16522 = float2(int2(_1207.get_width(), _1207.get_height()));
                    float _16526 = _16522.x;
                    float _16529 = floor((_16522.y / _16526) + 0.5);
                    float _16545 = (0.5 * exp2(log2(fast::max(fast::max(length(_16516), length(_16518)) * _16526, 1.0)))) / _16526;
                    float2 _16553 = fast::clamp(fract(_12584), float2(_16545), float2(1.0 - _16545));
                    float2 _16567 = float2(1.0, 1.0 / _16529);
                    float2 _12590 = float2(_5168._m0.yz);
                    float2 _12591 = _12590 * 0.20000000298023223876953125;
                    float2 _16586 = dfdx(_12591);
                    float2 _16588 = dfdy(_12591);
                    float2 _16592 = float2(int2(_1207.get_width(), _1207.get_height()));
                    float _16596 = _16592.x;
                    float _16599 = floor((_16592.y / _16596) + 0.5);
                    float _16615 = (0.5 * exp2(log2(fast::max(fast::max(length(_16586), length(_16588)) * _16596, 1.0)))) / _16596;
                    float2 _16623 = fast::clamp(fract(_12591), float2(_16615), float2(1.0 - _16615));
                    float2 _16637 = float2(1.0, 1.0 / _16599);
                    float3 _12595 = float3(_12571);
                    float2 _12598 = _5168._m0.xy * 0.20000000298023223876953125;
                    float2 _16656 = dfdx(_12598);
                    float2 _16658 = dfdy(_12598);
                    float2 _16662 = float2(int2(_1207.get_width(), _1207.get_height()));
                    float _16666 = _16662.x;
                    float _16669 = floor((_16662.y / _16666) + 0.5);
                    float _16685 = (0.5 * exp2(log2(fast::max(fast::max(length(_16656), length(_16658)) * _16666, 1.0)))) / _16666;
                    float2 _16693 = fast::clamp(fract(_12598), float2(_16685), float2(1.0 - _16685));
                    float2 _16707 = float2(1.0, 1.0 / _16669);
                    float3 _12601 = float3(smoothstep(0.5, 0.800000011920928955078125, _12549));
                    float2 _12610 = (_12583 * 0.0430000014603137969970703125) + float2(0.37000000476837158203125);
                    float2 _16726 = dfdx(_12610);
                    float2 _16728 = dfdy(_12610);
                    float2 _16732 = float2(int2(_1207.get_width(), _1207.get_height()));
                    float _16736 = _16732.x;
                    float _16739 = floor((_16732.y / _16736) + 0.5);
                    float _16755 = (0.5 * exp2(log2(fast::max(fast::max(length(_16726), length(_16728)) * _16736, 1.0)))) / _16736;
                    float2 _16763 = fast::clamp(fract(_12610), float2(_16755), float2(1.0 - _16755));
                    float2 _16777 = float2(1.0, 1.0 / _16739);
                    float2 _12619 = (_12590 * 0.0430000014603137969970703125) + float2(0.37000000476837158203125);
                    float2 _16796 = dfdx(_12619);
                    float2 _16798 = dfdy(_12619);
                    float2 _16802 = float2(int2(_1207.get_width(), _1207.get_height()));
                    float _16806 = _16802.x;
                    float _16809 = floor((_16802.y / _16806) + 0.5);
                    float _16825 = (0.5 * exp2(log2(fast::max(fast::max(length(_16796), length(_16798)) * _16806, 1.0)))) / _16806;
                    float2 _16833 = fast::clamp(fract(_12619), float2(_16825), float2(1.0 - _16825));
                    float2 _16847 = float2(1.0, 1.0 / _16809);
                    float2 _12628 = (_5168._m0.xy * 0.0430000014603137969970703125) + float2(0.37000000476837158203125);
                    float2 _16866 = dfdx(_12628);
                    float2 _16868 = dfdy(_12628);
                    float2 _16872 = float2(int2(_1207.get_width(), _1207.get_height()));
                    float _16876 = _16872.x;
                    float _16879 = floor((_16872.y / _16876) + 0.5);
                    float _16895 = (0.5 * exp2(log2(fast::max(fast::max(length(_16866), length(_16868)) * _16876, 1.0)))) / _16876;
                    float2 _16903 = fast::clamp(fract(_12628), float2(_16895), float2(1.0 - _16895));
                    float2 _16917 = float2(1.0, 1.0 / _16879);
                    float2 _12636 = (_5168._m0.xy * 0.3499999940395355224609375) + float2(61.0);
                    float2 _16940 = fract(_12636);
                    int2 _16943 = int2(floor(_12636));
                    float2 _16951 = (_16940 * _16940) * (float2(3.0) - (_16940 * 2.0));
                    uint2 _16996 = (uint2(_16943) * uint2(1664525u)) + uint2(1013904223u);
                    uint _16998 = _16996.y;
                    uint _17002 = _16996.x + (_16998 * 1664525u);
                    uint2 _40238 = uint2(_17002, _16998 + (_17002 * 1664525u));
                    uint2 _17015 = _40238 ^ (_40238 >> uint2(16u));
                    uint _17017 = _17015.y;
                    uint _17021 = _17015.x + (_17017 * 1664525u);
                    uint2 _40239 = uint2(_17021, _17017 + (_17021 * 1664525u));
                    uint2 _17034 = _40239 ^ (_40239 >> uint2(16u));
                    uint2 _17048 = (uint2(_16943 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _17050 = _17048.y;
                    uint _17054 = _17048.x + (_17050 * 1664525u);
                    uint2 _40240 = uint2(_17054, _17050 + (_17054 * 1664525u));
                    uint2 _17067 = _40240 ^ (_40240 >> uint2(16u));
                    uint _17069 = _17067.y;
                    uint _17073 = _17067.x + (_17069 * 1664525u);
                    uint2 _40241 = uint2(_17073, _17069 + (_17073 * 1664525u));
                    uint2 _17086 = _40241 ^ (_40241 >> uint2(16u));
                    uint2 _17100 = (uint2(_16943 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _17102 = _17100.y;
                    uint _17106 = _17100.x + (_17102 * 1664525u);
                    uint2 _40242 = uint2(_17106, _17102 + (_17106 * 1664525u));
                    uint2 _17119 = _40242 ^ (_40242 >> uint2(16u));
                    uint _17121 = _17119.y;
                    uint _17125 = _17119.x + (_17121 * 1664525u);
                    uint2 _40243 = uint2(_17125, _17121 + (_17125 * 1664525u));
                    uint2 _17138 = _40243 ^ (_40243 >> uint2(16u));
                    uint2 _17152 = (uint2(_16943 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _17154 = _17152.y;
                    uint _17158 = _17152.x + (_17154 * 1664525u);
                    uint2 _40244 = uint2(_17158, _17154 + (_17158 * 1664525u));
                    uint2 _17171 = _40244 ^ (_40244 >> uint2(16u));
                    uint _17173 = _17171.y;
                    uint _17177 = _17171.x + (_17173 * 1664525u);
                    uint2 _40245 = uint2(_17177, _17173 + (_17177 * 1664525u));
                    uint2 _17190 = _40245 ^ (_40245 >> uint2(16u));
                    float _16978 = _16951.x;
                    float2 _12649 = (float2(_5168._m0.x + _5168._m0.y, _5168._m0.z) * 0.89999997615814208984375) + float2(37.0);
                    float2 _17210 = fract(_12649);
                    int2 _17213 = int2(floor(_12649));
                    float2 _17221 = (_17210 * _17210) * (float2(3.0) - (_17210 * 2.0));
                    uint2 _17266 = (uint2(_17213) * uint2(1664525u)) + uint2(1013904223u);
                    uint _17268 = _17266.y;
                    uint _17272 = _17266.x + (_17268 * 1664525u);
                    uint2 _40246 = uint2(_17272, _17268 + (_17272 * 1664525u));
                    uint2 _17285 = _40246 ^ (_40246 >> uint2(16u));
                    uint _17287 = _17285.y;
                    uint _17291 = _17285.x + (_17287 * 1664525u);
                    uint2 _40247 = uint2(_17291, _17287 + (_17291 * 1664525u));
                    uint2 _17304 = _40247 ^ (_40247 >> uint2(16u));
                    uint2 _17318 = (uint2(_17213 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _17320 = _17318.y;
                    uint _17324 = _17318.x + (_17320 * 1664525u);
                    uint2 _40248 = uint2(_17324, _17320 + (_17324 * 1664525u));
                    uint2 _17337 = _40248 ^ (_40248 >> uint2(16u));
                    uint _17339 = _17337.y;
                    uint _17343 = _17337.x + (_17339 * 1664525u);
                    uint2 _40249 = uint2(_17343, _17339 + (_17343 * 1664525u));
                    uint2 _17356 = _40249 ^ (_40249 >> uint2(16u));
                    uint2 _17370 = (uint2(_17213 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _17372 = _17370.y;
                    uint _17376 = _17370.x + (_17372 * 1664525u);
                    uint2 _40250 = uint2(_17376, _17372 + (_17376 * 1664525u));
                    uint2 _17389 = _40250 ^ (_40250 >> uint2(16u));
                    uint _17391 = _17389.y;
                    uint _17395 = _17389.x + (_17391 * 1664525u);
                    uint2 _40251 = uint2(_17395, _17391 + (_17395 * 1664525u));
                    uint2 _17408 = _40251 ^ (_40251 >> uint2(16u));
                    uint2 _17422 = (uint2(_17213 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _17424 = _17422.y;
                    uint _17428 = _17422.x + (_17424 * 1664525u);
                    uint2 _40252 = uint2(_17428, _17424 + (_17428 * 1664525u));
                    uint2 _17441 = _40252 ^ (_40252 >> uint2(16u));
                    uint _17443 = _17441.y;
                    uint _17447 = _17441.x + (_17443 * 1664525u);
                    uint2 _40253 = uint2(_17447, _17443 + (_17447 * 1664525u));
                    uint2 _17460 = _40253 ^ (_40253 >> uint2(16u));
                    float _17248 = _17221.x;
                    float2 _12672 = float2(_12572 * 0.17000000178813934326171875, _5168._m0.z * 0.0500000007450580596923828125) + float2(13.0);
                    float2 _17480 = fract(_12672);
                    int2 _17483 = int2(floor(_12672));
                    float2 _17491 = (_17480 * _17480) * (float2(3.0) - (_17480 * 2.0));
                    uint2 _17536 = (uint2(_17483) * uint2(1664525u)) + uint2(1013904223u);
                    uint _17538 = _17536.y;
                    uint _17542 = _17536.x + (_17538 * 1664525u);
                    uint2 _40254 = uint2(_17542, _17538 + (_17542 * 1664525u));
                    uint2 _17555 = _40254 ^ (_40254 >> uint2(16u));
                    uint _17557 = _17555.y;
                    uint _17561 = _17555.x + (_17557 * 1664525u);
                    uint2 _40255 = uint2(_17561, _17557 + (_17561 * 1664525u));
                    uint2 _17574 = _40255 ^ (_40255 >> uint2(16u));
                    uint2 _17588 = (uint2(_17483 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _17590 = _17588.y;
                    uint _17594 = _17588.x + (_17590 * 1664525u);
                    uint2 _40256 = uint2(_17594, _17590 + (_17594 * 1664525u));
                    uint2 _17607 = _40256 ^ (_40256 >> uint2(16u));
                    uint _17609 = _17607.y;
                    uint _17613 = _17607.x + (_17609 * 1664525u);
                    uint2 _40257 = uint2(_17613, _17609 + (_17613 * 1664525u));
                    uint2 _17626 = _40257 ^ (_40257 >> uint2(16u));
                    uint2 _17640 = (uint2(_17483 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _17642 = _17640.y;
                    uint _17646 = _17640.x + (_17642 * 1664525u);
                    uint2 _40258 = uint2(_17646, _17642 + (_17646 * 1664525u));
                    uint2 _17659 = _40258 ^ (_40258 >> uint2(16u));
                    uint _17661 = _17659.y;
                    uint _17665 = _17659.x + (_17661 * 1664525u);
                    uint2 _40259 = uint2(_17665, _17661 + (_17665 * 1664525u));
                    uint2 _17678 = _40259 ^ (_40259 >> uint2(16u));
                    uint2 _17692 = (uint2(_17483 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _17694 = _17692.y;
                    uint _17698 = _17692.x + (_17694 * 1664525u);
                    uint2 _40260 = uint2(_17698, _17694 + (_17698 * 1664525u));
                    uint2 _17711 = _40260 ^ (_40260 >> uint2(16u));
                    uint _17713 = _17711.y;
                    uint _17717 = _17711.x + (_17713 * 1664525u);
                    uint2 _40261 = uint2(_17717, _17713 + (_17717 * 1664525u));
                    uint2 _17730 = _40261 ^ (_40261 >> uint2(16u));
                    float _17518 = _17491.x;
                    float2 _12683 = float2(_12572 * 0.300000011920928955078125, 3.0);
                    float2 _17750 = fract(_12683);
                    int2 _17753 = int2(floor(_12683));
                    float2 _17761 = (_17750 * _17750) * (float2(3.0) - (_17750 * 2.0));
                    uint2 _17806 = (uint2(_17753) * uint2(1664525u)) + uint2(1013904223u);
                    uint _17808 = _17806.y;
                    uint _17812 = _17806.x + (_17808 * 1664525u);
                    uint2 _40262 = uint2(_17812, _17808 + (_17812 * 1664525u));
                    uint2 _17825 = _40262 ^ (_40262 >> uint2(16u));
                    uint _17827 = _17825.y;
                    uint _17831 = _17825.x + (_17827 * 1664525u);
                    uint2 _40263 = uint2(_17831, _17827 + (_17831 * 1664525u));
                    uint2 _17844 = _40263 ^ (_40263 >> uint2(16u));
                    uint2 _17858 = (uint2(_17753 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _17860 = _17858.y;
                    uint _17864 = _17858.x + (_17860 * 1664525u);
                    uint2 _40264 = uint2(_17864, _17860 + (_17864 * 1664525u));
                    uint2 _17877 = _40264 ^ (_40264 >> uint2(16u));
                    uint _17879 = _17877.y;
                    uint _17883 = _17877.x + (_17879 * 1664525u);
                    uint2 _40265 = uint2(_17883, _17879 + (_17883 * 1664525u));
                    uint2 _17896 = _40265 ^ (_40265 >> uint2(16u));
                    uint2 _17910 = (uint2(_17753 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _17912 = _17910.y;
                    uint _17916 = _17910.x + (_17912 * 1664525u);
                    uint2 _40266 = uint2(_17916, _17912 + (_17916 * 1664525u));
                    uint2 _17929 = _40266 ^ (_40266 >> uint2(16u));
                    uint _17931 = _17929.y;
                    uint _17935 = _17929.x + (_17931 * 1664525u);
                    uint2 _40267 = uint2(_17935, _17931 + (_17935 * 1664525u));
                    uint2 _17948 = _40267 ^ (_40267 >> uint2(16u));
                    uint2 _17962 = (uint2(_17753 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _17964 = _17962.y;
                    uint _17968 = _17962.x + (_17964 * 1664525u);
                    uint2 _40268 = uint2(_17968, _17964 + (_17968 * 1664525u));
                    uint2 _17981 = _40268 ^ (_40268 >> uint2(16u));
                    uint _17983 = _17981.y;
                    uint _17987 = _17981.x + (_17983 * 1664525u);
                    uint2 _40269 = uint2(_17987, _17983 + (_17987 * 1664525u));
                    uint2 _18000 = _40269 ^ (_40269 >> uint2(16u));
                    float _17788 = _17761.x;
                    float _12687 = fract(((_5168._m0.z * 0.20000000298023223876953125) + (2.0 * mix(mix(float((_17574.x ^ _17574.y) >> 8u) * 5.9604644775390625e-08, float((_17626.x ^ _17626.y) >> 8u) * 5.9604644775390625e-08, _17518), mix(float((_17678.x ^ _17678.y) >> 8u) * 5.9604644775390625e-08, float((_17730.x ^ _17730.y) >> 8u) * 5.9604644775390625e-08, _17518), _17491.y))) + (0.5 * mix(mix(float((_17844.x ^ _17844.y) >> 8u) * 5.9604644775390625e-08, float((_17896.x ^ _17896.y) >> 8u) * 5.9604644775390625e-08, _17788), mix(float((_17948.x ^ _17948.y) >> 8u) * 5.9604644775390625e-08, float((_18000.x ^ _18000.y) >> 8u) * 5.9604644775390625e-08, _17788), _17761.y)));
                    float2 _12696 = float2(_12572 * 0.3300000131130218505859375, _5168._m0.z * 0.2700000107288360595703125) + float2(29.0);
                    float2 _18020 = fract(_12696);
                    int2 _18023 = int2(floor(_12696));
                    float2 _18031 = (_18020 * _18020) * (float2(3.0) - (_18020 * 2.0));
                    uint2 _18076 = (uint2(_18023) * uint2(1664525u)) + uint2(1013904223u);
                    uint _18078 = _18076.y;
                    uint _18082 = _18076.x + (_18078 * 1664525u);
                    uint2 _40270 = uint2(_18082, _18078 + (_18082 * 1664525u));
                    uint2 _18095 = _40270 ^ (_40270 >> uint2(16u));
                    uint _18097 = _18095.y;
                    uint _18101 = _18095.x + (_18097 * 1664525u);
                    uint2 _40271 = uint2(_18101, _18097 + (_18101 * 1664525u));
                    uint2 _18114 = _40271 ^ (_40271 >> uint2(16u));
                    uint2 _18128 = (uint2(_18023 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _18130 = _18128.y;
                    uint _18134 = _18128.x + (_18130 * 1664525u);
                    uint2 _40272 = uint2(_18134, _18130 + (_18134 * 1664525u));
                    uint2 _18147 = _40272 ^ (_40272 >> uint2(16u));
                    uint _18149 = _18147.y;
                    uint _18153 = _18147.x + (_18149 * 1664525u);
                    uint2 _40273 = uint2(_18153, _18149 + (_18153 * 1664525u));
                    uint2 _18166 = _40273 ^ (_40273 >> uint2(16u));
                    uint2 _18180 = (uint2(_18023 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _18182 = _18180.y;
                    uint _18186 = _18180.x + (_18182 * 1664525u);
                    uint2 _40274 = uint2(_18186, _18182 + (_18186 * 1664525u));
                    uint2 _18199 = _40274 ^ (_40274 >> uint2(16u));
                    uint _18201 = _18199.y;
                    uint _18205 = _18199.x + (_18201 * 1664525u);
                    uint2 _40275 = uint2(_18205, _18201 + (_18205 * 1664525u));
                    uint2 _18218 = _40275 ^ (_40275 >> uint2(16u));
                    uint2 _18232 = (uint2(_18023 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _18234 = _18232.y;
                    uint _18238 = _18232.x + (_18234 * 1664525u);
                    uint2 _40276 = uint2(_18238, _18234 + (_18238 * 1664525u));
                    uint2 _18251 = _40276 ^ (_40276 >> uint2(16u));
                    uint _18253 = _18251.y;
                    uint _18257 = _18251.x + (_18253 * 1664525u);
                    uint2 _40277 = uint2(_18257, _18253 + (_18257 * 1664525u));
                    uint2 _18270 = _40277 ^ (_40277 >> uint2(16u));
                    float _18058 = _18031.x;
                    float2 _12724 = float2((_12572 * 0.800000011920928955078125) + (0.300000011920928955078125 * _5168._m0.z), _5168._m0.z * 0.3499999940395355224609375) + float2(91.0);
                    float2 _18290 = fract(_12724);
                    int2 _18293 = int2(floor(_12724));
                    float2 _18301 = (_18290 * _18290) * (float2(3.0) - (_18290 * 2.0));
                    uint2 _18346 = (uint2(_18293) * uint2(1664525u)) + uint2(1013904223u);
                    uint _18348 = _18346.y;
                    uint _18352 = _18346.x + (_18348 * 1664525u);
                    uint2 _40278 = uint2(_18352, _18348 + (_18352 * 1664525u));
                    uint2 _18365 = _40278 ^ (_40278 >> uint2(16u));
                    uint _18367 = _18365.y;
                    uint _18371 = _18365.x + (_18367 * 1664525u);
                    uint2 _40279 = uint2(_18371, _18367 + (_18371 * 1664525u));
                    uint2 _18384 = _40279 ^ (_40279 >> uint2(16u));
                    uint2 _18398 = (uint2(_18293 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _18400 = _18398.y;
                    uint _18404 = _18398.x + (_18400 * 1664525u);
                    uint2 _40280 = uint2(_18404, _18400 + (_18404 * 1664525u));
                    uint2 _18417 = _40280 ^ (_40280 >> uint2(16u));
                    uint _18419 = _18417.y;
                    uint _18423 = _18417.x + (_18419 * 1664525u);
                    uint2 _40281 = uint2(_18423, _18419 + (_18423 * 1664525u));
                    uint2 _18436 = _40281 ^ (_40281 >> uint2(16u));
                    uint2 _18450 = (uint2(_18293 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _18452 = _18450.y;
                    uint _18456 = _18450.x + (_18452 * 1664525u);
                    uint2 _40282 = uint2(_18456, _18452 + (_18456 * 1664525u));
                    uint2 _18469 = _40282 ^ (_40282 >> uint2(16u));
                    uint _18471 = _18469.y;
                    uint _18475 = _18469.x + (_18471 * 1664525u);
                    uint2 _40283 = uint2(_18475, _18471 + (_18475 * 1664525u));
                    uint2 _18488 = _40283 ^ (_40283 >> uint2(16u));
                    uint2 _18502 = (uint2(_18293 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _18504 = _18502.y;
                    uint _18508 = _18502.x + (_18504 * 1664525u);
                    uint2 _40284 = uint2(_18508, _18504 + (_18508 * 1664525u));
                    uint2 _18521 = _40284 ^ (_40284 >> uint2(16u));
                    uint _18523 = _18521.y;
                    uint _18527 = _18521.x + (_18523 * 1664525u);
                    uint2 _40285 = uint2(_18527, _18523 + (_18527 * 1664525u));
                    uint2 _18540 = _40285 ^ (_40285 >> uint2(16u));
                    float _18328 = _18301.x;
                    float2 _12738 = float2(_12572 * 2.099999904632568359375, _5168._m0.z * 1.2999999523162841796875) + float2(47.0);
                    float2 _18560 = fract(_12738);
                    int2 _18563 = int2(floor(_12738));
                    float2 _18571 = (_18560 * _18560) * (float2(3.0) - (_18560 * 2.0));
                    uint2 _18616 = (uint2(_18563) * uint2(1664525u)) + uint2(1013904223u);
                    uint _18618 = _18616.y;
                    uint _18622 = _18616.x + (_18618 * 1664525u);
                    uint2 _40286 = uint2(_18622, _18618 + (_18622 * 1664525u));
                    uint2 _18635 = _40286 ^ (_40286 >> uint2(16u));
                    uint _18637 = _18635.y;
                    uint _18641 = _18635.x + (_18637 * 1664525u);
                    uint2 _40287 = uint2(_18641, _18637 + (_18641 * 1664525u));
                    uint2 _18654 = _40287 ^ (_40287 >> uint2(16u));
                    uint2 _18668 = (uint2(_18563 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _18670 = _18668.y;
                    uint _18674 = _18668.x + (_18670 * 1664525u);
                    uint2 _40288 = uint2(_18674, _18670 + (_18674 * 1664525u));
                    uint2 _18687 = _40288 ^ (_40288 >> uint2(16u));
                    uint _18689 = _18687.y;
                    uint _18693 = _18687.x + (_18689 * 1664525u);
                    uint2 _40289 = uint2(_18693, _18689 + (_18693 * 1664525u));
                    uint2 _18706 = _40289 ^ (_40289 >> uint2(16u));
                    uint2 _18720 = (uint2(_18563 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _18722 = _18720.y;
                    uint _18726 = _18720.x + (_18722 * 1664525u);
                    uint2 _40290 = uint2(_18726, _18722 + (_18726 * 1664525u));
                    uint2 _18739 = _40290 ^ (_40290 >> uint2(16u));
                    uint _18741 = _18739.y;
                    uint _18745 = _18739.x + (_18741 * 1664525u);
                    uint2 _40291 = uint2(_18745, _18741 + (_18745 * 1664525u));
                    uint2 _18758 = _40291 ^ (_40291 >> uint2(16u));
                    uint2 _18772 = (uint2(_18563 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                    uint _18774 = _18772.y;
                    uint _18778 = _18772.x + (_18774 * 1664525u);
                    uint2 _40292 = uint2(_18778, _18774 + (_18778 * 1664525u));
                    uint2 _18791 = _40292 ^ (_40292 >> uint2(16u));
                    uint _18793 = _18791.y;
                    uint _18797 = _18791.x + (_18793 * 1664525u);
                    uint2 _40293 = uint2(_18797, _18793 + (_18797 * 1664525u));
                    uint2 _18810 = _40293 ^ (_40293 >> uint2(16u));
                    float _18598 = _18571.x;
                    float3 _12748 = ((float3(0.62000000476837158203125, 0.569999992847442626953125, 0.5) * (0.300000011920928955078125 + (1.5 * dot(mix(mix(_1207.sample(_1207Smplr, float2(_16553.x, (_16553.y + 1.0) / _16529), gradient2d(_16516 * _16567, _16518 * _16567)).xyz, _1207.sample(_1207Smplr, float2(_16623.x, (_16623.y + 1.0) / _16599), gradient2d(_16586 * _16637, _16588 * _16637)).xyz, _12595), _1207.sample(_1207Smplr, float2(_16693.x, (_16693.y + 1.0) / _16669), gradient2d(_16656 * _16707, _16658 * _16707)).xyz, _12601), float3(0.333000004291534423828125))))) * (0.64999997615814208984375 + (0.699999988079071044921875 * dot(mix(mix(_1207.sample(_1207Smplr, float2(_16763.x, (_16763.y + 1.0) / _16739), gradient2d(_16726 * _16777, _16728 * _16777)).xyz, _1207.sample(_1207Smplr, float2(_16833.x, (_16833.y + 1.0) / _16809), gradient2d(_16796 * _16847, _16798 * _16847)).xyz, _12595), _1207.sample(_1207Smplr, float2(_16903.x, (_16903.y + 1.0) / _16879), gradient2d(_16866 * _16917, _16868 * _16917)).xyz, _12601), float3(0.333000004291534423828125))))) * (1.0 - (0.5 * ((((smoothstep(0.0, 0.0500000007450580596923828125, _12687) * (1.0 - smoothstep(0.0500000007450580596923828125, 0.119999997317790985107421875, _12687))) * 0.550000011920928955078125) + (smoothstep(0.89999997615814208984375, 1.0, _12687) * 0.4000000059604644775390625)) * smoothstep(0.4000000059604644775390625, 0.62000000476837158203125, mix(mix(float((_18114.x ^ _18114.y) >> 8u) * 5.9604644775390625e-08, float((_18166.x ^ _18166.y) >> 8u) * 5.9604644775390625e-08, _18058), mix(float((_18218.x ^ _18218.y) >> 8u) * 5.9604644775390625e-08, float((_18270.x ^ _18270.y) >> 8u) * 5.9604644775390625e-08, _18058), _18031.y)))));
                    float _12753 = 0.550000011920928955078125 * fast::max(1.0 - smoothstep(0.0, 0.01200000010430812835693359375, abs(mix(mix(float((_18384.x ^ _18384.y) >> 8u) * 5.9604644775390625e-08, float((_18436.x ^ _18436.y) >> 8u) * 5.9604644775390625e-08, _18328), mix(float((_18488.x ^ _18488.y) >> 8u) * 5.9604644775390625e-08, float((_18540.x ^ _18540.y) >> 8u) * 5.9604644775390625e-08, _18328), _18301.y) - 0.5)), 0.60000002384185791015625 * (1.0 - smoothstep(0.0, 0.017999999225139617919921875, abs(mix(mix(float((_18654.x ^ _18654.y) >> 8u) * 5.9604644775390625e-08, float((_18706.x ^ _18706.y) >> 8u) * 5.9604644775390625e-08, _18598), mix(float((_18758.x ^ _18758.y) >> 8u) * 5.9604644775390625e-08, float((_18810.x ^ _18810.y) >> 8u) * 5.9604644775390625e-08, _18598), _18571.y) - 0.5))));
                    float _12758 = 0.4000000059604644775390625 * ((0.60000002384185791015625 * mix(mix(float((_17034.x ^ _17034.y) >> 8u) * 5.9604644775390625e-08, float((_17086.x ^ _17086.y) >> 8u) * 5.9604644775390625e-08, _16978), mix(float((_17138.x ^ _17138.y) >> 8u) * 5.9604644775390625e-08, float((_17190.x ^ _17190.y) >> 8u) * 5.9604644775390625e-08, _16978), _16951.y)) + (0.4000000059604644775390625 * mix(mix(float((_17304.x ^ _17304.y) >> 8u) * 5.9604644775390625e-08, float((_17356.x ^ _17356.y) >> 8u) * 5.9604644775390625e-08, _17248), mix(float((_17408.x ^ _17408.y) >> 8u) * 5.9604644775390625e-08, float((_17460.x ^ _17460.y) >> 8u) * 5.9604644775390625e-08, _17248), _17221.y)));
                    float4 _11860 = float4(mix(mix(_38761, _14135 * float3(0.300000011920928955078125, 0.2700000107288360595703125, 0.189999997615814208984375), float3(_12511)), ((_12748 * (1.0 - _12753)) * (0.800000011920928955078125 + _12758)) / fast::max(_1083._m0.xyz, float3(0.0500000007450580596923828125)), float3(_12552)), fast::max(fast::max(_38762, _12511 * 0.4000000059604644775390625), smoothstep(0.0500000007450580596923828125, 0.5, _12552))) * select(_5168._m8, _1083._m0, bool4((_1083._m30 & 8) != 0));
                    float4 _38780;
                    if (_11831)
                    {
                        float4 _35333 = _11860;
                        _35333.w = _11860.w * (1.0 - smoothstep(_1083._m23, _1083._m24, _5425));
                        _38780 = _35333;
                    }
                    else
                    {
                        _38780 = _11860;
                    }
                    if ((isunordered(_38780.w, 0.0040000001899898052215576171875) || _38780.w < 0.0040000001899898052215576171875))
                    {
                        break;
                    }
                    float3 _11908 = mix(powr(fast::max((powr(fast::max(_38780.xyz, float3(0.0)), float3(2.2000000476837158203125)) * mix(float3(1.0), _5486, float3(_1083._m18))) + (_38676 * _1083._m18), float3(0.0)), float3(0.4545454680919647216796875)), _382._m6.xyz, _5539);
                    float3 _38873;
                    if (_5553)
                    {
                        float3 _18843 = fast::normalize(_5168._m0 + _11325);
                        float4 _18877 = _954.sample(_954Smplr, float3(-_18843.x, _18843.yz));
                        float _18900 = fast::max(dot(_18843, _382._m31.xyz), 0.0);
                        float _18904 = 1.0 - abs(_18843.z);
                        float _38872;
                        do
                        {
                            if (_382._m7.z <= 0.0)
                            {
                                _38872 = 0.0;
                                break;
                            }
                            float3 _18959 = fast::normalize(_18843);
                            float _18961 = _18959.z;
                            float _38871;
                            if (_18961 > 0.0)
                            {
                                _38871 = fast::clamp((fast::max(_382._m35 - _11278, 0.0) + (_382._m37 * exp((-fast::max(fast::max(_11278, _382._m35) - _382._m35, 0.0)) / _382._m37))) / (_18961 * _382._m7.y), 0.0, 1.0);
                            }
                            else
                            {
                                _38871 = 1.0;
                            }
                            _38872 = (_11251 * (1.0 - smoothstep(0.0, _382._m7.z, _18961))) * mix(_38871, 1.0, _382._m36);
                            break;
                        } while(false);
                        _38873 = mix(_11908, mix((_18877.xyz * _382._m30.xyz) + (_382._m33.xyz * ((((((_18900 * _18900) * _18900) * _18900) * _18904) * _18904) + (0.5 * powr(_18900, 64.0)))), _382._m6.xyz, float3(fast::max(_38872, _382._m6.w * _382._m30.w))), float3(_38740));
                    }
                    else
                    {
                        _38873 = _11908;
                    }
                    float4 _11920 = out.m_5200;
                    float3 _11926 = mix(_11920.xyz, _38873, float3(_38780.w));
                    out.m_5200.x = _11926.x;
                    out.m_5200.y = _11926.y;
                    out.m_5200.z = _11926.z;
                    break;
                } while(false);
            }
        }
        else
        {
            bool _5587 = (_1083._m13 & 6291456) != 0;
            bool _5593;
            if (_5587)
            {
                _5593 = _4349._m2 >= 0;
            }
            else
            {
                _5593 = _5587;
            }
            bool _5601;
            if (_5593)
            {
                _5601 = _4349._m3 != 0;
            }
            else
            {
                _5601 = _5593;
            }
            float2 _37295;
            if (_5593)
            {
                _37295 = gl_FragCoord.xy / float2(_382._m0.zw);
            }
            else
            {
                _37295 = _37292;
            }
            float2 _37302;
            if (_5601)
            {
                float2 _35345 = _37295;
                _35345.x = 1.0 - _37295.x;
                _37302 = _35345;
            }
            else
            {
                _37302 = _37295;
            }
            bool _5633;
            if (_5593)
            {
                _5633 = (_1083._m13 & 16384) == 16384;
            }
            else
            {
                _5633 = _5593;
            }
            float2 _37303;
            if (_5633)
            {
                float3 _5639 = fast::normalize(_5168._m3);
                float3 _19046 = float3(_37292, 1.0);
                float4 _19047 = _1059.sample(_1059Smplr, _19046.xy, uint(rint(_19046.z)));
                float2 _5671 = (fast::normalize(float3x3(_5168._m4, _5168._m5, _5639) * (((_19047.xyz * 2.0) - float3(1.0)) * float3(_1083._m9, _1083._m9, 1.0))) - _5639).xy * _1083._m22;
                float _5674 = -_5671.y;
                float2 _35348 = _5671;
                _35348.y = _5674;
                float2 _37299;
                if (_5601)
                {
                    _37299 = float2(-_5671.x, _5674);
                }
                else
                {
                    _37299 = _35348;
                }
                _37303 = _37302 + _37299;
            }
            else
            {
                _37303 = _37302;
            }
            float4 _37324;
            if (_5593)
            {
                float3 _5696 = float3(_37303, float(_4349._m2));
                _37324 = float4(_5402.sample(_5402Smplr, _5696.xy, uint(rint(_5696.z))).xyz, 1.0);
            }
            else
            {
                float4 _37325;
                if ((_1083._m13 & 33554432) == 33554432)
                {
                    float3 _19117 = transpose(float3x3(_382._m2[0].xyz, _382._m2[1].xyz, _382._m2[2].xyz)) * _382._m2[3].xyz;
                    float3 _19118 = -_19117;
                    float3 _19073 = fast::normalize(_5168._m0 + _19117);
                    float3 _19078 = faceforward(fast::normalize(_5168._m1), _19073, _5168._m1);
                    float _19083 = fast::clamp(1.0 + dot(_19078, _19073), 0.0, 1.0);
                    float3 _19086 = reflect(_19073, _19078);
                    float4 _19134 = _954.sample(_954Smplr, float3(-_19086.x, _19086.yz));
                    float _19157 = fast::max(dot(_19086, _382._m31.xyz), 0.0);
                    float _19161 = 1.0 - abs(_19086.z);
                    float _37323;
                    do
                    {
                        if (_382._m7.z <= 0.0)
                        {
                            _37323 = 0.0;
                            break;
                        }
                        float3 _19216 = fast::normalize(_19086);
                        float _19218 = _19216.z;
                        float _37322;
                        if (_19218 > 0.0)
                        {
                            float _19222 = _19118.z;
                            _37322 = fast::clamp((fast::max(_382._m35 - _19222, 0.0) + (_382._m37 * exp((-fast::max(fast::max(_19222, _382._m35) - _382._m35, 0.0)) / _382._m37))) / (_19218 * _382._m7.y), 0.0, 1.0);
                        }
                        else
                        {
                            _37322 = 1.0;
                        }
                        _37323 = ((_382._m6.w * _382._m34) * (1.0 - smoothstep(0.0, _382._m7.z, _19218))) * mix(_37322, 1.0, _382._m36);
                        break;
                    } while(false);
                    float3 _19145 = mix((_19134.xyz * _382._m30.xyz) + (_382._m33.xyz * ((((((_19157 * _19157) * _19157) * _19157) * _19161) * _19161) + (0.5 * powr(_19157, 64.0)))), _382._m6.xyz, float3(fast::max(_37323, _382._m6.w * _382._m30.w)));
                    _37325 = float4(_19145, mix(0.07999999821186065673828125, 1.0, (((_19083 * _19083) * _19083) * _19083) * _19083));
                }
                else
                {
                    float4 _37326;
                    if ((_1083._m13 & 67108864) == 67108864)
                    {
                        bool _5730 = (_1083._m13 & 16777216) == 16777216;
                        bool _5738;
                        if (_5730)
                        {
                            _5738 = _5425 >= _1083._m24;
                        }
                        else
                        {
                            _5738 = _5730;
                        }
                        if (_5738)
                        {
                            out.m_5200 = float4(0.0);
                            break;
                        }
                        float2 _19436 = float2(_5168._m0.x - _1083._m27, _1083._m28 - _5168._m0.y) * _1083._m29;
                        float2 _19440 = fast::clamp(_19436, float2(0.0), float2(1.0));
                        float2 _19448 = (_19440 * float2(int2(_1211.get_width(), _1211.get_height()))) - float2(0.5);
                        int2 _19451 = int2(floor(_19448));
                        float2 _19453 = fract(_19448);
                        float4 _20159 = _1211.read(uint2(clamp(_19451, int2(0), int2(_1211.get_width(), _1211.get_height()) - int2(1))), 0);
                        float _20162 = _20159.z * 255.0;
                        bool _20163 = _20162 > 254.5;
                        bool _20170;
                        if (_20163)
                        {
                            _20170 = (_20159.x * 255.0) < 254.5;
                        }
                        else
                        {
                            _20170 = _20163;
                        }
                        float _37312;
                        if (_20170)
                        {
                            _37312 = _20159.x * 255.0;
                        }
                        else
                        {
                            _37312 = _20162;
                        }
                        float4 _37313;
                        if (_20170)
                        {
                            _37313 = float4(0.0, 0.0, 0.0, _20159.w);
                        }
                        else
                        {
                            _37313 = _20159;
                        }
                        float4 _20210 = _1211.read(uint2(clamp(_19451 + int2(1, 0), int2(0), int2(_1211.get_width(), _1211.get_height()) - int2(1))), 0);
                        float _20213 = _20210.z * 255.0;
                        bool _20214 = _20213 > 254.5;
                        bool _20221;
                        if (_20214)
                        {
                            _20221 = (_20210.x * 255.0) < 254.5;
                        }
                        else
                        {
                            _20221 = _20214;
                        }
                        float _37314;
                        if (_20221)
                        {
                            _37314 = _20210.x * 255.0;
                        }
                        else
                        {
                            _37314 = _20213;
                        }
                        float4 _37315;
                        if (_20221)
                        {
                            _37315 = float4(0.0, 0.0, 0.0, _20210.w);
                        }
                        else
                        {
                            _37315 = _20210;
                        }
                        float4 _20261 = _1211.read(uint2(clamp(_19451 + int2(0, 1), int2(0), int2(_1211.get_width(), _1211.get_height()) - int2(1))), 0);
                        float _20264 = _20261.z * 255.0;
                        bool _20265 = _20264 > 254.5;
                        bool _20272;
                        if (_20265)
                        {
                            _20272 = (_20261.x * 255.0) < 254.5;
                        }
                        else
                        {
                            _20272 = _20265;
                        }
                        float _37316;
                        if (_20272)
                        {
                            _37316 = _20261.x * 255.0;
                        }
                        else
                        {
                            _37316 = _20264;
                        }
                        float4 _37317;
                        if (_20272)
                        {
                            _37317 = float4(0.0, 0.0, 0.0, _20261.w);
                        }
                        else
                        {
                            _37317 = _20261;
                        }
                        float4 _20312 = _1211.read(uint2(clamp(_19451 + int2(1), int2(0), int2(_1211.get_width(), _1211.get_height()) - int2(1))), 0);
                        float _20315 = _20312.z * 255.0;
                        bool _20316 = _20315 > 254.5;
                        bool _20323;
                        if (_20316)
                        {
                            _20323 = (_20312.x * 255.0) < 254.5;
                        }
                        else
                        {
                            _20323 = _20316;
                        }
                        float _37318;
                        if (_20323)
                        {
                            _37318 = _20312.x * 255.0;
                        }
                        else
                        {
                            _37318 = _20315;
                        }
                        float4 _37319;
                        if (_20323)
                        {
                            _37319 = float4(0.0, 0.0, 0.0, _20312.w);
                        }
                        else
                        {
                            _37319 = _20312;
                        }
                        float _19476 = _19453.x;
                        float4 _19477 = float4(_19476);
                        float _19486 = _19453.y;
                        float4 _19488 = mix(mix(_37313, _37315, _19477), mix(_37317, _37319, _19477), float4(_19486));
                        float _19514 = mix(mix(float(_20170), float(_20221), _19476), mix(float(_20272), float(_20323), _19476), _19486);
                        float2 _19516 = _5168._m0.xy * 1.7000000476837158203125;
                        float2 _20361 = fract(_19516);
                        int2 _20364 = int2(floor(_19516));
                        float2 _20372 = (_20361 * _20361) * (float2(3.0) - (_20361 * 2.0));
                        uint2 _20417 = (uint2(_20364) * uint2(1664525u)) + uint2(1013904223u);
                        uint _20419 = _20417.y;
                        uint _20423 = _20417.x + (_20419 * 1664525u);
                        uint2 _39919 = uint2(_20423, _20419 + (_20423 * 1664525u));
                        uint2 _20436 = _39919 ^ (_39919 >> uint2(16u));
                        uint _20438 = _20436.y;
                        uint _20442 = _20436.x + (_20438 * 1664525u);
                        uint2 _39920 = uint2(_20442, _20438 + (_20442 * 1664525u));
                        uint2 _20455 = _39920 ^ (_39920 >> uint2(16u));
                        uint2 _20469 = (uint2(_20364 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _20471 = _20469.y;
                        uint _20475 = _20469.x + (_20471 * 1664525u);
                        uint2 _39921 = uint2(_20475, _20471 + (_20475 * 1664525u));
                        uint2 _20488 = _39921 ^ (_39921 >> uint2(16u));
                        uint _20490 = _20488.y;
                        uint _20494 = _20488.x + (_20490 * 1664525u);
                        uint2 _39922 = uint2(_20494, _20490 + (_20494 * 1664525u));
                        uint2 _20507 = _39922 ^ (_39922 >> uint2(16u));
                        uint2 _20521 = (uint2(_20364 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _20523 = _20521.y;
                        uint _20527 = _20521.x + (_20523 * 1664525u);
                        uint2 _39923 = uint2(_20527, _20523 + (_20527 * 1664525u));
                        uint2 _20540 = _39923 ^ (_39923 >> uint2(16u));
                        uint _20542 = _20540.y;
                        uint _20546 = _20540.x + (_20542 * 1664525u);
                        uint2 _39924 = uint2(_20546, _20542 + (_20546 * 1664525u));
                        uint2 _20559 = _39924 ^ (_39924 >> uint2(16u));
                        uint2 _20573 = (uint2(_20364 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _20575 = _20573.y;
                        uint _20579 = _20573.x + (_20575 * 1664525u);
                        uint2 _39925 = uint2(_20579, _20575 + (_20579 * 1664525u));
                        uint2 _20592 = _39925 ^ (_39925 >> uint2(16u));
                        uint _20594 = _20592.y;
                        uint _20598 = _20592.x + (_20594 * 1664525u);
                        uint2 _39926 = uint2(_20598, _20594 + (_20598 * 1664525u));
                        uint2 _20611 = _39926 ^ (_39926 >> uint2(16u));
                        float _20399 = _20372.x;
                        float2 _19523 = (_5168._m0.xy * 0.449999988079071044921875) + float2(17.0);
                        float2 _20631 = fract(_19523);
                        int2 _20634 = int2(floor(_19523));
                        float2 _20642 = (_20631 * _20631) * (float2(3.0) - (_20631 * 2.0));
                        uint2 _20687 = (uint2(_20634) * uint2(1664525u)) + uint2(1013904223u);
                        uint _20689 = _20687.y;
                        uint _20693 = _20687.x + (_20689 * 1664525u);
                        uint2 _39927 = uint2(_20693, _20689 + (_20693 * 1664525u));
                        uint2 _20706 = _39927 ^ (_39927 >> uint2(16u));
                        uint _20708 = _20706.y;
                        uint _20712 = _20706.x + (_20708 * 1664525u);
                        uint2 _39928 = uint2(_20712, _20708 + (_20712 * 1664525u));
                        uint2 _20725 = _39928 ^ (_39928 >> uint2(16u));
                        uint2 _20739 = (uint2(_20634 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _20741 = _20739.y;
                        uint _20745 = _20739.x + (_20741 * 1664525u);
                        uint2 _39929 = uint2(_20745, _20741 + (_20745 * 1664525u));
                        uint2 _20758 = _39929 ^ (_39929 >> uint2(16u));
                        uint _20760 = _20758.y;
                        uint _20764 = _20758.x + (_20760 * 1664525u);
                        uint2 _39930 = uint2(_20764, _20760 + (_20764 * 1664525u));
                        uint2 _20777 = _39930 ^ (_39930 >> uint2(16u));
                        uint2 _20791 = (uint2(_20634 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _20793 = _20791.y;
                        uint _20797 = _20791.x + (_20793 * 1664525u);
                        uint2 _39931 = uint2(_20797, _20793 + (_20797 * 1664525u));
                        uint2 _20810 = _39931 ^ (_39931 >> uint2(16u));
                        uint _20812 = _20810.y;
                        uint _20816 = _20810.x + (_20812 * 1664525u);
                        uint2 _39932 = uint2(_20816, _20812 + (_20816 * 1664525u));
                        uint2 _20829 = _39932 ^ (_39932 >> uint2(16u));
                        uint2 _20843 = (uint2(_20634 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _20845 = _20843.y;
                        uint _20849 = _20843.x + (_20845 * 1664525u);
                        uint2 _39933 = uint2(_20849, _20845 + (_20849 * 1664525u));
                        uint2 _20862 = _39933 ^ (_39933 >> uint2(16u));
                        uint _20864 = _20862.y;
                        uint _20868 = _20862.x + (_20864 * 1664525u);
                        uint2 _39934 = uint2(_20868, _20864 + (_20868 * 1664525u));
                        uint2 _20881 = _39934 ^ (_39934 >> uint2(16u));
                        float _20669 = _20642.x;
                        float _19527 = ((mix(mix(float((_20455.x ^ _20455.y) >> 8u) * 5.9604644775390625e-08, float((_20507.x ^ _20507.y) >> 8u) * 5.9604644775390625e-08, _20399), mix(float((_20559.x ^ _20559.y) >> 8u) * 5.9604644775390625e-08, float((_20611.x ^ _20611.y) >> 8u) * 5.9604644775390625e-08, _20399), _20372.y) - 0.5) * 0.5) + ((mix(mix(float((_20725.x ^ _20725.y) >> 8u) * 5.9604644775390625e-08, float((_20777.x ^ _20777.y) >> 8u) * 5.9604644775390625e-08, _20669), mix(float((_20829.x ^ _20829.y) >> 8u) * 5.9604644775390625e-08, float((_20881.x ^ _20881.y) >> 8u) * 5.9604644775390625e-08, _20669), _20642.y) - 0.5) * 0.89999997615814208984375);
                        float _19532 = ((_19488.z * 255.0) - 128.0) * 0.25;
                        float _19535 = _19532 + _19527;
                        float _19537 = fwidth(_19535);
                        float _19538 = fast::max(_19537, 0.0199999995529651641845703125);
                        float _19542 = _19488.x * 15.9375;
                        float _19547 = smoothstep(-_19538, _19538, _19535);
                        float2 _19551 = (_5168._m0.xy * 3.099999904632568359375) + float2(5.0);
                        float2 _20901 = fract(_19551);
                        int2 _20904 = int2(floor(_19551));
                        float2 _20912 = (_20901 * _20901) * (float2(3.0) - (_20901 * 2.0));
                        uint2 _20957 = (uint2(_20904) * uint2(1664525u)) + uint2(1013904223u);
                        uint _20959 = _20957.y;
                        uint _20963 = _20957.x + (_20959 * 1664525u);
                        uint2 _39937 = uint2(_20963, _20959 + (_20963 * 1664525u));
                        uint2 _20976 = _39937 ^ (_39937 >> uint2(16u));
                        uint _20978 = _20976.y;
                        uint _20982 = _20976.x + (_20978 * 1664525u);
                        uint2 _39938 = uint2(_20982, _20978 + (_20982 * 1664525u));
                        uint2 _20995 = _39938 ^ (_39938 >> uint2(16u));
                        uint2 _21009 = (uint2(_20904 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _21011 = _21009.y;
                        uint _21015 = _21009.x + (_21011 * 1664525u);
                        uint2 _39939 = uint2(_21015, _21011 + (_21015 * 1664525u));
                        uint2 _21028 = _39939 ^ (_39939 >> uint2(16u));
                        uint _21030 = _21028.y;
                        uint _21034 = _21028.x + (_21030 * 1664525u);
                        uint2 _39940 = uint2(_21034, _21030 + (_21034 * 1664525u));
                        uint2 _21047 = _39940 ^ (_39940 >> uint2(16u));
                        uint2 _21061 = (uint2(_20904 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _21063 = _21061.y;
                        uint _21067 = _21061.x + (_21063 * 1664525u);
                        uint2 _39941 = uint2(_21067, _21063 + (_21067 * 1664525u));
                        uint2 _21080 = _39941 ^ (_39941 >> uint2(16u));
                        uint _21082 = _21080.y;
                        uint _21086 = _21080.x + (_21082 * 1664525u);
                        uint2 _39942 = uint2(_21086, _21082 + (_21086 * 1664525u));
                        uint2 _21099 = _39942 ^ (_39942 >> uint2(16u));
                        uint2 _21113 = (uint2(_20904 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _21115 = _21113.y;
                        uint _21119 = _21113.x + (_21115 * 1664525u);
                        uint2 _39943 = uint2(_21119, _21115 + (_21119 * 1664525u));
                        uint2 _21132 = _39943 ^ (_39943 >> uint2(16u));
                        uint _21134 = _21132.y;
                        uint _21138 = _21132.x + (_21134 * 1664525u);
                        uint2 _39944 = uint2(_21138, _21134 + (_21138 * 1664525u));
                        uint2 _21151 = _39944 ^ (_39944 >> uint2(16u));
                        float _20939 = _20912.x;
                        float _20948 = mix(mix(float((_20995.x ^ _20995.y) >> 8u) * 5.9604644775390625e-08, float((_21047.x ^ _21047.y) >> 8u) * 5.9604644775390625e-08, _20939), mix(float((_21099.x ^ _21099.y) >> 8u) * 5.9604644775390625e-08, float((_21151.x ^ _21151.y) >> 8u) * 5.9604644775390625e-08, _20939), _20912.y);
                        float2 _19567 = (_5168._m0.xy * 0.89999997615814208984375) + float2(9.0);
                        float2 _21171 = fract(_19567);
                        int2 _21174 = int2(floor(_19567));
                        float2 _21182 = (_21171 * _21171) * (float2(3.0) - (_21171 * 2.0));
                        uint2 _21227 = (uint2(_21174) * uint2(1664525u)) + uint2(1013904223u);
                        uint _21229 = _21227.y;
                        uint _21233 = _21227.x + (_21229 * 1664525u);
                        uint2 _39945 = uint2(_21233, _21229 + (_21233 * 1664525u));
                        uint2 _21246 = _39945 ^ (_39945 >> uint2(16u));
                        uint _21248 = _21246.y;
                        uint _21252 = _21246.x + (_21248 * 1664525u);
                        uint2 _39946 = uint2(_21252, _21248 + (_21252 * 1664525u));
                        uint2 _21265 = _39946 ^ (_39946 >> uint2(16u));
                        uint2 _21279 = (uint2(_21174 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _21281 = _21279.y;
                        uint _21285 = _21279.x + (_21281 * 1664525u);
                        uint2 _39947 = uint2(_21285, _21281 + (_21285 * 1664525u));
                        uint2 _21298 = _39947 ^ (_39947 >> uint2(16u));
                        uint _21300 = _21298.y;
                        uint _21304 = _21298.x + (_21300 * 1664525u);
                        uint2 _39948 = uint2(_21304, _21300 + (_21304 * 1664525u));
                        uint2 _21317 = _39948 ^ (_39948 >> uint2(16u));
                        uint2 _21331 = (uint2(_21174 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _21333 = _21331.y;
                        uint _21337 = _21331.x + (_21333 * 1664525u);
                        uint2 _39949 = uint2(_21337, _21333 + (_21337 * 1664525u));
                        uint2 _21350 = _39949 ^ (_39949 >> uint2(16u));
                        uint _21352 = _21350.y;
                        uint _21356 = _21350.x + (_21352 * 1664525u);
                        uint2 _39950 = uint2(_21356, _21352 + (_21356 * 1664525u));
                        uint2 _21369 = _39950 ^ (_39950 >> uint2(16u));
                        uint2 _21383 = (uint2(_21174 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _21385 = _21383.y;
                        uint _21389 = _21383.x + (_21385 * 1664525u);
                        uint2 _39951 = uint2(_21389, _21385 + (_21389 * 1664525u));
                        uint2 _21402 = _39951 ^ (_39951 >> uint2(16u));
                        uint _21404 = _21402.y;
                        uint _21408 = _21402.x + (_21404 * 1664525u);
                        uint2 _39952 = uint2(_21408, _21404 + (_21408 * 1664525u));
                        uint2 _21421 = _39952 ^ (_39952 >> uint2(16u));
                        float _21209 = _21182.x;
                        float _19571 = (smoothstep((-2.400000095367431640625) + (1.60000002384185791015625 * _20948), (-0.20000000298023223876953125) + (0.60000002384185791015625 * _20948), _19535) * (1.0 - _19547)) * (0.300000011920928955078125 + (0.699999988079071044921875 * mix(mix(float((_21265.x ^ _21265.y) >> 8u) * 5.9604644775390625e-08, float((_21317.x ^ _21317.y) >> 8u) * 5.9604644775390625e-08, _21209), mix(float((_21369.x ^ _21369.y) >> 8u) * 5.9604644775390625e-08, float((_21421.x ^ _21421.y) >> 8u) * 5.9604644775390625e-08, _21209), _21182.y)));
                        float2 _19573 = _5168._m0.xy * 0.23299999535083770751953125;
                        float2 _21437 = dfdx(_19573);
                        float2 _21439 = dfdy(_19573);
                        float2 _21443 = float2(int2(_1207.get_width(), _1207.get_height()));
                        float _21447 = _21443.x;
                        float _21450 = floor((_21443.y / _21447) + 0.5);
                        float _21466 = (0.5 * exp2(log2(fast::max(fast::max(length(_21437), length(_21439)) * _21447, 1.0)))) / _21447;
                        float2 _21474 = fast::clamp(fract(_19573), float2(_21466), float2(1.0 - _21466));
                        float2 _21488 = float2(1.0, 1.0 / _21450);
                        float3 _21496 = _1207.sample(_1207Smplr, float2(_21474.x, _21474.y / _21450), gradient2d(_21437 * _21488, _21439 * _21488)).xyz;
                        float2 _19580 = float2(_5168._m0.y, -_5168._m0.x);
                        float2 _19583 = (_19580 * 0.06170000135898590087890625) + float2(0.310000002384185791015625);
                        float2 _21507 = dfdx(_19583);
                        float2 _21509 = dfdy(_19583);
                        float2 _21513 = float2(int2(_1207.get_width(), _1207.get_height()));
                        float _21517 = _21513.x;
                        float _21520 = floor((_21513.y / _21517) + 0.5);
                        float _21536 = (0.5 * exp2(log2(fast::max(fast::max(length(_21507), length(_21509)) * _21517, 1.0)))) / _21517;
                        float2 _21544 = fast::clamp(fract(_19583), float2(_21536), float2(1.0 - _21536));
                        float2 _21558 = float2(1.0, 1.0 / _21520);
                        float2 _19597 = float2(1.0) / float2(int2(_1211.get_width(), _1211.get_height()));
                        float2 _19602 = float2(_19597.x, 0.0);
                        float2 _19619 = float2(0.0, _19597.y);
                        float _19637 = floor((_19488.y * 255.0) + 0.5) * 0.012271846644580364227294921875;
                        float2 _19658 = (_5168._m0.xy * 0.10999999940395355224609375) + float2(3.0);
                        float2 _21581 = fract(_19658);
                        int2 _21584 = int2(floor(_19658));
                        float2 _21592 = (_21581 * _21581) * (float2(3.0) - (_21581 * 2.0));
                        uint2 _21637 = (uint2(_21584) * uint2(1664525u)) + uint2(1013904223u);
                        uint _21639 = _21637.y;
                        uint _21643 = _21637.x + (_21639 * 1664525u);
                        uint2 _39953 = uint2(_21643, _21639 + (_21643 * 1664525u));
                        uint2 _21656 = _39953 ^ (_39953 >> uint2(16u));
                        uint _21658 = _21656.y;
                        uint _21662 = _21656.x + (_21658 * 1664525u);
                        uint2 _39954 = uint2(_21662, _21658 + (_21662 * 1664525u));
                        uint2 _21675 = _39954 ^ (_39954 >> uint2(16u));
                        uint2 _21689 = (uint2(_21584 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _21691 = _21689.y;
                        uint _21695 = _21689.x + (_21691 * 1664525u);
                        uint2 _39955 = uint2(_21695, _21691 + (_21695 * 1664525u));
                        uint2 _21708 = _39955 ^ (_39955 >> uint2(16u));
                        uint _21710 = _21708.y;
                        uint _21714 = _21708.x + (_21710 * 1664525u);
                        uint2 _39956 = uint2(_21714, _21710 + (_21714 * 1664525u));
                        uint2 _21727 = _39956 ^ (_39956 >> uint2(16u));
                        uint2 _21741 = (uint2(_21584 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _21743 = _21741.y;
                        uint _21747 = _21741.x + (_21743 * 1664525u);
                        uint2 _39957 = uint2(_21747, _21743 + (_21747 * 1664525u));
                        uint2 _21760 = _39957 ^ (_39957 >> uint2(16u));
                        uint _21762 = _21760.y;
                        uint _21766 = _21760.x + (_21762 * 1664525u);
                        uint2 _39958 = uint2(_21766, _21762 + (_21766 * 1664525u));
                        uint2 _21779 = _39958 ^ (_39958 >> uint2(16u));
                        uint2 _21793 = (uint2(_21584 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _21795 = _21793.y;
                        uint _21799 = _21793.x + (_21795 * 1664525u);
                        uint2 _39959 = uint2(_21799, _21795 + (_21799 * 1664525u));
                        uint2 _21812 = _39959 ^ (_39959 >> uint2(16u));
                        uint _21814 = _21812.y;
                        uint _21818 = _21812.x + (_21814 * 1664525u);
                        uint2 _39960 = uint2(_21818, _21814 + (_21818 * 1664525u));
                        uint2 _21831 = _39960 ^ (_39960 >> uint2(16u));
                        float _21619 = _21592.x;
                        float _19662 = ((_19542 - _19532) * ((dot(float2(_1211.sample(_1211Smplr, (_19440 + _19602)).z - _1211.sample(_1211Smplr, (_19440 - _19602)).z, _1211.sample(_1211Smplr, (_19440 - _19619)).z - _1211.sample(_1211Smplr, (_19440 + _19619)).z), float2(-sin(_19637), cos(_19637))) > 0.0) ? (-1.0) : 1.0)) - (0.4000000059604644775390625 * (mix(mix(float((_21675.x ^ _21675.y) >> 8u) * 5.9604644775390625e-08, float((_21727.x ^ _21727.y) >> 8u) * 5.9604644775390625e-08, _21619), mix(float((_21779.x ^ _21779.y) >> 8u) * 5.9604644775390625e-08, float((_21831.x ^ _21831.y) >> 8u) * 5.9604644775390625e-08, _21619), _21592.y) - 0.5));
                        float _19665 = 1.0 - smoothstep(3.599999904632568359375, 5.0, _19542);
                        float2 _19679 = (_5168._m0.xy * 0.070000000298023223876953125) + float2(41.0);
                        float2 _21851 = fract(_19679);
                        int2 _21854 = int2(floor(_19679));
                        float2 _21862 = (_21851 * _21851) * (float2(3.0) - (_21851 * 2.0));
                        uint2 _21907 = (uint2(_21854) * uint2(1664525u)) + uint2(1013904223u);
                        uint _21909 = _21907.y;
                        uint _21913 = _21907.x + (_21909 * 1664525u);
                        uint2 _39961 = uint2(_21913, _21909 + (_21913 * 1664525u));
                        uint2 _21926 = _39961 ^ (_39961 >> uint2(16u));
                        uint _21928 = _21926.y;
                        uint _21932 = _21926.x + (_21928 * 1664525u);
                        uint2 _39962 = uint2(_21932, _21928 + (_21932 * 1664525u));
                        uint2 _21945 = _39962 ^ (_39962 >> uint2(16u));
                        uint2 _21959 = (uint2(_21854 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _21961 = _21959.y;
                        uint _21965 = _21959.x + (_21961 * 1664525u);
                        uint2 _39963 = uint2(_21965, _21961 + (_21965 * 1664525u));
                        uint2 _21978 = _39963 ^ (_39963 >> uint2(16u));
                        uint _21980 = _21978.y;
                        uint _21984 = _21978.x + (_21980 * 1664525u);
                        uint2 _39964 = uint2(_21984, _21980 + (_21984 * 1664525u));
                        uint2 _21997 = _39964 ^ (_39964 >> uint2(16u));
                        uint2 _22011 = (uint2(_21854 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _22013 = _22011.y;
                        uint _22017 = _22011.x + (_22013 * 1664525u);
                        uint2 _39965 = uint2(_22017, _22013 + (_22017 * 1664525u));
                        uint2 _22030 = _39965 ^ (_39965 >> uint2(16u));
                        uint _22032 = _22030.y;
                        uint _22036 = _22030.x + (_22032 * 1664525u);
                        uint2 _39966 = uint2(_22036, _22032 + (_22036 * 1664525u));
                        uint2 _22049 = _39966 ^ (_39966 >> uint2(16u));
                        uint2 _22063 = (uint2(_21854 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _22065 = _22063.y;
                        uint _22069 = _22063.x + (_22065 * 1664525u);
                        uint2 _39967 = uint2(_22069, _22065 + (_22069 * 1664525u));
                        uint2 _22082 = _39967 ^ (_39967 >> uint2(16u));
                        uint _22084 = _22082.y;
                        uint _22088 = _22082.x + (_22084 * 1664525u);
                        uint2 _39968 = uint2(_22088, _22084 + (_22088 * 1664525u));
                        uint2 _22101 = _39968 ^ (_39968 >> uint2(16u));
                        float _21889 = _21862.x;
                        float2 _19694 = (_5168._m0.xy * 0.800000011920928955078125) + float2(71.0);
                        float2 _22121 = fract(_19694);
                        int2 _22124 = int2(floor(_19694));
                        float2 _22132 = (_22121 * _22121) * (float2(3.0) - (_22121 * 2.0));
                        uint2 _22177 = (uint2(_22124) * uint2(1664525u)) + uint2(1013904223u);
                        uint _22179 = _22177.y;
                        uint _22183 = _22177.x + (_22179 * 1664525u);
                        uint2 _39969 = uint2(_22183, _22179 + (_22183 * 1664525u));
                        uint2 _22196 = _39969 ^ (_39969 >> uint2(16u));
                        uint _22198 = _22196.y;
                        uint _22202 = _22196.x + (_22198 * 1664525u);
                        uint2 _39970 = uint2(_22202, _22198 + (_22202 * 1664525u));
                        uint2 _22215 = _39970 ^ (_39970 >> uint2(16u));
                        uint2 _22229 = (uint2(_22124 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _22231 = _22229.y;
                        uint _22235 = _22229.x + (_22231 * 1664525u);
                        uint2 _39971 = uint2(_22235, _22231 + (_22235 * 1664525u));
                        uint2 _22248 = _39971 ^ (_39971 >> uint2(16u));
                        uint _22250 = _22248.y;
                        uint _22254 = _22248.x + (_22250 * 1664525u);
                        uint2 _39972 = uint2(_22254, _22250 + (_22254 * 1664525u));
                        uint2 _22267 = _39972 ^ (_39972 >> uint2(16u));
                        uint2 _22281 = (uint2(_22124 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _22283 = _22281.y;
                        uint _22287 = _22281.x + (_22283 * 1664525u);
                        uint2 _39973 = uint2(_22287, _22283 + (_22287 * 1664525u));
                        uint2 _22300 = _39973 ^ (_39973 >> uint2(16u));
                        uint _22302 = _22300.y;
                        uint _22306 = _22300.x + (_22302 * 1664525u);
                        uint2 _39974 = uint2(_22306, _22302 + (_22306 * 1664525u));
                        uint2 _22319 = _39974 ^ (_39974 >> uint2(16u));
                        uint2 _22333 = (uint2(_22124 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _22335 = _22333.y;
                        uint _22339 = _22333.x + (_22335 * 1664525u);
                        uint2 _39975 = uint2(_22339, _22335 + (_22339 * 1664525u));
                        uint2 _22352 = _39975 ^ (_39975 >> uint2(16u));
                        uint _22354 = _22352.y;
                        uint _22358 = _22352.x + (_22354 * 1664525u);
                        uint2 _39976 = uint2(_22358, _22354 + (_22358 * 1664525u));
                        uint2 _22371 = _39976 ^ (_39976 >> uint2(16u));
                        float _22159 = _22132.x;
                        float2 _19700 = (_5168._m0.xy * 0.12999999523162841796875) + float2(5.0);
                        float2 _22391 = fract(_19700);
                        int2 _22394 = int2(floor(_19700));
                        float2 _22402 = (_22391 * _22391) * (float2(3.0) - (_22391 * 2.0));
                        uint2 _22447 = (uint2(_22394) * uint2(1664525u)) + uint2(1013904223u);
                        uint _22449 = _22447.y;
                        uint _22453 = _22447.x + (_22449 * 1664525u);
                        uint2 _39977 = uint2(_22453, _22449 + (_22453 * 1664525u));
                        uint2 _22466 = _39977 ^ (_39977 >> uint2(16u));
                        uint _22468 = _22466.y;
                        uint _22472 = _22466.x + (_22468 * 1664525u);
                        uint2 _39978 = uint2(_22472, _22468 + (_22472 * 1664525u));
                        uint2 _22485 = _39978 ^ (_39978 >> uint2(16u));
                        uint2 _22499 = (uint2(_22394 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _22501 = _22499.y;
                        uint _22505 = _22499.x + (_22501 * 1664525u);
                        uint2 _39979 = uint2(_22505, _22501 + (_22505 * 1664525u));
                        uint2 _22518 = _39979 ^ (_39979 >> uint2(16u));
                        uint _22520 = _22518.y;
                        uint _22524 = _22518.x + (_22520 * 1664525u);
                        uint2 _39980 = uint2(_22524, _22520 + (_22524 * 1664525u));
                        uint2 _22537 = _39980 ^ (_39980 >> uint2(16u));
                        uint2 _22551 = (uint2(_22394 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _22553 = _22551.y;
                        uint _22557 = _22551.x + (_22553 * 1664525u);
                        uint2 _39981 = uint2(_22557, _22553 + (_22557 * 1664525u));
                        uint2 _22570 = _39981 ^ (_39981 >> uint2(16u));
                        uint _22572 = _22570.y;
                        uint _22576 = _22570.x + (_22572 * 1664525u);
                        uint2 _39982 = uint2(_22576, _22572 + (_22576 * 1664525u));
                        uint2 _22589 = _39982 ^ (_39982 >> uint2(16u));
                        uint2 _22603 = (uint2(_22394 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _22605 = _22603.y;
                        uint _22609 = _22603.x + (_22605 * 1664525u);
                        uint2 _39983 = uint2(_22609, _22605 + (_22609 * 1664525u));
                        uint2 _22622 = _39983 ^ (_39983 >> uint2(16u));
                        uint _22624 = _22622.y;
                        uint _22628 = _22622.x + (_22624 * 1664525u);
                        uint2 _39984 = uint2(_22628, _22624 + (_22628 * 1664525u));
                        uint2 _22641 = _39984 ^ (_39984 >> uint2(16u));
                        float _22429 = _22402.x;
                        float _19717 = ((((1.0 - smoothstep(0.25, 0.64999997615814208984375, abs(_19662))) * (1.0 - smoothstep(3.400000095367431640625, 3.7999999523162841796875, _19542))) * _19665) * _19547) * (smoothstep(0.449999988079071044921875, 0.699999988079071044921875, mix(mix(float((_22215.x ^ _22215.y) >> 8u) * 5.9604644775390625e-08, float((_22267.x ^ _22267.y) >> 8u) * 5.9604644775390625e-08, _22159), mix(float((_22319.x ^ _22319.y) >> 8u) * 5.9604644775390625e-08, float((_22371.x ^ _22371.y) >> 8u) * 5.9604644775390625e-08, _22159), _22132.y)) * smoothstep(0.300000011920928955078125, 0.60000002384185791015625, mix(mix(float((_22485.x ^ _22485.y) >> 8u) * 5.9604644775390625e-08, float((_22537.x ^ _22537.y) >> 8u) * 5.9604644775390625e-08, _22429), mix(float((_22589.x ^ _22589.y) >> 8u) * 5.9604644775390625e-08, float((_22641.x ^ _22641.y) >> 8u) * 5.9604644775390625e-08, _22429), _22402.y)));
                        float3 _19722 = (_21496 * (0.64999997615814208984375 + (0.699999988079071044921875 * dot(_1207.sample(_1207Smplr, float2(_21544.x, _21544.y / _21520), gradient2d(_21507 * _21558, _21509 * _21558)).xyz, float3(0.333000004291534423828125))))) * (1.0 - (0.12999999523162841796875 * (((fast::max(1.0 - smoothstep(0.0, 0.300000011920928955078125, abs(_19662 + 0.75)), 1.0 - smoothstep(0.0, 0.300000011920928955078125, abs(_19662 - 0.75))) * smoothstep(0.25, 0.64999997615814208984375, mix(mix(float((_21945.x ^ _21945.y) >> 8u) * 5.9604644775390625e-08, float((_21997.x ^ _21997.y) >> 8u) * 5.9604644775390625e-08, _21889), mix(float((_22049.x ^ _22049.y) >> 8u) * 5.9604644775390625e-08, float((_22101.x ^ _22101.y) >> 8u) * 5.9604644775390625e-08, _21889), _21862.y))) * _19665) * _19547)));
                        float3 _19729 = mix(_19722, _19722 * float3(0.7200000286102294921875, 0.800000011920928955078125, 0.5), float3(0.60000002384185791015625 * _19717));
                        float3 _19736 = mix(_19729, _19729 * float3(0.7200000286102294921875, 0.800000011920928955078125, 0.5), float3(_19571 * 0.89999997615814208984375));
                        float _19743 = _19436.x;
                        float _19744 = step(0.0, _19743);
                        float _19747 = step(_19743, 1.0);
                        float _19750 = _19436.y;
                        float _19751 = step(0.0, _19750);
                        float _19755 = step(_19750, 1.0);
                        float _19758 = fast::max(_19547 * 0.949999988079071044921875, _19571 * 0.550000011920928955078125) * (((_19744 * _19747) * _19751) * _19755);
                        float3 _37320;
                        float _37321;
                        if ((floor((float(int2(_1207.get_width(), _1207.get_height()).y) / float(int2(_1207.get_width(), _1207.get_height()).x)) + 0.5) > 2.5) && (_19514 > 0.00999999977648258209228515625))
                        {
                            float _19783 = ((mix(mix(_37312, _37314, _19476), mix(_37316, _37318, _19476), _19486) - 128.0) * 0.25) + (0.300000011920928955078125 * _19527);
                            float _19786 = fast::max(fwidth(_19783), 0.0199999995529651641845703125);
                            float _19811 = ((((smoothstep(-_19786, _19786, _19783) * smoothstep(0.0199999995529651641845703125, 0.25, _19514)) * _19744) * _19747) * _19751) * _19755;
                            float2 _19815 = (_5168._m0.xy * 0.85000002384185791015625) + float2(0.12999999523162841796875);
                            float2 _22657 = dfdx(_19815);
                            float2 _22659 = dfdy(_19815);
                            float2 _22663 = float2(int2(_1207.get_width(), _1207.get_height()));
                            float _22667 = _22663.x;
                            float _22670 = floor((_22663.y / _22667) + 0.5);
                            float _22686 = (0.5 * exp2(log2(fast::max(fast::max(length(_22657), length(_22659)) * _22667, 1.0)))) / _22667;
                            float2 _22694 = fast::clamp(fract(_19815), float2(_22686), float2(1.0 - _22686));
                            float2 _22708 = float2(1.0, 1.0 / _22670);
                            float2 _19825 = (_19580 * 0.23090000450611114501953125) + float2(0.4099999964237213134765625);
                            float2 _22727 = dfdx(_19825);
                            float2 _22729 = dfdy(_19825);
                            float2 _22733 = float2(int2(_1207.get_width(), _1207.get_height()));
                            float _22737 = _22733.x;
                            float _22740 = floor((_22733.y / _22737) + 0.5);
                            float _22756 = (0.5 * exp2(log2(fast::max(fast::max(length(_22727), length(_22729)) * _22737, 1.0)))) / _22737;
                            float2 _22764 = fast::clamp(fract(_19825), float2(_22756), float2(1.0 - _22756));
                            float2 _22778 = float2(1.0, 1.0 / _22740);
                            _37321 = fast::max(_19758 * (1.0 - _19811), _19811 * 0.9700000286102294921875);
                            _37320 = mix(_19736, (_1207.sample(_1207Smplr, float2(_22694.x, (_22694.y + 2.0) / _22670), gradient2d(_22657 * _22708, _22659 * _22708)).xyz * (0.699999988079071044921875 + (0.60000002384185791015625 * dot(_1207.sample(_1207Smplr, float2(_22764.x, (_22764.y + 2.0) / _22740), gradient2d(_22727 * _22778, _22729 * _22778)).xyz, float3(0.333000004291534423828125))))) / fast::max(_1083._m0.xyz, float3(0.0500000007450580596923828125)), float3(_19811));
                        }
                        else
                        {
                            _37321 = _19758;
                            _37320 = _19736;
                        }
                        float _19854 = _19488.w * 63.75;
                        float2 _19858 = (_5168._m0.xy * 0.699999988079071044921875) + float2(83.0);
                        float2 _22801 = fract(_19858);
                        int2 _22804 = int2(floor(_19858));
                        float2 _22812 = (_22801 * _22801) * (float2(3.0) - (_22801 * 2.0));
                        uint2 _22857 = (uint2(_22804) * uint2(1664525u)) + uint2(1013904223u);
                        uint _22859 = _22857.y;
                        uint _22863 = _22857.x + (_22859 * 1664525u);
                        uint2 _39986 = uint2(_22863, _22859 + (_22863 * 1664525u));
                        uint2 _22876 = _39986 ^ (_39986 >> uint2(16u));
                        uint _22878 = _22876.y;
                        uint _22882 = _22876.x + (_22878 * 1664525u);
                        uint2 _39987 = uint2(_22882, _22878 + (_22882 * 1664525u));
                        uint2 _22895 = _39987 ^ (_39987 >> uint2(16u));
                        uint2 _22909 = (uint2(_22804 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _22911 = _22909.y;
                        uint _22915 = _22909.x + (_22911 * 1664525u);
                        uint2 _39988 = uint2(_22915, _22911 + (_22915 * 1664525u));
                        uint2 _22928 = _39988 ^ (_39988 >> uint2(16u));
                        uint _22930 = _22928.y;
                        uint _22934 = _22928.x + (_22930 * 1664525u);
                        uint2 _39989 = uint2(_22934, _22930 + (_22934 * 1664525u));
                        uint2 _22947 = _39989 ^ (_39989 >> uint2(16u));
                        uint2 _22961 = (uint2(_22804 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _22963 = _22961.y;
                        uint _22967 = _22961.x + (_22963 * 1664525u);
                        uint2 _39990 = uint2(_22967, _22963 + (_22967 * 1664525u));
                        uint2 _22980 = _39990 ^ (_39990 >> uint2(16u));
                        uint _22982 = _22980.y;
                        uint _22986 = _22980.x + (_22982 * 1664525u);
                        uint2 _39991 = uint2(_22986, _22982 + (_22986 * 1664525u));
                        uint2 _22999 = _39991 ^ (_39991 >> uint2(16u));
                        uint2 _23013 = (uint2(_22804 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _23015 = _23013.y;
                        uint _23019 = _23013.x + (_23015 * 1664525u);
                        uint2 _39992 = uint2(_23019, _23015 + (_23019 * 1664525u));
                        uint2 _23032 = _39992 ^ (_39992 >> uint2(16u));
                        uint _23034 = _23032.y;
                        uint _23038 = _23032.x + (_23034 * 1664525u);
                        uint2 _39993 = uint2(_23038, _23034 + (_23038 * 1664525u));
                        uint2 _23051 = _39993 ^ (_39993 >> uint2(16u));
                        float _22839 = _22812.x;
                        float _19861 = (mix(mix(float((_22895.x ^ _22895.y) >> 8u) * 5.9604644775390625e-08, float((_22947.x ^ _22947.y) >> 8u) * 5.9604644775390625e-08, _22839), mix(float((_22999.x ^ _22999.y) >> 8u) * 5.9604644775390625e-08, float((_23051.x ^ _23051.y) >> 8u) * 5.9604644775390625e-08, _22839), _22812.y) - 0.5) * 1.60000002384185791015625;
                        float _19872 = (1.0 - smoothstep(1.0 + _19861, 3.0 + _19861, _19854)) * (1.0 - step(60.0, _19854));
                        float3 _19884 = fast::normalize(_5168._m1);
                        float2 _19888 = (_5168._m0.xy * 0.60000002384185791015625) + float2(23.0);
                        float2 _23071 = fract(_19888);
                        int2 _23074 = int2(floor(_19888));
                        float2 _23082 = (_23071 * _23071) * (float2(3.0) - (_23071 * 2.0));
                        uint2 _23127 = (uint2(_23074) * uint2(1664525u)) + uint2(1013904223u);
                        uint _23129 = _23127.y;
                        uint _23133 = _23127.x + (_23129 * 1664525u);
                        uint2 _39994 = uint2(_23133, _23129 + (_23133 * 1664525u));
                        uint2 _23146 = _39994 ^ (_39994 >> uint2(16u));
                        uint _23148 = _23146.y;
                        uint _23152 = _23146.x + (_23148 * 1664525u);
                        uint2 _39995 = uint2(_23152, _23148 + (_23152 * 1664525u));
                        uint2 _23165 = _39995 ^ (_39995 >> uint2(16u));
                        uint2 _23179 = (uint2(_23074 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _23181 = _23179.y;
                        uint _23185 = _23179.x + (_23181 * 1664525u);
                        uint2 _39996 = uint2(_23185, _23181 + (_23185 * 1664525u));
                        uint2 _23198 = _39996 ^ (_39996 >> uint2(16u));
                        uint _23200 = _23198.y;
                        uint _23204 = _23198.x + (_23200 * 1664525u);
                        uint2 _39997 = uint2(_23204, _23200 + (_23204 * 1664525u));
                        uint2 _23217 = _39997 ^ (_39997 >> uint2(16u));
                        uint2 _23231 = (uint2(_23074 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _23233 = _23231.y;
                        uint _23237 = _23231.x + (_23233 * 1664525u);
                        uint2 _39998 = uint2(_23237, _23233 + (_23237 * 1664525u));
                        uint2 _23250 = _39998 ^ (_39998 >> uint2(16u));
                        uint _23252 = _23250.y;
                        uint _23256 = _23250.x + (_23252 * 1664525u);
                        uint2 _39999 = uint2(_23256, _23252 + (_23256 * 1664525u));
                        uint2 _23269 = _39999 ^ (_39999 >> uint2(16u));
                        uint2 _23283 = (uint2(_23074 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _23285 = _23283.y;
                        uint _23289 = _23283.x + (_23285 * 1664525u);
                        uint2 _40000 = uint2(_23289, _23285 + (_23289 * 1664525u));
                        uint2 _23302 = _40000 ^ (_40000 >> uint2(16u));
                        uint _23304 = _23302.y;
                        uint _23308 = _23302.x + (_23304 * 1664525u);
                        uint2 _40001 = uint2(_23308, _23304 + (_23308 * 1664525u));
                        uint2 _23321 = _40001 ^ (_40001 >> uint2(16u));
                        float _23109 = _23082.x;
                        float2 _19895 = (_5168._m0.xy * 2.7000000476837158203125) + float2(5.0);
                        float2 _23341 = fract(_19895);
                        int2 _23344 = int2(floor(_19895));
                        float2 _23352 = (_23341 * _23341) * (float2(3.0) - (_23341 * 2.0));
                        uint2 _23397 = (uint2(_23344) * uint2(1664525u)) + uint2(1013904223u);
                        uint _23399 = _23397.y;
                        uint _23403 = _23397.x + (_23399 * 1664525u);
                        uint2 _40002 = uint2(_23403, _23399 + (_23403 * 1664525u));
                        uint2 _23416 = _40002 ^ (_40002 >> uint2(16u));
                        uint _23418 = _23416.y;
                        uint _23422 = _23416.x + (_23418 * 1664525u);
                        uint2 _40003 = uint2(_23422, _23418 + (_23422 * 1664525u));
                        uint2 _23435 = _40003 ^ (_40003 >> uint2(16u));
                        uint2 _23449 = (uint2(_23344 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _23451 = _23449.y;
                        uint _23455 = _23449.x + (_23451 * 1664525u);
                        uint2 _40004 = uint2(_23455, _23451 + (_23455 * 1664525u));
                        uint2 _23468 = _40004 ^ (_40004 >> uint2(16u));
                        uint _23470 = _23468.y;
                        uint _23474 = _23468.x + (_23470 * 1664525u);
                        uint2 _40005 = uint2(_23474, _23470 + (_23474 * 1664525u));
                        uint2 _23487 = _40005 ^ (_40005 >> uint2(16u));
                        uint2 _23501 = (uint2(_23344 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _23503 = _23501.y;
                        uint _23507 = _23501.x + (_23503 * 1664525u);
                        uint2 _40006 = uint2(_23507, _23503 + (_23507 * 1664525u));
                        uint2 _23520 = _40006 ^ (_40006 >> uint2(16u));
                        uint _23522 = _23520.y;
                        uint _23526 = _23520.x + (_23522 * 1664525u);
                        uint2 _40007 = uint2(_23526, _23522 + (_23526 * 1664525u));
                        uint2 _23539 = _40007 ^ (_40007 >> uint2(16u));
                        uint2 _23553 = (uint2(_23344 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _23555 = _23553.y;
                        uint _23559 = _23553.x + (_23555 * 1664525u);
                        uint2 _40008 = uint2(_23559, _23555 + (_23559 * 1664525u));
                        uint2 _23572 = _40008 ^ (_40008 >> uint2(16u));
                        uint _23574 = _23572.y;
                        uint _23578 = _23572.x + (_23574 * 1664525u);
                        uint2 _40009 = uint2(_23578, _23574 + (_23578 * 1664525u));
                        uint2 _23591 = _40009 ^ (_40009 >> uint2(16u));
                        float _23379 = _23352.x;
                        float2 _19903 = (_5168._m0.xy * 9.0) + float2(71.0);
                        float2 _23611 = fract(_19903);
                        int2 _23614 = int2(floor(_19903));
                        float2 _23622 = (_23611 * _23611) * (float2(3.0) - (_23611 * 2.0));
                        uint2 _23667 = (uint2(_23614) * uint2(1664525u)) + uint2(1013904223u);
                        uint _23669 = _23667.y;
                        uint _23673 = _23667.x + (_23669 * 1664525u);
                        uint2 _40010 = uint2(_23673, _23669 + (_23673 * 1664525u));
                        uint2 _23686 = _40010 ^ (_40010 >> uint2(16u));
                        uint _23688 = _23686.y;
                        uint _23692 = _23686.x + (_23688 * 1664525u);
                        uint2 _40011 = uint2(_23692, _23688 + (_23692 * 1664525u));
                        uint2 _23705 = _40011 ^ (_40011 >> uint2(16u));
                        uint2 _23719 = (uint2(_23614 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _23721 = _23719.y;
                        uint _23725 = _23719.x + (_23721 * 1664525u);
                        uint2 _40012 = uint2(_23725, _23721 + (_23725 * 1664525u));
                        uint2 _23738 = _40012 ^ (_40012 >> uint2(16u));
                        uint _23740 = _23738.y;
                        uint _23744 = _23738.x + (_23740 * 1664525u);
                        uint2 _40013 = uint2(_23744, _23740 + (_23744 * 1664525u));
                        uint2 _23757 = _40013 ^ (_40013 >> uint2(16u));
                        uint2 _23771 = (uint2(_23614 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _23773 = _23771.y;
                        uint _23777 = _23771.x + (_23773 * 1664525u);
                        uint2 _40014 = uint2(_23777, _23773 + (_23777 * 1664525u));
                        uint2 _23790 = _40014 ^ (_40014 >> uint2(16u));
                        uint _23792 = _23790.y;
                        uint _23796 = _23790.x + (_23792 * 1664525u);
                        uint2 _40015 = uint2(_23796, _23792 + (_23796 * 1664525u));
                        uint2 _23809 = _40015 ^ (_40015 >> uint2(16u));
                        uint2 _23823 = (uint2(_23614 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _23825 = _23823.y;
                        uint _23829 = _23823.x + (_23825 * 1664525u);
                        uint2 _40016 = uint2(_23829, _23825 + (_23829 * 1664525u));
                        uint2 _23842 = _40016 ^ (_40016 >> uint2(16u));
                        uint _23844 = _23842.y;
                        uint _23848 = _23842.x + (_23844 * 1664525u);
                        uint2 _40017 = uint2(_23848, _23844 + (_23848 * 1664525u));
                        uint2 _23861 = _40017 ^ (_40017 >> uint2(16u));
                        float _23649 = _23622.x;
                        float _19907 = (((mix(mix(float((_23165.x ^ _23165.y) >> 8u) * 5.9604644775390625e-08, float((_23217.x ^ _23217.y) >> 8u) * 5.9604644775390625e-08, _23109), mix(float((_23269.x ^ _23269.y) >> 8u) * 5.9604644775390625e-08, float((_23321.x ^ _23321.y) >> 8u) * 5.9604644775390625e-08, _23109), _23082.y) - 0.5) * 0.0500000007450580596923828125) + ((mix(mix(float((_23435.x ^ _23435.y) >> 8u) * 5.9604644775390625e-08, float((_23487.x ^ _23487.y) >> 8u) * 5.9604644775390625e-08, _23379), mix(float((_23539.x ^ _23539.y) >> 8u) * 5.9604644775390625e-08, float((_23591.x ^ _23591.y) >> 8u) * 5.9604644775390625e-08, _23379), _23352.y) - 0.5) * 0.039999999105930328369140625)) + ((mix(mix(float((_23705.x ^ _23705.y) >> 8u) * 5.9604644775390625e-08, float((_23757.x ^ _23757.y) >> 8u) * 5.9604644775390625e-08, _23649), mix(float((_23809.x ^ _23809.y) >> 8u) * 5.9604644775390625e-08, float((_23861.x ^ _23861.y) >> 8u) * 5.9604644775390625e-08, _23649), _23622.y) - 0.5) * 0.02999999932944774627685546875);
                        float _19910 = _19884.z;
                        float _19913 = smoothstep(0.819999992847442626953125, 0.699999988079071044921875, _19910 + fast::clamp(_19907, -0.0350000001490116119384765625, 0.0350000001490116119384765625));
                        float2 _19917 = powr(abs(_19884.xy), float2(4.0));
                        float2 _19926 = _19917 / float2((_19917.x + _19917.y) + 9.9999997473787516355514526367188e-05);
                        float _19932 = _19926.x;
                        float _19933 = mix(_5168._m0.y, _5168._m0.x, _19932);
                        float2 _19944 = float2(_5168._m0.xz);
                        float2 _19945 = _19944 * 0.20000000298023223876953125;
                        float2 _23877 = dfdx(_19945);
                        float2 _23879 = dfdy(_19945);
                        float2 _23883 = float2(int2(_1207.get_width(), _1207.get_height()));
                        float _23887 = _23883.x;
                        float _23890 = floor((_23883.y / _23887) + 0.5);
                        float _23906 = (0.5 * exp2(log2(fast::max(fast::max(length(_23877), length(_23879)) * _23887, 1.0)))) / _23887;
                        float2 _23914 = fast::clamp(fract(_19945), float2(_23906), float2(1.0 - _23906));
                        float2 _23928 = float2(1.0, 1.0 / _23890);
                        float2 _19951 = float2(_5168._m0.yz);
                        float2 _19952 = _19951 * 0.20000000298023223876953125;
                        float2 _23947 = dfdx(_19952);
                        float2 _23949 = dfdy(_19952);
                        float2 _23953 = float2(int2(_1207.get_width(), _1207.get_height()));
                        float _23957 = _23953.x;
                        float _23960 = floor((_23953.y / _23957) + 0.5);
                        float _23976 = (0.5 * exp2(log2(fast::max(fast::max(length(_23947), length(_23949)) * _23957, 1.0)))) / _23957;
                        float2 _23984 = fast::clamp(fract(_19952), float2(_23976), float2(1.0 - _23976));
                        float2 _23998 = float2(1.0, 1.0 / _23960);
                        float3 _19956 = float3(_19932);
                        float2 _19959 = _5168._m0.xy * 0.20000000298023223876953125;
                        float2 _24017 = dfdx(_19959);
                        float2 _24019 = dfdy(_19959);
                        float2 _24023 = float2(int2(_1207.get_width(), _1207.get_height()));
                        float _24027 = _24023.x;
                        float _24030 = floor((_24023.y / _24027) + 0.5);
                        float _24046 = (0.5 * exp2(log2(fast::max(fast::max(length(_24017), length(_24019)) * _24027, 1.0)))) / _24027;
                        float2 _24054 = fast::clamp(fract(_19959), float2(_24046), float2(1.0 - _24046));
                        float2 _24068 = float2(1.0, 1.0 / _24030);
                        float3 _19962 = float3(smoothstep(0.5, 0.800000011920928955078125, _19910));
                        float2 _19971 = (_19944 * 0.0430000014603137969970703125) + float2(0.37000000476837158203125);
                        float2 _24087 = dfdx(_19971);
                        float2 _24089 = dfdy(_19971);
                        float2 _24093 = float2(int2(_1207.get_width(), _1207.get_height()));
                        float _24097 = _24093.x;
                        float _24100 = floor((_24093.y / _24097) + 0.5);
                        float _24116 = (0.5 * exp2(log2(fast::max(fast::max(length(_24087), length(_24089)) * _24097, 1.0)))) / _24097;
                        float2 _24124 = fast::clamp(fract(_19971), float2(_24116), float2(1.0 - _24116));
                        float2 _24138 = float2(1.0, 1.0 / _24100);
                        float2 _19980 = (_19951 * 0.0430000014603137969970703125) + float2(0.37000000476837158203125);
                        float2 _24157 = dfdx(_19980);
                        float2 _24159 = dfdy(_19980);
                        float2 _24163 = float2(int2(_1207.get_width(), _1207.get_height()));
                        float _24167 = _24163.x;
                        float _24170 = floor((_24163.y / _24167) + 0.5);
                        float _24186 = (0.5 * exp2(log2(fast::max(fast::max(length(_24157), length(_24159)) * _24167, 1.0)))) / _24167;
                        float2 _24194 = fast::clamp(fract(_19980), float2(_24186), float2(1.0 - _24186));
                        float2 _24208 = float2(1.0, 1.0 / _24170);
                        float2 _19989 = (_5168._m0.xy * 0.0430000014603137969970703125) + float2(0.37000000476837158203125);
                        float2 _24227 = dfdx(_19989);
                        float2 _24229 = dfdy(_19989);
                        float2 _24233 = float2(int2(_1207.get_width(), _1207.get_height()));
                        float _24237 = _24233.x;
                        float _24240 = floor((_24233.y / _24237) + 0.5);
                        float _24256 = (0.5 * exp2(log2(fast::max(fast::max(length(_24227), length(_24229)) * _24237, 1.0)))) / _24237;
                        float2 _24264 = fast::clamp(fract(_19989), float2(_24256), float2(1.0 - _24256));
                        float2 _24278 = float2(1.0, 1.0 / _24240);
                        float2 _19997 = (_5168._m0.xy * 0.3499999940395355224609375) + float2(61.0);
                        float2 _24301 = fract(_19997);
                        int2 _24304 = int2(floor(_19997));
                        float2 _24312 = (_24301 * _24301) * (float2(3.0) - (_24301 * 2.0));
                        uint2 _24357 = (uint2(_24304) * uint2(1664525u)) + uint2(1013904223u);
                        uint _24359 = _24357.y;
                        uint _24363 = _24357.x + (_24359 * 1664525u);
                        uint2 _40018 = uint2(_24363, _24359 + (_24363 * 1664525u));
                        uint2 _24376 = _40018 ^ (_40018 >> uint2(16u));
                        uint _24378 = _24376.y;
                        uint _24382 = _24376.x + (_24378 * 1664525u);
                        uint2 _40019 = uint2(_24382, _24378 + (_24382 * 1664525u));
                        uint2 _24395 = _40019 ^ (_40019 >> uint2(16u));
                        uint2 _24409 = (uint2(_24304 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _24411 = _24409.y;
                        uint _24415 = _24409.x + (_24411 * 1664525u);
                        uint2 _40020 = uint2(_24415, _24411 + (_24415 * 1664525u));
                        uint2 _24428 = _40020 ^ (_40020 >> uint2(16u));
                        uint _24430 = _24428.y;
                        uint _24434 = _24428.x + (_24430 * 1664525u);
                        uint2 _40021 = uint2(_24434, _24430 + (_24434 * 1664525u));
                        uint2 _24447 = _40021 ^ (_40021 >> uint2(16u));
                        uint2 _24461 = (uint2(_24304 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _24463 = _24461.y;
                        uint _24467 = _24461.x + (_24463 * 1664525u);
                        uint2 _40022 = uint2(_24467, _24463 + (_24467 * 1664525u));
                        uint2 _24480 = _40022 ^ (_40022 >> uint2(16u));
                        uint _24482 = _24480.y;
                        uint _24486 = _24480.x + (_24482 * 1664525u);
                        uint2 _40023 = uint2(_24486, _24482 + (_24486 * 1664525u));
                        uint2 _24499 = _40023 ^ (_40023 >> uint2(16u));
                        uint2 _24513 = (uint2(_24304 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _24515 = _24513.y;
                        uint _24519 = _24513.x + (_24515 * 1664525u);
                        uint2 _40024 = uint2(_24519, _24515 + (_24519 * 1664525u));
                        uint2 _24532 = _40024 ^ (_40024 >> uint2(16u));
                        uint _24534 = _24532.y;
                        uint _24538 = _24532.x + (_24534 * 1664525u);
                        uint2 _40025 = uint2(_24538, _24534 + (_24538 * 1664525u));
                        uint2 _24551 = _40025 ^ (_40025 >> uint2(16u));
                        float _24339 = _24312.x;
                        float2 _20010 = (float2(_5168._m0.x + _5168._m0.y, _5168._m0.z) * 0.89999997615814208984375) + float2(37.0);
                        float2 _24571 = fract(_20010);
                        int2 _24574 = int2(floor(_20010));
                        float2 _24582 = (_24571 * _24571) * (float2(3.0) - (_24571 * 2.0));
                        uint2 _24627 = (uint2(_24574) * uint2(1664525u)) + uint2(1013904223u);
                        uint _24629 = _24627.y;
                        uint _24633 = _24627.x + (_24629 * 1664525u);
                        uint2 _40026 = uint2(_24633, _24629 + (_24633 * 1664525u));
                        uint2 _24646 = _40026 ^ (_40026 >> uint2(16u));
                        uint _24648 = _24646.y;
                        uint _24652 = _24646.x + (_24648 * 1664525u);
                        uint2 _40027 = uint2(_24652, _24648 + (_24652 * 1664525u));
                        uint2 _24665 = _40027 ^ (_40027 >> uint2(16u));
                        uint2 _24679 = (uint2(_24574 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _24681 = _24679.y;
                        uint _24685 = _24679.x + (_24681 * 1664525u);
                        uint2 _40028 = uint2(_24685, _24681 + (_24685 * 1664525u));
                        uint2 _24698 = _40028 ^ (_40028 >> uint2(16u));
                        uint _24700 = _24698.y;
                        uint _24704 = _24698.x + (_24700 * 1664525u);
                        uint2 _40029 = uint2(_24704, _24700 + (_24704 * 1664525u));
                        uint2 _24717 = _40029 ^ (_40029 >> uint2(16u));
                        uint2 _24731 = (uint2(_24574 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _24733 = _24731.y;
                        uint _24737 = _24731.x + (_24733 * 1664525u);
                        uint2 _40030 = uint2(_24737, _24733 + (_24737 * 1664525u));
                        uint2 _24750 = _40030 ^ (_40030 >> uint2(16u));
                        uint _24752 = _24750.y;
                        uint _24756 = _24750.x + (_24752 * 1664525u);
                        uint2 _40031 = uint2(_24756, _24752 + (_24756 * 1664525u));
                        uint2 _24769 = _40031 ^ (_40031 >> uint2(16u));
                        uint2 _24783 = (uint2(_24574 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _24785 = _24783.y;
                        uint _24789 = _24783.x + (_24785 * 1664525u);
                        uint2 _40032 = uint2(_24789, _24785 + (_24789 * 1664525u));
                        uint2 _24802 = _40032 ^ (_40032 >> uint2(16u));
                        uint _24804 = _24802.y;
                        uint _24808 = _24802.x + (_24804 * 1664525u);
                        uint2 _40033 = uint2(_24808, _24804 + (_24808 * 1664525u));
                        uint2 _24821 = _40033 ^ (_40033 >> uint2(16u));
                        float _24609 = _24582.x;
                        float2 _20033 = float2(_19933 * 0.17000000178813934326171875, _5168._m0.z * 0.0500000007450580596923828125) + float2(13.0);
                        float2 _24841 = fract(_20033);
                        int2 _24844 = int2(floor(_20033));
                        float2 _24852 = (_24841 * _24841) * (float2(3.0) - (_24841 * 2.0));
                        uint2 _24897 = (uint2(_24844) * uint2(1664525u)) + uint2(1013904223u);
                        uint _24899 = _24897.y;
                        uint _24903 = _24897.x + (_24899 * 1664525u);
                        uint2 _40034 = uint2(_24903, _24899 + (_24903 * 1664525u));
                        uint2 _24916 = _40034 ^ (_40034 >> uint2(16u));
                        uint _24918 = _24916.y;
                        uint _24922 = _24916.x + (_24918 * 1664525u);
                        uint2 _40035 = uint2(_24922, _24918 + (_24922 * 1664525u));
                        uint2 _24935 = _40035 ^ (_40035 >> uint2(16u));
                        uint2 _24949 = (uint2(_24844 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _24951 = _24949.y;
                        uint _24955 = _24949.x + (_24951 * 1664525u);
                        uint2 _40036 = uint2(_24955, _24951 + (_24955 * 1664525u));
                        uint2 _24968 = _40036 ^ (_40036 >> uint2(16u));
                        uint _24970 = _24968.y;
                        uint _24974 = _24968.x + (_24970 * 1664525u);
                        uint2 _40037 = uint2(_24974, _24970 + (_24974 * 1664525u));
                        uint2 _24987 = _40037 ^ (_40037 >> uint2(16u));
                        uint2 _25001 = (uint2(_24844 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _25003 = _25001.y;
                        uint _25007 = _25001.x + (_25003 * 1664525u);
                        uint2 _40038 = uint2(_25007, _25003 + (_25007 * 1664525u));
                        uint2 _25020 = _40038 ^ (_40038 >> uint2(16u));
                        uint _25022 = _25020.y;
                        uint _25026 = _25020.x + (_25022 * 1664525u);
                        uint2 _40039 = uint2(_25026, _25022 + (_25026 * 1664525u));
                        uint2 _25039 = _40039 ^ (_40039 >> uint2(16u));
                        uint2 _25053 = (uint2(_24844 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _25055 = _25053.y;
                        uint _25059 = _25053.x + (_25055 * 1664525u);
                        uint2 _40040 = uint2(_25059, _25055 + (_25059 * 1664525u));
                        uint2 _25072 = _40040 ^ (_40040 >> uint2(16u));
                        uint _25074 = _25072.y;
                        uint _25078 = _25072.x + (_25074 * 1664525u);
                        uint2 _40041 = uint2(_25078, _25074 + (_25078 * 1664525u));
                        uint2 _25091 = _40041 ^ (_40041 >> uint2(16u));
                        float _24879 = _24852.x;
                        float2 _20044 = float2(_19933 * 0.300000011920928955078125, 3.0);
                        float2 _25111 = fract(_20044);
                        int2 _25114 = int2(floor(_20044));
                        float2 _25122 = (_25111 * _25111) * (float2(3.0) - (_25111 * 2.0));
                        uint2 _25167 = (uint2(_25114) * uint2(1664525u)) + uint2(1013904223u);
                        uint _25169 = _25167.y;
                        uint _25173 = _25167.x + (_25169 * 1664525u);
                        uint2 _40042 = uint2(_25173, _25169 + (_25173 * 1664525u));
                        uint2 _25186 = _40042 ^ (_40042 >> uint2(16u));
                        uint _25188 = _25186.y;
                        uint _25192 = _25186.x + (_25188 * 1664525u);
                        uint2 _40043 = uint2(_25192, _25188 + (_25192 * 1664525u));
                        uint2 _25205 = _40043 ^ (_40043 >> uint2(16u));
                        uint2 _25219 = (uint2(_25114 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _25221 = _25219.y;
                        uint _25225 = _25219.x + (_25221 * 1664525u);
                        uint2 _40044 = uint2(_25225, _25221 + (_25225 * 1664525u));
                        uint2 _25238 = _40044 ^ (_40044 >> uint2(16u));
                        uint _25240 = _25238.y;
                        uint _25244 = _25238.x + (_25240 * 1664525u);
                        uint2 _40045 = uint2(_25244, _25240 + (_25244 * 1664525u));
                        uint2 _25257 = _40045 ^ (_40045 >> uint2(16u));
                        uint2 _25271 = (uint2(_25114 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _25273 = _25271.y;
                        uint _25277 = _25271.x + (_25273 * 1664525u);
                        uint2 _40046 = uint2(_25277, _25273 + (_25277 * 1664525u));
                        uint2 _25290 = _40046 ^ (_40046 >> uint2(16u));
                        uint _25292 = _25290.y;
                        uint _25296 = _25290.x + (_25292 * 1664525u);
                        uint2 _40047 = uint2(_25296, _25292 + (_25296 * 1664525u));
                        uint2 _25309 = _40047 ^ (_40047 >> uint2(16u));
                        uint2 _25323 = (uint2(_25114 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _25325 = _25323.y;
                        uint _25329 = _25323.x + (_25325 * 1664525u);
                        uint2 _40048 = uint2(_25329, _25325 + (_25329 * 1664525u));
                        uint2 _25342 = _40048 ^ (_40048 >> uint2(16u));
                        uint _25344 = _25342.y;
                        uint _25348 = _25342.x + (_25344 * 1664525u);
                        uint2 _40049 = uint2(_25348, _25344 + (_25348 * 1664525u));
                        uint2 _25361 = _40049 ^ (_40049 >> uint2(16u));
                        float _25149 = _25122.x;
                        float _20048 = fract(((_5168._m0.z * 0.20000000298023223876953125) + (2.0 * mix(mix(float((_24935.x ^ _24935.y) >> 8u) * 5.9604644775390625e-08, float((_24987.x ^ _24987.y) >> 8u) * 5.9604644775390625e-08, _24879), mix(float((_25039.x ^ _25039.y) >> 8u) * 5.9604644775390625e-08, float((_25091.x ^ _25091.y) >> 8u) * 5.9604644775390625e-08, _24879), _24852.y))) + (0.5 * mix(mix(float((_25205.x ^ _25205.y) >> 8u) * 5.9604644775390625e-08, float((_25257.x ^ _25257.y) >> 8u) * 5.9604644775390625e-08, _25149), mix(float((_25309.x ^ _25309.y) >> 8u) * 5.9604644775390625e-08, float((_25361.x ^ _25361.y) >> 8u) * 5.9604644775390625e-08, _25149), _25122.y)));
                        float2 _20057 = float2(_19933 * 0.3300000131130218505859375, _5168._m0.z * 0.2700000107288360595703125) + float2(29.0);
                        float2 _25381 = fract(_20057);
                        int2 _25384 = int2(floor(_20057));
                        float2 _25392 = (_25381 * _25381) * (float2(3.0) - (_25381 * 2.0));
                        uint2 _25437 = (uint2(_25384) * uint2(1664525u)) + uint2(1013904223u);
                        uint _25439 = _25437.y;
                        uint _25443 = _25437.x + (_25439 * 1664525u);
                        uint2 _40050 = uint2(_25443, _25439 + (_25443 * 1664525u));
                        uint2 _25456 = _40050 ^ (_40050 >> uint2(16u));
                        uint _25458 = _25456.y;
                        uint _25462 = _25456.x + (_25458 * 1664525u);
                        uint2 _40051 = uint2(_25462, _25458 + (_25462 * 1664525u));
                        uint2 _25475 = _40051 ^ (_40051 >> uint2(16u));
                        uint2 _25489 = (uint2(_25384 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _25491 = _25489.y;
                        uint _25495 = _25489.x + (_25491 * 1664525u);
                        uint2 _40052 = uint2(_25495, _25491 + (_25495 * 1664525u));
                        uint2 _25508 = _40052 ^ (_40052 >> uint2(16u));
                        uint _25510 = _25508.y;
                        uint _25514 = _25508.x + (_25510 * 1664525u);
                        uint2 _40053 = uint2(_25514, _25510 + (_25514 * 1664525u));
                        uint2 _25527 = _40053 ^ (_40053 >> uint2(16u));
                        uint2 _25541 = (uint2(_25384 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _25543 = _25541.y;
                        uint _25547 = _25541.x + (_25543 * 1664525u);
                        uint2 _40054 = uint2(_25547, _25543 + (_25547 * 1664525u));
                        uint2 _25560 = _40054 ^ (_40054 >> uint2(16u));
                        uint _25562 = _25560.y;
                        uint _25566 = _25560.x + (_25562 * 1664525u);
                        uint2 _40055 = uint2(_25566, _25562 + (_25566 * 1664525u));
                        uint2 _25579 = _40055 ^ (_40055 >> uint2(16u));
                        uint2 _25593 = (uint2(_25384 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _25595 = _25593.y;
                        uint _25599 = _25593.x + (_25595 * 1664525u);
                        uint2 _40056 = uint2(_25599, _25595 + (_25599 * 1664525u));
                        uint2 _25612 = _40056 ^ (_40056 >> uint2(16u));
                        uint _25614 = _25612.y;
                        uint _25618 = _25612.x + (_25614 * 1664525u);
                        uint2 _40057 = uint2(_25618, _25614 + (_25618 * 1664525u));
                        uint2 _25631 = _40057 ^ (_40057 >> uint2(16u));
                        float _25419 = _25392.x;
                        float2 _20085 = float2((_19933 * 0.800000011920928955078125) + (0.300000011920928955078125 * _5168._m0.z), _5168._m0.z * 0.3499999940395355224609375) + float2(91.0);
                        float2 _25651 = fract(_20085);
                        int2 _25654 = int2(floor(_20085));
                        float2 _25662 = (_25651 * _25651) * (float2(3.0) - (_25651 * 2.0));
                        uint2 _25707 = (uint2(_25654) * uint2(1664525u)) + uint2(1013904223u);
                        uint _25709 = _25707.y;
                        uint _25713 = _25707.x + (_25709 * 1664525u);
                        uint2 _40058 = uint2(_25713, _25709 + (_25713 * 1664525u));
                        uint2 _25726 = _40058 ^ (_40058 >> uint2(16u));
                        uint _25728 = _25726.y;
                        uint _25732 = _25726.x + (_25728 * 1664525u);
                        uint2 _40059 = uint2(_25732, _25728 + (_25732 * 1664525u));
                        uint2 _25745 = _40059 ^ (_40059 >> uint2(16u));
                        uint2 _25759 = (uint2(_25654 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _25761 = _25759.y;
                        uint _25765 = _25759.x + (_25761 * 1664525u);
                        uint2 _40060 = uint2(_25765, _25761 + (_25765 * 1664525u));
                        uint2 _25778 = _40060 ^ (_40060 >> uint2(16u));
                        uint _25780 = _25778.y;
                        uint _25784 = _25778.x + (_25780 * 1664525u);
                        uint2 _40061 = uint2(_25784, _25780 + (_25784 * 1664525u));
                        uint2 _25797 = _40061 ^ (_40061 >> uint2(16u));
                        uint2 _25811 = (uint2(_25654 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _25813 = _25811.y;
                        uint _25817 = _25811.x + (_25813 * 1664525u);
                        uint2 _40062 = uint2(_25817, _25813 + (_25817 * 1664525u));
                        uint2 _25830 = _40062 ^ (_40062 >> uint2(16u));
                        uint _25832 = _25830.y;
                        uint _25836 = _25830.x + (_25832 * 1664525u);
                        uint2 _40063 = uint2(_25836, _25832 + (_25836 * 1664525u));
                        uint2 _25849 = _40063 ^ (_40063 >> uint2(16u));
                        uint2 _25863 = (uint2(_25654 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _25865 = _25863.y;
                        uint _25869 = _25863.x + (_25865 * 1664525u);
                        uint2 _40064 = uint2(_25869, _25865 + (_25869 * 1664525u));
                        uint2 _25882 = _40064 ^ (_40064 >> uint2(16u));
                        uint _25884 = _25882.y;
                        uint _25888 = _25882.x + (_25884 * 1664525u);
                        uint2 _40065 = uint2(_25888, _25884 + (_25888 * 1664525u));
                        uint2 _25901 = _40065 ^ (_40065 >> uint2(16u));
                        float _25689 = _25662.x;
                        float2 _20099 = float2(_19933 * 2.099999904632568359375, _5168._m0.z * 1.2999999523162841796875) + float2(47.0);
                        float2 _25921 = fract(_20099);
                        int2 _25924 = int2(floor(_20099));
                        float2 _25932 = (_25921 * _25921) * (float2(3.0) - (_25921 * 2.0));
                        uint2 _25977 = (uint2(_25924) * uint2(1664525u)) + uint2(1013904223u);
                        uint _25979 = _25977.y;
                        uint _25983 = _25977.x + (_25979 * 1664525u);
                        uint2 _40066 = uint2(_25983, _25979 + (_25983 * 1664525u));
                        uint2 _25996 = _40066 ^ (_40066 >> uint2(16u));
                        uint _25998 = _25996.y;
                        uint _26002 = _25996.x + (_25998 * 1664525u);
                        uint2 _40067 = uint2(_26002, _25998 + (_26002 * 1664525u));
                        uint2 _26015 = _40067 ^ (_40067 >> uint2(16u));
                        uint2 _26029 = (uint2(_25924 + int2(1, 0)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _26031 = _26029.y;
                        uint _26035 = _26029.x + (_26031 * 1664525u);
                        uint2 _40068 = uint2(_26035, _26031 + (_26035 * 1664525u));
                        uint2 _26048 = _40068 ^ (_40068 >> uint2(16u));
                        uint _26050 = _26048.y;
                        uint _26054 = _26048.x + (_26050 * 1664525u);
                        uint2 _40069 = uint2(_26054, _26050 + (_26054 * 1664525u));
                        uint2 _26067 = _40069 ^ (_40069 >> uint2(16u));
                        uint2 _26081 = (uint2(_25924 + int2(0, 1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _26083 = _26081.y;
                        uint _26087 = _26081.x + (_26083 * 1664525u);
                        uint2 _40070 = uint2(_26087, _26083 + (_26087 * 1664525u));
                        uint2 _26100 = _40070 ^ (_40070 >> uint2(16u));
                        uint _26102 = _26100.y;
                        uint _26106 = _26100.x + (_26102 * 1664525u);
                        uint2 _40071 = uint2(_26106, _26102 + (_26106 * 1664525u));
                        uint2 _26119 = _40071 ^ (_40071 >> uint2(16u));
                        uint2 _26133 = (uint2(_25924 + int2(1)) * uint2(1664525u)) + uint2(1013904223u);
                        uint _26135 = _26133.y;
                        uint _26139 = _26133.x + (_26135 * 1664525u);
                        uint2 _40072 = uint2(_26139, _26135 + (_26139 * 1664525u));
                        uint2 _26152 = _40072 ^ (_40072 >> uint2(16u));
                        uint _26154 = _26152.y;
                        uint _26158 = _26152.x + (_26154 * 1664525u);
                        uint2 _40073 = uint2(_26158, _26154 + (_26158 * 1664525u));
                        uint2 _26171 = _40073 ^ (_40073 >> uint2(16u));
                        float _25959 = _25932.x;
                        float3 _20109 = ((float3(0.62000000476837158203125, 0.569999992847442626953125, 0.5) * (0.300000011920928955078125 + (1.5 * dot(mix(mix(_1207.sample(_1207Smplr, float2(_23914.x, (_23914.y + 1.0) / _23890), gradient2d(_23877 * _23928, _23879 * _23928)).xyz, _1207.sample(_1207Smplr, float2(_23984.x, (_23984.y + 1.0) / _23960), gradient2d(_23947 * _23998, _23949 * _23998)).xyz, _19956), _1207.sample(_1207Smplr, float2(_24054.x, (_24054.y + 1.0) / _24030), gradient2d(_24017 * _24068, _24019 * _24068)).xyz, _19962), float3(0.333000004291534423828125))))) * (0.64999997615814208984375 + (0.699999988079071044921875 * dot(mix(mix(_1207.sample(_1207Smplr, float2(_24124.x, (_24124.y + 1.0) / _24100), gradient2d(_24087 * _24138, _24089 * _24138)).xyz, _1207.sample(_1207Smplr, float2(_24194.x, (_24194.y + 1.0) / _24170), gradient2d(_24157 * _24208, _24159 * _24208)).xyz, _19956), _1207.sample(_1207Smplr, float2(_24264.x, (_24264.y + 1.0) / _24240), gradient2d(_24227 * _24278, _24229 * _24278)).xyz, _19962), float3(0.333000004291534423828125))))) * (1.0 - (0.5 * ((((smoothstep(0.0, 0.0500000007450580596923828125, _20048) * (1.0 - smoothstep(0.0500000007450580596923828125, 0.119999997317790985107421875, _20048))) * 0.550000011920928955078125) + (smoothstep(0.89999997615814208984375, 1.0, _20048) * 0.4000000059604644775390625)) * smoothstep(0.4000000059604644775390625, 0.62000000476837158203125, mix(mix(float((_25475.x ^ _25475.y) >> 8u) * 5.9604644775390625e-08, float((_25527.x ^ _25527.y) >> 8u) * 5.9604644775390625e-08, _25419), mix(float((_25579.x ^ _25579.y) >> 8u) * 5.9604644775390625e-08, float((_25631.x ^ _25631.y) >> 8u) * 5.9604644775390625e-08, _25419), _25392.y)))));
                        float _20114 = 0.550000011920928955078125 * fast::max(1.0 - smoothstep(0.0, 0.01200000010430812835693359375, abs(mix(mix(float((_25745.x ^ _25745.y) >> 8u) * 5.9604644775390625e-08, float((_25797.x ^ _25797.y) >> 8u) * 5.9604644775390625e-08, _25689), mix(float((_25849.x ^ _25849.y) >> 8u) * 5.9604644775390625e-08, float((_25901.x ^ _25901.y) >> 8u) * 5.9604644775390625e-08, _25689), _25662.y) - 0.5)), 0.60000002384185791015625 * (1.0 - smoothstep(0.0, 0.017999999225139617919921875, abs(mix(mix(float((_26015.x ^ _26015.y) >> 8u) * 5.9604644775390625e-08, float((_26067.x ^ _26067.y) >> 8u) * 5.9604644775390625e-08, _25959), mix(float((_26119.x ^ _26119.y) >> 8u) * 5.9604644775390625e-08, float((_26171.x ^ _26171.y) >> 8u) * 5.9604644775390625e-08, _25959), _25932.y) - 0.5))));
                        float _20119 = 0.4000000059604644775390625 * ((0.60000002384185791015625 * mix(mix(float((_24395.x ^ _24395.y) >> 8u) * 5.9604644775390625e-08, float((_24447.x ^ _24447.y) >> 8u) * 5.9604644775390625e-08, _24339), mix(float((_24499.x ^ _24499.y) >> 8u) * 5.9604644775390625e-08, float((_24551.x ^ _24551.y) >> 8u) * 5.9604644775390625e-08, _24339), _24312.y)) + (0.4000000059604644775390625 * mix(mix(float((_24665.x ^ _24665.y) >> 8u) * 5.9604644775390625e-08, float((_24717.x ^ _24717.y) >> 8u) * 5.9604644775390625e-08, _24609), mix(float((_24769.x ^ _24769.y) >> 8u) * 5.9604644775390625e-08, float((_24821.x ^ _24821.y) >> 8u) * 5.9604644775390625e-08, _24609), _24582.y)));
                        float _20136 = fast::max(fast::max(_37321, _19872 * 0.4000000059604644775390625), smoothstep(0.0500000007450580596923828125, 0.5, _19913));
                        if ((_20136 * _5168._m8.w) < 0.0040000001899898052215576171875)
                        {
                            out.m_5200 = float4(0.0);
                            break;
                        }
                        _37326 = float4(mix(mix(_37320, _21496 * float3(0.300000011920928955078125, 0.2700000107288360595703125, 0.189999997615814208984375), float3(_19872)), ((_20109 * (1.0 - _20114)) * (0.800000011920928955078125 + _20119)) / fast::max(_1083._m0.xyz, float3(0.0500000007450580596923828125)), float3(_19913)), _20136);
                    }
                    else
                    {
                        float4 _37304;
                        do
                        {
                            if ((_1083._m13 & 2048) == 2048)
                            {
                                _37304 = mix(_1207.sample(_1207Smplr, _37303), _1211.sample(_1211Smplr, _37303), float4(_1083._m20));
                                break;
                            }
                            _37304 = _1207.sample(_1207Smplr, _37303);
                            break;
                        } while(false);
                        _37326 = _37304;
                    }
                    _37325 = _37326;
                }
                _37324 = _37325;
            }
            float4 _5769 = _37324 * _5168._m8;
            float4 _37329;
            if (_382._m26 == 2)
            {
                float3 _37327;
                do
                {
                    int3 _26262 = clamp(int3(floor(((_5168._m0 - _382._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_382._m5._m3.xyz) - int3(1));
                    int _26289 = (((((_26262.z * int(_382._m5._m3.y)) + _26262.y) * int(_382._m5._m3.x)) + _26262.x) * 2) + 1;
                    if (_1397._m0[_26289] < 3)
                    {
                        _37327 = float3(0.0, 0.20000000298023223876953125, 1.0);
                        break;
                    }
                    else
                    {
                        if (_1397._m0[_26289] < 6)
                        {
                            _37327 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                            break;
                        }
                        else
                        {
                            if (_1397._m0[_26289] < 9)
                            {
                                _37327 = float3(1.0, 0.60000002384185791015625, 0.0);
                                break;
                            }
                        }
                    }
                    _37327 = float3(1.0, 0.100000001490116119384765625, 0.0);
                    break;
                } while(false);
                float3 _26211 = _37327 * (0.5 + dot(_5769.xyz, float3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625)));
                float4 _36932 = _5769;
                _36932.x = _26211.x;
                _36932.y = _26211.y;
                _36932.z = _26211.z;
                _37329 = _36932;
            }
            else
            {
                _37329 = _5769;
            }
            out.m_5200 = _37329;
            if ((_1083._m13 & 65536) == 65536)
            {
                float _26308 = _5425 - _382._m17;
                float _26310 = fast::clamp(_26308 * 0.0078125, 0.0, 1.0);
                float3 _37825;
                float3 _37826;
                float3 _37831;
                if (_26310 < 1.0)
                {
                    float4 _37753;
                    float3 _37754;
                    if ((_1083._m13 & 131072) == 131072)
                    {
                        float _26387 = powr(1.0 + _1083._m10, 4.0);
                        _37754 = fast::normalize(_5168._m3);
                        _37753 = float4(_37329.xyz * powr(8.0 / (_26387 + 2.0), 0.4545454680919647216796875), _26387);
                    }
                    else
                    {
                        float3 _26449 = float3(_37292, 1.0);
                        float3 _26460 = float3(_1083._m9, _1083._m9, 1.0);
                        float3 _26483 = float3(_37292, 2.0);
                        float4 _26484 = _1059.sample(_1059Smplr, _26483.xy, uint(rint(_26483.z)));
                        float2 _26505;
                        _26505.x = _1059.calculate_clamped_lod(_1059Smplr, _37292);
                        _26505.y = _1059.calculate_unclamped_lod(_1059Smplr, _37292);
                        float _26527 = powr(1.0 + (_1083._m10 * _26484.w), 4.0);
                        _37754 = fast::normalize(float3x3(_5168._m4, _5168._m5, _5168._m3) * (((_1059.sample(_1059Smplr, _26449.xy, uint(rint(_26449.z))).xyz * 2.0) - float3(1.0)) * _26460));
                        _37753 = float4(_26484.xyz, _26527 * fast::min(1.0 / (1.0 + (_26527 * ((1.0 / fast::clamp(length(((_1059.sample(_1059Smplr, _26449.xy, uint(rint(_26449.z)), level(0.0)).xyz * 2.0) - float3(1.0)) * _26460), 0.0, 1.0)) - 1.0))), 1.0 / (1.0 + (_26527 * ((1.0 / fast::clamp(length(((_1059.sample(_1059Smplr, _26449.xy, uint(rint(_26449.z)), level(fast::max(1.0, _26505.x))).xyz * 2.0) - float3(1.0)) * _26460), 0.0, 1.0)) - 1.0)))));
                    }
                    float3 _26583 = powr(fast::max(_37753.xyz, float3(0.0)), float3(2.2000000476837158203125));
                    float _26436 = _26583.x;
                    float4 _36939;
                    _36939.x = _26436;
                    float _26438 = _26583.y;
                    _36939.y = _26438;
                    float _26440 = _26583.z;
                    _36939.z = _26440;
                    float _26591 = fract(sin(dot(_5168._m0, float3(12.98980045318603515625, 78.233001708984375, 45.16400146484375))) * 43758.546875) * 6.28318500518798828125;
                    float _26322 = sin(_26591);
                    float _26324 = cos(_26591);
                    float3 _26706 = fast::normalize(_5168._m1);
                    float _26727 = 0.5 * _26706.z;
                    float4 _26765 = _1486.sample(_1486Smplr, _5168._m7);
                    float4 _26772 = _1486.sample(_1486Smplr, _5168._m7);
                    float _26737 = fast::max(0.25, _26765.y) * (1.0 - (_26772.x * _382._m16));
                    float3 _37756;
                    _37756 = float3(0.0);
                    for (int _37755 = 0; _37755 < _382._m27; )
                    {
                        float3 _26825 = (_382._m29[_37755]._m1.xyz * _382._m29[_37755]._m1.w) * _382._m13;
                        _37756 += (powr(fast::max(mix(float3(dot(_26825, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _26825, float3(_382._m14)), float3(0.0)), float3(2.2000000476837158203125)) * fast::max(_382._m29[_37755]._m0.z, 0.0));
                        _37755++;
                        continue;
                    }
                    float3 _26760 = (powr(fast::max((powr(float3(2.0) + _954.sample(_954Smplr, _26706, level(6.0)).xyz, float3(2.0)) * float3(_382._m12)) * _26737, float3(0.0)), float3(2.2000000476837158203125)) * mix(0.5, 1.0, 0.5 + _26727)) + (((_37756 * float3(0.1500000059604644775390625, 0.1599999964237213134765625, 0.0900000035762786865234375)) * powr(fast::max(float3(_26737), float3(0.0)), float3(2.2000000476837158203125))) * (0.5 - _26727));
                    float3 _37768;
                    float3 _37771;
                    if (_382._m23 == 0)
                    {
                        int3 _26866 = clamp(int3(floor(((_5168._m0 - _382._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_382._m5._m3.xyz) - int3(1));
                        int _26887 = ((((_26866.z * int(_382._m5._m3.y)) + _26866.y) * int(_382._m5._m3.x)) + _26866.x) * 2;
                        int _26893 = _26887 + 1;
                        float3 _37769;
                        float3 _37772;
                        _37772 = float3(0.0);
                        _37769 = float3(0.0);
                        float3 _38524;
                        float3 _38525;
                        for (int _37757 = 0; _37757 < _1397._m0[_26893]; _37772 = _38525, _37769 = _38524, _37757++)
                        {
                            int _26636 = _1397._m0[_26887] + _37757;
                            do
                            {
                                float3 _26933 = _4312._m1[_1414._m0[_26636]]._m0.xyz - _5168._m0;
                                float _26942 = fast::clamp(1.0 - (length(_26933) / _4312._m1[_1414._m0[_26636]]._m0.w), 0.0, 1.0);
                                if (_26942 <= 0.0)
                                {
                                    _38525 = _37772;
                                    _38524 = _37769;
                                    break;
                                }
                                float3 _26956 = fast::normalize(_382._m2 * float4(_26933, 0.0)).xyz;
                                bool _26967 = _1083._m13 != 0;
                                float _26971 = dot(_26956, _37754);
                                float _38340;
                                if ((((_1083._m7 & 112) != int(0u)) || ((_1083._m7 & 8) != int(0u))) || _26967)
                                {
                                    _38340 = abs(_26971);
                                }
                                else
                                {
                                    _38340 = fast::max(0.0, _26971);
                                }
                                if ((_26942 * _38340) <= 0.0)
                                {
                                    _38525 = _37772;
                                    _38524 = _37769;
                                    break;
                                }
                                float3 _27063 = (_4312._m1[_1414._m0[_26636]]._m1.xyz * _4312._m1[_1414._m0[_26636]]._m1.w) * _382._m13;
                                float3 _27076 = powr(fast::max(mix(float3(dot(_27063, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _27063, float3(_382._m14)) * _26942, float3(0.0)), float3(2.2000000476837158203125));
                                float _38398;
                                do
                                {
                                    if (_4312._m1[_1414._m0[_26636]]._m2.x < 0.0)
                                    {
                                        _38398 = 1.0;
                                        break;
                                    }
                                    float2 _27139 = float2(int2(_3396.get_width(), _3396.get_height()));
                                    float2 _27146 = _4312._m1[_1414._m0[_26636]]._m2 / _27139;
                                    float3 _27156 = _5168._m0 - _4312._m1[_1414._m0[_26636]]._m0.xyz;
                                    float _27168 = ((_4312._m1[_1414._m0[_26636]]._m0.w * 3.0) * (length(_27156) / _4312._m1[_1414._m0[_26636]]._m0.w)) * 0.004999999888241291046142578125;
                                    float3 _27190 = (_5168._m0 + ((_5168._m1 * _27168) * (1.0 - fast::max(dot(_5168._m1, fast::normalize(-_27156)), 0.0)))) - _4312._m1[_1414._m0[_26636]]._m0.xyz;
                                    float _27196 = length(_27190) / _4312._m1[_1414._m0[_26636]]._m0.w;
                                    float3 _27327 = abs(_27190);
                                    float _27329 = _27327.x;
                                    float _27331 = _27327.y;
                                    bool _27332 = _27329 >= _27331;
                                    bool _27340;
                                    if (_27332)
                                    {
                                        _27340 = _27329 >= _27327.z;
                                    }
                                    else
                                    {
                                        _27340 = _27332;
                                    }
                                    int _38343;
                                    if (_27340)
                                    {
                                        _38343 = (_27190.x > 0.0) ? 0 : 1;
                                    }
                                    else
                                    {
                                        bool _27366 = _27331 >= _27329;
                                        bool _27374;
                                        if (_27366)
                                        {
                                            _27374 = _27331 >= _27327.z;
                                        }
                                        else
                                        {
                                            _27374 = _27366;
                                        }
                                        int _38345;
                                        if (_27374)
                                        {
                                            _38345 = (_27190.y > 0.0) ? 2 : 3;
                                        }
                                        else
                                        {
                                            _38345 = (_27190.z > 0.0) ? 4 : 5;
                                        }
                                        _38343 = _38345;
                                    }
                                    float3 _38348;
                                    float3 _38353;
                                    if (_38343 == 0)
                                    {
                                        _38353 = float3(0.0, -1.0, 0.0);
                                        _38348 = float3(0.0, 0.0, -1.0);
                                    }
                                    else
                                    {
                                        float3 _38349;
                                        float3 _38354;
                                        if (_38343 == 1)
                                        {
                                            _38354 = float3(0.0, -1.0, 0.0);
                                            _38349 = float3(0.0, 0.0, 1.0);
                                        }
                                        else
                                        {
                                            float3 _38350;
                                            float3 _38355;
                                            if (_38343 == 2)
                                            {
                                                _38355 = float3(0.0, 0.0, 1.0);
                                                _38350 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                bool _27438 = _38343 == 3;
                                                float3 _38351;
                                                if (_27438)
                                                {
                                                    _38351 = float3(1.0, 0.0, 0.0);
                                                }
                                                else
                                                {
                                                    _38351 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_38343 == 4));
                                                }
                                                _38355 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_27438));
                                                _38350 = _38351;
                                            }
                                            _38354 = _38355;
                                            _38349 = _38350;
                                        }
                                        _38353 = _38354;
                                        _38348 = _38349;
                                    }
                                    float2 _27208 = float2(0.5) / _27139;
                                    float2 _27211 = _27146 + _27208;
                                    float2 _27217 = (_27146 + float2(0.03125)) - _27208;
                                    float _27224 = _26942 * fast::clamp(1.0 - (_5425 * 0.00048828125), 0.0, 1.0);
                                    int _38358;
                                    if (_27224 > 0.300000011920928955078125)
                                    {
                                        _38358 = 1;
                                    }
                                    else
                                    {
                                        _38358 = (_27224 > 0.100000001490116119384765625) ? 2 : 4;
                                    }
                                    int _27237 = max(1, (_382._m18 / _38358));
                                    float _38360;
                                    _38360 = 0.0;
                                    float _27311;
                                    for (int _38359 = 0; _38359 < _27237; _38360 = _27311, _38359++)
                                    {
                                        float3 _27283 = _27190 + (((_38348 * ((_26324 * _3661[_38359].x) - (_26322 * _3661[_38359].y))) - (_38353 * ((_26322 * _3661[_38359].x) + (_26324 * _3661[_38359].y)))) * _27168);
                                        float3 _27455 = abs(_27283);
                                        float _27457 = _27455.x;
                                        float _27459 = _27455.y;
                                        bool _27460 = _27457 >= _27459;
                                        bool _27468;
                                        if (_27460)
                                        {
                                            _27468 = _27457 >= _27455.z;
                                        }
                                        else
                                        {
                                            _27468 = _27460;
                                        }
                                        float _38361;
                                        float _38366;
                                        float _38371;
                                        int _38376;
                                        if (_27468)
                                        {
                                            bool _27474 = _27283.x > 0.0;
                                            float _38362;
                                            if (_27474)
                                            {
                                                _38362 = -_27283.z;
                                            }
                                            else
                                            {
                                                _38362 = _27283.z;
                                            }
                                            _38376 = _27474 ? 0 : 1;
                                            _38371 = _27457;
                                            _38366 = -_27283.y;
                                            _38361 = _38362;
                                        }
                                        else
                                        {
                                            bool _27494 = _27459 >= _27457;
                                            bool _27502;
                                            if (_27494)
                                            {
                                                _27502 = _27459 >= _27455.z;
                                            }
                                            else
                                            {
                                                _27502 = _27494;
                                            }
                                            float _38363;
                                            float _38368;
                                            float _38373;
                                            int _38378;
                                            if (_27502)
                                            {
                                                bool _27508 = _27283.y > 0.0;
                                                float _38369;
                                                if (_27508)
                                                {
                                                    _38369 = _27283.z;
                                                }
                                                else
                                                {
                                                    _38369 = -_27283.z;
                                                }
                                                _38378 = _27508 ? 2 : 3;
                                                _38373 = _27459;
                                                _38368 = _38369;
                                                _38363 = _27283.x;
                                            }
                                            else
                                            {
                                                bool _27526 = _27283.z > 0.0;
                                                float _38365;
                                                if (_27526)
                                                {
                                                    _38365 = _27283.x;
                                                }
                                                else
                                                {
                                                    _38365 = -_27283.x;
                                                }
                                                _38378 = _27526 ? 4 : 5;
                                                _38373 = _27455.z;
                                                _38368 = -_27283.y;
                                                _38363 = _38365;
                                            }
                                            _38376 = _38378;
                                            _38371 = _38373;
                                            _38366 = _38368;
                                            _38361 = _38363;
                                        }
                                        float2 _27551 = (float2(_38361, _38366) / float2(2.0 * _38371)) + float2(0.5);
                                        _27551.y = 1.0 - _27551.y;
                                        float3 _27307 = float3(fast::clamp(_27146 + (_27551 * float2(0.03125)), _27211, _27217), _27196);
                                        float _38381;
                                        do
                                        {
                                            if (_38376 == 0)
                                            {
                                                _38381 = _3396.sample_compare(_3396Smplr, _27307.xy, _27196);
                                                break;
                                            }
                                            else
                                            {
                                                if (_38376 == 1)
                                                {
                                                    _38381 = _3407.sample_compare(_3407Smplr, _27307.xy, _27196);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_38376 == 2)
                                                    {
                                                        _38381 = _3418.sample_compare(_3418Smplr, _27307.xy, _27196);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_38376 == 3)
                                                        {
                                                            _38381 = _3429.sample_compare(_3429Smplr, _27307.xy, _27196);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            if (_38376 == 4)
                                                            {
                                                                _38381 = _3440.sample_compare(_3440Smplr, _27307.xy, _27196);
                                                                break;
                                                            }
                                                            else
                                                            {
                                                                _38381 = _3447.sample_compare(_3447Smplr, _27307.xy, _27196);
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
                                        _27311 = _38360 + _38381;
                                    }
                                    _38398 = _38360 / float(_27237);
                                    break;
                                } while(false);
                                if (_38398 <= 0.0)
                                {
                                    _38525 = _37772;
                                    _38524 = _37769;
                                    break;
                                }
                                bool _27004 = !_26967;
                                bool _27010;
                                if (_27004)
                                {
                                    _27010 = _382._m19 != 0;
                                }
                                else
                                {
                                    _27010 = _27004;
                                }
                                float _38511;
                                if (_27010)
                                {
                                    float _38478;
                                    do
                                    {
                                        float3 _27645 = fast::normalize(float3(dot(_26956, _5168._m4), dot(_26956, _5168._m5), dot(_26956, _5168._m3)));
                                        float2 _27658 = ((_27645.xy / float2(fast::max(_27645.z, 0.100000001490116119384765625))) * _6008) * _6008;
                                        float _27664 = length(_27658) / exp2(_5430.y);
                                        float _27766 = fast::clamp((_27664 - 0.5) * 0.666666686534881591796875, 0.0, 1.0);
                                        if (_27766 <= 0.0)
                                        {
                                            _38478 = 1.0;
                                            break;
                                        }
                                        float3 _27773 = float3(_37292, 1.0);
                                        float4 _27775 = _1059.sample(_1059Smplr, _27773.xy, uint(rint(_27773.z)), level(_5430.y));
                                        float _27776 = _27775.w;
                                        float _27677 = 1.0 - _27776;
                                        float _27680 = _27766 * _27677;
                                        float _27697 = fast::clamp(ceil(((_27664 * _27680) * 2.0) * _382._m21), 1.0, 16.0 * _382._m21);
                                        float3 _27714 = float3((_27658 * _27680) * (float2(1.0) / float2(int3(_1059.get_width(), _1059.get_height(), _1059.get_array_size()).xy)), _27677) / float3(_27697);
                                        float _38473;
                                        float3 _38476;
                                        _38476 = float3(_37292, _27776);
                                        _38473 = 0.0;
                                        int _38472 = 0;
                                        for (;;)
                                        {
                                            bool _27726 = _38472 < int(_27697);
                                            bool _27732;
                                            if (_27726)
                                            {
                                                _27732 = (_38473 * 32.0) < 1.0;
                                            }
                                            else
                                            {
                                                _27732 = _27726;
                                            }
                                            if (_27732)
                                            {
                                                float3 _27736 = _38476 + _27714;
                                                float3 _27783 = float3(_27736.xy, 1.0);
                                                _38476 = _27736;
                                                _38473 = fast::max(_38473, _1059.sample(_1059Smplr, _27783.xy, uint(rint(_27783.z)), level(_5430.y)).w - _27736.z);
                                                _38472++;
                                                continue;
                                            }
                                            else
                                            {
                                                break;
                                            }
                                        }
                                        _38478 = fast::clamp(1.0 - (_38473 * 32.0), 0.0, 1.0);
                                        break;
                                    } while(false);
                                    float _27017 = _38398 * _38478;
                                    if (_27017 <= 0.0)
                                    {
                                        _38525 = _37772;
                                        _38524 = _37769;
                                        break;
                                    }
                                    _38511 = _27017;
                                }
                                else
                                {
                                    _38511 = _38398;
                                }
                                float _27805 = fast::max(0.0, _26971);
                                float3 _27810 = fast::normalize(_26956 + _5421);
                                float _27823 = fast::max(0.0, dot(_5421, _37754));
                                float _27825 = _37753.w + 2.0;
                                float _27826 = 2.0 / _27825;
                                float _27832 = 1.0 - _27826;
                                float _27885 = 1.0 - fast::clamp(fast::max(0.0, dot(_27810, _5421)), 0.0, 1.0);
                                float _27888 = _27885 * _27885;
                                _38525 = _37772 + ((_27076 * _38340) * _38511);
                                _38524 = _37769 + (((_27076 * _38511) * (_36939.xyz + (fast::max(float3(0.0), float3(fast::clamp(50.0 * fast::max(_26436, fast::max(_26438, _26440)), 0.0, 1.0)) - _36939.xyz) * ((_27888 * _27888) * _27885)))) * ((((_27825 * 0.5) * powr(fast::max(0.0, dot(_27810, _37754)), _37753.w)) * (0.5 / fast::max((_27823 * sqrt(((_27805 * _27805) * _27832) + _27826)) + (_27805 * sqrt(((_27823 * _27823) * _27832) + _27826)), 9.9999997473787516355514526367188e-05))) * _27805));
                                break;
                            } while(false);
                        }
                        _37771 = _37772;
                        _37768 = _37769;
                    }
                    else
                    {
                        _37771 = float3(0.0);
                        _37768 = float3(0.0);
                    }
                    float3 _37767;
                    float3 _37770;
                    _37770 = _37771;
                    _37767 = _37768;
                    spvUnsafeArray<uint4, 4> _26604;
                    float3 _39502;
                    float3 _39503;
                    for (int _37758 = 0; _37758 < _4342._m0; _37770 = _39503, _37767 = _39502, _37758++)
                    {
                        _26604[0] = _4349._m1[0u];
                        _26604[1] = _4349._m1[1u];
                        _26604[2] = _4349._m1[2u];
                        _26604[3] = _4349._m1[3u];
                        if ((_26604[_37758 >> 7][(_37758 >> 5) & 3] & (1u << uint(_37758 & 31))) != 0u)
                        {
                            float3 _38307;
                            float3 _38308;
                            do
                            {
                                float3 _27957 = _4342._m1[_37758]._m0.xyz - _5168._m0;
                                float _27966 = fast::clamp(1.0 - (length(_27957) / _4342._m1[_37758]._m0.w), 0.0, 1.0);
                                if (_27966 <= 0.0)
                                {
                                    _38308 = _37770;
                                    _38307 = _37767;
                                    break;
                                }
                                float3 _27980 = fast::normalize(_382._m2 * float4(_27957, 0.0)).xyz;
                                bool _27991 = _1083._m13 != 0;
                                float _27995 = dot(_27980, _37754);
                                float _38123;
                                if ((((_1083._m7 & 112) != int(0u)) || ((_1083._m7 & 8) != int(0u))) || _27991)
                                {
                                    _38123 = abs(_27995);
                                }
                                else
                                {
                                    _38123 = fast::max(0.0, _27995);
                                }
                                if ((_27966 * _38123) <= 0.0)
                                {
                                    _38308 = _37770;
                                    _38307 = _37767;
                                    break;
                                }
                                float3 _28087 = (_4342._m1[_37758]._m1.xyz * _4342._m1[_37758]._m1.w) * _382._m13;
                                float3 _28100 = powr(fast::max(mix(float3(dot(_28087, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _28087, float3(_382._m14)) * _27966, float3(0.0)), float3(2.2000000476837158203125));
                                float _38181;
                                do
                                {
                                    if (_4342._m1[_37758]._m2.x < 0.0)
                                    {
                                        _38181 = 1.0;
                                        break;
                                    }
                                    float2 _28163 = float2(int2(_3396.get_width(), _3396.get_height()));
                                    float2 _28170 = _4342._m1[_37758]._m2 / _28163;
                                    float3 _28180 = _5168._m0 - _4342._m1[_37758]._m0.xyz;
                                    float _28192 = ((_4342._m1[_37758]._m0.w * 3.0) * (length(_28180) / _4342._m1[_37758]._m0.w)) * 0.004999999888241291046142578125;
                                    float3 _28214 = (_5168._m0 + ((_5168._m1 * _28192) * (1.0 - fast::max(dot(_5168._m1, fast::normalize(-_28180)), 0.0)))) - _4342._m1[_37758]._m0.xyz;
                                    float _28220 = length(_28214) / _4342._m1[_37758]._m0.w;
                                    float3 _28351 = abs(_28214);
                                    float _28353 = _28351.x;
                                    float _28355 = _28351.y;
                                    bool _28356 = _28353 >= _28355;
                                    bool _28364;
                                    if (_28356)
                                    {
                                        _28364 = _28353 >= _28351.z;
                                    }
                                    else
                                    {
                                        _28364 = _28356;
                                    }
                                    int _38126;
                                    if (_28364)
                                    {
                                        _38126 = (_28214.x > 0.0) ? 0 : 1;
                                    }
                                    else
                                    {
                                        bool _28390 = _28355 >= _28353;
                                        bool _28398;
                                        if (_28390)
                                        {
                                            _28398 = _28355 >= _28351.z;
                                        }
                                        else
                                        {
                                            _28398 = _28390;
                                        }
                                        int _38128;
                                        if (_28398)
                                        {
                                            _38128 = (_28214.y > 0.0) ? 2 : 3;
                                        }
                                        else
                                        {
                                            _38128 = (_28214.z > 0.0) ? 4 : 5;
                                        }
                                        _38126 = _38128;
                                    }
                                    float3 _38131;
                                    float3 _38136;
                                    if (_38126 == 0)
                                    {
                                        _38136 = float3(0.0, -1.0, 0.0);
                                        _38131 = float3(0.0, 0.0, -1.0);
                                    }
                                    else
                                    {
                                        float3 _38132;
                                        float3 _38137;
                                        if (_38126 == 1)
                                        {
                                            _38137 = float3(0.0, -1.0, 0.0);
                                            _38132 = float3(0.0, 0.0, 1.0);
                                        }
                                        else
                                        {
                                            float3 _38133;
                                            float3 _38138;
                                            if (_38126 == 2)
                                            {
                                                _38138 = float3(0.0, 0.0, 1.0);
                                                _38133 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                bool _28462 = _38126 == 3;
                                                float3 _38134;
                                                if (_28462)
                                                {
                                                    _38134 = float3(1.0, 0.0, 0.0);
                                                }
                                                else
                                                {
                                                    _38134 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_38126 == 4));
                                                }
                                                _38138 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_28462));
                                                _38133 = _38134;
                                            }
                                            _38137 = _38138;
                                            _38132 = _38133;
                                        }
                                        _38136 = _38137;
                                        _38131 = _38132;
                                    }
                                    float2 _28232 = float2(0.5) / _28163;
                                    float2 _28235 = _28170 + _28232;
                                    float2 _28241 = (_28170 + float2(0.03125)) - _28232;
                                    float _28248 = _27966 * fast::clamp(1.0 - (_5425 * 0.00048828125), 0.0, 1.0);
                                    int _38141;
                                    if (_28248 > 0.300000011920928955078125)
                                    {
                                        _38141 = 1;
                                    }
                                    else
                                    {
                                        _38141 = (_28248 > 0.100000001490116119384765625) ? 2 : 4;
                                    }
                                    int _28261 = max(1, (_382._m18 / _38141));
                                    float _38143;
                                    _38143 = 0.0;
                                    float _28335;
                                    for (int _38142 = 0; _38142 < _28261; _38143 = _28335, _38142++)
                                    {
                                        float3 _28307 = _28214 + (((_38131 * ((_26324 * _3661[_38142].x) - (_26322 * _3661[_38142].y))) - (_38136 * ((_26322 * _3661[_38142].x) + (_26324 * _3661[_38142].y)))) * _28192);
                                        float3 _28479 = abs(_28307);
                                        float _28481 = _28479.x;
                                        float _28483 = _28479.y;
                                        bool _28484 = _28481 >= _28483;
                                        bool _28492;
                                        if (_28484)
                                        {
                                            _28492 = _28481 >= _28479.z;
                                        }
                                        else
                                        {
                                            _28492 = _28484;
                                        }
                                        float _38144;
                                        float _38149;
                                        float _38154;
                                        int _38159;
                                        if (_28492)
                                        {
                                            bool _28498 = _28307.x > 0.0;
                                            float _38145;
                                            if (_28498)
                                            {
                                                _38145 = -_28307.z;
                                            }
                                            else
                                            {
                                                _38145 = _28307.z;
                                            }
                                            _38159 = _28498 ? 0 : 1;
                                            _38154 = _28481;
                                            _38149 = -_28307.y;
                                            _38144 = _38145;
                                        }
                                        else
                                        {
                                            bool _28518 = _28483 >= _28481;
                                            bool _28526;
                                            if (_28518)
                                            {
                                                _28526 = _28483 >= _28479.z;
                                            }
                                            else
                                            {
                                                _28526 = _28518;
                                            }
                                            float _38146;
                                            float _38151;
                                            float _38156;
                                            int _38161;
                                            if (_28526)
                                            {
                                                bool _28532 = _28307.y > 0.0;
                                                float _38152;
                                                if (_28532)
                                                {
                                                    _38152 = _28307.z;
                                                }
                                                else
                                                {
                                                    _38152 = -_28307.z;
                                                }
                                                _38161 = _28532 ? 2 : 3;
                                                _38156 = _28483;
                                                _38151 = _38152;
                                                _38146 = _28307.x;
                                            }
                                            else
                                            {
                                                bool _28550 = _28307.z > 0.0;
                                                float _38148;
                                                if (_28550)
                                                {
                                                    _38148 = _28307.x;
                                                }
                                                else
                                                {
                                                    _38148 = -_28307.x;
                                                }
                                                _38161 = _28550 ? 4 : 5;
                                                _38156 = _28479.z;
                                                _38151 = -_28307.y;
                                                _38146 = _38148;
                                            }
                                            _38159 = _38161;
                                            _38154 = _38156;
                                            _38149 = _38151;
                                            _38144 = _38146;
                                        }
                                        float2 _28575 = (float2(_38144, _38149) / float2(2.0 * _38154)) + float2(0.5);
                                        _28575.y = 1.0 - _28575.y;
                                        float3 _28331 = float3(fast::clamp(_28170 + (_28575 * float2(0.03125)), _28235, _28241), _28220);
                                        float _38164;
                                        do
                                        {
                                            if (_38159 == 0)
                                            {
                                                _38164 = _3396.sample_compare(_3396Smplr, _28331.xy, _28220);
                                                break;
                                            }
                                            else
                                            {
                                                if (_38159 == 1)
                                                {
                                                    _38164 = _3407.sample_compare(_3407Smplr, _28331.xy, _28220);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_38159 == 2)
                                                    {
                                                        _38164 = _3418.sample_compare(_3418Smplr, _28331.xy, _28220);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_38159 == 3)
                                                        {
                                                            _38164 = _3429.sample_compare(_3429Smplr, _28331.xy, _28220);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            if (_38159 == 4)
                                                            {
                                                                _38164 = _3440.sample_compare(_3440Smplr, _28331.xy, _28220);
                                                                break;
                                                            }
                                                            else
                                                            {
                                                                _38164 = _3447.sample_compare(_3447Smplr, _28331.xy, _28220);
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
                                        _28335 = _38143 + _38164;
                                    }
                                    _38181 = _38143 / float(_28261);
                                    break;
                                } while(false);
                                if (_38181 <= 0.0)
                                {
                                    _38308 = _37770;
                                    _38307 = _37767;
                                    break;
                                }
                                bool _28028 = !_27991;
                                bool _28034;
                                if (_28028)
                                {
                                    _28034 = _382._m19 != 0;
                                }
                                else
                                {
                                    _28034 = _28028;
                                }
                                float _38294;
                                if (_28034)
                                {
                                    float _38261;
                                    do
                                    {
                                        float3 _28669 = fast::normalize(float3(dot(_27980, _5168._m4), dot(_27980, _5168._m5), dot(_27980, _5168._m3)));
                                        float2 _28682 = ((_28669.xy / float2(fast::max(_28669.z, 0.100000001490116119384765625))) * _6008) * _6008;
                                        float _28688 = length(_28682) / exp2(_5430.y);
                                        float _28790 = fast::clamp((_28688 - 0.5) * 0.666666686534881591796875, 0.0, 1.0);
                                        if (_28790 <= 0.0)
                                        {
                                            _38261 = 1.0;
                                            break;
                                        }
                                        float3 _28797 = float3(_37292, 1.0);
                                        float4 _28799 = _1059.sample(_1059Smplr, _28797.xy, uint(rint(_28797.z)), level(_5430.y));
                                        float _28800 = _28799.w;
                                        float _28701 = 1.0 - _28800;
                                        float _28704 = _28790 * _28701;
                                        float _28721 = fast::clamp(ceil(((_28688 * _28704) * 2.0) * _382._m21), 1.0, 16.0 * _382._m21);
                                        float3 _28738 = float3((_28682 * _28704) * (float2(1.0) / float2(int3(_1059.get_width(), _1059.get_height(), _1059.get_array_size()).xy)), _28701) / float3(_28721);
                                        float _38256;
                                        float3 _38259;
                                        _38259 = float3(_37292, _28800);
                                        _38256 = 0.0;
                                        int _38255 = 0;
                                        for (;;)
                                        {
                                            bool _28750 = _38255 < int(_28721);
                                            bool _28756;
                                            if (_28750)
                                            {
                                                _28756 = (_38256 * 32.0) < 1.0;
                                            }
                                            else
                                            {
                                                _28756 = _28750;
                                            }
                                            if (_28756)
                                            {
                                                float3 _28760 = _38259 + _28738;
                                                float3 _28807 = float3(_28760.xy, 1.0);
                                                _38259 = _28760;
                                                _38256 = fast::max(_38256, _1059.sample(_1059Smplr, _28807.xy, uint(rint(_28807.z)), level(_5430.y)).w - _28760.z);
                                                _38255++;
                                                continue;
                                            }
                                            else
                                            {
                                                break;
                                            }
                                        }
                                        _38261 = fast::clamp(1.0 - (_38256 * 32.0), 0.0, 1.0);
                                        break;
                                    } while(false);
                                    float _28041 = _38181 * _38261;
                                    if (_28041 <= 0.0)
                                    {
                                        _38308 = _37770;
                                        _38307 = _37767;
                                        break;
                                    }
                                    _38294 = _28041;
                                }
                                else
                                {
                                    _38294 = _38181;
                                }
                                float _28829 = fast::max(0.0, _27995);
                                float3 _28834 = fast::normalize(_27980 + _5421);
                                float _28847 = fast::max(0.0, dot(_5421, _37754));
                                float _28849 = _37753.w + 2.0;
                                float _28850 = 2.0 / _28849;
                                float _28856 = 1.0 - _28850;
                                float _28909 = 1.0 - fast::clamp(fast::max(0.0, dot(_28834, _5421)), 0.0, 1.0);
                                float _28912 = _28909 * _28909;
                                _38308 = _37770 + ((_28100 * _38123) * _38294);
                                _38307 = _37767 + (((_28100 * _38294) * (_36939.xyz + (fast::max(float3(0.0), float3(fast::clamp(50.0 * fast::max(_26436, fast::max(_26438, _26440)), 0.0, 1.0)) - _36939.xyz) * ((_28912 * _28912) * _28909)))) * ((((_28849 * 0.5) * powr(fast::max(0.0, dot(_28834, _37754)), _37753.w)) * (0.5 / fast::max((_28847 * sqrt(((_28829 * _28829) * _28856) + _28850)) + (_28829 * sqrt(((_28847 * _28847) * _28856) + _28850)), 9.9999997473787516355514526367188e-05))) * _28829));
                                break;
                            } while(false);
                            _39503 = _38308;
                            _39502 = _38307;
                        }
                        else
                        {
                            _39503 = _37770;
                            _39502 = _37767;
                        }
                    }
                    float3 _37821;
                    do
                    {
                        float4 _29028 = _1471.sample(_1471Smplr, _5168._m7);
                        float3 _29036 = ((_29028.xyz * 2.0) - float3(1.0)) * _382._m15;
                        float _28954 = length(_29036);
                        if (_28954 == 0.0)
                        {
                            _37821 = _37770;
                            break;
                        }
                        float _28980 = _28954 * ((dot(_5168._m3, fast::normalize(float3x3(_382._m2[0].xyz, _382._m2[1].xyz, _382._m2[2].xyz) * _29036)) < (-0.25)) ? 0.25 : 1.0);
                        if (_28980 == 0.0)
                        {
                            _37821 = _37770;
                            break;
                        }
                        float3 _28996 = (_5168._m0 * 0.0500000007450580596923828125) + float3(float(_382._m11) * 0.0005000000237487256526947021484375);
                        float3 _29051 = floor(_28996);
                        float3 _29054 = _28996 - _29051;
                        float3 _29062 = (_29054 * _29054) * (float3(3.0) - (_29054 * 2.0));
                        float3 _29136 = fract(_29051 * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _29145 = _29136 + float3(dot(_29136, _29136.yxz + float3(19.1900005340576171875)));
                        float _29147 = _29145.x;
                        float _29149 = _29145.y;
                        float _29152 = _29145.z;
                        float3 _29179 = fract((_29051 + float3(1.0, 0.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _29188 = _29179 + float3(dot(_29179, _29179.yxz + float3(19.1900005340576171875)));
                        float _29190 = _29188.x;
                        float _29192 = _29188.y;
                        float _29195 = _29188.z;
                        float _29076 = _29062.x;
                        float3 _29222 = fract((_29051 + float3(0.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _29231 = _29222 + float3(dot(_29222, _29222.yxz + float3(19.1900005340576171875)));
                        float _29233 = _29231.x;
                        float _29235 = _29231.y;
                        float _29238 = _29231.z;
                        float3 _29265 = fract((_29051 + float3(1.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _29274 = _29265 + float3(dot(_29265, _29265.yxz + float3(19.1900005340576171875)));
                        float _29276 = _29274.x;
                        float _29278 = _29274.y;
                        float _29281 = _29274.z;
                        float _29094 = _29062.z;
                        float3 _29308 = fract((_29051 + float3(0.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _29317 = _29308 + float3(dot(_29308, _29308.yxz + float3(19.1900005340576171875)));
                        float _29319 = _29317.x;
                        float _29321 = _29317.y;
                        float _29324 = _29317.z;
                        float3 _29351 = fract((_29051 + float3(1.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _29360 = _29351 + float3(dot(_29351, _29351.yxz + float3(19.1900005340576171875)));
                        float _29362 = _29360.x;
                        float _29364 = _29360.y;
                        float _29367 = _29360.z;
                        float3 _29394 = fract((_29051 + float3(0.0, 1.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _29403 = _29394 + float3(dot(_29394, _29394.yxz + float3(19.1900005340576171875)));
                        float _29405 = _29403.x;
                        float _29407 = _29403.y;
                        float _29410 = _29403.z;
                        float3 _29437 = fract((_29051 + float3(1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _29446 = _29437 + float3(dot(_29437, _29437.yxz + float3(19.1900005340576171875)));
                        float _29448 = _29446.x;
                        float _29450 = _29446.y;
                        float _29453 = _29446.z;
                        float _29131 = mix(mix(mix(dot(_29054, float3(-1.0) + (fract(float3((_29147 + _29149) * _29152, (_29147 + _29152) * _29149, (_29149 + _29152) * _29147)) * 2.0)), dot(_29054 - float3(1.0, 0.0, 0.0), float3(-1.0) + (fract(float3((_29190 + _29192) * _29195, (_29190 + _29195) * _29192, (_29192 + _29195) * _29190)) * 2.0)), _29076), mix(dot(_29054 - float3(0.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_29233 + _29235) * _29238, (_29233 + _29238) * _29235, (_29235 + _29238) * _29233)) * 2.0)), dot(_29054 - float3(1.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_29276 + _29278) * _29281, (_29276 + _29281) * _29278, (_29278 + _29281) * _29276)) * 2.0)), _29076), _29094), mix(mix(dot(_29054 - float3(0.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_29319 + _29321) * _29324, (_29319 + _29324) * _29321, (_29321 + _29324) * _29319)) * 2.0)), dot(_29054 - float3(1.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_29362 + _29364) * _29367, (_29362 + _29367) * _29364, (_29364 + _29367) * _29362)) * 2.0)), _29076), mix(dot(_29054 - float3(0.0, 1.0, 1.0), float3(-1.0) + (fract(float3((_29405 + _29407) * _29410, (_29405 + _29410) * _29407, (_29407 + _29410) * _29405)) * 2.0)), dot(_29054 - float3(1.0), float3(-1.0) + (fract(float3((_29448 + _29450) * _29453, (_29448 + _29453) * _29450, (_29450 + _29453) * _29448)) * 2.0)), _29076), _29094), _29062.y);
                        _37821 = _37770 + fast::max(float3(0.0), ((_26760 + _37770) * _28980) * fast::clamp(powr(1.019999980926513671875 - abs(_29131), 5.0), 0.0, 1.0));
                        break;
                    } while(false);
                    bool _29503 = (_1083._m7 & 112) != int(0u);
                    bool _29507 = (_1083._m7 & 8) != int(0u);
                    bool _29510 = _1083._m13 != 0;
                    float _29648 = 1.0 - fast::clamp(_26308 * 0.001953125, 0.0, 1.0);
                    float3 _37823;
                    float3 _37824;
                    _37824 = _37821;
                    _37823 = _37767;
                    float3 _39516;
                    float3 _39517;
                    float _39672;
                    float _37971;
                    for (int _37822 = 0; _37822 < _382._m27; _37971 = _39672, _37824 = _39517, _37823 = _39516, _37822++)
                    {
                        float3 _29532 = fast::normalize(_382._m2 * float4(_382._m29[_37822]._m0.xyz, 0.0)).xyz;
                        float _29536 = dot(_29532, _37754);
                        float _37939;
                        if ((_29503 || _29507) || _29510)
                        {
                            _37939 = abs(_29536);
                        }
                        else
                        {
                            _37939 = fast::max(0.0, _29536);
                        }
                        if (_37939 <= 0.0)
                        {
                            _39672 = _37971;
                            _39517 = _37824;
                            _39516 = _37823;
                            continue;
                        }
                        float _38015;
                        if (_382._m29[_37822]._m5 > 0.0)
                        {
                            float _29692 = mix(1.0, _2840.sample(_2840Smplr, (((_5168._m0.xy + (_382._m41.xy * (_382._m41.z - _5168._m0.z))) - _382._m40.xy) * _382._m40.zw), level(0.0)).x, _382._m29[_37822]._m5 * fast::clamp(1.0 - ((_5168._m0.z - _382._m41.z) * _382._m41.w), 0.0, 1.0));
                            if (_29692 <= 0.0)
                            {
                                _39672 = _37971;
                                _39517 = _37824;
                                _39516 = _37823;
                                continue;
                            }
                            _38015 = _29692;
                        }
                        else
                        {
                            _38015 = 1.0;
                        }
                        float _37966;
                        do
                        {
                            if (_382._m29[_37822]._m3 == 0)
                            {
                                _37966 = 1.0;
                                break;
                            }
                            float2 _29744 = float2(1.0) / float2(int3(_2956.get_width(), _2956.get_height(), _2956.get_array_size()).xy);
                            bool _37958;
                            float _37967;
                            int _37942 = 0;
                            for (;;)
                            {
                                if (_37942 < _382._m29[_37822]._m3)
                                {
                                    int _29827 = _37942 / 4;
                                    int _29829 = spvSMod(_37942, 4);
                                    float4 _29845 = _382._m29[_37822]._m7[_37942] * float4(_5168._m0 + (_26706 * _382._m29[_37822]._m2[_29827][_29829]), 1.0);
                                    float _29848 = _29845.x * 0.5;
                                    float _29849 = _29848 + 0.5;
                                    float _29852 = _29845.y * 0.5;
                                    float _29853 = 0.5 - _29852;
                                    float _29855 = _29845.z;
                                    float3 _29856 = float3(_29849, _29853, _29855);
                                    float _29872 = _29744.x * 2.0;
                                    float _29873 = fast::min(fast::min(_29849, _29853), fast::min(0.5 - _29848, _29852 + 0.5)) - _29872;
                                    if ((isunordered(_29873, 0.0) || _29873 < 0.0))
                                    {
                                        _37942++;
                                        continue;
                                    }
                                    float _29921 = float(_382._m29[_37822]._m4 + _37942);
                                    int _37943;
                                    float _37944;
                                    _37944 = 0.0;
                                    _37943 = -1;
                                    float _37965;
                                    for (; _37943 <= 1; _37944 = _37965, _37943++)
                                    {
                                        _37965 = _37944;
                                        for (int _37963 = -1; _37963 <= 1; )
                                        {
                                            float4 _29948 = float4(_29856.xy + (float2(float(_37943), float(_37963)) * _29744), _29921, _29855);
                                            _37965 += _2956.sample_compare(_2956Smplr, _29948.xy, uint(rint(_29948.z)), _29855);
                                            _37963++;
                                            continue;
                                        }
                                    }
                                    float _29962 = _37944 * 0.111111111938953399658203125;
                                    int _29893 = _37942 + 1;
                                    bool _29899 = _382._m29[_37822]._m6 > 0.0;
                                    float _37945;
                                    if ((_29893 == _382._m29[_37822]._m3) && _29899)
                                    {
                                        _37945 = mix(1.0, _29962, fast::clamp(_29873 / _382._m29[_37822]._m6, 0.0, 1.0));
                                    }
                                    else
                                    {
                                        _37945 = _29962;
                                    }
                                    float _29769 = _29873 * 10.0;
                                    bool _29771 = _29769 < 1.0;
                                    bool _29778;
                                    if (_29771)
                                    {
                                        _29778 = _29893 < _382._m29[_37822]._m3;
                                    }
                                    else
                                    {
                                        _29778 = _29771;
                                    }
                                    float _37955;
                                    if (_29778)
                                    {
                                        float4 _29987 = _382._m29[_37822]._m7[_29893] * float4(_5168._m0 + (_26706 * _382._m29[_37822]._m2[_29893 / 4][spvSMod(_29893, 4)]), 1.0);
                                        float _29990 = _29987.x * 0.5;
                                        float _29991 = _29990 + 0.5;
                                        float _29994 = _29987.y * 0.5;
                                        float _29995 = 0.5 - _29994;
                                        float _29997 = _29987.z;
                                        float3 _29998 = float3(_29991, _29995, _29997);
                                        float _30015 = fast::min(fast::min(_29991, _29995), fast::min(0.5 - _29990, _29994 + 0.5)) - _29872;
                                        float _37956;
                                        if (_30015 >= 0.0)
                                        {
                                            float _30063 = float(_382._m29[_37822]._m4 + _29893);
                                            int _37950;
                                            float _37951;
                                            _37951 = 0.0;
                                            _37950 = -1;
                                            float _37962;
                                            for (; _37950 <= 1; _37951 = _37962, _37950++)
                                            {
                                                _37962 = _37951;
                                                for (int _37960 = -1; _37960 <= 1; )
                                                {
                                                    float4 _30090 = float4(_29998.xy + (float2(float(_37950), float(_37960)) * _29744), _30063, _29997);
                                                    _37962 += _2956.sample_compare(_2956Smplr, _30090.xy, uint(rint(_30090.z)), _29997);
                                                    _37960++;
                                                    continue;
                                                }
                                            }
                                            float _30104 = _37951 * 0.111111111938953399658203125;
                                            float _37952;
                                            if (((_37942 + 2) == _382._m29[_37822]._m3) && _29899)
                                            {
                                                _37952 = mix(1.0, _30104, fast::clamp(_30015 / _382._m29[_37822]._m6, 0.0, 1.0));
                                            }
                                            else
                                            {
                                                _37952 = _30104;
                                            }
                                            _37956 = mix(_37952, _37945, _29769);
                                        }
                                        else
                                        {
                                            float _37957;
                                            if (_29899)
                                            {
                                                _37957 = mix(1.0, _37945, _29769);
                                            }
                                            else
                                            {
                                                _37957 = _37945;
                                            }
                                            _37956 = _37957;
                                        }
                                        _37955 = _37956;
                                    }
                                    else
                                    {
                                        _37955 = _37945;
                                    }
                                    _37967 = _37955;
                                    _37958 = true;
                                    break;
                                }
                                else
                                {
                                    _37967 = _37971;
                                    _37958 = false;
                                    break;
                                }
                            }
                            if (_37958)
                            {
                                _37966 = _37967;
                                break;
                            }
                            _37966 = 1.0;
                            break;
                        } while(false);
                        float _29578 = _38015 * _37966;
                        if (_29578 <= 0.0)
                        {
                            _39672 = _37966;
                            _39517 = _37824;
                            _39516 = _37823;
                            continue;
                        }
                        bool _29584 = !_29510;
                        bool _29590;
                        if (_29584)
                        {
                            _29590 = _382._m19 != 0;
                        }
                        else
                        {
                            _29590 = _29584;
                        }
                        bool _29596;
                        if (_29590)
                        {
                            _29596 = _6008 != 0.0;
                        }
                        else
                        {
                            _29596 = _29590;
                        }
                        float _38113;
                        if (_29596 && (_29648 > 0.0))
                        {
                            float _38068;
                            do
                            {
                                float3 _30142 = fast::normalize(float3(dot(_29532, _5168._m4), dot(_29532, _5168._m5), dot(_29532, _5168._m3)));
                                float2 _30155 = ((_30142.xy / float2(fast::max(_30142.z, 0.100000001490116119384765625))) * _6008) * _6008;
                                float _30161 = length(_30155) / exp2(_5430.y);
                                float _30263 = fast::clamp((_30161 - 0.5) * 0.666666686534881591796875, 0.0, 1.0);
                                if (_30263 <= 0.0)
                                {
                                    _38068 = 1.0;
                                    break;
                                }
                                float3 _30270 = float3(_37292, 1.0);
                                float4 _30272 = _1059.sample(_1059Smplr, _30270.xy, uint(rint(_30270.z)), level(_5430.y));
                                float _30273 = _30272.w;
                                float _30174 = 1.0 - _30273;
                                float _30177 = _30263 * _30174;
                                float _30194 = fast::clamp(ceil(((_30161 * _30177) * 2.0) * _382._m21), 1.0, 16.0 * _382._m21);
                                float3 _30211 = float3((_30155 * _30177) * (float2(1.0) / float2(int3(_1059.get_width(), _1059.get_height(), _1059.get_array_size()).xy)), _30174) / float3(_30194);
                                float _38063;
                                float3 _38066;
                                _38066 = float3(_37292, _30273);
                                _38063 = 0.0;
                                int _38062 = 0;
                                for (;;)
                                {
                                    bool _30223 = _38062 < int(_30194);
                                    bool _30229;
                                    if (_30223)
                                    {
                                        _30229 = (_38063 * 32.0) < 1.0;
                                    }
                                    else
                                    {
                                        _30229 = _30223;
                                    }
                                    if (_30229)
                                    {
                                        float3 _30233 = _38066 + _30211;
                                        float3 _30280 = float3(_30233.xy, 1.0);
                                        _38066 = _30233;
                                        _38063 = fast::max(_38063, _1059.sample(_1059Smplr, _30280.xy, uint(rint(_30280.z)), level(_5430.y)).w - _30233.z);
                                        _38062++;
                                        continue;
                                    }
                                    else
                                    {
                                        break;
                                    }
                                }
                                _38068 = fast::clamp(1.0 - (_38063 * 32.0), 0.0, 1.0);
                                break;
                            } while(false);
                            float _29608 = _29578 * mix(1.0, _38068, _29648);
                            if (_29608 <= 0.0)
                            {
                                _39672 = _37966;
                                _39517 = _37824;
                                _39516 = _37823;
                                continue;
                            }
                            _38113 = _29608;
                        }
                        else
                        {
                            _38113 = _29578;
                        }
                        float3 _30303 = (_382._m29[_37822]._m1.xyz * _382._m29[_37822]._m1.w) * _382._m13;
                        float3 _30316 = powr(fast::max(mix(float3(dot(_30303, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _30303, float3(_382._m14)), float3(0.0)), float3(2.2000000476837158203125));
                        float _30335 = fast::max(0.0, _29536);
                        float3 _30340 = fast::normalize(_29532 + _5421);
                        float _30353 = fast::max(0.0, dot(_5421, _37754));
                        float _30355 = _37753.w + 2.0;
                        float _30356 = 2.0 / _30355;
                        float _30362 = 1.0 - _30356;
                        float _30415 = 1.0 - fast::clamp(fast::max(0.0, dot(_30340, _5421)), 0.0, 1.0);
                        float _30418 = _30415 * _30415;
                        _39672 = _37966;
                        _39517 = _37824 + ((_30316 * _37939) * _38113);
                        _39516 = _37823 + (((_30316 * _38113) * (_36939.xyz + (fast::max(float3(0.0), float3(fast::clamp(50.0 * fast::max(_26436, fast::max(_26438, _26440)), 0.0, 1.0)) - _36939.xyz) * ((_30418 * _30418) * _30415)))) * ((((_30355 * 0.5) * powr(fast::max(0.0, dot(_30340, _37754)), _37753.w)) * (0.5 / fast::max((_30353 * sqrt(((_30335 * _30335) * _30362) + _30356)) + (_30335 * sqrt(((_30353 * _30353) * _30362) + _30356)), 9.9999997473787516355514526367188e-05))) * _30335));
                    }
                    _37831 = _37823;
                    _37826 = _37824;
                    _37825 = _26760;
                }
                else
                {
                    _37831 = float3(0.0);
                    _37826 = float3(0.0);
                    _37825 = float3(0.0);
                }
                float3 _37840;
                float3 _37841;
                float3 _37842;
                if (_26310 > 0.0)
                {
                    float3 _26348 = float3(_26310);
                    bool _30466;
                    if (_5360)
                    {
                        _30466 = (_1083._m7 & 120) == 0;
                    }
                    else
                    {
                        _30466 = _5360;
                    }
                    float3 _30469 = fast::normalize(_5168._m1);
                    float3 _37828;
                    _37828 = float3(0.0);
                    float3 _39518;
                    for (int _37827 = 0; _37827 < _382._m27; _37828 = _39518, _37827++)
                    {
                        float _30482 = dot(_382._m29[_37827]._m0.xyz, _30469);
                        float _37917;
                        if (_30466)
                        {
                            _37917 = fast::max(0.0, _30482);
                        }
                        else
                        {
                            _37917 = abs(_30482);
                        }
                        if (_37917 <= 0.0)
                        {
                            _39518 = _37828;
                            continue;
                        }
                        float _37919;
                        if (_382._m29[_37827]._m5 > 0.0)
                        {
                            _37919 = mix(1.0, _2840.sample(_2840Smplr, (((_5168._m0.xy + (_382._m41.xy * (_382._m41.z - _5168._m0.z))) - _382._m40.xy) * _382._m40.zw), level(0.0)).x, _382._m29[_37827]._m5 * fast::clamp(1.0 - ((_5168._m0.z - _382._m41.z) * _382._m41.w), 0.0, 1.0));
                        }
                        else
                        {
                            _37919 = 1.0;
                        }
                        float _37932;
                        if (_37919 > 0.0)
                        {
                            float _37922;
                            do
                            {
                                int _30598 = _382._m29[_37827]._m3 - 1;
                                if (_30598 < 0)
                                {
                                    _37922 = 1.0;
                                    break;
                                }
                                float4 _30679 = _382._m29[_37827]._m7[_30598] * float4(_5168._m0 + (_30469 * _382._m29[_37827]._m2[_30598 / 4][spvSMod(_30598, 4)]), 1.0);
                                float _30682 = _30679.x * 0.5;
                                float _30683 = _30682 + 0.5;
                                float _30686 = _30679.y * 0.5;
                                float _30687 = 0.5 - _30686;
                                float _30689 = _30679.z;
                                float _30707 = fast::min(fast::min(_30683, _30687), fast::min(0.5 - _30682, _30686 + 0.5)) - ((float2(1.0) / float2(int3(_2956.get_width(), _2956.get_height(), _2956.get_array_size()).xy)).x * 2.0);
                                if ((isunordered(_30707, 0.0) || _30707 < 0.0))
                                {
                                    _37922 = 1.0;
                                    break;
                                }
                                float4 _30634 = float4(_30683, _30687, float(_382._m29[_37827]._m4 + _30598), _30689);
                                float _30636 = _2956.sample_compare(_2956Smplr, _30634.xy, uint(rint(_30634.z)), _30689);
                                float _37921;
                                if (_382._m29[_37827]._m6 > 0.0)
                                {
                                    _37921 = mix(1.0, _30636, fast::clamp(_30707 / _382._m29[_37827]._m6, 0.0, 1.0));
                                }
                                else
                                {
                                    _37921 = _30636;
                                }
                                _37922 = _37921;
                                break;
                            } while(false);
                            _37932 = _37919 * _37922;
                        }
                        else
                        {
                            _37932 = _37919;
                        }
                        float3 _30729 = (_382._m29[_37827]._m1.xyz * _382._m29[_37827]._m1.w) * _382._m13;
                        _39518 = _37828 + ((powr(fast::max(mix(float3(dot(_30729, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _30729, float3(_382._m14)), float3(0.0)), float3(2.2000000476837158203125)) * _37917) * _37932);
                    }
                    _37842 = mix(_37825, _5168._m9, _26348);
                    _37841 = mix(_37826, _5168._m10 + _37828, _26348);
                    _37840 = _37831 * (1.0 - _26310);
                }
                else
                {
                    _37842 = _37825;
                    _37841 = _37826;
                    _37840 = _37831;
                }
                float4 _5820 = out.m_5200;
                float3 _30763 = powr(fast::max((powr(fast::max(_5820.xyz, float3(0.0)), float3(2.2000000476837158203125)) * mix(float3(1.0), _37842 + _37841, float3(_1083._m18))) + (_37840 * _1083._m18), float3(0.0)), float3(0.4545454680919647216796875));
                out.m_5200.x = _30763.x;
                out.m_5200.y = _30763.y;
                out.m_5200.z = _30763.z;
            }
            if ((_1083._m13 & 262144) == 262144)
            {
                float4 _5845 = out.m_5200;
                float3 _5847 = _5845.xyz + (_37329.xyz * _1083._m19);
                out.m_5200.x = _5847.x;
                out.m_5200.y = _5847.y;
                out.m_5200.z = _5847.z;
            }
            float4 _5855 = out.m_5200;
            float4 _37915;
            do
            {
                float _30891 = _382._m6.w * _382._m34;
                float3 _30965 = transpose(float3x3(_382._m2[0].xyz, _382._m2[1].xyz, _382._m2[2].xyz)) * _382._m2[3].xyz;
                float3 _30966 = -_30965;
                float _30918 = _30966.z;
                float _30922 = fast::min(_30918, _5168._m0.z);
                float _30926 = fast::max(_30918, _5168._m0.z);
                float _30929 = _30926 - _30922;
                float _37892;
                if (_30929 > 1.0)
                {
                    _37892 = ((fast::min(_30926, _382._m35) - fast::min(_30922, _382._m35)) + (_382._m37 * (exp((-fast::max(fast::max(_30922, _382._m35) - _382._m35, 0.0)) / _382._m37) - exp((-fast::max(fast::max(_30926, _382._m35) - _382._m35, 0.0)) / _382._m37)))) / _30929;
                }
                else
                {
                    _37892 = exp((-fast::max((0.5 * (_30922 + _30926)) - _382._m35, 0.0)) / _382._m37);
                }
                float _30905 = _30891 * smoothstep(_382._m7.x, fast::max(_382._m7.y, _382._m7.x + 1.0), _5425 * mix(_37892, 1.0, _382._m36));
                float _37897;
                do
                {
                    if (_382._m6.w <= 0.0)
                    {
                        _37897 = 0.0;
                        break;
                    }
                    float _37893;
                    do
                    {
                        if (_382._m28.y <= 0.0)
                        {
                            _37893 = 0.0;
                            break;
                        }
                        _37893 = smoothstep(_382._m28.x, fast::max(_382._m28.y, _382._m28.x + 1.0), distance(_30966, _5168._m0));
                        break;
                    } while(false);
                    float _37896;
                    do
                    {
                        if (_382._m7.w <= 0.0)
                        {
                            _37896 = 0.0;
                            break;
                        }
                        float _37895;
                        _37895 = 0.0;
                        for (int _37894 = 0; _37894 < 16; )
                        {
                            float2 _31133 = mix(_30966.xy, _5168._m0.xy, float2((float(_37894) + 0.5) * 0.0625));
                            float2 _31144 = fast::min(_31133 - _382._m8.xy, _382._m8.zw - _31133);
                            _37895 += (1.0 - smoothstep(0.0, _382._m7.w, fast::min(_31144.x, _31144.y)));
                            _37894++;
                            continue;
                        }
                        _37896 = 1.0 - exp(-(((_37895 * 0.375) * distance(_30966.xy, _5168._m0.xy)) / _382._m7.w));
                        break;
                    } while(false);
                    _37897 = _382._m6.w * fast::max(_37893, _37896);
                    break;
                } while(false);
                float _37904;
                if ((_1083._m13 & 16777216) == 16777216)
                {
                    _37904 = 1.0 - smoothstep(_1083._m23, _1083._m24, _5425);
                }
                else
                {
                    _37904 = 1.0;
                }
                if ((_1083._m13 & 67108864) == 67108864)
                {
                    float3 _30805 = mix(_5855.xyz, _382._m6.xyz, float3(_30905));
                    float4 _37190;
                    _37190.x = _30805.x;
                    _37190.y = _30805.y;
                    _37190.z = _30805.z;
                    float3 _31184 = fast::normalize(_5168._m0 + _30965);
                    float4 _31218 = _954.sample(_954Smplr, float3(-_31184.x, _31184.yz));
                    float _31241 = fast::max(dot(_31184, _382._m31.xyz), 0.0);
                    float _31245 = 1.0 - abs(_31184.z);
                    float _37910;
                    do
                    {
                        if (_382._m7.z <= 0.0)
                        {
                            _37910 = 0.0;
                            break;
                        }
                        float3 _31300 = fast::normalize(_31184);
                        float _31302 = _31300.z;
                        float _37909;
                        if (_31302 > 0.0)
                        {
                            _37909 = fast::clamp((fast::max(_382._m35 - _30918, 0.0) + (_382._m37 * exp((-fast::max(fast::max(_30918, _382._m35) - _382._m35, 0.0)) / _382._m37))) / (_31302 * _382._m7.y), 0.0, 1.0);
                        }
                        else
                        {
                            _37909 = 1.0;
                        }
                        _37910 = (_30891 * (1.0 - smoothstep(0.0, _382._m7.z, _31302))) * mix(_37909, 1.0, _382._m36);
                        break;
                    } while(false);
                    _37915 = float4(mix(_37190.xyz, mix((_31218.xyz * _382._m30.xyz) + (_382._m33.xyz * ((((((_31241 * _31241) * _31241) * _31241) * _31245) * _31245) + (0.5 * powr(_31241, 64.0)))), _382._m6.xyz, float3(fast::max(_37910, _382._m6.w * _382._m30.w))), float3(_37897)), _5855.w * _37904);
                    break;
                }
                float4 _37916;
                if (_1083._m25 < 0.0)
                {
                    float3 _30842 = mix(_5855.xyz, _382._m6.xyz, float3(_30905));
                    float4 _37212 = _5855;
                    _37212.x = _30842.x;
                    _37212.y = _30842.y;
                    _37212.z = _30842.z;
                    float3 _31385 = fast::normalize(_5168._m0 + _30965);
                    float4 _31419 = _954.sample(_954Smplr, float3(-_31385.x, _31385.yz));
                    float _31442 = fast::max(dot(_31385, _382._m31.xyz), 0.0);
                    float _31446 = 1.0 - abs(_31385.z);
                    float _37906;
                    do
                    {
                        if (_382._m7.z <= 0.0)
                        {
                            _37906 = 0.0;
                            break;
                        }
                        float3 _31501 = fast::normalize(_31385);
                        float _31503 = _31501.z;
                        float _37905;
                        if (_31503 > 0.0)
                        {
                            _37905 = fast::clamp((fast::max(_382._m35 - _30918, 0.0) + (_382._m37 * exp((-fast::max(fast::max(_30918, _382._m35) - _382._m35, 0.0)) / _382._m37))) / (_31503 * _382._m7.y), 0.0, 1.0);
                        }
                        else
                        {
                            _37905 = 1.0;
                        }
                        _37906 = (_30891 * (1.0 - smoothstep(0.0, _382._m7.z, _31503))) * mix(_37905, 1.0, _382._m36);
                        break;
                    } while(false);
                    float3 _30855 = mix(_37212.xyz, mix((_31419.xyz * _382._m30.xyz) + (_382._m33.xyz * ((((((_31442 * _31442) * _31442) * _31442) * _31446) * _31446) + (0.5 * powr(_31442, 64.0)))), _382._m6.xyz, float3(fast::max(_37906, _382._m6.w * _382._m30.w))), float3(_37897));
                    float4 _37225 = _37212;
                    _37225.x = _30855.x;
                    _37225.y = _30855.y;
                    _37225.z = _30855.z;
                    _37916 = _37225;
                }
                else
                {
                    _37916 = mix(float4(_1083._m25, _1083._m25, _1083._m25, _1083._m26), _5855, float4(((1.0 - _30905) * (1.0 - _37897)) * _37904));
                }
                _37915 = _37916;
                break;
            } while(false);
            out.m_5200 = _37915;
        }
        if (_382._m26 == 1)
        {
            float3 _38877;
            do
            {
                int3 _31630 = clamp(int3(floor(((_5168._m0 - _382._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_382._m5._m3.xyz) - int3(1));
                int _31657 = (((((_31630.z * int(_382._m5._m3.y)) + _31630.y) * int(_382._m5._m3.x)) + _31630.x) * 2) + 1;
                if (_1397._m0[_31657] < 3)
                {
                    _38877 = float3(0.0, 0.20000000298023223876953125, 1.0);
                    break;
                }
                else
                {
                    if (_1397._m0[_31657] < 6)
                    {
                        _38877 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                        break;
                    }
                    else
                    {
                        if (_1397._m0[_31657] < 9)
                        {
                            _38877 = float3(1.0, 0.60000002384185791015625, 0.0);
                            break;
                        }
                    }
                }
                _38877 = float3(1.0, 0.100000001490116119384765625, 0.0);
                break;
            } while(false);
            out.m_5200.x = _38877.x;
            out.m_5200.y = _38877.y;
            out.m_5200.z = _38877.z;
        }
        break;
    } while(false);
    return out;
}


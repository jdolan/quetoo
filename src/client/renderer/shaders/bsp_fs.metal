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

struct _268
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

struct _334
{
    float4 _m0;
    float4 _m1;
    float4 _m2;
    float4 _m3;
};

struct _339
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

struct _341
{
    int4 _m0;
    float4x4 _m1;
    float4x4 _m2;
    float4x4 _m3;
    float4x4 _m4;
    _334 _m5;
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
    _339 _m29[2];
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
    float4x4 _m42;
    float4 _m43;
};

struct _1014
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

struct _1342
{
    int _m0[1];
};

struct _1359
{
    int _m0[1];
};

struct _2987
{
    float4 _m0;
    float4 _m1;
    float2 _m2;
};

struct _2989
{
    int _m0;
    _2987 _m1[1];
};

struct _3019
{
    int _m0;
    _2987 _m1[1];
};

struct _3026
{
    float4x4 _m0;
    uint4 _m1[4];
    int _m2;
    int _m3;
};

constant float _17306 = {};
constant float4 _19756 = {};

constant spvUnsafeArray<float2, 16> _2436 = spvUnsafeArray<float2, 16>({ float2(0.2770744860172271728515625, 0.69514548778533935546875), float2(-0.59327852725982666015625, -0.1203283965587615966796875), float2(0.449474990367889404296875, 0.246909797191619873046875), float2(-0.1460638940334320068359375, -0.5679666996002197265625), float2(0.64004981517791748046875, -0.407194793224334716796875), float2(-0.3631913959980010986328125, 0.79357779026031494140625), float2(0.124885700643062591552734375, -0.897523820400238037109375), float2(-0.7720317840576171875, 0.443845808506011962890625), float2(0.88518059253692626953125, 0.1653372943401336669921875), float2(-0.52380120754241943359375, -0.726029574871063232421875), float2(0.3642682135105133056640625, 0.596805393695831298828125), float2(-0.833170115947723388671875, -0.33283460140228271484375), float2(0.552725970745086669921875, -0.698580920696258544921875), float2(-0.24071229994297027587890625, 0.3153156936168670654296875), float2(0.72694051265716552734375, -0.14306400716304779052734375), float2(-0.64446747303009033203125, 0.64446747303009033203125) });

struct main0_out
{
    float4 m_3714 [[color(0)]];
    float m_3702 [[color(1)]];
};

struct main0_in
{
    float3 m_3780_m0 [[user(locn0)]];
    float3 m_3780_m1 [[user(locn1)]];
    float3 m_3780_m2 [[user(locn2)]];
    float3 m_3780_m3 [[user(locn3)]];
    float3 m_3780_m4 [[user(locn4)]];
    float3 m_3780_m5 [[user(locn5)]];
    float2 m_3780_m6 [[user(locn6)]];
    float3 m_3780_m7 [[user(locn7)]];
    float4 m_3780_m8 [[user(locn8)]];
    float3 m_3780_m9 [[user(locn9)]];
    float3 m_3780_m10 [[user(locn10)]];
    float m_3780_m11 [[user(locn11)]];
};

fragment main0_out main0(main0_in in [[stage_in]], constant _341& _343 [[buffer(0)]], constant _3026& _3028 [[buffer(1)]], constant _1014& _1016 [[buffer(2)]], const device _2989& _2991 [[buffer(3)]], const device _3019& _3021 [[buffer(4)]], const device _1342& _1344 [[buffer(5)]], const device _1359& _1361 [[buffer(6)]], texture2d_array<float> _992 [[texture(0)]], depth2d<float> _2169 [[texture(1)]], depth2d<float> _2180 [[texture(2)]], depth2d<float> _2191 [[texture(3)]], depth2d<float> _2202 [[texture(4)]], depth2d<float> _2213 [[texture(5)]], depth2d<float> _2220 [[texture(6)]], texture3d<float> _1418 [[texture(7)]], texture3d<float> _1433 [[texture(8)]], texturecube<float> _915 [[texture(9)]], texture2d<float> _1149 [[texture(10)]], texture2d<float> _1153 [[texture(11)]], texture2d<float> _4037 [[texture(12)]], texture2d_array<float> _3761 [[texture(13)]], depth2d_array<float> _1727 [[texture(14)]], texture2d<float> _1611 [[texture(15)]], sampler _992Smplr [[sampler(0)]], sampler _2169Smplr [[sampler(1)]], sampler _2180Smplr [[sampler(2)]], sampler _2191Smplr [[sampler(3)]], sampler _2202Smplr [[sampler(4)]], sampler _2213Smplr [[sampler(5)]], sampler _2220Smplr [[sampler(6)]], sampler _1418Smplr [[sampler(7)]], sampler _1433Smplr [[sampler(8)]], sampler _915Smplr [[sampler(9)]], sampler _1149Smplr [[sampler(10)]], sampler _1153Smplr [[sampler(11)]], sampler _4037Smplr [[sampler(12)]], sampler _3761Smplr [[sampler(13)]], sampler _1727Smplr [[sampler(14)]], sampler _1611Smplr [[sampler(15)]], float4 gl_FragCoord [[position]])
{
    main0_out out = {};
    _268 _3780 = {};
    _3780._m0 = in.m_3780_m0;
    _3780._m1 = in.m_3780_m1;
    _3780._m2 = in.m_3780_m2;
    _3780._m3 = in.m_3780_m3;
    _3780._m4 = in.m_3780_m4;
    _3780._m5 = in.m_3780_m5;
    _3780._m6 = in.m_3780_m6;
    _3780._m7 = in.m_3780_m7;
    _3780._m8 = in.m_3780_m8;
    _3780._m9 = in.m_3780_m9;
    _3780._m10 = in.m_3780_m10;
    _3780._m11 = in.m_3780_m11;
    do
    {
        out.m_3702 = gl_FragCoord.z;
        if (_343._m25 != 0)
        {
            out.m_3714 = float4(1.0);
            break;
        }
        bool _3719 = _1016._m14 == 0;
        bool _3727;
        if (_3719)
        {
            _3727 = (_1016._m7 & 24576) != 0;
        }
        else
        {
            _3727 = _3719;
        }
        bool _3734;
        if (_3727)
        {
            _3734 = (_1016._m7 & 112) == 0;
        }
        else
        {
            _3734 = _3727;
        }
        bool _3740;
        if (_3734)
        {
            _3740 = _3028._m2 >= 0;
        }
        else
        {
            _3740 = _3734;
        }
        if (_3740)
        {
            float2 _3751 = gl_FragCoord.xy / float2(_343._m0.zw);
            float2 _19283;
            if (_3028._m3 != 0)
            {
                float2 _16695 = _3751;
                _16695.x = 1.0 - _3751.x;
                _19283 = _16695;
            }
            else
            {
                _19283 = _3751;
            }
            float3 _3769 = float3(_19283, float(_3028._m2));
            out.m_3714 = float4(_3761.sample(_3761Smplr, _3769.xy, uint(rint(_3769.z))).xyz, 1.0);
            break;
        }
        float _4408;
        float3 _3785 = fast::normalize(-_3780._m2);
        float _3790 = length(_3780._m2);
        float2 _3797;
        _3797.x = _992.calculate_clamped_lod(_992Smplr, _3780._m6);
        _3797.y = _992.calculate_unclamped_lod(_992Smplr, _3780._m6);
        float2 _17358;
        do
        {
            _4408 = _1016._m12;
            if (_4408 == 0.0)
            {
                _17358 = _3780._m6;
                break;
            }
            float _4607 = 1.0 - fast::clamp((_3790 - _343._m17) * 0.001953125, 0.0, 1.0);
            if (_4607 <= 0.0)
            {
                _17358 = _3780._m6;
                break;
            }
            float3 _4440 = fast::normalize(_3785 * float3x3(_3780._m4, _3780._m5, _3780._m3));
            float2 _4453 = ((_4440.xy / float2(fast::max(_4440.z, 0.100000001490116119384765625))) * _4408) * _4408;
            float _4459 = length(_4453) / exp2(_3797.y);
            float _4463 = fast::clamp((_4459 - 0.5) * 0.666666686534881591796875, 0.0, 1.0) * _4607;
            if (_4463 <= 0.0)
            {
                _17358 = _3780._m6;
                break;
            }
            float _4483 = fast::clamp(ceil(((_4459 * _4463) * 2.0) * _343._m20), 1.0, 64.0 * _343._m20);
            float2 _4493 = (_4453 * _4463) * (float2(1.0) / float2(int3(_992.get_width(), _992.get_height(), _992.get_array_size()).xy));
            float2 _4496 = _4493 / float2(_4483);
            float _4498 = 1.0 / _4483;
            float2 _4508 = _3780._m6 + (_4493 * (1.0 - _1016._m13));
            float3 _4632 = float3(_4508, 1.0);
            float _4625 = 1.0 - _992.sample(_992Smplr, _4632.xy, uint(rint(_4632.z)), level(_3797.y)).w;
            float _17344;
            float _17345;
            float _17348;
            float _17350;
            float2 _17354;
            float2 _17356;
            float2 _17356_copy;
            _17356 = _4508;
            _17354 = _4508;
            _17350 = 0.0;
            _17348 = _4625;
            _17345 = _4625;
            _17344 = 0.0;
            for (int _17343 = 0; (_17343 < int(_4483)) && (_17344 < _17345); )
            {
                float2 _4532 = _17356 - _4496;
                float3 _4650 = float3(_4532, 1.0);
                _17356_copy = _17356;
                _17356 = _4532;
                _17354 = _17356_copy;
                _17350 = _17344;
                _17348 = _17345;
                _17345 = 1.0 - _992.sample(_992Smplr, _4650.xy, uint(rint(_4650.z)), level(_3797.y)).w;
                _17344 += _4498;
                _17343++;
                continue;
            }
            float _17347;
            float _17349;
            float _17351;
            float _17352;
            float2 _17353;
            float2 _17355;
            _17355 = _17356;
            _17353 = _17354;
            _17352 = _17344;
            _17351 = _17345;
            _17349 = _17350;
            _17347 = _17348;
            for (int _17346 = 0; _17346 < _343._m22; )
            {
                float2 _4553 = _17353 + _17355;
                float2 _4554 = _4553 * 0.5;
                float _4557 = _17349 + _17352;
                float _4558 = _4557 * 0.5;
                float3 _4668 = float3(_4554, 1.0);
                float _4661 = 1.0 - _992.sample(_992Smplr, _4668.xy, uint(rint(_4668.z)), level(_3797.y)).w;
                bool _4565 = _4558 < _4661;
                bool2 _19758 = bool2(_4565);
                _17355 = select(_4554, _17355, _19758);
                _17353 = select(_17353, _4554, _19758);
                _17352 = _4565 ? _17352 : _4558;
                _17351 = _4565 ? _17351 : _4661;
                _17349 = _4565 ? _4558 : _17349;
                _17347 = _4565 ? _4661 : _17347;
                _17346++;
                continue;
            }
            float _4581 = _17347 - _17349;
            _17358 = mix(_17353, _17355, float2(fast::clamp(_4581 / fast::max(_4581 - (_17351 - _17352), 9.9999997473787516355514526367188e-06), 0.0, 1.0)));
            break;
        } while(false);
        if (_3719)
        {
            float3 _4678 = float3(_17358, 0.0);
            float4 _4679 = _992.sample(_992Smplr, _4678.xy, uint(rint(_4678.z)));
            float4 _18486;
            if (_343._m26 == 2)
            {
                float3 _18484;
                do
                {
                    int3 _4739 = clamp(int3(floor(((_3780._m0 - _343._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_343._m5._m3.xyz) - int3(1));
                    int _4766 = (((((_4739.z * int(_343._m5._m3.y)) + _4739.y) * int(_343._m5._m3.x)) + _4739.x) * 2) + 1;
                    if (_1344._m0[_4766] < 3)
                    {
                        _18484 = float3(0.0, 0.20000000298023223876953125, 1.0);
                        break;
                    }
                    else
                    {
                        if (_1344._m0[_4766] < 6)
                        {
                            _18484 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                            break;
                        }
                        else
                        {
                            if (_1344._m0[_4766] < 9)
                            {
                                _18484 = float3(1.0, 0.60000002384185791015625, 0.0);
                                break;
                            }
                        }
                    }
                    _18484 = float3(1.0, 0.100000001490116119384765625, 0.0);
                    break;
                } while(false);
                float3 _4688 = _18484 * (0.5 + dot(_4679.xyz, float3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625)));
                float4 _16701 = _4679;
                _16701.x = _4688.x;
                _16701.y = _4688.y;
                _16701.z = _4688.z;
                _18486 = _16701;
            }
            else
            {
                _18486 = _4679;
            }
            out.m_3714 = _18486;
            out.m_3714 *= _3780._m8;
            float _4785 = _3790 - _343._m17;
            float _4787 = fast::clamp(_4785 * 0.0078125, 0.0, 1.0);
            float3 _18598;
            float3 _18599;
            float3 _18604;
            if (_4787 < 1.0)
            {
                float4 _18526;
                float3 _18527;
                if ((_1016._m14 & 131072) == 131072)
                {
                    _18527 = fast::normalize(_3780._m3);
                    _18526 = float4(_18486.xyz, powr(1.0 + _1016._m11, 4.0));
                }
                else
                {
                    float3 _4919 = float3(_17358, 1.0);
                    float3 _4930 = float3(_1016._m9, _1016._m9, 1.0);
                    float3 _4954 = float3(_17358, 2.0);
                    float4 _4955 = _992.sample(_992Smplr, _4954.xy, uint(rint(_4954.z)));
                    float2 _4987;
                    _4987.x = _992.calculate_clamped_lod(_992Smplr, _17358);
                    _4987.y = _992.calculate_unclamped_lod(_992Smplr, _17358);
                    float _5009 = powr(1.0 + (_1016._m11 * _4955.w), 4.0);
                    _18527 = fast::normalize(float3x3(_3780._m4, _3780._m5, _3780._m3) * (((_992.sample(_992Smplr, _4919.xy, uint(rint(_4919.z))).xyz * 2.0) - float3(1.0)) * _4930));
                    _18526 = float4(_4955.xyz * _1016._m10, _5009 * fast::min(1.0 / (1.0 + (_5009 * ((1.0 / fast::clamp(length(((_992.sample(_992Smplr, _4919.xy, uint(rint(_4919.z)), level(0.0)).xyz * 2.0) - float3(1.0)) * _4930), 0.0, 1.0)) - 1.0))), 1.0 / (1.0 + (_5009 * ((1.0 / fast::clamp(length(((_992.sample(_992Smplr, _4919.xy, uint(rint(_4919.z)), level(fast::max(1.0, _4987.x))).xyz * 2.0) - float3(1.0)) * _4930), 0.0, 1.0)) - 1.0)))));
                }
                float3 _5061 = powr(fast::max(_18526.xyz, float3(0.0)), float3(2.2000000476837158203125));
                float4 _16716;
                _16716.x = _5061.x;
                _16716.y = _5061.y;
                _16716.z = _5061.z;
                float _5069 = fract(sin(dot(_3780._m0, float3(12.98980045318603515625, 78.233001708984375, 45.16400146484375))) * 43758.546875) * 6.28318500518798828125;
                float _4799 = sin(_5069);
                float _4801 = cos(_5069);
                float3 _5184 = fast::normalize(_3780._m1);
                float _5205 = 0.5 * _5184.z;
                float4 _5243 = _1433.sample(_1433Smplr, _3780._m7);
                float4 _5250 = _1433.sample(_1433Smplr, _3780._m7);
                float _5215 = fast::max(0.25, _5243.y) * (1.0 - (_5250.x * _343._m16));
                float3 _18529;
                _18529 = float3(0.0);
                for (int _18528 = 0; _18528 < _343._m27; )
                {
                    float3 _5303 = (_343._m29[_18528]._m1.xyz * _343._m29[_18528]._m1.w) * _343._m13;
                    _18529 += (powr(fast::max(mix(float3(dot(_5303, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _5303, float3(_343._m14)), float3(0.0)), float3(2.2000000476837158203125)) * fast::max(_343._m29[_18528]._m0.z, 0.0));
                    _18528++;
                    continue;
                }
                float3 _5238 = (powr(fast::max((powr(float3(2.0) + _915.sample(_915Smplr, _5184, level(6.0)).xyz, float3(2.0)) * float3(_343._m12)) * _5215, float3(0.0)), float3(2.2000000476837158203125)) * mix(0.5, 1.0, 0.5 + _5205)) + (((_18529 * float3(0.1500000059604644775390625, 0.1599999964237213134765625, 0.0900000035762786865234375)) * powr(fast::max(float3(_5215), float3(0.0)), float3(2.2000000476837158203125))) * (0.5 - _5205));
                float3 _18541;
                float3 _18544;
                if (_343._m23 == 0)
                {
                    int3 _5344 = clamp(int3(floor(((_3780._m0 - _343._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_343._m5._m3.xyz) - int3(1));
                    int _5365 = ((((_5344.z * int(_343._m5._m3.y)) + _5344.y) * int(_343._m5._m3.x)) + _5344.x) * 2;
                    int _5371 = _5365 + 1;
                    float3 _18542;
                    float3 _18545;
                    _18545 = float3(0.0);
                    _18542 = float3(0.0);
                    float3 _19251;
                    float3 _19252;
                    for (int _18530 = 0; _18530 < _1344._m0[_5371]; _18545 = _19252, _18542 = _19251, _18530++)
                    {
                        int _5114 = _1344._m0[_5365] + _18530;
                        do
                        {
                            float3 _5411 = _2991._m1[_1361._m0[_5114]]._m0.xyz - _3780._m0;
                            float _5420 = fast::clamp(1.0 - (length(_5411) / _2991._m1[_1361._m0[_5114]]._m0.w), 0.0, 1.0);
                            if (_5420 <= 0.0)
                            {
                                _19252 = _18545;
                                _19251 = _18542;
                                break;
                            }
                            float3 _5434 = fast::normalize(_343._m2 * float4(_5411, 0.0)).xyz;
                            bool _5445 = _1016._m14 != 0;
                            float _5449 = dot(_5434, _18527);
                            float _19067;
                            if ((((_1016._m7 & 112) != int(0u)) || ((_1016._m7 & 8) != int(0u))) || _5445)
                            {
                                _19067 = abs(_5449);
                            }
                            else
                            {
                                _19067 = fast::max(0.0, _5449);
                            }
                            if ((_5420 * _19067) <= 0.0)
                            {
                                _19252 = _18545;
                                _19251 = _18542;
                                break;
                            }
                            float3 _5541 = (_2991._m1[_1361._m0[_5114]]._m1.xyz * _2991._m1[_1361._m0[_5114]]._m1.w) * _343._m13;
                            float3 _5554 = powr(fast::max(mix(float3(dot(_5541, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _5541, float3(_343._m14)) * _5420, float3(0.0)), float3(2.2000000476837158203125));
                            float _19125;
                            do
                            {
                                if (_2991._m1[_1361._m0[_5114]]._m2.x < 0.0)
                                {
                                    _19125 = 1.0;
                                    break;
                                }
                                float2 _5617 = float2(int2(_2169.get_width(), _2169.get_height()));
                                float2 _5624 = _2991._m1[_1361._m0[_5114]]._m2 / _5617;
                                float3 _5634 = _3780._m0 - _2991._m1[_1361._m0[_5114]]._m0.xyz;
                                float _5646 = ((_2991._m1[_1361._m0[_5114]]._m0.w * 3.0) * (length(_5634) / _2991._m1[_1361._m0[_5114]]._m0.w)) * 0.004999999888241291046142578125;
                                float3 _5668 = (_3780._m0 + ((_3780._m1 * _5646) * (1.0 - fast::max(dot(_3780._m1, fast::normalize(-_5634)), 0.0)))) - _2991._m1[_1361._m0[_5114]]._m0.xyz;
                                float _5674 = length(_5668) / _2991._m1[_1361._m0[_5114]]._m0.w;
                                float3 _5805 = abs(_5668);
                                float _5807 = _5805.x;
                                float _5809 = _5805.y;
                                bool _5810 = _5807 >= _5809;
                                bool _5818;
                                if (_5810)
                                {
                                    _5818 = _5807 >= _5805.z;
                                }
                                else
                                {
                                    _5818 = _5810;
                                }
                                int _19070;
                                if (_5818)
                                {
                                    _19070 = (_5668.x > 0.0) ? 0 : 1;
                                }
                                else
                                {
                                    bool _5844 = _5809 >= _5807;
                                    bool _5852;
                                    if (_5844)
                                    {
                                        _5852 = _5809 >= _5805.z;
                                    }
                                    else
                                    {
                                        _5852 = _5844;
                                    }
                                    int _19072;
                                    if (_5852)
                                    {
                                        _19072 = (_5668.y > 0.0) ? 2 : 3;
                                    }
                                    else
                                    {
                                        _19072 = (_5668.z > 0.0) ? 4 : 5;
                                    }
                                    _19070 = _19072;
                                }
                                float3 _19075;
                                float3 _19080;
                                if (_19070 == 0)
                                {
                                    _19080 = float3(0.0, -1.0, 0.0);
                                    _19075 = float3(0.0, 0.0, -1.0);
                                }
                                else
                                {
                                    float3 _19076;
                                    float3 _19081;
                                    if (_19070 == 1)
                                    {
                                        _19081 = float3(0.0, -1.0, 0.0);
                                        _19076 = float3(0.0, 0.0, 1.0);
                                    }
                                    else
                                    {
                                        float3 _19077;
                                        float3 _19082;
                                        if (_19070 == 2)
                                        {
                                            _19082 = float3(0.0, 0.0, 1.0);
                                            _19077 = float3(1.0, 0.0, 0.0);
                                        }
                                        else
                                        {
                                            bool _5916 = _19070 == 3;
                                            float3 _19078;
                                            if (_5916)
                                            {
                                                _19078 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                _19078 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_19070 == 4));
                                            }
                                            _19082 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_5916));
                                            _19077 = _19078;
                                        }
                                        _19081 = _19082;
                                        _19076 = _19077;
                                    }
                                    _19080 = _19081;
                                    _19075 = _19076;
                                }
                                float2 _5686 = float2(0.5) / _5617;
                                float2 _5689 = _5624 + _5686;
                                float2 _5695 = (_5624 + float2(0.03125)) - _5686;
                                float _5702 = _5420 * fast::clamp(1.0 - (_3790 * 0.00048828125), 0.0, 1.0);
                                int _19085;
                                if (_5702 > 0.300000011920928955078125)
                                {
                                    _19085 = 1;
                                }
                                else
                                {
                                    _19085 = (_5702 > 0.100000001490116119384765625) ? 2 : 4;
                                }
                                int _5715 = max(1, (_343._m18 / _19085));
                                float _19087;
                                _19087 = 0.0;
                                float _5789;
                                for (int _19086 = 0; _19086 < _5715; _19087 = _5789, _19086++)
                                {
                                    float3 _5761 = _5668 + (((_19075 * ((_4801 * _2436[_19086].x) - (_4799 * _2436[_19086].y))) - (_19080 * ((_4799 * _2436[_19086].x) + (_4801 * _2436[_19086].y)))) * _5646);
                                    float3 _5933 = abs(_5761);
                                    float _5935 = _5933.x;
                                    float _5937 = _5933.y;
                                    bool _5938 = _5935 >= _5937;
                                    bool _5946;
                                    if (_5938)
                                    {
                                        _5946 = _5935 >= _5933.z;
                                    }
                                    else
                                    {
                                        _5946 = _5938;
                                    }
                                    float _19088;
                                    float _19093;
                                    float _19098;
                                    int _19103;
                                    if (_5946)
                                    {
                                        bool _5952 = _5761.x > 0.0;
                                        float _19089;
                                        if (_5952)
                                        {
                                            _19089 = -_5761.z;
                                        }
                                        else
                                        {
                                            _19089 = _5761.z;
                                        }
                                        _19103 = _5952 ? 0 : 1;
                                        _19098 = _5935;
                                        _19093 = -_5761.y;
                                        _19088 = _19089;
                                    }
                                    else
                                    {
                                        bool _5972 = _5937 >= _5935;
                                        bool _5980;
                                        if (_5972)
                                        {
                                            _5980 = _5937 >= _5933.z;
                                        }
                                        else
                                        {
                                            _5980 = _5972;
                                        }
                                        float _19090;
                                        float _19095;
                                        float _19100;
                                        int _19105;
                                        if (_5980)
                                        {
                                            bool _5986 = _5761.y > 0.0;
                                            float _19096;
                                            if (_5986)
                                            {
                                                _19096 = _5761.z;
                                            }
                                            else
                                            {
                                                _19096 = -_5761.z;
                                            }
                                            _19105 = _5986 ? 2 : 3;
                                            _19100 = _5937;
                                            _19095 = _19096;
                                            _19090 = _5761.x;
                                        }
                                        else
                                        {
                                            bool _6004 = _5761.z > 0.0;
                                            float _19092;
                                            if (_6004)
                                            {
                                                _19092 = _5761.x;
                                            }
                                            else
                                            {
                                                _19092 = -_5761.x;
                                            }
                                            _19105 = _6004 ? 4 : 5;
                                            _19100 = _5933.z;
                                            _19095 = -_5761.y;
                                            _19090 = _19092;
                                        }
                                        _19103 = _19105;
                                        _19098 = _19100;
                                        _19093 = _19095;
                                        _19088 = _19090;
                                    }
                                    float2 _6029 = (float2(_19088, _19093) / float2(2.0 * _19098)) + float2(0.5);
                                    _6029.y = 1.0 - _6029.y;
                                    float3 _5785 = float3(fast::clamp(_5624 + (_6029 * float2(0.03125)), _5689, _5695), _5674);
                                    float _19108;
                                    do
                                    {
                                        if (_19103 == 0)
                                        {
                                            _19108 = _2169.sample_compare(_2169Smplr, _5785.xy, _5674);
                                            break;
                                        }
                                        else
                                        {
                                            if (_19103 == 1)
                                            {
                                                _19108 = _2180.sample_compare(_2180Smplr, _5785.xy, _5674);
                                                break;
                                            }
                                            else
                                            {
                                                if (_19103 == 2)
                                                {
                                                    _19108 = _2191.sample_compare(_2191Smplr, _5785.xy, _5674);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_19103 == 3)
                                                    {
                                                        _19108 = _2202.sample_compare(_2202Smplr, _5785.xy, _5674);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_19103 == 4)
                                                        {
                                                            _19108 = _2213.sample_compare(_2213Smplr, _5785.xy, _5674);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            _19108 = _2220.sample_compare(_2220Smplr, _5785.xy, _5674);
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
                                    _5789 = _19087 + _19108;
                                }
                                _19125 = _19087 / float(_5715);
                                break;
                            } while(false);
                            if (_19125 <= 0.0)
                            {
                                _19252 = _18545;
                                _19251 = _18542;
                                break;
                            }
                            bool _5482 = !_5445;
                            bool _5488;
                            if (_5482)
                            {
                                _5488 = _343._m19 != 0;
                            }
                            else
                            {
                                _5488 = _5482;
                            }
                            float _19238;
                            if (_5488)
                            {
                                float _19205;
                                do
                                {
                                    float3 _6123 = fast::normalize(float3(dot(_5434, _3780._m4), dot(_5434, _3780._m5), dot(_5434, _3780._m3)));
                                    float2 _6136 = ((_6123.xy / float2(fast::max(_6123.z, 0.100000001490116119384765625))) * _4408) * _4408;
                                    float _6142 = length(_6136) / exp2(_3797.y);
                                    float _6244 = fast::clamp((_6142 - 0.5) * 0.666666686534881591796875, 0.0, 1.0);
                                    if (_6244 <= 0.0)
                                    {
                                        _19205 = 1.0;
                                        break;
                                    }
                                    float3 _6251 = float3(_17358, 1.0);
                                    float4 _6253 = _992.sample(_992Smplr, _6251.xy, uint(rint(_6251.z)), level(_3797.y));
                                    float _6254 = _6253.w;
                                    float _6155 = 1.0 - _6254;
                                    float _6158 = _6244 * _6155;
                                    float _6175 = fast::clamp(ceil(((_6142 * _6158) * 2.0) * _343._m21), 1.0, 16.0 * _343._m21);
                                    float3 _6192 = float3((_6136 * _6158) * (float2(1.0) / float2(int3(_992.get_width(), _992.get_height(), _992.get_array_size()).xy)), _6155) / float3(_6175);
                                    float _19200;
                                    float3 _19203;
                                    _19203 = float3(_17358, _6254);
                                    _19200 = 0.0;
                                    int _19199 = 0;
                                    for (;;)
                                    {
                                        bool _6204 = _19199 < int(_6175);
                                        bool _6210;
                                        if (_6204)
                                        {
                                            _6210 = (_19200 * 32.0) < 1.0;
                                        }
                                        else
                                        {
                                            _6210 = _6204;
                                        }
                                        if (_6210)
                                        {
                                            float3 _6214 = _19203 + _6192;
                                            float3 _6261 = float3(_6214.xy, 1.0);
                                            _19203 = _6214;
                                            _19200 = fast::max(_19200, _992.sample(_992Smplr, _6261.xy, uint(rint(_6261.z)), level(_3797.y)).w - _6214.z);
                                            _19199++;
                                            continue;
                                        }
                                        else
                                        {
                                            break;
                                        }
                                    }
                                    _19205 = fast::clamp(1.0 - (_19200 * 32.0), 0.0, 1.0);
                                    break;
                                } while(false);
                                float _5495 = _19125 * _19205;
                                if (_5495 <= 0.0)
                                {
                                    _19252 = _18545;
                                    _19251 = _18542;
                                    break;
                                }
                                _19238 = _5495;
                            }
                            else
                            {
                                _19238 = _19125;
                            }
                            _19252 = _18545 + ((_5554 * _19067) * _19238);
                            _19251 = _18542 + (((_5554 * _19238) * _16716.xyz) * powr(fast::max(0.0, dot(fast::normalize(_5434 + _3785), _18527)), _18526.w));
                            break;
                        } while(false);
                    }
                    _18544 = _18545;
                    _18541 = _18542;
                }
                else
                {
                    _18544 = float3(0.0);
                    _18541 = float3(0.0);
                }
                float3 _18540;
                float3 _18543;
                _18543 = _18544;
                _18540 = _18541;
                spvUnsafeArray<uint4, 4> _5082;
                float3 _19472;
                float3 _19473;
                for (int _18531 = 0; _18531 < _3021._m0; _18543 = _19473, _18540 = _19472, _18531++)
                {
                    _5082[0] = _3028._m1[0u];
                    _5082[1] = _3028._m1[1u];
                    _5082[2] = _3028._m1[2u];
                    _5082[3] = _3028._m1[3u];
                    if ((_5082[_18531 >> 7][(_18531 >> 5) & 3] & (1u << uint(_18531 & 31))) != 0u)
                    {
                        float3 _19034;
                        float3 _19035;
                        do
                        {
                            float3 _6337 = _3021._m1[_18531]._m0.xyz - _3780._m0;
                            float _6346 = fast::clamp(1.0 - (length(_6337) / _3021._m1[_18531]._m0.w), 0.0, 1.0);
                            if (_6346 <= 0.0)
                            {
                                _19035 = _18543;
                                _19034 = _18540;
                                break;
                            }
                            float3 _6360 = fast::normalize(_343._m2 * float4(_6337, 0.0)).xyz;
                            bool _6371 = _1016._m14 != 0;
                            float _6375 = dot(_6360, _18527);
                            float _18850;
                            if ((((_1016._m7 & 112) != int(0u)) || ((_1016._m7 & 8) != int(0u))) || _6371)
                            {
                                _18850 = abs(_6375);
                            }
                            else
                            {
                                _18850 = fast::max(0.0, _6375);
                            }
                            if ((_6346 * _18850) <= 0.0)
                            {
                                _19035 = _18543;
                                _19034 = _18540;
                                break;
                            }
                            float3 _6467 = (_3021._m1[_18531]._m1.xyz * _3021._m1[_18531]._m1.w) * _343._m13;
                            float3 _6480 = powr(fast::max(mix(float3(dot(_6467, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _6467, float3(_343._m14)) * _6346, float3(0.0)), float3(2.2000000476837158203125));
                            float _18908;
                            do
                            {
                                if (_3021._m1[_18531]._m2.x < 0.0)
                                {
                                    _18908 = 1.0;
                                    break;
                                }
                                float2 _6543 = float2(int2(_2169.get_width(), _2169.get_height()));
                                float2 _6550 = _3021._m1[_18531]._m2 / _6543;
                                float3 _6560 = _3780._m0 - _3021._m1[_18531]._m0.xyz;
                                float _6572 = ((_3021._m1[_18531]._m0.w * 3.0) * (length(_6560) / _3021._m1[_18531]._m0.w)) * 0.004999999888241291046142578125;
                                float3 _6594 = (_3780._m0 + ((_3780._m1 * _6572) * (1.0 - fast::max(dot(_3780._m1, fast::normalize(-_6560)), 0.0)))) - _3021._m1[_18531]._m0.xyz;
                                float _6600 = length(_6594) / _3021._m1[_18531]._m0.w;
                                float3 _6731 = abs(_6594);
                                float _6733 = _6731.x;
                                float _6735 = _6731.y;
                                bool _6736 = _6733 >= _6735;
                                bool _6744;
                                if (_6736)
                                {
                                    _6744 = _6733 >= _6731.z;
                                }
                                else
                                {
                                    _6744 = _6736;
                                }
                                int _18853;
                                if (_6744)
                                {
                                    _18853 = (_6594.x > 0.0) ? 0 : 1;
                                }
                                else
                                {
                                    bool _6770 = _6735 >= _6733;
                                    bool _6778;
                                    if (_6770)
                                    {
                                        _6778 = _6735 >= _6731.z;
                                    }
                                    else
                                    {
                                        _6778 = _6770;
                                    }
                                    int _18855;
                                    if (_6778)
                                    {
                                        _18855 = (_6594.y > 0.0) ? 2 : 3;
                                    }
                                    else
                                    {
                                        _18855 = (_6594.z > 0.0) ? 4 : 5;
                                    }
                                    _18853 = _18855;
                                }
                                float3 _18858;
                                float3 _18863;
                                if (_18853 == 0)
                                {
                                    _18863 = float3(0.0, -1.0, 0.0);
                                    _18858 = float3(0.0, 0.0, -1.0);
                                }
                                else
                                {
                                    float3 _18859;
                                    float3 _18864;
                                    if (_18853 == 1)
                                    {
                                        _18864 = float3(0.0, -1.0, 0.0);
                                        _18859 = float3(0.0, 0.0, 1.0);
                                    }
                                    else
                                    {
                                        float3 _18860;
                                        float3 _18865;
                                        if (_18853 == 2)
                                        {
                                            _18865 = float3(0.0, 0.0, 1.0);
                                            _18860 = float3(1.0, 0.0, 0.0);
                                        }
                                        else
                                        {
                                            bool _6842 = _18853 == 3;
                                            float3 _18861;
                                            if (_6842)
                                            {
                                                _18861 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                _18861 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_18853 == 4));
                                            }
                                            _18865 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_6842));
                                            _18860 = _18861;
                                        }
                                        _18864 = _18865;
                                        _18859 = _18860;
                                    }
                                    _18863 = _18864;
                                    _18858 = _18859;
                                }
                                float2 _6612 = float2(0.5) / _6543;
                                float2 _6615 = _6550 + _6612;
                                float2 _6621 = (_6550 + float2(0.03125)) - _6612;
                                float _6628 = _6346 * fast::clamp(1.0 - (_3790 * 0.00048828125), 0.0, 1.0);
                                int _18868;
                                if (_6628 > 0.300000011920928955078125)
                                {
                                    _18868 = 1;
                                }
                                else
                                {
                                    _18868 = (_6628 > 0.100000001490116119384765625) ? 2 : 4;
                                }
                                int _6641 = max(1, (_343._m18 / _18868));
                                float _18870;
                                _18870 = 0.0;
                                float _6715;
                                for (int _18869 = 0; _18869 < _6641; _18870 = _6715, _18869++)
                                {
                                    float3 _6687 = _6594 + (((_18858 * ((_4801 * _2436[_18869].x) - (_4799 * _2436[_18869].y))) - (_18863 * ((_4799 * _2436[_18869].x) + (_4801 * _2436[_18869].y)))) * _6572);
                                    float3 _6859 = abs(_6687);
                                    float _6861 = _6859.x;
                                    float _6863 = _6859.y;
                                    bool _6864 = _6861 >= _6863;
                                    bool _6872;
                                    if (_6864)
                                    {
                                        _6872 = _6861 >= _6859.z;
                                    }
                                    else
                                    {
                                        _6872 = _6864;
                                    }
                                    float _18871;
                                    float _18876;
                                    float _18881;
                                    int _18886;
                                    if (_6872)
                                    {
                                        bool _6878 = _6687.x > 0.0;
                                        float _18872;
                                        if (_6878)
                                        {
                                            _18872 = -_6687.z;
                                        }
                                        else
                                        {
                                            _18872 = _6687.z;
                                        }
                                        _18886 = _6878 ? 0 : 1;
                                        _18881 = _6861;
                                        _18876 = -_6687.y;
                                        _18871 = _18872;
                                    }
                                    else
                                    {
                                        bool _6898 = _6863 >= _6861;
                                        bool _6906;
                                        if (_6898)
                                        {
                                            _6906 = _6863 >= _6859.z;
                                        }
                                        else
                                        {
                                            _6906 = _6898;
                                        }
                                        float _18873;
                                        float _18878;
                                        float _18883;
                                        int _18888;
                                        if (_6906)
                                        {
                                            bool _6912 = _6687.y > 0.0;
                                            float _18879;
                                            if (_6912)
                                            {
                                                _18879 = _6687.z;
                                            }
                                            else
                                            {
                                                _18879 = -_6687.z;
                                            }
                                            _18888 = _6912 ? 2 : 3;
                                            _18883 = _6863;
                                            _18878 = _18879;
                                            _18873 = _6687.x;
                                        }
                                        else
                                        {
                                            bool _6930 = _6687.z > 0.0;
                                            float _18875;
                                            if (_6930)
                                            {
                                                _18875 = _6687.x;
                                            }
                                            else
                                            {
                                                _18875 = -_6687.x;
                                            }
                                            _18888 = _6930 ? 4 : 5;
                                            _18883 = _6859.z;
                                            _18878 = -_6687.y;
                                            _18873 = _18875;
                                        }
                                        _18886 = _18888;
                                        _18881 = _18883;
                                        _18876 = _18878;
                                        _18871 = _18873;
                                    }
                                    float2 _6955 = (float2(_18871, _18876) / float2(2.0 * _18881)) + float2(0.5);
                                    _6955.y = 1.0 - _6955.y;
                                    float3 _6711 = float3(fast::clamp(_6550 + (_6955 * float2(0.03125)), _6615, _6621), _6600);
                                    float _18891;
                                    do
                                    {
                                        if (_18886 == 0)
                                        {
                                            _18891 = _2169.sample_compare(_2169Smplr, _6711.xy, _6600);
                                            break;
                                        }
                                        else
                                        {
                                            if (_18886 == 1)
                                            {
                                                _18891 = _2180.sample_compare(_2180Smplr, _6711.xy, _6600);
                                                break;
                                            }
                                            else
                                            {
                                                if (_18886 == 2)
                                                {
                                                    _18891 = _2191.sample_compare(_2191Smplr, _6711.xy, _6600);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_18886 == 3)
                                                    {
                                                        _18891 = _2202.sample_compare(_2202Smplr, _6711.xy, _6600);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_18886 == 4)
                                                        {
                                                            _18891 = _2213.sample_compare(_2213Smplr, _6711.xy, _6600);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            _18891 = _2220.sample_compare(_2220Smplr, _6711.xy, _6600);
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
                                    _6715 = _18870 + _18891;
                                }
                                _18908 = _18870 / float(_6641);
                                break;
                            } while(false);
                            if (_18908 <= 0.0)
                            {
                                _19035 = _18543;
                                _19034 = _18540;
                                break;
                            }
                            bool _6408 = !_6371;
                            bool _6414;
                            if (_6408)
                            {
                                _6414 = _343._m19 != 0;
                            }
                            else
                            {
                                _6414 = _6408;
                            }
                            float _19021;
                            if (_6414)
                            {
                                float _18988;
                                do
                                {
                                    float3 _7049 = fast::normalize(float3(dot(_6360, _3780._m4), dot(_6360, _3780._m5), dot(_6360, _3780._m3)));
                                    float2 _7062 = ((_7049.xy / float2(fast::max(_7049.z, 0.100000001490116119384765625))) * _4408) * _4408;
                                    float _7068 = length(_7062) / exp2(_3797.y);
                                    float _7170 = fast::clamp((_7068 - 0.5) * 0.666666686534881591796875, 0.0, 1.0);
                                    if (_7170 <= 0.0)
                                    {
                                        _18988 = 1.0;
                                        break;
                                    }
                                    float3 _7177 = float3(_17358, 1.0);
                                    float4 _7179 = _992.sample(_992Smplr, _7177.xy, uint(rint(_7177.z)), level(_3797.y));
                                    float _7180 = _7179.w;
                                    float _7081 = 1.0 - _7180;
                                    float _7084 = _7170 * _7081;
                                    float _7101 = fast::clamp(ceil(((_7068 * _7084) * 2.0) * _343._m21), 1.0, 16.0 * _343._m21);
                                    float3 _7118 = float3((_7062 * _7084) * (float2(1.0) / float2(int3(_992.get_width(), _992.get_height(), _992.get_array_size()).xy)), _7081) / float3(_7101);
                                    float _18983;
                                    float3 _18986;
                                    _18986 = float3(_17358, _7180);
                                    _18983 = 0.0;
                                    int _18982 = 0;
                                    for (;;)
                                    {
                                        bool _7130 = _18982 < int(_7101);
                                        bool _7136;
                                        if (_7130)
                                        {
                                            _7136 = (_18983 * 32.0) < 1.0;
                                        }
                                        else
                                        {
                                            _7136 = _7130;
                                        }
                                        if (_7136)
                                        {
                                            float3 _7140 = _18986 + _7118;
                                            float3 _7187 = float3(_7140.xy, 1.0);
                                            _18986 = _7140;
                                            _18983 = fast::max(_18983, _992.sample(_992Smplr, _7187.xy, uint(rint(_7187.z)), level(_3797.y)).w - _7140.z);
                                            _18982++;
                                            continue;
                                        }
                                        else
                                        {
                                            break;
                                        }
                                    }
                                    _18988 = fast::clamp(1.0 - (_18983 * 32.0), 0.0, 1.0);
                                    break;
                                } while(false);
                                float _6421 = _18908 * _18988;
                                if (_6421 <= 0.0)
                                {
                                    _19035 = _18543;
                                    _19034 = _18540;
                                    break;
                                }
                                _19021 = _6421;
                            }
                            else
                            {
                                _19021 = _18908;
                            }
                            _19035 = _18543 + ((_6480 * _18850) * _19021);
                            _19034 = _18540 + (((_6480 * _19021) * _16716.xyz) * powr(fast::max(0.0, dot(fast::normalize(_6360 + _3785), _18527)), _18526.w));
                            break;
                        } while(false);
                        _19473 = _19035;
                        _19472 = _19034;
                    }
                    else
                    {
                        _19473 = _18543;
                        _19472 = _18540;
                    }
                }
                float3 _18594;
                do
                {
                    float4 _7310 = _1418.sample(_1418Smplr, _3780._m7);
                    float3 _7318 = ((_7310.xyz * 2.0) - float3(1.0)) * _343._m15;
                    float _7236 = length(_7318);
                    if (_7236 == 0.0)
                    {
                        _18594 = _18543;
                        break;
                    }
                    float _7262 = _7236 * ((dot(_3780._m3, fast::normalize(float3x3(_343._m2[0].xyz, _343._m2[1].xyz, _343._m2[2].xyz) * _7318)) < (-0.25)) ? 0.25 : 1.0);
                    if (_7262 == 0.0)
                    {
                        _18594 = _18543;
                        break;
                    }
                    float3 _7278 = (_3780._m0 * 0.0500000007450580596923828125) + float3(float(_343._m11) * 0.0005000000237487256526947021484375);
                    float3 _7333 = floor(_7278);
                    float3 _7336 = _7278 - _7333;
                    float3 _7344 = (_7336 * _7336) * (float3(3.0) - (_7336 * 2.0));
                    float3 _7418 = fract(_7333 * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _7427 = _7418 + float3(dot(_7418, _7418.yxz + float3(19.1900005340576171875)));
                    float _7429 = _7427.x;
                    float _7431 = _7427.y;
                    float _7434 = _7427.z;
                    float3 _7461 = fract((_7333 + float3(1.0, 0.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _7470 = _7461 + float3(dot(_7461, _7461.yxz + float3(19.1900005340576171875)));
                    float _7472 = _7470.x;
                    float _7474 = _7470.y;
                    float _7477 = _7470.z;
                    float _7358 = _7344.x;
                    float3 _7504 = fract((_7333 + float3(0.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _7513 = _7504 + float3(dot(_7504, _7504.yxz + float3(19.1900005340576171875)));
                    float _7515 = _7513.x;
                    float _7517 = _7513.y;
                    float _7520 = _7513.z;
                    float3 _7547 = fract((_7333 + float3(1.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _7556 = _7547 + float3(dot(_7547, _7547.yxz + float3(19.1900005340576171875)));
                    float _7558 = _7556.x;
                    float _7560 = _7556.y;
                    float _7563 = _7556.z;
                    float _7376 = _7344.z;
                    float3 _7590 = fract((_7333 + float3(0.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _7599 = _7590 + float3(dot(_7590, _7590.yxz + float3(19.1900005340576171875)));
                    float _7601 = _7599.x;
                    float _7603 = _7599.y;
                    float _7606 = _7599.z;
                    float3 _7633 = fract((_7333 + float3(1.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _7642 = _7633 + float3(dot(_7633, _7633.yxz + float3(19.1900005340576171875)));
                    float _7644 = _7642.x;
                    float _7646 = _7642.y;
                    float _7649 = _7642.z;
                    float3 _7676 = fract((_7333 + float3(0.0, 1.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _7685 = _7676 + float3(dot(_7676, _7676.yxz + float3(19.1900005340576171875)));
                    float _7687 = _7685.x;
                    float _7689 = _7685.y;
                    float _7692 = _7685.z;
                    float3 _7719 = fract((_7333 + float3(1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _7728 = _7719 + float3(dot(_7719, _7719.yxz + float3(19.1900005340576171875)));
                    float _7730 = _7728.x;
                    float _7732 = _7728.y;
                    float _7735 = _7728.z;
                    float _7413 = mix(mix(mix(dot(_7336, float3(-1.0) + (fract(float3((_7429 + _7431) * _7434, (_7429 + _7434) * _7431, (_7431 + _7434) * _7429)) * 2.0)), dot(_7336 - float3(1.0, 0.0, 0.0), float3(-1.0) + (fract(float3((_7472 + _7474) * _7477, (_7472 + _7477) * _7474, (_7474 + _7477) * _7472)) * 2.0)), _7358), mix(dot(_7336 - float3(0.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_7515 + _7517) * _7520, (_7515 + _7520) * _7517, (_7517 + _7520) * _7515)) * 2.0)), dot(_7336 - float3(1.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_7558 + _7560) * _7563, (_7558 + _7563) * _7560, (_7560 + _7563) * _7558)) * 2.0)), _7358), _7376), mix(mix(dot(_7336 - float3(0.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_7601 + _7603) * _7606, (_7601 + _7606) * _7603, (_7603 + _7606) * _7601)) * 2.0)), dot(_7336 - float3(1.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_7644 + _7646) * _7649, (_7644 + _7649) * _7646, (_7646 + _7649) * _7644)) * 2.0)), _7358), mix(dot(_7336 - float3(0.0, 1.0, 1.0), float3(-1.0) + (fract(float3((_7687 + _7689) * _7692, (_7687 + _7692) * _7689, (_7689 + _7692) * _7687)) * 2.0)), dot(_7336 - float3(1.0), float3(-1.0) + (fract(float3((_7730 + _7732) * _7735, (_7730 + _7735) * _7732, (_7732 + _7735) * _7730)) * 2.0)), _7358), _7376), _7344.y);
                    _18594 = _18543 + fast::max(float3(0.0), ((_5238 + _18543) * _7262) * fast::clamp(powr(1.019999980926513671875 - abs(_7413), 5.0), 0.0, 1.0));
                    break;
                } while(false);
                bool _7785 = (_1016._m7 & 112) != int(0u);
                bool _7789 = (_1016._m7 & 8) != int(0u);
                bool _7792 = _1016._m14 != 0;
                float _7930 = 1.0 - fast::clamp(_4785 * 0.001953125, 0.0, 1.0);
                float3 _18596;
                float3 _18597;
                _18597 = _18594;
                _18596 = _18540;
                float3 _19486;
                float3 _19487;
                float _19642;
                float _18725;
                for (int _18595 = 0; _18595 < _343._m27; _18725 = _19642, _18597 = _19487, _18596 = _19486, _18595++)
                {
                    float3 _7814 = fast::normalize(_343._m2 * float4(_343._m29[_18595]._m0.xyz, 0.0)).xyz;
                    float _7818 = dot(_7814, _18527);
                    float _18693;
                    if ((_7785 || _7789) || _7792)
                    {
                        _18693 = abs(_7818);
                    }
                    else
                    {
                        _18693 = fast::max(0.0, _7818);
                    }
                    if (_18693 <= 0.0)
                    {
                        _19642 = _18725;
                        _19487 = _18597;
                        _19486 = _18596;
                        continue;
                    }
                    float _18742;
                    if (_343._m29[_18595]._m5 > 0.0)
                    {
                        float _7974 = mix(1.0, _1611.sample(_1611Smplr, (((_3780._m0.xy + (_343._m41.xy * (_343._m41.z - _3780._m0.z))) - _343._m40.xy) * _343._m40.zw), level(0.0)).x, _343._m29[_18595]._m5 * fast::clamp(1.0 - ((_3780._m0.z - _343._m41.z) * _343._m41.w), 0.0, 1.0));
                        if (_7974 <= 0.0)
                        {
                            _19642 = _18725;
                            _19487 = _18597;
                            _19486 = _18596;
                            continue;
                        }
                        _18742 = _7974;
                    }
                    else
                    {
                        _18742 = 1.0;
                    }
                    float _18720;
                    do
                    {
                        if (_343._m29[_18595]._m3 == 0)
                        {
                            _18720 = 1.0;
                            break;
                        }
                        float2 _8026 = float2(1.0) / float2(int3(_1727.get_width(), _1727.get_height(), _1727.get_array_size()).xy);
                        bool _18712;
                        float _18721;
                        int _18696 = 0;
                        for (;;)
                        {
                            if (_18696 < _343._m29[_18595]._m3)
                            {
                                int _8109 = _18696 / 4;
                                int _8111 = spvSMod(_18696, 4);
                                float4 _8127 = _343._m29[_18595]._m7[_18696] * float4(_3780._m0 + (_5184 * _343._m29[_18595]._m2[_8109][_8111]), 1.0);
                                float _8130 = _8127.x * 0.5;
                                float _8131 = _8130 + 0.5;
                                float _8134 = _8127.y * 0.5;
                                float _8135 = 0.5 - _8134;
                                float _8137 = _8127.z;
                                float3 _8138 = float3(_8131, _8135, _8137);
                                float _8154 = _8026.x * 2.0;
                                float _8155 = fast::min(fast::min(_8131, _8135), fast::min(0.5 - _8130, _8134 + 0.5)) - _8154;
                                if ((isunordered(_8155, 0.0) || _8155 < 0.0))
                                {
                                    _18696++;
                                    continue;
                                }
                                float _8203 = float(_343._m29[_18595]._m4 + _18696);
                                int _18697;
                                float _18698;
                                _18698 = 0.0;
                                _18697 = -1;
                                float _18719;
                                for (; _18697 <= 1; _18698 = _18719, _18697++)
                                {
                                    _18719 = _18698;
                                    for (int _18717 = -1; _18717 <= 1; )
                                    {
                                        float4 _8230 = float4(_8138.xy + (float2(float(_18697), float(_18717)) * _8026), _8203, _8137);
                                        _18719 += _1727.sample_compare(_1727Smplr, _8230.xy, uint(rint(_8230.z)), _8137);
                                        _18717++;
                                        continue;
                                    }
                                }
                                float _8244 = _18698 * 0.111111111938953399658203125;
                                int _8175 = _18696 + 1;
                                bool _8181 = _343._m29[_18595]._m6 > 0.0;
                                float _18699;
                                if ((_8175 == _343._m29[_18595]._m3) && _8181)
                                {
                                    _18699 = mix(1.0, _8244, fast::clamp(_8155 / _343._m29[_18595]._m6, 0.0, 1.0));
                                }
                                else
                                {
                                    _18699 = _8244;
                                }
                                float _8051 = _8155 * 10.0;
                                bool _8053 = _8051 < 1.0;
                                bool _8060;
                                if (_8053)
                                {
                                    _8060 = _8175 < _343._m29[_18595]._m3;
                                }
                                else
                                {
                                    _8060 = _8053;
                                }
                                float _18709;
                                if (_8060)
                                {
                                    float4 _8269 = _343._m29[_18595]._m7[_8175] * float4(_3780._m0 + (_5184 * _343._m29[_18595]._m2[_8175 / 4][spvSMod(_8175, 4)]), 1.0);
                                    float _8272 = _8269.x * 0.5;
                                    float _8273 = _8272 + 0.5;
                                    float _8276 = _8269.y * 0.5;
                                    float _8277 = 0.5 - _8276;
                                    float _8279 = _8269.z;
                                    float3 _8280 = float3(_8273, _8277, _8279);
                                    float _8297 = fast::min(fast::min(_8273, _8277), fast::min(0.5 - _8272, _8276 + 0.5)) - _8154;
                                    float _18710;
                                    if (_8297 >= 0.0)
                                    {
                                        float _8345 = float(_343._m29[_18595]._m4 + _8175);
                                        int _18704;
                                        float _18705;
                                        _18705 = 0.0;
                                        _18704 = -1;
                                        float _18716;
                                        for (; _18704 <= 1; _18705 = _18716, _18704++)
                                        {
                                            _18716 = _18705;
                                            for (int _18714 = -1; _18714 <= 1; )
                                            {
                                                float4 _8372 = float4(_8280.xy + (float2(float(_18704), float(_18714)) * _8026), _8345, _8279);
                                                _18716 += _1727.sample_compare(_1727Smplr, _8372.xy, uint(rint(_8372.z)), _8279);
                                                _18714++;
                                                continue;
                                            }
                                        }
                                        float _8386 = _18705 * 0.111111111938953399658203125;
                                        float _18706;
                                        if (((_18696 + 2) == _343._m29[_18595]._m3) && _8181)
                                        {
                                            _18706 = mix(1.0, _8386, fast::clamp(_8297 / _343._m29[_18595]._m6, 0.0, 1.0));
                                        }
                                        else
                                        {
                                            _18706 = _8386;
                                        }
                                        _18710 = mix(_18706, _18699, _8051);
                                    }
                                    else
                                    {
                                        float _18711;
                                        if (_8181)
                                        {
                                            _18711 = mix(1.0, _18699, _8051);
                                        }
                                        else
                                        {
                                            _18711 = _18699;
                                        }
                                        _18710 = _18711;
                                    }
                                    _18709 = _18710;
                                }
                                else
                                {
                                    _18709 = _18699;
                                }
                                _18721 = _18709;
                                _18712 = true;
                                break;
                            }
                            else
                            {
                                _18721 = _18725;
                                _18712 = false;
                                break;
                            }
                        }
                        if (_18712)
                        {
                            _18720 = _18721;
                            break;
                        }
                        _18720 = 1.0;
                        break;
                    } while(false);
                    float _7860 = _18742 * _18720;
                    if (_7860 <= 0.0)
                    {
                        _19642 = _18720;
                        _19487 = _18597;
                        _19486 = _18596;
                        continue;
                    }
                    bool _7866 = !_7792;
                    bool _7872;
                    if (_7866)
                    {
                        _7872 = _343._m19 != 0;
                    }
                    else
                    {
                        _7872 = _7866;
                    }
                    bool _7878;
                    if (_7872)
                    {
                        _7878 = _4408 != 0.0;
                    }
                    else
                    {
                        _7878 = _7872;
                    }
                    float _18840;
                    if (_7878 && (_7930 > 0.0))
                    {
                        float _18795;
                        do
                        {
                            float3 _8424 = fast::normalize(float3(dot(_7814, _3780._m4), dot(_7814, _3780._m5), dot(_7814, _3780._m3)));
                            float2 _8437 = ((_8424.xy / float2(fast::max(_8424.z, 0.100000001490116119384765625))) * _4408) * _4408;
                            float _8443 = length(_8437) / exp2(_3797.y);
                            float _8545 = fast::clamp((_8443 - 0.5) * 0.666666686534881591796875, 0.0, 1.0);
                            if (_8545 <= 0.0)
                            {
                                _18795 = 1.0;
                                break;
                            }
                            float3 _8552 = float3(_17358, 1.0);
                            float4 _8554 = _992.sample(_992Smplr, _8552.xy, uint(rint(_8552.z)), level(_3797.y));
                            float _8555 = _8554.w;
                            float _8456 = 1.0 - _8555;
                            float _8459 = _8545 * _8456;
                            float _8476 = fast::clamp(ceil(((_8443 * _8459) * 2.0) * _343._m21), 1.0, 16.0 * _343._m21);
                            float3 _8493 = float3((_8437 * _8459) * (float2(1.0) / float2(int3(_992.get_width(), _992.get_height(), _992.get_array_size()).xy)), _8456) / float3(_8476);
                            float _18790;
                            float3 _18793;
                            _18793 = float3(_17358, _8555);
                            _18790 = 0.0;
                            int _18789 = 0;
                            for (;;)
                            {
                                bool _8505 = _18789 < int(_8476);
                                bool _8511;
                                if (_8505)
                                {
                                    _8511 = (_18790 * 32.0) < 1.0;
                                }
                                else
                                {
                                    _8511 = _8505;
                                }
                                if (_8511)
                                {
                                    float3 _8515 = _18793 + _8493;
                                    float3 _8562 = float3(_8515.xy, 1.0);
                                    _18793 = _8515;
                                    _18790 = fast::max(_18790, _992.sample(_992Smplr, _8562.xy, uint(rint(_8562.z)), level(_3797.y)).w - _8515.z);
                                    _18789++;
                                    continue;
                                }
                                else
                                {
                                    break;
                                }
                            }
                            _18795 = fast::clamp(1.0 - (_18790 * 32.0), 0.0, 1.0);
                            break;
                        } while(false);
                        float _7890 = _7860 * mix(1.0, _18795, _7930);
                        if (_7890 <= 0.0)
                        {
                            _19642 = _18720;
                            _19487 = _18597;
                            _19486 = _18596;
                            continue;
                        }
                        _18840 = _7890;
                    }
                    else
                    {
                        _18840 = _7860;
                    }
                    float3 _8585 = (_343._m29[_18595]._m1.xyz * _343._m29[_18595]._m1.w) * _343._m13;
                    float3 _8598 = powr(fast::max(mix(float3(dot(_8585, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _8585, float3(_343._m14)), float3(0.0)), float3(2.2000000476837158203125));
                    _19642 = _18720;
                    _19487 = _18597 + ((_8598 * _18693) * _18840);
                    _19486 = _18596 + (((_8598 * _18840) * _16716.xyz) * powr(fast::max(0.0, dot(fast::normalize(_7814 + _3785), _18527)), _18526.w));
                }
                _18604 = _18596;
                _18599 = _18597;
                _18598 = _5238;
            }
            else
            {
                _18604 = float3(0.0);
                _18599 = float3(0.0);
                _18598 = float3(0.0);
            }
            float3 _18613;
            float3 _18614;
            float3 _18615;
            if (_4787 > 0.0)
            {
                float3 _4825 = float3(_4787);
                bool _8650;
                if (_3719)
                {
                    _8650 = (_1016._m7 & 120) == 0;
                }
                else
                {
                    _8650 = _3719;
                }
                float3 _8653 = fast::normalize(_3780._m1);
                float3 _18601;
                _18601 = float3(0.0);
                float3 _19488;
                for (int _18600 = 0; _18600 < _343._m27; _18601 = _19488, _18600++)
                {
                    float _8666 = dot(_343._m29[_18600]._m0.xyz, _8653);
                    float _18671;
                    if (_8650)
                    {
                        _18671 = fast::max(0.0, _8666);
                    }
                    else
                    {
                        _18671 = abs(_8666);
                    }
                    if (_18671 <= 0.0)
                    {
                        _19488 = _18601;
                        continue;
                    }
                    float _18673;
                    if (_343._m29[_18600]._m5 > 0.0)
                    {
                        _18673 = mix(1.0, _1611.sample(_1611Smplr, (((_3780._m0.xy + (_343._m41.xy * (_343._m41.z - _3780._m0.z))) - _343._m40.xy) * _343._m40.zw), level(0.0)).x, _343._m29[_18600]._m5 * fast::clamp(1.0 - ((_3780._m0.z - _343._m41.z) * _343._m41.w), 0.0, 1.0));
                    }
                    else
                    {
                        _18673 = 1.0;
                    }
                    float _18686;
                    if (_18673 > 0.0)
                    {
                        float _18676;
                        do
                        {
                            int _8782 = _343._m29[_18600]._m3 - 1;
                            if (_8782 < 0)
                            {
                                _18676 = 1.0;
                                break;
                            }
                            float4 _8863 = _343._m29[_18600]._m7[_8782] * float4(_3780._m0 + (_8653 * _343._m29[_18600]._m2[_8782 / 4][spvSMod(_8782, 4)]), 1.0);
                            float _8866 = _8863.x * 0.5;
                            float _8867 = _8866 + 0.5;
                            float _8870 = _8863.y * 0.5;
                            float _8871 = 0.5 - _8870;
                            float _8873 = _8863.z;
                            float _8891 = fast::min(fast::min(_8867, _8871), fast::min(0.5 - _8866, _8870 + 0.5)) - ((float2(1.0) / float2(int3(_1727.get_width(), _1727.get_height(), _1727.get_array_size()).xy)).x * 2.0);
                            if ((isunordered(_8891, 0.0) || _8891 < 0.0))
                            {
                                _18676 = 1.0;
                                break;
                            }
                            float4 _8818 = float4(_8867, _8871, float(_343._m29[_18600]._m4 + _8782), _8873);
                            float _8820 = _1727.sample_compare(_1727Smplr, _8818.xy, uint(rint(_8818.z)), _8873);
                            float _18675;
                            if (_343._m29[_18600]._m6 > 0.0)
                            {
                                _18675 = mix(1.0, _8820, fast::clamp(_8891 / _343._m29[_18600]._m6, 0.0, 1.0));
                            }
                            else
                            {
                                _18675 = _8820;
                            }
                            _18676 = _18675;
                            break;
                        } while(false);
                        _18686 = _18673 * _18676;
                    }
                    else
                    {
                        _18686 = _18673;
                    }
                    float3 _8913 = (_343._m29[_18600]._m1.xyz * _343._m29[_18600]._m1.w) * _343._m13;
                    _19488 = _18601 + ((powr(fast::max(mix(float3(dot(_8913, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _8913, float3(_343._m14)), float3(0.0)), float3(2.2000000476837158203125)) * _18671) * _18686);
                }
                _18615 = mix(_18598, _3780._m9, _4825);
                _18614 = mix(_18599, _3780._m10 + _18601, _4825);
                _18613 = _18604 * (1.0 - _4787);
            }
            else
            {
                _18615 = _18598;
                _18614 = _18599;
                _18613 = _18604;
            }
            float4 _3855 = out.m_3714;
            float3 _8947 = powr(fast::max((powr(fast::max(_3855.xyz, float3(0.0)), float3(2.2000000476837158203125)) * (_18615 + _18614)) + _18613, float3(0.0)), float3(0.4545454680919647216796875));
            out.m_3714.x = _8947.x;
            out.m_3714.y = _8947.y;
            out.m_3714.z = _8947.z;
            float _8955 = _343._m6.w * _343._m34;
            float3 _9029 = transpose(float3x3(_343._m2[0].xyz, _343._m2[1].xyz, _343._m2[2].xyz)) * _343._m2[3].xyz;
            float3 _9030 = -_9029;
            float _8982 = _9030.z;
            float _8986 = fast::min(_8982, _3780._m0.z);
            float _8990 = fast::max(_8982, _3780._m0.z);
            float _8993 = _8990 - _8986;
            float _18662;
            if (_8993 > 1.0)
            {
                _18662 = ((fast::min(_8990, _343._m35) - fast::min(_8986, _343._m35)) + (_343._m37 * (exp((-fast::max(fast::max(_8986, _343._m35) - _343._m35, 0.0)) / _343._m37) - exp((-fast::max(fast::max(_8990, _343._m35) - _343._m35, 0.0)) / _343._m37)))) / _8993;
            }
            else
            {
                _18662 = exp((-fast::max((0.5 * (_8986 + _8990)) - _343._m35, 0.0)) / _343._m37);
            }
            float4 _3876 = out.m_3714;
            float3 _3883 = mix(_3876.xyz, _343._m6.xyz, float3(_8955 * smoothstep(_343._m7.x, fast::max(_343._m7.y, _343._m7.x + 1.0), _3790 * mix(_18662, 1.0, _343._m36))));
            out.m_3714.x = _3883.x;
            out.m_3714.y = _3883.y;
            out.m_3714.z = _3883.z;
            float _18667;
            do
            {
                if (_343._m6.w <= 0.0)
                {
                    _18667 = 0.0;
                    break;
                }
                float _18663;
                do
                {
                    if (_343._m28.y <= 0.0)
                    {
                        _18663 = 0.0;
                        break;
                    }
                    _18663 = smoothstep(_343._m28.x, fast::max(_343._m28.y, _343._m28.x + 1.0), distance(_9030, _3780._m0));
                    break;
                } while(false);
                float _18666;
                do
                {
                    if (_343._m7.w <= 0.0)
                    {
                        _18666 = 0.0;
                        break;
                    }
                    float _18665;
                    _18665 = 0.0;
                    for (int _18664 = 0; _18664 < 16; )
                    {
                        float2 _9197 = mix(_9030.xy, _3780._m0.xy, float2((float(_18664) + 0.5) * 0.0625));
                        float2 _9208 = fast::min(_9197 - _343._m8.xy, _343._m8.zw - _9197);
                        _18665 += (1.0 - smoothstep(0.0, _343._m7.w, fast::min(_9208.x, _9208.y)));
                        _18664++;
                        continue;
                    }
                    _18666 = 1.0 - exp(-(((_18665 * 0.375) * distance(_9030.xy, _3780._m0.xy)) / _343._m7.w));
                    break;
                } while(false);
                _18667 = _343._m6.w * fast::max(_18663, _18666);
                break;
            } while(false);
            if (_18667 > 0.0)
            {
                float4 _3899 = out.m_3714;
                float3 _9248 = fast::normalize(_3780._m0 + _9029);
                float4 _9282 = _915.sample(_915Smplr, float3(-_9248.x, _9248.yz));
                float _9305 = fast::max(dot(_9248, _343._m31.xyz), 0.0);
                float _9309 = 1.0 - abs(_9248.z);
                float _18669;
                do
                {
                    if (_343._m7.z <= 0.0)
                    {
                        _18669 = 0.0;
                        break;
                    }
                    float3 _9364 = fast::normalize(_9248);
                    float _9366 = _9364.z;
                    float _18668;
                    if (_9366 > 0.0)
                    {
                        _18668 = fast::clamp((fast::max(_343._m35 - _8982, 0.0) + (_343._m37 * exp((-fast::max(fast::max(_8982, _343._m35) - _343._m35, 0.0)) / _343._m37))) / (_9366 * _343._m7.y), 0.0, 1.0);
                    }
                    else
                    {
                        _18668 = 1.0;
                    }
                    _18669 = (_8955 * (1.0 - smoothstep(0.0, _343._m7.z, _9366))) * mix(_18668, 1.0, _343._m36);
                    break;
                } while(false);
                float3 _3907 = mix(_3899.xyz, mix((_9282.xyz * _343._m30.xyz) + (_343._m33.xyz * ((((((_9305 * _9305) * _9305) * _9305) * _9309) * _9309) + (0.5 * powr(_9305, 64.0)))), _343._m6.xyz, float3(fast::max(_18669, _343._m6.w * _343._m30.w))), float3(_18667));
                out.m_3714.x = _3907.x;
                out.m_3714.y = _3907.y;
                out.m_3714.z = _3907.z;
            }
        }
        else
        {
            bool _3920 = (_1016._m14 & 6291456) != 0;
            bool _3926;
            if (_3920)
            {
                _3926 = _3028._m2 >= 0;
            }
            else
            {
                _3926 = _3920;
            }
            bool _3934;
            if (_3926)
            {
                _3934 = _3028._m3 != 0;
            }
            else
            {
                _3934 = _3926;
            }
            float2 _17361;
            if (_3926)
            {
                _17361 = gl_FragCoord.xy / float2(_343._m0.zw);
            }
            else
            {
                _17361 = _17358;
            }
            float2 _17368;
            if (_3934)
            {
                float2 _16966 = _17361;
                _16966.x = 1.0 - _17361.x;
                _17368 = _16966;
            }
            else
            {
                _17368 = _17361;
            }
            bool _3966;
            if (_3926)
            {
                _3966 = (_1016._m14 & 16384) == 16384;
            }
            else
            {
                _3966 = _3926;
            }
            float2 _17369;
            if (_3966)
            {
                float3 _3972 = fast::normalize(_3780._m3);
                float3 _9451 = float3(_17358, 1.0);
                float4 _9452 = _992.sample(_992Smplr, _9451.xy, uint(rint(_9451.z)));
                float2 _4004 = (fast::normalize(float3x3(_3780._m4, _3780._m5, _3972) * (((_9452.xyz * 2.0) - float3(1.0)) * float3(_1016._m9, _1016._m9, 1.0))) - _3972).xy * _1016._m23;
                float _4007 = -_4004.y;
                float2 _16969 = _4004;
                _16969.y = _4007;
                float2 _17365;
                if (_3934)
                {
                    _17365 = float2(-_4004.x, _4007);
                }
                else
                {
                    _17365 = _16969;
                }
                _17369 = _17368 + _17365;
            }
            else
            {
                _17369 = _17368;
            }
            float2 _17374;
            if ((_1016._m14 & 32768) == 32768)
            {
                float4 _4050 = _4037.sample(_4037Smplr, (select(_17369, _3780._m6, bool2(_3926)) + float2((float(_343._m11) * _1016._m6.x) * 0.00012500000593718141317367553710938)));
                float2 _4056 = (_4050.xy - float2(0.5)) * _1016._m6.y;
                float2 _17375;
                if (_3926)
                {
                    float2 _4063 = dfdx(_3780._m6);
                    float2 _4067 = dfdy(_3780._m6);
                    float _4070 = _4063.x;
                    float _4072 = _4067.y;
                    float _4075 = _4067.x;
                    float _4077 = _4063.y;
                    float _4079 = (_4070 * _4072) - (_4075 * _4077);
                    float2 _17376;
                    if (abs(_4079) > 9.9999999600419720025001879548654e-13)
                    {
                        float _4090 = _4056.x;
                        float _4095 = _4056.y;
                        float2 _4112 = float2((_4072 * _4090) - (_4075 * _4095), (_4070 * _4095) - (_4077 * _4090)) / float2(_4079);
                        float2 _17372;
                        if (_3934)
                        {
                            float2 _16987 = _4112;
                            _16987.x = -_4112.x;
                            _17372 = _16987;
                        }
                        else
                        {
                            _17372 = _4112;
                        }
                        _17376 = _17369 + (_17372 / float2(_343._m0.zw));
                    }
                    else
                    {
                        _17376 = _17369;
                    }
                    _17375 = _17376;
                }
                else
                {
                    _17375 = _17369 + _4056;
                }
                _17374 = _17375;
            }
            else
            {
                _17374 = _17369;
            }
            float4 _17380;
            if (_3926)
            {
                float3 _4142 = float3(_17374, float(_3028._m2));
                _17380 = float4(_3761.sample(_3761Smplr, _4142.xy, uint(rint(_4142.z))).xyz, 1.0);
            }
            else
            {
                float4 _17381;
                if ((_1016._m14 & 33554432) == 33554432)
                {
                    float3 _9522 = transpose(float3x3(_343._m2[0].xyz, _343._m2[1].xyz, _343._m2[2].xyz)) * _343._m2[3].xyz;
                    float3 _9523 = -_9522;
                    float3 _9478 = fast::normalize(_3780._m0 + _9522);
                    float3 _9483 = faceforward(fast::normalize(_3780._m1), _9478, _3780._m1);
                    float _9488 = fast::clamp(1.0 + dot(_9483, _9478), 0.0, 1.0);
                    float3 _9491 = reflect(_9478, _9483);
                    float4 _9539 = _915.sample(_915Smplr, float3(-_9491.x, _9491.yz));
                    float _9562 = fast::max(dot(_9491, _343._m31.xyz), 0.0);
                    float _9566 = 1.0 - abs(_9491.z);
                    float _17379;
                    do
                    {
                        if (_343._m7.z <= 0.0)
                        {
                            _17379 = 0.0;
                            break;
                        }
                        float3 _9621 = fast::normalize(_9491);
                        float _9623 = _9621.z;
                        float _17378;
                        if (_9623 > 0.0)
                        {
                            float _9627 = _9523.z;
                            _17378 = fast::clamp((fast::max(_343._m35 - _9627, 0.0) + (_343._m37 * exp((-fast::max(fast::max(_9627, _343._m35) - _343._m35, 0.0)) / _343._m37))) / (_9623 * _343._m7.y), 0.0, 1.0);
                        }
                        else
                        {
                            _17378 = 1.0;
                        }
                        _17379 = ((_343._m6.w * _343._m34) * (1.0 - smoothstep(0.0, _343._m7.z, _9623))) * mix(_17378, 1.0, _343._m36);
                        break;
                    } while(false);
                    float3 _9550 = mix((_9539.xyz * _343._m30.xyz) + (_343._m33.xyz * ((((((_9562 * _9562) * _9562) * _9562) * _9566) * _9566) + (0.5 * powr(_9562, 64.0)))), _343._m6.xyz, float3(fast::max(_17379, _343._m6.w * _343._m30.w)));
                    _17381 = float4(_9550, mix(0.07999999821186065673828125, 1.0, (((_9488 * _9488) * _9488) * _9488) * _9488));
                }
                else
                {
                    float4 _17377;
                    do
                    {
                        if ((_1016._m14 & 2048) == 2048)
                        {
                            _17377 = mix(_1149.sample(_1149Smplr, _17374), _1153.sample(_1153Smplr, _17374), float4(_1016._m21));
                            break;
                        }
                        _17377 = _1149.sample(_1149Smplr, _17374);
                        break;
                    } while(false);
                    _17381 = _17377;
                }
                _17380 = _17381;
            }
            float4 _4175 = _17380 * _3780._m8;
            float4 _17384;
            if (_343._m26 == 2)
            {
                float3 _17382;
                do
                {
                    int3 _9785 = clamp(int3(floor(((_3780._m0 - _343._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_343._m5._m3.xyz) - int3(1));
                    int _9812 = (((((_9785.z * int(_343._m5._m3.y)) + _9785.y) * int(_343._m5._m3.x)) + _9785.x) * 2) + 1;
                    if (_1344._m0[_9812] < 3)
                    {
                        _17382 = float3(0.0, 0.20000000298023223876953125, 1.0);
                        break;
                    }
                    else
                    {
                        if (_1344._m0[_9812] < 6)
                        {
                            _17382 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                            break;
                        }
                        else
                        {
                            if (_1344._m0[_9812] < 9)
                            {
                                _17382 = float3(1.0, 0.60000002384185791015625, 0.0);
                                break;
                            }
                        }
                    }
                    _17382 = float3(1.0, 0.100000001490116119384765625, 0.0);
                    break;
                } while(false);
                float3 _9734 = _17382 * (0.5 + dot(_4175.xyz, float3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625)));
                float4 _16999 = _4175;
                _16999.x = _9734.x;
                _16999.y = _9734.y;
                _16999.z = _9734.z;
                _17384 = _16999;
            }
            else
            {
                _17384 = _4175;
            }
            out.m_3714 = _17384;
            if ((_1016._m14 & 65536) == 65536)
            {
                float _9831 = _3790 - _343._m17;
                float _9833 = fast::clamp(_9831 * 0.0078125, 0.0, 1.0);
                float3 _17763;
                float3 _17764;
                float3 _17769;
                if (_9833 < 1.0)
                {
                    float4 _17691;
                    float3 _17692;
                    if ((_1016._m14 & 131072) == 131072)
                    {
                        _17692 = fast::normalize(_3780._m3);
                        _17691 = float4(_17384.xyz, powr(1.0 + _1016._m11, 4.0));
                    }
                    else
                    {
                        float3 _9965 = float3(_17358, 1.0);
                        float3 _9976 = float3(_1016._m9, _1016._m9, 1.0);
                        float3 _10000 = float3(_17358, 2.0);
                        float4 _10001 = _992.sample(_992Smplr, _10000.xy, uint(rint(_10000.z)));
                        float2 _10033;
                        _10033.x = _992.calculate_clamped_lod(_992Smplr, _17358);
                        _10033.y = _992.calculate_unclamped_lod(_992Smplr, _17358);
                        float _10055 = powr(1.0 + (_1016._m11 * _10001.w), 4.0);
                        _17692 = fast::normalize(float3x3(_3780._m4, _3780._m5, _3780._m3) * (((_992.sample(_992Smplr, _9965.xy, uint(rint(_9965.z))).xyz * 2.0) - float3(1.0)) * _9976));
                        _17691 = float4(_10001.xyz * _1016._m10, _10055 * fast::min(1.0 / (1.0 + (_10055 * ((1.0 / fast::clamp(length(((_992.sample(_992Smplr, _9965.xy, uint(rint(_9965.z)), level(0.0)).xyz * 2.0) - float3(1.0)) * _9976), 0.0, 1.0)) - 1.0))), 1.0 / (1.0 + (_10055 * ((1.0 / fast::clamp(length(((_992.sample(_992Smplr, _9965.xy, uint(rint(_9965.z)), level(fast::max(1.0, _10033.x))).xyz * 2.0) - float3(1.0)) * _9976), 0.0, 1.0)) - 1.0)))));
                    }
                    float3 _10107 = powr(fast::max(_17691.xyz, float3(0.0)), float3(2.2000000476837158203125));
                    float4 _17014;
                    _17014.x = _10107.x;
                    _17014.y = _10107.y;
                    _17014.z = _10107.z;
                    float _10115 = fract(sin(dot(_3780._m0, float3(12.98980045318603515625, 78.233001708984375, 45.16400146484375))) * 43758.546875) * 6.28318500518798828125;
                    float _9845 = sin(_10115);
                    float _9847 = cos(_10115);
                    float3 _10230 = fast::normalize(_3780._m1);
                    float _10251 = 0.5 * _10230.z;
                    float4 _10289 = _1433.sample(_1433Smplr, _3780._m7);
                    float4 _10296 = _1433.sample(_1433Smplr, _3780._m7);
                    float _10261 = fast::max(0.25, _10289.y) * (1.0 - (_10296.x * _343._m16));
                    float3 _17694;
                    _17694 = float3(0.0);
                    for (int _17693 = 0; _17693 < _343._m27; )
                    {
                        float3 _10349 = (_343._m29[_17693]._m1.xyz * _343._m29[_17693]._m1.w) * _343._m13;
                        _17694 += (powr(fast::max(mix(float3(dot(_10349, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _10349, float3(_343._m14)), float3(0.0)), float3(2.2000000476837158203125)) * fast::max(_343._m29[_17693]._m0.z, 0.0));
                        _17693++;
                        continue;
                    }
                    float3 _10284 = (powr(fast::max((powr(float3(2.0) + _915.sample(_915Smplr, _10230, level(6.0)).xyz, float3(2.0)) * float3(_343._m12)) * _10261, float3(0.0)), float3(2.2000000476837158203125)) * mix(0.5, 1.0, 0.5 + _10251)) + (((_17694 * float3(0.1500000059604644775390625, 0.1599999964237213134765625, 0.0900000035762786865234375)) * powr(fast::max(float3(_10261), float3(0.0)), float3(2.2000000476837158203125))) * (0.5 - _10251));
                    float3 _17706;
                    float3 _17709;
                    if (_343._m23 == 0)
                    {
                        int3 _10390 = clamp(int3(floor(((_3780._m0 - _343._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_343._m5._m3.xyz) - int3(1));
                        int _10411 = ((((_10390.z * int(_343._m5._m3.y)) + _10390.y) * int(_343._m5._m3.x)) + _10390.x) * 2;
                        int _10417 = _10411 + 1;
                        float3 _17707;
                        float3 _17710;
                        _17710 = float3(0.0);
                        _17707 = float3(0.0);
                        float3 _18452;
                        float3 _18453;
                        for (int _17695 = 0; _17695 < _1344._m0[_10417]; _17710 = _18453, _17707 = _18452, _17695++)
                        {
                            int _10160 = _1344._m0[_10411] + _17695;
                            do
                            {
                                float3 _10457 = _2991._m1[_1361._m0[_10160]]._m0.xyz - _3780._m0;
                                float _10466 = fast::clamp(1.0 - (length(_10457) / _2991._m1[_1361._m0[_10160]]._m0.w), 0.0, 1.0);
                                if (_10466 <= 0.0)
                                {
                                    _18453 = _17710;
                                    _18452 = _17707;
                                    break;
                                }
                                float3 _10480 = fast::normalize(_343._m2 * float4(_10457, 0.0)).xyz;
                                bool _10491 = _1016._m14 != 0;
                                float _10495 = dot(_10480, _17692);
                                float _18268;
                                if ((((_1016._m7 & 112) != int(0u)) || ((_1016._m7 & 8) != int(0u))) || _10491)
                                {
                                    _18268 = abs(_10495);
                                }
                                else
                                {
                                    _18268 = fast::max(0.0, _10495);
                                }
                                if ((_10466 * _18268) <= 0.0)
                                {
                                    _18453 = _17710;
                                    _18452 = _17707;
                                    break;
                                }
                                float3 _10587 = (_2991._m1[_1361._m0[_10160]]._m1.xyz * _2991._m1[_1361._m0[_10160]]._m1.w) * _343._m13;
                                float3 _10600 = powr(fast::max(mix(float3(dot(_10587, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _10587, float3(_343._m14)) * _10466, float3(0.0)), float3(2.2000000476837158203125));
                                float _18326;
                                do
                                {
                                    if (_2991._m1[_1361._m0[_10160]]._m2.x < 0.0)
                                    {
                                        _18326 = 1.0;
                                        break;
                                    }
                                    float2 _10663 = float2(int2(_2169.get_width(), _2169.get_height()));
                                    float2 _10670 = _2991._m1[_1361._m0[_10160]]._m2 / _10663;
                                    float3 _10680 = _3780._m0 - _2991._m1[_1361._m0[_10160]]._m0.xyz;
                                    float _10692 = ((_2991._m1[_1361._m0[_10160]]._m0.w * 3.0) * (length(_10680) / _2991._m1[_1361._m0[_10160]]._m0.w)) * 0.004999999888241291046142578125;
                                    float3 _10714 = (_3780._m0 + ((_3780._m1 * _10692) * (1.0 - fast::max(dot(_3780._m1, fast::normalize(-_10680)), 0.0)))) - _2991._m1[_1361._m0[_10160]]._m0.xyz;
                                    float _10720 = length(_10714) / _2991._m1[_1361._m0[_10160]]._m0.w;
                                    float3 _10851 = abs(_10714);
                                    float _10853 = _10851.x;
                                    float _10855 = _10851.y;
                                    bool _10856 = _10853 >= _10855;
                                    bool _10864;
                                    if (_10856)
                                    {
                                        _10864 = _10853 >= _10851.z;
                                    }
                                    else
                                    {
                                        _10864 = _10856;
                                    }
                                    int _18271;
                                    if (_10864)
                                    {
                                        _18271 = (_10714.x > 0.0) ? 0 : 1;
                                    }
                                    else
                                    {
                                        bool _10890 = _10855 >= _10853;
                                        bool _10898;
                                        if (_10890)
                                        {
                                            _10898 = _10855 >= _10851.z;
                                        }
                                        else
                                        {
                                            _10898 = _10890;
                                        }
                                        int _18273;
                                        if (_10898)
                                        {
                                            _18273 = (_10714.y > 0.0) ? 2 : 3;
                                        }
                                        else
                                        {
                                            _18273 = (_10714.z > 0.0) ? 4 : 5;
                                        }
                                        _18271 = _18273;
                                    }
                                    float3 _18276;
                                    float3 _18281;
                                    if (_18271 == 0)
                                    {
                                        _18281 = float3(0.0, -1.0, 0.0);
                                        _18276 = float3(0.0, 0.0, -1.0);
                                    }
                                    else
                                    {
                                        float3 _18277;
                                        float3 _18282;
                                        if (_18271 == 1)
                                        {
                                            _18282 = float3(0.0, -1.0, 0.0);
                                            _18277 = float3(0.0, 0.0, 1.0);
                                        }
                                        else
                                        {
                                            float3 _18278;
                                            float3 _18283;
                                            if (_18271 == 2)
                                            {
                                                _18283 = float3(0.0, 0.0, 1.0);
                                                _18278 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                bool _10962 = _18271 == 3;
                                                float3 _18279;
                                                if (_10962)
                                                {
                                                    _18279 = float3(1.0, 0.0, 0.0);
                                                }
                                                else
                                                {
                                                    _18279 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_18271 == 4));
                                                }
                                                _18283 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_10962));
                                                _18278 = _18279;
                                            }
                                            _18282 = _18283;
                                            _18277 = _18278;
                                        }
                                        _18281 = _18282;
                                        _18276 = _18277;
                                    }
                                    float2 _10732 = float2(0.5) / _10663;
                                    float2 _10735 = _10670 + _10732;
                                    float2 _10741 = (_10670 + float2(0.03125)) - _10732;
                                    float _10748 = _10466 * fast::clamp(1.0 - (_3790 * 0.00048828125), 0.0, 1.0);
                                    int _18286;
                                    if (_10748 > 0.300000011920928955078125)
                                    {
                                        _18286 = 1;
                                    }
                                    else
                                    {
                                        _18286 = (_10748 > 0.100000001490116119384765625) ? 2 : 4;
                                    }
                                    int _10761 = max(1, (_343._m18 / _18286));
                                    float _18288;
                                    _18288 = 0.0;
                                    float _10835;
                                    for (int _18287 = 0; _18287 < _10761; _18288 = _10835, _18287++)
                                    {
                                        float3 _10807 = _10714 + (((_18276 * ((_9847 * _2436[_18287].x) - (_9845 * _2436[_18287].y))) - (_18281 * ((_9845 * _2436[_18287].x) + (_9847 * _2436[_18287].y)))) * _10692);
                                        float3 _10979 = abs(_10807);
                                        float _10981 = _10979.x;
                                        float _10983 = _10979.y;
                                        bool _10984 = _10981 >= _10983;
                                        bool _10992;
                                        if (_10984)
                                        {
                                            _10992 = _10981 >= _10979.z;
                                        }
                                        else
                                        {
                                            _10992 = _10984;
                                        }
                                        float _18289;
                                        float _18294;
                                        float _18299;
                                        int _18304;
                                        if (_10992)
                                        {
                                            bool _10998 = _10807.x > 0.0;
                                            float _18290;
                                            if (_10998)
                                            {
                                                _18290 = -_10807.z;
                                            }
                                            else
                                            {
                                                _18290 = _10807.z;
                                            }
                                            _18304 = _10998 ? 0 : 1;
                                            _18299 = _10981;
                                            _18294 = -_10807.y;
                                            _18289 = _18290;
                                        }
                                        else
                                        {
                                            bool _11018 = _10983 >= _10981;
                                            bool _11026;
                                            if (_11018)
                                            {
                                                _11026 = _10983 >= _10979.z;
                                            }
                                            else
                                            {
                                                _11026 = _11018;
                                            }
                                            float _18291;
                                            float _18296;
                                            float _18301;
                                            int _18306;
                                            if (_11026)
                                            {
                                                bool _11032 = _10807.y > 0.0;
                                                float _18297;
                                                if (_11032)
                                                {
                                                    _18297 = _10807.z;
                                                }
                                                else
                                                {
                                                    _18297 = -_10807.z;
                                                }
                                                _18306 = _11032 ? 2 : 3;
                                                _18301 = _10983;
                                                _18296 = _18297;
                                                _18291 = _10807.x;
                                            }
                                            else
                                            {
                                                bool _11050 = _10807.z > 0.0;
                                                float _18293;
                                                if (_11050)
                                                {
                                                    _18293 = _10807.x;
                                                }
                                                else
                                                {
                                                    _18293 = -_10807.x;
                                                }
                                                _18306 = _11050 ? 4 : 5;
                                                _18301 = _10979.z;
                                                _18296 = -_10807.y;
                                                _18291 = _18293;
                                            }
                                            _18304 = _18306;
                                            _18299 = _18301;
                                            _18294 = _18296;
                                            _18289 = _18291;
                                        }
                                        float2 _11075 = (float2(_18289, _18294) / float2(2.0 * _18299)) + float2(0.5);
                                        _11075.y = 1.0 - _11075.y;
                                        float3 _10831 = float3(fast::clamp(_10670 + (_11075 * float2(0.03125)), _10735, _10741), _10720);
                                        float _18309;
                                        do
                                        {
                                            if (_18304 == 0)
                                            {
                                                _18309 = _2169.sample_compare(_2169Smplr, _10831.xy, _10720);
                                                break;
                                            }
                                            else
                                            {
                                                if (_18304 == 1)
                                                {
                                                    _18309 = _2180.sample_compare(_2180Smplr, _10831.xy, _10720);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_18304 == 2)
                                                    {
                                                        _18309 = _2191.sample_compare(_2191Smplr, _10831.xy, _10720);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_18304 == 3)
                                                        {
                                                            _18309 = _2202.sample_compare(_2202Smplr, _10831.xy, _10720);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            if (_18304 == 4)
                                                            {
                                                                _18309 = _2213.sample_compare(_2213Smplr, _10831.xy, _10720);
                                                                break;
                                                            }
                                                            else
                                                            {
                                                                _18309 = _2220.sample_compare(_2220Smplr, _10831.xy, _10720);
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
                                        _10835 = _18288 + _18309;
                                    }
                                    _18326 = _18288 / float(_10761);
                                    break;
                                } while(false);
                                if (_18326 <= 0.0)
                                {
                                    _18453 = _17710;
                                    _18452 = _17707;
                                    break;
                                }
                                bool _10528 = !_10491;
                                bool _10534;
                                if (_10528)
                                {
                                    _10534 = _343._m19 != 0;
                                }
                                else
                                {
                                    _10534 = _10528;
                                }
                                float _18439;
                                if (_10534)
                                {
                                    float _18406;
                                    do
                                    {
                                        float3 _11169 = fast::normalize(float3(dot(_10480, _3780._m4), dot(_10480, _3780._m5), dot(_10480, _3780._m3)));
                                        float2 _11182 = ((_11169.xy / float2(fast::max(_11169.z, 0.100000001490116119384765625))) * _4408) * _4408;
                                        float _11188 = length(_11182) / exp2(_3797.y);
                                        float _11290 = fast::clamp((_11188 - 0.5) * 0.666666686534881591796875, 0.0, 1.0);
                                        if (_11290 <= 0.0)
                                        {
                                            _18406 = 1.0;
                                            break;
                                        }
                                        float3 _11297 = float3(_17358, 1.0);
                                        float4 _11299 = _992.sample(_992Smplr, _11297.xy, uint(rint(_11297.z)), level(_3797.y));
                                        float _11300 = _11299.w;
                                        float _11201 = 1.0 - _11300;
                                        float _11204 = _11290 * _11201;
                                        float _11221 = fast::clamp(ceil(((_11188 * _11204) * 2.0) * _343._m21), 1.0, 16.0 * _343._m21);
                                        float3 _11238 = float3((_11182 * _11204) * (float2(1.0) / float2(int3(_992.get_width(), _992.get_height(), _992.get_array_size()).xy)), _11201) / float3(_11221);
                                        float _18401;
                                        float3 _18404;
                                        _18404 = float3(_17358, _11300);
                                        _18401 = 0.0;
                                        int _18400 = 0;
                                        for (;;)
                                        {
                                            bool _11250 = _18400 < int(_11221);
                                            bool _11256;
                                            if (_11250)
                                            {
                                                _11256 = (_18401 * 32.0) < 1.0;
                                            }
                                            else
                                            {
                                                _11256 = _11250;
                                            }
                                            if (_11256)
                                            {
                                                float3 _11260 = _18404 + _11238;
                                                float3 _11307 = float3(_11260.xy, 1.0);
                                                _18404 = _11260;
                                                _18401 = fast::max(_18401, _992.sample(_992Smplr, _11307.xy, uint(rint(_11307.z)), level(_3797.y)).w - _11260.z);
                                                _18400++;
                                                continue;
                                            }
                                            else
                                            {
                                                break;
                                            }
                                        }
                                        _18406 = fast::clamp(1.0 - (_18401 * 32.0), 0.0, 1.0);
                                        break;
                                    } while(false);
                                    float _10541 = _18326 * _18406;
                                    if (_10541 <= 0.0)
                                    {
                                        _18453 = _17710;
                                        _18452 = _17707;
                                        break;
                                    }
                                    _18439 = _10541;
                                }
                                else
                                {
                                    _18439 = _18326;
                                }
                                _18453 = _17710 + ((_10600 * _18268) * _18439);
                                _18452 = _17707 + (((_10600 * _18439) * _17014.xyz) * powr(fast::max(0.0, dot(fast::normalize(_10480 + _3785), _17692)), _17691.w));
                                break;
                            } while(false);
                        }
                        _17709 = _17710;
                        _17706 = _17707;
                    }
                    else
                    {
                        _17709 = float3(0.0);
                        _17706 = float3(0.0);
                    }
                    float3 _17705;
                    float3 _17708;
                    _17708 = _17709;
                    _17705 = _17706;
                    spvUnsafeArray<uint4, 4> _10128;
                    float3 _19292;
                    float3 _19293;
                    for (int _17696 = 0; _17696 < _3021._m0; _17708 = _19293, _17705 = _19292, _17696++)
                    {
                        _10128[0] = _3028._m1[0u];
                        _10128[1] = _3028._m1[1u];
                        _10128[2] = _3028._m1[2u];
                        _10128[3] = _3028._m1[3u];
                        if ((_10128[_17696 >> 7][(_17696 >> 5) & 3] & (1u << uint(_17696 & 31))) != 0u)
                        {
                            float3 _18235;
                            float3 _18236;
                            do
                            {
                                float3 _11383 = _3021._m1[_17696]._m0.xyz - _3780._m0;
                                float _11392 = fast::clamp(1.0 - (length(_11383) / _3021._m1[_17696]._m0.w), 0.0, 1.0);
                                if (_11392 <= 0.0)
                                {
                                    _18236 = _17708;
                                    _18235 = _17705;
                                    break;
                                }
                                float3 _11406 = fast::normalize(_343._m2 * float4(_11383, 0.0)).xyz;
                                bool _11417 = _1016._m14 != 0;
                                float _11421 = dot(_11406, _17692);
                                float _18051;
                                if ((((_1016._m7 & 112) != int(0u)) || ((_1016._m7 & 8) != int(0u))) || _11417)
                                {
                                    _18051 = abs(_11421);
                                }
                                else
                                {
                                    _18051 = fast::max(0.0, _11421);
                                }
                                if ((_11392 * _18051) <= 0.0)
                                {
                                    _18236 = _17708;
                                    _18235 = _17705;
                                    break;
                                }
                                float3 _11513 = (_3021._m1[_17696]._m1.xyz * _3021._m1[_17696]._m1.w) * _343._m13;
                                float3 _11526 = powr(fast::max(mix(float3(dot(_11513, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _11513, float3(_343._m14)) * _11392, float3(0.0)), float3(2.2000000476837158203125));
                                float _18109;
                                do
                                {
                                    if (_3021._m1[_17696]._m2.x < 0.0)
                                    {
                                        _18109 = 1.0;
                                        break;
                                    }
                                    float2 _11589 = float2(int2(_2169.get_width(), _2169.get_height()));
                                    float2 _11596 = _3021._m1[_17696]._m2 / _11589;
                                    float3 _11606 = _3780._m0 - _3021._m1[_17696]._m0.xyz;
                                    float _11618 = ((_3021._m1[_17696]._m0.w * 3.0) * (length(_11606) / _3021._m1[_17696]._m0.w)) * 0.004999999888241291046142578125;
                                    float3 _11640 = (_3780._m0 + ((_3780._m1 * _11618) * (1.0 - fast::max(dot(_3780._m1, fast::normalize(-_11606)), 0.0)))) - _3021._m1[_17696]._m0.xyz;
                                    float _11646 = length(_11640) / _3021._m1[_17696]._m0.w;
                                    float3 _11777 = abs(_11640);
                                    float _11779 = _11777.x;
                                    float _11781 = _11777.y;
                                    bool _11782 = _11779 >= _11781;
                                    bool _11790;
                                    if (_11782)
                                    {
                                        _11790 = _11779 >= _11777.z;
                                    }
                                    else
                                    {
                                        _11790 = _11782;
                                    }
                                    int _18054;
                                    if (_11790)
                                    {
                                        _18054 = (_11640.x > 0.0) ? 0 : 1;
                                    }
                                    else
                                    {
                                        bool _11816 = _11781 >= _11779;
                                        bool _11824;
                                        if (_11816)
                                        {
                                            _11824 = _11781 >= _11777.z;
                                        }
                                        else
                                        {
                                            _11824 = _11816;
                                        }
                                        int _18056;
                                        if (_11824)
                                        {
                                            _18056 = (_11640.y > 0.0) ? 2 : 3;
                                        }
                                        else
                                        {
                                            _18056 = (_11640.z > 0.0) ? 4 : 5;
                                        }
                                        _18054 = _18056;
                                    }
                                    float3 _18059;
                                    float3 _18064;
                                    if (_18054 == 0)
                                    {
                                        _18064 = float3(0.0, -1.0, 0.0);
                                        _18059 = float3(0.0, 0.0, -1.0);
                                    }
                                    else
                                    {
                                        float3 _18060;
                                        float3 _18065;
                                        if (_18054 == 1)
                                        {
                                            _18065 = float3(0.0, -1.0, 0.0);
                                            _18060 = float3(0.0, 0.0, 1.0);
                                        }
                                        else
                                        {
                                            float3 _18061;
                                            float3 _18066;
                                            if (_18054 == 2)
                                            {
                                                _18066 = float3(0.0, 0.0, 1.0);
                                                _18061 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                bool _11888 = _18054 == 3;
                                                float3 _18062;
                                                if (_11888)
                                                {
                                                    _18062 = float3(1.0, 0.0, 0.0);
                                                }
                                                else
                                                {
                                                    _18062 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_18054 == 4));
                                                }
                                                _18066 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_11888));
                                                _18061 = _18062;
                                            }
                                            _18065 = _18066;
                                            _18060 = _18061;
                                        }
                                        _18064 = _18065;
                                        _18059 = _18060;
                                    }
                                    float2 _11658 = float2(0.5) / _11589;
                                    float2 _11661 = _11596 + _11658;
                                    float2 _11667 = (_11596 + float2(0.03125)) - _11658;
                                    float _11674 = _11392 * fast::clamp(1.0 - (_3790 * 0.00048828125), 0.0, 1.0);
                                    int _18069;
                                    if (_11674 > 0.300000011920928955078125)
                                    {
                                        _18069 = 1;
                                    }
                                    else
                                    {
                                        _18069 = (_11674 > 0.100000001490116119384765625) ? 2 : 4;
                                    }
                                    int _11687 = max(1, (_343._m18 / _18069));
                                    float _18071;
                                    _18071 = 0.0;
                                    float _11761;
                                    for (int _18070 = 0; _18070 < _11687; _18071 = _11761, _18070++)
                                    {
                                        float3 _11733 = _11640 + (((_18059 * ((_9847 * _2436[_18070].x) - (_9845 * _2436[_18070].y))) - (_18064 * ((_9845 * _2436[_18070].x) + (_9847 * _2436[_18070].y)))) * _11618);
                                        float3 _11905 = abs(_11733);
                                        float _11907 = _11905.x;
                                        float _11909 = _11905.y;
                                        bool _11910 = _11907 >= _11909;
                                        bool _11918;
                                        if (_11910)
                                        {
                                            _11918 = _11907 >= _11905.z;
                                        }
                                        else
                                        {
                                            _11918 = _11910;
                                        }
                                        float _18072;
                                        float _18077;
                                        float _18082;
                                        int _18087;
                                        if (_11918)
                                        {
                                            bool _11924 = _11733.x > 0.0;
                                            float _18073;
                                            if (_11924)
                                            {
                                                _18073 = -_11733.z;
                                            }
                                            else
                                            {
                                                _18073 = _11733.z;
                                            }
                                            _18087 = _11924 ? 0 : 1;
                                            _18082 = _11907;
                                            _18077 = -_11733.y;
                                            _18072 = _18073;
                                        }
                                        else
                                        {
                                            bool _11944 = _11909 >= _11907;
                                            bool _11952;
                                            if (_11944)
                                            {
                                                _11952 = _11909 >= _11905.z;
                                            }
                                            else
                                            {
                                                _11952 = _11944;
                                            }
                                            float _18074;
                                            float _18079;
                                            float _18084;
                                            int _18089;
                                            if (_11952)
                                            {
                                                bool _11958 = _11733.y > 0.0;
                                                float _18080;
                                                if (_11958)
                                                {
                                                    _18080 = _11733.z;
                                                }
                                                else
                                                {
                                                    _18080 = -_11733.z;
                                                }
                                                _18089 = _11958 ? 2 : 3;
                                                _18084 = _11909;
                                                _18079 = _18080;
                                                _18074 = _11733.x;
                                            }
                                            else
                                            {
                                                bool _11976 = _11733.z > 0.0;
                                                float _18076;
                                                if (_11976)
                                                {
                                                    _18076 = _11733.x;
                                                }
                                                else
                                                {
                                                    _18076 = -_11733.x;
                                                }
                                                _18089 = _11976 ? 4 : 5;
                                                _18084 = _11905.z;
                                                _18079 = -_11733.y;
                                                _18074 = _18076;
                                            }
                                            _18087 = _18089;
                                            _18082 = _18084;
                                            _18077 = _18079;
                                            _18072 = _18074;
                                        }
                                        float2 _12001 = (float2(_18072, _18077) / float2(2.0 * _18082)) + float2(0.5);
                                        _12001.y = 1.0 - _12001.y;
                                        float3 _11757 = float3(fast::clamp(_11596 + (_12001 * float2(0.03125)), _11661, _11667), _11646);
                                        float _18092;
                                        do
                                        {
                                            if (_18087 == 0)
                                            {
                                                _18092 = _2169.sample_compare(_2169Smplr, _11757.xy, _11646);
                                                break;
                                            }
                                            else
                                            {
                                                if (_18087 == 1)
                                                {
                                                    _18092 = _2180.sample_compare(_2180Smplr, _11757.xy, _11646);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_18087 == 2)
                                                    {
                                                        _18092 = _2191.sample_compare(_2191Smplr, _11757.xy, _11646);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_18087 == 3)
                                                        {
                                                            _18092 = _2202.sample_compare(_2202Smplr, _11757.xy, _11646);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            if (_18087 == 4)
                                                            {
                                                                _18092 = _2213.sample_compare(_2213Smplr, _11757.xy, _11646);
                                                                break;
                                                            }
                                                            else
                                                            {
                                                                _18092 = _2220.sample_compare(_2220Smplr, _11757.xy, _11646);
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
                                        _11761 = _18071 + _18092;
                                    }
                                    _18109 = _18071 / float(_11687);
                                    break;
                                } while(false);
                                if (_18109 <= 0.0)
                                {
                                    _18236 = _17708;
                                    _18235 = _17705;
                                    break;
                                }
                                bool _11454 = !_11417;
                                bool _11460;
                                if (_11454)
                                {
                                    _11460 = _343._m19 != 0;
                                }
                                else
                                {
                                    _11460 = _11454;
                                }
                                float _18222;
                                if (_11460)
                                {
                                    float _18189;
                                    do
                                    {
                                        float3 _12095 = fast::normalize(float3(dot(_11406, _3780._m4), dot(_11406, _3780._m5), dot(_11406, _3780._m3)));
                                        float2 _12108 = ((_12095.xy / float2(fast::max(_12095.z, 0.100000001490116119384765625))) * _4408) * _4408;
                                        float _12114 = length(_12108) / exp2(_3797.y);
                                        float _12216 = fast::clamp((_12114 - 0.5) * 0.666666686534881591796875, 0.0, 1.0);
                                        if (_12216 <= 0.0)
                                        {
                                            _18189 = 1.0;
                                            break;
                                        }
                                        float3 _12223 = float3(_17358, 1.0);
                                        float4 _12225 = _992.sample(_992Smplr, _12223.xy, uint(rint(_12223.z)), level(_3797.y));
                                        float _12226 = _12225.w;
                                        float _12127 = 1.0 - _12226;
                                        float _12130 = _12216 * _12127;
                                        float _12147 = fast::clamp(ceil(((_12114 * _12130) * 2.0) * _343._m21), 1.0, 16.0 * _343._m21);
                                        float3 _12164 = float3((_12108 * _12130) * (float2(1.0) / float2(int3(_992.get_width(), _992.get_height(), _992.get_array_size()).xy)), _12127) / float3(_12147);
                                        float _18184;
                                        float3 _18187;
                                        _18187 = float3(_17358, _12226);
                                        _18184 = 0.0;
                                        int _18183 = 0;
                                        for (;;)
                                        {
                                            bool _12176 = _18183 < int(_12147);
                                            bool _12182;
                                            if (_12176)
                                            {
                                                _12182 = (_18184 * 32.0) < 1.0;
                                            }
                                            else
                                            {
                                                _12182 = _12176;
                                            }
                                            if (_12182)
                                            {
                                                float3 _12186 = _18187 + _12164;
                                                float3 _12233 = float3(_12186.xy, 1.0);
                                                _18187 = _12186;
                                                _18184 = fast::max(_18184, _992.sample(_992Smplr, _12233.xy, uint(rint(_12233.z)), level(_3797.y)).w - _12186.z);
                                                _18183++;
                                                continue;
                                            }
                                            else
                                            {
                                                break;
                                            }
                                        }
                                        _18189 = fast::clamp(1.0 - (_18184 * 32.0), 0.0, 1.0);
                                        break;
                                    } while(false);
                                    float _11467 = _18109 * _18189;
                                    if (_11467 <= 0.0)
                                    {
                                        _18236 = _17708;
                                        _18235 = _17705;
                                        break;
                                    }
                                    _18222 = _11467;
                                }
                                else
                                {
                                    _18222 = _18109;
                                }
                                _18236 = _17708 + ((_11526 * _18051) * _18222);
                                _18235 = _17705 + (((_11526 * _18222) * _17014.xyz) * powr(fast::max(0.0, dot(fast::normalize(_11406 + _3785), _17692)), _17691.w));
                                break;
                            } while(false);
                            _19293 = _18236;
                            _19292 = _18235;
                        }
                        else
                        {
                            _19293 = _17708;
                            _19292 = _17705;
                        }
                    }
                    float3 _17759;
                    do
                    {
                        float4 _12356 = _1418.sample(_1418Smplr, _3780._m7);
                        float3 _12364 = ((_12356.xyz * 2.0) - float3(1.0)) * _343._m15;
                        float _12282 = length(_12364);
                        if (_12282 == 0.0)
                        {
                            _17759 = _17708;
                            break;
                        }
                        float _12308 = _12282 * ((dot(_3780._m3, fast::normalize(float3x3(_343._m2[0].xyz, _343._m2[1].xyz, _343._m2[2].xyz) * _12364)) < (-0.25)) ? 0.25 : 1.0);
                        if (_12308 == 0.0)
                        {
                            _17759 = _17708;
                            break;
                        }
                        float3 _12324 = (_3780._m0 * 0.0500000007450580596923828125) + float3(float(_343._m11) * 0.0005000000237487256526947021484375);
                        float3 _12379 = floor(_12324);
                        float3 _12382 = _12324 - _12379;
                        float3 _12390 = (_12382 * _12382) * (float3(3.0) - (_12382 * 2.0));
                        float3 _12464 = fract(_12379 * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _12473 = _12464 + float3(dot(_12464, _12464.yxz + float3(19.1900005340576171875)));
                        float _12475 = _12473.x;
                        float _12477 = _12473.y;
                        float _12480 = _12473.z;
                        float3 _12507 = fract((_12379 + float3(1.0, 0.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _12516 = _12507 + float3(dot(_12507, _12507.yxz + float3(19.1900005340576171875)));
                        float _12518 = _12516.x;
                        float _12520 = _12516.y;
                        float _12523 = _12516.z;
                        float _12404 = _12390.x;
                        float3 _12550 = fract((_12379 + float3(0.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _12559 = _12550 + float3(dot(_12550, _12550.yxz + float3(19.1900005340576171875)));
                        float _12561 = _12559.x;
                        float _12563 = _12559.y;
                        float _12566 = _12559.z;
                        float3 _12593 = fract((_12379 + float3(1.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _12602 = _12593 + float3(dot(_12593, _12593.yxz + float3(19.1900005340576171875)));
                        float _12604 = _12602.x;
                        float _12606 = _12602.y;
                        float _12609 = _12602.z;
                        float _12422 = _12390.z;
                        float3 _12636 = fract((_12379 + float3(0.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _12645 = _12636 + float3(dot(_12636, _12636.yxz + float3(19.1900005340576171875)));
                        float _12647 = _12645.x;
                        float _12649 = _12645.y;
                        float _12652 = _12645.z;
                        float3 _12679 = fract((_12379 + float3(1.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _12688 = _12679 + float3(dot(_12679, _12679.yxz + float3(19.1900005340576171875)));
                        float _12690 = _12688.x;
                        float _12692 = _12688.y;
                        float _12695 = _12688.z;
                        float3 _12722 = fract((_12379 + float3(0.0, 1.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _12731 = _12722 + float3(dot(_12722, _12722.yxz + float3(19.1900005340576171875)));
                        float _12733 = _12731.x;
                        float _12735 = _12731.y;
                        float _12738 = _12731.z;
                        float3 _12765 = fract((_12379 + float3(1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _12774 = _12765 + float3(dot(_12765, _12765.yxz + float3(19.1900005340576171875)));
                        float _12776 = _12774.x;
                        float _12778 = _12774.y;
                        float _12781 = _12774.z;
                        float _12459 = mix(mix(mix(dot(_12382, float3(-1.0) + (fract(float3((_12475 + _12477) * _12480, (_12475 + _12480) * _12477, (_12477 + _12480) * _12475)) * 2.0)), dot(_12382 - float3(1.0, 0.0, 0.0), float3(-1.0) + (fract(float3((_12518 + _12520) * _12523, (_12518 + _12523) * _12520, (_12520 + _12523) * _12518)) * 2.0)), _12404), mix(dot(_12382 - float3(0.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_12561 + _12563) * _12566, (_12561 + _12566) * _12563, (_12563 + _12566) * _12561)) * 2.0)), dot(_12382 - float3(1.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_12604 + _12606) * _12609, (_12604 + _12609) * _12606, (_12606 + _12609) * _12604)) * 2.0)), _12404), _12422), mix(mix(dot(_12382 - float3(0.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_12647 + _12649) * _12652, (_12647 + _12652) * _12649, (_12649 + _12652) * _12647)) * 2.0)), dot(_12382 - float3(1.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_12690 + _12692) * _12695, (_12690 + _12695) * _12692, (_12692 + _12695) * _12690)) * 2.0)), _12404), mix(dot(_12382 - float3(0.0, 1.0, 1.0), float3(-1.0) + (fract(float3((_12733 + _12735) * _12738, (_12733 + _12738) * _12735, (_12735 + _12738) * _12733)) * 2.0)), dot(_12382 - float3(1.0), float3(-1.0) + (fract(float3((_12776 + _12778) * _12781, (_12776 + _12781) * _12778, (_12778 + _12781) * _12776)) * 2.0)), _12404), _12422), _12390.y);
                        _17759 = _17708 + fast::max(float3(0.0), ((_10284 + _17708) * _12308) * fast::clamp(powr(1.019999980926513671875 - abs(_12459), 5.0), 0.0, 1.0));
                        break;
                    } while(false);
                    bool _12831 = (_1016._m7 & 112) != int(0u);
                    bool _12835 = (_1016._m7 & 8) != int(0u);
                    bool _12838 = _1016._m14 != 0;
                    float _12976 = 1.0 - fast::clamp(_9831 * 0.001953125, 0.0, 1.0);
                    float3 _17761;
                    float3 _17762;
                    _17762 = _17759;
                    _17761 = _17705;
                    float3 _19306;
                    float3 _19307;
                    float _19462;
                    float _17909;
                    for (int _17760 = 0; _17760 < _343._m27; _17909 = _19462, _17762 = _19307, _17761 = _19306, _17760++)
                    {
                        float3 _12860 = fast::normalize(_343._m2 * float4(_343._m29[_17760]._m0.xyz, 0.0)).xyz;
                        float _12864 = dot(_12860, _17692);
                        float _17877;
                        if ((_12831 || _12835) || _12838)
                        {
                            _17877 = abs(_12864);
                        }
                        else
                        {
                            _17877 = fast::max(0.0, _12864);
                        }
                        if (_17877 <= 0.0)
                        {
                            _19462 = _17909;
                            _19307 = _17762;
                            _19306 = _17761;
                            continue;
                        }
                        float _17943;
                        if (_343._m29[_17760]._m5 > 0.0)
                        {
                            float _13020 = mix(1.0, _1611.sample(_1611Smplr, (((_3780._m0.xy + (_343._m41.xy * (_343._m41.z - _3780._m0.z))) - _343._m40.xy) * _343._m40.zw), level(0.0)).x, _343._m29[_17760]._m5 * fast::clamp(1.0 - ((_3780._m0.z - _343._m41.z) * _343._m41.w), 0.0, 1.0));
                            if (_13020 <= 0.0)
                            {
                                _19462 = _17909;
                                _19307 = _17762;
                                _19306 = _17761;
                                continue;
                            }
                            _17943 = _13020;
                        }
                        else
                        {
                            _17943 = 1.0;
                        }
                        float _17904;
                        do
                        {
                            if (_343._m29[_17760]._m3 == 0)
                            {
                                _17904 = 1.0;
                                break;
                            }
                            float2 _13072 = float2(1.0) / float2(int3(_1727.get_width(), _1727.get_height(), _1727.get_array_size()).xy);
                            bool _17896;
                            float _17905;
                            int _17880 = 0;
                            for (;;)
                            {
                                if (_17880 < _343._m29[_17760]._m3)
                                {
                                    int _13155 = _17880 / 4;
                                    int _13157 = spvSMod(_17880, 4);
                                    float4 _13173 = _343._m29[_17760]._m7[_17880] * float4(_3780._m0 + (_10230 * _343._m29[_17760]._m2[_13155][_13157]), 1.0);
                                    float _13176 = _13173.x * 0.5;
                                    float _13177 = _13176 + 0.5;
                                    float _13180 = _13173.y * 0.5;
                                    float _13181 = 0.5 - _13180;
                                    float _13183 = _13173.z;
                                    float3 _13184 = float3(_13177, _13181, _13183);
                                    float _13200 = _13072.x * 2.0;
                                    float _13201 = fast::min(fast::min(_13177, _13181), fast::min(0.5 - _13176, _13180 + 0.5)) - _13200;
                                    if ((isunordered(_13201, 0.0) || _13201 < 0.0))
                                    {
                                        _17880++;
                                        continue;
                                    }
                                    float _13249 = float(_343._m29[_17760]._m4 + _17880);
                                    int _17881;
                                    float _17882;
                                    _17882 = 0.0;
                                    _17881 = -1;
                                    float _17903;
                                    for (; _17881 <= 1; _17882 = _17903, _17881++)
                                    {
                                        _17903 = _17882;
                                        for (int _17901 = -1; _17901 <= 1; )
                                        {
                                            float4 _13276 = float4(_13184.xy + (float2(float(_17881), float(_17901)) * _13072), _13249, _13183);
                                            _17903 += _1727.sample_compare(_1727Smplr, _13276.xy, uint(rint(_13276.z)), _13183);
                                            _17901++;
                                            continue;
                                        }
                                    }
                                    float _13290 = _17882 * 0.111111111938953399658203125;
                                    int _13221 = _17880 + 1;
                                    bool _13227 = _343._m29[_17760]._m6 > 0.0;
                                    float _17883;
                                    if ((_13221 == _343._m29[_17760]._m3) && _13227)
                                    {
                                        _17883 = mix(1.0, _13290, fast::clamp(_13201 / _343._m29[_17760]._m6, 0.0, 1.0));
                                    }
                                    else
                                    {
                                        _17883 = _13290;
                                    }
                                    float _13097 = _13201 * 10.0;
                                    bool _13099 = _13097 < 1.0;
                                    bool _13106;
                                    if (_13099)
                                    {
                                        _13106 = _13221 < _343._m29[_17760]._m3;
                                    }
                                    else
                                    {
                                        _13106 = _13099;
                                    }
                                    float _17893;
                                    if (_13106)
                                    {
                                        float4 _13315 = _343._m29[_17760]._m7[_13221] * float4(_3780._m0 + (_10230 * _343._m29[_17760]._m2[_13221 / 4][spvSMod(_13221, 4)]), 1.0);
                                        float _13318 = _13315.x * 0.5;
                                        float _13319 = _13318 + 0.5;
                                        float _13322 = _13315.y * 0.5;
                                        float _13323 = 0.5 - _13322;
                                        float _13325 = _13315.z;
                                        float3 _13326 = float3(_13319, _13323, _13325);
                                        float _13343 = fast::min(fast::min(_13319, _13323), fast::min(0.5 - _13318, _13322 + 0.5)) - _13200;
                                        float _17894;
                                        if (_13343 >= 0.0)
                                        {
                                            float _13391 = float(_343._m29[_17760]._m4 + _13221);
                                            int _17888;
                                            float _17889;
                                            _17889 = 0.0;
                                            _17888 = -1;
                                            float _17900;
                                            for (; _17888 <= 1; _17889 = _17900, _17888++)
                                            {
                                                _17900 = _17889;
                                                for (int _17898 = -1; _17898 <= 1; )
                                                {
                                                    float4 _13418 = float4(_13326.xy + (float2(float(_17888), float(_17898)) * _13072), _13391, _13325);
                                                    _17900 += _1727.sample_compare(_1727Smplr, _13418.xy, uint(rint(_13418.z)), _13325);
                                                    _17898++;
                                                    continue;
                                                }
                                            }
                                            float _13432 = _17889 * 0.111111111938953399658203125;
                                            float _17890;
                                            if (((_17880 + 2) == _343._m29[_17760]._m3) && _13227)
                                            {
                                                _17890 = mix(1.0, _13432, fast::clamp(_13343 / _343._m29[_17760]._m6, 0.0, 1.0));
                                            }
                                            else
                                            {
                                                _17890 = _13432;
                                            }
                                            _17894 = mix(_17890, _17883, _13097);
                                        }
                                        else
                                        {
                                            float _17895;
                                            if (_13227)
                                            {
                                                _17895 = mix(1.0, _17883, _13097);
                                            }
                                            else
                                            {
                                                _17895 = _17883;
                                            }
                                            _17894 = _17895;
                                        }
                                        _17893 = _17894;
                                    }
                                    else
                                    {
                                        _17893 = _17883;
                                    }
                                    _17905 = _17893;
                                    _17896 = true;
                                    break;
                                }
                                else
                                {
                                    _17905 = _17909;
                                    _17896 = false;
                                    break;
                                }
                            }
                            if (_17896)
                            {
                                _17904 = _17905;
                                break;
                            }
                            _17904 = 1.0;
                            break;
                        } while(false);
                        float _12906 = _17943 * _17904;
                        if (_12906 <= 0.0)
                        {
                            _19462 = _17904;
                            _19307 = _17762;
                            _19306 = _17761;
                            continue;
                        }
                        bool _12912 = !_12838;
                        bool _12918;
                        if (_12912)
                        {
                            _12918 = _343._m19 != 0;
                        }
                        else
                        {
                            _12918 = _12912;
                        }
                        bool _12924;
                        if (_12918)
                        {
                            _12924 = _4408 != 0.0;
                        }
                        else
                        {
                            _12924 = _12918;
                        }
                        float _18041;
                        if (_12924 && (_12976 > 0.0))
                        {
                            float _17996;
                            do
                            {
                                float3 _13470 = fast::normalize(float3(dot(_12860, _3780._m4), dot(_12860, _3780._m5), dot(_12860, _3780._m3)));
                                float2 _13483 = ((_13470.xy / float2(fast::max(_13470.z, 0.100000001490116119384765625))) * _4408) * _4408;
                                float _13489 = length(_13483) / exp2(_3797.y);
                                float _13591 = fast::clamp((_13489 - 0.5) * 0.666666686534881591796875, 0.0, 1.0);
                                if (_13591 <= 0.0)
                                {
                                    _17996 = 1.0;
                                    break;
                                }
                                float3 _13598 = float3(_17358, 1.0);
                                float4 _13600 = _992.sample(_992Smplr, _13598.xy, uint(rint(_13598.z)), level(_3797.y));
                                float _13601 = _13600.w;
                                float _13502 = 1.0 - _13601;
                                float _13505 = _13591 * _13502;
                                float _13522 = fast::clamp(ceil(((_13489 * _13505) * 2.0) * _343._m21), 1.0, 16.0 * _343._m21);
                                float3 _13539 = float3((_13483 * _13505) * (float2(1.0) / float2(int3(_992.get_width(), _992.get_height(), _992.get_array_size()).xy)), _13502) / float3(_13522);
                                float _17991;
                                float3 _17994;
                                _17994 = float3(_17358, _13601);
                                _17991 = 0.0;
                                int _17990 = 0;
                                for (;;)
                                {
                                    bool _13551 = _17990 < int(_13522);
                                    bool _13557;
                                    if (_13551)
                                    {
                                        _13557 = (_17991 * 32.0) < 1.0;
                                    }
                                    else
                                    {
                                        _13557 = _13551;
                                    }
                                    if (_13557)
                                    {
                                        float3 _13561 = _17994 + _13539;
                                        float3 _13608 = float3(_13561.xy, 1.0);
                                        _17994 = _13561;
                                        _17991 = fast::max(_17991, _992.sample(_992Smplr, _13608.xy, uint(rint(_13608.z)), level(_3797.y)).w - _13561.z);
                                        _17990++;
                                        continue;
                                    }
                                    else
                                    {
                                        break;
                                    }
                                }
                                _17996 = fast::clamp(1.0 - (_17991 * 32.0), 0.0, 1.0);
                                break;
                            } while(false);
                            float _12936 = _12906 * mix(1.0, _17996, _12976);
                            if (_12936 <= 0.0)
                            {
                                _19462 = _17904;
                                _19307 = _17762;
                                _19306 = _17761;
                                continue;
                            }
                            _18041 = _12936;
                        }
                        else
                        {
                            _18041 = _12906;
                        }
                        float3 _13631 = (_343._m29[_17760]._m1.xyz * _343._m29[_17760]._m1.w) * _343._m13;
                        float3 _13644 = powr(fast::max(mix(float3(dot(_13631, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _13631, float3(_343._m14)), float3(0.0)), float3(2.2000000476837158203125));
                        _19462 = _17904;
                        _19307 = _17762 + ((_13644 * _17877) * _18041);
                        _19306 = _17761 + (((_13644 * _18041) * _17014.xyz) * powr(fast::max(0.0, dot(fast::normalize(_12860 + _3785), _17692)), _17691.w));
                    }
                    _17769 = _17761;
                    _17764 = _17762;
                    _17763 = _10284;
                }
                else
                {
                    _17769 = float3(0.0);
                    _17764 = float3(0.0);
                    _17763 = float3(0.0);
                }
                float3 _17778;
                float3 _17779;
                float3 _17780;
                if (_9833 > 0.0)
                {
                    float3 _9871 = float3(_9833);
                    bool _13696;
                    if (_3719)
                    {
                        _13696 = (_1016._m7 & 120) == 0;
                    }
                    else
                    {
                        _13696 = _3719;
                    }
                    float3 _13699 = fast::normalize(_3780._m1);
                    float3 _17766;
                    _17766 = float3(0.0);
                    float3 _19308;
                    for (int _17765 = 0; _17765 < _343._m27; _17766 = _19308, _17765++)
                    {
                        float _13712 = dot(_343._m29[_17765]._m0.xyz, _13699);
                        float _17855;
                        if (_13696)
                        {
                            _17855 = fast::max(0.0, _13712);
                        }
                        else
                        {
                            _17855 = abs(_13712);
                        }
                        if (_17855 <= 0.0)
                        {
                            _19308 = _17766;
                            continue;
                        }
                        float _17857;
                        if (_343._m29[_17765]._m5 > 0.0)
                        {
                            _17857 = mix(1.0, _1611.sample(_1611Smplr, (((_3780._m0.xy + (_343._m41.xy * (_343._m41.z - _3780._m0.z))) - _343._m40.xy) * _343._m40.zw), level(0.0)).x, _343._m29[_17765]._m5 * fast::clamp(1.0 - ((_3780._m0.z - _343._m41.z) * _343._m41.w), 0.0, 1.0));
                        }
                        else
                        {
                            _17857 = 1.0;
                        }
                        float _17870;
                        if (_17857 > 0.0)
                        {
                            float _17860;
                            do
                            {
                                int _13828 = _343._m29[_17765]._m3 - 1;
                                if (_13828 < 0)
                                {
                                    _17860 = 1.0;
                                    break;
                                }
                                float4 _13909 = _343._m29[_17765]._m7[_13828] * float4(_3780._m0 + (_13699 * _343._m29[_17765]._m2[_13828 / 4][spvSMod(_13828, 4)]), 1.0);
                                float _13912 = _13909.x * 0.5;
                                float _13913 = _13912 + 0.5;
                                float _13916 = _13909.y * 0.5;
                                float _13917 = 0.5 - _13916;
                                float _13919 = _13909.z;
                                float _13937 = fast::min(fast::min(_13913, _13917), fast::min(0.5 - _13912, _13916 + 0.5)) - ((float2(1.0) / float2(int3(_1727.get_width(), _1727.get_height(), _1727.get_array_size()).xy)).x * 2.0);
                                if ((isunordered(_13937, 0.0) || _13937 < 0.0))
                                {
                                    _17860 = 1.0;
                                    break;
                                }
                                float4 _13864 = float4(_13913, _13917, float(_343._m29[_17765]._m4 + _13828), _13919);
                                float _13866 = _1727.sample_compare(_1727Smplr, _13864.xy, uint(rint(_13864.z)), _13919);
                                float _17859;
                                if (_343._m29[_17765]._m6 > 0.0)
                                {
                                    _17859 = mix(1.0, _13866, fast::clamp(_13937 / _343._m29[_17765]._m6, 0.0, 1.0));
                                }
                                else
                                {
                                    _17859 = _13866;
                                }
                                _17860 = _17859;
                                break;
                            } while(false);
                            _17870 = _17857 * _17860;
                        }
                        else
                        {
                            _17870 = _17857;
                        }
                        float3 _13959 = (_343._m29[_17765]._m1.xyz * _343._m29[_17765]._m1.w) * _343._m13;
                        _19308 = _17766 + ((powr(fast::max(mix(float3(dot(_13959, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _13959, float3(_343._m14)), float3(0.0)), float3(2.2000000476837158203125)) * _17855) * _17870);
                    }
                    _17780 = mix(_17763, _3780._m9, _9871);
                    _17779 = mix(_17764, _3780._m10 + _17766, _9871);
                    _17778 = _17769 * (1.0 - _9833);
                }
                else
                {
                    _17780 = _17763;
                    _17779 = _17764;
                    _17778 = _17769;
                }
                float4 _4227 = out.m_3714;
                float3 _13993 = powr(fast::max((powr(fast::max(_4227.xyz, float3(0.0)), float3(2.2000000476837158203125)) * mix(float3(1.0), _17780 + _17779, float3(_1016._m19))) + (_17778 * _1016._m19), float3(0.0)), float3(0.4545454680919647216796875));
                out.m_3714.x = _13993.x;
                out.m_3714.y = _13993.y;
                out.m_3714.z = _13993.z;
            }
            if ((_1016._m14 & 262144) == 262144)
            {
                float4 _4252 = out.m_3714;
                float3 _4254 = _4252.xyz + (_17384.xyz * _1016._m20);
                out.m_3714.x = _4254.x;
                out.m_3714.y = _4254.y;
                out.m_3714.z = _4254.z;
            }
            float4 _4262 = out.m_3714;
            float4 _17853;
            do
            {
                float _14126 = _343._m6.w * _343._m34;
                float3 _14200 = transpose(float3x3(_343._m2[0].xyz, _343._m2[1].xyz, _343._m2[2].xyz)) * _343._m2[3].xyz;
                float3 _14201 = -_14200;
                float _14153 = _14201.z;
                float _14157 = fast::min(_14153, _3780._m0.z);
                float _14161 = fast::max(_14153, _3780._m0.z);
                float _14164 = _14161 - _14157;
                float _17830;
                if (_14164 > 1.0)
                {
                    _17830 = ((fast::min(_14161, _343._m35) - fast::min(_14157, _343._m35)) + (_343._m37 * (exp((-fast::max(fast::max(_14157, _343._m35) - _343._m35, 0.0)) / _343._m37) - exp((-fast::max(fast::max(_14161, _343._m35) - _343._m35, 0.0)) / _343._m37)))) / _14164;
                }
                else
                {
                    _17830 = exp((-fast::max((0.5 * (_14157 + _14161)) - _343._m35, 0.0)) / _343._m37);
                }
                float _14140 = _14126 * smoothstep(_343._m7.x, fast::max(_343._m7.y, _343._m7.x + 1.0), _3790 * mix(_17830, 1.0, _343._m36));
                float _17835;
                do
                {
                    if (_343._m6.w <= 0.0)
                    {
                        _17835 = 0.0;
                        break;
                    }
                    float _17831;
                    do
                    {
                        if (_343._m28.y <= 0.0)
                        {
                            _17831 = 0.0;
                            break;
                        }
                        _17831 = smoothstep(_343._m28.x, fast::max(_343._m28.y, _343._m28.x + 1.0), distance(_14201, _3780._m0));
                        break;
                    } while(false);
                    float _17834;
                    do
                    {
                        if (_343._m7.w <= 0.0)
                        {
                            _17834 = 0.0;
                            break;
                        }
                        float _17833;
                        _17833 = 0.0;
                        for (int _17832 = 0; _17832 < 16; )
                        {
                            float2 _14368 = mix(_14201.xy, _3780._m0.xy, float2((float(_17832) + 0.5) * 0.0625));
                            float2 _14379 = fast::min(_14368 - _343._m8.xy, _343._m8.zw - _14368);
                            _17833 += (1.0 - smoothstep(0.0, _343._m7.w, fast::min(_14379.x, _14379.y)));
                            _17832++;
                            continue;
                        }
                        _17834 = 1.0 - exp(-(((_17833 * 0.375) * distance(_14201.xy, _3780._m0.xy)) / _343._m7.w));
                        break;
                    } while(false);
                    _17835 = _343._m6.w * fast::max(_17831, _17834);
                    break;
                } while(false);
                float _17842;
                if ((_1016._m14 & 16777216) == 16777216)
                {
                    _17842 = 1.0 - smoothstep(_1016._m24, _1016._m25, _3790);
                }
                else
                {
                    _17842 = 1.0;
                }
                if ((_1016._m14 & 67108864) == 67108864)
                {
                    float3 _14035 = mix(_4262.xyz, _343._m6.xyz, float3(_14140));
                    float4 _17256;
                    _17256.x = _14035.x;
                    _17256.y = _14035.y;
                    _17256.z = _14035.z;
                    float3 _14419 = fast::normalize(_3780._m0 + _14200);
                    float4 _14453 = _915.sample(_915Smplr, float3(-_14419.x, _14419.yz));
                    float _14476 = fast::max(dot(_14419, _343._m31.xyz), 0.0);
                    float _14480 = 1.0 - abs(_14419.z);
                    float _17848;
                    do
                    {
                        if (_343._m7.z <= 0.0)
                        {
                            _17848 = 0.0;
                            break;
                        }
                        float3 _14535 = fast::normalize(_14419);
                        float _14537 = _14535.z;
                        float _17847;
                        if (_14537 > 0.0)
                        {
                            _17847 = fast::clamp((fast::max(_343._m35 - _14153, 0.0) + (_343._m37 * exp((-fast::max(fast::max(_14153, _343._m35) - _343._m35, 0.0)) / _343._m37))) / (_14537 * _343._m7.y), 0.0, 1.0);
                        }
                        else
                        {
                            _17847 = 1.0;
                        }
                        _17848 = (_14126 * (1.0 - smoothstep(0.0, _343._m7.z, _14537))) * mix(_17847, 1.0, _343._m36);
                        break;
                    } while(false);
                    _17853 = float4(mix(_17256.xyz, mix((_14453.xyz * _343._m30.xyz) + (_343._m33.xyz * ((((((_14476 * _14476) * _14476) * _14476) * _14480) * _14480) + (0.5 * powr(_14476, 64.0)))), _343._m6.xyz, float3(fast::max(_17848, _343._m6.w * _343._m30.w))), float3(_17835)), _4262.w * _17842);
                    break;
                }
                float4 _17854;
                if (_1016._m26 < 0.0)
                {
                    if (_17842 < 0.5)
                    {
                        discard_fragment();
                    }
                    float3 _14076 = mix(_4262.xyz, _343._m6.xyz, float3(_14140));
                    float4 _17278 = _4262;
                    _17278.x = _14076.x;
                    _17278.y = _14076.y;
                    _17278.z = _14076.z;
                    float3 _14620 = fast::normalize(_3780._m0 + _14200);
                    float4 _14654 = _915.sample(_915Smplr, float3(-_14620.x, _14620.yz));
                    float _14677 = fast::max(dot(_14620, _343._m31.xyz), 0.0);
                    float _14681 = 1.0 - abs(_14620.z);
                    float _17844;
                    do
                    {
                        if (_343._m7.z <= 0.0)
                        {
                            _17844 = 0.0;
                            break;
                        }
                        float3 _14736 = fast::normalize(_14620);
                        float _14738 = _14736.z;
                        float _17843;
                        if (_14738 > 0.0)
                        {
                            _17843 = fast::clamp((fast::max(_343._m35 - _14153, 0.0) + (_343._m37 * exp((-fast::max(fast::max(_14153, _343._m35) - _343._m35, 0.0)) / _343._m37))) / (_14738 * _343._m7.y), 0.0, 1.0);
                        }
                        else
                        {
                            _17843 = 1.0;
                        }
                        _17844 = (_14126 * (1.0 - smoothstep(0.0, _343._m7.z, _14738))) * mix(_17843, 1.0, _343._m36);
                        break;
                    } while(false);
                    float3 _14089 = mix(_17278.xyz, mix((_14654.xyz * _343._m30.xyz) + (_343._m33.xyz * ((((((_14677 * _14677) * _14677) * _14677) * _14681) * _14681) + (0.5 * powr(_14677, 64.0)))), _343._m6.xyz, float3(fast::max(_17844, _343._m6.w * _343._m30.w))), float3(_17835));
                    float4 _17291 = _17278;
                    _17291.x = _14089.x;
                    _17291.y = _14089.y;
                    _17291.z = _14089.z;
                    _17854 = _17291;
                }
                else
                {
                    _17854 = mix(float4(_1016._m26, _1016._m26, _1016._m26, _1016._m27), _4262, float4(((1.0 - _14140) * (1.0 - _17835)) * _17842));
                }
                _17853 = _17854;
                break;
            } while(false);
            out.m_3714 = _17853;
        }
        if (_343._m26 == 1)
        {
            float3 _18670;
            do
            {
                int3 _14865 = clamp(int3(floor(((_3780._m0 - _343._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_343._m5._m3.xyz) - int3(1));
                int _14892 = (((((_14865.z * int(_343._m5._m3.y)) + _14865.y) * int(_343._m5._m3.x)) + _14865.x) * 2) + 1;
                if (_1344._m0[_14892] < 3)
                {
                    _18670 = float3(0.0, 0.20000000298023223876953125, 1.0);
                    break;
                }
                else
                {
                    if (_1344._m0[_14892] < 6)
                    {
                        _18670 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                        break;
                    }
                    else
                    {
                        if (_1344._m0[_14892] < 9)
                        {
                            _18670 = float3(1.0, 0.60000002384185791015625, 0.0);
                            break;
                        }
                    }
                }
                _18670 = float3(1.0, 0.100000001490116119384765625, 0.0);
                break;
            } while(false);
            out.m_3714.x = _18670.x;
            out.m_3714.y = _18670.y;
            out.m_3714.z = _18670.z;
        }
        break;
    } while(false);
    return out;
}


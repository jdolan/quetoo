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

constant float _17323 = {};
constant float4 _19791 = {};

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

fragment main0_out main0(main0_in in [[stage_in]], constant _341& _343 [[buffer(0)]], constant _3026& _3028 [[buffer(1)]], constant _1014& _1016 [[buffer(2)]], const device _2989& _2991 [[buffer(3)]], const device _3019& _3021 [[buffer(4)]], const device _1342& _1344 [[buffer(5)]], const device _1359& _1361 [[buffer(6)]], texture2d_array<float> _992 [[texture(0)]], depth2d<float> _2169 [[texture(1)]], depth2d<float> _2180 [[texture(2)]], depth2d<float> _2191 [[texture(3)]], depth2d<float> _2202 [[texture(4)]], depth2d<float> _2213 [[texture(5)]], depth2d<float> _2220 [[texture(6)]], texture3d<float> _1418 [[texture(7)]], texture3d<float> _1433 [[texture(8)]], texturecube<float> _915 [[texture(9)]], texture2d<float> _1149 [[texture(10)]], texture2d<float> _1153 [[texture(11)]], texture2d<float> _4052 [[texture(12)]], texture2d_array<float> _3761 [[texture(13)]], depth2d_array<float> _1727 [[texture(14)]], texture2d<float> _1611 [[texture(15)]], sampler _992Smplr [[sampler(0)]], sampler _2169Smplr [[sampler(1)]], sampler _2180Smplr [[sampler(2)]], sampler _2191Smplr [[sampler(3)]], sampler _2202Smplr [[sampler(4)]], sampler _2213Smplr [[sampler(5)]], sampler _2220Smplr [[sampler(6)]], sampler _1418Smplr [[sampler(7)]], sampler _1433Smplr [[sampler(8)]], sampler _915Smplr [[sampler(9)]], sampler _1149Smplr [[sampler(10)]], sampler _1153Smplr [[sampler(11)]], sampler _4052Smplr [[sampler(12)]], sampler _3761Smplr [[sampler(13)]], sampler _1727Smplr [[sampler(14)]], sampler _1611Smplr [[sampler(15)]], float4 gl_FragCoord [[position]])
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
            float2 _19318;
            if (_3028._m3 != 0)
            {
                float2 _16711 = _3751;
                _16711.x = 1.0 - _3751.x;
                _19318 = _16711;
            }
            else
            {
                _19318 = _3751;
            }
            float3 _3769 = float3(_19318, float(_3028._m2));
            out.m_3714 = float4(_3761.sample(_3761Smplr, _3769.xy, uint(rint(_3769.z))).xyz, 1.0);
            break;
        }
        float _4423;
        float3 _3785 = fast::normalize(-_3780._m2);
        float _3790 = length(_3780._m2);
        float2 _3797;
        _3797.x = _992.calculate_clamped_lod(_992Smplr, _3780._m6);
        _3797.y = _992.calculate_unclamped_lod(_992Smplr, _3780._m6);
        float2 _17375;
        do
        {
            _4423 = _1016._m12;
            if (_4423 == 0.0)
            {
                _17375 = _3780._m6;
                break;
            }
            float _4622 = 1.0 - fast::clamp((_3790 - _343._m17) * 0.001953125, 0.0, 1.0);
            if (_4622 <= 0.0)
            {
                _17375 = _3780._m6;
                break;
            }
            float3 _4455 = fast::normalize(_3785 * float3x3(_3780._m4, _3780._m5, _3780._m3));
            float2 _4468 = ((_4455.xy / float2(fast::max(_4455.z, 0.100000001490116119384765625))) * _4423) * _4423;
            float _4474 = length(_4468) / exp2(_3797.y);
            float _4478 = fast::clamp((_4474 - 0.5) * 0.666666686534881591796875, 0.0, 1.0) * _4622;
            if (_4478 <= 0.0)
            {
                _17375 = _3780._m6;
                break;
            }
            float _4498 = fast::clamp(ceil(((_4474 * _4478) * 2.0) * _343._m20), 1.0, 64.0 * _343._m20);
            float2 _4508 = (_4468 * _4478) * (float2(1.0) / float2(int3(_992.get_width(), _992.get_height(), _992.get_array_size()).xy));
            float2 _4511 = _4508 / float2(_4498);
            float _4513 = 1.0 / _4498;
            float2 _4523 = _3780._m6 + (_4508 * (1.0 - _1016._m13));
            float3 _4647 = float3(_4523, 1.0);
            float _4640 = 1.0 - _992.sample(_992Smplr, _4647.xy, uint(rint(_4647.z)), level(_3797.y)).w;
            float _17361;
            float _17362;
            float _17365;
            float _17367;
            float2 _17371;
            float2 _17373;
            float2 _17373_copy;
            _17373 = _4523;
            _17371 = _4523;
            _17367 = 0.0;
            _17365 = _4640;
            _17362 = _4640;
            _17361 = 0.0;
            for (int _17360 = 0; (_17360 < int(_4498)) && (_17361 < _17362); )
            {
                float2 _4547 = _17373 - _4511;
                float3 _4665 = float3(_4547, 1.0);
                _17373_copy = _17373;
                _17373 = _4547;
                _17371 = _17373_copy;
                _17367 = _17361;
                _17365 = _17362;
                _17362 = 1.0 - _992.sample(_992Smplr, _4665.xy, uint(rint(_4665.z)), level(_3797.y)).w;
                _17361 += _4513;
                _17360++;
                continue;
            }
            float _17364;
            float _17366;
            float _17368;
            float _17369;
            float2 _17370;
            float2 _17372;
            _17372 = _17373;
            _17370 = _17371;
            _17369 = _17361;
            _17368 = _17362;
            _17366 = _17367;
            _17364 = _17365;
            for (int _17363 = 0; _17363 < _343._m22; )
            {
                float2 _4568 = _17370 + _17372;
                float2 _4569 = _4568 * 0.5;
                float _4572 = _17366 + _17369;
                float _4573 = _4572 * 0.5;
                float3 _4683 = float3(_4569, 1.0);
                float _4676 = 1.0 - _992.sample(_992Smplr, _4683.xy, uint(rint(_4683.z)), level(_3797.y)).w;
                bool _4580 = _4573 < _4676;
                bool2 _19793 = bool2(_4580);
                _17372 = select(_4569, _17372, _19793);
                _17370 = select(_17370, _4569, _19793);
                _17369 = _4580 ? _17369 : _4573;
                _17368 = _4580 ? _17368 : _4676;
                _17366 = _4580 ? _4573 : _17366;
                _17364 = _4580 ? _4676 : _17364;
                _17363++;
                continue;
            }
            float _4596 = _17364 - _17366;
            _17375 = mix(_17370, _17372, float2(fast::clamp(_4596 / fast::max(_4596 - (_17368 - _17369), 9.9999997473787516355514526367188e-06), 0.0, 1.0)));
            break;
        } while(false);
        if (_3719)
        {
            float3 _4693 = float3(_17375, 0.0);
            float4 _4694 = _992.sample(_992Smplr, _4693.xy, uint(rint(_4693.z)));
            if ((_1016._m7 & 1024) == 1024)
            {
                if (_4694.w < _1016._m8)
                {
                    discard_fragment();
                }
            }
            float4 _18504;
            if (_343._m26 == 2)
            {
                float3 _18502;
                do
                {
                    int3 _4754 = clamp(int3(floor(((_3780._m0 - _343._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_343._m5._m3.xyz) - int3(1));
                    int _4781 = (((((_4754.z * int(_343._m5._m3.y)) + _4754.y) * int(_343._m5._m3.x)) + _4754.x) * 2) + 1;
                    if (_1344._m0[_4781] < 3)
                    {
                        _18502 = float3(0.0, 0.20000000298023223876953125, 1.0);
                        break;
                    }
                    else
                    {
                        if (_1344._m0[_4781] < 6)
                        {
                            _18502 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                            break;
                        }
                        else
                        {
                            if (_1344._m0[_4781] < 9)
                            {
                                _18502 = float3(1.0, 0.60000002384185791015625, 0.0);
                                break;
                            }
                        }
                    }
                    _18502 = float3(1.0, 0.100000001490116119384765625, 0.0);
                    break;
                } while(false);
                float3 _4703 = _18502 * (0.5 + dot(_4694.xyz, float3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625)));
                float4 _16718 = _4694;
                _16718.x = _4703.x;
                _16718.y = _4703.y;
                _16718.z = _4703.z;
                _18504 = _16718;
            }
            else
            {
                _18504 = _4694;
            }
            out.m_3714 = _18504;
            out.m_3714 *= _3780._m8;
            float _4800 = _3790 - _343._m17;
            float _4802 = fast::clamp(_4800 * 0.0078125, 0.0, 1.0);
            float3 _18632;
            float3 _18633;
            float3 _18638;
            if (_4802 < 1.0)
            {
                float4 _18560;
                float3 _18561;
                if ((_1016._m14 & 131072) == 131072)
                {
                    _18561 = fast::normalize(_3780._m3);
                    _18560 = float4(_18504.xyz, powr(1.0 + _1016._m11, 4.0));
                }
                else
                {
                    float3 _4934 = float3(_17375, 1.0);
                    float3 _4945 = float3(_1016._m9, _1016._m9, 1.0);
                    float3 _4969 = float3(_17375, 2.0);
                    float4 _4970 = _992.sample(_992Smplr, _4969.xy, uint(rint(_4969.z)));
                    float2 _5002;
                    _5002.x = _992.calculate_clamped_lod(_992Smplr, _17375);
                    _5002.y = _992.calculate_unclamped_lod(_992Smplr, _17375);
                    float _5024 = powr(1.0 + (_1016._m11 * _4970.w), 4.0);
                    _18561 = fast::normalize(float3x3(_3780._m4, _3780._m5, _3780._m3) * (((_992.sample(_992Smplr, _4934.xy, uint(rint(_4934.z))).xyz * 2.0) - float3(1.0)) * _4945));
                    _18560 = float4(_4970.xyz * _1016._m10, _5024 * fast::min(1.0 / (1.0 + (_5024 * ((1.0 / fast::clamp(length(((_992.sample(_992Smplr, _4934.xy, uint(rint(_4934.z)), level(0.0)).xyz * 2.0) - float3(1.0)) * _4945), 0.0, 1.0)) - 1.0))), 1.0 / (1.0 + (_5024 * ((1.0 / fast::clamp(length(((_992.sample(_992Smplr, _4934.xy, uint(rint(_4934.z)), level(fast::max(1.0, _5002.x))).xyz * 2.0) - float3(1.0)) * _4945), 0.0, 1.0)) - 1.0)))));
                }
                float3 _5076 = powr(fast::max(_18560.xyz, float3(0.0)), float3(2.2000000476837158203125));
                float4 _16733;
                _16733.x = _5076.x;
                _16733.y = _5076.y;
                _16733.z = _5076.z;
                float _5084 = fract(sin(dot(_3780._m0, float3(12.98980045318603515625, 78.233001708984375, 45.16400146484375))) * 43758.546875) * 6.28318500518798828125;
                float _4814 = sin(_5084);
                float _4816 = cos(_5084);
                float3 _5199 = fast::normalize(_3780._m1);
                float _5220 = 0.5 * _5199.z;
                float4 _5258 = _1433.sample(_1433Smplr, _3780._m7);
                float4 _5265 = _1433.sample(_1433Smplr, _3780._m7);
                float _5230 = fast::max(0.25, _5258.y) * (1.0 - (_5265.x * _343._m16));
                float3 _18563;
                _18563 = float3(0.0);
                for (int _18562 = 0; _18562 < _343._m27; )
                {
                    float3 _5318 = (_343._m29[_18562]._m1.xyz * _343._m29[_18562]._m1.w) * _343._m13;
                    _18563 += (powr(fast::max(mix(float3(dot(_5318, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _5318, float3(_343._m14)), float3(0.0)), float3(2.2000000476837158203125)) * fast::max(_343._m29[_18562]._m0.z, 0.0));
                    _18562++;
                    continue;
                }
                float3 _5253 = (powr(fast::max((powr(float3(2.0) + _915.sample(_915Smplr, _5199, level(6.0)).xyz, float3(2.0)) * float3(_343._m12)) * _5230, float3(0.0)), float3(2.2000000476837158203125)) * mix(0.5, 1.0, 0.5 + _5220)) + (((_18563 * float3(0.1500000059604644775390625, 0.1599999964237213134765625, 0.0900000035762786865234375)) * powr(fast::max(float3(_5230), float3(0.0)), float3(2.2000000476837158203125))) * (0.5 - _5220));
                float3 _18575;
                float3 _18578;
                if (_343._m23 == 0)
                {
                    int3 _5359 = clamp(int3(floor(((_3780._m0 - _343._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_343._m5._m3.xyz) - int3(1));
                    int _5380 = ((((_5359.z * int(_343._m5._m3.y)) + _5359.y) * int(_343._m5._m3.x)) + _5359.x) * 2;
                    int _5386 = _5380 + 1;
                    float3 _18576;
                    float3 _18579;
                    _18579 = float3(0.0);
                    _18576 = float3(0.0);
                    float3 _19286;
                    float3 _19287;
                    for (int _18564 = 0; _18564 < _1344._m0[_5386]; _18579 = _19287, _18576 = _19286, _18564++)
                    {
                        int _5129 = _1344._m0[_5380] + _18564;
                        do
                        {
                            float3 _5426 = _2991._m1[_1361._m0[_5129]]._m0.xyz - _3780._m0;
                            float _5435 = fast::clamp(1.0 - (length(_5426) / _2991._m1[_1361._m0[_5129]]._m0.w), 0.0, 1.0);
                            if (_5435 <= 0.0)
                            {
                                _19287 = _18579;
                                _19286 = _18576;
                                break;
                            }
                            float3 _5449 = fast::normalize(_343._m2 * float4(_5426, 0.0)).xyz;
                            bool _5460 = _1016._m14 != 0;
                            float _5464 = dot(_5449, _18561);
                            float _19102;
                            if ((((_1016._m7 & 112) != int(0u)) || ((_1016._m7 & 8) != int(0u))) || _5460)
                            {
                                _19102 = abs(_5464);
                            }
                            else
                            {
                                _19102 = fast::max(0.0, _5464);
                            }
                            if ((_5435 * _19102) <= 0.0)
                            {
                                _19287 = _18579;
                                _19286 = _18576;
                                break;
                            }
                            float3 _5556 = (_2991._m1[_1361._m0[_5129]]._m1.xyz * _2991._m1[_1361._m0[_5129]]._m1.w) * _343._m13;
                            float3 _5569 = powr(fast::max(mix(float3(dot(_5556, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _5556, float3(_343._m14)) * _5435, float3(0.0)), float3(2.2000000476837158203125));
                            float _19160;
                            do
                            {
                                if (_2991._m1[_1361._m0[_5129]]._m2.x < 0.0)
                                {
                                    _19160 = 1.0;
                                    break;
                                }
                                float2 _5632 = float2(int2(_2169.get_width(), _2169.get_height()));
                                float2 _5639 = _2991._m1[_1361._m0[_5129]]._m2 / _5632;
                                float3 _5649 = _3780._m0 - _2991._m1[_1361._m0[_5129]]._m0.xyz;
                                float _5661 = ((_2991._m1[_1361._m0[_5129]]._m0.w * 3.0) * (length(_5649) / _2991._m1[_1361._m0[_5129]]._m0.w)) * 0.004999999888241291046142578125;
                                float3 _5683 = (_3780._m0 + ((_3780._m1 * _5661) * (1.0 - fast::max(dot(_3780._m1, fast::normalize(-_5649)), 0.0)))) - _2991._m1[_1361._m0[_5129]]._m0.xyz;
                                float _5689 = length(_5683) / _2991._m1[_1361._m0[_5129]]._m0.w;
                                float3 _5820 = abs(_5683);
                                float _5822 = _5820.x;
                                float _5824 = _5820.y;
                                bool _5825 = _5822 >= _5824;
                                bool _5833;
                                if (_5825)
                                {
                                    _5833 = _5822 >= _5820.z;
                                }
                                else
                                {
                                    _5833 = _5825;
                                }
                                int _19105;
                                if (_5833)
                                {
                                    _19105 = (_5683.x > 0.0) ? 0 : 1;
                                }
                                else
                                {
                                    bool _5859 = _5824 >= _5822;
                                    bool _5867;
                                    if (_5859)
                                    {
                                        _5867 = _5824 >= _5820.z;
                                    }
                                    else
                                    {
                                        _5867 = _5859;
                                    }
                                    int _19107;
                                    if (_5867)
                                    {
                                        _19107 = (_5683.y > 0.0) ? 2 : 3;
                                    }
                                    else
                                    {
                                        _19107 = (_5683.z > 0.0) ? 4 : 5;
                                    }
                                    _19105 = _19107;
                                }
                                float3 _19110;
                                float3 _19115;
                                if (_19105 == 0)
                                {
                                    _19115 = float3(0.0, -1.0, 0.0);
                                    _19110 = float3(0.0, 0.0, -1.0);
                                }
                                else
                                {
                                    float3 _19111;
                                    float3 _19116;
                                    if (_19105 == 1)
                                    {
                                        _19116 = float3(0.0, -1.0, 0.0);
                                        _19111 = float3(0.0, 0.0, 1.0);
                                    }
                                    else
                                    {
                                        float3 _19112;
                                        float3 _19117;
                                        if (_19105 == 2)
                                        {
                                            _19117 = float3(0.0, 0.0, 1.0);
                                            _19112 = float3(1.0, 0.0, 0.0);
                                        }
                                        else
                                        {
                                            bool _5931 = _19105 == 3;
                                            float3 _19113;
                                            if (_5931)
                                            {
                                                _19113 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                _19113 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_19105 == 4));
                                            }
                                            _19117 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_5931));
                                            _19112 = _19113;
                                        }
                                        _19116 = _19117;
                                        _19111 = _19112;
                                    }
                                    _19115 = _19116;
                                    _19110 = _19111;
                                }
                                float2 _5701 = float2(0.5) / _5632;
                                float2 _5704 = _5639 + _5701;
                                float2 _5710 = (_5639 + float2(0.03125)) - _5701;
                                float _5717 = _5435 * fast::clamp(1.0 - (_3790 * 0.00048828125), 0.0, 1.0);
                                int _19120;
                                if (_5717 > 0.300000011920928955078125)
                                {
                                    _19120 = 1;
                                }
                                else
                                {
                                    _19120 = (_5717 > 0.100000001490116119384765625) ? 2 : 4;
                                }
                                int _5730 = max(1, (_343._m18 / _19120));
                                float _19122;
                                _19122 = 0.0;
                                float _5804;
                                for (int _19121 = 0; _19121 < _5730; _19122 = _5804, _19121++)
                                {
                                    float3 _5776 = _5683 + (((_19110 * ((_4816 * _2436[_19121].x) - (_4814 * _2436[_19121].y))) - (_19115 * ((_4814 * _2436[_19121].x) + (_4816 * _2436[_19121].y)))) * _5661);
                                    float3 _5948 = abs(_5776);
                                    float _5950 = _5948.x;
                                    float _5952 = _5948.y;
                                    bool _5953 = _5950 >= _5952;
                                    bool _5961;
                                    if (_5953)
                                    {
                                        _5961 = _5950 >= _5948.z;
                                    }
                                    else
                                    {
                                        _5961 = _5953;
                                    }
                                    float _19123;
                                    float _19128;
                                    float _19133;
                                    int _19138;
                                    if (_5961)
                                    {
                                        bool _5967 = _5776.x > 0.0;
                                        float _19124;
                                        if (_5967)
                                        {
                                            _19124 = -_5776.z;
                                        }
                                        else
                                        {
                                            _19124 = _5776.z;
                                        }
                                        _19138 = _5967 ? 0 : 1;
                                        _19133 = _5950;
                                        _19128 = -_5776.y;
                                        _19123 = _19124;
                                    }
                                    else
                                    {
                                        bool _5987 = _5952 >= _5950;
                                        bool _5995;
                                        if (_5987)
                                        {
                                            _5995 = _5952 >= _5948.z;
                                        }
                                        else
                                        {
                                            _5995 = _5987;
                                        }
                                        float _19125;
                                        float _19130;
                                        float _19135;
                                        int _19140;
                                        if (_5995)
                                        {
                                            bool _6001 = _5776.y > 0.0;
                                            float _19131;
                                            if (_6001)
                                            {
                                                _19131 = _5776.z;
                                            }
                                            else
                                            {
                                                _19131 = -_5776.z;
                                            }
                                            _19140 = _6001 ? 2 : 3;
                                            _19135 = _5952;
                                            _19130 = _19131;
                                            _19125 = _5776.x;
                                        }
                                        else
                                        {
                                            bool _6019 = _5776.z > 0.0;
                                            float _19127;
                                            if (_6019)
                                            {
                                                _19127 = _5776.x;
                                            }
                                            else
                                            {
                                                _19127 = -_5776.x;
                                            }
                                            _19140 = _6019 ? 4 : 5;
                                            _19135 = _5948.z;
                                            _19130 = -_5776.y;
                                            _19125 = _19127;
                                        }
                                        _19138 = _19140;
                                        _19133 = _19135;
                                        _19128 = _19130;
                                        _19123 = _19125;
                                    }
                                    float2 _6044 = (float2(_19123, _19128) / float2(2.0 * _19133)) + float2(0.5);
                                    _6044.y = 1.0 - _6044.y;
                                    float3 _5800 = float3(fast::clamp(_5639 + (_6044 * float2(0.03125)), _5704, _5710), _5689);
                                    float _19143;
                                    do
                                    {
                                        if (_19138 == 0)
                                        {
                                            _19143 = _2169.sample_compare(_2169Smplr, _5800.xy, _5689);
                                            break;
                                        }
                                        else
                                        {
                                            if (_19138 == 1)
                                            {
                                                _19143 = _2180.sample_compare(_2180Smplr, _5800.xy, _5689);
                                                break;
                                            }
                                            else
                                            {
                                                if (_19138 == 2)
                                                {
                                                    _19143 = _2191.sample_compare(_2191Smplr, _5800.xy, _5689);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_19138 == 3)
                                                    {
                                                        _19143 = _2202.sample_compare(_2202Smplr, _5800.xy, _5689);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_19138 == 4)
                                                        {
                                                            _19143 = _2213.sample_compare(_2213Smplr, _5800.xy, _5689);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            _19143 = _2220.sample_compare(_2220Smplr, _5800.xy, _5689);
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
                                    _5804 = _19122 + _19143;
                                }
                                _19160 = _19122 / float(_5730);
                                break;
                            } while(false);
                            if (_19160 <= 0.0)
                            {
                                _19287 = _18579;
                                _19286 = _18576;
                                break;
                            }
                            bool _5497 = !_5460;
                            bool _5503;
                            if (_5497)
                            {
                                _5503 = _343._m19 != 0;
                            }
                            else
                            {
                                _5503 = _5497;
                            }
                            float _19273;
                            if (_5503)
                            {
                                float _19240;
                                do
                                {
                                    float3 _6138 = fast::normalize(float3(dot(_5449, _3780._m4), dot(_5449, _3780._m5), dot(_5449, _3780._m3)));
                                    float2 _6151 = ((_6138.xy / float2(fast::max(_6138.z, 0.100000001490116119384765625))) * _4423) * _4423;
                                    float _6157 = length(_6151) / exp2(_3797.y);
                                    float _6259 = fast::clamp((_6157 - 0.5) * 0.666666686534881591796875, 0.0, 1.0);
                                    if (_6259 <= 0.0)
                                    {
                                        _19240 = 1.0;
                                        break;
                                    }
                                    float3 _6266 = float3(_17375, 1.0);
                                    float4 _6268 = _992.sample(_992Smplr, _6266.xy, uint(rint(_6266.z)), level(_3797.y));
                                    float _6269 = _6268.w;
                                    float _6170 = 1.0 - _6269;
                                    float _6173 = _6259 * _6170;
                                    float _6190 = fast::clamp(ceil(((_6157 * _6173) * 2.0) * _343._m21), 1.0, 16.0 * _343._m21);
                                    float3 _6207 = float3((_6151 * _6173) * (float2(1.0) / float2(int3(_992.get_width(), _992.get_height(), _992.get_array_size()).xy)), _6170) / float3(_6190);
                                    float _19235;
                                    float3 _19238;
                                    _19238 = float3(_17375, _6269);
                                    _19235 = 0.0;
                                    int _19234 = 0;
                                    for (;;)
                                    {
                                        bool _6219 = _19234 < int(_6190);
                                        bool _6225;
                                        if (_6219)
                                        {
                                            _6225 = (_19235 * 32.0) < 1.0;
                                        }
                                        else
                                        {
                                            _6225 = _6219;
                                        }
                                        if (_6225)
                                        {
                                            float3 _6229 = _19238 + _6207;
                                            float3 _6276 = float3(_6229.xy, 1.0);
                                            _19238 = _6229;
                                            _19235 = fast::max(_19235, _992.sample(_992Smplr, _6276.xy, uint(rint(_6276.z)), level(_3797.y)).w - _6229.z);
                                            _19234++;
                                            continue;
                                        }
                                        else
                                        {
                                            break;
                                        }
                                    }
                                    _19240 = fast::clamp(1.0 - (_19235 * 32.0), 0.0, 1.0);
                                    break;
                                } while(false);
                                float _5510 = _19160 * _19240;
                                if (_5510 <= 0.0)
                                {
                                    _19287 = _18579;
                                    _19286 = _18576;
                                    break;
                                }
                                _19273 = _5510;
                            }
                            else
                            {
                                _19273 = _19160;
                            }
                            _19287 = _18579 + ((_5569 * _19102) * _19273);
                            _19286 = _18576 + (((_5569 * _19273) * _16733.xyz) * powr(fast::max(0.0, dot(fast::normalize(_5449 + _3785), _18561)), _18560.w));
                            break;
                        } while(false);
                    }
                    _18578 = _18579;
                    _18575 = _18576;
                }
                else
                {
                    _18578 = float3(0.0);
                    _18575 = float3(0.0);
                }
                float3 _18574;
                float3 _18577;
                _18577 = _18578;
                _18574 = _18575;
                spvUnsafeArray<uint4, 4> _5097;
                float3 _19507;
                float3 _19508;
                for (int _18565 = 0; _18565 < _3021._m0; _18577 = _19508, _18574 = _19507, _18565++)
                {
                    _5097[0] = _3028._m1[0u];
                    _5097[1] = _3028._m1[1u];
                    _5097[2] = _3028._m1[2u];
                    _5097[3] = _3028._m1[3u];
                    if ((_5097[_18565 >> 7][(_18565 >> 5) & 3] & (1u << uint(_18565 & 31))) != 0u)
                    {
                        float3 _19069;
                        float3 _19070;
                        do
                        {
                            float3 _6352 = _3021._m1[_18565]._m0.xyz - _3780._m0;
                            float _6361 = fast::clamp(1.0 - (length(_6352) / _3021._m1[_18565]._m0.w), 0.0, 1.0);
                            if (_6361 <= 0.0)
                            {
                                _19070 = _18577;
                                _19069 = _18574;
                                break;
                            }
                            float3 _6375 = fast::normalize(_343._m2 * float4(_6352, 0.0)).xyz;
                            bool _6386 = _1016._m14 != 0;
                            float _6390 = dot(_6375, _18561);
                            float _18885;
                            if ((((_1016._m7 & 112) != int(0u)) || ((_1016._m7 & 8) != int(0u))) || _6386)
                            {
                                _18885 = abs(_6390);
                            }
                            else
                            {
                                _18885 = fast::max(0.0, _6390);
                            }
                            if ((_6361 * _18885) <= 0.0)
                            {
                                _19070 = _18577;
                                _19069 = _18574;
                                break;
                            }
                            float3 _6482 = (_3021._m1[_18565]._m1.xyz * _3021._m1[_18565]._m1.w) * _343._m13;
                            float3 _6495 = powr(fast::max(mix(float3(dot(_6482, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _6482, float3(_343._m14)) * _6361, float3(0.0)), float3(2.2000000476837158203125));
                            float _18943;
                            do
                            {
                                if (_3021._m1[_18565]._m2.x < 0.0)
                                {
                                    _18943 = 1.0;
                                    break;
                                }
                                float2 _6558 = float2(int2(_2169.get_width(), _2169.get_height()));
                                float2 _6565 = _3021._m1[_18565]._m2 / _6558;
                                float3 _6575 = _3780._m0 - _3021._m1[_18565]._m0.xyz;
                                float _6587 = ((_3021._m1[_18565]._m0.w * 3.0) * (length(_6575) / _3021._m1[_18565]._m0.w)) * 0.004999999888241291046142578125;
                                float3 _6609 = (_3780._m0 + ((_3780._m1 * _6587) * (1.0 - fast::max(dot(_3780._m1, fast::normalize(-_6575)), 0.0)))) - _3021._m1[_18565]._m0.xyz;
                                float _6615 = length(_6609) / _3021._m1[_18565]._m0.w;
                                float3 _6746 = abs(_6609);
                                float _6748 = _6746.x;
                                float _6750 = _6746.y;
                                bool _6751 = _6748 >= _6750;
                                bool _6759;
                                if (_6751)
                                {
                                    _6759 = _6748 >= _6746.z;
                                }
                                else
                                {
                                    _6759 = _6751;
                                }
                                int _18888;
                                if (_6759)
                                {
                                    _18888 = (_6609.x > 0.0) ? 0 : 1;
                                }
                                else
                                {
                                    bool _6785 = _6750 >= _6748;
                                    bool _6793;
                                    if (_6785)
                                    {
                                        _6793 = _6750 >= _6746.z;
                                    }
                                    else
                                    {
                                        _6793 = _6785;
                                    }
                                    int _18890;
                                    if (_6793)
                                    {
                                        _18890 = (_6609.y > 0.0) ? 2 : 3;
                                    }
                                    else
                                    {
                                        _18890 = (_6609.z > 0.0) ? 4 : 5;
                                    }
                                    _18888 = _18890;
                                }
                                float3 _18893;
                                float3 _18898;
                                if (_18888 == 0)
                                {
                                    _18898 = float3(0.0, -1.0, 0.0);
                                    _18893 = float3(0.0, 0.0, -1.0);
                                }
                                else
                                {
                                    float3 _18894;
                                    float3 _18899;
                                    if (_18888 == 1)
                                    {
                                        _18899 = float3(0.0, -1.0, 0.0);
                                        _18894 = float3(0.0, 0.0, 1.0);
                                    }
                                    else
                                    {
                                        float3 _18895;
                                        float3 _18900;
                                        if (_18888 == 2)
                                        {
                                            _18900 = float3(0.0, 0.0, 1.0);
                                            _18895 = float3(1.0, 0.0, 0.0);
                                        }
                                        else
                                        {
                                            bool _6857 = _18888 == 3;
                                            float3 _18896;
                                            if (_6857)
                                            {
                                                _18896 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                _18896 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_18888 == 4));
                                            }
                                            _18900 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_6857));
                                            _18895 = _18896;
                                        }
                                        _18899 = _18900;
                                        _18894 = _18895;
                                    }
                                    _18898 = _18899;
                                    _18893 = _18894;
                                }
                                float2 _6627 = float2(0.5) / _6558;
                                float2 _6630 = _6565 + _6627;
                                float2 _6636 = (_6565 + float2(0.03125)) - _6627;
                                float _6643 = _6361 * fast::clamp(1.0 - (_3790 * 0.00048828125), 0.0, 1.0);
                                int _18903;
                                if (_6643 > 0.300000011920928955078125)
                                {
                                    _18903 = 1;
                                }
                                else
                                {
                                    _18903 = (_6643 > 0.100000001490116119384765625) ? 2 : 4;
                                }
                                int _6656 = max(1, (_343._m18 / _18903));
                                float _18905;
                                _18905 = 0.0;
                                float _6730;
                                for (int _18904 = 0; _18904 < _6656; _18905 = _6730, _18904++)
                                {
                                    float3 _6702 = _6609 + (((_18893 * ((_4816 * _2436[_18904].x) - (_4814 * _2436[_18904].y))) - (_18898 * ((_4814 * _2436[_18904].x) + (_4816 * _2436[_18904].y)))) * _6587);
                                    float3 _6874 = abs(_6702);
                                    float _6876 = _6874.x;
                                    float _6878 = _6874.y;
                                    bool _6879 = _6876 >= _6878;
                                    bool _6887;
                                    if (_6879)
                                    {
                                        _6887 = _6876 >= _6874.z;
                                    }
                                    else
                                    {
                                        _6887 = _6879;
                                    }
                                    float _18906;
                                    float _18911;
                                    float _18916;
                                    int _18921;
                                    if (_6887)
                                    {
                                        bool _6893 = _6702.x > 0.0;
                                        float _18907;
                                        if (_6893)
                                        {
                                            _18907 = -_6702.z;
                                        }
                                        else
                                        {
                                            _18907 = _6702.z;
                                        }
                                        _18921 = _6893 ? 0 : 1;
                                        _18916 = _6876;
                                        _18911 = -_6702.y;
                                        _18906 = _18907;
                                    }
                                    else
                                    {
                                        bool _6913 = _6878 >= _6876;
                                        bool _6921;
                                        if (_6913)
                                        {
                                            _6921 = _6878 >= _6874.z;
                                        }
                                        else
                                        {
                                            _6921 = _6913;
                                        }
                                        float _18908;
                                        float _18913;
                                        float _18918;
                                        int _18923;
                                        if (_6921)
                                        {
                                            bool _6927 = _6702.y > 0.0;
                                            float _18914;
                                            if (_6927)
                                            {
                                                _18914 = _6702.z;
                                            }
                                            else
                                            {
                                                _18914 = -_6702.z;
                                            }
                                            _18923 = _6927 ? 2 : 3;
                                            _18918 = _6878;
                                            _18913 = _18914;
                                            _18908 = _6702.x;
                                        }
                                        else
                                        {
                                            bool _6945 = _6702.z > 0.0;
                                            float _18910;
                                            if (_6945)
                                            {
                                                _18910 = _6702.x;
                                            }
                                            else
                                            {
                                                _18910 = -_6702.x;
                                            }
                                            _18923 = _6945 ? 4 : 5;
                                            _18918 = _6874.z;
                                            _18913 = -_6702.y;
                                            _18908 = _18910;
                                        }
                                        _18921 = _18923;
                                        _18916 = _18918;
                                        _18911 = _18913;
                                        _18906 = _18908;
                                    }
                                    float2 _6970 = (float2(_18906, _18911) / float2(2.0 * _18916)) + float2(0.5);
                                    _6970.y = 1.0 - _6970.y;
                                    float3 _6726 = float3(fast::clamp(_6565 + (_6970 * float2(0.03125)), _6630, _6636), _6615);
                                    float _18926;
                                    do
                                    {
                                        if (_18921 == 0)
                                        {
                                            _18926 = _2169.sample_compare(_2169Smplr, _6726.xy, _6615);
                                            break;
                                        }
                                        else
                                        {
                                            if (_18921 == 1)
                                            {
                                                _18926 = _2180.sample_compare(_2180Smplr, _6726.xy, _6615);
                                                break;
                                            }
                                            else
                                            {
                                                if (_18921 == 2)
                                                {
                                                    _18926 = _2191.sample_compare(_2191Smplr, _6726.xy, _6615);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_18921 == 3)
                                                    {
                                                        _18926 = _2202.sample_compare(_2202Smplr, _6726.xy, _6615);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_18921 == 4)
                                                        {
                                                            _18926 = _2213.sample_compare(_2213Smplr, _6726.xy, _6615);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            _18926 = _2220.sample_compare(_2220Smplr, _6726.xy, _6615);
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
                                    _6730 = _18905 + _18926;
                                }
                                _18943 = _18905 / float(_6656);
                                break;
                            } while(false);
                            if (_18943 <= 0.0)
                            {
                                _19070 = _18577;
                                _19069 = _18574;
                                break;
                            }
                            bool _6423 = !_6386;
                            bool _6429;
                            if (_6423)
                            {
                                _6429 = _343._m19 != 0;
                            }
                            else
                            {
                                _6429 = _6423;
                            }
                            float _19056;
                            if (_6429)
                            {
                                float _19023;
                                do
                                {
                                    float3 _7064 = fast::normalize(float3(dot(_6375, _3780._m4), dot(_6375, _3780._m5), dot(_6375, _3780._m3)));
                                    float2 _7077 = ((_7064.xy / float2(fast::max(_7064.z, 0.100000001490116119384765625))) * _4423) * _4423;
                                    float _7083 = length(_7077) / exp2(_3797.y);
                                    float _7185 = fast::clamp((_7083 - 0.5) * 0.666666686534881591796875, 0.0, 1.0);
                                    if (_7185 <= 0.0)
                                    {
                                        _19023 = 1.0;
                                        break;
                                    }
                                    float3 _7192 = float3(_17375, 1.0);
                                    float4 _7194 = _992.sample(_992Smplr, _7192.xy, uint(rint(_7192.z)), level(_3797.y));
                                    float _7195 = _7194.w;
                                    float _7096 = 1.0 - _7195;
                                    float _7099 = _7185 * _7096;
                                    float _7116 = fast::clamp(ceil(((_7083 * _7099) * 2.0) * _343._m21), 1.0, 16.0 * _343._m21);
                                    float3 _7133 = float3((_7077 * _7099) * (float2(1.0) / float2(int3(_992.get_width(), _992.get_height(), _992.get_array_size()).xy)), _7096) / float3(_7116);
                                    float _19018;
                                    float3 _19021;
                                    _19021 = float3(_17375, _7195);
                                    _19018 = 0.0;
                                    int _19017 = 0;
                                    for (;;)
                                    {
                                        bool _7145 = _19017 < int(_7116);
                                        bool _7151;
                                        if (_7145)
                                        {
                                            _7151 = (_19018 * 32.0) < 1.0;
                                        }
                                        else
                                        {
                                            _7151 = _7145;
                                        }
                                        if (_7151)
                                        {
                                            float3 _7155 = _19021 + _7133;
                                            float3 _7202 = float3(_7155.xy, 1.0);
                                            _19021 = _7155;
                                            _19018 = fast::max(_19018, _992.sample(_992Smplr, _7202.xy, uint(rint(_7202.z)), level(_3797.y)).w - _7155.z);
                                            _19017++;
                                            continue;
                                        }
                                        else
                                        {
                                            break;
                                        }
                                    }
                                    _19023 = fast::clamp(1.0 - (_19018 * 32.0), 0.0, 1.0);
                                    break;
                                } while(false);
                                float _6436 = _18943 * _19023;
                                if (_6436 <= 0.0)
                                {
                                    _19070 = _18577;
                                    _19069 = _18574;
                                    break;
                                }
                                _19056 = _6436;
                            }
                            else
                            {
                                _19056 = _18943;
                            }
                            _19070 = _18577 + ((_6495 * _18885) * _19056);
                            _19069 = _18574 + (((_6495 * _19056) * _16733.xyz) * powr(fast::max(0.0, dot(fast::normalize(_6375 + _3785), _18561)), _18560.w));
                            break;
                        } while(false);
                        _19508 = _19070;
                        _19507 = _19069;
                    }
                    else
                    {
                        _19508 = _18577;
                        _19507 = _18574;
                    }
                }
                float3 _18628;
                do
                {
                    float4 _7325 = _1418.sample(_1418Smplr, _3780._m7);
                    float3 _7333 = ((_7325.xyz * 2.0) - float3(1.0)) * _343._m15;
                    float _7251 = length(_7333);
                    if (_7251 == 0.0)
                    {
                        _18628 = _18577;
                        break;
                    }
                    float _7277 = _7251 * ((dot(_3780._m3, fast::normalize(float3x3(_343._m2[0].xyz, _343._m2[1].xyz, _343._m2[2].xyz) * _7333)) < (-0.25)) ? 0.25 : 1.0);
                    if (_7277 == 0.0)
                    {
                        _18628 = _18577;
                        break;
                    }
                    float3 _7293 = (_3780._m0 * 0.0500000007450580596923828125) + float3(float(_343._m11) * 0.0005000000237487256526947021484375);
                    float3 _7348 = floor(_7293);
                    float3 _7351 = _7293 - _7348;
                    float3 _7359 = (_7351 * _7351) * (float3(3.0) - (_7351 * 2.0));
                    float3 _7433 = fract(_7348 * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _7442 = _7433 + float3(dot(_7433, _7433.yxz + float3(19.1900005340576171875)));
                    float _7444 = _7442.x;
                    float _7446 = _7442.y;
                    float _7449 = _7442.z;
                    float3 _7476 = fract((_7348 + float3(1.0, 0.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _7485 = _7476 + float3(dot(_7476, _7476.yxz + float3(19.1900005340576171875)));
                    float _7487 = _7485.x;
                    float _7489 = _7485.y;
                    float _7492 = _7485.z;
                    float _7373 = _7359.x;
                    float3 _7519 = fract((_7348 + float3(0.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _7528 = _7519 + float3(dot(_7519, _7519.yxz + float3(19.1900005340576171875)));
                    float _7530 = _7528.x;
                    float _7532 = _7528.y;
                    float _7535 = _7528.z;
                    float3 _7562 = fract((_7348 + float3(1.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _7571 = _7562 + float3(dot(_7562, _7562.yxz + float3(19.1900005340576171875)));
                    float _7573 = _7571.x;
                    float _7575 = _7571.y;
                    float _7578 = _7571.z;
                    float _7391 = _7359.z;
                    float3 _7605 = fract((_7348 + float3(0.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _7614 = _7605 + float3(dot(_7605, _7605.yxz + float3(19.1900005340576171875)));
                    float _7616 = _7614.x;
                    float _7618 = _7614.y;
                    float _7621 = _7614.z;
                    float3 _7648 = fract((_7348 + float3(1.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _7657 = _7648 + float3(dot(_7648, _7648.yxz + float3(19.1900005340576171875)));
                    float _7659 = _7657.x;
                    float _7661 = _7657.y;
                    float _7664 = _7657.z;
                    float3 _7691 = fract((_7348 + float3(0.0, 1.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _7700 = _7691 + float3(dot(_7691, _7691.yxz + float3(19.1900005340576171875)));
                    float _7702 = _7700.x;
                    float _7704 = _7700.y;
                    float _7707 = _7700.z;
                    float3 _7734 = fract((_7348 + float3(1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _7743 = _7734 + float3(dot(_7734, _7734.yxz + float3(19.1900005340576171875)));
                    float _7745 = _7743.x;
                    float _7747 = _7743.y;
                    float _7750 = _7743.z;
                    float _7428 = mix(mix(mix(dot(_7351, float3(-1.0) + (fract(float3((_7444 + _7446) * _7449, (_7444 + _7449) * _7446, (_7446 + _7449) * _7444)) * 2.0)), dot(_7351 - float3(1.0, 0.0, 0.0), float3(-1.0) + (fract(float3((_7487 + _7489) * _7492, (_7487 + _7492) * _7489, (_7489 + _7492) * _7487)) * 2.0)), _7373), mix(dot(_7351 - float3(0.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_7530 + _7532) * _7535, (_7530 + _7535) * _7532, (_7532 + _7535) * _7530)) * 2.0)), dot(_7351 - float3(1.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_7573 + _7575) * _7578, (_7573 + _7578) * _7575, (_7575 + _7578) * _7573)) * 2.0)), _7373), _7391), mix(mix(dot(_7351 - float3(0.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_7616 + _7618) * _7621, (_7616 + _7621) * _7618, (_7618 + _7621) * _7616)) * 2.0)), dot(_7351 - float3(1.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_7659 + _7661) * _7664, (_7659 + _7664) * _7661, (_7661 + _7664) * _7659)) * 2.0)), _7373), mix(dot(_7351 - float3(0.0, 1.0, 1.0), float3(-1.0) + (fract(float3((_7702 + _7704) * _7707, (_7702 + _7707) * _7704, (_7704 + _7707) * _7702)) * 2.0)), dot(_7351 - float3(1.0), float3(-1.0) + (fract(float3((_7745 + _7747) * _7750, (_7745 + _7750) * _7747, (_7747 + _7750) * _7745)) * 2.0)), _7373), _7391), _7359.y);
                    _18628 = _18577 + fast::max(float3(0.0), ((_5253 + _18577) * _7277) * fast::clamp(powr(1.019999980926513671875 - abs(_7428), 5.0), 0.0, 1.0));
                    break;
                } while(false);
                bool _7800 = (_1016._m7 & 112) != int(0u);
                bool _7804 = (_1016._m7 & 8) != int(0u);
                bool _7807 = _1016._m14 != 0;
                float _7945 = 1.0 - fast::clamp(_4800 * 0.001953125, 0.0, 1.0);
                float3 _18630;
                float3 _18631;
                _18631 = _18628;
                _18630 = _18574;
                float3 _19521;
                float3 _19522;
                float _19677;
                float _18759;
                for (int _18629 = 0; _18629 < _343._m27; _18759 = _19677, _18631 = _19522, _18630 = _19521, _18629++)
                {
                    float3 _7829 = fast::normalize(_343._m2 * float4(_343._m29[_18629]._m0.xyz, 0.0)).xyz;
                    float _7833 = dot(_7829, _18561);
                    float _18727;
                    if ((_7800 || _7804) || _7807)
                    {
                        _18727 = abs(_7833);
                    }
                    else
                    {
                        _18727 = fast::max(0.0, _7833);
                    }
                    if (_18727 <= 0.0)
                    {
                        _19677 = _18759;
                        _19522 = _18631;
                        _19521 = _18630;
                        continue;
                    }
                    float _18777;
                    if (_343._m29[_18629]._m5 > 0.0)
                    {
                        float _7989 = mix(1.0, _1611.sample(_1611Smplr, (((_3780._m0.xy + (_343._m41.xy * (_343._m41.z - _3780._m0.z))) - _343._m40.xy) * _343._m40.zw), level(0.0)).x, _343._m29[_18629]._m5 * fast::clamp(1.0 - ((_3780._m0.z - _343._m41.z) * _343._m41.w), 0.0, 1.0));
                        if (_7989 <= 0.0)
                        {
                            _19677 = _18759;
                            _19522 = _18631;
                            _19521 = _18630;
                            continue;
                        }
                        _18777 = _7989;
                    }
                    else
                    {
                        _18777 = 1.0;
                    }
                    float _18754;
                    do
                    {
                        if (_343._m29[_18629]._m3 == 0)
                        {
                            _18754 = 1.0;
                            break;
                        }
                        float2 _8041 = float2(1.0) / float2(int3(_1727.get_width(), _1727.get_height(), _1727.get_array_size()).xy);
                        bool _18746;
                        float _18755;
                        int _18730 = 0;
                        for (;;)
                        {
                            if (_18730 < _343._m29[_18629]._m3)
                            {
                                int _8124 = _18730 / 4;
                                int _8126 = spvSMod(_18730, 4);
                                float4 _8142 = _343._m29[_18629]._m7[_18730] * float4(_3780._m0 + (_5199 * _343._m29[_18629]._m2[_8124][_8126]), 1.0);
                                float _8145 = _8142.x * 0.5;
                                float _8146 = _8145 + 0.5;
                                float _8149 = _8142.y * 0.5;
                                float _8150 = 0.5 - _8149;
                                float _8152 = _8142.z;
                                float3 _8153 = float3(_8146, _8150, _8152);
                                float _8169 = _8041.x * 2.0;
                                float _8170 = fast::min(fast::min(_8146, _8150), fast::min(0.5 - _8145, _8149 + 0.5)) - _8169;
                                if ((isunordered(_8170, 0.0) || _8170 < 0.0))
                                {
                                    _18730++;
                                    continue;
                                }
                                float _8218 = float(_343._m29[_18629]._m4 + _18730);
                                int _18731;
                                float _18732;
                                _18732 = 0.0;
                                _18731 = -1;
                                float _18753;
                                for (; _18731 <= 1; _18732 = _18753, _18731++)
                                {
                                    _18753 = _18732;
                                    for (int _18751 = -1; _18751 <= 1; )
                                    {
                                        float4 _8245 = float4(_8153.xy + (float2(float(_18731), float(_18751)) * _8041), _8218, _8152);
                                        _18753 += _1727.sample_compare(_1727Smplr, _8245.xy, uint(rint(_8245.z)), _8152);
                                        _18751++;
                                        continue;
                                    }
                                }
                                float _8259 = _18732 * 0.111111111938953399658203125;
                                int _8190 = _18730 + 1;
                                bool _8196 = _343._m29[_18629]._m6 > 0.0;
                                float _18733;
                                if ((_8190 == _343._m29[_18629]._m3) && _8196)
                                {
                                    _18733 = mix(1.0, _8259, fast::clamp(_8170 / _343._m29[_18629]._m6, 0.0, 1.0));
                                }
                                else
                                {
                                    _18733 = _8259;
                                }
                                float _8066 = _8170 * 10.0;
                                bool _8068 = _8066 < 1.0;
                                bool _8075;
                                if (_8068)
                                {
                                    _8075 = _8190 < _343._m29[_18629]._m3;
                                }
                                else
                                {
                                    _8075 = _8068;
                                }
                                float _18743;
                                if (_8075)
                                {
                                    float4 _8284 = _343._m29[_18629]._m7[_8190] * float4(_3780._m0 + (_5199 * _343._m29[_18629]._m2[_8190 / 4][spvSMod(_8190, 4)]), 1.0);
                                    float _8287 = _8284.x * 0.5;
                                    float _8288 = _8287 + 0.5;
                                    float _8291 = _8284.y * 0.5;
                                    float _8292 = 0.5 - _8291;
                                    float _8294 = _8284.z;
                                    float3 _8295 = float3(_8288, _8292, _8294);
                                    float _8312 = fast::min(fast::min(_8288, _8292), fast::min(0.5 - _8287, _8291 + 0.5)) - _8169;
                                    float _18744;
                                    if (_8312 >= 0.0)
                                    {
                                        float _8360 = float(_343._m29[_18629]._m4 + _8190);
                                        int _18738;
                                        float _18739;
                                        _18739 = 0.0;
                                        _18738 = -1;
                                        float _18750;
                                        for (; _18738 <= 1; _18739 = _18750, _18738++)
                                        {
                                            _18750 = _18739;
                                            for (int _18748 = -1; _18748 <= 1; )
                                            {
                                                float4 _8387 = float4(_8295.xy + (float2(float(_18738), float(_18748)) * _8041), _8360, _8294);
                                                _18750 += _1727.sample_compare(_1727Smplr, _8387.xy, uint(rint(_8387.z)), _8294);
                                                _18748++;
                                                continue;
                                            }
                                        }
                                        float _8401 = _18739 * 0.111111111938953399658203125;
                                        float _18740;
                                        if (((_18730 + 2) == _343._m29[_18629]._m3) && _8196)
                                        {
                                            _18740 = mix(1.0, _8401, fast::clamp(_8312 / _343._m29[_18629]._m6, 0.0, 1.0));
                                        }
                                        else
                                        {
                                            _18740 = _8401;
                                        }
                                        _18744 = mix(_18740, _18733, _8066);
                                    }
                                    else
                                    {
                                        float _18745;
                                        if (_8196)
                                        {
                                            _18745 = mix(1.0, _18733, _8066);
                                        }
                                        else
                                        {
                                            _18745 = _18733;
                                        }
                                        _18744 = _18745;
                                    }
                                    _18743 = _18744;
                                }
                                else
                                {
                                    _18743 = _18733;
                                }
                                _18755 = _18743;
                                _18746 = true;
                                break;
                            }
                            else
                            {
                                _18755 = _18759;
                                _18746 = false;
                                break;
                            }
                        }
                        if (_18746)
                        {
                            _18754 = _18755;
                            break;
                        }
                        _18754 = 1.0;
                        break;
                    } while(false);
                    float _7875 = _18777 * _18754;
                    if (_7875 <= 0.0)
                    {
                        _19677 = _18754;
                        _19522 = _18631;
                        _19521 = _18630;
                        continue;
                    }
                    bool _7881 = !_7807;
                    bool _7887;
                    if (_7881)
                    {
                        _7887 = _343._m19 != 0;
                    }
                    else
                    {
                        _7887 = _7881;
                    }
                    bool _7893;
                    if (_7887)
                    {
                        _7893 = _4423 != 0.0;
                    }
                    else
                    {
                        _7893 = _7887;
                    }
                    float _18875;
                    if (_7893 && (_7945 > 0.0))
                    {
                        float _18830;
                        do
                        {
                            float3 _8439 = fast::normalize(float3(dot(_7829, _3780._m4), dot(_7829, _3780._m5), dot(_7829, _3780._m3)));
                            float2 _8452 = ((_8439.xy / float2(fast::max(_8439.z, 0.100000001490116119384765625))) * _4423) * _4423;
                            float _8458 = length(_8452) / exp2(_3797.y);
                            float _8560 = fast::clamp((_8458 - 0.5) * 0.666666686534881591796875, 0.0, 1.0);
                            if (_8560 <= 0.0)
                            {
                                _18830 = 1.0;
                                break;
                            }
                            float3 _8567 = float3(_17375, 1.0);
                            float4 _8569 = _992.sample(_992Smplr, _8567.xy, uint(rint(_8567.z)), level(_3797.y));
                            float _8570 = _8569.w;
                            float _8471 = 1.0 - _8570;
                            float _8474 = _8560 * _8471;
                            float _8491 = fast::clamp(ceil(((_8458 * _8474) * 2.0) * _343._m21), 1.0, 16.0 * _343._m21);
                            float3 _8508 = float3((_8452 * _8474) * (float2(1.0) / float2(int3(_992.get_width(), _992.get_height(), _992.get_array_size()).xy)), _8471) / float3(_8491);
                            float _18825;
                            float3 _18828;
                            _18828 = float3(_17375, _8570);
                            _18825 = 0.0;
                            int _18824 = 0;
                            for (;;)
                            {
                                bool _8520 = _18824 < int(_8491);
                                bool _8526;
                                if (_8520)
                                {
                                    _8526 = (_18825 * 32.0) < 1.0;
                                }
                                else
                                {
                                    _8526 = _8520;
                                }
                                if (_8526)
                                {
                                    float3 _8530 = _18828 + _8508;
                                    float3 _8577 = float3(_8530.xy, 1.0);
                                    _18828 = _8530;
                                    _18825 = fast::max(_18825, _992.sample(_992Smplr, _8577.xy, uint(rint(_8577.z)), level(_3797.y)).w - _8530.z);
                                    _18824++;
                                    continue;
                                }
                                else
                                {
                                    break;
                                }
                            }
                            _18830 = fast::clamp(1.0 - (_18825 * 32.0), 0.0, 1.0);
                            break;
                        } while(false);
                        float _7905 = _7875 * mix(1.0, _18830, _7945);
                        if (_7905 <= 0.0)
                        {
                            _19677 = _18754;
                            _19522 = _18631;
                            _19521 = _18630;
                            continue;
                        }
                        _18875 = _7905;
                    }
                    else
                    {
                        _18875 = _7875;
                    }
                    float3 _8600 = (_343._m29[_18629]._m1.xyz * _343._m29[_18629]._m1.w) * _343._m13;
                    float3 _8613 = powr(fast::max(mix(float3(dot(_8600, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _8600, float3(_343._m14)), float3(0.0)), float3(2.2000000476837158203125));
                    _19677 = _18754;
                    _19522 = _18631 + ((_8613 * _18727) * _18875);
                    _19521 = _18630 + (((_8613 * _18875) * _16733.xyz) * powr(fast::max(0.0, dot(fast::normalize(_7829 + _3785), _18561)), _18560.w));
                }
                _18638 = _18630;
                _18633 = _18631;
                _18632 = _5253;
            }
            else
            {
                _18638 = float3(0.0);
                _18633 = float3(0.0);
                _18632 = float3(0.0);
            }
            float3 _18647;
            float3 _18648;
            float3 _18649;
            if (_4802 > 0.0)
            {
                float3 _4840 = float3(_4802);
                bool _8665;
                if (_3719)
                {
                    _8665 = (_1016._m7 & 120) == 0;
                }
                else
                {
                    _8665 = _3719;
                }
                float3 _8668 = fast::normalize(_3780._m1);
                float3 _18635;
                _18635 = float3(0.0);
                float3 _19523;
                for (int _18634 = 0; _18634 < _343._m27; _18635 = _19523, _18634++)
                {
                    float _8681 = dot(_343._m29[_18634]._m0.xyz, _8668);
                    float _18705;
                    if (_8665)
                    {
                        _18705 = fast::max(0.0, _8681);
                    }
                    else
                    {
                        _18705 = abs(_8681);
                    }
                    if (_18705 <= 0.0)
                    {
                        _19523 = _18635;
                        continue;
                    }
                    float _18707;
                    if (_343._m29[_18634]._m5 > 0.0)
                    {
                        _18707 = mix(1.0, _1611.sample(_1611Smplr, (((_3780._m0.xy + (_343._m41.xy * (_343._m41.z - _3780._m0.z))) - _343._m40.xy) * _343._m40.zw), level(0.0)).x, _343._m29[_18634]._m5 * fast::clamp(1.0 - ((_3780._m0.z - _343._m41.z) * _343._m41.w), 0.0, 1.0));
                    }
                    else
                    {
                        _18707 = 1.0;
                    }
                    float _18720;
                    if (_18707 > 0.0)
                    {
                        float _18710;
                        do
                        {
                            int _8797 = _343._m29[_18634]._m3 - 1;
                            if (_8797 < 0)
                            {
                                _18710 = 1.0;
                                break;
                            }
                            float4 _8878 = _343._m29[_18634]._m7[_8797] * float4(_3780._m0 + (_8668 * _343._m29[_18634]._m2[_8797 / 4][spvSMod(_8797, 4)]), 1.0);
                            float _8881 = _8878.x * 0.5;
                            float _8882 = _8881 + 0.5;
                            float _8885 = _8878.y * 0.5;
                            float _8886 = 0.5 - _8885;
                            float _8888 = _8878.z;
                            float _8906 = fast::min(fast::min(_8882, _8886), fast::min(0.5 - _8881, _8885 + 0.5)) - ((float2(1.0) / float2(int3(_1727.get_width(), _1727.get_height(), _1727.get_array_size()).xy)).x * 2.0);
                            if ((isunordered(_8906, 0.0) || _8906 < 0.0))
                            {
                                _18710 = 1.0;
                                break;
                            }
                            float4 _8833 = float4(_8882, _8886, float(_343._m29[_18634]._m4 + _8797), _8888);
                            float _8835 = _1727.sample_compare(_1727Smplr, _8833.xy, uint(rint(_8833.z)), _8888);
                            float _18709;
                            if (_343._m29[_18634]._m6 > 0.0)
                            {
                                _18709 = mix(1.0, _8835, fast::clamp(_8906 / _343._m29[_18634]._m6, 0.0, 1.0));
                            }
                            else
                            {
                                _18709 = _8835;
                            }
                            _18710 = _18709;
                            break;
                        } while(false);
                        _18720 = _18707 * _18710;
                    }
                    else
                    {
                        _18720 = _18707;
                    }
                    float3 _8928 = (_343._m29[_18634]._m1.xyz * _343._m29[_18634]._m1.w) * _343._m13;
                    _19523 = _18635 + ((powr(fast::max(mix(float3(dot(_8928, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _8928, float3(_343._m14)), float3(0.0)), float3(2.2000000476837158203125)) * _18705) * _18720);
                }
                _18649 = mix(_18632, _3780._m9, _4840);
                _18648 = mix(_18633, _3780._m10 + _18635, _4840);
                _18647 = _18638 * (1.0 - _4802);
            }
            else
            {
                _18649 = _18632;
                _18648 = _18633;
                _18647 = _18638;
            }
            float4 _3870 = out.m_3714;
            float3 _8962 = powr(fast::max((powr(fast::max(_3870.xyz, float3(0.0)), float3(2.2000000476837158203125)) * (_18649 + _18648)) + _18647, float3(0.0)), float3(0.4545454680919647216796875));
            out.m_3714.x = _8962.x;
            out.m_3714.y = _8962.y;
            out.m_3714.z = _8962.z;
            float _8970 = _343._m6.w * _343._m34;
            float3 _9044 = transpose(float3x3(_343._m2[0].xyz, _343._m2[1].xyz, _343._m2[2].xyz)) * _343._m2[3].xyz;
            float3 _9045 = -_9044;
            float _8997 = _9045.z;
            float _9001 = fast::min(_8997, _3780._m0.z);
            float _9005 = fast::max(_8997, _3780._m0.z);
            float _9008 = _9005 - _9001;
            float _18696;
            if (_9008 > 1.0)
            {
                _18696 = ((fast::min(_9005, _343._m35) - fast::min(_9001, _343._m35)) + (_343._m37 * (exp((-fast::max(fast::max(_9001, _343._m35) - _343._m35, 0.0)) / _343._m37) - exp((-fast::max(fast::max(_9005, _343._m35) - _343._m35, 0.0)) / _343._m37)))) / _9008;
            }
            else
            {
                _18696 = exp((-fast::max((0.5 * (_9001 + _9005)) - _343._m35, 0.0)) / _343._m37);
            }
            float4 _3891 = out.m_3714;
            float3 _3898 = mix(_3891.xyz, _343._m6.xyz, float3(_8970 * smoothstep(_343._m7.x, fast::max(_343._m7.y, _343._m7.x + 1.0), _3790 * mix(_18696, 1.0, _343._m36))));
            out.m_3714.x = _3898.x;
            out.m_3714.y = _3898.y;
            out.m_3714.z = _3898.z;
            float _18701;
            do
            {
                if (_343._m6.w <= 0.0)
                {
                    _18701 = 0.0;
                    break;
                }
                float _18697;
                do
                {
                    if (_343._m28.y <= 0.0)
                    {
                        _18697 = 0.0;
                        break;
                    }
                    _18697 = smoothstep(_343._m28.x, fast::max(_343._m28.y, _343._m28.x + 1.0), distance(_9045, _3780._m0));
                    break;
                } while(false);
                float _18700;
                do
                {
                    if (_343._m7.w <= 0.0)
                    {
                        _18700 = 0.0;
                        break;
                    }
                    float _18699;
                    _18699 = 0.0;
                    for (int _18698 = 0; _18698 < 16; )
                    {
                        float2 _9212 = mix(_9045.xy, _3780._m0.xy, float2((float(_18698) + 0.5) * 0.0625));
                        float2 _9223 = fast::min(_9212 - _343._m8.xy, _343._m8.zw - _9212);
                        _18699 += (1.0 - smoothstep(0.0, _343._m7.w, fast::min(_9223.x, _9223.y)));
                        _18698++;
                        continue;
                    }
                    _18700 = 1.0 - exp(-(((_18699 * 0.375) * distance(_9045.xy, _3780._m0.xy)) / _343._m7.w));
                    break;
                } while(false);
                _18701 = _343._m6.w * fast::max(_18697, _18700);
                break;
            } while(false);
            if (_18701 > 0.0)
            {
                float4 _3914 = out.m_3714;
                float3 _9263 = fast::normalize(_3780._m0 + _9044);
                float4 _9297 = _915.sample(_915Smplr, float3(-_9263.x, _9263.yz));
                float _9320 = fast::max(dot(_9263, _343._m31.xyz), 0.0);
                float _9324 = 1.0 - abs(_9263.z);
                float _18703;
                do
                {
                    if (_343._m7.z <= 0.0)
                    {
                        _18703 = 0.0;
                        break;
                    }
                    float3 _9379 = fast::normalize(_9263);
                    float _9381 = _9379.z;
                    float _18702;
                    if (_9381 > 0.0)
                    {
                        _18702 = fast::clamp((fast::max(_343._m35 - _8997, 0.0) + (_343._m37 * exp((-fast::max(fast::max(_8997, _343._m35) - _343._m35, 0.0)) / _343._m37))) / (_9381 * _343._m7.y), 0.0, 1.0);
                    }
                    else
                    {
                        _18702 = 1.0;
                    }
                    _18703 = (_8970 * (1.0 - smoothstep(0.0, _343._m7.z, _9381))) * mix(_18702, 1.0, _343._m36);
                    break;
                } while(false);
                float3 _3922 = mix(_3914.xyz, mix((_9297.xyz * _343._m30.xyz) + (_343._m33.xyz * ((((((_9320 * _9320) * _9320) * _9320) * _9324) * _9324) + (0.5 * powr(_9320, 64.0)))), _343._m6.xyz, float3(fast::max(_18703, _343._m6.w * _343._m30.w))), float3(_18701));
                out.m_3714.x = _3922.x;
                out.m_3714.y = _3922.y;
                out.m_3714.z = _3922.z;
            }
        }
        else
        {
            bool _3935 = (_1016._m14 & 6291456) != 0;
            bool _3941;
            if (_3935)
            {
                _3941 = _3028._m2 >= 0;
            }
            else
            {
                _3941 = _3935;
            }
            bool _3949;
            if (_3941)
            {
                _3949 = _3028._m3 != 0;
            }
            else
            {
                _3949 = _3941;
            }
            float2 _17378;
            if (_3941)
            {
                _17378 = gl_FragCoord.xy / float2(_343._m0.zw);
            }
            else
            {
                _17378 = _17375;
            }
            float2 _17385;
            if (_3949)
            {
                float2 _16983 = _17378;
                _16983.x = 1.0 - _17378.x;
                _17385 = _16983;
            }
            else
            {
                _17385 = _17378;
            }
            bool _3981;
            if (_3941)
            {
                _3981 = (_1016._m14 & 16384) == 16384;
            }
            else
            {
                _3981 = _3941;
            }
            float2 _17386;
            if (_3981)
            {
                float3 _3987 = fast::normalize(_3780._m3);
                float3 _9466 = float3(_17375, 1.0);
                float4 _9467 = _992.sample(_992Smplr, _9466.xy, uint(rint(_9466.z)));
                float2 _4019 = (fast::normalize(float3x3(_3780._m4, _3780._m5, _3987) * (((_9467.xyz * 2.0) - float3(1.0)) * float3(_1016._m9, _1016._m9, 1.0))) - _3987).xy * _1016._m23;
                float _4022 = -_4019.y;
                float2 _16986 = _4019;
                _16986.y = _4022;
                float2 _17382;
                if (_3949)
                {
                    _17382 = float2(-_4019.x, _4022);
                }
                else
                {
                    _17382 = _16986;
                }
                _17386 = _17385 + _17382;
            }
            else
            {
                _17386 = _17385;
            }
            float2 _17391;
            if ((_1016._m14 & 32768) == 32768)
            {
                float4 _4065 = _4052.sample(_4052Smplr, (select(_17386, _3780._m6, bool2(_3941)) + float2((float(_343._m11) * _1016._m6.x) * 0.00012500000593718141317367553710938)));
                float2 _4071 = (_4065.xy - float2(0.5)) * _1016._m6.y;
                float2 _17392;
                if (_3941)
                {
                    float2 _4078 = dfdx(_3780._m6);
                    float2 _4082 = dfdy(_3780._m6);
                    float _4085 = _4078.x;
                    float _4087 = _4082.y;
                    float _4090 = _4082.x;
                    float _4092 = _4078.y;
                    float _4094 = (_4085 * _4087) - (_4090 * _4092);
                    float2 _17393;
                    if (abs(_4094) > 9.9999999600419720025001879548654e-13)
                    {
                        float _4105 = _4071.x;
                        float _4110 = _4071.y;
                        float2 _4127 = float2((_4087 * _4105) - (_4090 * _4110), (_4085 * _4110) - (_4092 * _4105)) / float2(_4094);
                        float2 _17389;
                        if (_3949)
                        {
                            float2 _17004 = _4127;
                            _17004.x = -_4127.x;
                            _17389 = _17004;
                        }
                        else
                        {
                            _17389 = _4127;
                        }
                        _17393 = _17386 + (_17389 / float2(_343._m0.zw));
                    }
                    else
                    {
                        _17393 = _17386;
                    }
                    _17392 = _17393;
                }
                else
                {
                    _17392 = _17386 + _4071;
                }
                _17391 = _17392;
            }
            else
            {
                _17391 = _17386;
            }
            float4 _17397;
            if (_3941)
            {
                float3 _4157 = float3(_17391, float(_3028._m2));
                _17397 = float4(_3761.sample(_3761Smplr, _4157.xy, uint(rint(_4157.z))).xyz, 1.0);
            }
            else
            {
                float4 _17398;
                if ((_1016._m14 & 33554432) == 33554432)
                {
                    float3 _9537 = transpose(float3x3(_343._m2[0].xyz, _343._m2[1].xyz, _343._m2[2].xyz)) * _343._m2[3].xyz;
                    float3 _9538 = -_9537;
                    float3 _9493 = fast::normalize(_3780._m0 + _9537);
                    float3 _9498 = faceforward(fast::normalize(_3780._m1), _9493, _3780._m1);
                    float _9503 = fast::clamp(1.0 + dot(_9498, _9493), 0.0, 1.0);
                    float3 _9506 = reflect(_9493, _9498);
                    float4 _9554 = _915.sample(_915Smplr, float3(-_9506.x, _9506.yz));
                    float _9577 = fast::max(dot(_9506, _343._m31.xyz), 0.0);
                    float _9581 = 1.0 - abs(_9506.z);
                    float _17396;
                    do
                    {
                        if (_343._m7.z <= 0.0)
                        {
                            _17396 = 0.0;
                            break;
                        }
                        float3 _9636 = fast::normalize(_9506);
                        float _9638 = _9636.z;
                        float _17395;
                        if (_9638 > 0.0)
                        {
                            float _9642 = _9538.z;
                            _17395 = fast::clamp((fast::max(_343._m35 - _9642, 0.0) + (_343._m37 * exp((-fast::max(fast::max(_9642, _343._m35) - _343._m35, 0.0)) / _343._m37))) / (_9638 * _343._m7.y), 0.0, 1.0);
                        }
                        else
                        {
                            _17395 = 1.0;
                        }
                        _17396 = ((_343._m6.w * _343._m34) * (1.0 - smoothstep(0.0, _343._m7.z, _9638))) * mix(_17395, 1.0, _343._m36);
                        break;
                    } while(false);
                    float3 _9565 = mix((_9554.xyz * _343._m30.xyz) + (_343._m33.xyz * ((((((_9577 * _9577) * _9577) * _9577) * _9581) * _9581) + (0.5 * powr(_9577, 64.0)))), _343._m6.xyz, float3(fast::max(_17396, _343._m6.w * _343._m30.w)));
                    _17398 = float4(_9565, mix(0.07999999821186065673828125, 1.0, (((_9503 * _9503) * _9503) * _9503) * _9503));
                }
                else
                {
                    float4 _17394;
                    do
                    {
                        if ((_1016._m14 & 2048) == 2048)
                        {
                            _17394 = mix(_1149.sample(_1149Smplr, _17391), _1153.sample(_1153Smplr, _17391), float4(_1016._m21));
                            break;
                        }
                        _17394 = _1149.sample(_1149Smplr, _17391);
                        break;
                    } while(false);
                    _17398 = _17394;
                }
                _17397 = _17398;
            }
            float4 _4190 = _17397 * _3780._m8;
            float4 _17401;
            if (_343._m26 == 2)
            {
                float3 _17399;
                do
                {
                    int3 _9800 = clamp(int3(floor(((_3780._m0 - _343._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_343._m5._m3.xyz) - int3(1));
                    int _9827 = (((((_9800.z * int(_343._m5._m3.y)) + _9800.y) * int(_343._m5._m3.x)) + _9800.x) * 2) + 1;
                    if (_1344._m0[_9827] < 3)
                    {
                        _17399 = float3(0.0, 0.20000000298023223876953125, 1.0);
                        break;
                    }
                    else
                    {
                        if (_1344._m0[_9827] < 6)
                        {
                            _17399 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                            break;
                        }
                        else
                        {
                            if (_1344._m0[_9827] < 9)
                            {
                                _17399 = float3(1.0, 0.60000002384185791015625, 0.0);
                                break;
                            }
                        }
                    }
                    _17399 = float3(1.0, 0.100000001490116119384765625, 0.0);
                    break;
                } while(false);
                float3 _9749 = _17399 * (0.5 + dot(_4190.xyz, float3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625)));
                float4 _17016 = _4190;
                _17016.x = _9749.x;
                _17016.y = _9749.y;
                _17016.z = _9749.z;
                _17401 = _17016;
            }
            else
            {
                _17401 = _4190;
            }
            out.m_3714 = _17401;
            if ((_1016._m14 & 65536) == 65536)
            {
                float _9846 = _3790 - _343._m17;
                float _9848 = fast::clamp(_9846 * 0.0078125, 0.0, 1.0);
                float3 _17780;
                float3 _17781;
                float3 _17786;
                if (_9848 < 1.0)
                {
                    float4 _17708;
                    float3 _17709;
                    if ((_1016._m14 & 131072) == 131072)
                    {
                        _17709 = fast::normalize(_3780._m3);
                        _17708 = float4(_17401.xyz, powr(1.0 + _1016._m11, 4.0));
                    }
                    else
                    {
                        float3 _9980 = float3(_17375, 1.0);
                        float3 _9991 = float3(_1016._m9, _1016._m9, 1.0);
                        float3 _10015 = float3(_17375, 2.0);
                        float4 _10016 = _992.sample(_992Smplr, _10015.xy, uint(rint(_10015.z)));
                        float2 _10048;
                        _10048.x = _992.calculate_clamped_lod(_992Smplr, _17375);
                        _10048.y = _992.calculate_unclamped_lod(_992Smplr, _17375);
                        float _10070 = powr(1.0 + (_1016._m11 * _10016.w), 4.0);
                        _17709 = fast::normalize(float3x3(_3780._m4, _3780._m5, _3780._m3) * (((_992.sample(_992Smplr, _9980.xy, uint(rint(_9980.z))).xyz * 2.0) - float3(1.0)) * _9991));
                        _17708 = float4(_10016.xyz * _1016._m10, _10070 * fast::min(1.0 / (1.0 + (_10070 * ((1.0 / fast::clamp(length(((_992.sample(_992Smplr, _9980.xy, uint(rint(_9980.z)), level(0.0)).xyz * 2.0) - float3(1.0)) * _9991), 0.0, 1.0)) - 1.0))), 1.0 / (1.0 + (_10070 * ((1.0 / fast::clamp(length(((_992.sample(_992Smplr, _9980.xy, uint(rint(_9980.z)), level(fast::max(1.0, _10048.x))).xyz * 2.0) - float3(1.0)) * _9991), 0.0, 1.0)) - 1.0)))));
                    }
                    float3 _10122 = powr(fast::max(_17708.xyz, float3(0.0)), float3(2.2000000476837158203125));
                    float4 _17031;
                    _17031.x = _10122.x;
                    _17031.y = _10122.y;
                    _17031.z = _10122.z;
                    float _10130 = fract(sin(dot(_3780._m0, float3(12.98980045318603515625, 78.233001708984375, 45.16400146484375))) * 43758.546875) * 6.28318500518798828125;
                    float _9860 = sin(_10130);
                    float _9862 = cos(_10130);
                    float3 _10245 = fast::normalize(_3780._m1);
                    float _10266 = 0.5 * _10245.z;
                    float4 _10304 = _1433.sample(_1433Smplr, _3780._m7);
                    float4 _10311 = _1433.sample(_1433Smplr, _3780._m7);
                    float _10276 = fast::max(0.25, _10304.y) * (1.0 - (_10311.x * _343._m16));
                    float3 _17711;
                    _17711 = float3(0.0);
                    for (int _17710 = 0; _17710 < _343._m27; )
                    {
                        float3 _10364 = (_343._m29[_17710]._m1.xyz * _343._m29[_17710]._m1.w) * _343._m13;
                        _17711 += (powr(fast::max(mix(float3(dot(_10364, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _10364, float3(_343._m14)), float3(0.0)), float3(2.2000000476837158203125)) * fast::max(_343._m29[_17710]._m0.z, 0.0));
                        _17710++;
                        continue;
                    }
                    float3 _10299 = (powr(fast::max((powr(float3(2.0) + _915.sample(_915Smplr, _10245, level(6.0)).xyz, float3(2.0)) * float3(_343._m12)) * _10276, float3(0.0)), float3(2.2000000476837158203125)) * mix(0.5, 1.0, 0.5 + _10266)) + (((_17711 * float3(0.1500000059604644775390625, 0.1599999964237213134765625, 0.0900000035762786865234375)) * powr(fast::max(float3(_10276), float3(0.0)), float3(2.2000000476837158203125))) * (0.5 - _10266));
                    float3 _17723;
                    float3 _17726;
                    if (_343._m23 == 0)
                    {
                        int3 _10405 = clamp(int3(floor(((_3780._m0 - _343._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_343._m5._m3.xyz) - int3(1));
                        int _10426 = ((((_10405.z * int(_343._m5._m3.y)) + _10405.y) * int(_343._m5._m3.x)) + _10405.x) * 2;
                        int _10432 = _10426 + 1;
                        float3 _17724;
                        float3 _17727;
                        _17727 = float3(0.0);
                        _17724 = float3(0.0);
                        float3 _18469;
                        float3 _18470;
                        for (int _17712 = 0; _17712 < _1344._m0[_10432]; _17727 = _18470, _17724 = _18469, _17712++)
                        {
                            int _10175 = _1344._m0[_10426] + _17712;
                            do
                            {
                                float3 _10472 = _2991._m1[_1361._m0[_10175]]._m0.xyz - _3780._m0;
                                float _10481 = fast::clamp(1.0 - (length(_10472) / _2991._m1[_1361._m0[_10175]]._m0.w), 0.0, 1.0);
                                if (_10481 <= 0.0)
                                {
                                    _18470 = _17727;
                                    _18469 = _17724;
                                    break;
                                }
                                float3 _10495 = fast::normalize(_343._m2 * float4(_10472, 0.0)).xyz;
                                bool _10506 = _1016._m14 != 0;
                                float _10510 = dot(_10495, _17709);
                                float _18285;
                                if ((((_1016._m7 & 112) != int(0u)) || ((_1016._m7 & 8) != int(0u))) || _10506)
                                {
                                    _18285 = abs(_10510);
                                }
                                else
                                {
                                    _18285 = fast::max(0.0, _10510);
                                }
                                if ((_10481 * _18285) <= 0.0)
                                {
                                    _18470 = _17727;
                                    _18469 = _17724;
                                    break;
                                }
                                float3 _10602 = (_2991._m1[_1361._m0[_10175]]._m1.xyz * _2991._m1[_1361._m0[_10175]]._m1.w) * _343._m13;
                                float3 _10615 = powr(fast::max(mix(float3(dot(_10602, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _10602, float3(_343._m14)) * _10481, float3(0.0)), float3(2.2000000476837158203125));
                                float _18343;
                                do
                                {
                                    if (_2991._m1[_1361._m0[_10175]]._m2.x < 0.0)
                                    {
                                        _18343 = 1.0;
                                        break;
                                    }
                                    float2 _10678 = float2(int2(_2169.get_width(), _2169.get_height()));
                                    float2 _10685 = _2991._m1[_1361._m0[_10175]]._m2 / _10678;
                                    float3 _10695 = _3780._m0 - _2991._m1[_1361._m0[_10175]]._m0.xyz;
                                    float _10707 = ((_2991._m1[_1361._m0[_10175]]._m0.w * 3.0) * (length(_10695) / _2991._m1[_1361._m0[_10175]]._m0.w)) * 0.004999999888241291046142578125;
                                    float3 _10729 = (_3780._m0 + ((_3780._m1 * _10707) * (1.0 - fast::max(dot(_3780._m1, fast::normalize(-_10695)), 0.0)))) - _2991._m1[_1361._m0[_10175]]._m0.xyz;
                                    float _10735 = length(_10729) / _2991._m1[_1361._m0[_10175]]._m0.w;
                                    float3 _10866 = abs(_10729);
                                    float _10868 = _10866.x;
                                    float _10870 = _10866.y;
                                    bool _10871 = _10868 >= _10870;
                                    bool _10879;
                                    if (_10871)
                                    {
                                        _10879 = _10868 >= _10866.z;
                                    }
                                    else
                                    {
                                        _10879 = _10871;
                                    }
                                    int _18288;
                                    if (_10879)
                                    {
                                        _18288 = (_10729.x > 0.0) ? 0 : 1;
                                    }
                                    else
                                    {
                                        bool _10905 = _10870 >= _10868;
                                        bool _10913;
                                        if (_10905)
                                        {
                                            _10913 = _10870 >= _10866.z;
                                        }
                                        else
                                        {
                                            _10913 = _10905;
                                        }
                                        int _18290;
                                        if (_10913)
                                        {
                                            _18290 = (_10729.y > 0.0) ? 2 : 3;
                                        }
                                        else
                                        {
                                            _18290 = (_10729.z > 0.0) ? 4 : 5;
                                        }
                                        _18288 = _18290;
                                    }
                                    float3 _18293;
                                    float3 _18298;
                                    if (_18288 == 0)
                                    {
                                        _18298 = float3(0.0, -1.0, 0.0);
                                        _18293 = float3(0.0, 0.0, -1.0);
                                    }
                                    else
                                    {
                                        float3 _18294;
                                        float3 _18299;
                                        if (_18288 == 1)
                                        {
                                            _18299 = float3(0.0, -1.0, 0.0);
                                            _18294 = float3(0.0, 0.0, 1.0);
                                        }
                                        else
                                        {
                                            float3 _18295;
                                            float3 _18300;
                                            if (_18288 == 2)
                                            {
                                                _18300 = float3(0.0, 0.0, 1.0);
                                                _18295 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                bool _10977 = _18288 == 3;
                                                float3 _18296;
                                                if (_10977)
                                                {
                                                    _18296 = float3(1.0, 0.0, 0.0);
                                                }
                                                else
                                                {
                                                    _18296 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_18288 == 4));
                                                }
                                                _18300 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_10977));
                                                _18295 = _18296;
                                            }
                                            _18299 = _18300;
                                            _18294 = _18295;
                                        }
                                        _18298 = _18299;
                                        _18293 = _18294;
                                    }
                                    float2 _10747 = float2(0.5) / _10678;
                                    float2 _10750 = _10685 + _10747;
                                    float2 _10756 = (_10685 + float2(0.03125)) - _10747;
                                    float _10763 = _10481 * fast::clamp(1.0 - (_3790 * 0.00048828125), 0.0, 1.0);
                                    int _18303;
                                    if (_10763 > 0.300000011920928955078125)
                                    {
                                        _18303 = 1;
                                    }
                                    else
                                    {
                                        _18303 = (_10763 > 0.100000001490116119384765625) ? 2 : 4;
                                    }
                                    int _10776 = max(1, (_343._m18 / _18303));
                                    float _18305;
                                    _18305 = 0.0;
                                    float _10850;
                                    for (int _18304 = 0; _18304 < _10776; _18305 = _10850, _18304++)
                                    {
                                        float3 _10822 = _10729 + (((_18293 * ((_9862 * _2436[_18304].x) - (_9860 * _2436[_18304].y))) - (_18298 * ((_9860 * _2436[_18304].x) + (_9862 * _2436[_18304].y)))) * _10707);
                                        float3 _10994 = abs(_10822);
                                        float _10996 = _10994.x;
                                        float _10998 = _10994.y;
                                        bool _10999 = _10996 >= _10998;
                                        bool _11007;
                                        if (_10999)
                                        {
                                            _11007 = _10996 >= _10994.z;
                                        }
                                        else
                                        {
                                            _11007 = _10999;
                                        }
                                        float _18306;
                                        float _18311;
                                        float _18316;
                                        int _18321;
                                        if (_11007)
                                        {
                                            bool _11013 = _10822.x > 0.0;
                                            float _18307;
                                            if (_11013)
                                            {
                                                _18307 = -_10822.z;
                                            }
                                            else
                                            {
                                                _18307 = _10822.z;
                                            }
                                            _18321 = _11013 ? 0 : 1;
                                            _18316 = _10996;
                                            _18311 = -_10822.y;
                                            _18306 = _18307;
                                        }
                                        else
                                        {
                                            bool _11033 = _10998 >= _10996;
                                            bool _11041;
                                            if (_11033)
                                            {
                                                _11041 = _10998 >= _10994.z;
                                            }
                                            else
                                            {
                                                _11041 = _11033;
                                            }
                                            float _18308;
                                            float _18313;
                                            float _18318;
                                            int _18323;
                                            if (_11041)
                                            {
                                                bool _11047 = _10822.y > 0.0;
                                                float _18314;
                                                if (_11047)
                                                {
                                                    _18314 = _10822.z;
                                                }
                                                else
                                                {
                                                    _18314 = -_10822.z;
                                                }
                                                _18323 = _11047 ? 2 : 3;
                                                _18318 = _10998;
                                                _18313 = _18314;
                                                _18308 = _10822.x;
                                            }
                                            else
                                            {
                                                bool _11065 = _10822.z > 0.0;
                                                float _18310;
                                                if (_11065)
                                                {
                                                    _18310 = _10822.x;
                                                }
                                                else
                                                {
                                                    _18310 = -_10822.x;
                                                }
                                                _18323 = _11065 ? 4 : 5;
                                                _18318 = _10994.z;
                                                _18313 = -_10822.y;
                                                _18308 = _18310;
                                            }
                                            _18321 = _18323;
                                            _18316 = _18318;
                                            _18311 = _18313;
                                            _18306 = _18308;
                                        }
                                        float2 _11090 = (float2(_18306, _18311) / float2(2.0 * _18316)) + float2(0.5);
                                        _11090.y = 1.0 - _11090.y;
                                        float3 _10846 = float3(fast::clamp(_10685 + (_11090 * float2(0.03125)), _10750, _10756), _10735);
                                        float _18326;
                                        do
                                        {
                                            if (_18321 == 0)
                                            {
                                                _18326 = _2169.sample_compare(_2169Smplr, _10846.xy, _10735);
                                                break;
                                            }
                                            else
                                            {
                                                if (_18321 == 1)
                                                {
                                                    _18326 = _2180.sample_compare(_2180Smplr, _10846.xy, _10735);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_18321 == 2)
                                                    {
                                                        _18326 = _2191.sample_compare(_2191Smplr, _10846.xy, _10735);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_18321 == 3)
                                                        {
                                                            _18326 = _2202.sample_compare(_2202Smplr, _10846.xy, _10735);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            if (_18321 == 4)
                                                            {
                                                                _18326 = _2213.sample_compare(_2213Smplr, _10846.xy, _10735);
                                                                break;
                                                            }
                                                            else
                                                            {
                                                                _18326 = _2220.sample_compare(_2220Smplr, _10846.xy, _10735);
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
                                        _10850 = _18305 + _18326;
                                    }
                                    _18343 = _18305 / float(_10776);
                                    break;
                                } while(false);
                                if (_18343 <= 0.0)
                                {
                                    _18470 = _17727;
                                    _18469 = _17724;
                                    break;
                                }
                                bool _10543 = !_10506;
                                bool _10549;
                                if (_10543)
                                {
                                    _10549 = _343._m19 != 0;
                                }
                                else
                                {
                                    _10549 = _10543;
                                }
                                float _18456;
                                if (_10549)
                                {
                                    float _18423;
                                    do
                                    {
                                        float3 _11184 = fast::normalize(float3(dot(_10495, _3780._m4), dot(_10495, _3780._m5), dot(_10495, _3780._m3)));
                                        float2 _11197 = ((_11184.xy / float2(fast::max(_11184.z, 0.100000001490116119384765625))) * _4423) * _4423;
                                        float _11203 = length(_11197) / exp2(_3797.y);
                                        float _11305 = fast::clamp((_11203 - 0.5) * 0.666666686534881591796875, 0.0, 1.0);
                                        if (_11305 <= 0.0)
                                        {
                                            _18423 = 1.0;
                                            break;
                                        }
                                        float3 _11312 = float3(_17375, 1.0);
                                        float4 _11314 = _992.sample(_992Smplr, _11312.xy, uint(rint(_11312.z)), level(_3797.y));
                                        float _11315 = _11314.w;
                                        float _11216 = 1.0 - _11315;
                                        float _11219 = _11305 * _11216;
                                        float _11236 = fast::clamp(ceil(((_11203 * _11219) * 2.0) * _343._m21), 1.0, 16.0 * _343._m21);
                                        float3 _11253 = float3((_11197 * _11219) * (float2(1.0) / float2(int3(_992.get_width(), _992.get_height(), _992.get_array_size()).xy)), _11216) / float3(_11236);
                                        float _18418;
                                        float3 _18421;
                                        _18421 = float3(_17375, _11315);
                                        _18418 = 0.0;
                                        int _18417 = 0;
                                        for (;;)
                                        {
                                            bool _11265 = _18417 < int(_11236);
                                            bool _11271;
                                            if (_11265)
                                            {
                                                _11271 = (_18418 * 32.0) < 1.0;
                                            }
                                            else
                                            {
                                                _11271 = _11265;
                                            }
                                            if (_11271)
                                            {
                                                float3 _11275 = _18421 + _11253;
                                                float3 _11322 = float3(_11275.xy, 1.0);
                                                _18421 = _11275;
                                                _18418 = fast::max(_18418, _992.sample(_992Smplr, _11322.xy, uint(rint(_11322.z)), level(_3797.y)).w - _11275.z);
                                                _18417++;
                                                continue;
                                            }
                                            else
                                            {
                                                break;
                                            }
                                        }
                                        _18423 = fast::clamp(1.0 - (_18418 * 32.0), 0.0, 1.0);
                                        break;
                                    } while(false);
                                    float _10556 = _18343 * _18423;
                                    if (_10556 <= 0.0)
                                    {
                                        _18470 = _17727;
                                        _18469 = _17724;
                                        break;
                                    }
                                    _18456 = _10556;
                                }
                                else
                                {
                                    _18456 = _18343;
                                }
                                _18470 = _17727 + ((_10615 * _18285) * _18456);
                                _18469 = _17724 + (((_10615 * _18456) * _17031.xyz) * powr(fast::max(0.0, dot(fast::normalize(_10495 + _3785), _17709)), _17708.w));
                                break;
                            } while(false);
                        }
                        _17726 = _17727;
                        _17723 = _17724;
                    }
                    else
                    {
                        _17726 = float3(0.0);
                        _17723 = float3(0.0);
                    }
                    float3 _17722;
                    float3 _17725;
                    _17725 = _17726;
                    _17722 = _17723;
                    spvUnsafeArray<uint4, 4> _10143;
                    float3 _19327;
                    float3 _19328;
                    for (int _17713 = 0; _17713 < _3021._m0; _17725 = _19328, _17722 = _19327, _17713++)
                    {
                        _10143[0] = _3028._m1[0u];
                        _10143[1] = _3028._m1[1u];
                        _10143[2] = _3028._m1[2u];
                        _10143[3] = _3028._m1[3u];
                        if ((_10143[_17713 >> 7][(_17713 >> 5) & 3] & (1u << uint(_17713 & 31))) != 0u)
                        {
                            float3 _18252;
                            float3 _18253;
                            do
                            {
                                float3 _11398 = _3021._m1[_17713]._m0.xyz - _3780._m0;
                                float _11407 = fast::clamp(1.0 - (length(_11398) / _3021._m1[_17713]._m0.w), 0.0, 1.0);
                                if (_11407 <= 0.0)
                                {
                                    _18253 = _17725;
                                    _18252 = _17722;
                                    break;
                                }
                                float3 _11421 = fast::normalize(_343._m2 * float4(_11398, 0.0)).xyz;
                                bool _11432 = _1016._m14 != 0;
                                float _11436 = dot(_11421, _17709);
                                float _18068;
                                if ((((_1016._m7 & 112) != int(0u)) || ((_1016._m7 & 8) != int(0u))) || _11432)
                                {
                                    _18068 = abs(_11436);
                                }
                                else
                                {
                                    _18068 = fast::max(0.0, _11436);
                                }
                                if ((_11407 * _18068) <= 0.0)
                                {
                                    _18253 = _17725;
                                    _18252 = _17722;
                                    break;
                                }
                                float3 _11528 = (_3021._m1[_17713]._m1.xyz * _3021._m1[_17713]._m1.w) * _343._m13;
                                float3 _11541 = powr(fast::max(mix(float3(dot(_11528, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _11528, float3(_343._m14)) * _11407, float3(0.0)), float3(2.2000000476837158203125));
                                float _18126;
                                do
                                {
                                    if (_3021._m1[_17713]._m2.x < 0.0)
                                    {
                                        _18126 = 1.0;
                                        break;
                                    }
                                    float2 _11604 = float2(int2(_2169.get_width(), _2169.get_height()));
                                    float2 _11611 = _3021._m1[_17713]._m2 / _11604;
                                    float3 _11621 = _3780._m0 - _3021._m1[_17713]._m0.xyz;
                                    float _11633 = ((_3021._m1[_17713]._m0.w * 3.0) * (length(_11621) / _3021._m1[_17713]._m0.w)) * 0.004999999888241291046142578125;
                                    float3 _11655 = (_3780._m0 + ((_3780._m1 * _11633) * (1.0 - fast::max(dot(_3780._m1, fast::normalize(-_11621)), 0.0)))) - _3021._m1[_17713]._m0.xyz;
                                    float _11661 = length(_11655) / _3021._m1[_17713]._m0.w;
                                    float3 _11792 = abs(_11655);
                                    float _11794 = _11792.x;
                                    float _11796 = _11792.y;
                                    bool _11797 = _11794 >= _11796;
                                    bool _11805;
                                    if (_11797)
                                    {
                                        _11805 = _11794 >= _11792.z;
                                    }
                                    else
                                    {
                                        _11805 = _11797;
                                    }
                                    int _18071;
                                    if (_11805)
                                    {
                                        _18071 = (_11655.x > 0.0) ? 0 : 1;
                                    }
                                    else
                                    {
                                        bool _11831 = _11796 >= _11794;
                                        bool _11839;
                                        if (_11831)
                                        {
                                            _11839 = _11796 >= _11792.z;
                                        }
                                        else
                                        {
                                            _11839 = _11831;
                                        }
                                        int _18073;
                                        if (_11839)
                                        {
                                            _18073 = (_11655.y > 0.0) ? 2 : 3;
                                        }
                                        else
                                        {
                                            _18073 = (_11655.z > 0.0) ? 4 : 5;
                                        }
                                        _18071 = _18073;
                                    }
                                    float3 _18076;
                                    float3 _18081;
                                    if (_18071 == 0)
                                    {
                                        _18081 = float3(0.0, -1.0, 0.0);
                                        _18076 = float3(0.0, 0.0, -1.0);
                                    }
                                    else
                                    {
                                        float3 _18077;
                                        float3 _18082;
                                        if (_18071 == 1)
                                        {
                                            _18082 = float3(0.0, -1.0, 0.0);
                                            _18077 = float3(0.0, 0.0, 1.0);
                                        }
                                        else
                                        {
                                            float3 _18078;
                                            float3 _18083;
                                            if (_18071 == 2)
                                            {
                                                _18083 = float3(0.0, 0.0, 1.0);
                                                _18078 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                bool _11903 = _18071 == 3;
                                                float3 _18079;
                                                if (_11903)
                                                {
                                                    _18079 = float3(1.0, 0.0, 0.0);
                                                }
                                                else
                                                {
                                                    _18079 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_18071 == 4));
                                                }
                                                _18083 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_11903));
                                                _18078 = _18079;
                                            }
                                            _18082 = _18083;
                                            _18077 = _18078;
                                        }
                                        _18081 = _18082;
                                        _18076 = _18077;
                                    }
                                    float2 _11673 = float2(0.5) / _11604;
                                    float2 _11676 = _11611 + _11673;
                                    float2 _11682 = (_11611 + float2(0.03125)) - _11673;
                                    float _11689 = _11407 * fast::clamp(1.0 - (_3790 * 0.00048828125), 0.0, 1.0);
                                    int _18086;
                                    if (_11689 > 0.300000011920928955078125)
                                    {
                                        _18086 = 1;
                                    }
                                    else
                                    {
                                        _18086 = (_11689 > 0.100000001490116119384765625) ? 2 : 4;
                                    }
                                    int _11702 = max(1, (_343._m18 / _18086));
                                    float _18088;
                                    _18088 = 0.0;
                                    float _11776;
                                    for (int _18087 = 0; _18087 < _11702; _18088 = _11776, _18087++)
                                    {
                                        float3 _11748 = _11655 + (((_18076 * ((_9862 * _2436[_18087].x) - (_9860 * _2436[_18087].y))) - (_18081 * ((_9860 * _2436[_18087].x) + (_9862 * _2436[_18087].y)))) * _11633);
                                        float3 _11920 = abs(_11748);
                                        float _11922 = _11920.x;
                                        float _11924 = _11920.y;
                                        bool _11925 = _11922 >= _11924;
                                        bool _11933;
                                        if (_11925)
                                        {
                                            _11933 = _11922 >= _11920.z;
                                        }
                                        else
                                        {
                                            _11933 = _11925;
                                        }
                                        float _18089;
                                        float _18094;
                                        float _18099;
                                        int _18104;
                                        if (_11933)
                                        {
                                            bool _11939 = _11748.x > 0.0;
                                            float _18090;
                                            if (_11939)
                                            {
                                                _18090 = -_11748.z;
                                            }
                                            else
                                            {
                                                _18090 = _11748.z;
                                            }
                                            _18104 = _11939 ? 0 : 1;
                                            _18099 = _11922;
                                            _18094 = -_11748.y;
                                            _18089 = _18090;
                                        }
                                        else
                                        {
                                            bool _11959 = _11924 >= _11922;
                                            bool _11967;
                                            if (_11959)
                                            {
                                                _11967 = _11924 >= _11920.z;
                                            }
                                            else
                                            {
                                                _11967 = _11959;
                                            }
                                            float _18091;
                                            float _18096;
                                            float _18101;
                                            int _18106;
                                            if (_11967)
                                            {
                                                bool _11973 = _11748.y > 0.0;
                                                float _18097;
                                                if (_11973)
                                                {
                                                    _18097 = _11748.z;
                                                }
                                                else
                                                {
                                                    _18097 = -_11748.z;
                                                }
                                                _18106 = _11973 ? 2 : 3;
                                                _18101 = _11924;
                                                _18096 = _18097;
                                                _18091 = _11748.x;
                                            }
                                            else
                                            {
                                                bool _11991 = _11748.z > 0.0;
                                                float _18093;
                                                if (_11991)
                                                {
                                                    _18093 = _11748.x;
                                                }
                                                else
                                                {
                                                    _18093 = -_11748.x;
                                                }
                                                _18106 = _11991 ? 4 : 5;
                                                _18101 = _11920.z;
                                                _18096 = -_11748.y;
                                                _18091 = _18093;
                                            }
                                            _18104 = _18106;
                                            _18099 = _18101;
                                            _18094 = _18096;
                                            _18089 = _18091;
                                        }
                                        float2 _12016 = (float2(_18089, _18094) / float2(2.0 * _18099)) + float2(0.5);
                                        _12016.y = 1.0 - _12016.y;
                                        float3 _11772 = float3(fast::clamp(_11611 + (_12016 * float2(0.03125)), _11676, _11682), _11661);
                                        float _18109;
                                        do
                                        {
                                            if (_18104 == 0)
                                            {
                                                _18109 = _2169.sample_compare(_2169Smplr, _11772.xy, _11661);
                                                break;
                                            }
                                            else
                                            {
                                                if (_18104 == 1)
                                                {
                                                    _18109 = _2180.sample_compare(_2180Smplr, _11772.xy, _11661);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_18104 == 2)
                                                    {
                                                        _18109 = _2191.sample_compare(_2191Smplr, _11772.xy, _11661);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_18104 == 3)
                                                        {
                                                            _18109 = _2202.sample_compare(_2202Smplr, _11772.xy, _11661);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            if (_18104 == 4)
                                                            {
                                                                _18109 = _2213.sample_compare(_2213Smplr, _11772.xy, _11661);
                                                                break;
                                                            }
                                                            else
                                                            {
                                                                _18109 = _2220.sample_compare(_2220Smplr, _11772.xy, _11661);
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
                                        _11776 = _18088 + _18109;
                                    }
                                    _18126 = _18088 / float(_11702);
                                    break;
                                } while(false);
                                if (_18126 <= 0.0)
                                {
                                    _18253 = _17725;
                                    _18252 = _17722;
                                    break;
                                }
                                bool _11469 = !_11432;
                                bool _11475;
                                if (_11469)
                                {
                                    _11475 = _343._m19 != 0;
                                }
                                else
                                {
                                    _11475 = _11469;
                                }
                                float _18239;
                                if (_11475)
                                {
                                    float _18206;
                                    do
                                    {
                                        float3 _12110 = fast::normalize(float3(dot(_11421, _3780._m4), dot(_11421, _3780._m5), dot(_11421, _3780._m3)));
                                        float2 _12123 = ((_12110.xy / float2(fast::max(_12110.z, 0.100000001490116119384765625))) * _4423) * _4423;
                                        float _12129 = length(_12123) / exp2(_3797.y);
                                        float _12231 = fast::clamp((_12129 - 0.5) * 0.666666686534881591796875, 0.0, 1.0);
                                        if (_12231 <= 0.0)
                                        {
                                            _18206 = 1.0;
                                            break;
                                        }
                                        float3 _12238 = float3(_17375, 1.0);
                                        float4 _12240 = _992.sample(_992Smplr, _12238.xy, uint(rint(_12238.z)), level(_3797.y));
                                        float _12241 = _12240.w;
                                        float _12142 = 1.0 - _12241;
                                        float _12145 = _12231 * _12142;
                                        float _12162 = fast::clamp(ceil(((_12129 * _12145) * 2.0) * _343._m21), 1.0, 16.0 * _343._m21);
                                        float3 _12179 = float3((_12123 * _12145) * (float2(1.0) / float2(int3(_992.get_width(), _992.get_height(), _992.get_array_size()).xy)), _12142) / float3(_12162);
                                        float _18201;
                                        float3 _18204;
                                        _18204 = float3(_17375, _12241);
                                        _18201 = 0.0;
                                        int _18200 = 0;
                                        for (;;)
                                        {
                                            bool _12191 = _18200 < int(_12162);
                                            bool _12197;
                                            if (_12191)
                                            {
                                                _12197 = (_18201 * 32.0) < 1.0;
                                            }
                                            else
                                            {
                                                _12197 = _12191;
                                            }
                                            if (_12197)
                                            {
                                                float3 _12201 = _18204 + _12179;
                                                float3 _12248 = float3(_12201.xy, 1.0);
                                                _18204 = _12201;
                                                _18201 = fast::max(_18201, _992.sample(_992Smplr, _12248.xy, uint(rint(_12248.z)), level(_3797.y)).w - _12201.z);
                                                _18200++;
                                                continue;
                                            }
                                            else
                                            {
                                                break;
                                            }
                                        }
                                        _18206 = fast::clamp(1.0 - (_18201 * 32.0), 0.0, 1.0);
                                        break;
                                    } while(false);
                                    float _11482 = _18126 * _18206;
                                    if (_11482 <= 0.0)
                                    {
                                        _18253 = _17725;
                                        _18252 = _17722;
                                        break;
                                    }
                                    _18239 = _11482;
                                }
                                else
                                {
                                    _18239 = _18126;
                                }
                                _18253 = _17725 + ((_11541 * _18068) * _18239);
                                _18252 = _17722 + (((_11541 * _18239) * _17031.xyz) * powr(fast::max(0.0, dot(fast::normalize(_11421 + _3785), _17709)), _17708.w));
                                break;
                            } while(false);
                            _19328 = _18253;
                            _19327 = _18252;
                        }
                        else
                        {
                            _19328 = _17725;
                            _19327 = _17722;
                        }
                    }
                    float3 _17776;
                    do
                    {
                        float4 _12371 = _1418.sample(_1418Smplr, _3780._m7);
                        float3 _12379 = ((_12371.xyz * 2.0) - float3(1.0)) * _343._m15;
                        float _12297 = length(_12379);
                        if (_12297 == 0.0)
                        {
                            _17776 = _17725;
                            break;
                        }
                        float _12323 = _12297 * ((dot(_3780._m3, fast::normalize(float3x3(_343._m2[0].xyz, _343._m2[1].xyz, _343._m2[2].xyz) * _12379)) < (-0.25)) ? 0.25 : 1.0);
                        if (_12323 == 0.0)
                        {
                            _17776 = _17725;
                            break;
                        }
                        float3 _12339 = (_3780._m0 * 0.0500000007450580596923828125) + float3(float(_343._m11) * 0.0005000000237487256526947021484375);
                        float3 _12394 = floor(_12339);
                        float3 _12397 = _12339 - _12394;
                        float3 _12405 = (_12397 * _12397) * (float3(3.0) - (_12397 * 2.0));
                        float3 _12479 = fract(_12394 * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _12488 = _12479 + float3(dot(_12479, _12479.yxz + float3(19.1900005340576171875)));
                        float _12490 = _12488.x;
                        float _12492 = _12488.y;
                        float _12495 = _12488.z;
                        float3 _12522 = fract((_12394 + float3(1.0, 0.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _12531 = _12522 + float3(dot(_12522, _12522.yxz + float3(19.1900005340576171875)));
                        float _12533 = _12531.x;
                        float _12535 = _12531.y;
                        float _12538 = _12531.z;
                        float _12419 = _12405.x;
                        float3 _12565 = fract((_12394 + float3(0.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _12574 = _12565 + float3(dot(_12565, _12565.yxz + float3(19.1900005340576171875)));
                        float _12576 = _12574.x;
                        float _12578 = _12574.y;
                        float _12581 = _12574.z;
                        float3 _12608 = fract((_12394 + float3(1.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _12617 = _12608 + float3(dot(_12608, _12608.yxz + float3(19.1900005340576171875)));
                        float _12619 = _12617.x;
                        float _12621 = _12617.y;
                        float _12624 = _12617.z;
                        float _12437 = _12405.z;
                        float3 _12651 = fract((_12394 + float3(0.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _12660 = _12651 + float3(dot(_12651, _12651.yxz + float3(19.1900005340576171875)));
                        float _12662 = _12660.x;
                        float _12664 = _12660.y;
                        float _12667 = _12660.z;
                        float3 _12694 = fract((_12394 + float3(1.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _12703 = _12694 + float3(dot(_12694, _12694.yxz + float3(19.1900005340576171875)));
                        float _12705 = _12703.x;
                        float _12707 = _12703.y;
                        float _12710 = _12703.z;
                        float3 _12737 = fract((_12394 + float3(0.0, 1.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _12746 = _12737 + float3(dot(_12737, _12737.yxz + float3(19.1900005340576171875)));
                        float _12748 = _12746.x;
                        float _12750 = _12746.y;
                        float _12753 = _12746.z;
                        float3 _12780 = fract((_12394 + float3(1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _12789 = _12780 + float3(dot(_12780, _12780.yxz + float3(19.1900005340576171875)));
                        float _12791 = _12789.x;
                        float _12793 = _12789.y;
                        float _12796 = _12789.z;
                        float _12474 = mix(mix(mix(dot(_12397, float3(-1.0) + (fract(float3((_12490 + _12492) * _12495, (_12490 + _12495) * _12492, (_12492 + _12495) * _12490)) * 2.0)), dot(_12397 - float3(1.0, 0.0, 0.0), float3(-1.0) + (fract(float3((_12533 + _12535) * _12538, (_12533 + _12538) * _12535, (_12535 + _12538) * _12533)) * 2.0)), _12419), mix(dot(_12397 - float3(0.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_12576 + _12578) * _12581, (_12576 + _12581) * _12578, (_12578 + _12581) * _12576)) * 2.0)), dot(_12397 - float3(1.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_12619 + _12621) * _12624, (_12619 + _12624) * _12621, (_12621 + _12624) * _12619)) * 2.0)), _12419), _12437), mix(mix(dot(_12397 - float3(0.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_12662 + _12664) * _12667, (_12662 + _12667) * _12664, (_12664 + _12667) * _12662)) * 2.0)), dot(_12397 - float3(1.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_12705 + _12707) * _12710, (_12705 + _12710) * _12707, (_12707 + _12710) * _12705)) * 2.0)), _12419), mix(dot(_12397 - float3(0.0, 1.0, 1.0), float3(-1.0) + (fract(float3((_12748 + _12750) * _12753, (_12748 + _12753) * _12750, (_12750 + _12753) * _12748)) * 2.0)), dot(_12397 - float3(1.0), float3(-1.0) + (fract(float3((_12791 + _12793) * _12796, (_12791 + _12796) * _12793, (_12793 + _12796) * _12791)) * 2.0)), _12419), _12437), _12405.y);
                        _17776 = _17725 + fast::max(float3(0.0), ((_10299 + _17725) * _12323) * fast::clamp(powr(1.019999980926513671875 - abs(_12474), 5.0), 0.0, 1.0));
                        break;
                    } while(false);
                    bool _12846 = (_1016._m7 & 112) != int(0u);
                    bool _12850 = (_1016._m7 & 8) != int(0u);
                    bool _12853 = _1016._m14 != 0;
                    float _12991 = 1.0 - fast::clamp(_9846 * 0.001953125, 0.0, 1.0);
                    float3 _17778;
                    float3 _17779;
                    _17779 = _17776;
                    _17778 = _17722;
                    float3 _19341;
                    float3 _19342;
                    float _19497;
                    float _17926;
                    for (int _17777 = 0; _17777 < _343._m27; _17926 = _19497, _17779 = _19342, _17778 = _19341, _17777++)
                    {
                        float3 _12875 = fast::normalize(_343._m2 * float4(_343._m29[_17777]._m0.xyz, 0.0)).xyz;
                        float _12879 = dot(_12875, _17709);
                        float _17894;
                        if ((_12846 || _12850) || _12853)
                        {
                            _17894 = abs(_12879);
                        }
                        else
                        {
                            _17894 = fast::max(0.0, _12879);
                        }
                        if (_17894 <= 0.0)
                        {
                            _19497 = _17926;
                            _19342 = _17779;
                            _19341 = _17778;
                            continue;
                        }
                        float _17960;
                        if (_343._m29[_17777]._m5 > 0.0)
                        {
                            float _13035 = mix(1.0, _1611.sample(_1611Smplr, (((_3780._m0.xy + (_343._m41.xy * (_343._m41.z - _3780._m0.z))) - _343._m40.xy) * _343._m40.zw), level(0.0)).x, _343._m29[_17777]._m5 * fast::clamp(1.0 - ((_3780._m0.z - _343._m41.z) * _343._m41.w), 0.0, 1.0));
                            if (_13035 <= 0.0)
                            {
                                _19497 = _17926;
                                _19342 = _17779;
                                _19341 = _17778;
                                continue;
                            }
                            _17960 = _13035;
                        }
                        else
                        {
                            _17960 = 1.0;
                        }
                        float _17921;
                        do
                        {
                            if (_343._m29[_17777]._m3 == 0)
                            {
                                _17921 = 1.0;
                                break;
                            }
                            float2 _13087 = float2(1.0) / float2(int3(_1727.get_width(), _1727.get_height(), _1727.get_array_size()).xy);
                            bool _17913;
                            float _17922;
                            int _17897 = 0;
                            for (;;)
                            {
                                if (_17897 < _343._m29[_17777]._m3)
                                {
                                    int _13170 = _17897 / 4;
                                    int _13172 = spvSMod(_17897, 4);
                                    float4 _13188 = _343._m29[_17777]._m7[_17897] * float4(_3780._m0 + (_10245 * _343._m29[_17777]._m2[_13170][_13172]), 1.0);
                                    float _13191 = _13188.x * 0.5;
                                    float _13192 = _13191 + 0.5;
                                    float _13195 = _13188.y * 0.5;
                                    float _13196 = 0.5 - _13195;
                                    float _13198 = _13188.z;
                                    float3 _13199 = float3(_13192, _13196, _13198);
                                    float _13215 = _13087.x * 2.0;
                                    float _13216 = fast::min(fast::min(_13192, _13196), fast::min(0.5 - _13191, _13195 + 0.5)) - _13215;
                                    if ((isunordered(_13216, 0.0) || _13216 < 0.0))
                                    {
                                        _17897++;
                                        continue;
                                    }
                                    float _13264 = float(_343._m29[_17777]._m4 + _17897);
                                    int _17898;
                                    float _17899;
                                    _17899 = 0.0;
                                    _17898 = -1;
                                    float _17920;
                                    for (; _17898 <= 1; _17899 = _17920, _17898++)
                                    {
                                        _17920 = _17899;
                                        for (int _17918 = -1; _17918 <= 1; )
                                        {
                                            float4 _13291 = float4(_13199.xy + (float2(float(_17898), float(_17918)) * _13087), _13264, _13198);
                                            _17920 += _1727.sample_compare(_1727Smplr, _13291.xy, uint(rint(_13291.z)), _13198);
                                            _17918++;
                                            continue;
                                        }
                                    }
                                    float _13305 = _17899 * 0.111111111938953399658203125;
                                    int _13236 = _17897 + 1;
                                    bool _13242 = _343._m29[_17777]._m6 > 0.0;
                                    float _17900;
                                    if ((_13236 == _343._m29[_17777]._m3) && _13242)
                                    {
                                        _17900 = mix(1.0, _13305, fast::clamp(_13216 / _343._m29[_17777]._m6, 0.0, 1.0));
                                    }
                                    else
                                    {
                                        _17900 = _13305;
                                    }
                                    float _13112 = _13216 * 10.0;
                                    bool _13114 = _13112 < 1.0;
                                    bool _13121;
                                    if (_13114)
                                    {
                                        _13121 = _13236 < _343._m29[_17777]._m3;
                                    }
                                    else
                                    {
                                        _13121 = _13114;
                                    }
                                    float _17910;
                                    if (_13121)
                                    {
                                        float4 _13330 = _343._m29[_17777]._m7[_13236] * float4(_3780._m0 + (_10245 * _343._m29[_17777]._m2[_13236 / 4][spvSMod(_13236, 4)]), 1.0);
                                        float _13333 = _13330.x * 0.5;
                                        float _13334 = _13333 + 0.5;
                                        float _13337 = _13330.y * 0.5;
                                        float _13338 = 0.5 - _13337;
                                        float _13340 = _13330.z;
                                        float3 _13341 = float3(_13334, _13338, _13340);
                                        float _13358 = fast::min(fast::min(_13334, _13338), fast::min(0.5 - _13333, _13337 + 0.5)) - _13215;
                                        float _17911;
                                        if (_13358 >= 0.0)
                                        {
                                            float _13406 = float(_343._m29[_17777]._m4 + _13236);
                                            int _17905;
                                            float _17906;
                                            _17906 = 0.0;
                                            _17905 = -1;
                                            float _17917;
                                            for (; _17905 <= 1; _17906 = _17917, _17905++)
                                            {
                                                _17917 = _17906;
                                                for (int _17915 = -1; _17915 <= 1; )
                                                {
                                                    float4 _13433 = float4(_13341.xy + (float2(float(_17905), float(_17915)) * _13087), _13406, _13340);
                                                    _17917 += _1727.sample_compare(_1727Smplr, _13433.xy, uint(rint(_13433.z)), _13340);
                                                    _17915++;
                                                    continue;
                                                }
                                            }
                                            float _13447 = _17906 * 0.111111111938953399658203125;
                                            float _17907;
                                            if (((_17897 + 2) == _343._m29[_17777]._m3) && _13242)
                                            {
                                                _17907 = mix(1.0, _13447, fast::clamp(_13358 / _343._m29[_17777]._m6, 0.0, 1.0));
                                            }
                                            else
                                            {
                                                _17907 = _13447;
                                            }
                                            _17911 = mix(_17907, _17900, _13112);
                                        }
                                        else
                                        {
                                            float _17912;
                                            if (_13242)
                                            {
                                                _17912 = mix(1.0, _17900, _13112);
                                            }
                                            else
                                            {
                                                _17912 = _17900;
                                            }
                                            _17911 = _17912;
                                        }
                                        _17910 = _17911;
                                    }
                                    else
                                    {
                                        _17910 = _17900;
                                    }
                                    _17922 = _17910;
                                    _17913 = true;
                                    break;
                                }
                                else
                                {
                                    _17922 = _17926;
                                    _17913 = false;
                                    break;
                                }
                            }
                            if (_17913)
                            {
                                _17921 = _17922;
                                break;
                            }
                            _17921 = 1.0;
                            break;
                        } while(false);
                        float _12921 = _17960 * _17921;
                        if (_12921 <= 0.0)
                        {
                            _19497 = _17921;
                            _19342 = _17779;
                            _19341 = _17778;
                            continue;
                        }
                        bool _12927 = !_12853;
                        bool _12933;
                        if (_12927)
                        {
                            _12933 = _343._m19 != 0;
                        }
                        else
                        {
                            _12933 = _12927;
                        }
                        bool _12939;
                        if (_12933)
                        {
                            _12939 = _4423 != 0.0;
                        }
                        else
                        {
                            _12939 = _12933;
                        }
                        float _18058;
                        if (_12939 && (_12991 > 0.0))
                        {
                            float _18013;
                            do
                            {
                                float3 _13485 = fast::normalize(float3(dot(_12875, _3780._m4), dot(_12875, _3780._m5), dot(_12875, _3780._m3)));
                                float2 _13498 = ((_13485.xy / float2(fast::max(_13485.z, 0.100000001490116119384765625))) * _4423) * _4423;
                                float _13504 = length(_13498) / exp2(_3797.y);
                                float _13606 = fast::clamp((_13504 - 0.5) * 0.666666686534881591796875, 0.0, 1.0);
                                if (_13606 <= 0.0)
                                {
                                    _18013 = 1.0;
                                    break;
                                }
                                float3 _13613 = float3(_17375, 1.0);
                                float4 _13615 = _992.sample(_992Smplr, _13613.xy, uint(rint(_13613.z)), level(_3797.y));
                                float _13616 = _13615.w;
                                float _13517 = 1.0 - _13616;
                                float _13520 = _13606 * _13517;
                                float _13537 = fast::clamp(ceil(((_13504 * _13520) * 2.0) * _343._m21), 1.0, 16.0 * _343._m21);
                                float3 _13554 = float3((_13498 * _13520) * (float2(1.0) / float2(int3(_992.get_width(), _992.get_height(), _992.get_array_size()).xy)), _13517) / float3(_13537);
                                float _18008;
                                float3 _18011;
                                _18011 = float3(_17375, _13616);
                                _18008 = 0.0;
                                int _18007 = 0;
                                for (;;)
                                {
                                    bool _13566 = _18007 < int(_13537);
                                    bool _13572;
                                    if (_13566)
                                    {
                                        _13572 = (_18008 * 32.0) < 1.0;
                                    }
                                    else
                                    {
                                        _13572 = _13566;
                                    }
                                    if (_13572)
                                    {
                                        float3 _13576 = _18011 + _13554;
                                        float3 _13623 = float3(_13576.xy, 1.0);
                                        _18011 = _13576;
                                        _18008 = fast::max(_18008, _992.sample(_992Smplr, _13623.xy, uint(rint(_13623.z)), level(_3797.y)).w - _13576.z);
                                        _18007++;
                                        continue;
                                    }
                                    else
                                    {
                                        break;
                                    }
                                }
                                _18013 = fast::clamp(1.0 - (_18008 * 32.0), 0.0, 1.0);
                                break;
                            } while(false);
                            float _12951 = _12921 * mix(1.0, _18013, _12991);
                            if (_12951 <= 0.0)
                            {
                                _19497 = _17921;
                                _19342 = _17779;
                                _19341 = _17778;
                                continue;
                            }
                            _18058 = _12951;
                        }
                        else
                        {
                            _18058 = _12921;
                        }
                        float3 _13646 = (_343._m29[_17777]._m1.xyz * _343._m29[_17777]._m1.w) * _343._m13;
                        float3 _13659 = powr(fast::max(mix(float3(dot(_13646, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _13646, float3(_343._m14)), float3(0.0)), float3(2.2000000476837158203125));
                        _19497 = _17921;
                        _19342 = _17779 + ((_13659 * _17894) * _18058);
                        _19341 = _17778 + (((_13659 * _18058) * _17031.xyz) * powr(fast::max(0.0, dot(fast::normalize(_12875 + _3785), _17709)), _17708.w));
                    }
                    _17786 = _17778;
                    _17781 = _17779;
                    _17780 = _10299;
                }
                else
                {
                    _17786 = float3(0.0);
                    _17781 = float3(0.0);
                    _17780 = float3(0.0);
                }
                float3 _17795;
                float3 _17796;
                float3 _17797;
                if (_9848 > 0.0)
                {
                    float3 _9886 = float3(_9848);
                    bool _13711;
                    if (_3719)
                    {
                        _13711 = (_1016._m7 & 120) == 0;
                    }
                    else
                    {
                        _13711 = _3719;
                    }
                    float3 _13714 = fast::normalize(_3780._m1);
                    float3 _17783;
                    _17783 = float3(0.0);
                    float3 _19343;
                    for (int _17782 = 0; _17782 < _343._m27; _17783 = _19343, _17782++)
                    {
                        float _13727 = dot(_343._m29[_17782]._m0.xyz, _13714);
                        float _17872;
                        if (_13711)
                        {
                            _17872 = fast::max(0.0, _13727);
                        }
                        else
                        {
                            _17872 = abs(_13727);
                        }
                        if (_17872 <= 0.0)
                        {
                            _19343 = _17783;
                            continue;
                        }
                        float _17874;
                        if (_343._m29[_17782]._m5 > 0.0)
                        {
                            _17874 = mix(1.0, _1611.sample(_1611Smplr, (((_3780._m0.xy + (_343._m41.xy * (_343._m41.z - _3780._m0.z))) - _343._m40.xy) * _343._m40.zw), level(0.0)).x, _343._m29[_17782]._m5 * fast::clamp(1.0 - ((_3780._m0.z - _343._m41.z) * _343._m41.w), 0.0, 1.0));
                        }
                        else
                        {
                            _17874 = 1.0;
                        }
                        float _17887;
                        if (_17874 > 0.0)
                        {
                            float _17877;
                            do
                            {
                                int _13843 = _343._m29[_17782]._m3 - 1;
                                if (_13843 < 0)
                                {
                                    _17877 = 1.0;
                                    break;
                                }
                                float4 _13924 = _343._m29[_17782]._m7[_13843] * float4(_3780._m0 + (_13714 * _343._m29[_17782]._m2[_13843 / 4][spvSMod(_13843, 4)]), 1.0);
                                float _13927 = _13924.x * 0.5;
                                float _13928 = _13927 + 0.5;
                                float _13931 = _13924.y * 0.5;
                                float _13932 = 0.5 - _13931;
                                float _13934 = _13924.z;
                                float _13952 = fast::min(fast::min(_13928, _13932), fast::min(0.5 - _13927, _13931 + 0.5)) - ((float2(1.0) / float2(int3(_1727.get_width(), _1727.get_height(), _1727.get_array_size()).xy)).x * 2.0);
                                if ((isunordered(_13952, 0.0) || _13952 < 0.0))
                                {
                                    _17877 = 1.0;
                                    break;
                                }
                                float4 _13879 = float4(_13928, _13932, float(_343._m29[_17782]._m4 + _13843), _13934);
                                float _13881 = _1727.sample_compare(_1727Smplr, _13879.xy, uint(rint(_13879.z)), _13934);
                                float _17876;
                                if (_343._m29[_17782]._m6 > 0.0)
                                {
                                    _17876 = mix(1.0, _13881, fast::clamp(_13952 / _343._m29[_17782]._m6, 0.0, 1.0));
                                }
                                else
                                {
                                    _17876 = _13881;
                                }
                                _17877 = _17876;
                                break;
                            } while(false);
                            _17887 = _17874 * _17877;
                        }
                        else
                        {
                            _17887 = _17874;
                        }
                        float3 _13974 = (_343._m29[_17782]._m1.xyz * _343._m29[_17782]._m1.w) * _343._m13;
                        _19343 = _17783 + ((powr(fast::max(mix(float3(dot(_13974, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _13974, float3(_343._m14)), float3(0.0)), float3(2.2000000476837158203125)) * _17872) * _17887);
                    }
                    _17797 = mix(_17780, _3780._m9, _9886);
                    _17796 = mix(_17781, _3780._m10 + _17783, _9886);
                    _17795 = _17786 * (1.0 - _9848);
                }
                else
                {
                    _17797 = _17780;
                    _17796 = _17781;
                    _17795 = _17786;
                }
                float4 _4242 = out.m_3714;
                float3 _14008 = powr(fast::max((powr(fast::max(_4242.xyz, float3(0.0)), float3(2.2000000476837158203125)) * mix(float3(1.0), _17797 + _17796, float3(_1016._m19))) + (_17795 * _1016._m19), float3(0.0)), float3(0.4545454680919647216796875));
                out.m_3714.x = _14008.x;
                out.m_3714.y = _14008.y;
                out.m_3714.z = _14008.z;
            }
            if ((_1016._m14 & 262144) == 262144)
            {
                float4 _4267 = out.m_3714;
                float3 _4269 = _4267.xyz + (_17401.xyz * _1016._m20);
                out.m_3714.x = _4269.x;
                out.m_3714.y = _4269.y;
                out.m_3714.z = _4269.z;
            }
            float4 _4277 = out.m_3714;
            float4 _17870;
            do
            {
                float _14141 = _343._m6.w * _343._m34;
                float3 _14215 = transpose(float3x3(_343._m2[0].xyz, _343._m2[1].xyz, _343._m2[2].xyz)) * _343._m2[3].xyz;
                float3 _14216 = -_14215;
                float _14168 = _14216.z;
                float _14172 = fast::min(_14168, _3780._m0.z);
                float _14176 = fast::max(_14168, _3780._m0.z);
                float _14179 = _14176 - _14172;
                float _17847;
                if (_14179 > 1.0)
                {
                    _17847 = ((fast::min(_14176, _343._m35) - fast::min(_14172, _343._m35)) + (_343._m37 * (exp((-fast::max(fast::max(_14172, _343._m35) - _343._m35, 0.0)) / _343._m37) - exp((-fast::max(fast::max(_14176, _343._m35) - _343._m35, 0.0)) / _343._m37)))) / _14179;
                }
                else
                {
                    _17847 = exp((-fast::max((0.5 * (_14172 + _14176)) - _343._m35, 0.0)) / _343._m37);
                }
                float _14155 = _14141 * smoothstep(_343._m7.x, fast::max(_343._m7.y, _343._m7.x + 1.0), _3790 * mix(_17847, 1.0, _343._m36));
                float _17852;
                do
                {
                    if (_343._m6.w <= 0.0)
                    {
                        _17852 = 0.0;
                        break;
                    }
                    float _17848;
                    do
                    {
                        if (_343._m28.y <= 0.0)
                        {
                            _17848 = 0.0;
                            break;
                        }
                        _17848 = smoothstep(_343._m28.x, fast::max(_343._m28.y, _343._m28.x + 1.0), distance(_14216, _3780._m0));
                        break;
                    } while(false);
                    float _17851;
                    do
                    {
                        if (_343._m7.w <= 0.0)
                        {
                            _17851 = 0.0;
                            break;
                        }
                        float _17850;
                        _17850 = 0.0;
                        for (int _17849 = 0; _17849 < 16; )
                        {
                            float2 _14383 = mix(_14216.xy, _3780._m0.xy, float2((float(_17849) + 0.5) * 0.0625));
                            float2 _14394 = fast::min(_14383 - _343._m8.xy, _343._m8.zw - _14383);
                            _17850 += (1.0 - smoothstep(0.0, _343._m7.w, fast::min(_14394.x, _14394.y)));
                            _17849++;
                            continue;
                        }
                        _17851 = 1.0 - exp(-(((_17850 * 0.375) * distance(_14216.xy, _3780._m0.xy)) / _343._m7.w));
                        break;
                    } while(false);
                    _17852 = _343._m6.w * fast::max(_17848, _17851);
                    break;
                } while(false);
                float _17859;
                if ((_1016._m14 & 16777216) == 16777216)
                {
                    _17859 = 1.0 - smoothstep(_1016._m24, _1016._m25, _3790);
                }
                else
                {
                    _17859 = 1.0;
                }
                if ((_1016._m14 & 67108864) == 67108864)
                {
                    float3 _14050 = mix(_4277.xyz, _343._m6.xyz, float3(_14155));
                    float4 _17273;
                    _17273.x = _14050.x;
                    _17273.y = _14050.y;
                    _17273.z = _14050.z;
                    float3 _14434 = fast::normalize(_3780._m0 + _14215);
                    float4 _14468 = _915.sample(_915Smplr, float3(-_14434.x, _14434.yz));
                    float _14491 = fast::max(dot(_14434, _343._m31.xyz), 0.0);
                    float _14495 = 1.0 - abs(_14434.z);
                    float _17865;
                    do
                    {
                        if (_343._m7.z <= 0.0)
                        {
                            _17865 = 0.0;
                            break;
                        }
                        float3 _14550 = fast::normalize(_14434);
                        float _14552 = _14550.z;
                        float _17864;
                        if (_14552 > 0.0)
                        {
                            _17864 = fast::clamp((fast::max(_343._m35 - _14168, 0.0) + (_343._m37 * exp((-fast::max(fast::max(_14168, _343._m35) - _343._m35, 0.0)) / _343._m37))) / (_14552 * _343._m7.y), 0.0, 1.0);
                        }
                        else
                        {
                            _17864 = 1.0;
                        }
                        _17865 = (_14141 * (1.0 - smoothstep(0.0, _343._m7.z, _14552))) * mix(_17864, 1.0, _343._m36);
                        break;
                    } while(false);
                    _17870 = float4(mix(_17273.xyz, mix((_14468.xyz * _343._m30.xyz) + (_343._m33.xyz * ((((((_14491 * _14491) * _14491) * _14491) * _14495) * _14495) + (0.5 * powr(_14491, 64.0)))), _343._m6.xyz, float3(fast::max(_17865, _343._m6.w * _343._m30.w))), float3(_17852)), _4277.w * _17859);
                    break;
                }
                float4 _17871;
                if (_1016._m26 < 0.0)
                {
                    if (_17859 < 0.5)
                    {
                        discard_fragment();
                    }
                    float3 _14091 = mix(_4277.xyz, _343._m6.xyz, float3(_14155));
                    float4 _17295 = _4277;
                    _17295.x = _14091.x;
                    _17295.y = _14091.y;
                    _17295.z = _14091.z;
                    float3 _14635 = fast::normalize(_3780._m0 + _14215);
                    float4 _14669 = _915.sample(_915Smplr, float3(-_14635.x, _14635.yz));
                    float _14692 = fast::max(dot(_14635, _343._m31.xyz), 0.0);
                    float _14696 = 1.0 - abs(_14635.z);
                    float _17861;
                    do
                    {
                        if (_343._m7.z <= 0.0)
                        {
                            _17861 = 0.0;
                            break;
                        }
                        float3 _14751 = fast::normalize(_14635);
                        float _14753 = _14751.z;
                        float _17860;
                        if (_14753 > 0.0)
                        {
                            _17860 = fast::clamp((fast::max(_343._m35 - _14168, 0.0) + (_343._m37 * exp((-fast::max(fast::max(_14168, _343._m35) - _343._m35, 0.0)) / _343._m37))) / (_14753 * _343._m7.y), 0.0, 1.0);
                        }
                        else
                        {
                            _17860 = 1.0;
                        }
                        _17861 = (_14141 * (1.0 - smoothstep(0.0, _343._m7.z, _14753))) * mix(_17860, 1.0, _343._m36);
                        break;
                    } while(false);
                    float3 _14104 = mix(_17295.xyz, mix((_14669.xyz * _343._m30.xyz) + (_343._m33.xyz * ((((((_14692 * _14692) * _14692) * _14692) * _14696) * _14696) + (0.5 * powr(_14692, 64.0)))), _343._m6.xyz, float3(fast::max(_17861, _343._m6.w * _343._m30.w))), float3(_17852));
                    float4 _17308 = _17295;
                    _17308.x = _14104.x;
                    _17308.y = _14104.y;
                    _17308.z = _14104.z;
                    _17871 = _17308;
                }
                else
                {
                    _17871 = mix(float4(_1016._m26, _1016._m26, _1016._m26, _1016._m27), _4277, float4(((1.0 - _14155) * (1.0 - _17852)) * _17859));
                }
                _17870 = _17871;
                break;
            } while(false);
            out.m_3714 = _17870;
        }
        if (_343._m26 == 1)
        {
            float3 _18704;
            do
            {
                int3 _14880 = clamp(int3(floor(((_3780._m0 - _343._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_343._m5._m3.xyz) - int3(1));
                int _14907 = (((((_14880.z * int(_343._m5._m3.y)) + _14880.y) * int(_343._m5._m3.x)) + _14880.x) * 2) + 1;
                if (_1344._m0[_14907] < 3)
                {
                    _18704 = float3(0.0, 0.20000000298023223876953125, 1.0);
                    break;
                }
                else
                {
                    if (_1344._m0[_14907] < 6)
                    {
                        _18704 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                        break;
                    }
                    else
                    {
                        if (_1344._m0[_14907] < 9)
                        {
                            _18704 = float3(1.0, 0.60000002384185791015625, 0.0);
                            break;
                        }
                    }
                }
                _18704 = float3(1.0, 0.100000001490116119384765625, 0.0);
                break;
            } while(false);
            out.m_3714.x = _18704.x;
            out.m_3714.y = _18704.y;
            out.m_3714.z = _18704.z;
        }
        break;
    } while(false);
    return out;
}


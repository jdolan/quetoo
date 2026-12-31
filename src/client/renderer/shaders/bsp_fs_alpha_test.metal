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

struct _1013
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
};

struct _1341
{
    int _m0[1];
};

struct _1358
{
    int _m0[1];
};

struct _2986
{
    float4 _m0;
    float4 _m1;
    float2 _m2;
};

struct _2988
{
    int _m0;
    _2986 _m1[1];
};

struct _3018
{
    int _m0;
    _2986 _m1[1];
};

struct _3025
{
    float4x4 _m0;
    uint4 _m1[4];
    int _m2;
    int _m3;
};

constant float _17320 = {};
constant float4 _19788 = {};

constant spvUnsafeArray<float2, 16> _2435 = spvUnsafeArray<float2, 16>({ float2(0.2770744860172271728515625, 0.69514548778533935546875), float2(-0.59327852725982666015625, -0.1203283965587615966796875), float2(0.449474990367889404296875, 0.246909797191619873046875), float2(-0.1460638940334320068359375, -0.5679666996002197265625), float2(0.64004981517791748046875, -0.407194793224334716796875), float2(-0.3631913959980010986328125, 0.79357779026031494140625), float2(0.124885700643062591552734375, -0.897523820400238037109375), float2(-0.7720317840576171875, 0.443845808506011962890625), float2(0.88518059253692626953125, 0.1653372943401336669921875), float2(-0.52380120754241943359375, -0.726029574871063232421875), float2(0.3642682135105133056640625, 0.596805393695831298828125), float2(-0.833170115947723388671875, -0.33283460140228271484375), float2(0.552725970745086669921875, -0.698580920696258544921875), float2(-0.24071229994297027587890625, 0.3153156936168670654296875), float2(0.72694051265716552734375, -0.14306400716304779052734375), float2(-0.64446747303009033203125, 0.64446747303009033203125) });

struct main0_out
{
    float4 m_3713 [[color(0)]];
    float m_3701 [[color(1)]];
};

struct main0_in
{
    float3 m_3779_m0 [[user(locn0)]];
    float3 m_3779_m1 [[user(locn1)]];
    float3 m_3779_m2 [[user(locn2)]];
    float3 m_3779_m3 [[user(locn3)]];
    float3 m_3779_m4 [[user(locn4)]];
    float3 m_3779_m5 [[user(locn5)]];
    float2 m_3779_m6 [[user(locn6)]];
    float3 m_3779_m7 [[user(locn7)]];
    float4 m_3779_m8 [[user(locn8)]];
    float3 m_3779_m9 [[user(locn9)]];
    float3 m_3779_m10 [[user(locn10)]];
    float m_3779_m11 [[user(locn11)]];
};

fragment main0_out main0(main0_in in [[stage_in]], constant _341& _343 [[buffer(0)]], constant _3025& _3027 [[buffer(1)]], constant _1013& _1015 [[buffer(2)]], const device _2988& _2990 [[buffer(3)]], const device _3018& _3020 [[buffer(4)]], const device _1341& _1343 [[buffer(5)]], const device _1358& _1360 [[buffer(6)]], texture2d_array<float> _992 [[texture(0)]], depth2d<float> _2168 [[texture(1)]], depth2d<float> _2179 [[texture(2)]], depth2d<float> _2190 [[texture(3)]], depth2d<float> _2201 [[texture(4)]], depth2d<float> _2212 [[texture(5)]], depth2d<float> _2219 [[texture(6)]], texture3d<float> _1417 [[texture(7)]], texture3d<float> _1432 [[texture(8)]], texturecube<float> _915 [[texture(9)]], texture2d<float> _1148 [[texture(10)]], texture2d<float> _1152 [[texture(11)]], texture2d<float> _4049 [[texture(12)]], texture2d_array<float> _3760 [[texture(13)]], depth2d_array<float> _1726 [[texture(14)]], texture2d<float> _1610 [[texture(15)]], sampler _992Smplr [[sampler(0)]], sampler _2168Smplr [[sampler(1)]], sampler _2179Smplr [[sampler(2)]], sampler _2190Smplr [[sampler(3)]], sampler _2201Smplr [[sampler(4)]], sampler _2212Smplr [[sampler(5)]], sampler _2219Smplr [[sampler(6)]], sampler _1417Smplr [[sampler(7)]], sampler _1432Smplr [[sampler(8)]], sampler _915Smplr [[sampler(9)]], sampler _1148Smplr [[sampler(10)]], sampler _1152Smplr [[sampler(11)]], sampler _4049Smplr [[sampler(12)]], sampler _3760Smplr [[sampler(13)]], sampler _1726Smplr [[sampler(14)]], sampler _1610Smplr [[sampler(15)]], float4 gl_FragCoord [[position]])
{
    main0_out out = {};
    _268 _3779 = {};
    _3779._m0 = in.m_3779_m0;
    _3779._m1 = in.m_3779_m1;
    _3779._m2 = in.m_3779_m2;
    _3779._m3 = in.m_3779_m3;
    _3779._m4 = in.m_3779_m4;
    _3779._m5 = in.m_3779_m5;
    _3779._m6 = in.m_3779_m6;
    _3779._m7 = in.m_3779_m7;
    _3779._m8 = in.m_3779_m8;
    _3779._m9 = in.m_3779_m9;
    _3779._m10 = in.m_3779_m10;
    _3779._m11 = in.m_3779_m11;
    do
    {
        out.m_3701 = gl_FragCoord.z;
        if (_343._m25 != 0)
        {
            out.m_3713 = float4(1.0);
            break;
        }
        bool _3718 = _1015._m14 == 0;
        bool _3726;
        if (_3718)
        {
            _3726 = (_1015._m7 & 24576) != 0;
        }
        else
        {
            _3726 = _3718;
        }
        bool _3733;
        if (_3726)
        {
            _3733 = (_1015._m7 & 112) == 0;
        }
        else
        {
            _3733 = _3726;
        }
        bool _3739;
        if (_3733)
        {
            _3739 = _3027._m2 >= 0;
        }
        else
        {
            _3739 = _3733;
        }
        if (_3739)
        {
            float2 _3750 = gl_FragCoord.xy / float2(_343._m0.zw);
            float2 _19315;
            if (_3027._m3 != 0)
            {
                float2 _16708 = _3750;
                _16708.x = 1.0 - _3750.x;
                _19315 = _16708;
            }
            else
            {
                _19315 = _3750;
            }
            float3 _3768 = float3(_19315, float(_3027._m2));
            out.m_3713 = float4(_3760.sample(_3760Smplr, _3768.xy, uint(rint(_3768.z))).xyz, 1.0);
            break;
        }
        float _4420;
        float3 _3784 = fast::normalize(-_3779._m2);
        float _3789 = length(_3779._m2);
        float2 _3796;
        _3796.x = _992.calculate_clamped_lod(_992Smplr, _3779._m6);
        _3796.y = _992.calculate_unclamped_lod(_992Smplr, _3779._m6);
        float2 _17372;
        do
        {
            _4420 = _1015._m12;
            if (_4420 == 0.0)
            {
                _17372 = _3779._m6;
                break;
            }
            float _4619 = 1.0 - fast::clamp((_3789 - _343._m17) * 0.001953125, 0.0, 1.0);
            if (_4619 <= 0.0)
            {
                _17372 = _3779._m6;
                break;
            }
            float3 _4452 = fast::normalize(_3784 * float3x3(_3779._m4, _3779._m5, _3779._m3));
            float2 _4465 = ((_4452.xy / float2(fast::max(_4452.z, 0.100000001490116119384765625))) * _4420) * _4420;
            float _4471 = length(_4465) / exp2(_3796.y);
            float _4475 = fast::clamp((_4471 - 0.5) * 0.666666686534881591796875, 0.0, 1.0) * _4619;
            if (_4475 <= 0.0)
            {
                _17372 = _3779._m6;
                break;
            }
            float _4495 = fast::clamp(ceil(((_4471 * _4475) * 2.0) * _343._m20), 1.0, 64.0 * _343._m20);
            float2 _4505 = (_4465 * _4475) * (float2(1.0) / float2(int3(_992.get_width(), _992.get_height(), _992.get_array_size()).xy));
            float2 _4508 = _4505 / float2(_4495);
            float _4510 = 1.0 / _4495;
            float2 _4520 = _3779._m6 + (_4505 * (1.0 - _1015._m13));
            float3 _4644 = float3(_4520, 1.0);
            float _4637 = 1.0 - _992.sample(_992Smplr, _4644.xy, uint(rint(_4644.z)), level(_3796.y)).w;
            float _17358;
            float _17359;
            float _17362;
            float _17364;
            float2 _17368;
            float2 _17370;
            float2 _17370_copy;
            _17370 = _4520;
            _17368 = _4520;
            _17364 = 0.0;
            _17362 = _4637;
            _17359 = _4637;
            _17358 = 0.0;
            for (int _17357 = 0; (_17357 < int(_4495)) && (_17358 < _17359); )
            {
                float2 _4544 = _17370 - _4508;
                float3 _4662 = float3(_4544, 1.0);
                _17370_copy = _17370;
                _17370 = _4544;
                _17368 = _17370_copy;
                _17364 = _17358;
                _17362 = _17359;
                _17359 = 1.0 - _992.sample(_992Smplr, _4662.xy, uint(rint(_4662.z)), level(_3796.y)).w;
                _17358 += _4510;
                _17357++;
                continue;
            }
            float _17361;
            float _17363;
            float _17365;
            float _17366;
            float2 _17367;
            float2 _17369;
            _17369 = _17370;
            _17367 = _17368;
            _17366 = _17358;
            _17365 = _17359;
            _17363 = _17364;
            _17361 = _17362;
            for (int _17360 = 0; _17360 < _343._m22; )
            {
                float2 _4565 = _17367 + _17369;
                float2 _4566 = _4565 * 0.5;
                float _4569 = _17363 + _17366;
                float _4570 = _4569 * 0.5;
                float3 _4680 = float3(_4566, 1.0);
                float _4673 = 1.0 - _992.sample(_992Smplr, _4680.xy, uint(rint(_4680.z)), level(_3796.y)).w;
                bool _4577 = _4570 < _4673;
                bool2 _19790 = bool2(_4577);
                _17369 = select(_4566, _17369, _19790);
                _17367 = select(_17367, _4566, _19790);
                _17366 = _4577 ? _17366 : _4570;
                _17365 = _4577 ? _17365 : _4673;
                _17363 = _4577 ? _4570 : _17363;
                _17361 = _4577 ? _4673 : _17361;
                _17360++;
                continue;
            }
            float _4593 = _17361 - _17363;
            _17372 = mix(_17367, _17369, float2(fast::clamp(_4593 / fast::max(_4593 - (_17365 - _17366), 9.9999997473787516355514526367188e-06), 0.0, 1.0)));
            break;
        } while(false);
        if (_3718)
        {
            float3 _4690 = float3(_17372, 0.0);
            float4 _4691 = _992.sample(_992Smplr, _4690.xy, uint(rint(_4690.z)));
            if ((_1015._m7 & 1024) == 1024)
            {
                if (_4691.w < _1015._m8)
                {
                    discard_fragment();
                }
            }
            float4 _18501;
            if (_343._m26 == 2)
            {
                float3 _18499;
                do
                {
                    int3 _4751 = clamp(int3(floor(((_3779._m0 - _343._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_343._m5._m3.xyz) - int3(1));
                    int _4778 = (((((_4751.z * int(_343._m5._m3.y)) + _4751.y) * int(_343._m5._m3.x)) + _4751.x) * 2) + 1;
                    if (_1343._m0[_4778] < 3)
                    {
                        _18499 = float3(0.0, 0.20000000298023223876953125, 1.0);
                        break;
                    }
                    else
                    {
                        if (_1343._m0[_4778] < 6)
                        {
                            _18499 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                            break;
                        }
                        else
                        {
                            if (_1343._m0[_4778] < 9)
                            {
                                _18499 = float3(1.0, 0.60000002384185791015625, 0.0);
                                break;
                            }
                        }
                    }
                    _18499 = float3(1.0, 0.100000001490116119384765625, 0.0);
                    break;
                } while(false);
                float3 _4700 = _18499 * (0.5 + dot(_4691.xyz, float3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625)));
                float4 _16715 = _4691;
                _16715.x = _4700.x;
                _16715.y = _4700.y;
                _16715.z = _4700.z;
                _18501 = _16715;
            }
            else
            {
                _18501 = _4691;
            }
            out.m_3713 = _18501;
            out.m_3713 *= _3779._m8;
            float _4797 = _3789 - _343._m17;
            float _4799 = fast::clamp(_4797 * 0.0078125, 0.0, 1.0);
            float3 _18629;
            float3 _18630;
            float3 _18635;
            if (_4799 < 1.0)
            {
                float4 _18557;
                float3 _18558;
                if ((_1015._m14 & 131072) == 131072)
                {
                    _18558 = fast::normalize(_3779._m3);
                    _18557 = float4(_18501.xyz, powr(1.0 + _1015._m11, 4.0));
                }
                else
                {
                    float3 _4931 = float3(_17372, 1.0);
                    float3 _4942 = float3(_1015._m9, _1015._m9, 1.0);
                    float3 _4966 = float3(_17372, 2.0);
                    float4 _4967 = _992.sample(_992Smplr, _4966.xy, uint(rint(_4966.z)));
                    float2 _4999;
                    _4999.x = _992.calculate_clamped_lod(_992Smplr, _17372);
                    _4999.y = _992.calculate_unclamped_lod(_992Smplr, _17372);
                    float _5021 = powr(1.0 + (_1015._m11 * _4967.w), 4.0);
                    _18558 = fast::normalize(float3x3(_3779._m4, _3779._m5, _3779._m3) * (((_992.sample(_992Smplr, _4931.xy, uint(rint(_4931.z))).xyz * 2.0) - float3(1.0)) * _4942));
                    _18557 = float4(_4967.xyz * _1015._m10, _5021 * fast::min(1.0 / (1.0 + (_5021 * ((1.0 / fast::clamp(length(((_992.sample(_992Smplr, _4931.xy, uint(rint(_4931.z)), level(0.0)).xyz * 2.0) - float3(1.0)) * _4942), 0.0, 1.0)) - 1.0))), 1.0 / (1.0 + (_5021 * ((1.0 / fast::clamp(length(((_992.sample(_992Smplr, _4931.xy, uint(rint(_4931.z)), level(fast::max(1.0, _4999.x))).xyz * 2.0) - float3(1.0)) * _4942), 0.0, 1.0)) - 1.0)))));
                }
                float3 _5073 = powr(fast::max(_18557.xyz, float3(0.0)), float3(2.2000000476837158203125));
                float4 _16730;
                _16730.x = _5073.x;
                _16730.y = _5073.y;
                _16730.z = _5073.z;
                float _5081 = fract(sin(dot(_3779._m0, float3(12.98980045318603515625, 78.233001708984375, 45.16400146484375))) * 43758.546875) * 6.28318500518798828125;
                float _4811 = sin(_5081);
                float _4813 = cos(_5081);
                float3 _5196 = fast::normalize(_3779._m1);
                float _5217 = 0.5 * _5196.z;
                float4 _5255 = _1432.sample(_1432Smplr, _3779._m7);
                float4 _5262 = _1432.sample(_1432Smplr, _3779._m7);
                float _5227 = fast::max(0.25, _5255.y) * (1.0 - (_5262.x * _343._m16));
                float3 _18560;
                _18560 = float3(0.0);
                for (int _18559 = 0; _18559 < _343._m27; )
                {
                    float3 _5315 = (_343._m29[_18559]._m1.xyz * _343._m29[_18559]._m1.w) * _343._m13;
                    _18560 += (powr(fast::max(mix(float3(dot(_5315, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _5315, float3(_343._m14)), float3(0.0)), float3(2.2000000476837158203125)) * fast::max(_343._m29[_18559]._m0.z, 0.0));
                    _18559++;
                    continue;
                }
                float3 _5250 = (powr(fast::max((powr(float3(2.0) + _915.sample(_915Smplr, _5196, level(6.0)).xyz, float3(2.0)) * float3(_343._m12)) * _5227, float3(0.0)), float3(2.2000000476837158203125)) * mix(0.5, 1.0, 0.5 + _5217)) + (((_18560 * float3(0.1500000059604644775390625, 0.1599999964237213134765625, 0.0900000035762786865234375)) * powr(fast::max(float3(_5227), float3(0.0)), float3(2.2000000476837158203125))) * (0.5 - _5217));
                float3 _18572;
                float3 _18575;
                if (_343._m23 == 0)
                {
                    int3 _5356 = clamp(int3(floor(((_3779._m0 - _343._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_343._m5._m3.xyz) - int3(1));
                    int _5377 = ((((_5356.z * int(_343._m5._m3.y)) + _5356.y) * int(_343._m5._m3.x)) + _5356.x) * 2;
                    int _5383 = _5377 + 1;
                    float3 _18573;
                    float3 _18576;
                    _18576 = float3(0.0);
                    _18573 = float3(0.0);
                    float3 _19283;
                    float3 _19284;
                    for (int _18561 = 0; _18561 < _1343._m0[_5383]; _18576 = _19284, _18573 = _19283, _18561++)
                    {
                        int _5126 = _1343._m0[_5377] + _18561;
                        do
                        {
                            float3 _5423 = _2990._m1[_1360._m0[_5126]]._m0.xyz - _3779._m0;
                            float _5432 = fast::clamp(1.0 - (length(_5423) / _2990._m1[_1360._m0[_5126]]._m0.w), 0.0, 1.0);
                            if (_5432 <= 0.0)
                            {
                                _19284 = _18576;
                                _19283 = _18573;
                                break;
                            }
                            float3 _5446 = fast::normalize(_343._m2 * float4(_5423, 0.0)).xyz;
                            bool _5457 = _1015._m14 != 0;
                            float _5461 = dot(_5446, _18558);
                            float _19099;
                            if ((((_1015._m7 & 112) != int(0u)) || ((_1015._m7 & 8) != int(0u))) || _5457)
                            {
                                _19099 = abs(_5461);
                            }
                            else
                            {
                                _19099 = fast::max(0.0, _5461);
                            }
                            if ((_5432 * _19099) <= 0.0)
                            {
                                _19284 = _18576;
                                _19283 = _18573;
                                break;
                            }
                            float3 _5553 = (_2990._m1[_1360._m0[_5126]]._m1.xyz * _2990._m1[_1360._m0[_5126]]._m1.w) * _343._m13;
                            float3 _5566 = powr(fast::max(mix(float3(dot(_5553, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _5553, float3(_343._m14)) * _5432, float3(0.0)), float3(2.2000000476837158203125));
                            float _19157;
                            do
                            {
                                if (_2990._m1[_1360._m0[_5126]]._m2.x < 0.0)
                                {
                                    _19157 = 1.0;
                                    break;
                                }
                                float2 _5629 = float2(int2(_2168.get_width(), _2168.get_height()));
                                float2 _5636 = _2990._m1[_1360._m0[_5126]]._m2 / _5629;
                                float3 _5646 = _3779._m0 - _2990._m1[_1360._m0[_5126]]._m0.xyz;
                                float _5658 = ((_2990._m1[_1360._m0[_5126]]._m0.w * 3.0) * (length(_5646) / _2990._m1[_1360._m0[_5126]]._m0.w)) * 0.004999999888241291046142578125;
                                float3 _5680 = (_3779._m0 + ((_3779._m1 * _5658) * (1.0 - fast::max(dot(_3779._m1, fast::normalize(-_5646)), 0.0)))) - _2990._m1[_1360._m0[_5126]]._m0.xyz;
                                float _5686 = length(_5680) / _2990._m1[_1360._m0[_5126]]._m0.w;
                                float3 _5817 = abs(_5680);
                                float _5819 = _5817.x;
                                float _5821 = _5817.y;
                                bool _5822 = _5819 >= _5821;
                                bool _5830;
                                if (_5822)
                                {
                                    _5830 = _5819 >= _5817.z;
                                }
                                else
                                {
                                    _5830 = _5822;
                                }
                                int _19102;
                                if (_5830)
                                {
                                    _19102 = (_5680.x > 0.0) ? 0 : 1;
                                }
                                else
                                {
                                    bool _5856 = _5821 >= _5819;
                                    bool _5864;
                                    if (_5856)
                                    {
                                        _5864 = _5821 >= _5817.z;
                                    }
                                    else
                                    {
                                        _5864 = _5856;
                                    }
                                    int _19104;
                                    if (_5864)
                                    {
                                        _19104 = (_5680.y > 0.0) ? 2 : 3;
                                    }
                                    else
                                    {
                                        _19104 = (_5680.z > 0.0) ? 4 : 5;
                                    }
                                    _19102 = _19104;
                                }
                                float3 _19107;
                                float3 _19112;
                                if (_19102 == 0)
                                {
                                    _19112 = float3(0.0, -1.0, 0.0);
                                    _19107 = float3(0.0, 0.0, -1.0);
                                }
                                else
                                {
                                    float3 _19108;
                                    float3 _19113;
                                    if (_19102 == 1)
                                    {
                                        _19113 = float3(0.0, -1.0, 0.0);
                                        _19108 = float3(0.0, 0.0, 1.0);
                                    }
                                    else
                                    {
                                        float3 _19109;
                                        float3 _19114;
                                        if (_19102 == 2)
                                        {
                                            _19114 = float3(0.0, 0.0, 1.0);
                                            _19109 = float3(1.0, 0.0, 0.0);
                                        }
                                        else
                                        {
                                            bool _5928 = _19102 == 3;
                                            float3 _19110;
                                            if (_5928)
                                            {
                                                _19110 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                _19110 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_19102 == 4));
                                            }
                                            _19114 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_5928));
                                            _19109 = _19110;
                                        }
                                        _19113 = _19114;
                                        _19108 = _19109;
                                    }
                                    _19112 = _19113;
                                    _19107 = _19108;
                                }
                                float2 _5698 = float2(0.5) / _5629;
                                float2 _5701 = _5636 + _5698;
                                float2 _5707 = (_5636 + float2(0.03125)) - _5698;
                                float _5714 = _5432 * fast::clamp(1.0 - (_3789 * 0.00048828125), 0.0, 1.0);
                                int _19117;
                                if (_5714 > 0.300000011920928955078125)
                                {
                                    _19117 = 1;
                                }
                                else
                                {
                                    _19117 = (_5714 > 0.100000001490116119384765625) ? 2 : 4;
                                }
                                int _5727 = max(1, (_343._m18 / _19117));
                                float _19119;
                                _19119 = 0.0;
                                float _5801;
                                for (int _19118 = 0; _19118 < _5727; _19119 = _5801, _19118++)
                                {
                                    float3 _5773 = _5680 + (((_19107 * ((_4813 * _2435[_19118].x) - (_4811 * _2435[_19118].y))) - (_19112 * ((_4811 * _2435[_19118].x) + (_4813 * _2435[_19118].y)))) * _5658);
                                    float3 _5945 = abs(_5773);
                                    float _5947 = _5945.x;
                                    float _5949 = _5945.y;
                                    bool _5950 = _5947 >= _5949;
                                    bool _5958;
                                    if (_5950)
                                    {
                                        _5958 = _5947 >= _5945.z;
                                    }
                                    else
                                    {
                                        _5958 = _5950;
                                    }
                                    float _19120;
                                    float _19125;
                                    float _19130;
                                    int _19135;
                                    if (_5958)
                                    {
                                        bool _5964 = _5773.x > 0.0;
                                        float _19121;
                                        if (_5964)
                                        {
                                            _19121 = -_5773.z;
                                        }
                                        else
                                        {
                                            _19121 = _5773.z;
                                        }
                                        _19135 = _5964 ? 0 : 1;
                                        _19130 = _5947;
                                        _19125 = -_5773.y;
                                        _19120 = _19121;
                                    }
                                    else
                                    {
                                        bool _5984 = _5949 >= _5947;
                                        bool _5992;
                                        if (_5984)
                                        {
                                            _5992 = _5949 >= _5945.z;
                                        }
                                        else
                                        {
                                            _5992 = _5984;
                                        }
                                        float _19122;
                                        float _19127;
                                        float _19132;
                                        int _19137;
                                        if (_5992)
                                        {
                                            bool _5998 = _5773.y > 0.0;
                                            float _19128;
                                            if (_5998)
                                            {
                                                _19128 = _5773.z;
                                            }
                                            else
                                            {
                                                _19128 = -_5773.z;
                                            }
                                            _19137 = _5998 ? 2 : 3;
                                            _19132 = _5949;
                                            _19127 = _19128;
                                            _19122 = _5773.x;
                                        }
                                        else
                                        {
                                            bool _6016 = _5773.z > 0.0;
                                            float _19124;
                                            if (_6016)
                                            {
                                                _19124 = _5773.x;
                                            }
                                            else
                                            {
                                                _19124 = -_5773.x;
                                            }
                                            _19137 = _6016 ? 4 : 5;
                                            _19132 = _5945.z;
                                            _19127 = -_5773.y;
                                            _19122 = _19124;
                                        }
                                        _19135 = _19137;
                                        _19130 = _19132;
                                        _19125 = _19127;
                                        _19120 = _19122;
                                    }
                                    float2 _6041 = (float2(_19120, _19125) / float2(2.0 * _19130)) + float2(0.5);
                                    _6041.y = 1.0 - _6041.y;
                                    float3 _5797 = float3(fast::clamp(_5636 + (_6041 * float2(0.03125)), _5701, _5707), _5686);
                                    float _19140;
                                    do
                                    {
                                        if (_19135 == 0)
                                        {
                                            _19140 = _2168.sample_compare(_2168Smplr, _5797.xy, _5686);
                                            break;
                                        }
                                        else
                                        {
                                            if (_19135 == 1)
                                            {
                                                _19140 = _2179.sample_compare(_2179Smplr, _5797.xy, _5686);
                                                break;
                                            }
                                            else
                                            {
                                                if (_19135 == 2)
                                                {
                                                    _19140 = _2190.sample_compare(_2190Smplr, _5797.xy, _5686);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_19135 == 3)
                                                    {
                                                        _19140 = _2201.sample_compare(_2201Smplr, _5797.xy, _5686);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_19135 == 4)
                                                        {
                                                            _19140 = _2212.sample_compare(_2212Smplr, _5797.xy, _5686);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            _19140 = _2219.sample_compare(_2219Smplr, _5797.xy, _5686);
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
                                    _5801 = _19119 + _19140;
                                }
                                _19157 = _19119 / float(_5727);
                                break;
                            } while(false);
                            if (_19157 <= 0.0)
                            {
                                _19284 = _18576;
                                _19283 = _18573;
                                break;
                            }
                            bool _5494 = !_5457;
                            bool _5500;
                            if (_5494)
                            {
                                _5500 = _343._m19 != 0;
                            }
                            else
                            {
                                _5500 = _5494;
                            }
                            float _19270;
                            if (_5500)
                            {
                                float _19237;
                                do
                                {
                                    float3 _6135 = fast::normalize(float3(dot(_5446, _3779._m4), dot(_5446, _3779._m5), dot(_5446, _3779._m3)));
                                    float2 _6148 = ((_6135.xy / float2(fast::max(_6135.z, 0.100000001490116119384765625))) * _4420) * _4420;
                                    float _6154 = length(_6148) / exp2(_3796.y);
                                    float _6256 = fast::clamp((_6154 - 0.5) * 0.666666686534881591796875, 0.0, 1.0);
                                    if (_6256 <= 0.0)
                                    {
                                        _19237 = 1.0;
                                        break;
                                    }
                                    float3 _6263 = float3(_17372, 1.0);
                                    float4 _6265 = _992.sample(_992Smplr, _6263.xy, uint(rint(_6263.z)), level(_3796.y));
                                    float _6266 = _6265.w;
                                    float _6167 = 1.0 - _6266;
                                    float _6170 = _6256 * _6167;
                                    float _6187 = fast::clamp(ceil(((_6154 * _6170) * 2.0) * _343._m21), 1.0, 16.0 * _343._m21);
                                    float3 _6204 = float3((_6148 * _6170) * (float2(1.0) / float2(int3(_992.get_width(), _992.get_height(), _992.get_array_size()).xy)), _6167) / float3(_6187);
                                    float _19232;
                                    float3 _19235;
                                    _19235 = float3(_17372, _6266);
                                    _19232 = 0.0;
                                    int _19231 = 0;
                                    for (;;)
                                    {
                                        bool _6216 = _19231 < int(_6187);
                                        bool _6222;
                                        if (_6216)
                                        {
                                            _6222 = (_19232 * 32.0) < 1.0;
                                        }
                                        else
                                        {
                                            _6222 = _6216;
                                        }
                                        if (_6222)
                                        {
                                            float3 _6226 = _19235 + _6204;
                                            float3 _6273 = float3(_6226.xy, 1.0);
                                            _19235 = _6226;
                                            _19232 = fast::max(_19232, _992.sample(_992Smplr, _6273.xy, uint(rint(_6273.z)), level(_3796.y)).w - _6226.z);
                                            _19231++;
                                            continue;
                                        }
                                        else
                                        {
                                            break;
                                        }
                                    }
                                    _19237 = fast::clamp(1.0 - (_19232 * 32.0), 0.0, 1.0);
                                    break;
                                } while(false);
                                float _5507 = _19157 * _19237;
                                if (_5507 <= 0.0)
                                {
                                    _19284 = _18576;
                                    _19283 = _18573;
                                    break;
                                }
                                _19270 = _5507;
                            }
                            else
                            {
                                _19270 = _19157;
                            }
                            _19284 = _18576 + ((_5566 * _19099) * _19270);
                            _19283 = _18573 + (((_5566 * _19270) * _16730.xyz) * powr(fast::max(0.0, dot(fast::normalize(_5446 + _3784), _18558)), _18557.w));
                            break;
                        } while(false);
                    }
                    _18575 = _18576;
                    _18572 = _18573;
                }
                else
                {
                    _18575 = float3(0.0);
                    _18572 = float3(0.0);
                }
                float3 _18571;
                float3 _18574;
                _18574 = _18575;
                _18571 = _18572;
                spvUnsafeArray<uint4, 4> _5094;
                float3 _19504;
                float3 _19505;
                for (int _18562 = 0; _18562 < _3020._m0; _18574 = _19505, _18571 = _19504, _18562++)
                {
                    _5094[0] = _3027._m1[0u];
                    _5094[1] = _3027._m1[1u];
                    _5094[2] = _3027._m1[2u];
                    _5094[3] = _3027._m1[3u];
                    if ((_5094[_18562 >> 7][(_18562 >> 5) & 3] & (1u << uint(_18562 & 31))) != 0u)
                    {
                        float3 _19066;
                        float3 _19067;
                        do
                        {
                            float3 _6349 = _3020._m1[_18562]._m0.xyz - _3779._m0;
                            float _6358 = fast::clamp(1.0 - (length(_6349) / _3020._m1[_18562]._m0.w), 0.0, 1.0);
                            if (_6358 <= 0.0)
                            {
                                _19067 = _18574;
                                _19066 = _18571;
                                break;
                            }
                            float3 _6372 = fast::normalize(_343._m2 * float4(_6349, 0.0)).xyz;
                            bool _6383 = _1015._m14 != 0;
                            float _6387 = dot(_6372, _18558);
                            float _18882;
                            if ((((_1015._m7 & 112) != int(0u)) || ((_1015._m7 & 8) != int(0u))) || _6383)
                            {
                                _18882 = abs(_6387);
                            }
                            else
                            {
                                _18882 = fast::max(0.0, _6387);
                            }
                            if ((_6358 * _18882) <= 0.0)
                            {
                                _19067 = _18574;
                                _19066 = _18571;
                                break;
                            }
                            float3 _6479 = (_3020._m1[_18562]._m1.xyz * _3020._m1[_18562]._m1.w) * _343._m13;
                            float3 _6492 = powr(fast::max(mix(float3(dot(_6479, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _6479, float3(_343._m14)) * _6358, float3(0.0)), float3(2.2000000476837158203125));
                            float _18940;
                            do
                            {
                                if (_3020._m1[_18562]._m2.x < 0.0)
                                {
                                    _18940 = 1.0;
                                    break;
                                }
                                float2 _6555 = float2(int2(_2168.get_width(), _2168.get_height()));
                                float2 _6562 = _3020._m1[_18562]._m2 / _6555;
                                float3 _6572 = _3779._m0 - _3020._m1[_18562]._m0.xyz;
                                float _6584 = ((_3020._m1[_18562]._m0.w * 3.0) * (length(_6572) / _3020._m1[_18562]._m0.w)) * 0.004999999888241291046142578125;
                                float3 _6606 = (_3779._m0 + ((_3779._m1 * _6584) * (1.0 - fast::max(dot(_3779._m1, fast::normalize(-_6572)), 0.0)))) - _3020._m1[_18562]._m0.xyz;
                                float _6612 = length(_6606) / _3020._m1[_18562]._m0.w;
                                float3 _6743 = abs(_6606);
                                float _6745 = _6743.x;
                                float _6747 = _6743.y;
                                bool _6748 = _6745 >= _6747;
                                bool _6756;
                                if (_6748)
                                {
                                    _6756 = _6745 >= _6743.z;
                                }
                                else
                                {
                                    _6756 = _6748;
                                }
                                int _18885;
                                if (_6756)
                                {
                                    _18885 = (_6606.x > 0.0) ? 0 : 1;
                                }
                                else
                                {
                                    bool _6782 = _6747 >= _6745;
                                    bool _6790;
                                    if (_6782)
                                    {
                                        _6790 = _6747 >= _6743.z;
                                    }
                                    else
                                    {
                                        _6790 = _6782;
                                    }
                                    int _18887;
                                    if (_6790)
                                    {
                                        _18887 = (_6606.y > 0.0) ? 2 : 3;
                                    }
                                    else
                                    {
                                        _18887 = (_6606.z > 0.0) ? 4 : 5;
                                    }
                                    _18885 = _18887;
                                }
                                float3 _18890;
                                float3 _18895;
                                if (_18885 == 0)
                                {
                                    _18895 = float3(0.0, -1.0, 0.0);
                                    _18890 = float3(0.0, 0.0, -1.0);
                                }
                                else
                                {
                                    float3 _18891;
                                    float3 _18896;
                                    if (_18885 == 1)
                                    {
                                        _18896 = float3(0.0, -1.0, 0.0);
                                        _18891 = float3(0.0, 0.0, 1.0);
                                    }
                                    else
                                    {
                                        float3 _18892;
                                        float3 _18897;
                                        if (_18885 == 2)
                                        {
                                            _18897 = float3(0.0, 0.0, 1.0);
                                            _18892 = float3(1.0, 0.0, 0.0);
                                        }
                                        else
                                        {
                                            bool _6854 = _18885 == 3;
                                            float3 _18893;
                                            if (_6854)
                                            {
                                                _18893 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                _18893 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_18885 == 4));
                                            }
                                            _18897 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_6854));
                                            _18892 = _18893;
                                        }
                                        _18896 = _18897;
                                        _18891 = _18892;
                                    }
                                    _18895 = _18896;
                                    _18890 = _18891;
                                }
                                float2 _6624 = float2(0.5) / _6555;
                                float2 _6627 = _6562 + _6624;
                                float2 _6633 = (_6562 + float2(0.03125)) - _6624;
                                float _6640 = _6358 * fast::clamp(1.0 - (_3789 * 0.00048828125), 0.0, 1.0);
                                int _18900;
                                if (_6640 > 0.300000011920928955078125)
                                {
                                    _18900 = 1;
                                }
                                else
                                {
                                    _18900 = (_6640 > 0.100000001490116119384765625) ? 2 : 4;
                                }
                                int _6653 = max(1, (_343._m18 / _18900));
                                float _18902;
                                _18902 = 0.0;
                                float _6727;
                                for (int _18901 = 0; _18901 < _6653; _18902 = _6727, _18901++)
                                {
                                    float3 _6699 = _6606 + (((_18890 * ((_4813 * _2435[_18901].x) - (_4811 * _2435[_18901].y))) - (_18895 * ((_4811 * _2435[_18901].x) + (_4813 * _2435[_18901].y)))) * _6584);
                                    float3 _6871 = abs(_6699);
                                    float _6873 = _6871.x;
                                    float _6875 = _6871.y;
                                    bool _6876 = _6873 >= _6875;
                                    bool _6884;
                                    if (_6876)
                                    {
                                        _6884 = _6873 >= _6871.z;
                                    }
                                    else
                                    {
                                        _6884 = _6876;
                                    }
                                    float _18903;
                                    float _18908;
                                    float _18913;
                                    int _18918;
                                    if (_6884)
                                    {
                                        bool _6890 = _6699.x > 0.0;
                                        float _18904;
                                        if (_6890)
                                        {
                                            _18904 = -_6699.z;
                                        }
                                        else
                                        {
                                            _18904 = _6699.z;
                                        }
                                        _18918 = _6890 ? 0 : 1;
                                        _18913 = _6873;
                                        _18908 = -_6699.y;
                                        _18903 = _18904;
                                    }
                                    else
                                    {
                                        bool _6910 = _6875 >= _6873;
                                        bool _6918;
                                        if (_6910)
                                        {
                                            _6918 = _6875 >= _6871.z;
                                        }
                                        else
                                        {
                                            _6918 = _6910;
                                        }
                                        float _18905;
                                        float _18910;
                                        float _18915;
                                        int _18920;
                                        if (_6918)
                                        {
                                            bool _6924 = _6699.y > 0.0;
                                            float _18911;
                                            if (_6924)
                                            {
                                                _18911 = _6699.z;
                                            }
                                            else
                                            {
                                                _18911 = -_6699.z;
                                            }
                                            _18920 = _6924 ? 2 : 3;
                                            _18915 = _6875;
                                            _18910 = _18911;
                                            _18905 = _6699.x;
                                        }
                                        else
                                        {
                                            bool _6942 = _6699.z > 0.0;
                                            float _18907;
                                            if (_6942)
                                            {
                                                _18907 = _6699.x;
                                            }
                                            else
                                            {
                                                _18907 = -_6699.x;
                                            }
                                            _18920 = _6942 ? 4 : 5;
                                            _18915 = _6871.z;
                                            _18910 = -_6699.y;
                                            _18905 = _18907;
                                        }
                                        _18918 = _18920;
                                        _18913 = _18915;
                                        _18908 = _18910;
                                        _18903 = _18905;
                                    }
                                    float2 _6967 = (float2(_18903, _18908) / float2(2.0 * _18913)) + float2(0.5);
                                    _6967.y = 1.0 - _6967.y;
                                    float3 _6723 = float3(fast::clamp(_6562 + (_6967 * float2(0.03125)), _6627, _6633), _6612);
                                    float _18923;
                                    do
                                    {
                                        if (_18918 == 0)
                                        {
                                            _18923 = _2168.sample_compare(_2168Smplr, _6723.xy, _6612);
                                            break;
                                        }
                                        else
                                        {
                                            if (_18918 == 1)
                                            {
                                                _18923 = _2179.sample_compare(_2179Smplr, _6723.xy, _6612);
                                                break;
                                            }
                                            else
                                            {
                                                if (_18918 == 2)
                                                {
                                                    _18923 = _2190.sample_compare(_2190Smplr, _6723.xy, _6612);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_18918 == 3)
                                                    {
                                                        _18923 = _2201.sample_compare(_2201Smplr, _6723.xy, _6612);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_18918 == 4)
                                                        {
                                                            _18923 = _2212.sample_compare(_2212Smplr, _6723.xy, _6612);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            _18923 = _2219.sample_compare(_2219Smplr, _6723.xy, _6612);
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
                                    _6727 = _18902 + _18923;
                                }
                                _18940 = _18902 / float(_6653);
                                break;
                            } while(false);
                            if (_18940 <= 0.0)
                            {
                                _19067 = _18574;
                                _19066 = _18571;
                                break;
                            }
                            bool _6420 = !_6383;
                            bool _6426;
                            if (_6420)
                            {
                                _6426 = _343._m19 != 0;
                            }
                            else
                            {
                                _6426 = _6420;
                            }
                            float _19053;
                            if (_6426)
                            {
                                float _19020;
                                do
                                {
                                    float3 _7061 = fast::normalize(float3(dot(_6372, _3779._m4), dot(_6372, _3779._m5), dot(_6372, _3779._m3)));
                                    float2 _7074 = ((_7061.xy / float2(fast::max(_7061.z, 0.100000001490116119384765625))) * _4420) * _4420;
                                    float _7080 = length(_7074) / exp2(_3796.y);
                                    float _7182 = fast::clamp((_7080 - 0.5) * 0.666666686534881591796875, 0.0, 1.0);
                                    if (_7182 <= 0.0)
                                    {
                                        _19020 = 1.0;
                                        break;
                                    }
                                    float3 _7189 = float3(_17372, 1.0);
                                    float4 _7191 = _992.sample(_992Smplr, _7189.xy, uint(rint(_7189.z)), level(_3796.y));
                                    float _7192 = _7191.w;
                                    float _7093 = 1.0 - _7192;
                                    float _7096 = _7182 * _7093;
                                    float _7113 = fast::clamp(ceil(((_7080 * _7096) * 2.0) * _343._m21), 1.0, 16.0 * _343._m21);
                                    float3 _7130 = float3((_7074 * _7096) * (float2(1.0) / float2(int3(_992.get_width(), _992.get_height(), _992.get_array_size()).xy)), _7093) / float3(_7113);
                                    float _19015;
                                    float3 _19018;
                                    _19018 = float3(_17372, _7192);
                                    _19015 = 0.0;
                                    int _19014 = 0;
                                    for (;;)
                                    {
                                        bool _7142 = _19014 < int(_7113);
                                        bool _7148;
                                        if (_7142)
                                        {
                                            _7148 = (_19015 * 32.0) < 1.0;
                                        }
                                        else
                                        {
                                            _7148 = _7142;
                                        }
                                        if (_7148)
                                        {
                                            float3 _7152 = _19018 + _7130;
                                            float3 _7199 = float3(_7152.xy, 1.0);
                                            _19018 = _7152;
                                            _19015 = fast::max(_19015, _992.sample(_992Smplr, _7199.xy, uint(rint(_7199.z)), level(_3796.y)).w - _7152.z);
                                            _19014++;
                                            continue;
                                        }
                                        else
                                        {
                                            break;
                                        }
                                    }
                                    _19020 = fast::clamp(1.0 - (_19015 * 32.0), 0.0, 1.0);
                                    break;
                                } while(false);
                                float _6433 = _18940 * _19020;
                                if (_6433 <= 0.0)
                                {
                                    _19067 = _18574;
                                    _19066 = _18571;
                                    break;
                                }
                                _19053 = _6433;
                            }
                            else
                            {
                                _19053 = _18940;
                            }
                            _19067 = _18574 + ((_6492 * _18882) * _19053);
                            _19066 = _18571 + (((_6492 * _19053) * _16730.xyz) * powr(fast::max(0.0, dot(fast::normalize(_6372 + _3784), _18558)), _18557.w));
                            break;
                        } while(false);
                        _19505 = _19067;
                        _19504 = _19066;
                    }
                    else
                    {
                        _19505 = _18574;
                        _19504 = _18571;
                    }
                }
                float3 _18625;
                do
                {
                    float4 _7322 = _1417.sample(_1417Smplr, _3779._m7);
                    float3 _7330 = ((_7322.xyz * 2.0) - float3(1.0)) * _343._m15;
                    float _7248 = length(_7330);
                    if (_7248 == 0.0)
                    {
                        _18625 = _18574;
                        break;
                    }
                    float _7274 = _7248 * ((dot(_3779._m3, fast::normalize(float3x3(_343._m2[0].xyz, _343._m2[1].xyz, _343._m2[2].xyz) * _7330)) < (-0.25)) ? 0.25 : 1.0);
                    if (_7274 == 0.0)
                    {
                        _18625 = _18574;
                        break;
                    }
                    float3 _7290 = (_3779._m0 * 0.0500000007450580596923828125) + float3(float(_343._m11) * 0.0005000000237487256526947021484375);
                    float3 _7345 = floor(_7290);
                    float3 _7348 = _7290 - _7345;
                    float3 _7356 = (_7348 * _7348) * (float3(3.0) - (_7348 * 2.0));
                    float3 _7430 = fract(_7345 * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _7439 = _7430 + float3(dot(_7430, _7430.yxz + float3(19.1900005340576171875)));
                    float _7441 = _7439.x;
                    float _7443 = _7439.y;
                    float _7446 = _7439.z;
                    float3 _7473 = fract((_7345 + float3(1.0, 0.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _7482 = _7473 + float3(dot(_7473, _7473.yxz + float3(19.1900005340576171875)));
                    float _7484 = _7482.x;
                    float _7486 = _7482.y;
                    float _7489 = _7482.z;
                    float _7370 = _7356.x;
                    float3 _7516 = fract((_7345 + float3(0.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _7525 = _7516 + float3(dot(_7516, _7516.yxz + float3(19.1900005340576171875)));
                    float _7527 = _7525.x;
                    float _7529 = _7525.y;
                    float _7532 = _7525.z;
                    float3 _7559 = fract((_7345 + float3(1.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _7568 = _7559 + float3(dot(_7559, _7559.yxz + float3(19.1900005340576171875)));
                    float _7570 = _7568.x;
                    float _7572 = _7568.y;
                    float _7575 = _7568.z;
                    float _7388 = _7356.z;
                    float3 _7602 = fract((_7345 + float3(0.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _7611 = _7602 + float3(dot(_7602, _7602.yxz + float3(19.1900005340576171875)));
                    float _7613 = _7611.x;
                    float _7615 = _7611.y;
                    float _7618 = _7611.z;
                    float3 _7645 = fract((_7345 + float3(1.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _7654 = _7645 + float3(dot(_7645, _7645.yxz + float3(19.1900005340576171875)));
                    float _7656 = _7654.x;
                    float _7658 = _7654.y;
                    float _7661 = _7654.z;
                    float3 _7688 = fract((_7345 + float3(0.0, 1.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _7697 = _7688 + float3(dot(_7688, _7688.yxz + float3(19.1900005340576171875)));
                    float _7699 = _7697.x;
                    float _7701 = _7697.y;
                    float _7704 = _7697.z;
                    float3 _7731 = fract((_7345 + float3(1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _7740 = _7731 + float3(dot(_7731, _7731.yxz + float3(19.1900005340576171875)));
                    float _7742 = _7740.x;
                    float _7744 = _7740.y;
                    float _7747 = _7740.z;
                    float _7425 = mix(mix(mix(dot(_7348, float3(-1.0) + (fract(float3((_7441 + _7443) * _7446, (_7441 + _7446) * _7443, (_7443 + _7446) * _7441)) * 2.0)), dot(_7348 - float3(1.0, 0.0, 0.0), float3(-1.0) + (fract(float3((_7484 + _7486) * _7489, (_7484 + _7489) * _7486, (_7486 + _7489) * _7484)) * 2.0)), _7370), mix(dot(_7348 - float3(0.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_7527 + _7529) * _7532, (_7527 + _7532) * _7529, (_7529 + _7532) * _7527)) * 2.0)), dot(_7348 - float3(1.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_7570 + _7572) * _7575, (_7570 + _7575) * _7572, (_7572 + _7575) * _7570)) * 2.0)), _7370), _7388), mix(mix(dot(_7348 - float3(0.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_7613 + _7615) * _7618, (_7613 + _7618) * _7615, (_7615 + _7618) * _7613)) * 2.0)), dot(_7348 - float3(1.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_7656 + _7658) * _7661, (_7656 + _7661) * _7658, (_7658 + _7661) * _7656)) * 2.0)), _7370), mix(dot(_7348 - float3(0.0, 1.0, 1.0), float3(-1.0) + (fract(float3((_7699 + _7701) * _7704, (_7699 + _7704) * _7701, (_7701 + _7704) * _7699)) * 2.0)), dot(_7348 - float3(1.0), float3(-1.0) + (fract(float3((_7742 + _7744) * _7747, (_7742 + _7747) * _7744, (_7744 + _7747) * _7742)) * 2.0)), _7370), _7388), _7356.y);
                    _18625 = _18574 + fast::max(float3(0.0), ((_5250 + _18574) * _7274) * fast::clamp(powr(1.019999980926513671875 - abs(_7425), 5.0), 0.0, 1.0));
                    break;
                } while(false);
                bool _7797 = (_1015._m7 & 112) != int(0u);
                bool _7801 = (_1015._m7 & 8) != int(0u);
                bool _7804 = _1015._m14 != 0;
                float _7942 = 1.0 - fast::clamp(_4797 * 0.001953125, 0.0, 1.0);
                float3 _18627;
                float3 _18628;
                _18628 = _18625;
                _18627 = _18571;
                float3 _19518;
                float3 _19519;
                float _19674;
                float _18756;
                for (int _18626 = 0; _18626 < _343._m27; _18756 = _19674, _18628 = _19519, _18627 = _19518, _18626++)
                {
                    float3 _7826 = fast::normalize(_343._m2 * float4(_343._m29[_18626]._m0.xyz, 0.0)).xyz;
                    float _7830 = dot(_7826, _18558);
                    float _18724;
                    if ((_7797 || _7801) || _7804)
                    {
                        _18724 = abs(_7830);
                    }
                    else
                    {
                        _18724 = fast::max(0.0, _7830);
                    }
                    if (_18724 <= 0.0)
                    {
                        _19674 = _18756;
                        _19519 = _18628;
                        _19518 = _18627;
                        continue;
                    }
                    float _18774;
                    if (_343._m29[_18626]._m5 > 0.0)
                    {
                        float _7986 = mix(1.0, _1610.sample(_1610Smplr, (((_3779._m0.xy + (_343._m41.xy * (_343._m41.z - _3779._m0.z))) - _343._m40.xy) * _343._m40.zw), level(0.0)).x, _343._m29[_18626]._m5 * fast::clamp(1.0 - ((_3779._m0.z - _343._m41.z) * _343._m41.w), 0.0, 1.0));
                        if (_7986 <= 0.0)
                        {
                            _19674 = _18756;
                            _19519 = _18628;
                            _19518 = _18627;
                            continue;
                        }
                        _18774 = _7986;
                    }
                    else
                    {
                        _18774 = 1.0;
                    }
                    float _18751;
                    do
                    {
                        if (_343._m29[_18626]._m3 == 0)
                        {
                            _18751 = 1.0;
                            break;
                        }
                        float2 _8038 = float2(1.0) / float2(int3(_1726.get_width(), _1726.get_height(), _1726.get_array_size()).xy);
                        bool _18743;
                        float _18752;
                        int _18727 = 0;
                        for (;;)
                        {
                            if (_18727 < _343._m29[_18626]._m3)
                            {
                                int _8121 = _18727 / 4;
                                int _8123 = spvSMod(_18727, 4);
                                float4 _8139 = _343._m29[_18626]._m7[_18727] * float4(_3779._m0 + (_5196 * _343._m29[_18626]._m2[_8121][_8123]), 1.0);
                                float _8142 = _8139.x * 0.5;
                                float _8143 = _8142 + 0.5;
                                float _8146 = _8139.y * 0.5;
                                float _8147 = 0.5 - _8146;
                                float _8149 = _8139.z;
                                float3 _8150 = float3(_8143, _8147, _8149);
                                float _8166 = _8038.x * 2.0;
                                float _8167 = fast::min(fast::min(_8143, _8147), fast::min(0.5 - _8142, _8146 + 0.5)) - _8166;
                                if ((isunordered(_8167, 0.0) || _8167 < 0.0))
                                {
                                    _18727++;
                                    continue;
                                }
                                float _8215 = float(_343._m29[_18626]._m4 + _18727);
                                int _18728;
                                float _18729;
                                _18729 = 0.0;
                                _18728 = -1;
                                float _18750;
                                for (; _18728 <= 1; _18729 = _18750, _18728++)
                                {
                                    _18750 = _18729;
                                    for (int _18748 = -1; _18748 <= 1; )
                                    {
                                        float4 _8242 = float4(_8150.xy + (float2(float(_18728), float(_18748)) * _8038), _8215, _8149);
                                        _18750 += _1726.sample_compare(_1726Smplr, _8242.xy, uint(rint(_8242.z)), _8149);
                                        _18748++;
                                        continue;
                                    }
                                }
                                float _8256 = _18729 * 0.111111111938953399658203125;
                                int _8187 = _18727 + 1;
                                bool _8193 = _343._m29[_18626]._m6 > 0.0;
                                float _18730;
                                if ((_8187 == _343._m29[_18626]._m3) && _8193)
                                {
                                    _18730 = mix(1.0, _8256, fast::clamp(_8167 / _343._m29[_18626]._m6, 0.0, 1.0));
                                }
                                else
                                {
                                    _18730 = _8256;
                                }
                                float _8063 = _8167 * 10.0;
                                bool _8065 = _8063 < 1.0;
                                bool _8072;
                                if (_8065)
                                {
                                    _8072 = _8187 < _343._m29[_18626]._m3;
                                }
                                else
                                {
                                    _8072 = _8065;
                                }
                                float _18740;
                                if (_8072)
                                {
                                    float4 _8281 = _343._m29[_18626]._m7[_8187] * float4(_3779._m0 + (_5196 * _343._m29[_18626]._m2[_8187 / 4][spvSMod(_8187, 4)]), 1.0);
                                    float _8284 = _8281.x * 0.5;
                                    float _8285 = _8284 + 0.5;
                                    float _8288 = _8281.y * 0.5;
                                    float _8289 = 0.5 - _8288;
                                    float _8291 = _8281.z;
                                    float3 _8292 = float3(_8285, _8289, _8291);
                                    float _8309 = fast::min(fast::min(_8285, _8289), fast::min(0.5 - _8284, _8288 + 0.5)) - _8166;
                                    float _18741;
                                    if (_8309 >= 0.0)
                                    {
                                        float _8357 = float(_343._m29[_18626]._m4 + _8187);
                                        int _18735;
                                        float _18736;
                                        _18736 = 0.0;
                                        _18735 = -1;
                                        float _18747;
                                        for (; _18735 <= 1; _18736 = _18747, _18735++)
                                        {
                                            _18747 = _18736;
                                            for (int _18745 = -1; _18745 <= 1; )
                                            {
                                                float4 _8384 = float4(_8292.xy + (float2(float(_18735), float(_18745)) * _8038), _8357, _8291);
                                                _18747 += _1726.sample_compare(_1726Smplr, _8384.xy, uint(rint(_8384.z)), _8291);
                                                _18745++;
                                                continue;
                                            }
                                        }
                                        float _8398 = _18736 * 0.111111111938953399658203125;
                                        float _18737;
                                        if (((_18727 + 2) == _343._m29[_18626]._m3) && _8193)
                                        {
                                            _18737 = mix(1.0, _8398, fast::clamp(_8309 / _343._m29[_18626]._m6, 0.0, 1.0));
                                        }
                                        else
                                        {
                                            _18737 = _8398;
                                        }
                                        _18741 = mix(_18737, _18730, _8063);
                                    }
                                    else
                                    {
                                        float _18742;
                                        if (_8193)
                                        {
                                            _18742 = mix(1.0, _18730, _8063);
                                        }
                                        else
                                        {
                                            _18742 = _18730;
                                        }
                                        _18741 = _18742;
                                    }
                                    _18740 = _18741;
                                }
                                else
                                {
                                    _18740 = _18730;
                                }
                                _18752 = _18740;
                                _18743 = true;
                                break;
                            }
                            else
                            {
                                _18752 = _18756;
                                _18743 = false;
                                break;
                            }
                        }
                        if (_18743)
                        {
                            _18751 = _18752;
                            break;
                        }
                        _18751 = 1.0;
                        break;
                    } while(false);
                    float _7872 = _18774 * _18751;
                    if (_7872 <= 0.0)
                    {
                        _19674 = _18751;
                        _19519 = _18628;
                        _19518 = _18627;
                        continue;
                    }
                    bool _7878 = !_7804;
                    bool _7884;
                    if (_7878)
                    {
                        _7884 = _343._m19 != 0;
                    }
                    else
                    {
                        _7884 = _7878;
                    }
                    bool _7890;
                    if (_7884)
                    {
                        _7890 = _4420 != 0.0;
                    }
                    else
                    {
                        _7890 = _7884;
                    }
                    float _18872;
                    if (_7890 && (_7942 > 0.0))
                    {
                        float _18827;
                        do
                        {
                            float3 _8436 = fast::normalize(float3(dot(_7826, _3779._m4), dot(_7826, _3779._m5), dot(_7826, _3779._m3)));
                            float2 _8449 = ((_8436.xy / float2(fast::max(_8436.z, 0.100000001490116119384765625))) * _4420) * _4420;
                            float _8455 = length(_8449) / exp2(_3796.y);
                            float _8557 = fast::clamp((_8455 - 0.5) * 0.666666686534881591796875, 0.0, 1.0);
                            if (_8557 <= 0.0)
                            {
                                _18827 = 1.0;
                                break;
                            }
                            float3 _8564 = float3(_17372, 1.0);
                            float4 _8566 = _992.sample(_992Smplr, _8564.xy, uint(rint(_8564.z)), level(_3796.y));
                            float _8567 = _8566.w;
                            float _8468 = 1.0 - _8567;
                            float _8471 = _8557 * _8468;
                            float _8488 = fast::clamp(ceil(((_8455 * _8471) * 2.0) * _343._m21), 1.0, 16.0 * _343._m21);
                            float3 _8505 = float3((_8449 * _8471) * (float2(1.0) / float2(int3(_992.get_width(), _992.get_height(), _992.get_array_size()).xy)), _8468) / float3(_8488);
                            float _18822;
                            float3 _18825;
                            _18825 = float3(_17372, _8567);
                            _18822 = 0.0;
                            int _18821 = 0;
                            for (;;)
                            {
                                bool _8517 = _18821 < int(_8488);
                                bool _8523;
                                if (_8517)
                                {
                                    _8523 = (_18822 * 32.0) < 1.0;
                                }
                                else
                                {
                                    _8523 = _8517;
                                }
                                if (_8523)
                                {
                                    float3 _8527 = _18825 + _8505;
                                    float3 _8574 = float3(_8527.xy, 1.0);
                                    _18825 = _8527;
                                    _18822 = fast::max(_18822, _992.sample(_992Smplr, _8574.xy, uint(rint(_8574.z)), level(_3796.y)).w - _8527.z);
                                    _18821++;
                                    continue;
                                }
                                else
                                {
                                    break;
                                }
                            }
                            _18827 = fast::clamp(1.0 - (_18822 * 32.0), 0.0, 1.0);
                            break;
                        } while(false);
                        float _7902 = _7872 * mix(1.0, _18827, _7942);
                        if (_7902 <= 0.0)
                        {
                            _19674 = _18751;
                            _19519 = _18628;
                            _19518 = _18627;
                            continue;
                        }
                        _18872 = _7902;
                    }
                    else
                    {
                        _18872 = _7872;
                    }
                    float3 _8597 = (_343._m29[_18626]._m1.xyz * _343._m29[_18626]._m1.w) * _343._m13;
                    float3 _8610 = powr(fast::max(mix(float3(dot(_8597, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _8597, float3(_343._m14)), float3(0.0)), float3(2.2000000476837158203125));
                    _19674 = _18751;
                    _19519 = _18628 + ((_8610 * _18724) * _18872);
                    _19518 = _18627 + (((_8610 * _18872) * _16730.xyz) * powr(fast::max(0.0, dot(fast::normalize(_7826 + _3784), _18558)), _18557.w));
                }
                _18635 = _18627;
                _18630 = _18628;
                _18629 = _5250;
            }
            else
            {
                _18635 = float3(0.0);
                _18630 = float3(0.0);
                _18629 = float3(0.0);
            }
            float3 _18644;
            float3 _18645;
            float3 _18646;
            if (_4799 > 0.0)
            {
                float3 _4837 = float3(_4799);
                bool _8662;
                if (_3718)
                {
                    _8662 = (_1015._m7 & 120) == 0;
                }
                else
                {
                    _8662 = _3718;
                }
                float3 _8665 = fast::normalize(_3779._m1);
                float3 _18632;
                _18632 = float3(0.0);
                float3 _19520;
                for (int _18631 = 0; _18631 < _343._m27; _18632 = _19520, _18631++)
                {
                    float _8678 = dot(_343._m29[_18631]._m0.xyz, _8665);
                    float _18702;
                    if (_8662)
                    {
                        _18702 = fast::max(0.0, _8678);
                    }
                    else
                    {
                        _18702 = abs(_8678);
                    }
                    if (_18702 <= 0.0)
                    {
                        _19520 = _18632;
                        continue;
                    }
                    float _18704;
                    if (_343._m29[_18631]._m5 > 0.0)
                    {
                        _18704 = mix(1.0, _1610.sample(_1610Smplr, (((_3779._m0.xy + (_343._m41.xy * (_343._m41.z - _3779._m0.z))) - _343._m40.xy) * _343._m40.zw), level(0.0)).x, _343._m29[_18631]._m5 * fast::clamp(1.0 - ((_3779._m0.z - _343._m41.z) * _343._m41.w), 0.0, 1.0));
                    }
                    else
                    {
                        _18704 = 1.0;
                    }
                    float _18717;
                    if (_18704 > 0.0)
                    {
                        float _18707;
                        do
                        {
                            int _8794 = _343._m29[_18631]._m3 - 1;
                            if (_8794 < 0)
                            {
                                _18707 = 1.0;
                                break;
                            }
                            float4 _8875 = _343._m29[_18631]._m7[_8794] * float4(_3779._m0 + (_8665 * _343._m29[_18631]._m2[_8794 / 4][spvSMod(_8794, 4)]), 1.0);
                            float _8878 = _8875.x * 0.5;
                            float _8879 = _8878 + 0.5;
                            float _8882 = _8875.y * 0.5;
                            float _8883 = 0.5 - _8882;
                            float _8885 = _8875.z;
                            float _8903 = fast::min(fast::min(_8879, _8883), fast::min(0.5 - _8878, _8882 + 0.5)) - ((float2(1.0) / float2(int3(_1726.get_width(), _1726.get_height(), _1726.get_array_size()).xy)).x * 2.0);
                            if ((isunordered(_8903, 0.0) || _8903 < 0.0))
                            {
                                _18707 = 1.0;
                                break;
                            }
                            float4 _8830 = float4(_8879, _8883, float(_343._m29[_18631]._m4 + _8794), _8885);
                            float _8832 = _1726.sample_compare(_1726Smplr, _8830.xy, uint(rint(_8830.z)), _8885);
                            float _18706;
                            if (_343._m29[_18631]._m6 > 0.0)
                            {
                                _18706 = mix(1.0, _8832, fast::clamp(_8903 / _343._m29[_18631]._m6, 0.0, 1.0));
                            }
                            else
                            {
                                _18706 = _8832;
                            }
                            _18707 = _18706;
                            break;
                        } while(false);
                        _18717 = _18704 * _18707;
                    }
                    else
                    {
                        _18717 = _18704;
                    }
                    float3 _8925 = (_343._m29[_18631]._m1.xyz * _343._m29[_18631]._m1.w) * _343._m13;
                    _19520 = _18632 + ((powr(fast::max(mix(float3(dot(_8925, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _8925, float3(_343._m14)), float3(0.0)), float3(2.2000000476837158203125)) * _18702) * _18717);
                }
                _18646 = mix(_18629, _3779._m9, _4837);
                _18645 = mix(_18630, _3779._m10 + _18632, _4837);
                _18644 = _18635 * (1.0 - _4799);
            }
            else
            {
                _18646 = _18629;
                _18645 = _18630;
                _18644 = _18635;
            }
            float4 _3869 = out.m_3713;
            float3 _8959 = powr(fast::max((powr(fast::max(_3869.xyz, float3(0.0)), float3(2.2000000476837158203125)) * (_18646 + _18645)) + _18644, float3(0.0)), float3(0.4545454680919647216796875));
            out.m_3713.x = _8959.x;
            out.m_3713.y = _8959.y;
            out.m_3713.z = _8959.z;
            float4 _3882 = out.m_3713;
            float _8967 = _343._m6.w * _343._m34;
            float3 _9041 = transpose(float3x3(_343._m2[0].xyz, _343._m2[1].xyz, _343._m2[2].xyz)) * _343._m2[3].xyz;
            float3 _9042 = -_9041;
            float _8994 = _9042.z;
            float _8998 = fast::min(_8994, _3779._m0.z);
            float _9002 = fast::max(_8994, _3779._m0.z);
            float _9005 = _9002 - _8998;
            float _18693;
            if (_9005 > 1.0)
            {
                _18693 = ((fast::min(_9002, _343._m35) - fast::min(_8998, _343._m35)) + (_343._m37 * (exp((-fast::max(fast::max(_8998, _343._m35) - _343._m35, 0.0)) / _343._m37) - exp((-fast::max(fast::max(_9002, _343._m35) - _343._m35, 0.0)) / _343._m37)))) / _9005;
            }
            else
            {
                _18693 = exp((-fast::max((0.5 * (_8998 + _9002)) - _343._m35, 0.0)) / _343._m37);
            }
            float3 _3895 = mix(_3882.xyz, _343._m6.xyz, float3(_8967 * smoothstep(_343._m7.x, fast::max(_343._m7.y, _343._m7.x + 1.0), _3789 * mix(_18693, 1.0, _343._m36))));
            out.m_3713.x = _3895.x;
            out.m_3713.y = _3895.y;
            out.m_3713.z = _3895.z;
            float _18698;
            do
            {
                if (_343._m6.w <= 0.0)
                {
                    _18698 = 0.0;
                    break;
                }
                float _18694;
                do
                {
                    if (_343._m28.y <= 0.0)
                    {
                        _18694 = 0.0;
                        break;
                    }
                    _18694 = smoothstep(_343._m28.x, fast::max(_343._m28.y, _343._m28.x + 1.0), distance(_9042, _3779._m0));
                    break;
                } while(false);
                float _18697;
                do
                {
                    if (_343._m7.w <= 0.0)
                    {
                        _18697 = 0.0;
                        break;
                    }
                    float _18696;
                    _18696 = 0.0;
                    for (int _18695 = 0; _18695 < 16; )
                    {
                        float2 _9209 = mix(_9042.xy, _3779._m0.xy, float2((float(_18695) + 0.5) * 0.0625));
                        float2 _9220 = fast::min(_9209 - _343._m8.xy, _343._m8.zw - _9209);
                        _18696 += (1.0 - smoothstep(0.0, _343._m7.w, fast::min(_9220.x, _9220.y)));
                        _18695++;
                        continue;
                    }
                    _18697 = 1.0 - exp(-(((_18696 * 0.375) * distance(_9042.xy, _3779._m0.xy)) / _343._m7.w));
                    break;
                } while(false);
                _18698 = _343._m6.w * fast::max(_18694, _18697);
                break;
            } while(false);
            if (_18698 > 0.0)
            {
                float4 _3911 = out.m_3713;
                float3 _9260 = fast::normalize(_3779._m0 + _9041);
                float4 _9294 = _915.sample(_915Smplr, float3(-_9260.x, _9260.yz));
                float _9317 = fast::max(dot(_9260, _343._m31.xyz), 0.0);
                float _9321 = 1.0 - abs(_9260.z);
                float _18700;
                do
                {
                    if (_343._m7.z <= 0.0)
                    {
                        _18700 = 0.0;
                        break;
                    }
                    float3 _9376 = fast::normalize(_9260);
                    float _9378 = _9376.z;
                    float _18699;
                    if (_9378 > 0.0)
                    {
                        _18699 = fast::clamp((fast::max(_343._m35 - _8994, 0.0) + (_343._m37 * exp((-fast::max(fast::max(_8994, _343._m35) - _343._m35, 0.0)) / _343._m37))) / (_9378 * _343._m7.y), 0.0, 1.0);
                    }
                    else
                    {
                        _18699 = 1.0;
                    }
                    _18700 = (_8967 * (1.0 - smoothstep(0.0, _343._m7.z, _9378))) * mix(_18699, 1.0, _343._m36);
                    break;
                } while(false);
                float3 _3919 = mix(_3911.xyz, mix((_9294.xyz * _343._m30.xyz) + (_343._m33.xyz * ((((((_9317 * _9317) * _9317) * _9317) * _9321) * _9321) + (0.5 * powr(_9317, 64.0)))), _343._m6.xyz, float3(fast::max(_18700, _343._m6.w * _343._m30.w))), float3(_18698));
                out.m_3713.x = _3919.x;
                out.m_3713.y = _3919.y;
                out.m_3713.z = _3919.z;
            }
        }
        else
        {
            bool _3932 = (_1015._m14 & 6291456) != 0;
            bool _3938;
            if (_3932)
            {
                _3938 = _3027._m2 >= 0;
            }
            else
            {
                _3938 = _3932;
            }
            bool _3946;
            if (_3938)
            {
                _3946 = _3027._m3 != 0;
            }
            else
            {
                _3946 = _3938;
            }
            float2 _17375;
            if (_3938)
            {
                _17375 = gl_FragCoord.xy / float2(_343._m0.zw);
            }
            else
            {
                _17375 = _17372;
            }
            float2 _17382;
            if (_3946)
            {
                float2 _16980 = _17375;
                _16980.x = 1.0 - _17375.x;
                _17382 = _16980;
            }
            else
            {
                _17382 = _17375;
            }
            bool _3978;
            if (_3938)
            {
                _3978 = (_1015._m14 & 16384) == 16384;
            }
            else
            {
                _3978 = _3938;
            }
            float2 _17383;
            if (_3978)
            {
                float3 _3984 = fast::normalize(_3779._m3);
                float3 _9463 = float3(_17372, 1.0);
                float4 _9464 = _992.sample(_992Smplr, _9463.xy, uint(rint(_9463.z)));
                float2 _4016 = (fast::normalize(float3x3(_3779._m4, _3779._m5, _3984) * (((_9464.xyz * 2.0) - float3(1.0)) * float3(_1015._m9, _1015._m9, 1.0))) - _3984).xy * _1015._m23;
                float _4019 = -_4016.y;
                float2 _16983 = _4016;
                _16983.y = _4019;
                float2 _17379;
                if (_3946)
                {
                    _17379 = float2(-_4016.x, _4019);
                }
                else
                {
                    _17379 = _16983;
                }
                _17383 = _17382 + _17379;
            }
            else
            {
                _17383 = _17382;
            }
            float2 _17388;
            if ((_1015._m14 & 32768) == 32768)
            {
                float4 _4062 = _4049.sample(_4049Smplr, (select(_17383, _3779._m6, bool2(_3938)) + float2((float(_343._m11) * _1015._m6.x) * 0.00012500000593718141317367553710938)));
                float2 _4068 = (_4062.xy - float2(0.5)) * _1015._m6.y;
                float2 _17389;
                if (_3938)
                {
                    float2 _4075 = dfdx(_3779._m6);
                    float2 _4079 = dfdy(_3779._m6);
                    float _4082 = _4075.x;
                    float _4084 = _4079.y;
                    float _4087 = _4079.x;
                    float _4089 = _4075.y;
                    float _4091 = (_4082 * _4084) - (_4087 * _4089);
                    float2 _17390;
                    if (abs(_4091) > 9.9999999600419720025001879548654e-13)
                    {
                        float _4102 = _4068.x;
                        float _4107 = _4068.y;
                        float2 _4124 = float2((_4084 * _4102) - (_4087 * _4107), (_4082 * _4107) - (_4089 * _4102)) / float2(_4091);
                        float2 _17386;
                        if (_3946)
                        {
                            float2 _17001 = _4124;
                            _17001.x = -_4124.x;
                            _17386 = _17001;
                        }
                        else
                        {
                            _17386 = _4124;
                        }
                        _17390 = _17383 + (_17386 / float2(_343._m0.zw));
                    }
                    else
                    {
                        _17390 = _17383;
                    }
                    _17389 = _17390;
                }
                else
                {
                    _17389 = _17383 + _4068;
                }
                _17388 = _17389;
            }
            else
            {
                _17388 = _17383;
            }
            float4 _17394;
            if (_3938)
            {
                float3 _4154 = float3(_17388, float(_3027._m2));
                _17394 = float4(_3760.sample(_3760Smplr, _4154.xy, uint(rint(_4154.z))).xyz, 1.0);
            }
            else
            {
                float4 _17395;
                if ((_1015._m14 & 33554432) == 33554432)
                {
                    float3 _9534 = transpose(float3x3(_343._m2[0].xyz, _343._m2[1].xyz, _343._m2[2].xyz)) * _343._m2[3].xyz;
                    float3 _9535 = -_9534;
                    float3 _9490 = fast::normalize(_3779._m0 + _9534);
                    float3 _9495 = faceforward(fast::normalize(_3779._m1), _9490, _3779._m1);
                    float _9500 = fast::clamp(1.0 + dot(_9495, _9490), 0.0, 1.0);
                    float3 _9503 = reflect(_9490, _9495);
                    float4 _9551 = _915.sample(_915Smplr, float3(-_9503.x, _9503.yz));
                    float _9574 = fast::max(dot(_9503, _343._m31.xyz), 0.0);
                    float _9578 = 1.0 - abs(_9503.z);
                    float _17393;
                    do
                    {
                        if (_343._m7.z <= 0.0)
                        {
                            _17393 = 0.0;
                            break;
                        }
                        float3 _9633 = fast::normalize(_9503);
                        float _9635 = _9633.z;
                        float _17392;
                        if (_9635 > 0.0)
                        {
                            float _9639 = _9535.z;
                            _17392 = fast::clamp((fast::max(_343._m35 - _9639, 0.0) + (_343._m37 * exp((-fast::max(fast::max(_9639, _343._m35) - _343._m35, 0.0)) / _343._m37))) / (_9635 * _343._m7.y), 0.0, 1.0);
                        }
                        else
                        {
                            _17392 = 1.0;
                        }
                        _17393 = ((_343._m6.w * _343._m34) * (1.0 - smoothstep(0.0, _343._m7.z, _9635))) * mix(_17392, 1.0, _343._m36);
                        break;
                    } while(false);
                    float3 _9562 = mix((_9551.xyz * _343._m30.xyz) + (_343._m33.xyz * ((((((_9574 * _9574) * _9574) * _9574) * _9578) * _9578) + (0.5 * powr(_9574, 64.0)))), _343._m6.xyz, float3(fast::max(_17393, _343._m6.w * _343._m30.w)));
                    _17395 = float4(_9562, mix(0.07999999821186065673828125, 1.0, (((_9500 * _9500) * _9500) * _9500) * _9500));
                }
                else
                {
                    float4 _17391;
                    do
                    {
                        if ((_1015._m14 & 2048) == 2048)
                        {
                            _17391 = mix(_1148.sample(_1148Smplr, _17388), _1152.sample(_1152Smplr, _17388), float4(_1015._m21));
                            break;
                        }
                        _17391 = _1148.sample(_1148Smplr, _17388);
                        break;
                    } while(false);
                    _17395 = _17391;
                }
                _17394 = _17395;
            }
            float4 _4187 = _17394 * _3779._m8;
            float4 _17398;
            if (_343._m26 == 2)
            {
                float3 _17396;
                do
                {
                    int3 _9797 = clamp(int3(floor(((_3779._m0 - _343._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_343._m5._m3.xyz) - int3(1));
                    int _9824 = (((((_9797.z * int(_343._m5._m3.y)) + _9797.y) * int(_343._m5._m3.x)) + _9797.x) * 2) + 1;
                    if (_1343._m0[_9824] < 3)
                    {
                        _17396 = float3(0.0, 0.20000000298023223876953125, 1.0);
                        break;
                    }
                    else
                    {
                        if (_1343._m0[_9824] < 6)
                        {
                            _17396 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                            break;
                        }
                        else
                        {
                            if (_1343._m0[_9824] < 9)
                            {
                                _17396 = float3(1.0, 0.60000002384185791015625, 0.0);
                                break;
                            }
                        }
                    }
                    _17396 = float3(1.0, 0.100000001490116119384765625, 0.0);
                    break;
                } while(false);
                float3 _9746 = _17396 * (0.5 + dot(_4187.xyz, float3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625)));
                float4 _17013 = _4187;
                _17013.x = _9746.x;
                _17013.y = _9746.y;
                _17013.z = _9746.z;
                _17398 = _17013;
            }
            else
            {
                _17398 = _4187;
            }
            out.m_3713 = _17398;
            if ((_1015._m14 & 65536) == 65536)
            {
                float _9843 = _3789 - _343._m17;
                float _9845 = fast::clamp(_9843 * 0.0078125, 0.0, 1.0);
                float3 _17777;
                float3 _17778;
                float3 _17783;
                if (_9845 < 1.0)
                {
                    float4 _17705;
                    float3 _17706;
                    if ((_1015._m14 & 131072) == 131072)
                    {
                        _17706 = fast::normalize(_3779._m3);
                        _17705 = float4(_17398.xyz, powr(1.0 + _1015._m11, 4.0));
                    }
                    else
                    {
                        float3 _9977 = float3(_17372, 1.0);
                        float3 _9988 = float3(_1015._m9, _1015._m9, 1.0);
                        float3 _10012 = float3(_17372, 2.0);
                        float4 _10013 = _992.sample(_992Smplr, _10012.xy, uint(rint(_10012.z)));
                        float2 _10045;
                        _10045.x = _992.calculate_clamped_lod(_992Smplr, _17372);
                        _10045.y = _992.calculate_unclamped_lod(_992Smplr, _17372);
                        float _10067 = powr(1.0 + (_1015._m11 * _10013.w), 4.0);
                        _17706 = fast::normalize(float3x3(_3779._m4, _3779._m5, _3779._m3) * (((_992.sample(_992Smplr, _9977.xy, uint(rint(_9977.z))).xyz * 2.0) - float3(1.0)) * _9988));
                        _17705 = float4(_10013.xyz * _1015._m10, _10067 * fast::min(1.0 / (1.0 + (_10067 * ((1.0 / fast::clamp(length(((_992.sample(_992Smplr, _9977.xy, uint(rint(_9977.z)), level(0.0)).xyz * 2.0) - float3(1.0)) * _9988), 0.0, 1.0)) - 1.0))), 1.0 / (1.0 + (_10067 * ((1.0 / fast::clamp(length(((_992.sample(_992Smplr, _9977.xy, uint(rint(_9977.z)), level(fast::max(1.0, _10045.x))).xyz * 2.0) - float3(1.0)) * _9988), 0.0, 1.0)) - 1.0)))));
                    }
                    float3 _10119 = powr(fast::max(_17705.xyz, float3(0.0)), float3(2.2000000476837158203125));
                    float4 _17028;
                    _17028.x = _10119.x;
                    _17028.y = _10119.y;
                    _17028.z = _10119.z;
                    float _10127 = fract(sin(dot(_3779._m0, float3(12.98980045318603515625, 78.233001708984375, 45.16400146484375))) * 43758.546875) * 6.28318500518798828125;
                    float _9857 = sin(_10127);
                    float _9859 = cos(_10127);
                    float3 _10242 = fast::normalize(_3779._m1);
                    float _10263 = 0.5 * _10242.z;
                    float4 _10301 = _1432.sample(_1432Smplr, _3779._m7);
                    float4 _10308 = _1432.sample(_1432Smplr, _3779._m7);
                    float _10273 = fast::max(0.25, _10301.y) * (1.0 - (_10308.x * _343._m16));
                    float3 _17708;
                    _17708 = float3(0.0);
                    for (int _17707 = 0; _17707 < _343._m27; )
                    {
                        float3 _10361 = (_343._m29[_17707]._m1.xyz * _343._m29[_17707]._m1.w) * _343._m13;
                        _17708 += (powr(fast::max(mix(float3(dot(_10361, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _10361, float3(_343._m14)), float3(0.0)), float3(2.2000000476837158203125)) * fast::max(_343._m29[_17707]._m0.z, 0.0));
                        _17707++;
                        continue;
                    }
                    float3 _10296 = (powr(fast::max((powr(float3(2.0) + _915.sample(_915Smplr, _10242, level(6.0)).xyz, float3(2.0)) * float3(_343._m12)) * _10273, float3(0.0)), float3(2.2000000476837158203125)) * mix(0.5, 1.0, 0.5 + _10263)) + (((_17708 * float3(0.1500000059604644775390625, 0.1599999964237213134765625, 0.0900000035762786865234375)) * powr(fast::max(float3(_10273), float3(0.0)), float3(2.2000000476837158203125))) * (0.5 - _10263));
                    float3 _17720;
                    float3 _17723;
                    if (_343._m23 == 0)
                    {
                        int3 _10402 = clamp(int3(floor(((_3779._m0 - _343._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_343._m5._m3.xyz) - int3(1));
                        int _10423 = ((((_10402.z * int(_343._m5._m3.y)) + _10402.y) * int(_343._m5._m3.x)) + _10402.x) * 2;
                        int _10429 = _10423 + 1;
                        float3 _17721;
                        float3 _17724;
                        _17724 = float3(0.0);
                        _17721 = float3(0.0);
                        float3 _18466;
                        float3 _18467;
                        for (int _17709 = 0; _17709 < _1343._m0[_10429]; _17724 = _18467, _17721 = _18466, _17709++)
                        {
                            int _10172 = _1343._m0[_10423] + _17709;
                            do
                            {
                                float3 _10469 = _2990._m1[_1360._m0[_10172]]._m0.xyz - _3779._m0;
                                float _10478 = fast::clamp(1.0 - (length(_10469) / _2990._m1[_1360._m0[_10172]]._m0.w), 0.0, 1.0);
                                if (_10478 <= 0.0)
                                {
                                    _18467 = _17724;
                                    _18466 = _17721;
                                    break;
                                }
                                float3 _10492 = fast::normalize(_343._m2 * float4(_10469, 0.0)).xyz;
                                bool _10503 = _1015._m14 != 0;
                                float _10507 = dot(_10492, _17706);
                                float _18282;
                                if ((((_1015._m7 & 112) != int(0u)) || ((_1015._m7 & 8) != int(0u))) || _10503)
                                {
                                    _18282 = abs(_10507);
                                }
                                else
                                {
                                    _18282 = fast::max(0.0, _10507);
                                }
                                if ((_10478 * _18282) <= 0.0)
                                {
                                    _18467 = _17724;
                                    _18466 = _17721;
                                    break;
                                }
                                float3 _10599 = (_2990._m1[_1360._m0[_10172]]._m1.xyz * _2990._m1[_1360._m0[_10172]]._m1.w) * _343._m13;
                                float3 _10612 = powr(fast::max(mix(float3(dot(_10599, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _10599, float3(_343._m14)) * _10478, float3(0.0)), float3(2.2000000476837158203125));
                                float _18340;
                                do
                                {
                                    if (_2990._m1[_1360._m0[_10172]]._m2.x < 0.0)
                                    {
                                        _18340 = 1.0;
                                        break;
                                    }
                                    float2 _10675 = float2(int2(_2168.get_width(), _2168.get_height()));
                                    float2 _10682 = _2990._m1[_1360._m0[_10172]]._m2 / _10675;
                                    float3 _10692 = _3779._m0 - _2990._m1[_1360._m0[_10172]]._m0.xyz;
                                    float _10704 = ((_2990._m1[_1360._m0[_10172]]._m0.w * 3.0) * (length(_10692) / _2990._m1[_1360._m0[_10172]]._m0.w)) * 0.004999999888241291046142578125;
                                    float3 _10726 = (_3779._m0 + ((_3779._m1 * _10704) * (1.0 - fast::max(dot(_3779._m1, fast::normalize(-_10692)), 0.0)))) - _2990._m1[_1360._m0[_10172]]._m0.xyz;
                                    float _10732 = length(_10726) / _2990._m1[_1360._m0[_10172]]._m0.w;
                                    float3 _10863 = abs(_10726);
                                    float _10865 = _10863.x;
                                    float _10867 = _10863.y;
                                    bool _10868 = _10865 >= _10867;
                                    bool _10876;
                                    if (_10868)
                                    {
                                        _10876 = _10865 >= _10863.z;
                                    }
                                    else
                                    {
                                        _10876 = _10868;
                                    }
                                    int _18285;
                                    if (_10876)
                                    {
                                        _18285 = (_10726.x > 0.0) ? 0 : 1;
                                    }
                                    else
                                    {
                                        bool _10902 = _10867 >= _10865;
                                        bool _10910;
                                        if (_10902)
                                        {
                                            _10910 = _10867 >= _10863.z;
                                        }
                                        else
                                        {
                                            _10910 = _10902;
                                        }
                                        int _18287;
                                        if (_10910)
                                        {
                                            _18287 = (_10726.y > 0.0) ? 2 : 3;
                                        }
                                        else
                                        {
                                            _18287 = (_10726.z > 0.0) ? 4 : 5;
                                        }
                                        _18285 = _18287;
                                    }
                                    float3 _18290;
                                    float3 _18295;
                                    if (_18285 == 0)
                                    {
                                        _18295 = float3(0.0, -1.0, 0.0);
                                        _18290 = float3(0.0, 0.0, -1.0);
                                    }
                                    else
                                    {
                                        float3 _18291;
                                        float3 _18296;
                                        if (_18285 == 1)
                                        {
                                            _18296 = float3(0.0, -1.0, 0.0);
                                            _18291 = float3(0.0, 0.0, 1.0);
                                        }
                                        else
                                        {
                                            float3 _18292;
                                            float3 _18297;
                                            if (_18285 == 2)
                                            {
                                                _18297 = float3(0.0, 0.0, 1.0);
                                                _18292 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                bool _10974 = _18285 == 3;
                                                float3 _18293;
                                                if (_10974)
                                                {
                                                    _18293 = float3(1.0, 0.0, 0.0);
                                                }
                                                else
                                                {
                                                    _18293 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_18285 == 4));
                                                }
                                                _18297 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_10974));
                                                _18292 = _18293;
                                            }
                                            _18296 = _18297;
                                            _18291 = _18292;
                                        }
                                        _18295 = _18296;
                                        _18290 = _18291;
                                    }
                                    float2 _10744 = float2(0.5) / _10675;
                                    float2 _10747 = _10682 + _10744;
                                    float2 _10753 = (_10682 + float2(0.03125)) - _10744;
                                    float _10760 = _10478 * fast::clamp(1.0 - (_3789 * 0.00048828125), 0.0, 1.0);
                                    int _18300;
                                    if (_10760 > 0.300000011920928955078125)
                                    {
                                        _18300 = 1;
                                    }
                                    else
                                    {
                                        _18300 = (_10760 > 0.100000001490116119384765625) ? 2 : 4;
                                    }
                                    int _10773 = max(1, (_343._m18 / _18300));
                                    float _18302;
                                    _18302 = 0.0;
                                    float _10847;
                                    for (int _18301 = 0; _18301 < _10773; _18302 = _10847, _18301++)
                                    {
                                        float3 _10819 = _10726 + (((_18290 * ((_9859 * _2435[_18301].x) - (_9857 * _2435[_18301].y))) - (_18295 * ((_9857 * _2435[_18301].x) + (_9859 * _2435[_18301].y)))) * _10704);
                                        float3 _10991 = abs(_10819);
                                        float _10993 = _10991.x;
                                        float _10995 = _10991.y;
                                        bool _10996 = _10993 >= _10995;
                                        bool _11004;
                                        if (_10996)
                                        {
                                            _11004 = _10993 >= _10991.z;
                                        }
                                        else
                                        {
                                            _11004 = _10996;
                                        }
                                        float _18303;
                                        float _18308;
                                        float _18313;
                                        int _18318;
                                        if (_11004)
                                        {
                                            bool _11010 = _10819.x > 0.0;
                                            float _18304;
                                            if (_11010)
                                            {
                                                _18304 = -_10819.z;
                                            }
                                            else
                                            {
                                                _18304 = _10819.z;
                                            }
                                            _18318 = _11010 ? 0 : 1;
                                            _18313 = _10993;
                                            _18308 = -_10819.y;
                                            _18303 = _18304;
                                        }
                                        else
                                        {
                                            bool _11030 = _10995 >= _10993;
                                            bool _11038;
                                            if (_11030)
                                            {
                                                _11038 = _10995 >= _10991.z;
                                            }
                                            else
                                            {
                                                _11038 = _11030;
                                            }
                                            float _18305;
                                            float _18310;
                                            float _18315;
                                            int _18320;
                                            if (_11038)
                                            {
                                                bool _11044 = _10819.y > 0.0;
                                                float _18311;
                                                if (_11044)
                                                {
                                                    _18311 = _10819.z;
                                                }
                                                else
                                                {
                                                    _18311 = -_10819.z;
                                                }
                                                _18320 = _11044 ? 2 : 3;
                                                _18315 = _10995;
                                                _18310 = _18311;
                                                _18305 = _10819.x;
                                            }
                                            else
                                            {
                                                bool _11062 = _10819.z > 0.0;
                                                float _18307;
                                                if (_11062)
                                                {
                                                    _18307 = _10819.x;
                                                }
                                                else
                                                {
                                                    _18307 = -_10819.x;
                                                }
                                                _18320 = _11062 ? 4 : 5;
                                                _18315 = _10991.z;
                                                _18310 = -_10819.y;
                                                _18305 = _18307;
                                            }
                                            _18318 = _18320;
                                            _18313 = _18315;
                                            _18308 = _18310;
                                            _18303 = _18305;
                                        }
                                        float2 _11087 = (float2(_18303, _18308) / float2(2.0 * _18313)) + float2(0.5);
                                        _11087.y = 1.0 - _11087.y;
                                        float3 _10843 = float3(fast::clamp(_10682 + (_11087 * float2(0.03125)), _10747, _10753), _10732);
                                        float _18323;
                                        do
                                        {
                                            if (_18318 == 0)
                                            {
                                                _18323 = _2168.sample_compare(_2168Smplr, _10843.xy, _10732);
                                                break;
                                            }
                                            else
                                            {
                                                if (_18318 == 1)
                                                {
                                                    _18323 = _2179.sample_compare(_2179Smplr, _10843.xy, _10732);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_18318 == 2)
                                                    {
                                                        _18323 = _2190.sample_compare(_2190Smplr, _10843.xy, _10732);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_18318 == 3)
                                                        {
                                                            _18323 = _2201.sample_compare(_2201Smplr, _10843.xy, _10732);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            if (_18318 == 4)
                                                            {
                                                                _18323 = _2212.sample_compare(_2212Smplr, _10843.xy, _10732);
                                                                break;
                                                            }
                                                            else
                                                            {
                                                                _18323 = _2219.sample_compare(_2219Smplr, _10843.xy, _10732);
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
                                        _10847 = _18302 + _18323;
                                    }
                                    _18340 = _18302 / float(_10773);
                                    break;
                                } while(false);
                                if (_18340 <= 0.0)
                                {
                                    _18467 = _17724;
                                    _18466 = _17721;
                                    break;
                                }
                                bool _10540 = !_10503;
                                bool _10546;
                                if (_10540)
                                {
                                    _10546 = _343._m19 != 0;
                                }
                                else
                                {
                                    _10546 = _10540;
                                }
                                float _18453;
                                if (_10546)
                                {
                                    float _18420;
                                    do
                                    {
                                        float3 _11181 = fast::normalize(float3(dot(_10492, _3779._m4), dot(_10492, _3779._m5), dot(_10492, _3779._m3)));
                                        float2 _11194 = ((_11181.xy / float2(fast::max(_11181.z, 0.100000001490116119384765625))) * _4420) * _4420;
                                        float _11200 = length(_11194) / exp2(_3796.y);
                                        float _11302 = fast::clamp((_11200 - 0.5) * 0.666666686534881591796875, 0.0, 1.0);
                                        if (_11302 <= 0.0)
                                        {
                                            _18420 = 1.0;
                                            break;
                                        }
                                        float3 _11309 = float3(_17372, 1.0);
                                        float4 _11311 = _992.sample(_992Smplr, _11309.xy, uint(rint(_11309.z)), level(_3796.y));
                                        float _11312 = _11311.w;
                                        float _11213 = 1.0 - _11312;
                                        float _11216 = _11302 * _11213;
                                        float _11233 = fast::clamp(ceil(((_11200 * _11216) * 2.0) * _343._m21), 1.0, 16.0 * _343._m21);
                                        float3 _11250 = float3((_11194 * _11216) * (float2(1.0) / float2(int3(_992.get_width(), _992.get_height(), _992.get_array_size()).xy)), _11213) / float3(_11233);
                                        float _18415;
                                        float3 _18418;
                                        _18418 = float3(_17372, _11312);
                                        _18415 = 0.0;
                                        int _18414 = 0;
                                        for (;;)
                                        {
                                            bool _11262 = _18414 < int(_11233);
                                            bool _11268;
                                            if (_11262)
                                            {
                                                _11268 = (_18415 * 32.0) < 1.0;
                                            }
                                            else
                                            {
                                                _11268 = _11262;
                                            }
                                            if (_11268)
                                            {
                                                float3 _11272 = _18418 + _11250;
                                                float3 _11319 = float3(_11272.xy, 1.0);
                                                _18418 = _11272;
                                                _18415 = fast::max(_18415, _992.sample(_992Smplr, _11319.xy, uint(rint(_11319.z)), level(_3796.y)).w - _11272.z);
                                                _18414++;
                                                continue;
                                            }
                                            else
                                            {
                                                break;
                                            }
                                        }
                                        _18420 = fast::clamp(1.0 - (_18415 * 32.0), 0.0, 1.0);
                                        break;
                                    } while(false);
                                    float _10553 = _18340 * _18420;
                                    if (_10553 <= 0.0)
                                    {
                                        _18467 = _17724;
                                        _18466 = _17721;
                                        break;
                                    }
                                    _18453 = _10553;
                                }
                                else
                                {
                                    _18453 = _18340;
                                }
                                _18467 = _17724 + ((_10612 * _18282) * _18453);
                                _18466 = _17721 + (((_10612 * _18453) * _17028.xyz) * powr(fast::max(0.0, dot(fast::normalize(_10492 + _3784), _17706)), _17705.w));
                                break;
                            } while(false);
                        }
                        _17723 = _17724;
                        _17720 = _17721;
                    }
                    else
                    {
                        _17723 = float3(0.0);
                        _17720 = float3(0.0);
                    }
                    float3 _17719;
                    float3 _17722;
                    _17722 = _17723;
                    _17719 = _17720;
                    spvUnsafeArray<uint4, 4> _10140;
                    float3 _19324;
                    float3 _19325;
                    for (int _17710 = 0; _17710 < _3020._m0; _17722 = _19325, _17719 = _19324, _17710++)
                    {
                        _10140[0] = _3027._m1[0u];
                        _10140[1] = _3027._m1[1u];
                        _10140[2] = _3027._m1[2u];
                        _10140[3] = _3027._m1[3u];
                        if ((_10140[_17710 >> 7][(_17710 >> 5) & 3] & (1u << uint(_17710 & 31))) != 0u)
                        {
                            float3 _18249;
                            float3 _18250;
                            do
                            {
                                float3 _11395 = _3020._m1[_17710]._m0.xyz - _3779._m0;
                                float _11404 = fast::clamp(1.0 - (length(_11395) / _3020._m1[_17710]._m0.w), 0.0, 1.0);
                                if (_11404 <= 0.0)
                                {
                                    _18250 = _17722;
                                    _18249 = _17719;
                                    break;
                                }
                                float3 _11418 = fast::normalize(_343._m2 * float4(_11395, 0.0)).xyz;
                                bool _11429 = _1015._m14 != 0;
                                float _11433 = dot(_11418, _17706);
                                float _18065;
                                if ((((_1015._m7 & 112) != int(0u)) || ((_1015._m7 & 8) != int(0u))) || _11429)
                                {
                                    _18065 = abs(_11433);
                                }
                                else
                                {
                                    _18065 = fast::max(0.0, _11433);
                                }
                                if ((_11404 * _18065) <= 0.0)
                                {
                                    _18250 = _17722;
                                    _18249 = _17719;
                                    break;
                                }
                                float3 _11525 = (_3020._m1[_17710]._m1.xyz * _3020._m1[_17710]._m1.w) * _343._m13;
                                float3 _11538 = powr(fast::max(mix(float3(dot(_11525, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _11525, float3(_343._m14)) * _11404, float3(0.0)), float3(2.2000000476837158203125));
                                float _18123;
                                do
                                {
                                    if (_3020._m1[_17710]._m2.x < 0.0)
                                    {
                                        _18123 = 1.0;
                                        break;
                                    }
                                    float2 _11601 = float2(int2(_2168.get_width(), _2168.get_height()));
                                    float2 _11608 = _3020._m1[_17710]._m2 / _11601;
                                    float3 _11618 = _3779._m0 - _3020._m1[_17710]._m0.xyz;
                                    float _11630 = ((_3020._m1[_17710]._m0.w * 3.0) * (length(_11618) / _3020._m1[_17710]._m0.w)) * 0.004999999888241291046142578125;
                                    float3 _11652 = (_3779._m0 + ((_3779._m1 * _11630) * (1.0 - fast::max(dot(_3779._m1, fast::normalize(-_11618)), 0.0)))) - _3020._m1[_17710]._m0.xyz;
                                    float _11658 = length(_11652) / _3020._m1[_17710]._m0.w;
                                    float3 _11789 = abs(_11652);
                                    float _11791 = _11789.x;
                                    float _11793 = _11789.y;
                                    bool _11794 = _11791 >= _11793;
                                    bool _11802;
                                    if (_11794)
                                    {
                                        _11802 = _11791 >= _11789.z;
                                    }
                                    else
                                    {
                                        _11802 = _11794;
                                    }
                                    int _18068;
                                    if (_11802)
                                    {
                                        _18068 = (_11652.x > 0.0) ? 0 : 1;
                                    }
                                    else
                                    {
                                        bool _11828 = _11793 >= _11791;
                                        bool _11836;
                                        if (_11828)
                                        {
                                            _11836 = _11793 >= _11789.z;
                                        }
                                        else
                                        {
                                            _11836 = _11828;
                                        }
                                        int _18070;
                                        if (_11836)
                                        {
                                            _18070 = (_11652.y > 0.0) ? 2 : 3;
                                        }
                                        else
                                        {
                                            _18070 = (_11652.z > 0.0) ? 4 : 5;
                                        }
                                        _18068 = _18070;
                                    }
                                    float3 _18073;
                                    float3 _18078;
                                    if (_18068 == 0)
                                    {
                                        _18078 = float3(0.0, -1.0, 0.0);
                                        _18073 = float3(0.0, 0.0, -1.0);
                                    }
                                    else
                                    {
                                        float3 _18074;
                                        float3 _18079;
                                        if (_18068 == 1)
                                        {
                                            _18079 = float3(0.0, -1.0, 0.0);
                                            _18074 = float3(0.0, 0.0, 1.0);
                                        }
                                        else
                                        {
                                            float3 _18075;
                                            float3 _18080;
                                            if (_18068 == 2)
                                            {
                                                _18080 = float3(0.0, 0.0, 1.0);
                                                _18075 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                bool _11900 = _18068 == 3;
                                                float3 _18076;
                                                if (_11900)
                                                {
                                                    _18076 = float3(1.0, 0.0, 0.0);
                                                }
                                                else
                                                {
                                                    _18076 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_18068 == 4));
                                                }
                                                _18080 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_11900));
                                                _18075 = _18076;
                                            }
                                            _18079 = _18080;
                                            _18074 = _18075;
                                        }
                                        _18078 = _18079;
                                        _18073 = _18074;
                                    }
                                    float2 _11670 = float2(0.5) / _11601;
                                    float2 _11673 = _11608 + _11670;
                                    float2 _11679 = (_11608 + float2(0.03125)) - _11670;
                                    float _11686 = _11404 * fast::clamp(1.0 - (_3789 * 0.00048828125), 0.0, 1.0);
                                    int _18083;
                                    if (_11686 > 0.300000011920928955078125)
                                    {
                                        _18083 = 1;
                                    }
                                    else
                                    {
                                        _18083 = (_11686 > 0.100000001490116119384765625) ? 2 : 4;
                                    }
                                    int _11699 = max(1, (_343._m18 / _18083));
                                    float _18085;
                                    _18085 = 0.0;
                                    float _11773;
                                    for (int _18084 = 0; _18084 < _11699; _18085 = _11773, _18084++)
                                    {
                                        float3 _11745 = _11652 + (((_18073 * ((_9859 * _2435[_18084].x) - (_9857 * _2435[_18084].y))) - (_18078 * ((_9857 * _2435[_18084].x) + (_9859 * _2435[_18084].y)))) * _11630);
                                        float3 _11917 = abs(_11745);
                                        float _11919 = _11917.x;
                                        float _11921 = _11917.y;
                                        bool _11922 = _11919 >= _11921;
                                        bool _11930;
                                        if (_11922)
                                        {
                                            _11930 = _11919 >= _11917.z;
                                        }
                                        else
                                        {
                                            _11930 = _11922;
                                        }
                                        float _18086;
                                        float _18091;
                                        float _18096;
                                        int _18101;
                                        if (_11930)
                                        {
                                            bool _11936 = _11745.x > 0.0;
                                            float _18087;
                                            if (_11936)
                                            {
                                                _18087 = -_11745.z;
                                            }
                                            else
                                            {
                                                _18087 = _11745.z;
                                            }
                                            _18101 = _11936 ? 0 : 1;
                                            _18096 = _11919;
                                            _18091 = -_11745.y;
                                            _18086 = _18087;
                                        }
                                        else
                                        {
                                            bool _11956 = _11921 >= _11919;
                                            bool _11964;
                                            if (_11956)
                                            {
                                                _11964 = _11921 >= _11917.z;
                                            }
                                            else
                                            {
                                                _11964 = _11956;
                                            }
                                            float _18088;
                                            float _18093;
                                            float _18098;
                                            int _18103;
                                            if (_11964)
                                            {
                                                bool _11970 = _11745.y > 0.0;
                                                float _18094;
                                                if (_11970)
                                                {
                                                    _18094 = _11745.z;
                                                }
                                                else
                                                {
                                                    _18094 = -_11745.z;
                                                }
                                                _18103 = _11970 ? 2 : 3;
                                                _18098 = _11921;
                                                _18093 = _18094;
                                                _18088 = _11745.x;
                                            }
                                            else
                                            {
                                                bool _11988 = _11745.z > 0.0;
                                                float _18090;
                                                if (_11988)
                                                {
                                                    _18090 = _11745.x;
                                                }
                                                else
                                                {
                                                    _18090 = -_11745.x;
                                                }
                                                _18103 = _11988 ? 4 : 5;
                                                _18098 = _11917.z;
                                                _18093 = -_11745.y;
                                                _18088 = _18090;
                                            }
                                            _18101 = _18103;
                                            _18096 = _18098;
                                            _18091 = _18093;
                                            _18086 = _18088;
                                        }
                                        float2 _12013 = (float2(_18086, _18091) / float2(2.0 * _18096)) + float2(0.5);
                                        _12013.y = 1.0 - _12013.y;
                                        float3 _11769 = float3(fast::clamp(_11608 + (_12013 * float2(0.03125)), _11673, _11679), _11658);
                                        float _18106;
                                        do
                                        {
                                            if (_18101 == 0)
                                            {
                                                _18106 = _2168.sample_compare(_2168Smplr, _11769.xy, _11658);
                                                break;
                                            }
                                            else
                                            {
                                                if (_18101 == 1)
                                                {
                                                    _18106 = _2179.sample_compare(_2179Smplr, _11769.xy, _11658);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_18101 == 2)
                                                    {
                                                        _18106 = _2190.sample_compare(_2190Smplr, _11769.xy, _11658);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_18101 == 3)
                                                        {
                                                            _18106 = _2201.sample_compare(_2201Smplr, _11769.xy, _11658);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            if (_18101 == 4)
                                                            {
                                                                _18106 = _2212.sample_compare(_2212Smplr, _11769.xy, _11658);
                                                                break;
                                                            }
                                                            else
                                                            {
                                                                _18106 = _2219.sample_compare(_2219Smplr, _11769.xy, _11658);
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
                                        _11773 = _18085 + _18106;
                                    }
                                    _18123 = _18085 / float(_11699);
                                    break;
                                } while(false);
                                if (_18123 <= 0.0)
                                {
                                    _18250 = _17722;
                                    _18249 = _17719;
                                    break;
                                }
                                bool _11466 = !_11429;
                                bool _11472;
                                if (_11466)
                                {
                                    _11472 = _343._m19 != 0;
                                }
                                else
                                {
                                    _11472 = _11466;
                                }
                                float _18236;
                                if (_11472)
                                {
                                    float _18203;
                                    do
                                    {
                                        float3 _12107 = fast::normalize(float3(dot(_11418, _3779._m4), dot(_11418, _3779._m5), dot(_11418, _3779._m3)));
                                        float2 _12120 = ((_12107.xy / float2(fast::max(_12107.z, 0.100000001490116119384765625))) * _4420) * _4420;
                                        float _12126 = length(_12120) / exp2(_3796.y);
                                        float _12228 = fast::clamp((_12126 - 0.5) * 0.666666686534881591796875, 0.0, 1.0);
                                        if (_12228 <= 0.0)
                                        {
                                            _18203 = 1.0;
                                            break;
                                        }
                                        float3 _12235 = float3(_17372, 1.0);
                                        float4 _12237 = _992.sample(_992Smplr, _12235.xy, uint(rint(_12235.z)), level(_3796.y));
                                        float _12238 = _12237.w;
                                        float _12139 = 1.0 - _12238;
                                        float _12142 = _12228 * _12139;
                                        float _12159 = fast::clamp(ceil(((_12126 * _12142) * 2.0) * _343._m21), 1.0, 16.0 * _343._m21);
                                        float3 _12176 = float3((_12120 * _12142) * (float2(1.0) / float2(int3(_992.get_width(), _992.get_height(), _992.get_array_size()).xy)), _12139) / float3(_12159);
                                        float _18198;
                                        float3 _18201;
                                        _18201 = float3(_17372, _12238);
                                        _18198 = 0.0;
                                        int _18197 = 0;
                                        for (;;)
                                        {
                                            bool _12188 = _18197 < int(_12159);
                                            bool _12194;
                                            if (_12188)
                                            {
                                                _12194 = (_18198 * 32.0) < 1.0;
                                            }
                                            else
                                            {
                                                _12194 = _12188;
                                            }
                                            if (_12194)
                                            {
                                                float3 _12198 = _18201 + _12176;
                                                float3 _12245 = float3(_12198.xy, 1.0);
                                                _18201 = _12198;
                                                _18198 = fast::max(_18198, _992.sample(_992Smplr, _12245.xy, uint(rint(_12245.z)), level(_3796.y)).w - _12198.z);
                                                _18197++;
                                                continue;
                                            }
                                            else
                                            {
                                                break;
                                            }
                                        }
                                        _18203 = fast::clamp(1.0 - (_18198 * 32.0), 0.0, 1.0);
                                        break;
                                    } while(false);
                                    float _11479 = _18123 * _18203;
                                    if (_11479 <= 0.0)
                                    {
                                        _18250 = _17722;
                                        _18249 = _17719;
                                        break;
                                    }
                                    _18236 = _11479;
                                }
                                else
                                {
                                    _18236 = _18123;
                                }
                                _18250 = _17722 + ((_11538 * _18065) * _18236);
                                _18249 = _17719 + (((_11538 * _18236) * _17028.xyz) * powr(fast::max(0.0, dot(fast::normalize(_11418 + _3784), _17706)), _17705.w));
                                break;
                            } while(false);
                            _19325 = _18250;
                            _19324 = _18249;
                        }
                        else
                        {
                            _19325 = _17722;
                            _19324 = _17719;
                        }
                    }
                    float3 _17773;
                    do
                    {
                        float4 _12368 = _1417.sample(_1417Smplr, _3779._m7);
                        float3 _12376 = ((_12368.xyz * 2.0) - float3(1.0)) * _343._m15;
                        float _12294 = length(_12376);
                        if (_12294 == 0.0)
                        {
                            _17773 = _17722;
                            break;
                        }
                        float _12320 = _12294 * ((dot(_3779._m3, fast::normalize(float3x3(_343._m2[0].xyz, _343._m2[1].xyz, _343._m2[2].xyz) * _12376)) < (-0.25)) ? 0.25 : 1.0);
                        if (_12320 == 0.0)
                        {
                            _17773 = _17722;
                            break;
                        }
                        float3 _12336 = (_3779._m0 * 0.0500000007450580596923828125) + float3(float(_343._m11) * 0.0005000000237487256526947021484375);
                        float3 _12391 = floor(_12336);
                        float3 _12394 = _12336 - _12391;
                        float3 _12402 = (_12394 * _12394) * (float3(3.0) - (_12394 * 2.0));
                        float3 _12476 = fract(_12391 * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _12485 = _12476 + float3(dot(_12476, _12476.yxz + float3(19.1900005340576171875)));
                        float _12487 = _12485.x;
                        float _12489 = _12485.y;
                        float _12492 = _12485.z;
                        float3 _12519 = fract((_12391 + float3(1.0, 0.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _12528 = _12519 + float3(dot(_12519, _12519.yxz + float3(19.1900005340576171875)));
                        float _12530 = _12528.x;
                        float _12532 = _12528.y;
                        float _12535 = _12528.z;
                        float _12416 = _12402.x;
                        float3 _12562 = fract((_12391 + float3(0.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _12571 = _12562 + float3(dot(_12562, _12562.yxz + float3(19.1900005340576171875)));
                        float _12573 = _12571.x;
                        float _12575 = _12571.y;
                        float _12578 = _12571.z;
                        float3 _12605 = fract((_12391 + float3(1.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _12614 = _12605 + float3(dot(_12605, _12605.yxz + float3(19.1900005340576171875)));
                        float _12616 = _12614.x;
                        float _12618 = _12614.y;
                        float _12621 = _12614.z;
                        float _12434 = _12402.z;
                        float3 _12648 = fract((_12391 + float3(0.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _12657 = _12648 + float3(dot(_12648, _12648.yxz + float3(19.1900005340576171875)));
                        float _12659 = _12657.x;
                        float _12661 = _12657.y;
                        float _12664 = _12657.z;
                        float3 _12691 = fract((_12391 + float3(1.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _12700 = _12691 + float3(dot(_12691, _12691.yxz + float3(19.1900005340576171875)));
                        float _12702 = _12700.x;
                        float _12704 = _12700.y;
                        float _12707 = _12700.z;
                        float3 _12734 = fract((_12391 + float3(0.0, 1.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _12743 = _12734 + float3(dot(_12734, _12734.yxz + float3(19.1900005340576171875)));
                        float _12745 = _12743.x;
                        float _12747 = _12743.y;
                        float _12750 = _12743.z;
                        float3 _12777 = fract((_12391 + float3(1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _12786 = _12777 + float3(dot(_12777, _12777.yxz + float3(19.1900005340576171875)));
                        float _12788 = _12786.x;
                        float _12790 = _12786.y;
                        float _12793 = _12786.z;
                        float _12471 = mix(mix(mix(dot(_12394, float3(-1.0) + (fract(float3((_12487 + _12489) * _12492, (_12487 + _12492) * _12489, (_12489 + _12492) * _12487)) * 2.0)), dot(_12394 - float3(1.0, 0.0, 0.0), float3(-1.0) + (fract(float3((_12530 + _12532) * _12535, (_12530 + _12535) * _12532, (_12532 + _12535) * _12530)) * 2.0)), _12416), mix(dot(_12394 - float3(0.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_12573 + _12575) * _12578, (_12573 + _12578) * _12575, (_12575 + _12578) * _12573)) * 2.0)), dot(_12394 - float3(1.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_12616 + _12618) * _12621, (_12616 + _12621) * _12618, (_12618 + _12621) * _12616)) * 2.0)), _12416), _12434), mix(mix(dot(_12394 - float3(0.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_12659 + _12661) * _12664, (_12659 + _12664) * _12661, (_12661 + _12664) * _12659)) * 2.0)), dot(_12394 - float3(1.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_12702 + _12704) * _12707, (_12702 + _12707) * _12704, (_12704 + _12707) * _12702)) * 2.0)), _12416), mix(dot(_12394 - float3(0.0, 1.0, 1.0), float3(-1.0) + (fract(float3((_12745 + _12747) * _12750, (_12745 + _12750) * _12747, (_12747 + _12750) * _12745)) * 2.0)), dot(_12394 - float3(1.0), float3(-1.0) + (fract(float3((_12788 + _12790) * _12793, (_12788 + _12793) * _12790, (_12790 + _12793) * _12788)) * 2.0)), _12416), _12434), _12402.y);
                        _17773 = _17722 + fast::max(float3(0.0), ((_10296 + _17722) * _12320) * fast::clamp(powr(1.019999980926513671875 - abs(_12471), 5.0), 0.0, 1.0));
                        break;
                    } while(false);
                    bool _12843 = (_1015._m7 & 112) != int(0u);
                    bool _12847 = (_1015._m7 & 8) != int(0u);
                    bool _12850 = _1015._m14 != 0;
                    float _12988 = 1.0 - fast::clamp(_9843 * 0.001953125, 0.0, 1.0);
                    float3 _17775;
                    float3 _17776;
                    _17776 = _17773;
                    _17775 = _17719;
                    float3 _19338;
                    float3 _19339;
                    float _19494;
                    float _17923;
                    for (int _17774 = 0; _17774 < _343._m27; _17923 = _19494, _17776 = _19339, _17775 = _19338, _17774++)
                    {
                        float3 _12872 = fast::normalize(_343._m2 * float4(_343._m29[_17774]._m0.xyz, 0.0)).xyz;
                        float _12876 = dot(_12872, _17706);
                        float _17891;
                        if ((_12843 || _12847) || _12850)
                        {
                            _17891 = abs(_12876);
                        }
                        else
                        {
                            _17891 = fast::max(0.0, _12876);
                        }
                        if (_17891 <= 0.0)
                        {
                            _19494 = _17923;
                            _19339 = _17776;
                            _19338 = _17775;
                            continue;
                        }
                        float _17957;
                        if (_343._m29[_17774]._m5 > 0.0)
                        {
                            float _13032 = mix(1.0, _1610.sample(_1610Smplr, (((_3779._m0.xy + (_343._m41.xy * (_343._m41.z - _3779._m0.z))) - _343._m40.xy) * _343._m40.zw), level(0.0)).x, _343._m29[_17774]._m5 * fast::clamp(1.0 - ((_3779._m0.z - _343._m41.z) * _343._m41.w), 0.0, 1.0));
                            if (_13032 <= 0.0)
                            {
                                _19494 = _17923;
                                _19339 = _17776;
                                _19338 = _17775;
                                continue;
                            }
                            _17957 = _13032;
                        }
                        else
                        {
                            _17957 = 1.0;
                        }
                        float _17918;
                        do
                        {
                            if (_343._m29[_17774]._m3 == 0)
                            {
                                _17918 = 1.0;
                                break;
                            }
                            float2 _13084 = float2(1.0) / float2(int3(_1726.get_width(), _1726.get_height(), _1726.get_array_size()).xy);
                            bool _17910;
                            float _17919;
                            int _17894 = 0;
                            for (;;)
                            {
                                if (_17894 < _343._m29[_17774]._m3)
                                {
                                    int _13167 = _17894 / 4;
                                    int _13169 = spvSMod(_17894, 4);
                                    float4 _13185 = _343._m29[_17774]._m7[_17894] * float4(_3779._m0 + (_10242 * _343._m29[_17774]._m2[_13167][_13169]), 1.0);
                                    float _13188 = _13185.x * 0.5;
                                    float _13189 = _13188 + 0.5;
                                    float _13192 = _13185.y * 0.5;
                                    float _13193 = 0.5 - _13192;
                                    float _13195 = _13185.z;
                                    float3 _13196 = float3(_13189, _13193, _13195);
                                    float _13212 = _13084.x * 2.0;
                                    float _13213 = fast::min(fast::min(_13189, _13193), fast::min(0.5 - _13188, _13192 + 0.5)) - _13212;
                                    if ((isunordered(_13213, 0.0) || _13213 < 0.0))
                                    {
                                        _17894++;
                                        continue;
                                    }
                                    float _13261 = float(_343._m29[_17774]._m4 + _17894);
                                    int _17895;
                                    float _17896;
                                    _17896 = 0.0;
                                    _17895 = -1;
                                    float _17917;
                                    for (; _17895 <= 1; _17896 = _17917, _17895++)
                                    {
                                        _17917 = _17896;
                                        for (int _17915 = -1; _17915 <= 1; )
                                        {
                                            float4 _13288 = float4(_13196.xy + (float2(float(_17895), float(_17915)) * _13084), _13261, _13195);
                                            _17917 += _1726.sample_compare(_1726Smplr, _13288.xy, uint(rint(_13288.z)), _13195);
                                            _17915++;
                                            continue;
                                        }
                                    }
                                    float _13302 = _17896 * 0.111111111938953399658203125;
                                    int _13233 = _17894 + 1;
                                    bool _13239 = _343._m29[_17774]._m6 > 0.0;
                                    float _17897;
                                    if ((_13233 == _343._m29[_17774]._m3) && _13239)
                                    {
                                        _17897 = mix(1.0, _13302, fast::clamp(_13213 / _343._m29[_17774]._m6, 0.0, 1.0));
                                    }
                                    else
                                    {
                                        _17897 = _13302;
                                    }
                                    float _13109 = _13213 * 10.0;
                                    bool _13111 = _13109 < 1.0;
                                    bool _13118;
                                    if (_13111)
                                    {
                                        _13118 = _13233 < _343._m29[_17774]._m3;
                                    }
                                    else
                                    {
                                        _13118 = _13111;
                                    }
                                    float _17907;
                                    if (_13118)
                                    {
                                        float4 _13327 = _343._m29[_17774]._m7[_13233] * float4(_3779._m0 + (_10242 * _343._m29[_17774]._m2[_13233 / 4][spvSMod(_13233, 4)]), 1.0);
                                        float _13330 = _13327.x * 0.5;
                                        float _13331 = _13330 + 0.5;
                                        float _13334 = _13327.y * 0.5;
                                        float _13335 = 0.5 - _13334;
                                        float _13337 = _13327.z;
                                        float3 _13338 = float3(_13331, _13335, _13337);
                                        float _13355 = fast::min(fast::min(_13331, _13335), fast::min(0.5 - _13330, _13334 + 0.5)) - _13212;
                                        float _17908;
                                        if (_13355 >= 0.0)
                                        {
                                            float _13403 = float(_343._m29[_17774]._m4 + _13233);
                                            int _17902;
                                            float _17903;
                                            _17903 = 0.0;
                                            _17902 = -1;
                                            float _17914;
                                            for (; _17902 <= 1; _17903 = _17914, _17902++)
                                            {
                                                _17914 = _17903;
                                                for (int _17912 = -1; _17912 <= 1; )
                                                {
                                                    float4 _13430 = float4(_13338.xy + (float2(float(_17902), float(_17912)) * _13084), _13403, _13337);
                                                    _17914 += _1726.sample_compare(_1726Smplr, _13430.xy, uint(rint(_13430.z)), _13337);
                                                    _17912++;
                                                    continue;
                                                }
                                            }
                                            float _13444 = _17903 * 0.111111111938953399658203125;
                                            float _17904;
                                            if (((_17894 + 2) == _343._m29[_17774]._m3) && _13239)
                                            {
                                                _17904 = mix(1.0, _13444, fast::clamp(_13355 / _343._m29[_17774]._m6, 0.0, 1.0));
                                            }
                                            else
                                            {
                                                _17904 = _13444;
                                            }
                                            _17908 = mix(_17904, _17897, _13109);
                                        }
                                        else
                                        {
                                            float _17909;
                                            if (_13239)
                                            {
                                                _17909 = mix(1.0, _17897, _13109);
                                            }
                                            else
                                            {
                                                _17909 = _17897;
                                            }
                                            _17908 = _17909;
                                        }
                                        _17907 = _17908;
                                    }
                                    else
                                    {
                                        _17907 = _17897;
                                    }
                                    _17919 = _17907;
                                    _17910 = true;
                                    break;
                                }
                                else
                                {
                                    _17919 = _17923;
                                    _17910 = false;
                                    break;
                                }
                            }
                            if (_17910)
                            {
                                _17918 = _17919;
                                break;
                            }
                            _17918 = 1.0;
                            break;
                        } while(false);
                        float _12918 = _17957 * _17918;
                        if (_12918 <= 0.0)
                        {
                            _19494 = _17918;
                            _19339 = _17776;
                            _19338 = _17775;
                            continue;
                        }
                        bool _12924 = !_12850;
                        bool _12930;
                        if (_12924)
                        {
                            _12930 = _343._m19 != 0;
                        }
                        else
                        {
                            _12930 = _12924;
                        }
                        bool _12936;
                        if (_12930)
                        {
                            _12936 = _4420 != 0.0;
                        }
                        else
                        {
                            _12936 = _12930;
                        }
                        float _18055;
                        if (_12936 && (_12988 > 0.0))
                        {
                            float _18010;
                            do
                            {
                                float3 _13482 = fast::normalize(float3(dot(_12872, _3779._m4), dot(_12872, _3779._m5), dot(_12872, _3779._m3)));
                                float2 _13495 = ((_13482.xy / float2(fast::max(_13482.z, 0.100000001490116119384765625))) * _4420) * _4420;
                                float _13501 = length(_13495) / exp2(_3796.y);
                                float _13603 = fast::clamp((_13501 - 0.5) * 0.666666686534881591796875, 0.0, 1.0);
                                if (_13603 <= 0.0)
                                {
                                    _18010 = 1.0;
                                    break;
                                }
                                float3 _13610 = float3(_17372, 1.0);
                                float4 _13612 = _992.sample(_992Smplr, _13610.xy, uint(rint(_13610.z)), level(_3796.y));
                                float _13613 = _13612.w;
                                float _13514 = 1.0 - _13613;
                                float _13517 = _13603 * _13514;
                                float _13534 = fast::clamp(ceil(((_13501 * _13517) * 2.0) * _343._m21), 1.0, 16.0 * _343._m21);
                                float3 _13551 = float3((_13495 * _13517) * (float2(1.0) / float2(int3(_992.get_width(), _992.get_height(), _992.get_array_size()).xy)), _13514) / float3(_13534);
                                float _18005;
                                float3 _18008;
                                _18008 = float3(_17372, _13613);
                                _18005 = 0.0;
                                int _18004 = 0;
                                for (;;)
                                {
                                    bool _13563 = _18004 < int(_13534);
                                    bool _13569;
                                    if (_13563)
                                    {
                                        _13569 = (_18005 * 32.0) < 1.0;
                                    }
                                    else
                                    {
                                        _13569 = _13563;
                                    }
                                    if (_13569)
                                    {
                                        float3 _13573 = _18008 + _13551;
                                        float3 _13620 = float3(_13573.xy, 1.0);
                                        _18008 = _13573;
                                        _18005 = fast::max(_18005, _992.sample(_992Smplr, _13620.xy, uint(rint(_13620.z)), level(_3796.y)).w - _13573.z);
                                        _18004++;
                                        continue;
                                    }
                                    else
                                    {
                                        break;
                                    }
                                }
                                _18010 = fast::clamp(1.0 - (_18005 * 32.0), 0.0, 1.0);
                                break;
                            } while(false);
                            float _12948 = _12918 * mix(1.0, _18010, _12988);
                            if (_12948 <= 0.0)
                            {
                                _19494 = _17918;
                                _19339 = _17776;
                                _19338 = _17775;
                                continue;
                            }
                            _18055 = _12948;
                        }
                        else
                        {
                            _18055 = _12918;
                        }
                        float3 _13643 = (_343._m29[_17774]._m1.xyz * _343._m29[_17774]._m1.w) * _343._m13;
                        float3 _13656 = powr(fast::max(mix(float3(dot(_13643, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _13643, float3(_343._m14)), float3(0.0)), float3(2.2000000476837158203125));
                        _19494 = _17918;
                        _19339 = _17776 + ((_13656 * _17891) * _18055);
                        _19338 = _17775 + (((_13656 * _18055) * _17028.xyz) * powr(fast::max(0.0, dot(fast::normalize(_12872 + _3784), _17706)), _17705.w));
                    }
                    _17783 = _17775;
                    _17778 = _17776;
                    _17777 = _10296;
                }
                else
                {
                    _17783 = float3(0.0);
                    _17778 = float3(0.0);
                    _17777 = float3(0.0);
                }
                float3 _17792;
                float3 _17793;
                float3 _17794;
                if (_9845 > 0.0)
                {
                    float3 _9883 = float3(_9845);
                    bool _13708;
                    if (_3718)
                    {
                        _13708 = (_1015._m7 & 120) == 0;
                    }
                    else
                    {
                        _13708 = _3718;
                    }
                    float3 _13711 = fast::normalize(_3779._m1);
                    float3 _17780;
                    _17780 = float3(0.0);
                    float3 _19340;
                    for (int _17779 = 0; _17779 < _343._m27; _17780 = _19340, _17779++)
                    {
                        float _13724 = dot(_343._m29[_17779]._m0.xyz, _13711);
                        float _17869;
                        if (_13708)
                        {
                            _17869 = fast::max(0.0, _13724);
                        }
                        else
                        {
                            _17869 = abs(_13724);
                        }
                        if (_17869 <= 0.0)
                        {
                            _19340 = _17780;
                            continue;
                        }
                        float _17871;
                        if (_343._m29[_17779]._m5 > 0.0)
                        {
                            _17871 = mix(1.0, _1610.sample(_1610Smplr, (((_3779._m0.xy + (_343._m41.xy * (_343._m41.z - _3779._m0.z))) - _343._m40.xy) * _343._m40.zw), level(0.0)).x, _343._m29[_17779]._m5 * fast::clamp(1.0 - ((_3779._m0.z - _343._m41.z) * _343._m41.w), 0.0, 1.0));
                        }
                        else
                        {
                            _17871 = 1.0;
                        }
                        float _17884;
                        if (_17871 > 0.0)
                        {
                            float _17874;
                            do
                            {
                                int _13840 = _343._m29[_17779]._m3 - 1;
                                if (_13840 < 0)
                                {
                                    _17874 = 1.0;
                                    break;
                                }
                                float4 _13921 = _343._m29[_17779]._m7[_13840] * float4(_3779._m0 + (_13711 * _343._m29[_17779]._m2[_13840 / 4][spvSMod(_13840, 4)]), 1.0);
                                float _13924 = _13921.x * 0.5;
                                float _13925 = _13924 + 0.5;
                                float _13928 = _13921.y * 0.5;
                                float _13929 = 0.5 - _13928;
                                float _13931 = _13921.z;
                                float _13949 = fast::min(fast::min(_13925, _13929), fast::min(0.5 - _13924, _13928 + 0.5)) - ((float2(1.0) / float2(int3(_1726.get_width(), _1726.get_height(), _1726.get_array_size()).xy)).x * 2.0);
                                if ((isunordered(_13949, 0.0) || _13949 < 0.0))
                                {
                                    _17874 = 1.0;
                                    break;
                                }
                                float4 _13876 = float4(_13925, _13929, float(_343._m29[_17779]._m4 + _13840), _13931);
                                float _13878 = _1726.sample_compare(_1726Smplr, _13876.xy, uint(rint(_13876.z)), _13931);
                                float _17873;
                                if (_343._m29[_17779]._m6 > 0.0)
                                {
                                    _17873 = mix(1.0, _13878, fast::clamp(_13949 / _343._m29[_17779]._m6, 0.0, 1.0));
                                }
                                else
                                {
                                    _17873 = _13878;
                                }
                                _17874 = _17873;
                                break;
                            } while(false);
                            _17884 = _17871 * _17874;
                        }
                        else
                        {
                            _17884 = _17871;
                        }
                        float3 _13971 = (_343._m29[_17779]._m1.xyz * _343._m29[_17779]._m1.w) * _343._m13;
                        _19340 = _17780 + ((powr(fast::max(mix(float3(dot(_13971, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _13971, float3(_343._m14)), float3(0.0)), float3(2.2000000476837158203125)) * _17869) * _17884);
                    }
                    _17794 = mix(_17777, _3779._m9, _9883);
                    _17793 = mix(_17778, _3779._m10 + _17780, _9883);
                    _17792 = _17783 * (1.0 - _9845);
                }
                else
                {
                    _17794 = _17777;
                    _17793 = _17778;
                    _17792 = _17783;
                }
                float4 _4239 = out.m_3713;
                float3 _14005 = powr(fast::max((powr(fast::max(_4239.xyz, float3(0.0)), float3(2.2000000476837158203125)) * mix(float3(1.0), _17794 + _17793, float3(_1015._m19))) + (_17792 * _1015._m19), float3(0.0)), float3(0.4545454680919647216796875));
                out.m_3713.x = _14005.x;
                out.m_3713.y = _14005.y;
                out.m_3713.z = _14005.z;
            }
            if ((_1015._m14 & 262144) == 262144)
            {
                float4 _4264 = out.m_3713;
                float3 _4266 = _4264.xyz + (_17398.xyz * _1015._m20);
                out.m_3713.x = _4266.x;
                out.m_3713.y = _4266.y;
                out.m_3713.z = _4266.z;
            }
            float4 _4274 = out.m_3713;
            float4 _17867;
            do
            {
                float _14138 = _343._m6.w * _343._m34;
                float3 _14212 = transpose(float3x3(_343._m2[0].xyz, _343._m2[1].xyz, _343._m2[2].xyz)) * _343._m2[3].xyz;
                float3 _14213 = -_14212;
                float _14165 = _14213.z;
                float _14169 = fast::min(_14165, _3779._m0.z);
                float _14173 = fast::max(_14165, _3779._m0.z);
                float _14176 = _14173 - _14169;
                float _17844;
                if (_14176 > 1.0)
                {
                    _17844 = ((fast::min(_14173, _343._m35) - fast::min(_14169, _343._m35)) + (_343._m37 * (exp((-fast::max(fast::max(_14169, _343._m35) - _343._m35, 0.0)) / _343._m37) - exp((-fast::max(fast::max(_14173, _343._m35) - _343._m35, 0.0)) / _343._m37)))) / _14176;
                }
                else
                {
                    _17844 = exp((-fast::max((0.5 * (_14169 + _14173)) - _343._m35, 0.0)) / _343._m37);
                }
                float _14152 = _14138 * smoothstep(_343._m7.x, fast::max(_343._m7.y, _343._m7.x + 1.0), _3789 * mix(_17844, 1.0, _343._m36));
                float _17849;
                do
                {
                    if (_343._m6.w <= 0.0)
                    {
                        _17849 = 0.0;
                        break;
                    }
                    float _17845;
                    do
                    {
                        if (_343._m28.y <= 0.0)
                        {
                            _17845 = 0.0;
                            break;
                        }
                        _17845 = smoothstep(_343._m28.x, fast::max(_343._m28.y, _343._m28.x + 1.0), distance(_14213, _3779._m0));
                        break;
                    } while(false);
                    float _17848;
                    do
                    {
                        if (_343._m7.w <= 0.0)
                        {
                            _17848 = 0.0;
                            break;
                        }
                        float _17847;
                        _17847 = 0.0;
                        for (int _17846 = 0; _17846 < 16; )
                        {
                            float2 _14380 = mix(_14213.xy, _3779._m0.xy, float2((float(_17846) + 0.5) * 0.0625));
                            float2 _14391 = fast::min(_14380 - _343._m8.xy, _343._m8.zw - _14380);
                            _17847 += (1.0 - smoothstep(0.0, _343._m7.w, fast::min(_14391.x, _14391.y)));
                            _17846++;
                            continue;
                        }
                        _17848 = 1.0 - exp(-(((_17847 * 0.375) * distance(_14213.xy, _3779._m0.xy)) / _343._m7.w));
                        break;
                    } while(false);
                    _17849 = _343._m6.w * fast::max(_17845, _17848);
                    break;
                } while(false);
                float _17856;
                if ((_1015._m14 & 16777216) == 16777216)
                {
                    _17856 = 1.0 - smoothstep(_1015._m24, _1015._m25, _3789);
                }
                else
                {
                    _17856 = 1.0;
                }
                if ((_1015._m14 & 67108864) == 67108864)
                {
                    float3 _14047 = mix(_4274.xyz, _343._m6.xyz, float3(_14152));
                    float4 _17270;
                    _17270.x = _14047.x;
                    _17270.y = _14047.y;
                    _17270.z = _14047.z;
                    float3 _14431 = fast::normalize(_3779._m0 + _14212);
                    float4 _14465 = _915.sample(_915Smplr, float3(-_14431.x, _14431.yz));
                    float _14488 = fast::max(dot(_14431, _343._m31.xyz), 0.0);
                    float _14492 = 1.0 - abs(_14431.z);
                    float _17862;
                    do
                    {
                        if (_343._m7.z <= 0.0)
                        {
                            _17862 = 0.0;
                            break;
                        }
                        float3 _14547 = fast::normalize(_14431);
                        float _14549 = _14547.z;
                        float _17861;
                        if (_14549 > 0.0)
                        {
                            _17861 = fast::clamp((fast::max(_343._m35 - _14165, 0.0) + (_343._m37 * exp((-fast::max(fast::max(_14165, _343._m35) - _343._m35, 0.0)) / _343._m37))) / (_14549 * _343._m7.y), 0.0, 1.0);
                        }
                        else
                        {
                            _17861 = 1.0;
                        }
                        _17862 = (_14138 * (1.0 - smoothstep(0.0, _343._m7.z, _14549))) * mix(_17861, 1.0, _343._m36);
                        break;
                    } while(false);
                    _17867 = float4(mix(_17270.xyz, mix((_14465.xyz * _343._m30.xyz) + (_343._m33.xyz * ((((((_14488 * _14488) * _14488) * _14488) * _14492) * _14492) + (0.5 * powr(_14488, 64.0)))), _343._m6.xyz, float3(fast::max(_17862, _343._m6.w * _343._m30.w))), float3(_17849)), _4274.w * _17856);
                    break;
                }
                float4 _17868;
                if (_1015._m26 < 0.0)
                {
                    if (_17856 < 0.5)
                    {
                        discard_fragment();
                    }
                    float3 _14088 = mix(_4274.xyz, _343._m6.xyz, float3(_14152));
                    float4 _17292 = _4274;
                    _17292.x = _14088.x;
                    _17292.y = _14088.y;
                    _17292.z = _14088.z;
                    float3 _14632 = fast::normalize(_3779._m0 + _14212);
                    float4 _14666 = _915.sample(_915Smplr, float3(-_14632.x, _14632.yz));
                    float _14689 = fast::max(dot(_14632, _343._m31.xyz), 0.0);
                    float _14693 = 1.0 - abs(_14632.z);
                    float _17858;
                    do
                    {
                        if (_343._m7.z <= 0.0)
                        {
                            _17858 = 0.0;
                            break;
                        }
                        float3 _14748 = fast::normalize(_14632);
                        float _14750 = _14748.z;
                        float _17857;
                        if (_14750 > 0.0)
                        {
                            _17857 = fast::clamp((fast::max(_343._m35 - _14165, 0.0) + (_343._m37 * exp((-fast::max(fast::max(_14165, _343._m35) - _343._m35, 0.0)) / _343._m37))) / (_14750 * _343._m7.y), 0.0, 1.0);
                        }
                        else
                        {
                            _17857 = 1.0;
                        }
                        _17858 = (_14138 * (1.0 - smoothstep(0.0, _343._m7.z, _14750))) * mix(_17857, 1.0, _343._m36);
                        break;
                    } while(false);
                    float3 _14101 = mix(_17292.xyz, mix((_14666.xyz * _343._m30.xyz) + (_343._m33.xyz * ((((((_14689 * _14689) * _14689) * _14689) * _14693) * _14693) + (0.5 * powr(_14689, 64.0)))), _343._m6.xyz, float3(fast::max(_17858, _343._m6.w * _343._m30.w))), float3(_17849));
                    float4 _17305 = _17292;
                    _17305.x = _14101.x;
                    _17305.y = _14101.y;
                    _17305.z = _14101.z;
                    _17868 = _17305;
                }
                else
                {
                    _17868 = mix(float4(_1015._m26, _1015._m26, _1015._m26, _1015._m27), _4274, float4(((1.0 - _14152) * (1.0 - _17849)) * _17856));
                }
                _17867 = _17868;
                break;
            } while(false);
            out.m_3713 = _17867;
        }
        if (_343._m26 == 1)
        {
            float3 _18701;
            do
            {
                int3 _14877 = clamp(int3(floor(((_3779._m0 - _343._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_343._m5._m3.xyz) - int3(1));
                int _14904 = (((((_14877.z * int(_343._m5._m3.y)) + _14877.y) * int(_343._m5._m3.x)) + _14877.x) * 2) + 1;
                if (_1343._m0[_14904] < 3)
                {
                    _18701 = float3(0.0, 0.20000000298023223876953125, 1.0);
                    break;
                }
                else
                {
                    if (_1343._m0[_14904] < 6)
                    {
                        _18701 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                        break;
                    }
                    else
                    {
                        if (_1343._m0[_14904] < 9)
                        {
                            _18701 = float3(1.0, 0.60000002384185791015625, 0.0);
                            break;
                        }
                    }
                }
                _18701 = float3(1.0, 0.100000001490116119384765625, 0.0);
                break;
            } while(false);
            out.m_3713.x = _18701.x;
            out.m_3713.y = _18701.y;
            out.m_3713.z = _18701.z;
        }
        break;
    } while(false);
    return out;
}


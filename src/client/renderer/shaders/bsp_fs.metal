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

constant float _17303 = {};
constant float4 _19753 = {};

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

fragment main0_out main0(main0_in in [[stage_in]], constant _341& _343 [[buffer(0)]], constant _3025& _3027 [[buffer(1)]], constant _1013& _1015 [[buffer(2)]], const device _2988& _2990 [[buffer(3)]], const device _3018& _3020 [[buffer(4)]], const device _1341& _1343 [[buffer(5)]], const device _1358& _1360 [[buffer(6)]], texture2d_array<float> _992 [[texture(0)]], depth2d<float> _2168 [[texture(1)]], depth2d<float> _2179 [[texture(2)]], depth2d<float> _2190 [[texture(3)]], depth2d<float> _2201 [[texture(4)]], depth2d<float> _2212 [[texture(5)]], depth2d<float> _2219 [[texture(6)]], texture3d<float> _1417 [[texture(7)]], texture3d<float> _1432 [[texture(8)]], texturecube<float> _915 [[texture(9)]], texture2d<float> _1148 [[texture(10)]], texture2d<float> _1152 [[texture(11)]], texture2d<float> _4034 [[texture(12)]], texture2d_array<float> _3760 [[texture(13)]], depth2d_array<float> _1726 [[texture(14)]], texture2d<float> _1610 [[texture(15)]], sampler _992Smplr [[sampler(0)]], sampler _2168Smplr [[sampler(1)]], sampler _2179Smplr [[sampler(2)]], sampler _2190Smplr [[sampler(3)]], sampler _2201Smplr [[sampler(4)]], sampler _2212Smplr [[sampler(5)]], sampler _2219Smplr [[sampler(6)]], sampler _1417Smplr [[sampler(7)]], sampler _1432Smplr [[sampler(8)]], sampler _915Smplr [[sampler(9)]], sampler _1148Smplr [[sampler(10)]], sampler _1152Smplr [[sampler(11)]], sampler _4034Smplr [[sampler(12)]], sampler _3760Smplr [[sampler(13)]], sampler _1726Smplr [[sampler(14)]], sampler _1610Smplr [[sampler(15)]], float4 gl_FragCoord [[position]])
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
            float2 _19280;
            if (_3027._m3 != 0)
            {
                float2 _16692 = _3750;
                _16692.x = 1.0 - _3750.x;
                _19280 = _16692;
            }
            else
            {
                _19280 = _3750;
            }
            float3 _3768 = float3(_19280, float(_3027._m2));
            out.m_3713 = float4(_3760.sample(_3760Smplr, _3768.xy, uint(rint(_3768.z))).xyz, 1.0);
            break;
        }
        float _4405;
        float3 _3784 = fast::normalize(-_3779._m2);
        float _3789 = length(_3779._m2);
        float2 _3796;
        _3796.x = _992.calculate_clamped_lod(_992Smplr, _3779._m6);
        _3796.y = _992.calculate_unclamped_lod(_992Smplr, _3779._m6);
        float2 _17355;
        do
        {
            _4405 = _1015._m12;
            if (_4405 == 0.0)
            {
                _17355 = _3779._m6;
                break;
            }
            float _4604 = 1.0 - fast::clamp((_3789 - _343._m17) * 0.001953125, 0.0, 1.0);
            if (_4604 <= 0.0)
            {
                _17355 = _3779._m6;
                break;
            }
            float3 _4437 = fast::normalize(_3784 * float3x3(_3779._m4, _3779._m5, _3779._m3));
            float2 _4450 = ((_4437.xy / float2(fast::max(_4437.z, 0.100000001490116119384765625))) * _4405) * _4405;
            float _4456 = length(_4450) / exp2(_3796.y);
            float _4460 = fast::clamp((_4456 - 0.5) * 0.666666686534881591796875, 0.0, 1.0) * _4604;
            if (_4460 <= 0.0)
            {
                _17355 = _3779._m6;
                break;
            }
            float _4480 = fast::clamp(ceil(((_4456 * _4460) * 2.0) * _343._m20), 1.0, 64.0 * _343._m20);
            float2 _4490 = (_4450 * _4460) * (float2(1.0) / float2(int3(_992.get_width(), _992.get_height(), _992.get_array_size()).xy));
            float2 _4493 = _4490 / float2(_4480);
            float _4495 = 1.0 / _4480;
            float2 _4505 = _3779._m6 + (_4490 * (1.0 - _1015._m13));
            float3 _4629 = float3(_4505, 1.0);
            float _4622 = 1.0 - _992.sample(_992Smplr, _4629.xy, uint(rint(_4629.z)), level(_3796.y)).w;
            float _17341;
            float _17342;
            float _17345;
            float _17347;
            float2 _17351;
            float2 _17353;
            float2 _17353_copy;
            _17353 = _4505;
            _17351 = _4505;
            _17347 = 0.0;
            _17345 = _4622;
            _17342 = _4622;
            _17341 = 0.0;
            for (int _17340 = 0; (_17340 < int(_4480)) && (_17341 < _17342); )
            {
                float2 _4529 = _17353 - _4493;
                float3 _4647 = float3(_4529, 1.0);
                _17353_copy = _17353;
                _17353 = _4529;
                _17351 = _17353_copy;
                _17347 = _17341;
                _17345 = _17342;
                _17342 = 1.0 - _992.sample(_992Smplr, _4647.xy, uint(rint(_4647.z)), level(_3796.y)).w;
                _17341 += _4495;
                _17340++;
                continue;
            }
            float _17344;
            float _17346;
            float _17348;
            float _17349;
            float2 _17350;
            float2 _17352;
            _17352 = _17353;
            _17350 = _17351;
            _17349 = _17341;
            _17348 = _17342;
            _17346 = _17347;
            _17344 = _17345;
            for (int _17343 = 0; _17343 < _343._m22; )
            {
                float2 _4550 = _17350 + _17352;
                float2 _4551 = _4550 * 0.5;
                float _4554 = _17346 + _17349;
                float _4555 = _4554 * 0.5;
                float3 _4665 = float3(_4551, 1.0);
                float _4658 = 1.0 - _992.sample(_992Smplr, _4665.xy, uint(rint(_4665.z)), level(_3796.y)).w;
                bool _4562 = _4555 < _4658;
                bool2 _19755 = bool2(_4562);
                _17352 = select(_4551, _17352, _19755);
                _17350 = select(_17350, _4551, _19755);
                _17349 = _4562 ? _17349 : _4555;
                _17348 = _4562 ? _17348 : _4658;
                _17346 = _4562 ? _4555 : _17346;
                _17344 = _4562 ? _4658 : _17344;
                _17343++;
                continue;
            }
            float _4578 = _17344 - _17346;
            _17355 = mix(_17350, _17352, float2(fast::clamp(_4578 / fast::max(_4578 - (_17348 - _17349), 9.9999997473787516355514526367188e-06), 0.0, 1.0)));
            break;
        } while(false);
        if (_3718)
        {
            float3 _4675 = float3(_17355, 0.0);
            float4 _4676 = _992.sample(_992Smplr, _4675.xy, uint(rint(_4675.z)));
            float4 _18483;
            if (_343._m26 == 2)
            {
                float3 _18481;
                do
                {
                    int3 _4736 = clamp(int3(floor(((_3779._m0 - _343._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_343._m5._m3.xyz) - int3(1));
                    int _4763 = (((((_4736.z * int(_343._m5._m3.y)) + _4736.y) * int(_343._m5._m3.x)) + _4736.x) * 2) + 1;
                    if (_1343._m0[_4763] < 3)
                    {
                        _18481 = float3(0.0, 0.20000000298023223876953125, 1.0);
                        break;
                    }
                    else
                    {
                        if (_1343._m0[_4763] < 6)
                        {
                            _18481 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                            break;
                        }
                        else
                        {
                            if (_1343._m0[_4763] < 9)
                            {
                                _18481 = float3(1.0, 0.60000002384185791015625, 0.0);
                                break;
                            }
                        }
                    }
                    _18481 = float3(1.0, 0.100000001490116119384765625, 0.0);
                    break;
                } while(false);
                float3 _4685 = _18481 * (0.5 + dot(_4676.xyz, float3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625)));
                float4 _16698 = _4676;
                _16698.x = _4685.x;
                _16698.y = _4685.y;
                _16698.z = _4685.z;
                _18483 = _16698;
            }
            else
            {
                _18483 = _4676;
            }
            out.m_3713 = _18483;
            out.m_3713 *= _3779._m8;
            float _4782 = _3789 - _343._m17;
            float _4784 = fast::clamp(_4782 * 0.0078125, 0.0, 1.0);
            float3 _18595;
            float3 _18596;
            float3 _18601;
            if (_4784 < 1.0)
            {
                float4 _18523;
                float3 _18524;
                if ((_1015._m14 & 131072) == 131072)
                {
                    _18524 = fast::normalize(_3779._m3);
                    _18523 = float4(_18483.xyz, powr(1.0 + _1015._m11, 4.0));
                }
                else
                {
                    float3 _4916 = float3(_17355, 1.0);
                    float3 _4927 = float3(_1015._m9, _1015._m9, 1.0);
                    float3 _4951 = float3(_17355, 2.0);
                    float4 _4952 = _992.sample(_992Smplr, _4951.xy, uint(rint(_4951.z)));
                    float2 _4984;
                    _4984.x = _992.calculate_clamped_lod(_992Smplr, _17355);
                    _4984.y = _992.calculate_unclamped_lod(_992Smplr, _17355);
                    float _5006 = powr(1.0 + (_1015._m11 * _4952.w), 4.0);
                    _18524 = fast::normalize(float3x3(_3779._m4, _3779._m5, _3779._m3) * (((_992.sample(_992Smplr, _4916.xy, uint(rint(_4916.z))).xyz * 2.0) - float3(1.0)) * _4927));
                    _18523 = float4(_4952.xyz * _1015._m10, _5006 * fast::min(1.0 / (1.0 + (_5006 * ((1.0 / fast::clamp(length(((_992.sample(_992Smplr, _4916.xy, uint(rint(_4916.z)), level(0.0)).xyz * 2.0) - float3(1.0)) * _4927), 0.0, 1.0)) - 1.0))), 1.0 / (1.0 + (_5006 * ((1.0 / fast::clamp(length(((_992.sample(_992Smplr, _4916.xy, uint(rint(_4916.z)), level(fast::max(1.0, _4984.x))).xyz * 2.0) - float3(1.0)) * _4927), 0.0, 1.0)) - 1.0)))));
                }
                float3 _5058 = powr(fast::max(_18523.xyz, float3(0.0)), float3(2.2000000476837158203125));
                float4 _16713;
                _16713.x = _5058.x;
                _16713.y = _5058.y;
                _16713.z = _5058.z;
                float _5066 = fract(sin(dot(_3779._m0, float3(12.98980045318603515625, 78.233001708984375, 45.16400146484375))) * 43758.546875) * 6.28318500518798828125;
                float _4796 = sin(_5066);
                float _4798 = cos(_5066);
                float3 _5181 = fast::normalize(_3779._m1);
                float _5202 = 0.5 * _5181.z;
                float4 _5240 = _1432.sample(_1432Smplr, _3779._m7);
                float4 _5247 = _1432.sample(_1432Smplr, _3779._m7);
                float _5212 = fast::max(0.25, _5240.y) * (1.0 - (_5247.x * _343._m16));
                float3 _18526;
                _18526 = float3(0.0);
                for (int _18525 = 0; _18525 < _343._m27; )
                {
                    float3 _5300 = (_343._m29[_18525]._m1.xyz * _343._m29[_18525]._m1.w) * _343._m13;
                    _18526 += (powr(fast::max(mix(float3(dot(_5300, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _5300, float3(_343._m14)), float3(0.0)), float3(2.2000000476837158203125)) * fast::max(_343._m29[_18525]._m0.z, 0.0));
                    _18525++;
                    continue;
                }
                float3 _5235 = (powr(fast::max((powr(float3(2.0) + _915.sample(_915Smplr, _5181, level(6.0)).xyz, float3(2.0)) * float3(_343._m12)) * _5212, float3(0.0)), float3(2.2000000476837158203125)) * mix(0.5, 1.0, 0.5 + _5202)) + (((_18526 * float3(0.1500000059604644775390625, 0.1599999964237213134765625, 0.0900000035762786865234375)) * powr(fast::max(float3(_5212), float3(0.0)), float3(2.2000000476837158203125))) * (0.5 - _5202));
                float3 _18538;
                float3 _18541;
                if (_343._m23 == 0)
                {
                    int3 _5341 = clamp(int3(floor(((_3779._m0 - _343._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_343._m5._m3.xyz) - int3(1));
                    int _5362 = ((((_5341.z * int(_343._m5._m3.y)) + _5341.y) * int(_343._m5._m3.x)) + _5341.x) * 2;
                    int _5368 = _5362 + 1;
                    float3 _18539;
                    float3 _18542;
                    _18542 = float3(0.0);
                    _18539 = float3(0.0);
                    float3 _19248;
                    float3 _19249;
                    for (int _18527 = 0; _18527 < _1343._m0[_5368]; _18542 = _19249, _18539 = _19248, _18527++)
                    {
                        int _5111 = _1343._m0[_5362] + _18527;
                        do
                        {
                            float3 _5408 = _2990._m1[_1360._m0[_5111]]._m0.xyz - _3779._m0;
                            float _5417 = fast::clamp(1.0 - (length(_5408) / _2990._m1[_1360._m0[_5111]]._m0.w), 0.0, 1.0);
                            if (_5417 <= 0.0)
                            {
                                _19249 = _18542;
                                _19248 = _18539;
                                break;
                            }
                            float3 _5431 = fast::normalize(_343._m2 * float4(_5408, 0.0)).xyz;
                            bool _5442 = _1015._m14 != 0;
                            float _5446 = dot(_5431, _18524);
                            float _19064;
                            if ((((_1015._m7 & 112) != int(0u)) || ((_1015._m7 & 8) != int(0u))) || _5442)
                            {
                                _19064 = abs(_5446);
                            }
                            else
                            {
                                _19064 = fast::max(0.0, _5446);
                            }
                            if ((_5417 * _19064) <= 0.0)
                            {
                                _19249 = _18542;
                                _19248 = _18539;
                                break;
                            }
                            float3 _5538 = (_2990._m1[_1360._m0[_5111]]._m1.xyz * _2990._m1[_1360._m0[_5111]]._m1.w) * _343._m13;
                            float3 _5551 = powr(fast::max(mix(float3(dot(_5538, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _5538, float3(_343._m14)) * _5417, float3(0.0)), float3(2.2000000476837158203125));
                            float _19122;
                            do
                            {
                                if (_2990._m1[_1360._m0[_5111]]._m2.x < 0.0)
                                {
                                    _19122 = 1.0;
                                    break;
                                }
                                float2 _5614 = float2(int2(_2168.get_width(), _2168.get_height()));
                                float2 _5621 = _2990._m1[_1360._m0[_5111]]._m2 / _5614;
                                float3 _5631 = _3779._m0 - _2990._m1[_1360._m0[_5111]]._m0.xyz;
                                float _5643 = ((_2990._m1[_1360._m0[_5111]]._m0.w * 3.0) * (length(_5631) / _2990._m1[_1360._m0[_5111]]._m0.w)) * 0.004999999888241291046142578125;
                                float3 _5665 = (_3779._m0 + ((_3779._m1 * _5643) * (1.0 - fast::max(dot(_3779._m1, fast::normalize(-_5631)), 0.0)))) - _2990._m1[_1360._m0[_5111]]._m0.xyz;
                                float _5671 = length(_5665) / _2990._m1[_1360._m0[_5111]]._m0.w;
                                float3 _5802 = abs(_5665);
                                float _5804 = _5802.x;
                                float _5806 = _5802.y;
                                bool _5807 = _5804 >= _5806;
                                bool _5815;
                                if (_5807)
                                {
                                    _5815 = _5804 >= _5802.z;
                                }
                                else
                                {
                                    _5815 = _5807;
                                }
                                int _19067;
                                if (_5815)
                                {
                                    _19067 = (_5665.x > 0.0) ? 0 : 1;
                                }
                                else
                                {
                                    bool _5841 = _5806 >= _5804;
                                    bool _5849;
                                    if (_5841)
                                    {
                                        _5849 = _5806 >= _5802.z;
                                    }
                                    else
                                    {
                                        _5849 = _5841;
                                    }
                                    int _19069;
                                    if (_5849)
                                    {
                                        _19069 = (_5665.y > 0.0) ? 2 : 3;
                                    }
                                    else
                                    {
                                        _19069 = (_5665.z > 0.0) ? 4 : 5;
                                    }
                                    _19067 = _19069;
                                }
                                float3 _19072;
                                float3 _19077;
                                if (_19067 == 0)
                                {
                                    _19077 = float3(0.0, -1.0, 0.0);
                                    _19072 = float3(0.0, 0.0, -1.0);
                                }
                                else
                                {
                                    float3 _19073;
                                    float3 _19078;
                                    if (_19067 == 1)
                                    {
                                        _19078 = float3(0.0, -1.0, 0.0);
                                        _19073 = float3(0.0, 0.0, 1.0);
                                    }
                                    else
                                    {
                                        float3 _19074;
                                        float3 _19079;
                                        if (_19067 == 2)
                                        {
                                            _19079 = float3(0.0, 0.0, 1.0);
                                            _19074 = float3(1.0, 0.0, 0.0);
                                        }
                                        else
                                        {
                                            bool _5913 = _19067 == 3;
                                            float3 _19075;
                                            if (_5913)
                                            {
                                                _19075 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                _19075 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_19067 == 4));
                                            }
                                            _19079 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_5913));
                                            _19074 = _19075;
                                        }
                                        _19078 = _19079;
                                        _19073 = _19074;
                                    }
                                    _19077 = _19078;
                                    _19072 = _19073;
                                }
                                float2 _5683 = float2(0.5) / _5614;
                                float2 _5686 = _5621 + _5683;
                                float2 _5692 = (_5621 + float2(0.03125)) - _5683;
                                float _5699 = _5417 * fast::clamp(1.0 - (_3789 * 0.00048828125), 0.0, 1.0);
                                int _19082;
                                if (_5699 > 0.300000011920928955078125)
                                {
                                    _19082 = 1;
                                }
                                else
                                {
                                    _19082 = (_5699 > 0.100000001490116119384765625) ? 2 : 4;
                                }
                                int _5712 = max(1, (_343._m18 / _19082));
                                float _19084;
                                _19084 = 0.0;
                                float _5786;
                                for (int _19083 = 0; _19083 < _5712; _19084 = _5786, _19083++)
                                {
                                    float3 _5758 = _5665 + (((_19072 * ((_4798 * _2435[_19083].x) - (_4796 * _2435[_19083].y))) - (_19077 * ((_4796 * _2435[_19083].x) + (_4798 * _2435[_19083].y)))) * _5643);
                                    float3 _5930 = abs(_5758);
                                    float _5932 = _5930.x;
                                    float _5934 = _5930.y;
                                    bool _5935 = _5932 >= _5934;
                                    bool _5943;
                                    if (_5935)
                                    {
                                        _5943 = _5932 >= _5930.z;
                                    }
                                    else
                                    {
                                        _5943 = _5935;
                                    }
                                    float _19085;
                                    float _19090;
                                    float _19095;
                                    int _19100;
                                    if (_5943)
                                    {
                                        bool _5949 = _5758.x > 0.0;
                                        float _19086;
                                        if (_5949)
                                        {
                                            _19086 = -_5758.z;
                                        }
                                        else
                                        {
                                            _19086 = _5758.z;
                                        }
                                        _19100 = _5949 ? 0 : 1;
                                        _19095 = _5932;
                                        _19090 = -_5758.y;
                                        _19085 = _19086;
                                    }
                                    else
                                    {
                                        bool _5969 = _5934 >= _5932;
                                        bool _5977;
                                        if (_5969)
                                        {
                                            _5977 = _5934 >= _5930.z;
                                        }
                                        else
                                        {
                                            _5977 = _5969;
                                        }
                                        float _19087;
                                        float _19092;
                                        float _19097;
                                        int _19102;
                                        if (_5977)
                                        {
                                            bool _5983 = _5758.y > 0.0;
                                            float _19093;
                                            if (_5983)
                                            {
                                                _19093 = _5758.z;
                                            }
                                            else
                                            {
                                                _19093 = -_5758.z;
                                            }
                                            _19102 = _5983 ? 2 : 3;
                                            _19097 = _5934;
                                            _19092 = _19093;
                                            _19087 = _5758.x;
                                        }
                                        else
                                        {
                                            bool _6001 = _5758.z > 0.0;
                                            float _19089;
                                            if (_6001)
                                            {
                                                _19089 = _5758.x;
                                            }
                                            else
                                            {
                                                _19089 = -_5758.x;
                                            }
                                            _19102 = _6001 ? 4 : 5;
                                            _19097 = _5930.z;
                                            _19092 = -_5758.y;
                                            _19087 = _19089;
                                        }
                                        _19100 = _19102;
                                        _19095 = _19097;
                                        _19090 = _19092;
                                        _19085 = _19087;
                                    }
                                    float2 _6026 = (float2(_19085, _19090) / float2(2.0 * _19095)) + float2(0.5);
                                    _6026.y = 1.0 - _6026.y;
                                    float3 _5782 = float3(fast::clamp(_5621 + (_6026 * float2(0.03125)), _5686, _5692), _5671);
                                    float _19105;
                                    do
                                    {
                                        if (_19100 == 0)
                                        {
                                            _19105 = _2168.sample_compare(_2168Smplr, _5782.xy, _5671);
                                            break;
                                        }
                                        else
                                        {
                                            if (_19100 == 1)
                                            {
                                                _19105 = _2179.sample_compare(_2179Smplr, _5782.xy, _5671);
                                                break;
                                            }
                                            else
                                            {
                                                if (_19100 == 2)
                                                {
                                                    _19105 = _2190.sample_compare(_2190Smplr, _5782.xy, _5671);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_19100 == 3)
                                                    {
                                                        _19105 = _2201.sample_compare(_2201Smplr, _5782.xy, _5671);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_19100 == 4)
                                                        {
                                                            _19105 = _2212.sample_compare(_2212Smplr, _5782.xy, _5671);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            _19105 = _2219.sample_compare(_2219Smplr, _5782.xy, _5671);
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
                                    _5786 = _19084 + _19105;
                                }
                                _19122 = _19084 / float(_5712);
                                break;
                            } while(false);
                            if (_19122 <= 0.0)
                            {
                                _19249 = _18542;
                                _19248 = _18539;
                                break;
                            }
                            bool _5479 = !_5442;
                            bool _5485;
                            if (_5479)
                            {
                                _5485 = _343._m19 != 0;
                            }
                            else
                            {
                                _5485 = _5479;
                            }
                            float _19235;
                            if (_5485)
                            {
                                float _19202;
                                do
                                {
                                    float3 _6120 = fast::normalize(float3(dot(_5431, _3779._m4), dot(_5431, _3779._m5), dot(_5431, _3779._m3)));
                                    float2 _6133 = ((_6120.xy / float2(fast::max(_6120.z, 0.100000001490116119384765625))) * _4405) * _4405;
                                    float _6139 = length(_6133) / exp2(_3796.y);
                                    float _6241 = fast::clamp((_6139 - 0.5) * 0.666666686534881591796875, 0.0, 1.0);
                                    if (_6241 <= 0.0)
                                    {
                                        _19202 = 1.0;
                                        break;
                                    }
                                    float3 _6248 = float3(_17355, 1.0);
                                    float4 _6250 = _992.sample(_992Smplr, _6248.xy, uint(rint(_6248.z)), level(_3796.y));
                                    float _6251 = _6250.w;
                                    float _6152 = 1.0 - _6251;
                                    float _6155 = _6241 * _6152;
                                    float _6172 = fast::clamp(ceil(((_6139 * _6155) * 2.0) * _343._m21), 1.0, 16.0 * _343._m21);
                                    float3 _6189 = float3((_6133 * _6155) * (float2(1.0) / float2(int3(_992.get_width(), _992.get_height(), _992.get_array_size()).xy)), _6152) / float3(_6172);
                                    float _19197;
                                    float3 _19200;
                                    _19200 = float3(_17355, _6251);
                                    _19197 = 0.0;
                                    int _19196 = 0;
                                    for (;;)
                                    {
                                        bool _6201 = _19196 < int(_6172);
                                        bool _6207;
                                        if (_6201)
                                        {
                                            _6207 = (_19197 * 32.0) < 1.0;
                                        }
                                        else
                                        {
                                            _6207 = _6201;
                                        }
                                        if (_6207)
                                        {
                                            float3 _6211 = _19200 + _6189;
                                            float3 _6258 = float3(_6211.xy, 1.0);
                                            _19200 = _6211;
                                            _19197 = fast::max(_19197, _992.sample(_992Smplr, _6258.xy, uint(rint(_6258.z)), level(_3796.y)).w - _6211.z);
                                            _19196++;
                                            continue;
                                        }
                                        else
                                        {
                                            break;
                                        }
                                    }
                                    _19202 = fast::clamp(1.0 - (_19197 * 32.0), 0.0, 1.0);
                                    break;
                                } while(false);
                                float _5492 = _19122 * _19202;
                                if (_5492 <= 0.0)
                                {
                                    _19249 = _18542;
                                    _19248 = _18539;
                                    break;
                                }
                                _19235 = _5492;
                            }
                            else
                            {
                                _19235 = _19122;
                            }
                            _19249 = _18542 + ((_5551 * _19064) * _19235);
                            _19248 = _18539 + (((_5551 * _19235) * _16713.xyz) * powr(fast::max(0.0, dot(fast::normalize(_5431 + _3784), _18524)), _18523.w));
                            break;
                        } while(false);
                    }
                    _18541 = _18542;
                    _18538 = _18539;
                }
                else
                {
                    _18541 = float3(0.0);
                    _18538 = float3(0.0);
                }
                float3 _18537;
                float3 _18540;
                _18540 = _18541;
                _18537 = _18538;
                spvUnsafeArray<uint4, 4> _5079;
                float3 _19469;
                float3 _19470;
                for (int _18528 = 0; _18528 < _3020._m0; _18540 = _19470, _18537 = _19469, _18528++)
                {
                    _5079[0] = _3027._m1[0u];
                    _5079[1] = _3027._m1[1u];
                    _5079[2] = _3027._m1[2u];
                    _5079[3] = _3027._m1[3u];
                    if ((_5079[_18528 >> 7][(_18528 >> 5) & 3] & (1u << uint(_18528 & 31))) != 0u)
                    {
                        float3 _19031;
                        float3 _19032;
                        do
                        {
                            float3 _6334 = _3020._m1[_18528]._m0.xyz - _3779._m0;
                            float _6343 = fast::clamp(1.0 - (length(_6334) / _3020._m1[_18528]._m0.w), 0.0, 1.0);
                            if (_6343 <= 0.0)
                            {
                                _19032 = _18540;
                                _19031 = _18537;
                                break;
                            }
                            float3 _6357 = fast::normalize(_343._m2 * float4(_6334, 0.0)).xyz;
                            bool _6368 = _1015._m14 != 0;
                            float _6372 = dot(_6357, _18524);
                            float _18847;
                            if ((((_1015._m7 & 112) != int(0u)) || ((_1015._m7 & 8) != int(0u))) || _6368)
                            {
                                _18847 = abs(_6372);
                            }
                            else
                            {
                                _18847 = fast::max(0.0, _6372);
                            }
                            if ((_6343 * _18847) <= 0.0)
                            {
                                _19032 = _18540;
                                _19031 = _18537;
                                break;
                            }
                            float3 _6464 = (_3020._m1[_18528]._m1.xyz * _3020._m1[_18528]._m1.w) * _343._m13;
                            float3 _6477 = powr(fast::max(mix(float3(dot(_6464, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _6464, float3(_343._m14)) * _6343, float3(0.0)), float3(2.2000000476837158203125));
                            float _18905;
                            do
                            {
                                if (_3020._m1[_18528]._m2.x < 0.0)
                                {
                                    _18905 = 1.0;
                                    break;
                                }
                                float2 _6540 = float2(int2(_2168.get_width(), _2168.get_height()));
                                float2 _6547 = _3020._m1[_18528]._m2 / _6540;
                                float3 _6557 = _3779._m0 - _3020._m1[_18528]._m0.xyz;
                                float _6569 = ((_3020._m1[_18528]._m0.w * 3.0) * (length(_6557) / _3020._m1[_18528]._m0.w)) * 0.004999999888241291046142578125;
                                float3 _6591 = (_3779._m0 + ((_3779._m1 * _6569) * (1.0 - fast::max(dot(_3779._m1, fast::normalize(-_6557)), 0.0)))) - _3020._m1[_18528]._m0.xyz;
                                float _6597 = length(_6591) / _3020._m1[_18528]._m0.w;
                                float3 _6728 = abs(_6591);
                                float _6730 = _6728.x;
                                float _6732 = _6728.y;
                                bool _6733 = _6730 >= _6732;
                                bool _6741;
                                if (_6733)
                                {
                                    _6741 = _6730 >= _6728.z;
                                }
                                else
                                {
                                    _6741 = _6733;
                                }
                                int _18850;
                                if (_6741)
                                {
                                    _18850 = (_6591.x > 0.0) ? 0 : 1;
                                }
                                else
                                {
                                    bool _6767 = _6732 >= _6730;
                                    bool _6775;
                                    if (_6767)
                                    {
                                        _6775 = _6732 >= _6728.z;
                                    }
                                    else
                                    {
                                        _6775 = _6767;
                                    }
                                    int _18852;
                                    if (_6775)
                                    {
                                        _18852 = (_6591.y > 0.0) ? 2 : 3;
                                    }
                                    else
                                    {
                                        _18852 = (_6591.z > 0.0) ? 4 : 5;
                                    }
                                    _18850 = _18852;
                                }
                                float3 _18855;
                                float3 _18860;
                                if (_18850 == 0)
                                {
                                    _18860 = float3(0.0, -1.0, 0.0);
                                    _18855 = float3(0.0, 0.0, -1.0);
                                }
                                else
                                {
                                    float3 _18856;
                                    float3 _18861;
                                    if (_18850 == 1)
                                    {
                                        _18861 = float3(0.0, -1.0, 0.0);
                                        _18856 = float3(0.0, 0.0, 1.0);
                                    }
                                    else
                                    {
                                        float3 _18857;
                                        float3 _18862;
                                        if (_18850 == 2)
                                        {
                                            _18862 = float3(0.0, 0.0, 1.0);
                                            _18857 = float3(1.0, 0.0, 0.0);
                                        }
                                        else
                                        {
                                            bool _6839 = _18850 == 3;
                                            float3 _18858;
                                            if (_6839)
                                            {
                                                _18858 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                _18858 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_18850 == 4));
                                            }
                                            _18862 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_6839));
                                            _18857 = _18858;
                                        }
                                        _18861 = _18862;
                                        _18856 = _18857;
                                    }
                                    _18860 = _18861;
                                    _18855 = _18856;
                                }
                                float2 _6609 = float2(0.5) / _6540;
                                float2 _6612 = _6547 + _6609;
                                float2 _6618 = (_6547 + float2(0.03125)) - _6609;
                                float _6625 = _6343 * fast::clamp(1.0 - (_3789 * 0.00048828125), 0.0, 1.0);
                                int _18865;
                                if (_6625 > 0.300000011920928955078125)
                                {
                                    _18865 = 1;
                                }
                                else
                                {
                                    _18865 = (_6625 > 0.100000001490116119384765625) ? 2 : 4;
                                }
                                int _6638 = max(1, (_343._m18 / _18865));
                                float _18867;
                                _18867 = 0.0;
                                float _6712;
                                for (int _18866 = 0; _18866 < _6638; _18867 = _6712, _18866++)
                                {
                                    float3 _6684 = _6591 + (((_18855 * ((_4798 * _2435[_18866].x) - (_4796 * _2435[_18866].y))) - (_18860 * ((_4796 * _2435[_18866].x) + (_4798 * _2435[_18866].y)))) * _6569);
                                    float3 _6856 = abs(_6684);
                                    float _6858 = _6856.x;
                                    float _6860 = _6856.y;
                                    bool _6861 = _6858 >= _6860;
                                    bool _6869;
                                    if (_6861)
                                    {
                                        _6869 = _6858 >= _6856.z;
                                    }
                                    else
                                    {
                                        _6869 = _6861;
                                    }
                                    float _18868;
                                    float _18873;
                                    float _18878;
                                    int _18883;
                                    if (_6869)
                                    {
                                        bool _6875 = _6684.x > 0.0;
                                        float _18869;
                                        if (_6875)
                                        {
                                            _18869 = -_6684.z;
                                        }
                                        else
                                        {
                                            _18869 = _6684.z;
                                        }
                                        _18883 = _6875 ? 0 : 1;
                                        _18878 = _6858;
                                        _18873 = -_6684.y;
                                        _18868 = _18869;
                                    }
                                    else
                                    {
                                        bool _6895 = _6860 >= _6858;
                                        bool _6903;
                                        if (_6895)
                                        {
                                            _6903 = _6860 >= _6856.z;
                                        }
                                        else
                                        {
                                            _6903 = _6895;
                                        }
                                        float _18870;
                                        float _18875;
                                        float _18880;
                                        int _18885;
                                        if (_6903)
                                        {
                                            bool _6909 = _6684.y > 0.0;
                                            float _18876;
                                            if (_6909)
                                            {
                                                _18876 = _6684.z;
                                            }
                                            else
                                            {
                                                _18876 = -_6684.z;
                                            }
                                            _18885 = _6909 ? 2 : 3;
                                            _18880 = _6860;
                                            _18875 = _18876;
                                            _18870 = _6684.x;
                                        }
                                        else
                                        {
                                            bool _6927 = _6684.z > 0.0;
                                            float _18872;
                                            if (_6927)
                                            {
                                                _18872 = _6684.x;
                                            }
                                            else
                                            {
                                                _18872 = -_6684.x;
                                            }
                                            _18885 = _6927 ? 4 : 5;
                                            _18880 = _6856.z;
                                            _18875 = -_6684.y;
                                            _18870 = _18872;
                                        }
                                        _18883 = _18885;
                                        _18878 = _18880;
                                        _18873 = _18875;
                                        _18868 = _18870;
                                    }
                                    float2 _6952 = (float2(_18868, _18873) / float2(2.0 * _18878)) + float2(0.5);
                                    _6952.y = 1.0 - _6952.y;
                                    float3 _6708 = float3(fast::clamp(_6547 + (_6952 * float2(0.03125)), _6612, _6618), _6597);
                                    float _18888;
                                    do
                                    {
                                        if (_18883 == 0)
                                        {
                                            _18888 = _2168.sample_compare(_2168Smplr, _6708.xy, _6597);
                                            break;
                                        }
                                        else
                                        {
                                            if (_18883 == 1)
                                            {
                                                _18888 = _2179.sample_compare(_2179Smplr, _6708.xy, _6597);
                                                break;
                                            }
                                            else
                                            {
                                                if (_18883 == 2)
                                                {
                                                    _18888 = _2190.sample_compare(_2190Smplr, _6708.xy, _6597);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_18883 == 3)
                                                    {
                                                        _18888 = _2201.sample_compare(_2201Smplr, _6708.xy, _6597);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_18883 == 4)
                                                        {
                                                            _18888 = _2212.sample_compare(_2212Smplr, _6708.xy, _6597);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            _18888 = _2219.sample_compare(_2219Smplr, _6708.xy, _6597);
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
                                    _6712 = _18867 + _18888;
                                }
                                _18905 = _18867 / float(_6638);
                                break;
                            } while(false);
                            if (_18905 <= 0.0)
                            {
                                _19032 = _18540;
                                _19031 = _18537;
                                break;
                            }
                            bool _6405 = !_6368;
                            bool _6411;
                            if (_6405)
                            {
                                _6411 = _343._m19 != 0;
                            }
                            else
                            {
                                _6411 = _6405;
                            }
                            float _19018;
                            if (_6411)
                            {
                                float _18985;
                                do
                                {
                                    float3 _7046 = fast::normalize(float3(dot(_6357, _3779._m4), dot(_6357, _3779._m5), dot(_6357, _3779._m3)));
                                    float2 _7059 = ((_7046.xy / float2(fast::max(_7046.z, 0.100000001490116119384765625))) * _4405) * _4405;
                                    float _7065 = length(_7059) / exp2(_3796.y);
                                    float _7167 = fast::clamp((_7065 - 0.5) * 0.666666686534881591796875, 0.0, 1.0);
                                    if (_7167 <= 0.0)
                                    {
                                        _18985 = 1.0;
                                        break;
                                    }
                                    float3 _7174 = float3(_17355, 1.0);
                                    float4 _7176 = _992.sample(_992Smplr, _7174.xy, uint(rint(_7174.z)), level(_3796.y));
                                    float _7177 = _7176.w;
                                    float _7078 = 1.0 - _7177;
                                    float _7081 = _7167 * _7078;
                                    float _7098 = fast::clamp(ceil(((_7065 * _7081) * 2.0) * _343._m21), 1.0, 16.0 * _343._m21);
                                    float3 _7115 = float3((_7059 * _7081) * (float2(1.0) / float2(int3(_992.get_width(), _992.get_height(), _992.get_array_size()).xy)), _7078) / float3(_7098);
                                    float _18980;
                                    float3 _18983;
                                    _18983 = float3(_17355, _7177);
                                    _18980 = 0.0;
                                    int _18979 = 0;
                                    for (;;)
                                    {
                                        bool _7127 = _18979 < int(_7098);
                                        bool _7133;
                                        if (_7127)
                                        {
                                            _7133 = (_18980 * 32.0) < 1.0;
                                        }
                                        else
                                        {
                                            _7133 = _7127;
                                        }
                                        if (_7133)
                                        {
                                            float3 _7137 = _18983 + _7115;
                                            float3 _7184 = float3(_7137.xy, 1.0);
                                            _18983 = _7137;
                                            _18980 = fast::max(_18980, _992.sample(_992Smplr, _7184.xy, uint(rint(_7184.z)), level(_3796.y)).w - _7137.z);
                                            _18979++;
                                            continue;
                                        }
                                        else
                                        {
                                            break;
                                        }
                                    }
                                    _18985 = fast::clamp(1.0 - (_18980 * 32.0), 0.0, 1.0);
                                    break;
                                } while(false);
                                float _6418 = _18905 * _18985;
                                if (_6418 <= 0.0)
                                {
                                    _19032 = _18540;
                                    _19031 = _18537;
                                    break;
                                }
                                _19018 = _6418;
                            }
                            else
                            {
                                _19018 = _18905;
                            }
                            _19032 = _18540 + ((_6477 * _18847) * _19018);
                            _19031 = _18537 + (((_6477 * _19018) * _16713.xyz) * powr(fast::max(0.0, dot(fast::normalize(_6357 + _3784), _18524)), _18523.w));
                            break;
                        } while(false);
                        _19470 = _19032;
                        _19469 = _19031;
                    }
                    else
                    {
                        _19470 = _18540;
                        _19469 = _18537;
                    }
                }
                float3 _18591;
                do
                {
                    float4 _7307 = _1417.sample(_1417Smplr, _3779._m7);
                    float3 _7315 = ((_7307.xyz * 2.0) - float3(1.0)) * _343._m15;
                    float _7233 = length(_7315);
                    if (_7233 == 0.0)
                    {
                        _18591 = _18540;
                        break;
                    }
                    float _7259 = _7233 * ((dot(_3779._m3, fast::normalize(float3x3(_343._m2[0].xyz, _343._m2[1].xyz, _343._m2[2].xyz) * _7315)) < (-0.25)) ? 0.25 : 1.0);
                    if (_7259 == 0.0)
                    {
                        _18591 = _18540;
                        break;
                    }
                    float3 _7275 = (_3779._m0 * 0.0500000007450580596923828125) + float3(float(_343._m11) * 0.0005000000237487256526947021484375);
                    float3 _7330 = floor(_7275);
                    float3 _7333 = _7275 - _7330;
                    float3 _7341 = (_7333 * _7333) * (float3(3.0) - (_7333 * 2.0));
                    float3 _7415 = fract(_7330 * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _7424 = _7415 + float3(dot(_7415, _7415.yxz + float3(19.1900005340576171875)));
                    float _7426 = _7424.x;
                    float _7428 = _7424.y;
                    float _7431 = _7424.z;
                    float3 _7458 = fract((_7330 + float3(1.0, 0.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _7467 = _7458 + float3(dot(_7458, _7458.yxz + float3(19.1900005340576171875)));
                    float _7469 = _7467.x;
                    float _7471 = _7467.y;
                    float _7474 = _7467.z;
                    float _7355 = _7341.x;
                    float3 _7501 = fract((_7330 + float3(0.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _7510 = _7501 + float3(dot(_7501, _7501.yxz + float3(19.1900005340576171875)));
                    float _7512 = _7510.x;
                    float _7514 = _7510.y;
                    float _7517 = _7510.z;
                    float3 _7544 = fract((_7330 + float3(1.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _7553 = _7544 + float3(dot(_7544, _7544.yxz + float3(19.1900005340576171875)));
                    float _7555 = _7553.x;
                    float _7557 = _7553.y;
                    float _7560 = _7553.z;
                    float _7373 = _7341.z;
                    float3 _7587 = fract((_7330 + float3(0.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _7596 = _7587 + float3(dot(_7587, _7587.yxz + float3(19.1900005340576171875)));
                    float _7598 = _7596.x;
                    float _7600 = _7596.y;
                    float _7603 = _7596.z;
                    float3 _7630 = fract((_7330 + float3(1.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _7639 = _7630 + float3(dot(_7630, _7630.yxz + float3(19.1900005340576171875)));
                    float _7641 = _7639.x;
                    float _7643 = _7639.y;
                    float _7646 = _7639.z;
                    float3 _7673 = fract((_7330 + float3(0.0, 1.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _7682 = _7673 + float3(dot(_7673, _7673.yxz + float3(19.1900005340576171875)));
                    float _7684 = _7682.x;
                    float _7686 = _7682.y;
                    float _7689 = _7682.z;
                    float3 _7716 = fract((_7330 + float3(1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _7725 = _7716 + float3(dot(_7716, _7716.yxz + float3(19.1900005340576171875)));
                    float _7727 = _7725.x;
                    float _7729 = _7725.y;
                    float _7732 = _7725.z;
                    float _7410 = mix(mix(mix(dot(_7333, float3(-1.0) + (fract(float3((_7426 + _7428) * _7431, (_7426 + _7431) * _7428, (_7428 + _7431) * _7426)) * 2.0)), dot(_7333 - float3(1.0, 0.0, 0.0), float3(-1.0) + (fract(float3((_7469 + _7471) * _7474, (_7469 + _7474) * _7471, (_7471 + _7474) * _7469)) * 2.0)), _7355), mix(dot(_7333 - float3(0.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_7512 + _7514) * _7517, (_7512 + _7517) * _7514, (_7514 + _7517) * _7512)) * 2.0)), dot(_7333 - float3(1.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_7555 + _7557) * _7560, (_7555 + _7560) * _7557, (_7557 + _7560) * _7555)) * 2.0)), _7355), _7373), mix(mix(dot(_7333 - float3(0.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_7598 + _7600) * _7603, (_7598 + _7603) * _7600, (_7600 + _7603) * _7598)) * 2.0)), dot(_7333 - float3(1.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_7641 + _7643) * _7646, (_7641 + _7646) * _7643, (_7643 + _7646) * _7641)) * 2.0)), _7355), mix(dot(_7333 - float3(0.0, 1.0, 1.0), float3(-1.0) + (fract(float3((_7684 + _7686) * _7689, (_7684 + _7689) * _7686, (_7686 + _7689) * _7684)) * 2.0)), dot(_7333 - float3(1.0), float3(-1.0) + (fract(float3((_7727 + _7729) * _7732, (_7727 + _7732) * _7729, (_7729 + _7732) * _7727)) * 2.0)), _7355), _7373), _7341.y);
                    _18591 = _18540 + fast::max(float3(0.0), ((_5235 + _18540) * _7259) * fast::clamp(powr(1.019999980926513671875 - abs(_7410), 5.0), 0.0, 1.0));
                    break;
                } while(false);
                bool _7782 = (_1015._m7 & 112) != int(0u);
                bool _7786 = (_1015._m7 & 8) != int(0u);
                bool _7789 = _1015._m14 != 0;
                float _7927 = 1.0 - fast::clamp(_4782 * 0.001953125, 0.0, 1.0);
                float3 _18593;
                float3 _18594;
                _18594 = _18591;
                _18593 = _18537;
                float3 _19483;
                float3 _19484;
                float _19639;
                float _18722;
                for (int _18592 = 0; _18592 < _343._m27; _18722 = _19639, _18594 = _19484, _18593 = _19483, _18592++)
                {
                    float3 _7811 = fast::normalize(_343._m2 * float4(_343._m29[_18592]._m0.xyz, 0.0)).xyz;
                    float _7815 = dot(_7811, _18524);
                    float _18690;
                    if ((_7782 || _7786) || _7789)
                    {
                        _18690 = abs(_7815);
                    }
                    else
                    {
                        _18690 = fast::max(0.0, _7815);
                    }
                    if (_18690 <= 0.0)
                    {
                        _19639 = _18722;
                        _19484 = _18594;
                        _19483 = _18593;
                        continue;
                    }
                    float _18739;
                    if (_343._m29[_18592]._m5 > 0.0)
                    {
                        float _7971 = mix(1.0, _1610.sample(_1610Smplr, (((_3779._m0.xy + (_343._m41.xy * (_343._m41.z - _3779._m0.z))) - _343._m40.xy) * _343._m40.zw), level(0.0)).x, _343._m29[_18592]._m5 * fast::clamp(1.0 - ((_3779._m0.z - _343._m41.z) * _343._m41.w), 0.0, 1.0));
                        if (_7971 <= 0.0)
                        {
                            _19639 = _18722;
                            _19484 = _18594;
                            _19483 = _18593;
                            continue;
                        }
                        _18739 = _7971;
                    }
                    else
                    {
                        _18739 = 1.0;
                    }
                    float _18717;
                    do
                    {
                        if (_343._m29[_18592]._m3 == 0)
                        {
                            _18717 = 1.0;
                            break;
                        }
                        float2 _8023 = float2(1.0) / float2(int3(_1726.get_width(), _1726.get_height(), _1726.get_array_size()).xy);
                        bool _18709;
                        float _18718;
                        int _18693 = 0;
                        for (;;)
                        {
                            if (_18693 < _343._m29[_18592]._m3)
                            {
                                int _8106 = _18693 / 4;
                                int _8108 = spvSMod(_18693, 4);
                                float4 _8124 = _343._m29[_18592]._m7[_18693] * float4(_3779._m0 + (_5181 * _343._m29[_18592]._m2[_8106][_8108]), 1.0);
                                float _8127 = _8124.x * 0.5;
                                float _8128 = _8127 + 0.5;
                                float _8131 = _8124.y * 0.5;
                                float _8132 = 0.5 - _8131;
                                float _8134 = _8124.z;
                                float3 _8135 = float3(_8128, _8132, _8134);
                                float _8151 = _8023.x * 2.0;
                                float _8152 = fast::min(fast::min(_8128, _8132), fast::min(0.5 - _8127, _8131 + 0.5)) - _8151;
                                if ((isunordered(_8152, 0.0) || _8152 < 0.0))
                                {
                                    _18693++;
                                    continue;
                                }
                                float _8200 = float(_343._m29[_18592]._m4 + _18693);
                                int _18694;
                                float _18695;
                                _18695 = 0.0;
                                _18694 = -1;
                                float _18716;
                                for (; _18694 <= 1; _18695 = _18716, _18694++)
                                {
                                    _18716 = _18695;
                                    for (int _18714 = -1; _18714 <= 1; )
                                    {
                                        float4 _8227 = float4(_8135.xy + (float2(float(_18694), float(_18714)) * _8023), _8200, _8134);
                                        _18716 += _1726.sample_compare(_1726Smplr, _8227.xy, uint(rint(_8227.z)), _8134);
                                        _18714++;
                                        continue;
                                    }
                                }
                                float _8241 = _18695 * 0.111111111938953399658203125;
                                int _8172 = _18693 + 1;
                                bool _8178 = _343._m29[_18592]._m6 > 0.0;
                                float _18696;
                                if ((_8172 == _343._m29[_18592]._m3) && _8178)
                                {
                                    _18696 = mix(1.0, _8241, fast::clamp(_8152 / _343._m29[_18592]._m6, 0.0, 1.0));
                                }
                                else
                                {
                                    _18696 = _8241;
                                }
                                float _8048 = _8152 * 10.0;
                                bool _8050 = _8048 < 1.0;
                                bool _8057;
                                if (_8050)
                                {
                                    _8057 = _8172 < _343._m29[_18592]._m3;
                                }
                                else
                                {
                                    _8057 = _8050;
                                }
                                float _18706;
                                if (_8057)
                                {
                                    float4 _8266 = _343._m29[_18592]._m7[_8172] * float4(_3779._m0 + (_5181 * _343._m29[_18592]._m2[_8172 / 4][spvSMod(_8172, 4)]), 1.0);
                                    float _8269 = _8266.x * 0.5;
                                    float _8270 = _8269 + 0.5;
                                    float _8273 = _8266.y * 0.5;
                                    float _8274 = 0.5 - _8273;
                                    float _8276 = _8266.z;
                                    float3 _8277 = float3(_8270, _8274, _8276);
                                    float _8294 = fast::min(fast::min(_8270, _8274), fast::min(0.5 - _8269, _8273 + 0.5)) - _8151;
                                    float _18707;
                                    if (_8294 >= 0.0)
                                    {
                                        float _8342 = float(_343._m29[_18592]._m4 + _8172);
                                        int _18701;
                                        float _18702;
                                        _18702 = 0.0;
                                        _18701 = -1;
                                        float _18713;
                                        for (; _18701 <= 1; _18702 = _18713, _18701++)
                                        {
                                            _18713 = _18702;
                                            for (int _18711 = -1; _18711 <= 1; )
                                            {
                                                float4 _8369 = float4(_8277.xy + (float2(float(_18701), float(_18711)) * _8023), _8342, _8276);
                                                _18713 += _1726.sample_compare(_1726Smplr, _8369.xy, uint(rint(_8369.z)), _8276);
                                                _18711++;
                                                continue;
                                            }
                                        }
                                        float _8383 = _18702 * 0.111111111938953399658203125;
                                        float _18703;
                                        if (((_18693 + 2) == _343._m29[_18592]._m3) && _8178)
                                        {
                                            _18703 = mix(1.0, _8383, fast::clamp(_8294 / _343._m29[_18592]._m6, 0.0, 1.0));
                                        }
                                        else
                                        {
                                            _18703 = _8383;
                                        }
                                        _18707 = mix(_18703, _18696, _8048);
                                    }
                                    else
                                    {
                                        float _18708;
                                        if (_8178)
                                        {
                                            _18708 = mix(1.0, _18696, _8048);
                                        }
                                        else
                                        {
                                            _18708 = _18696;
                                        }
                                        _18707 = _18708;
                                    }
                                    _18706 = _18707;
                                }
                                else
                                {
                                    _18706 = _18696;
                                }
                                _18718 = _18706;
                                _18709 = true;
                                break;
                            }
                            else
                            {
                                _18718 = _18722;
                                _18709 = false;
                                break;
                            }
                        }
                        if (_18709)
                        {
                            _18717 = _18718;
                            break;
                        }
                        _18717 = 1.0;
                        break;
                    } while(false);
                    float _7857 = _18739 * _18717;
                    if (_7857 <= 0.0)
                    {
                        _19639 = _18717;
                        _19484 = _18594;
                        _19483 = _18593;
                        continue;
                    }
                    bool _7863 = !_7789;
                    bool _7869;
                    if (_7863)
                    {
                        _7869 = _343._m19 != 0;
                    }
                    else
                    {
                        _7869 = _7863;
                    }
                    bool _7875;
                    if (_7869)
                    {
                        _7875 = _4405 != 0.0;
                    }
                    else
                    {
                        _7875 = _7869;
                    }
                    float _18837;
                    if (_7875 && (_7927 > 0.0))
                    {
                        float _18792;
                        do
                        {
                            float3 _8421 = fast::normalize(float3(dot(_7811, _3779._m4), dot(_7811, _3779._m5), dot(_7811, _3779._m3)));
                            float2 _8434 = ((_8421.xy / float2(fast::max(_8421.z, 0.100000001490116119384765625))) * _4405) * _4405;
                            float _8440 = length(_8434) / exp2(_3796.y);
                            float _8542 = fast::clamp((_8440 - 0.5) * 0.666666686534881591796875, 0.0, 1.0);
                            if (_8542 <= 0.0)
                            {
                                _18792 = 1.0;
                                break;
                            }
                            float3 _8549 = float3(_17355, 1.0);
                            float4 _8551 = _992.sample(_992Smplr, _8549.xy, uint(rint(_8549.z)), level(_3796.y));
                            float _8552 = _8551.w;
                            float _8453 = 1.0 - _8552;
                            float _8456 = _8542 * _8453;
                            float _8473 = fast::clamp(ceil(((_8440 * _8456) * 2.0) * _343._m21), 1.0, 16.0 * _343._m21);
                            float3 _8490 = float3((_8434 * _8456) * (float2(1.0) / float2(int3(_992.get_width(), _992.get_height(), _992.get_array_size()).xy)), _8453) / float3(_8473);
                            float _18787;
                            float3 _18790;
                            _18790 = float3(_17355, _8552);
                            _18787 = 0.0;
                            int _18786 = 0;
                            for (;;)
                            {
                                bool _8502 = _18786 < int(_8473);
                                bool _8508;
                                if (_8502)
                                {
                                    _8508 = (_18787 * 32.0) < 1.0;
                                }
                                else
                                {
                                    _8508 = _8502;
                                }
                                if (_8508)
                                {
                                    float3 _8512 = _18790 + _8490;
                                    float3 _8559 = float3(_8512.xy, 1.0);
                                    _18790 = _8512;
                                    _18787 = fast::max(_18787, _992.sample(_992Smplr, _8559.xy, uint(rint(_8559.z)), level(_3796.y)).w - _8512.z);
                                    _18786++;
                                    continue;
                                }
                                else
                                {
                                    break;
                                }
                            }
                            _18792 = fast::clamp(1.0 - (_18787 * 32.0), 0.0, 1.0);
                            break;
                        } while(false);
                        float _7887 = _7857 * mix(1.0, _18792, _7927);
                        if (_7887 <= 0.0)
                        {
                            _19639 = _18717;
                            _19484 = _18594;
                            _19483 = _18593;
                            continue;
                        }
                        _18837 = _7887;
                    }
                    else
                    {
                        _18837 = _7857;
                    }
                    float3 _8582 = (_343._m29[_18592]._m1.xyz * _343._m29[_18592]._m1.w) * _343._m13;
                    float3 _8595 = powr(fast::max(mix(float3(dot(_8582, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _8582, float3(_343._m14)), float3(0.0)), float3(2.2000000476837158203125));
                    _19639 = _18717;
                    _19484 = _18594 + ((_8595 * _18690) * _18837);
                    _19483 = _18593 + (((_8595 * _18837) * _16713.xyz) * powr(fast::max(0.0, dot(fast::normalize(_7811 + _3784), _18524)), _18523.w));
                }
                _18601 = _18593;
                _18596 = _18594;
                _18595 = _5235;
            }
            else
            {
                _18601 = float3(0.0);
                _18596 = float3(0.0);
                _18595 = float3(0.0);
            }
            float3 _18610;
            float3 _18611;
            float3 _18612;
            if (_4784 > 0.0)
            {
                float3 _4822 = float3(_4784);
                bool _8647;
                if (_3718)
                {
                    _8647 = (_1015._m7 & 120) == 0;
                }
                else
                {
                    _8647 = _3718;
                }
                float3 _8650 = fast::normalize(_3779._m1);
                float3 _18598;
                _18598 = float3(0.0);
                float3 _19485;
                for (int _18597 = 0; _18597 < _343._m27; _18598 = _19485, _18597++)
                {
                    float _8663 = dot(_343._m29[_18597]._m0.xyz, _8650);
                    float _18668;
                    if (_8647)
                    {
                        _18668 = fast::max(0.0, _8663);
                    }
                    else
                    {
                        _18668 = abs(_8663);
                    }
                    if (_18668 <= 0.0)
                    {
                        _19485 = _18598;
                        continue;
                    }
                    float _18670;
                    if (_343._m29[_18597]._m5 > 0.0)
                    {
                        _18670 = mix(1.0, _1610.sample(_1610Smplr, (((_3779._m0.xy + (_343._m41.xy * (_343._m41.z - _3779._m0.z))) - _343._m40.xy) * _343._m40.zw), level(0.0)).x, _343._m29[_18597]._m5 * fast::clamp(1.0 - ((_3779._m0.z - _343._m41.z) * _343._m41.w), 0.0, 1.0));
                    }
                    else
                    {
                        _18670 = 1.0;
                    }
                    float _18683;
                    if (_18670 > 0.0)
                    {
                        float _18673;
                        do
                        {
                            int _8779 = _343._m29[_18597]._m3 - 1;
                            if (_8779 < 0)
                            {
                                _18673 = 1.0;
                                break;
                            }
                            float4 _8860 = _343._m29[_18597]._m7[_8779] * float4(_3779._m0 + (_8650 * _343._m29[_18597]._m2[_8779 / 4][spvSMod(_8779, 4)]), 1.0);
                            float _8863 = _8860.x * 0.5;
                            float _8864 = _8863 + 0.5;
                            float _8867 = _8860.y * 0.5;
                            float _8868 = 0.5 - _8867;
                            float _8870 = _8860.z;
                            float _8888 = fast::min(fast::min(_8864, _8868), fast::min(0.5 - _8863, _8867 + 0.5)) - ((float2(1.0) / float2(int3(_1726.get_width(), _1726.get_height(), _1726.get_array_size()).xy)).x * 2.0);
                            if ((isunordered(_8888, 0.0) || _8888 < 0.0))
                            {
                                _18673 = 1.0;
                                break;
                            }
                            float4 _8815 = float4(_8864, _8868, float(_343._m29[_18597]._m4 + _8779), _8870);
                            float _8817 = _1726.sample_compare(_1726Smplr, _8815.xy, uint(rint(_8815.z)), _8870);
                            float _18672;
                            if (_343._m29[_18597]._m6 > 0.0)
                            {
                                _18672 = mix(1.0, _8817, fast::clamp(_8888 / _343._m29[_18597]._m6, 0.0, 1.0));
                            }
                            else
                            {
                                _18672 = _8817;
                            }
                            _18673 = _18672;
                            break;
                        } while(false);
                        _18683 = _18670 * _18673;
                    }
                    else
                    {
                        _18683 = _18670;
                    }
                    float3 _8910 = (_343._m29[_18597]._m1.xyz * _343._m29[_18597]._m1.w) * _343._m13;
                    _19485 = _18598 + ((powr(fast::max(mix(float3(dot(_8910, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _8910, float3(_343._m14)), float3(0.0)), float3(2.2000000476837158203125)) * _18668) * _18683);
                }
                _18612 = mix(_18595, _3779._m9, _4822);
                _18611 = mix(_18596, _3779._m10 + _18598, _4822);
                _18610 = _18601 * (1.0 - _4784);
            }
            else
            {
                _18612 = _18595;
                _18611 = _18596;
                _18610 = _18601;
            }
            float4 _3854 = out.m_3713;
            float3 _8944 = powr(fast::max((powr(fast::max(_3854.xyz, float3(0.0)), float3(2.2000000476837158203125)) * (_18612 + _18611)) + _18610, float3(0.0)), float3(0.4545454680919647216796875));
            out.m_3713.x = _8944.x;
            out.m_3713.y = _8944.y;
            out.m_3713.z = _8944.z;
            float4 _3867 = out.m_3713;
            float _8952 = _343._m6.w * _343._m34;
            float3 _9026 = transpose(float3x3(_343._m2[0].xyz, _343._m2[1].xyz, _343._m2[2].xyz)) * _343._m2[3].xyz;
            float3 _9027 = -_9026;
            float _8979 = _9027.z;
            float _8983 = fast::min(_8979, _3779._m0.z);
            float _8987 = fast::max(_8979, _3779._m0.z);
            float _8990 = _8987 - _8983;
            float _18659;
            if (_8990 > 1.0)
            {
                _18659 = ((fast::min(_8987, _343._m35) - fast::min(_8983, _343._m35)) + (_343._m37 * (exp((-fast::max(fast::max(_8983, _343._m35) - _343._m35, 0.0)) / _343._m37) - exp((-fast::max(fast::max(_8987, _343._m35) - _343._m35, 0.0)) / _343._m37)))) / _8990;
            }
            else
            {
                _18659 = exp((-fast::max((0.5 * (_8983 + _8987)) - _343._m35, 0.0)) / _343._m37);
            }
            float3 _3880 = mix(_3867.xyz, _343._m6.xyz, float3(_8952 * smoothstep(_343._m7.x, fast::max(_343._m7.y, _343._m7.x + 1.0), _3789 * mix(_18659, 1.0, _343._m36))));
            out.m_3713.x = _3880.x;
            out.m_3713.y = _3880.y;
            out.m_3713.z = _3880.z;
            float _18664;
            do
            {
                if (_343._m6.w <= 0.0)
                {
                    _18664 = 0.0;
                    break;
                }
                float _18660;
                do
                {
                    if (_343._m28.y <= 0.0)
                    {
                        _18660 = 0.0;
                        break;
                    }
                    _18660 = smoothstep(_343._m28.x, fast::max(_343._m28.y, _343._m28.x + 1.0), distance(_9027, _3779._m0));
                    break;
                } while(false);
                float _18663;
                do
                {
                    if (_343._m7.w <= 0.0)
                    {
                        _18663 = 0.0;
                        break;
                    }
                    float _18662;
                    _18662 = 0.0;
                    for (int _18661 = 0; _18661 < 16; )
                    {
                        float2 _9194 = mix(_9027.xy, _3779._m0.xy, float2((float(_18661) + 0.5) * 0.0625));
                        float2 _9205 = fast::min(_9194 - _343._m8.xy, _343._m8.zw - _9194);
                        _18662 += (1.0 - smoothstep(0.0, _343._m7.w, fast::min(_9205.x, _9205.y)));
                        _18661++;
                        continue;
                    }
                    _18663 = 1.0 - exp(-(((_18662 * 0.375) * distance(_9027.xy, _3779._m0.xy)) / _343._m7.w));
                    break;
                } while(false);
                _18664 = _343._m6.w * fast::max(_18660, _18663);
                break;
            } while(false);
            if (_18664 > 0.0)
            {
                float4 _3896 = out.m_3713;
                float3 _9245 = fast::normalize(_3779._m0 + _9026);
                float4 _9279 = _915.sample(_915Smplr, float3(-_9245.x, _9245.yz));
                float _9302 = fast::max(dot(_9245, _343._m31.xyz), 0.0);
                float _9306 = 1.0 - abs(_9245.z);
                float _18666;
                do
                {
                    if (_343._m7.z <= 0.0)
                    {
                        _18666 = 0.0;
                        break;
                    }
                    float3 _9361 = fast::normalize(_9245);
                    float _9363 = _9361.z;
                    float _18665;
                    if (_9363 > 0.0)
                    {
                        _18665 = fast::clamp((fast::max(_343._m35 - _8979, 0.0) + (_343._m37 * exp((-fast::max(fast::max(_8979, _343._m35) - _343._m35, 0.0)) / _343._m37))) / (_9363 * _343._m7.y), 0.0, 1.0);
                    }
                    else
                    {
                        _18665 = 1.0;
                    }
                    _18666 = (_8952 * (1.0 - smoothstep(0.0, _343._m7.z, _9363))) * mix(_18665, 1.0, _343._m36);
                    break;
                } while(false);
                float3 _3904 = mix(_3896.xyz, mix((_9279.xyz * _343._m30.xyz) + (_343._m33.xyz * ((((((_9302 * _9302) * _9302) * _9302) * _9306) * _9306) + (0.5 * powr(_9302, 64.0)))), _343._m6.xyz, float3(fast::max(_18666, _343._m6.w * _343._m30.w))), float3(_18664));
                out.m_3713.x = _3904.x;
                out.m_3713.y = _3904.y;
                out.m_3713.z = _3904.z;
            }
        }
        else
        {
            bool _3917 = (_1015._m14 & 6291456) != 0;
            bool _3923;
            if (_3917)
            {
                _3923 = _3027._m2 >= 0;
            }
            else
            {
                _3923 = _3917;
            }
            bool _3931;
            if (_3923)
            {
                _3931 = _3027._m3 != 0;
            }
            else
            {
                _3931 = _3923;
            }
            float2 _17358;
            if (_3923)
            {
                _17358 = gl_FragCoord.xy / float2(_343._m0.zw);
            }
            else
            {
                _17358 = _17355;
            }
            float2 _17365;
            if (_3931)
            {
                float2 _16963 = _17358;
                _16963.x = 1.0 - _17358.x;
                _17365 = _16963;
            }
            else
            {
                _17365 = _17358;
            }
            bool _3963;
            if (_3923)
            {
                _3963 = (_1015._m14 & 16384) == 16384;
            }
            else
            {
                _3963 = _3923;
            }
            float2 _17366;
            if (_3963)
            {
                float3 _3969 = fast::normalize(_3779._m3);
                float3 _9448 = float3(_17355, 1.0);
                float4 _9449 = _992.sample(_992Smplr, _9448.xy, uint(rint(_9448.z)));
                float2 _4001 = (fast::normalize(float3x3(_3779._m4, _3779._m5, _3969) * (((_9449.xyz * 2.0) - float3(1.0)) * float3(_1015._m9, _1015._m9, 1.0))) - _3969).xy * _1015._m23;
                float _4004 = -_4001.y;
                float2 _16966 = _4001;
                _16966.y = _4004;
                float2 _17362;
                if (_3931)
                {
                    _17362 = float2(-_4001.x, _4004);
                }
                else
                {
                    _17362 = _16966;
                }
                _17366 = _17365 + _17362;
            }
            else
            {
                _17366 = _17365;
            }
            float2 _17371;
            if ((_1015._m14 & 32768) == 32768)
            {
                float4 _4047 = _4034.sample(_4034Smplr, (select(_17366, _3779._m6, bool2(_3923)) + float2((float(_343._m11) * _1015._m6.x) * 0.00012500000593718141317367553710938)));
                float2 _4053 = (_4047.xy - float2(0.5)) * _1015._m6.y;
                float2 _17372;
                if (_3923)
                {
                    float2 _4060 = dfdx(_3779._m6);
                    float2 _4064 = dfdy(_3779._m6);
                    float _4067 = _4060.x;
                    float _4069 = _4064.y;
                    float _4072 = _4064.x;
                    float _4074 = _4060.y;
                    float _4076 = (_4067 * _4069) - (_4072 * _4074);
                    float2 _17373;
                    if (abs(_4076) > 9.9999999600419720025001879548654e-13)
                    {
                        float _4087 = _4053.x;
                        float _4092 = _4053.y;
                        float2 _4109 = float2((_4069 * _4087) - (_4072 * _4092), (_4067 * _4092) - (_4074 * _4087)) / float2(_4076);
                        float2 _17369;
                        if (_3931)
                        {
                            float2 _16984 = _4109;
                            _16984.x = -_4109.x;
                            _17369 = _16984;
                        }
                        else
                        {
                            _17369 = _4109;
                        }
                        _17373 = _17366 + (_17369 / float2(_343._m0.zw));
                    }
                    else
                    {
                        _17373 = _17366;
                    }
                    _17372 = _17373;
                }
                else
                {
                    _17372 = _17366 + _4053;
                }
                _17371 = _17372;
            }
            else
            {
                _17371 = _17366;
            }
            float4 _17377;
            if (_3923)
            {
                float3 _4139 = float3(_17371, float(_3027._m2));
                _17377 = float4(_3760.sample(_3760Smplr, _4139.xy, uint(rint(_4139.z))).xyz, 1.0);
            }
            else
            {
                float4 _17378;
                if ((_1015._m14 & 33554432) == 33554432)
                {
                    float3 _9519 = transpose(float3x3(_343._m2[0].xyz, _343._m2[1].xyz, _343._m2[2].xyz)) * _343._m2[3].xyz;
                    float3 _9520 = -_9519;
                    float3 _9475 = fast::normalize(_3779._m0 + _9519);
                    float3 _9480 = faceforward(fast::normalize(_3779._m1), _9475, _3779._m1);
                    float _9485 = fast::clamp(1.0 + dot(_9480, _9475), 0.0, 1.0);
                    float3 _9488 = reflect(_9475, _9480);
                    float4 _9536 = _915.sample(_915Smplr, float3(-_9488.x, _9488.yz));
                    float _9559 = fast::max(dot(_9488, _343._m31.xyz), 0.0);
                    float _9563 = 1.0 - abs(_9488.z);
                    float _17376;
                    do
                    {
                        if (_343._m7.z <= 0.0)
                        {
                            _17376 = 0.0;
                            break;
                        }
                        float3 _9618 = fast::normalize(_9488);
                        float _9620 = _9618.z;
                        float _17375;
                        if (_9620 > 0.0)
                        {
                            float _9624 = _9520.z;
                            _17375 = fast::clamp((fast::max(_343._m35 - _9624, 0.0) + (_343._m37 * exp((-fast::max(fast::max(_9624, _343._m35) - _343._m35, 0.0)) / _343._m37))) / (_9620 * _343._m7.y), 0.0, 1.0);
                        }
                        else
                        {
                            _17375 = 1.0;
                        }
                        _17376 = ((_343._m6.w * _343._m34) * (1.0 - smoothstep(0.0, _343._m7.z, _9620))) * mix(_17375, 1.0, _343._m36);
                        break;
                    } while(false);
                    float3 _9547 = mix((_9536.xyz * _343._m30.xyz) + (_343._m33.xyz * ((((((_9559 * _9559) * _9559) * _9559) * _9563) * _9563) + (0.5 * powr(_9559, 64.0)))), _343._m6.xyz, float3(fast::max(_17376, _343._m6.w * _343._m30.w)));
                    _17378 = float4(_9547, mix(0.07999999821186065673828125, 1.0, (((_9485 * _9485) * _9485) * _9485) * _9485));
                }
                else
                {
                    float4 _17374;
                    do
                    {
                        if ((_1015._m14 & 2048) == 2048)
                        {
                            _17374 = mix(_1148.sample(_1148Smplr, _17371), _1152.sample(_1152Smplr, _17371), float4(_1015._m21));
                            break;
                        }
                        _17374 = _1148.sample(_1148Smplr, _17371);
                        break;
                    } while(false);
                    _17378 = _17374;
                }
                _17377 = _17378;
            }
            float4 _4172 = _17377 * _3779._m8;
            float4 _17381;
            if (_343._m26 == 2)
            {
                float3 _17379;
                do
                {
                    int3 _9782 = clamp(int3(floor(((_3779._m0 - _343._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_343._m5._m3.xyz) - int3(1));
                    int _9809 = (((((_9782.z * int(_343._m5._m3.y)) + _9782.y) * int(_343._m5._m3.x)) + _9782.x) * 2) + 1;
                    if (_1343._m0[_9809] < 3)
                    {
                        _17379 = float3(0.0, 0.20000000298023223876953125, 1.0);
                        break;
                    }
                    else
                    {
                        if (_1343._m0[_9809] < 6)
                        {
                            _17379 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                            break;
                        }
                        else
                        {
                            if (_1343._m0[_9809] < 9)
                            {
                                _17379 = float3(1.0, 0.60000002384185791015625, 0.0);
                                break;
                            }
                        }
                    }
                    _17379 = float3(1.0, 0.100000001490116119384765625, 0.0);
                    break;
                } while(false);
                float3 _9731 = _17379 * (0.5 + dot(_4172.xyz, float3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625)));
                float4 _16996 = _4172;
                _16996.x = _9731.x;
                _16996.y = _9731.y;
                _16996.z = _9731.z;
                _17381 = _16996;
            }
            else
            {
                _17381 = _4172;
            }
            out.m_3713 = _17381;
            if ((_1015._m14 & 65536) == 65536)
            {
                float _9828 = _3789 - _343._m17;
                float _9830 = fast::clamp(_9828 * 0.0078125, 0.0, 1.0);
                float3 _17760;
                float3 _17761;
                float3 _17766;
                if (_9830 < 1.0)
                {
                    float4 _17688;
                    float3 _17689;
                    if ((_1015._m14 & 131072) == 131072)
                    {
                        _17689 = fast::normalize(_3779._m3);
                        _17688 = float4(_17381.xyz, powr(1.0 + _1015._m11, 4.0));
                    }
                    else
                    {
                        float3 _9962 = float3(_17355, 1.0);
                        float3 _9973 = float3(_1015._m9, _1015._m9, 1.0);
                        float3 _9997 = float3(_17355, 2.0);
                        float4 _9998 = _992.sample(_992Smplr, _9997.xy, uint(rint(_9997.z)));
                        float2 _10030;
                        _10030.x = _992.calculate_clamped_lod(_992Smplr, _17355);
                        _10030.y = _992.calculate_unclamped_lod(_992Smplr, _17355);
                        float _10052 = powr(1.0 + (_1015._m11 * _9998.w), 4.0);
                        _17689 = fast::normalize(float3x3(_3779._m4, _3779._m5, _3779._m3) * (((_992.sample(_992Smplr, _9962.xy, uint(rint(_9962.z))).xyz * 2.0) - float3(1.0)) * _9973));
                        _17688 = float4(_9998.xyz * _1015._m10, _10052 * fast::min(1.0 / (1.0 + (_10052 * ((1.0 / fast::clamp(length(((_992.sample(_992Smplr, _9962.xy, uint(rint(_9962.z)), level(0.0)).xyz * 2.0) - float3(1.0)) * _9973), 0.0, 1.0)) - 1.0))), 1.0 / (1.0 + (_10052 * ((1.0 / fast::clamp(length(((_992.sample(_992Smplr, _9962.xy, uint(rint(_9962.z)), level(fast::max(1.0, _10030.x))).xyz * 2.0) - float3(1.0)) * _9973), 0.0, 1.0)) - 1.0)))));
                    }
                    float3 _10104 = powr(fast::max(_17688.xyz, float3(0.0)), float3(2.2000000476837158203125));
                    float4 _17011;
                    _17011.x = _10104.x;
                    _17011.y = _10104.y;
                    _17011.z = _10104.z;
                    float _10112 = fract(sin(dot(_3779._m0, float3(12.98980045318603515625, 78.233001708984375, 45.16400146484375))) * 43758.546875) * 6.28318500518798828125;
                    float _9842 = sin(_10112);
                    float _9844 = cos(_10112);
                    float3 _10227 = fast::normalize(_3779._m1);
                    float _10248 = 0.5 * _10227.z;
                    float4 _10286 = _1432.sample(_1432Smplr, _3779._m7);
                    float4 _10293 = _1432.sample(_1432Smplr, _3779._m7);
                    float _10258 = fast::max(0.25, _10286.y) * (1.0 - (_10293.x * _343._m16));
                    float3 _17691;
                    _17691 = float3(0.0);
                    for (int _17690 = 0; _17690 < _343._m27; )
                    {
                        float3 _10346 = (_343._m29[_17690]._m1.xyz * _343._m29[_17690]._m1.w) * _343._m13;
                        _17691 += (powr(fast::max(mix(float3(dot(_10346, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _10346, float3(_343._m14)), float3(0.0)), float3(2.2000000476837158203125)) * fast::max(_343._m29[_17690]._m0.z, 0.0));
                        _17690++;
                        continue;
                    }
                    float3 _10281 = (powr(fast::max((powr(float3(2.0) + _915.sample(_915Smplr, _10227, level(6.0)).xyz, float3(2.0)) * float3(_343._m12)) * _10258, float3(0.0)), float3(2.2000000476837158203125)) * mix(0.5, 1.0, 0.5 + _10248)) + (((_17691 * float3(0.1500000059604644775390625, 0.1599999964237213134765625, 0.0900000035762786865234375)) * powr(fast::max(float3(_10258), float3(0.0)), float3(2.2000000476837158203125))) * (0.5 - _10248));
                    float3 _17703;
                    float3 _17706;
                    if (_343._m23 == 0)
                    {
                        int3 _10387 = clamp(int3(floor(((_3779._m0 - _343._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_343._m5._m3.xyz) - int3(1));
                        int _10408 = ((((_10387.z * int(_343._m5._m3.y)) + _10387.y) * int(_343._m5._m3.x)) + _10387.x) * 2;
                        int _10414 = _10408 + 1;
                        float3 _17704;
                        float3 _17707;
                        _17707 = float3(0.0);
                        _17704 = float3(0.0);
                        float3 _18449;
                        float3 _18450;
                        for (int _17692 = 0; _17692 < _1343._m0[_10414]; _17707 = _18450, _17704 = _18449, _17692++)
                        {
                            int _10157 = _1343._m0[_10408] + _17692;
                            do
                            {
                                float3 _10454 = _2990._m1[_1360._m0[_10157]]._m0.xyz - _3779._m0;
                                float _10463 = fast::clamp(1.0 - (length(_10454) / _2990._m1[_1360._m0[_10157]]._m0.w), 0.0, 1.0);
                                if (_10463 <= 0.0)
                                {
                                    _18450 = _17707;
                                    _18449 = _17704;
                                    break;
                                }
                                float3 _10477 = fast::normalize(_343._m2 * float4(_10454, 0.0)).xyz;
                                bool _10488 = _1015._m14 != 0;
                                float _10492 = dot(_10477, _17689);
                                float _18265;
                                if ((((_1015._m7 & 112) != int(0u)) || ((_1015._m7 & 8) != int(0u))) || _10488)
                                {
                                    _18265 = abs(_10492);
                                }
                                else
                                {
                                    _18265 = fast::max(0.0, _10492);
                                }
                                if ((_10463 * _18265) <= 0.0)
                                {
                                    _18450 = _17707;
                                    _18449 = _17704;
                                    break;
                                }
                                float3 _10584 = (_2990._m1[_1360._m0[_10157]]._m1.xyz * _2990._m1[_1360._m0[_10157]]._m1.w) * _343._m13;
                                float3 _10597 = powr(fast::max(mix(float3(dot(_10584, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _10584, float3(_343._m14)) * _10463, float3(0.0)), float3(2.2000000476837158203125));
                                float _18323;
                                do
                                {
                                    if (_2990._m1[_1360._m0[_10157]]._m2.x < 0.0)
                                    {
                                        _18323 = 1.0;
                                        break;
                                    }
                                    float2 _10660 = float2(int2(_2168.get_width(), _2168.get_height()));
                                    float2 _10667 = _2990._m1[_1360._m0[_10157]]._m2 / _10660;
                                    float3 _10677 = _3779._m0 - _2990._m1[_1360._m0[_10157]]._m0.xyz;
                                    float _10689 = ((_2990._m1[_1360._m0[_10157]]._m0.w * 3.0) * (length(_10677) / _2990._m1[_1360._m0[_10157]]._m0.w)) * 0.004999999888241291046142578125;
                                    float3 _10711 = (_3779._m0 + ((_3779._m1 * _10689) * (1.0 - fast::max(dot(_3779._m1, fast::normalize(-_10677)), 0.0)))) - _2990._m1[_1360._m0[_10157]]._m0.xyz;
                                    float _10717 = length(_10711) / _2990._m1[_1360._m0[_10157]]._m0.w;
                                    float3 _10848 = abs(_10711);
                                    float _10850 = _10848.x;
                                    float _10852 = _10848.y;
                                    bool _10853 = _10850 >= _10852;
                                    bool _10861;
                                    if (_10853)
                                    {
                                        _10861 = _10850 >= _10848.z;
                                    }
                                    else
                                    {
                                        _10861 = _10853;
                                    }
                                    int _18268;
                                    if (_10861)
                                    {
                                        _18268 = (_10711.x > 0.0) ? 0 : 1;
                                    }
                                    else
                                    {
                                        bool _10887 = _10852 >= _10850;
                                        bool _10895;
                                        if (_10887)
                                        {
                                            _10895 = _10852 >= _10848.z;
                                        }
                                        else
                                        {
                                            _10895 = _10887;
                                        }
                                        int _18270;
                                        if (_10895)
                                        {
                                            _18270 = (_10711.y > 0.0) ? 2 : 3;
                                        }
                                        else
                                        {
                                            _18270 = (_10711.z > 0.0) ? 4 : 5;
                                        }
                                        _18268 = _18270;
                                    }
                                    float3 _18273;
                                    float3 _18278;
                                    if (_18268 == 0)
                                    {
                                        _18278 = float3(0.0, -1.0, 0.0);
                                        _18273 = float3(0.0, 0.0, -1.0);
                                    }
                                    else
                                    {
                                        float3 _18274;
                                        float3 _18279;
                                        if (_18268 == 1)
                                        {
                                            _18279 = float3(0.0, -1.0, 0.0);
                                            _18274 = float3(0.0, 0.0, 1.0);
                                        }
                                        else
                                        {
                                            float3 _18275;
                                            float3 _18280;
                                            if (_18268 == 2)
                                            {
                                                _18280 = float3(0.0, 0.0, 1.0);
                                                _18275 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                bool _10959 = _18268 == 3;
                                                float3 _18276;
                                                if (_10959)
                                                {
                                                    _18276 = float3(1.0, 0.0, 0.0);
                                                }
                                                else
                                                {
                                                    _18276 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_18268 == 4));
                                                }
                                                _18280 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_10959));
                                                _18275 = _18276;
                                            }
                                            _18279 = _18280;
                                            _18274 = _18275;
                                        }
                                        _18278 = _18279;
                                        _18273 = _18274;
                                    }
                                    float2 _10729 = float2(0.5) / _10660;
                                    float2 _10732 = _10667 + _10729;
                                    float2 _10738 = (_10667 + float2(0.03125)) - _10729;
                                    float _10745 = _10463 * fast::clamp(1.0 - (_3789 * 0.00048828125), 0.0, 1.0);
                                    int _18283;
                                    if (_10745 > 0.300000011920928955078125)
                                    {
                                        _18283 = 1;
                                    }
                                    else
                                    {
                                        _18283 = (_10745 > 0.100000001490116119384765625) ? 2 : 4;
                                    }
                                    int _10758 = max(1, (_343._m18 / _18283));
                                    float _18285;
                                    _18285 = 0.0;
                                    float _10832;
                                    for (int _18284 = 0; _18284 < _10758; _18285 = _10832, _18284++)
                                    {
                                        float3 _10804 = _10711 + (((_18273 * ((_9844 * _2435[_18284].x) - (_9842 * _2435[_18284].y))) - (_18278 * ((_9842 * _2435[_18284].x) + (_9844 * _2435[_18284].y)))) * _10689);
                                        float3 _10976 = abs(_10804);
                                        float _10978 = _10976.x;
                                        float _10980 = _10976.y;
                                        bool _10981 = _10978 >= _10980;
                                        bool _10989;
                                        if (_10981)
                                        {
                                            _10989 = _10978 >= _10976.z;
                                        }
                                        else
                                        {
                                            _10989 = _10981;
                                        }
                                        float _18286;
                                        float _18291;
                                        float _18296;
                                        int _18301;
                                        if (_10989)
                                        {
                                            bool _10995 = _10804.x > 0.0;
                                            float _18287;
                                            if (_10995)
                                            {
                                                _18287 = -_10804.z;
                                            }
                                            else
                                            {
                                                _18287 = _10804.z;
                                            }
                                            _18301 = _10995 ? 0 : 1;
                                            _18296 = _10978;
                                            _18291 = -_10804.y;
                                            _18286 = _18287;
                                        }
                                        else
                                        {
                                            bool _11015 = _10980 >= _10978;
                                            bool _11023;
                                            if (_11015)
                                            {
                                                _11023 = _10980 >= _10976.z;
                                            }
                                            else
                                            {
                                                _11023 = _11015;
                                            }
                                            float _18288;
                                            float _18293;
                                            float _18298;
                                            int _18303;
                                            if (_11023)
                                            {
                                                bool _11029 = _10804.y > 0.0;
                                                float _18294;
                                                if (_11029)
                                                {
                                                    _18294 = _10804.z;
                                                }
                                                else
                                                {
                                                    _18294 = -_10804.z;
                                                }
                                                _18303 = _11029 ? 2 : 3;
                                                _18298 = _10980;
                                                _18293 = _18294;
                                                _18288 = _10804.x;
                                            }
                                            else
                                            {
                                                bool _11047 = _10804.z > 0.0;
                                                float _18290;
                                                if (_11047)
                                                {
                                                    _18290 = _10804.x;
                                                }
                                                else
                                                {
                                                    _18290 = -_10804.x;
                                                }
                                                _18303 = _11047 ? 4 : 5;
                                                _18298 = _10976.z;
                                                _18293 = -_10804.y;
                                                _18288 = _18290;
                                            }
                                            _18301 = _18303;
                                            _18296 = _18298;
                                            _18291 = _18293;
                                            _18286 = _18288;
                                        }
                                        float2 _11072 = (float2(_18286, _18291) / float2(2.0 * _18296)) + float2(0.5);
                                        _11072.y = 1.0 - _11072.y;
                                        float3 _10828 = float3(fast::clamp(_10667 + (_11072 * float2(0.03125)), _10732, _10738), _10717);
                                        float _18306;
                                        do
                                        {
                                            if (_18301 == 0)
                                            {
                                                _18306 = _2168.sample_compare(_2168Smplr, _10828.xy, _10717);
                                                break;
                                            }
                                            else
                                            {
                                                if (_18301 == 1)
                                                {
                                                    _18306 = _2179.sample_compare(_2179Smplr, _10828.xy, _10717);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_18301 == 2)
                                                    {
                                                        _18306 = _2190.sample_compare(_2190Smplr, _10828.xy, _10717);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_18301 == 3)
                                                        {
                                                            _18306 = _2201.sample_compare(_2201Smplr, _10828.xy, _10717);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            if (_18301 == 4)
                                                            {
                                                                _18306 = _2212.sample_compare(_2212Smplr, _10828.xy, _10717);
                                                                break;
                                                            }
                                                            else
                                                            {
                                                                _18306 = _2219.sample_compare(_2219Smplr, _10828.xy, _10717);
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
                                        _10832 = _18285 + _18306;
                                    }
                                    _18323 = _18285 / float(_10758);
                                    break;
                                } while(false);
                                if (_18323 <= 0.0)
                                {
                                    _18450 = _17707;
                                    _18449 = _17704;
                                    break;
                                }
                                bool _10525 = !_10488;
                                bool _10531;
                                if (_10525)
                                {
                                    _10531 = _343._m19 != 0;
                                }
                                else
                                {
                                    _10531 = _10525;
                                }
                                float _18436;
                                if (_10531)
                                {
                                    float _18403;
                                    do
                                    {
                                        float3 _11166 = fast::normalize(float3(dot(_10477, _3779._m4), dot(_10477, _3779._m5), dot(_10477, _3779._m3)));
                                        float2 _11179 = ((_11166.xy / float2(fast::max(_11166.z, 0.100000001490116119384765625))) * _4405) * _4405;
                                        float _11185 = length(_11179) / exp2(_3796.y);
                                        float _11287 = fast::clamp((_11185 - 0.5) * 0.666666686534881591796875, 0.0, 1.0);
                                        if (_11287 <= 0.0)
                                        {
                                            _18403 = 1.0;
                                            break;
                                        }
                                        float3 _11294 = float3(_17355, 1.0);
                                        float4 _11296 = _992.sample(_992Smplr, _11294.xy, uint(rint(_11294.z)), level(_3796.y));
                                        float _11297 = _11296.w;
                                        float _11198 = 1.0 - _11297;
                                        float _11201 = _11287 * _11198;
                                        float _11218 = fast::clamp(ceil(((_11185 * _11201) * 2.0) * _343._m21), 1.0, 16.0 * _343._m21);
                                        float3 _11235 = float3((_11179 * _11201) * (float2(1.0) / float2(int3(_992.get_width(), _992.get_height(), _992.get_array_size()).xy)), _11198) / float3(_11218);
                                        float _18398;
                                        float3 _18401;
                                        _18401 = float3(_17355, _11297);
                                        _18398 = 0.0;
                                        int _18397 = 0;
                                        for (;;)
                                        {
                                            bool _11247 = _18397 < int(_11218);
                                            bool _11253;
                                            if (_11247)
                                            {
                                                _11253 = (_18398 * 32.0) < 1.0;
                                            }
                                            else
                                            {
                                                _11253 = _11247;
                                            }
                                            if (_11253)
                                            {
                                                float3 _11257 = _18401 + _11235;
                                                float3 _11304 = float3(_11257.xy, 1.0);
                                                _18401 = _11257;
                                                _18398 = fast::max(_18398, _992.sample(_992Smplr, _11304.xy, uint(rint(_11304.z)), level(_3796.y)).w - _11257.z);
                                                _18397++;
                                                continue;
                                            }
                                            else
                                            {
                                                break;
                                            }
                                        }
                                        _18403 = fast::clamp(1.0 - (_18398 * 32.0), 0.0, 1.0);
                                        break;
                                    } while(false);
                                    float _10538 = _18323 * _18403;
                                    if (_10538 <= 0.0)
                                    {
                                        _18450 = _17707;
                                        _18449 = _17704;
                                        break;
                                    }
                                    _18436 = _10538;
                                }
                                else
                                {
                                    _18436 = _18323;
                                }
                                _18450 = _17707 + ((_10597 * _18265) * _18436);
                                _18449 = _17704 + (((_10597 * _18436) * _17011.xyz) * powr(fast::max(0.0, dot(fast::normalize(_10477 + _3784), _17689)), _17688.w));
                                break;
                            } while(false);
                        }
                        _17706 = _17707;
                        _17703 = _17704;
                    }
                    else
                    {
                        _17706 = float3(0.0);
                        _17703 = float3(0.0);
                    }
                    float3 _17702;
                    float3 _17705;
                    _17705 = _17706;
                    _17702 = _17703;
                    spvUnsafeArray<uint4, 4> _10125;
                    float3 _19289;
                    float3 _19290;
                    for (int _17693 = 0; _17693 < _3020._m0; _17705 = _19290, _17702 = _19289, _17693++)
                    {
                        _10125[0] = _3027._m1[0u];
                        _10125[1] = _3027._m1[1u];
                        _10125[2] = _3027._m1[2u];
                        _10125[3] = _3027._m1[3u];
                        if ((_10125[_17693 >> 7][(_17693 >> 5) & 3] & (1u << uint(_17693 & 31))) != 0u)
                        {
                            float3 _18232;
                            float3 _18233;
                            do
                            {
                                float3 _11380 = _3020._m1[_17693]._m0.xyz - _3779._m0;
                                float _11389 = fast::clamp(1.0 - (length(_11380) / _3020._m1[_17693]._m0.w), 0.0, 1.0);
                                if (_11389 <= 0.0)
                                {
                                    _18233 = _17705;
                                    _18232 = _17702;
                                    break;
                                }
                                float3 _11403 = fast::normalize(_343._m2 * float4(_11380, 0.0)).xyz;
                                bool _11414 = _1015._m14 != 0;
                                float _11418 = dot(_11403, _17689);
                                float _18048;
                                if ((((_1015._m7 & 112) != int(0u)) || ((_1015._m7 & 8) != int(0u))) || _11414)
                                {
                                    _18048 = abs(_11418);
                                }
                                else
                                {
                                    _18048 = fast::max(0.0, _11418);
                                }
                                if ((_11389 * _18048) <= 0.0)
                                {
                                    _18233 = _17705;
                                    _18232 = _17702;
                                    break;
                                }
                                float3 _11510 = (_3020._m1[_17693]._m1.xyz * _3020._m1[_17693]._m1.w) * _343._m13;
                                float3 _11523 = powr(fast::max(mix(float3(dot(_11510, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _11510, float3(_343._m14)) * _11389, float3(0.0)), float3(2.2000000476837158203125));
                                float _18106;
                                do
                                {
                                    if (_3020._m1[_17693]._m2.x < 0.0)
                                    {
                                        _18106 = 1.0;
                                        break;
                                    }
                                    float2 _11586 = float2(int2(_2168.get_width(), _2168.get_height()));
                                    float2 _11593 = _3020._m1[_17693]._m2 / _11586;
                                    float3 _11603 = _3779._m0 - _3020._m1[_17693]._m0.xyz;
                                    float _11615 = ((_3020._m1[_17693]._m0.w * 3.0) * (length(_11603) / _3020._m1[_17693]._m0.w)) * 0.004999999888241291046142578125;
                                    float3 _11637 = (_3779._m0 + ((_3779._m1 * _11615) * (1.0 - fast::max(dot(_3779._m1, fast::normalize(-_11603)), 0.0)))) - _3020._m1[_17693]._m0.xyz;
                                    float _11643 = length(_11637) / _3020._m1[_17693]._m0.w;
                                    float3 _11774 = abs(_11637);
                                    float _11776 = _11774.x;
                                    float _11778 = _11774.y;
                                    bool _11779 = _11776 >= _11778;
                                    bool _11787;
                                    if (_11779)
                                    {
                                        _11787 = _11776 >= _11774.z;
                                    }
                                    else
                                    {
                                        _11787 = _11779;
                                    }
                                    int _18051;
                                    if (_11787)
                                    {
                                        _18051 = (_11637.x > 0.0) ? 0 : 1;
                                    }
                                    else
                                    {
                                        bool _11813 = _11778 >= _11776;
                                        bool _11821;
                                        if (_11813)
                                        {
                                            _11821 = _11778 >= _11774.z;
                                        }
                                        else
                                        {
                                            _11821 = _11813;
                                        }
                                        int _18053;
                                        if (_11821)
                                        {
                                            _18053 = (_11637.y > 0.0) ? 2 : 3;
                                        }
                                        else
                                        {
                                            _18053 = (_11637.z > 0.0) ? 4 : 5;
                                        }
                                        _18051 = _18053;
                                    }
                                    float3 _18056;
                                    float3 _18061;
                                    if (_18051 == 0)
                                    {
                                        _18061 = float3(0.0, -1.0, 0.0);
                                        _18056 = float3(0.0, 0.0, -1.0);
                                    }
                                    else
                                    {
                                        float3 _18057;
                                        float3 _18062;
                                        if (_18051 == 1)
                                        {
                                            _18062 = float3(0.0, -1.0, 0.0);
                                            _18057 = float3(0.0, 0.0, 1.0);
                                        }
                                        else
                                        {
                                            float3 _18058;
                                            float3 _18063;
                                            if (_18051 == 2)
                                            {
                                                _18063 = float3(0.0, 0.0, 1.0);
                                                _18058 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                bool _11885 = _18051 == 3;
                                                float3 _18059;
                                                if (_11885)
                                                {
                                                    _18059 = float3(1.0, 0.0, 0.0);
                                                }
                                                else
                                                {
                                                    _18059 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_18051 == 4));
                                                }
                                                _18063 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_11885));
                                                _18058 = _18059;
                                            }
                                            _18062 = _18063;
                                            _18057 = _18058;
                                        }
                                        _18061 = _18062;
                                        _18056 = _18057;
                                    }
                                    float2 _11655 = float2(0.5) / _11586;
                                    float2 _11658 = _11593 + _11655;
                                    float2 _11664 = (_11593 + float2(0.03125)) - _11655;
                                    float _11671 = _11389 * fast::clamp(1.0 - (_3789 * 0.00048828125), 0.0, 1.0);
                                    int _18066;
                                    if (_11671 > 0.300000011920928955078125)
                                    {
                                        _18066 = 1;
                                    }
                                    else
                                    {
                                        _18066 = (_11671 > 0.100000001490116119384765625) ? 2 : 4;
                                    }
                                    int _11684 = max(1, (_343._m18 / _18066));
                                    float _18068;
                                    _18068 = 0.0;
                                    float _11758;
                                    for (int _18067 = 0; _18067 < _11684; _18068 = _11758, _18067++)
                                    {
                                        float3 _11730 = _11637 + (((_18056 * ((_9844 * _2435[_18067].x) - (_9842 * _2435[_18067].y))) - (_18061 * ((_9842 * _2435[_18067].x) + (_9844 * _2435[_18067].y)))) * _11615);
                                        float3 _11902 = abs(_11730);
                                        float _11904 = _11902.x;
                                        float _11906 = _11902.y;
                                        bool _11907 = _11904 >= _11906;
                                        bool _11915;
                                        if (_11907)
                                        {
                                            _11915 = _11904 >= _11902.z;
                                        }
                                        else
                                        {
                                            _11915 = _11907;
                                        }
                                        float _18069;
                                        float _18074;
                                        float _18079;
                                        int _18084;
                                        if (_11915)
                                        {
                                            bool _11921 = _11730.x > 0.0;
                                            float _18070;
                                            if (_11921)
                                            {
                                                _18070 = -_11730.z;
                                            }
                                            else
                                            {
                                                _18070 = _11730.z;
                                            }
                                            _18084 = _11921 ? 0 : 1;
                                            _18079 = _11904;
                                            _18074 = -_11730.y;
                                            _18069 = _18070;
                                        }
                                        else
                                        {
                                            bool _11941 = _11906 >= _11904;
                                            bool _11949;
                                            if (_11941)
                                            {
                                                _11949 = _11906 >= _11902.z;
                                            }
                                            else
                                            {
                                                _11949 = _11941;
                                            }
                                            float _18071;
                                            float _18076;
                                            float _18081;
                                            int _18086;
                                            if (_11949)
                                            {
                                                bool _11955 = _11730.y > 0.0;
                                                float _18077;
                                                if (_11955)
                                                {
                                                    _18077 = _11730.z;
                                                }
                                                else
                                                {
                                                    _18077 = -_11730.z;
                                                }
                                                _18086 = _11955 ? 2 : 3;
                                                _18081 = _11906;
                                                _18076 = _18077;
                                                _18071 = _11730.x;
                                            }
                                            else
                                            {
                                                bool _11973 = _11730.z > 0.0;
                                                float _18073;
                                                if (_11973)
                                                {
                                                    _18073 = _11730.x;
                                                }
                                                else
                                                {
                                                    _18073 = -_11730.x;
                                                }
                                                _18086 = _11973 ? 4 : 5;
                                                _18081 = _11902.z;
                                                _18076 = -_11730.y;
                                                _18071 = _18073;
                                            }
                                            _18084 = _18086;
                                            _18079 = _18081;
                                            _18074 = _18076;
                                            _18069 = _18071;
                                        }
                                        float2 _11998 = (float2(_18069, _18074) / float2(2.0 * _18079)) + float2(0.5);
                                        _11998.y = 1.0 - _11998.y;
                                        float3 _11754 = float3(fast::clamp(_11593 + (_11998 * float2(0.03125)), _11658, _11664), _11643);
                                        float _18089;
                                        do
                                        {
                                            if (_18084 == 0)
                                            {
                                                _18089 = _2168.sample_compare(_2168Smplr, _11754.xy, _11643);
                                                break;
                                            }
                                            else
                                            {
                                                if (_18084 == 1)
                                                {
                                                    _18089 = _2179.sample_compare(_2179Smplr, _11754.xy, _11643);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_18084 == 2)
                                                    {
                                                        _18089 = _2190.sample_compare(_2190Smplr, _11754.xy, _11643);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_18084 == 3)
                                                        {
                                                            _18089 = _2201.sample_compare(_2201Smplr, _11754.xy, _11643);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            if (_18084 == 4)
                                                            {
                                                                _18089 = _2212.sample_compare(_2212Smplr, _11754.xy, _11643);
                                                                break;
                                                            }
                                                            else
                                                            {
                                                                _18089 = _2219.sample_compare(_2219Smplr, _11754.xy, _11643);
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
                                        _11758 = _18068 + _18089;
                                    }
                                    _18106 = _18068 / float(_11684);
                                    break;
                                } while(false);
                                if (_18106 <= 0.0)
                                {
                                    _18233 = _17705;
                                    _18232 = _17702;
                                    break;
                                }
                                bool _11451 = !_11414;
                                bool _11457;
                                if (_11451)
                                {
                                    _11457 = _343._m19 != 0;
                                }
                                else
                                {
                                    _11457 = _11451;
                                }
                                float _18219;
                                if (_11457)
                                {
                                    float _18186;
                                    do
                                    {
                                        float3 _12092 = fast::normalize(float3(dot(_11403, _3779._m4), dot(_11403, _3779._m5), dot(_11403, _3779._m3)));
                                        float2 _12105 = ((_12092.xy / float2(fast::max(_12092.z, 0.100000001490116119384765625))) * _4405) * _4405;
                                        float _12111 = length(_12105) / exp2(_3796.y);
                                        float _12213 = fast::clamp((_12111 - 0.5) * 0.666666686534881591796875, 0.0, 1.0);
                                        if (_12213 <= 0.0)
                                        {
                                            _18186 = 1.0;
                                            break;
                                        }
                                        float3 _12220 = float3(_17355, 1.0);
                                        float4 _12222 = _992.sample(_992Smplr, _12220.xy, uint(rint(_12220.z)), level(_3796.y));
                                        float _12223 = _12222.w;
                                        float _12124 = 1.0 - _12223;
                                        float _12127 = _12213 * _12124;
                                        float _12144 = fast::clamp(ceil(((_12111 * _12127) * 2.0) * _343._m21), 1.0, 16.0 * _343._m21);
                                        float3 _12161 = float3((_12105 * _12127) * (float2(1.0) / float2(int3(_992.get_width(), _992.get_height(), _992.get_array_size()).xy)), _12124) / float3(_12144);
                                        float _18181;
                                        float3 _18184;
                                        _18184 = float3(_17355, _12223);
                                        _18181 = 0.0;
                                        int _18180 = 0;
                                        for (;;)
                                        {
                                            bool _12173 = _18180 < int(_12144);
                                            bool _12179;
                                            if (_12173)
                                            {
                                                _12179 = (_18181 * 32.0) < 1.0;
                                            }
                                            else
                                            {
                                                _12179 = _12173;
                                            }
                                            if (_12179)
                                            {
                                                float3 _12183 = _18184 + _12161;
                                                float3 _12230 = float3(_12183.xy, 1.0);
                                                _18184 = _12183;
                                                _18181 = fast::max(_18181, _992.sample(_992Smplr, _12230.xy, uint(rint(_12230.z)), level(_3796.y)).w - _12183.z);
                                                _18180++;
                                                continue;
                                            }
                                            else
                                            {
                                                break;
                                            }
                                        }
                                        _18186 = fast::clamp(1.0 - (_18181 * 32.0), 0.0, 1.0);
                                        break;
                                    } while(false);
                                    float _11464 = _18106 * _18186;
                                    if (_11464 <= 0.0)
                                    {
                                        _18233 = _17705;
                                        _18232 = _17702;
                                        break;
                                    }
                                    _18219 = _11464;
                                }
                                else
                                {
                                    _18219 = _18106;
                                }
                                _18233 = _17705 + ((_11523 * _18048) * _18219);
                                _18232 = _17702 + (((_11523 * _18219) * _17011.xyz) * powr(fast::max(0.0, dot(fast::normalize(_11403 + _3784), _17689)), _17688.w));
                                break;
                            } while(false);
                            _19290 = _18233;
                            _19289 = _18232;
                        }
                        else
                        {
                            _19290 = _17705;
                            _19289 = _17702;
                        }
                    }
                    float3 _17756;
                    do
                    {
                        float4 _12353 = _1417.sample(_1417Smplr, _3779._m7);
                        float3 _12361 = ((_12353.xyz * 2.0) - float3(1.0)) * _343._m15;
                        float _12279 = length(_12361);
                        if (_12279 == 0.0)
                        {
                            _17756 = _17705;
                            break;
                        }
                        float _12305 = _12279 * ((dot(_3779._m3, fast::normalize(float3x3(_343._m2[0].xyz, _343._m2[1].xyz, _343._m2[2].xyz) * _12361)) < (-0.25)) ? 0.25 : 1.0);
                        if (_12305 == 0.0)
                        {
                            _17756 = _17705;
                            break;
                        }
                        float3 _12321 = (_3779._m0 * 0.0500000007450580596923828125) + float3(float(_343._m11) * 0.0005000000237487256526947021484375);
                        float3 _12376 = floor(_12321);
                        float3 _12379 = _12321 - _12376;
                        float3 _12387 = (_12379 * _12379) * (float3(3.0) - (_12379 * 2.0));
                        float3 _12461 = fract(_12376 * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _12470 = _12461 + float3(dot(_12461, _12461.yxz + float3(19.1900005340576171875)));
                        float _12472 = _12470.x;
                        float _12474 = _12470.y;
                        float _12477 = _12470.z;
                        float3 _12504 = fract((_12376 + float3(1.0, 0.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _12513 = _12504 + float3(dot(_12504, _12504.yxz + float3(19.1900005340576171875)));
                        float _12515 = _12513.x;
                        float _12517 = _12513.y;
                        float _12520 = _12513.z;
                        float _12401 = _12387.x;
                        float3 _12547 = fract((_12376 + float3(0.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _12556 = _12547 + float3(dot(_12547, _12547.yxz + float3(19.1900005340576171875)));
                        float _12558 = _12556.x;
                        float _12560 = _12556.y;
                        float _12563 = _12556.z;
                        float3 _12590 = fract((_12376 + float3(1.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _12599 = _12590 + float3(dot(_12590, _12590.yxz + float3(19.1900005340576171875)));
                        float _12601 = _12599.x;
                        float _12603 = _12599.y;
                        float _12606 = _12599.z;
                        float _12419 = _12387.z;
                        float3 _12633 = fract((_12376 + float3(0.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _12642 = _12633 + float3(dot(_12633, _12633.yxz + float3(19.1900005340576171875)));
                        float _12644 = _12642.x;
                        float _12646 = _12642.y;
                        float _12649 = _12642.z;
                        float3 _12676 = fract((_12376 + float3(1.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _12685 = _12676 + float3(dot(_12676, _12676.yxz + float3(19.1900005340576171875)));
                        float _12687 = _12685.x;
                        float _12689 = _12685.y;
                        float _12692 = _12685.z;
                        float3 _12719 = fract((_12376 + float3(0.0, 1.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _12728 = _12719 + float3(dot(_12719, _12719.yxz + float3(19.1900005340576171875)));
                        float _12730 = _12728.x;
                        float _12732 = _12728.y;
                        float _12735 = _12728.z;
                        float3 _12762 = fract((_12376 + float3(1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _12771 = _12762 + float3(dot(_12762, _12762.yxz + float3(19.1900005340576171875)));
                        float _12773 = _12771.x;
                        float _12775 = _12771.y;
                        float _12778 = _12771.z;
                        float _12456 = mix(mix(mix(dot(_12379, float3(-1.0) + (fract(float3((_12472 + _12474) * _12477, (_12472 + _12477) * _12474, (_12474 + _12477) * _12472)) * 2.0)), dot(_12379 - float3(1.0, 0.0, 0.0), float3(-1.0) + (fract(float3((_12515 + _12517) * _12520, (_12515 + _12520) * _12517, (_12517 + _12520) * _12515)) * 2.0)), _12401), mix(dot(_12379 - float3(0.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_12558 + _12560) * _12563, (_12558 + _12563) * _12560, (_12560 + _12563) * _12558)) * 2.0)), dot(_12379 - float3(1.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_12601 + _12603) * _12606, (_12601 + _12606) * _12603, (_12603 + _12606) * _12601)) * 2.0)), _12401), _12419), mix(mix(dot(_12379 - float3(0.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_12644 + _12646) * _12649, (_12644 + _12649) * _12646, (_12646 + _12649) * _12644)) * 2.0)), dot(_12379 - float3(1.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_12687 + _12689) * _12692, (_12687 + _12692) * _12689, (_12689 + _12692) * _12687)) * 2.0)), _12401), mix(dot(_12379 - float3(0.0, 1.0, 1.0), float3(-1.0) + (fract(float3((_12730 + _12732) * _12735, (_12730 + _12735) * _12732, (_12732 + _12735) * _12730)) * 2.0)), dot(_12379 - float3(1.0), float3(-1.0) + (fract(float3((_12773 + _12775) * _12778, (_12773 + _12778) * _12775, (_12775 + _12778) * _12773)) * 2.0)), _12401), _12419), _12387.y);
                        _17756 = _17705 + fast::max(float3(0.0), ((_10281 + _17705) * _12305) * fast::clamp(powr(1.019999980926513671875 - abs(_12456), 5.0), 0.0, 1.0));
                        break;
                    } while(false);
                    bool _12828 = (_1015._m7 & 112) != int(0u);
                    bool _12832 = (_1015._m7 & 8) != int(0u);
                    bool _12835 = _1015._m14 != 0;
                    float _12973 = 1.0 - fast::clamp(_9828 * 0.001953125, 0.0, 1.0);
                    float3 _17758;
                    float3 _17759;
                    _17759 = _17756;
                    _17758 = _17702;
                    float3 _19303;
                    float3 _19304;
                    float _19459;
                    float _17906;
                    for (int _17757 = 0; _17757 < _343._m27; _17906 = _19459, _17759 = _19304, _17758 = _19303, _17757++)
                    {
                        float3 _12857 = fast::normalize(_343._m2 * float4(_343._m29[_17757]._m0.xyz, 0.0)).xyz;
                        float _12861 = dot(_12857, _17689);
                        float _17874;
                        if ((_12828 || _12832) || _12835)
                        {
                            _17874 = abs(_12861);
                        }
                        else
                        {
                            _17874 = fast::max(0.0, _12861);
                        }
                        if (_17874 <= 0.0)
                        {
                            _19459 = _17906;
                            _19304 = _17759;
                            _19303 = _17758;
                            continue;
                        }
                        float _17940;
                        if (_343._m29[_17757]._m5 > 0.0)
                        {
                            float _13017 = mix(1.0, _1610.sample(_1610Smplr, (((_3779._m0.xy + (_343._m41.xy * (_343._m41.z - _3779._m0.z))) - _343._m40.xy) * _343._m40.zw), level(0.0)).x, _343._m29[_17757]._m5 * fast::clamp(1.0 - ((_3779._m0.z - _343._m41.z) * _343._m41.w), 0.0, 1.0));
                            if (_13017 <= 0.0)
                            {
                                _19459 = _17906;
                                _19304 = _17759;
                                _19303 = _17758;
                                continue;
                            }
                            _17940 = _13017;
                        }
                        else
                        {
                            _17940 = 1.0;
                        }
                        float _17901;
                        do
                        {
                            if (_343._m29[_17757]._m3 == 0)
                            {
                                _17901 = 1.0;
                                break;
                            }
                            float2 _13069 = float2(1.0) / float2(int3(_1726.get_width(), _1726.get_height(), _1726.get_array_size()).xy);
                            bool _17893;
                            float _17902;
                            int _17877 = 0;
                            for (;;)
                            {
                                if (_17877 < _343._m29[_17757]._m3)
                                {
                                    int _13152 = _17877 / 4;
                                    int _13154 = spvSMod(_17877, 4);
                                    float4 _13170 = _343._m29[_17757]._m7[_17877] * float4(_3779._m0 + (_10227 * _343._m29[_17757]._m2[_13152][_13154]), 1.0);
                                    float _13173 = _13170.x * 0.5;
                                    float _13174 = _13173 + 0.5;
                                    float _13177 = _13170.y * 0.5;
                                    float _13178 = 0.5 - _13177;
                                    float _13180 = _13170.z;
                                    float3 _13181 = float3(_13174, _13178, _13180);
                                    float _13197 = _13069.x * 2.0;
                                    float _13198 = fast::min(fast::min(_13174, _13178), fast::min(0.5 - _13173, _13177 + 0.5)) - _13197;
                                    if ((isunordered(_13198, 0.0) || _13198 < 0.0))
                                    {
                                        _17877++;
                                        continue;
                                    }
                                    float _13246 = float(_343._m29[_17757]._m4 + _17877);
                                    int _17878;
                                    float _17879;
                                    _17879 = 0.0;
                                    _17878 = -1;
                                    float _17900;
                                    for (; _17878 <= 1; _17879 = _17900, _17878++)
                                    {
                                        _17900 = _17879;
                                        for (int _17898 = -1; _17898 <= 1; )
                                        {
                                            float4 _13273 = float4(_13181.xy + (float2(float(_17878), float(_17898)) * _13069), _13246, _13180);
                                            _17900 += _1726.sample_compare(_1726Smplr, _13273.xy, uint(rint(_13273.z)), _13180);
                                            _17898++;
                                            continue;
                                        }
                                    }
                                    float _13287 = _17879 * 0.111111111938953399658203125;
                                    int _13218 = _17877 + 1;
                                    bool _13224 = _343._m29[_17757]._m6 > 0.0;
                                    float _17880;
                                    if ((_13218 == _343._m29[_17757]._m3) && _13224)
                                    {
                                        _17880 = mix(1.0, _13287, fast::clamp(_13198 / _343._m29[_17757]._m6, 0.0, 1.0));
                                    }
                                    else
                                    {
                                        _17880 = _13287;
                                    }
                                    float _13094 = _13198 * 10.0;
                                    bool _13096 = _13094 < 1.0;
                                    bool _13103;
                                    if (_13096)
                                    {
                                        _13103 = _13218 < _343._m29[_17757]._m3;
                                    }
                                    else
                                    {
                                        _13103 = _13096;
                                    }
                                    float _17890;
                                    if (_13103)
                                    {
                                        float4 _13312 = _343._m29[_17757]._m7[_13218] * float4(_3779._m0 + (_10227 * _343._m29[_17757]._m2[_13218 / 4][spvSMod(_13218, 4)]), 1.0);
                                        float _13315 = _13312.x * 0.5;
                                        float _13316 = _13315 + 0.5;
                                        float _13319 = _13312.y * 0.5;
                                        float _13320 = 0.5 - _13319;
                                        float _13322 = _13312.z;
                                        float3 _13323 = float3(_13316, _13320, _13322);
                                        float _13340 = fast::min(fast::min(_13316, _13320), fast::min(0.5 - _13315, _13319 + 0.5)) - _13197;
                                        float _17891;
                                        if (_13340 >= 0.0)
                                        {
                                            float _13388 = float(_343._m29[_17757]._m4 + _13218);
                                            int _17885;
                                            float _17886;
                                            _17886 = 0.0;
                                            _17885 = -1;
                                            float _17897;
                                            for (; _17885 <= 1; _17886 = _17897, _17885++)
                                            {
                                                _17897 = _17886;
                                                for (int _17895 = -1; _17895 <= 1; )
                                                {
                                                    float4 _13415 = float4(_13323.xy + (float2(float(_17885), float(_17895)) * _13069), _13388, _13322);
                                                    _17897 += _1726.sample_compare(_1726Smplr, _13415.xy, uint(rint(_13415.z)), _13322);
                                                    _17895++;
                                                    continue;
                                                }
                                            }
                                            float _13429 = _17886 * 0.111111111938953399658203125;
                                            float _17887;
                                            if (((_17877 + 2) == _343._m29[_17757]._m3) && _13224)
                                            {
                                                _17887 = mix(1.0, _13429, fast::clamp(_13340 / _343._m29[_17757]._m6, 0.0, 1.0));
                                            }
                                            else
                                            {
                                                _17887 = _13429;
                                            }
                                            _17891 = mix(_17887, _17880, _13094);
                                        }
                                        else
                                        {
                                            float _17892;
                                            if (_13224)
                                            {
                                                _17892 = mix(1.0, _17880, _13094);
                                            }
                                            else
                                            {
                                                _17892 = _17880;
                                            }
                                            _17891 = _17892;
                                        }
                                        _17890 = _17891;
                                    }
                                    else
                                    {
                                        _17890 = _17880;
                                    }
                                    _17902 = _17890;
                                    _17893 = true;
                                    break;
                                }
                                else
                                {
                                    _17902 = _17906;
                                    _17893 = false;
                                    break;
                                }
                            }
                            if (_17893)
                            {
                                _17901 = _17902;
                                break;
                            }
                            _17901 = 1.0;
                            break;
                        } while(false);
                        float _12903 = _17940 * _17901;
                        if (_12903 <= 0.0)
                        {
                            _19459 = _17901;
                            _19304 = _17759;
                            _19303 = _17758;
                            continue;
                        }
                        bool _12909 = !_12835;
                        bool _12915;
                        if (_12909)
                        {
                            _12915 = _343._m19 != 0;
                        }
                        else
                        {
                            _12915 = _12909;
                        }
                        bool _12921;
                        if (_12915)
                        {
                            _12921 = _4405 != 0.0;
                        }
                        else
                        {
                            _12921 = _12915;
                        }
                        float _18038;
                        if (_12921 && (_12973 > 0.0))
                        {
                            float _17993;
                            do
                            {
                                float3 _13467 = fast::normalize(float3(dot(_12857, _3779._m4), dot(_12857, _3779._m5), dot(_12857, _3779._m3)));
                                float2 _13480 = ((_13467.xy / float2(fast::max(_13467.z, 0.100000001490116119384765625))) * _4405) * _4405;
                                float _13486 = length(_13480) / exp2(_3796.y);
                                float _13588 = fast::clamp((_13486 - 0.5) * 0.666666686534881591796875, 0.0, 1.0);
                                if (_13588 <= 0.0)
                                {
                                    _17993 = 1.0;
                                    break;
                                }
                                float3 _13595 = float3(_17355, 1.0);
                                float4 _13597 = _992.sample(_992Smplr, _13595.xy, uint(rint(_13595.z)), level(_3796.y));
                                float _13598 = _13597.w;
                                float _13499 = 1.0 - _13598;
                                float _13502 = _13588 * _13499;
                                float _13519 = fast::clamp(ceil(((_13486 * _13502) * 2.0) * _343._m21), 1.0, 16.0 * _343._m21);
                                float3 _13536 = float3((_13480 * _13502) * (float2(1.0) / float2(int3(_992.get_width(), _992.get_height(), _992.get_array_size()).xy)), _13499) / float3(_13519);
                                float _17988;
                                float3 _17991;
                                _17991 = float3(_17355, _13598);
                                _17988 = 0.0;
                                int _17987 = 0;
                                for (;;)
                                {
                                    bool _13548 = _17987 < int(_13519);
                                    bool _13554;
                                    if (_13548)
                                    {
                                        _13554 = (_17988 * 32.0) < 1.0;
                                    }
                                    else
                                    {
                                        _13554 = _13548;
                                    }
                                    if (_13554)
                                    {
                                        float3 _13558 = _17991 + _13536;
                                        float3 _13605 = float3(_13558.xy, 1.0);
                                        _17991 = _13558;
                                        _17988 = fast::max(_17988, _992.sample(_992Smplr, _13605.xy, uint(rint(_13605.z)), level(_3796.y)).w - _13558.z);
                                        _17987++;
                                        continue;
                                    }
                                    else
                                    {
                                        break;
                                    }
                                }
                                _17993 = fast::clamp(1.0 - (_17988 * 32.0), 0.0, 1.0);
                                break;
                            } while(false);
                            float _12933 = _12903 * mix(1.0, _17993, _12973);
                            if (_12933 <= 0.0)
                            {
                                _19459 = _17901;
                                _19304 = _17759;
                                _19303 = _17758;
                                continue;
                            }
                            _18038 = _12933;
                        }
                        else
                        {
                            _18038 = _12903;
                        }
                        float3 _13628 = (_343._m29[_17757]._m1.xyz * _343._m29[_17757]._m1.w) * _343._m13;
                        float3 _13641 = powr(fast::max(mix(float3(dot(_13628, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _13628, float3(_343._m14)), float3(0.0)), float3(2.2000000476837158203125));
                        _19459 = _17901;
                        _19304 = _17759 + ((_13641 * _17874) * _18038);
                        _19303 = _17758 + (((_13641 * _18038) * _17011.xyz) * powr(fast::max(0.0, dot(fast::normalize(_12857 + _3784), _17689)), _17688.w));
                    }
                    _17766 = _17758;
                    _17761 = _17759;
                    _17760 = _10281;
                }
                else
                {
                    _17766 = float3(0.0);
                    _17761 = float3(0.0);
                    _17760 = float3(0.0);
                }
                float3 _17775;
                float3 _17776;
                float3 _17777;
                if (_9830 > 0.0)
                {
                    float3 _9868 = float3(_9830);
                    bool _13693;
                    if (_3718)
                    {
                        _13693 = (_1015._m7 & 120) == 0;
                    }
                    else
                    {
                        _13693 = _3718;
                    }
                    float3 _13696 = fast::normalize(_3779._m1);
                    float3 _17763;
                    _17763 = float3(0.0);
                    float3 _19305;
                    for (int _17762 = 0; _17762 < _343._m27; _17763 = _19305, _17762++)
                    {
                        float _13709 = dot(_343._m29[_17762]._m0.xyz, _13696);
                        float _17852;
                        if (_13693)
                        {
                            _17852 = fast::max(0.0, _13709);
                        }
                        else
                        {
                            _17852 = abs(_13709);
                        }
                        if (_17852 <= 0.0)
                        {
                            _19305 = _17763;
                            continue;
                        }
                        float _17854;
                        if (_343._m29[_17762]._m5 > 0.0)
                        {
                            _17854 = mix(1.0, _1610.sample(_1610Smplr, (((_3779._m0.xy + (_343._m41.xy * (_343._m41.z - _3779._m0.z))) - _343._m40.xy) * _343._m40.zw), level(0.0)).x, _343._m29[_17762]._m5 * fast::clamp(1.0 - ((_3779._m0.z - _343._m41.z) * _343._m41.w), 0.0, 1.0));
                        }
                        else
                        {
                            _17854 = 1.0;
                        }
                        float _17867;
                        if (_17854 > 0.0)
                        {
                            float _17857;
                            do
                            {
                                int _13825 = _343._m29[_17762]._m3 - 1;
                                if (_13825 < 0)
                                {
                                    _17857 = 1.0;
                                    break;
                                }
                                float4 _13906 = _343._m29[_17762]._m7[_13825] * float4(_3779._m0 + (_13696 * _343._m29[_17762]._m2[_13825 / 4][spvSMod(_13825, 4)]), 1.0);
                                float _13909 = _13906.x * 0.5;
                                float _13910 = _13909 + 0.5;
                                float _13913 = _13906.y * 0.5;
                                float _13914 = 0.5 - _13913;
                                float _13916 = _13906.z;
                                float _13934 = fast::min(fast::min(_13910, _13914), fast::min(0.5 - _13909, _13913 + 0.5)) - ((float2(1.0) / float2(int3(_1726.get_width(), _1726.get_height(), _1726.get_array_size()).xy)).x * 2.0);
                                if ((isunordered(_13934, 0.0) || _13934 < 0.0))
                                {
                                    _17857 = 1.0;
                                    break;
                                }
                                float4 _13861 = float4(_13910, _13914, float(_343._m29[_17762]._m4 + _13825), _13916);
                                float _13863 = _1726.sample_compare(_1726Smplr, _13861.xy, uint(rint(_13861.z)), _13916);
                                float _17856;
                                if (_343._m29[_17762]._m6 > 0.0)
                                {
                                    _17856 = mix(1.0, _13863, fast::clamp(_13934 / _343._m29[_17762]._m6, 0.0, 1.0));
                                }
                                else
                                {
                                    _17856 = _13863;
                                }
                                _17857 = _17856;
                                break;
                            } while(false);
                            _17867 = _17854 * _17857;
                        }
                        else
                        {
                            _17867 = _17854;
                        }
                        float3 _13956 = (_343._m29[_17762]._m1.xyz * _343._m29[_17762]._m1.w) * _343._m13;
                        _19305 = _17763 + ((powr(fast::max(mix(float3(dot(_13956, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _13956, float3(_343._m14)), float3(0.0)), float3(2.2000000476837158203125)) * _17852) * _17867);
                    }
                    _17777 = mix(_17760, _3779._m9, _9868);
                    _17776 = mix(_17761, _3779._m10 + _17763, _9868);
                    _17775 = _17766 * (1.0 - _9830);
                }
                else
                {
                    _17777 = _17760;
                    _17776 = _17761;
                    _17775 = _17766;
                }
                float4 _4224 = out.m_3713;
                float3 _13990 = powr(fast::max((powr(fast::max(_4224.xyz, float3(0.0)), float3(2.2000000476837158203125)) * mix(float3(1.0), _17777 + _17776, float3(_1015._m19))) + (_17775 * _1015._m19), float3(0.0)), float3(0.4545454680919647216796875));
                out.m_3713.x = _13990.x;
                out.m_3713.y = _13990.y;
                out.m_3713.z = _13990.z;
            }
            if ((_1015._m14 & 262144) == 262144)
            {
                float4 _4249 = out.m_3713;
                float3 _4251 = _4249.xyz + (_17381.xyz * _1015._m20);
                out.m_3713.x = _4251.x;
                out.m_3713.y = _4251.y;
                out.m_3713.z = _4251.z;
            }
            float4 _4259 = out.m_3713;
            float4 _17850;
            do
            {
                float _14123 = _343._m6.w * _343._m34;
                float3 _14197 = transpose(float3x3(_343._m2[0].xyz, _343._m2[1].xyz, _343._m2[2].xyz)) * _343._m2[3].xyz;
                float3 _14198 = -_14197;
                float _14150 = _14198.z;
                float _14154 = fast::min(_14150, _3779._m0.z);
                float _14158 = fast::max(_14150, _3779._m0.z);
                float _14161 = _14158 - _14154;
                float _17827;
                if (_14161 > 1.0)
                {
                    _17827 = ((fast::min(_14158, _343._m35) - fast::min(_14154, _343._m35)) + (_343._m37 * (exp((-fast::max(fast::max(_14154, _343._m35) - _343._m35, 0.0)) / _343._m37) - exp((-fast::max(fast::max(_14158, _343._m35) - _343._m35, 0.0)) / _343._m37)))) / _14161;
                }
                else
                {
                    _17827 = exp((-fast::max((0.5 * (_14154 + _14158)) - _343._m35, 0.0)) / _343._m37);
                }
                float _14137 = _14123 * smoothstep(_343._m7.x, fast::max(_343._m7.y, _343._m7.x + 1.0), _3789 * mix(_17827, 1.0, _343._m36));
                float _17832;
                do
                {
                    if (_343._m6.w <= 0.0)
                    {
                        _17832 = 0.0;
                        break;
                    }
                    float _17828;
                    do
                    {
                        if (_343._m28.y <= 0.0)
                        {
                            _17828 = 0.0;
                            break;
                        }
                        _17828 = smoothstep(_343._m28.x, fast::max(_343._m28.y, _343._m28.x + 1.0), distance(_14198, _3779._m0));
                        break;
                    } while(false);
                    float _17831;
                    do
                    {
                        if (_343._m7.w <= 0.0)
                        {
                            _17831 = 0.0;
                            break;
                        }
                        float _17830;
                        _17830 = 0.0;
                        for (int _17829 = 0; _17829 < 16; )
                        {
                            float2 _14365 = mix(_14198.xy, _3779._m0.xy, float2((float(_17829) + 0.5) * 0.0625));
                            float2 _14376 = fast::min(_14365 - _343._m8.xy, _343._m8.zw - _14365);
                            _17830 += (1.0 - smoothstep(0.0, _343._m7.w, fast::min(_14376.x, _14376.y)));
                            _17829++;
                            continue;
                        }
                        _17831 = 1.0 - exp(-(((_17830 * 0.375) * distance(_14198.xy, _3779._m0.xy)) / _343._m7.w));
                        break;
                    } while(false);
                    _17832 = _343._m6.w * fast::max(_17828, _17831);
                    break;
                } while(false);
                float _17839;
                if ((_1015._m14 & 16777216) == 16777216)
                {
                    _17839 = 1.0 - smoothstep(_1015._m24, _1015._m25, _3789);
                }
                else
                {
                    _17839 = 1.0;
                }
                if ((_1015._m14 & 67108864) == 67108864)
                {
                    float3 _14032 = mix(_4259.xyz, _343._m6.xyz, float3(_14137));
                    float4 _17253;
                    _17253.x = _14032.x;
                    _17253.y = _14032.y;
                    _17253.z = _14032.z;
                    float3 _14416 = fast::normalize(_3779._m0 + _14197);
                    float4 _14450 = _915.sample(_915Smplr, float3(-_14416.x, _14416.yz));
                    float _14473 = fast::max(dot(_14416, _343._m31.xyz), 0.0);
                    float _14477 = 1.0 - abs(_14416.z);
                    float _17845;
                    do
                    {
                        if (_343._m7.z <= 0.0)
                        {
                            _17845 = 0.0;
                            break;
                        }
                        float3 _14532 = fast::normalize(_14416);
                        float _14534 = _14532.z;
                        float _17844;
                        if (_14534 > 0.0)
                        {
                            _17844 = fast::clamp((fast::max(_343._m35 - _14150, 0.0) + (_343._m37 * exp((-fast::max(fast::max(_14150, _343._m35) - _343._m35, 0.0)) / _343._m37))) / (_14534 * _343._m7.y), 0.0, 1.0);
                        }
                        else
                        {
                            _17844 = 1.0;
                        }
                        _17845 = (_14123 * (1.0 - smoothstep(0.0, _343._m7.z, _14534))) * mix(_17844, 1.0, _343._m36);
                        break;
                    } while(false);
                    _17850 = float4(mix(_17253.xyz, mix((_14450.xyz * _343._m30.xyz) + (_343._m33.xyz * ((((((_14473 * _14473) * _14473) * _14473) * _14477) * _14477) + (0.5 * powr(_14473, 64.0)))), _343._m6.xyz, float3(fast::max(_17845, _343._m6.w * _343._m30.w))), float3(_17832)), _4259.w * _17839);
                    break;
                }
                float4 _17851;
                if (_1015._m26 < 0.0)
                {
                    if (_17839 < 0.5)
                    {
                        discard_fragment();
                    }
                    float3 _14073 = mix(_4259.xyz, _343._m6.xyz, float3(_14137));
                    float4 _17275 = _4259;
                    _17275.x = _14073.x;
                    _17275.y = _14073.y;
                    _17275.z = _14073.z;
                    float3 _14617 = fast::normalize(_3779._m0 + _14197);
                    float4 _14651 = _915.sample(_915Smplr, float3(-_14617.x, _14617.yz));
                    float _14674 = fast::max(dot(_14617, _343._m31.xyz), 0.0);
                    float _14678 = 1.0 - abs(_14617.z);
                    float _17841;
                    do
                    {
                        if (_343._m7.z <= 0.0)
                        {
                            _17841 = 0.0;
                            break;
                        }
                        float3 _14733 = fast::normalize(_14617);
                        float _14735 = _14733.z;
                        float _17840;
                        if (_14735 > 0.0)
                        {
                            _17840 = fast::clamp((fast::max(_343._m35 - _14150, 0.0) + (_343._m37 * exp((-fast::max(fast::max(_14150, _343._m35) - _343._m35, 0.0)) / _343._m37))) / (_14735 * _343._m7.y), 0.0, 1.0);
                        }
                        else
                        {
                            _17840 = 1.0;
                        }
                        _17841 = (_14123 * (1.0 - smoothstep(0.0, _343._m7.z, _14735))) * mix(_17840, 1.0, _343._m36);
                        break;
                    } while(false);
                    float3 _14086 = mix(_17275.xyz, mix((_14651.xyz * _343._m30.xyz) + (_343._m33.xyz * ((((((_14674 * _14674) * _14674) * _14674) * _14678) * _14678) + (0.5 * powr(_14674, 64.0)))), _343._m6.xyz, float3(fast::max(_17841, _343._m6.w * _343._m30.w))), float3(_17832));
                    float4 _17288 = _17275;
                    _17288.x = _14086.x;
                    _17288.y = _14086.y;
                    _17288.z = _14086.z;
                    _17851 = _17288;
                }
                else
                {
                    _17851 = mix(float4(_1015._m26, _1015._m26, _1015._m26, _1015._m27), _4259, float4(((1.0 - _14137) * (1.0 - _17832)) * _17839));
                }
                _17850 = _17851;
                break;
            } while(false);
            out.m_3713 = _17850;
        }
        if (_343._m26 == 1)
        {
            float3 _18667;
            do
            {
                int3 _14862 = clamp(int3(floor(((_3779._m0 - _343._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_343._m5._m3.xyz) - int3(1));
                int _14889 = (((((_14862.z * int(_343._m5._m3.y)) + _14862.y) * int(_343._m5._m3.x)) + _14862.x) * 2) + 1;
                if (_1343._m0[_14889] < 3)
                {
                    _18667 = float3(0.0, 0.20000000298023223876953125, 1.0);
                    break;
                }
                else
                {
                    if (_1343._m0[_14889] < 6)
                    {
                        _18667 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                        break;
                    }
                    else
                    {
                        if (_1343._m0[_14889] < 9)
                        {
                            _18667 = float3(1.0, 0.60000002384185791015625, 0.0);
                            break;
                        }
                    }
                }
                _18667 = float3(1.0, 0.100000001490116119384765625, 0.0);
                break;
            } while(false);
            out.m_3713.x = _18667.x;
            out.m_3713.y = _18667.y;
            out.m_3713.z = _18667.z;
        }
        break;
    } while(false);
    return out;
}


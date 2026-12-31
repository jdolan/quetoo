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

struct _1337
{
    int _m0[1];
};

struct _1354
{
    int _m0[1];
};

struct _2982
{
    float4 _m0;
    float4 _m1;
    float2 _m2;
};

struct _2984
{
    int _m0;
    _2982 _m1[1];
};

struct _3014
{
    int _m0;
    _2982 _m1[1];
};

struct _3021
{
    float4x4 _m0;
    uint4 _m1[4];
    int _m2;
    int _m3;
};

constant float _17296 = {};
constant float4 _19746 = {};

constant spvUnsafeArray<float2, 16> _2431 = spvUnsafeArray<float2, 16>({ float2(0.2770744860172271728515625, 0.69514548778533935546875), float2(-0.59327852725982666015625, -0.1203283965587615966796875), float2(0.449474990367889404296875, 0.246909797191619873046875), float2(-0.1460638940334320068359375, -0.5679666996002197265625), float2(0.64004981517791748046875, -0.407194793224334716796875), float2(-0.3631913959980010986328125, 0.79357779026031494140625), float2(0.124885700643062591552734375, -0.897523820400238037109375), float2(-0.7720317840576171875, 0.443845808506011962890625), float2(0.88518059253692626953125, 0.1653372943401336669921875), float2(-0.52380120754241943359375, -0.726029574871063232421875), float2(0.3642682135105133056640625, 0.596805393695831298828125), float2(-0.833170115947723388671875, -0.33283460140228271484375), float2(0.552725970745086669921875, -0.698580920696258544921875), float2(-0.24071229994297027587890625, 0.3153156936168670654296875), float2(0.72694051265716552734375, -0.14306400716304779052734375), float2(-0.64446747303009033203125, 0.64446747303009033203125) });

struct main0_out
{
    float4 m_3709 [[color(0)]];
    float m_3697 [[color(1)]];
};

struct main0_in
{
    float3 m_3775_m0 [[user(locn0)]];
    float3 m_3775_m1 [[user(locn1)]];
    float3 m_3775_m2 [[user(locn2)]];
    float3 m_3775_m3 [[user(locn3)]];
    float3 m_3775_m4 [[user(locn4)]];
    float3 m_3775_m5 [[user(locn5)]];
    float2 m_3775_m6 [[user(locn6)]];
    float3 m_3775_m7 [[user(locn7)]];
    float4 m_3775_m8 [[user(locn8)]];
    float3 m_3775_m9 [[user(locn9)]];
    float3 m_3775_m10 [[user(locn10)]];
    float m_3775_m11 [[user(locn11)]];
};

fragment main0_out main0(main0_in in [[stage_in]], constant _341& _343 [[buffer(0)]], constant _3021& _3023 [[buffer(1)]], constant _1014& _1016 [[buffer(2)]], const device _2984& _2986 [[buffer(3)]], const device _3014& _3016 [[buffer(4)]], const device _1337& _1339 [[buffer(5)]], const device _1354& _1356 [[buffer(6)]], texture2d_array<float> _992 [[texture(0)]], depth2d<float> _2164 [[texture(1)]], depth2d<float> _2175 [[texture(2)]], depth2d<float> _2186 [[texture(3)]], depth2d<float> _2197 [[texture(4)]], depth2d<float> _2208 [[texture(5)]], depth2d<float> _2215 [[texture(6)]], texture3d<float> _1413 [[texture(7)]], texture3d<float> _1428 [[texture(8)]], texturecube<float> _915 [[texture(9)]], texture2d<float> _1149 [[texture(10)]], texture2d<float> _1153 [[texture(11)]], texture2d<float> _4032 [[texture(12)]], texture2d_array<float> _3756 [[texture(13)]], depth2d_array<float> _1722 [[texture(14)]], texture2d<float> _1606 [[texture(15)]], sampler _992Smplr [[sampler(0)]], sampler _2164Smplr [[sampler(1)]], sampler _2175Smplr [[sampler(2)]], sampler _2186Smplr [[sampler(3)]], sampler _2197Smplr [[sampler(4)]], sampler _2208Smplr [[sampler(5)]], sampler _2215Smplr [[sampler(6)]], sampler _1413Smplr [[sampler(7)]], sampler _1428Smplr [[sampler(8)]], sampler _915Smplr [[sampler(9)]], sampler _1149Smplr [[sampler(10)]], sampler _1153Smplr [[sampler(11)]], sampler _4032Smplr [[sampler(12)]], sampler _3756Smplr [[sampler(13)]], sampler _1722Smplr [[sampler(14)]], sampler _1606Smplr [[sampler(15)]], float4 gl_FragCoord [[position]])
{
    main0_out out = {};
    _268 _3775 = {};
    _3775._m0 = in.m_3775_m0;
    _3775._m1 = in.m_3775_m1;
    _3775._m2 = in.m_3775_m2;
    _3775._m3 = in.m_3775_m3;
    _3775._m4 = in.m_3775_m4;
    _3775._m5 = in.m_3775_m5;
    _3775._m6 = in.m_3775_m6;
    _3775._m7 = in.m_3775_m7;
    _3775._m8 = in.m_3775_m8;
    _3775._m9 = in.m_3775_m9;
    _3775._m10 = in.m_3775_m10;
    _3775._m11 = in.m_3775_m11;
    do
    {
        out.m_3697 = gl_FragCoord.z;
        if (_343._m25 != 0)
        {
            out.m_3709 = float4(1.0);
            break;
        }
        bool _3714 = _1016._m14 == 0;
        bool _3722;
        if (_3714)
        {
            _3722 = (_1016._m7 & 24576) != 0;
        }
        else
        {
            _3722 = _3714;
        }
        bool _3729;
        if (_3722)
        {
            _3729 = (_1016._m7 & 112) == 0;
        }
        else
        {
            _3729 = _3722;
        }
        bool _3735;
        if (_3729)
        {
            _3735 = _3023._m2 >= 0;
        }
        else
        {
            _3735 = _3729;
        }
        if (_3735)
        {
            float2 _3746 = gl_FragCoord.xy / float2(_343._m0.zw);
            float2 _19273;
            if (_3023._m3 != 0)
            {
                float2 _16685 = _3746;
                _16685.x = 1.0 - _3746.x;
                _19273 = _16685;
            }
            else
            {
                _19273 = _3746;
            }
            float3 _3764 = float3(_19273, float(_3023._m2));
            out.m_3709 = float4(_3756.sample(_3756Smplr, _3764.xy, uint(rint(_3764.z))).xyz, 1.0);
            break;
        }
        float _4403;
        float3 _3780 = fast::normalize(-_3775._m2);
        float _3785 = length(_3775._m2);
        float2 _3792;
        _3792.x = _992.calculate_clamped_lod(_992Smplr, _3775._m6);
        _3792.y = _992.calculate_unclamped_lod(_992Smplr, _3775._m6);
        float2 _17348;
        do
        {
            _4403 = _1016._m12;
            if (_4403 == 0.0)
            {
                _17348 = _3775._m6;
                break;
            }
            float _4602 = 1.0 - fast::clamp((_3785 - _343._m17) * 0.001953125, 0.0, 1.0);
            if (_4602 <= 0.0)
            {
                _17348 = _3775._m6;
                break;
            }
            float3 _4435 = fast::normalize(_3780 * float3x3(_3775._m4, _3775._m5, _3775._m3));
            float2 _4448 = ((_4435.xy / float2(fast::max(_4435.z, 0.100000001490116119384765625))) * _4403) * _4403;
            float _4454 = length(_4448) / exp2(_3792.y);
            float _4458 = fast::clamp((_4454 - 0.5) * 0.666666686534881591796875, 0.0, 1.0) * _4602;
            if (_4458 <= 0.0)
            {
                _17348 = _3775._m6;
                break;
            }
            float _4478 = fast::clamp(ceil(((_4454 * _4458) * 2.0) * _343._m20), 1.0, 64.0 * _343._m20);
            float2 _4488 = (_4448 * _4458) * (float2(1.0) / float2(int3(_992.get_width(), _992.get_height(), _992.get_array_size()).xy));
            float2 _4491 = _4488 / float2(_4478);
            float _4493 = 1.0 / _4478;
            float2 _4503 = _3775._m6 + (_4488 * (1.0 - _1016._m13));
            float3 _4627 = float3(_4503, 1.0);
            float _4620 = 1.0 - _992.sample(_992Smplr, _4627.xy, uint(rint(_4627.z)), level(_3792.y)).w;
            float _17334;
            float _17335;
            float _17338;
            float _17340;
            float2 _17344;
            float2 _17346;
            float2 _17346_copy;
            _17346 = _4503;
            _17344 = _4503;
            _17340 = 0.0;
            _17338 = _4620;
            _17335 = _4620;
            _17334 = 0.0;
            for (int _17333 = 0; (_17333 < int(_4478)) && (_17334 < _17335); )
            {
                float2 _4527 = _17346 - _4491;
                float3 _4645 = float3(_4527, 1.0);
                _17346_copy = _17346;
                _17346 = _4527;
                _17344 = _17346_copy;
                _17340 = _17334;
                _17338 = _17335;
                _17335 = 1.0 - _992.sample(_992Smplr, _4645.xy, uint(rint(_4645.z)), level(_3792.y)).w;
                _17334 += _4493;
                _17333++;
                continue;
            }
            float _17337;
            float _17339;
            float _17341;
            float _17342;
            float2 _17343;
            float2 _17345;
            _17345 = _17346;
            _17343 = _17344;
            _17342 = _17334;
            _17341 = _17335;
            _17339 = _17340;
            _17337 = _17338;
            for (int _17336 = 0; _17336 < _343._m22; )
            {
                float2 _4548 = _17343 + _17345;
                float2 _4549 = _4548 * 0.5;
                float _4552 = _17339 + _17342;
                float _4553 = _4552 * 0.5;
                float3 _4663 = float3(_4549, 1.0);
                float _4656 = 1.0 - _992.sample(_992Smplr, _4663.xy, uint(rint(_4663.z)), level(_3792.y)).w;
                bool _4560 = _4553 < _4656;
                bool2 _19748 = bool2(_4560);
                _17345 = select(_4549, _17345, _19748);
                _17343 = select(_17343, _4549, _19748);
                _17342 = _4560 ? _17342 : _4553;
                _17341 = _4560 ? _17341 : _4656;
                _17339 = _4560 ? _4553 : _17339;
                _17337 = _4560 ? _4656 : _17337;
                _17336++;
                continue;
            }
            float _4576 = _17337 - _17339;
            _17348 = mix(_17343, _17345, float2(fast::clamp(_4576 / fast::max(_4576 - (_17341 - _17342), 9.9999997473787516355514526367188e-06), 0.0, 1.0)));
            break;
        } while(false);
        if (_3714)
        {
            float3 _4673 = float3(_17348, 0.0);
            float4 _4674 = _992.sample(_992Smplr, _4673.xy, uint(rint(_4673.z)));
            float4 _18476;
            if (_343._m26 == 2)
            {
                float3 _18474;
                do
                {
                    int3 _4734 = clamp(int3(floor(((_3775._m0 - _343._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_343._m5._m3.xyz) - int3(1));
                    int _4761 = (((((_4734.z * int(_343._m5._m3.y)) + _4734.y) * int(_343._m5._m3.x)) + _4734.x) * 2) + 1;
                    if (_1339._m0[_4761] < 3)
                    {
                        _18474 = float3(0.0, 0.20000000298023223876953125, 1.0);
                        break;
                    }
                    else
                    {
                        if (_1339._m0[_4761] < 6)
                        {
                            _18474 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                            break;
                        }
                        else
                        {
                            if (_1339._m0[_4761] < 9)
                            {
                                _18474 = float3(1.0, 0.60000002384185791015625, 0.0);
                                break;
                            }
                        }
                    }
                    _18474 = float3(1.0, 0.100000001490116119384765625, 0.0);
                    break;
                } while(false);
                float3 _4683 = _18474 * (0.5 + dot(_4674.xyz, float3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625)));
                float4 _16691 = _4674;
                _16691.x = _4683.x;
                _16691.y = _4683.y;
                _16691.z = _4683.z;
                _18476 = _16691;
            }
            else
            {
                _18476 = _4674;
            }
            out.m_3709 = _18476;
            out.m_3709 *= _3775._m8;
            float _4780 = _3785 - _343._m17;
            float _4782 = fast::clamp(_4780 * 0.0078125, 0.0, 1.0);
            float3 _18588;
            float3 _18589;
            float3 _18594;
            if (_4782 < 1.0)
            {
                float4 _18516;
                float3 _18517;
                if ((_1016._m14 & 131072) == 131072)
                {
                    _18517 = fast::normalize(_3775._m3);
                    _18516 = float4(_18476.xyz, powr(1.0 + _1016._m11, 4.0));
                }
                else
                {
                    float3 _4914 = float3(_17348, 1.0);
                    float3 _4925 = float3(_1016._m9, _1016._m9, 1.0);
                    float3 _4949 = float3(_17348, 2.0);
                    float4 _4950 = _992.sample(_992Smplr, _4949.xy, uint(rint(_4949.z)));
                    float2 _4982;
                    _4982.x = _992.calculate_clamped_lod(_992Smplr, _17348);
                    _4982.y = _992.calculate_unclamped_lod(_992Smplr, _17348);
                    float _5004 = powr(1.0 + (_1016._m11 * _4950.w), 4.0);
                    _18517 = fast::normalize(float3x3(_3775._m4, _3775._m5, _3775._m3) * (((_992.sample(_992Smplr, _4914.xy, uint(rint(_4914.z))).xyz * 2.0) - float3(1.0)) * _4925));
                    _18516 = float4(_4950.xyz * _1016._m10, _5004 * fast::min(1.0 / (1.0 + (_5004 * ((1.0 / fast::clamp(length(((_992.sample(_992Smplr, _4914.xy, uint(rint(_4914.z)), level(0.0)).xyz * 2.0) - float3(1.0)) * _4925), 0.0, 1.0)) - 1.0))), 1.0 / (1.0 + (_5004 * ((1.0 / fast::clamp(length(((_992.sample(_992Smplr, _4914.xy, uint(rint(_4914.z)), level(fast::max(1.0, _4982.x))).xyz * 2.0) - float3(1.0)) * _4925), 0.0, 1.0)) - 1.0)))));
                }
                float3 _5056 = powr(fast::max(_18516.xyz, float3(0.0)), float3(2.2000000476837158203125));
                float4 _16706;
                _16706.x = _5056.x;
                _16706.y = _5056.y;
                _16706.z = _5056.z;
                float _5064 = fract(sin(dot(_3775._m0, float3(12.98980045318603515625, 78.233001708984375, 45.16400146484375))) * 43758.546875) * 6.28318500518798828125;
                float _4794 = sin(_5064);
                float _4796 = cos(_5064);
                float3 _5179 = fast::normalize(_3775._m1);
                float _5200 = 0.5 * _5179.z;
                float4 _5238 = _1428.sample(_1428Smplr, _3775._m7);
                float4 _5245 = _1428.sample(_1428Smplr, _3775._m7);
                float _5210 = fast::max(0.25, _5238.y) * (1.0 - (_5245.x * _343._m16));
                float3 _18519;
                _18519 = float3(0.0);
                for (int _18518 = 0; _18518 < _343._m27; )
                {
                    float3 _5298 = (_343._m29[_18518]._m1.xyz * _343._m29[_18518]._m1.w) * _343._m13;
                    _18519 += (powr(fast::max(mix(float3(dot(_5298, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _5298, float3(_343._m14)), float3(0.0)), float3(2.2000000476837158203125)) * fast::max(_343._m29[_18518]._m0.z, 0.0));
                    _18518++;
                    continue;
                }
                float3 _5233 = (powr(fast::max((powr(float3(2.0) + _915.sample(_915Smplr, _5179, level(6.0)).xyz, float3(2.0)) * float3(_343._m12)) * _5210, float3(0.0)), float3(2.2000000476837158203125)) * mix(0.5, 1.0, 0.5 + _5200)) + (((_18519 * float3(0.1500000059604644775390625, 0.1599999964237213134765625, 0.0900000035762786865234375)) * powr(fast::max(float3(_5210), float3(0.0)), float3(2.2000000476837158203125))) * (0.5 - _5200));
                float3 _18531;
                float3 _18534;
                if (_343._m23 == 0)
                {
                    int3 _5339 = clamp(int3(floor(((_3775._m0 - _343._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_343._m5._m3.xyz) - int3(1));
                    int _5360 = ((((_5339.z * int(_343._m5._m3.y)) + _5339.y) * int(_343._m5._m3.x)) + _5339.x) * 2;
                    int _5366 = _5360 + 1;
                    float3 _18532;
                    float3 _18535;
                    _18535 = float3(0.0);
                    _18532 = float3(0.0);
                    float3 _19241;
                    float3 _19242;
                    for (int _18520 = 0; _18520 < _1339._m0[_5366]; _18535 = _19242, _18532 = _19241, _18520++)
                    {
                        int _5109 = _1339._m0[_5360] + _18520;
                        do
                        {
                            float3 _5406 = _2986._m1[_1356._m0[_5109]]._m0.xyz - _3775._m0;
                            float _5415 = fast::clamp(1.0 - (length(_5406) / _2986._m1[_1356._m0[_5109]]._m0.w), 0.0, 1.0);
                            if (_5415 <= 0.0)
                            {
                                _19242 = _18535;
                                _19241 = _18532;
                                break;
                            }
                            float3 _5429 = fast::normalize(_343._m2 * float4(_5406, 0.0)).xyz;
                            bool _5440 = _1016._m14 != 0;
                            float _5444 = dot(_5429, _18517);
                            float _19057;
                            if ((((_1016._m7 & 112) != int(0u)) || ((_1016._m7 & 8) != int(0u))) || _5440)
                            {
                                _19057 = abs(_5444);
                            }
                            else
                            {
                                _19057 = fast::max(0.0, _5444);
                            }
                            if ((_5415 * _19057) <= 0.0)
                            {
                                _19242 = _18535;
                                _19241 = _18532;
                                break;
                            }
                            float3 _5536 = (_2986._m1[_1356._m0[_5109]]._m1.xyz * _2986._m1[_1356._m0[_5109]]._m1.w) * _343._m13;
                            float3 _5549 = powr(fast::max(mix(float3(dot(_5536, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _5536, float3(_343._m14)) * _5415, float3(0.0)), float3(2.2000000476837158203125));
                            float _19115;
                            do
                            {
                                if (_2986._m1[_1356._m0[_5109]]._m2.x < 0.0)
                                {
                                    _19115 = 1.0;
                                    break;
                                }
                                float2 _5612 = float2(int2(_2164.get_width(), _2164.get_height()));
                                float2 _5619 = _2986._m1[_1356._m0[_5109]]._m2 / _5612;
                                float3 _5629 = _3775._m0 - _2986._m1[_1356._m0[_5109]]._m0.xyz;
                                float _5641 = ((_2986._m1[_1356._m0[_5109]]._m0.w * 3.0) * (length(_5629) / _2986._m1[_1356._m0[_5109]]._m0.w)) * 0.004999999888241291046142578125;
                                float3 _5663 = (_3775._m0 + ((_3775._m1 * _5641) * (1.0 - fast::max(dot(_3775._m1, fast::normalize(-_5629)), 0.0)))) - _2986._m1[_1356._m0[_5109]]._m0.xyz;
                                float _5669 = length(_5663) / _2986._m1[_1356._m0[_5109]]._m0.w;
                                float3 _5800 = abs(_5663);
                                float _5802 = _5800.x;
                                float _5804 = _5800.y;
                                bool _5805 = _5802 >= _5804;
                                bool _5813;
                                if (_5805)
                                {
                                    _5813 = _5802 >= _5800.z;
                                }
                                else
                                {
                                    _5813 = _5805;
                                }
                                int _19060;
                                if (_5813)
                                {
                                    _19060 = (_5663.x > 0.0) ? 0 : 1;
                                }
                                else
                                {
                                    bool _5839 = _5804 >= _5802;
                                    bool _5847;
                                    if (_5839)
                                    {
                                        _5847 = _5804 >= _5800.z;
                                    }
                                    else
                                    {
                                        _5847 = _5839;
                                    }
                                    int _19062;
                                    if (_5847)
                                    {
                                        _19062 = (_5663.y > 0.0) ? 2 : 3;
                                    }
                                    else
                                    {
                                        _19062 = (_5663.z > 0.0) ? 4 : 5;
                                    }
                                    _19060 = _19062;
                                }
                                float3 _19065;
                                float3 _19070;
                                if (_19060 == 0)
                                {
                                    _19070 = float3(0.0, -1.0, 0.0);
                                    _19065 = float3(0.0, 0.0, -1.0);
                                }
                                else
                                {
                                    float3 _19066;
                                    float3 _19071;
                                    if (_19060 == 1)
                                    {
                                        _19071 = float3(0.0, -1.0, 0.0);
                                        _19066 = float3(0.0, 0.0, 1.0);
                                    }
                                    else
                                    {
                                        float3 _19067;
                                        float3 _19072;
                                        if (_19060 == 2)
                                        {
                                            _19072 = float3(0.0, 0.0, 1.0);
                                            _19067 = float3(1.0, 0.0, 0.0);
                                        }
                                        else
                                        {
                                            bool _5911 = _19060 == 3;
                                            float3 _19068;
                                            if (_5911)
                                            {
                                                _19068 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                _19068 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_19060 == 4));
                                            }
                                            _19072 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_5911));
                                            _19067 = _19068;
                                        }
                                        _19071 = _19072;
                                        _19066 = _19067;
                                    }
                                    _19070 = _19071;
                                    _19065 = _19066;
                                }
                                float2 _5681 = float2(0.5) / _5612;
                                float2 _5684 = _5619 + _5681;
                                float2 _5690 = (_5619 + float2(0.03125)) - _5681;
                                float _5697 = _5415 * fast::clamp(1.0 - (_3785 * 0.00048828125), 0.0, 1.0);
                                int _19075;
                                if (_5697 > 0.300000011920928955078125)
                                {
                                    _19075 = 1;
                                }
                                else
                                {
                                    _19075 = (_5697 > 0.100000001490116119384765625) ? 2 : 4;
                                }
                                int _5710 = max(1, (_343._m18 / _19075));
                                float _19077;
                                _19077 = 0.0;
                                float _5784;
                                for (int _19076 = 0; _19076 < _5710; _19077 = _5784, _19076++)
                                {
                                    float3 _5756 = _5663 + (((_19065 * ((_4796 * _2431[_19076].x) - (_4794 * _2431[_19076].y))) - (_19070 * ((_4794 * _2431[_19076].x) + (_4796 * _2431[_19076].y)))) * _5641);
                                    float3 _5928 = abs(_5756);
                                    float _5930 = _5928.x;
                                    float _5932 = _5928.y;
                                    bool _5933 = _5930 >= _5932;
                                    bool _5941;
                                    if (_5933)
                                    {
                                        _5941 = _5930 >= _5928.z;
                                    }
                                    else
                                    {
                                        _5941 = _5933;
                                    }
                                    float _19078;
                                    float _19083;
                                    float _19088;
                                    int _19093;
                                    if (_5941)
                                    {
                                        bool _5947 = _5756.x > 0.0;
                                        float _19079;
                                        if (_5947)
                                        {
                                            _19079 = -_5756.z;
                                        }
                                        else
                                        {
                                            _19079 = _5756.z;
                                        }
                                        _19093 = _5947 ? 0 : 1;
                                        _19088 = _5930;
                                        _19083 = -_5756.y;
                                        _19078 = _19079;
                                    }
                                    else
                                    {
                                        bool _5967 = _5932 >= _5930;
                                        bool _5975;
                                        if (_5967)
                                        {
                                            _5975 = _5932 >= _5928.z;
                                        }
                                        else
                                        {
                                            _5975 = _5967;
                                        }
                                        float _19080;
                                        float _19085;
                                        float _19090;
                                        int _19095;
                                        if (_5975)
                                        {
                                            bool _5981 = _5756.y > 0.0;
                                            float _19086;
                                            if (_5981)
                                            {
                                                _19086 = _5756.z;
                                            }
                                            else
                                            {
                                                _19086 = -_5756.z;
                                            }
                                            _19095 = _5981 ? 2 : 3;
                                            _19090 = _5932;
                                            _19085 = _19086;
                                            _19080 = _5756.x;
                                        }
                                        else
                                        {
                                            bool _5999 = _5756.z > 0.0;
                                            float _19082;
                                            if (_5999)
                                            {
                                                _19082 = _5756.x;
                                            }
                                            else
                                            {
                                                _19082 = -_5756.x;
                                            }
                                            _19095 = _5999 ? 4 : 5;
                                            _19090 = _5928.z;
                                            _19085 = -_5756.y;
                                            _19080 = _19082;
                                        }
                                        _19093 = _19095;
                                        _19088 = _19090;
                                        _19083 = _19085;
                                        _19078 = _19080;
                                    }
                                    float2 _6024 = (float2(_19078, _19083) / float2(2.0 * _19088)) + float2(0.5);
                                    _6024.y = 1.0 - _6024.y;
                                    float3 _5780 = float3(fast::clamp(_5619 + (_6024 * float2(0.03125)), _5684, _5690), _5669);
                                    float _19098;
                                    do
                                    {
                                        if (_19093 == 0)
                                        {
                                            _19098 = _2164.sample_compare(_2164Smplr, _5780.xy, _5669);
                                            break;
                                        }
                                        else
                                        {
                                            if (_19093 == 1)
                                            {
                                                _19098 = _2175.sample_compare(_2175Smplr, _5780.xy, _5669);
                                                break;
                                            }
                                            else
                                            {
                                                if (_19093 == 2)
                                                {
                                                    _19098 = _2186.sample_compare(_2186Smplr, _5780.xy, _5669);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_19093 == 3)
                                                    {
                                                        _19098 = _2197.sample_compare(_2197Smplr, _5780.xy, _5669);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_19093 == 4)
                                                        {
                                                            _19098 = _2208.sample_compare(_2208Smplr, _5780.xy, _5669);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            _19098 = _2215.sample_compare(_2215Smplr, _5780.xy, _5669);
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
                                    _5784 = _19077 + _19098;
                                }
                                _19115 = _19077 / float(_5710);
                                break;
                            } while(false);
                            if (_19115 <= 0.0)
                            {
                                _19242 = _18535;
                                _19241 = _18532;
                                break;
                            }
                            bool _5477 = !_5440;
                            bool _5483;
                            if (_5477)
                            {
                                _5483 = _343._m19 != 0;
                            }
                            else
                            {
                                _5483 = _5477;
                            }
                            float _19228;
                            if (_5483)
                            {
                                float _19195;
                                do
                                {
                                    float3 _6118 = fast::normalize(float3(dot(_5429, _3775._m4), dot(_5429, _3775._m5), dot(_5429, _3775._m3)));
                                    float2 _6131 = ((_6118.xy / float2(fast::max(_6118.z, 0.100000001490116119384765625))) * _4403) * _4403;
                                    float _6137 = length(_6131) / exp2(_3792.y);
                                    float _6239 = fast::clamp((_6137 - 0.5) * 0.666666686534881591796875, 0.0, 1.0);
                                    if (_6239 <= 0.0)
                                    {
                                        _19195 = 1.0;
                                        break;
                                    }
                                    float3 _6246 = float3(_17348, 1.0);
                                    float4 _6248 = _992.sample(_992Smplr, _6246.xy, uint(rint(_6246.z)), level(_3792.y));
                                    float _6249 = _6248.w;
                                    float _6150 = 1.0 - _6249;
                                    float _6153 = _6239 * _6150;
                                    float _6170 = fast::clamp(ceil(((_6137 * _6153) * 2.0) * _343._m21), 1.0, 16.0 * _343._m21);
                                    float3 _6187 = float3((_6131 * _6153) * (float2(1.0) / float2(int3(_992.get_width(), _992.get_height(), _992.get_array_size()).xy)), _6150) / float3(_6170);
                                    float _19190;
                                    float3 _19193;
                                    _19193 = float3(_17348, _6249);
                                    _19190 = 0.0;
                                    int _19189 = 0;
                                    for (;;)
                                    {
                                        bool _6199 = _19189 < int(_6170);
                                        bool _6205;
                                        if (_6199)
                                        {
                                            _6205 = (_19190 * 32.0) < 1.0;
                                        }
                                        else
                                        {
                                            _6205 = _6199;
                                        }
                                        if (_6205)
                                        {
                                            float3 _6209 = _19193 + _6187;
                                            float3 _6256 = float3(_6209.xy, 1.0);
                                            _19193 = _6209;
                                            _19190 = fast::max(_19190, _992.sample(_992Smplr, _6256.xy, uint(rint(_6256.z)), level(_3792.y)).w - _6209.z);
                                            _19189++;
                                            continue;
                                        }
                                        else
                                        {
                                            break;
                                        }
                                    }
                                    _19195 = fast::clamp(1.0 - (_19190 * 32.0), 0.0, 1.0);
                                    break;
                                } while(false);
                                float _5490 = _19115 * _19195;
                                if (_5490 <= 0.0)
                                {
                                    _19242 = _18535;
                                    _19241 = _18532;
                                    break;
                                }
                                _19228 = _5490;
                            }
                            else
                            {
                                _19228 = _19115;
                            }
                            _19242 = _18535 + ((_5549 * _19057) * _19228);
                            _19241 = _18532 + (((_5549 * _19228) * _16706.xyz) * powr(fast::max(0.0, dot(fast::normalize(_5429 + _3780), _18517)), _18516.w));
                            break;
                        } while(false);
                    }
                    _18534 = _18535;
                    _18531 = _18532;
                }
                else
                {
                    _18534 = float3(0.0);
                    _18531 = float3(0.0);
                }
                float3 _18530;
                float3 _18533;
                _18533 = _18534;
                _18530 = _18531;
                spvUnsafeArray<uint4, 4> _5077;
                float3 _19462;
                float3 _19463;
                for (int _18521 = 0; _18521 < _3016._m0; _18533 = _19463, _18530 = _19462, _18521++)
                {
                    _5077[0] = _3023._m1[0u];
                    _5077[1] = _3023._m1[1u];
                    _5077[2] = _3023._m1[2u];
                    _5077[3] = _3023._m1[3u];
                    if ((_5077[_18521 >> 7][(_18521 >> 5) & 3] & (1u << uint(_18521 & 31))) != 0u)
                    {
                        float3 _19024;
                        float3 _19025;
                        do
                        {
                            float3 _6332 = _3016._m1[_18521]._m0.xyz - _3775._m0;
                            float _6341 = fast::clamp(1.0 - (length(_6332) / _3016._m1[_18521]._m0.w), 0.0, 1.0);
                            if (_6341 <= 0.0)
                            {
                                _19025 = _18533;
                                _19024 = _18530;
                                break;
                            }
                            float3 _6355 = fast::normalize(_343._m2 * float4(_6332, 0.0)).xyz;
                            bool _6366 = _1016._m14 != 0;
                            float _6370 = dot(_6355, _18517);
                            float _18840;
                            if ((((_1016._m7 & 112) != int(0u)) || ((_1016._m7 & 8) != int(0u))) || _6366)
                            {
                                _18840 = abs(_6370);
                            }
                            else
                            {
                                _18840 = fast::max(0.0, _6370);
                            }
                            if ((_6341 * _18840) <= 0.0)
                            {
                                _19025 = _18533;
                                _19024 = _18530;
                                break;
                            }
                            float3 _6462 = (_3016._m1[_18521]._m1.xyz * _3016._m1[_18521]._m1.w) * _343._m13;
                            float3 _6475 = powr(fast::max(mix(float3(dot(_6462, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _6462, float3(_343._m14)) * _6341, float3(0.0)), float3(2.2000000476837158203125));
                            float _18898;
                            do
                            {
                                if (_3016._m1[_18521]._m2.x < 0.0)
                                {
                                    _18898 = 1.0;
                                    break;
                                }
                                float2 _6538 = float2(int2(_2164.get_width(), _2164.get_height()));
                                float2 _6545 = _3016._m1[_18521]._m2 / _6538;
                                float3 _6555 = _3775._m0 - _3016._m1[_18521]._m0.xyz;
                                float _6567 = ((_3016._m1[_18521]._m0.w * 3.0) * (length(_6555) / _3016._m1[_18521]._m0.w)) * 0.004999999888241291046142578125;
                                float3 _6589 = (_3775._m0 + ((_3775._m1 * _6567) * (1.0 - fast::max(dot(_3775._m1, fast::normalize(-_6555)), 0.0)))) - _3016._m1[_18521]._m0.xyz;
                                float _6595 = length(_6589) / _3016._m1[_18521]._m0.w;
                                float3 _6726 = abs(_6589);
                                float _6728 = _6726.x;
                                float _6730 = _6726.y;
                                bool _6731 = _6728 >= _6730;
                                bool _6739;
                                if (_6731)
                                {
                                    _6739 = _6728 >= _6726.z;
                                }
                                else
                                {
                                    _6739 = _6731;
                                }
                                int _18843;
                                if (_6739)
                                {
                                    _18843 = (_6589.x > 0.0) ? 0 : 1;
                                }
                                else
                                {
                                    bool _6765 = _6730 >= _6728;
                                    bool _6773;
                                    if (_6765)
                                    {
                                        _6773 = _6730 >= _6726.z;
                                    }
                                    else
                                    {
                                        _6773 = _6765;
                                    }
                                    int _18845;
                                    if (_6773)
                                    {
                                        _18845 = (_6589.y > 0.0) ? 2 : 3;
                                    }
                                    else
                                    {
                                        _18845 = (_6589.z > 0.0) ? 4 : 5;
                                    }
                                    _18843 = _18845;
                                }
                                float3 _18848;
                                float3 _18853;
                                if (_18843 == 0)
                                {
                                    _18853 = float3(0.0, -1.0, 0.0);
                                    _18848 = float3(0.0, 0.0, -1.0);
                                }
                                else
                                {
                                    float3 _18849;
                                    float3 _18854;
                                    if (_18843 == 1)
                                    {
                                        _18854 = float3(0.0, -1.0, 0.0);
                                        _18849 = float3(0.0, 0.0, 1.0);
                                    }
                                    else
                                    {
                                        float3 _18850;
                                        float3 _18855;
                                        if (_18843 == 2)
                                        {
                                            _18855 = float3(0.0, 0.0, 1.0);
                                            _18850 = float3(1.0, 0.0, 0.0);
                                        }
                                        else
                                        {
                                            bool _6837 = _18843 == 3;
                                            float3 _18851;
                                            if (_6837)
                                            {
                                                _18851 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                _18851 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_18843 == 4));
                                            }
                                            _18855 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_6837));
                                            _18850 = _18851;
                                        }
                                        _18854 = _18855;
                                        _18849 = _18850;
                                    }
                                    _18853 = _18854;
                                    _18848 = _18849;
                                }
                                float2 _6607 = float2(0.5) / _6538;
                                float2 _6610 = _6545 + _6607;
                                float2 _6616 = (_6545 + float2(0.03125)) - _6607;
                                float _6623 = _6341 * fast::clamp(1.0 - (_3785 * 0.00048828125), 0.0, 1.0);
                                int _18858;
                                if (_6623 > 0.300000011920928955078125)
                                {
                                    _18858 = 1;
                                }
                                else
                                {
                                    _18858 = (_6623 > 0.100000001490116119384765625) ? 2 : 4;
                                }
                                int _6636 = max(1, (_343._m18 / _18858));
                                float _18860;
                                _18860 = 0.0;
                                float _6710;
                                for (int _18859 = 0; _18859 < _6636; _18860 = _6710, _18859++)
                                {
                                    float3 _6682 = _6589 + (((_18848 * ((_4796 * _2431[_18859].x) - (_4794 * _2431[_18859].y))) - (_18853 * ((_4794 * _2431[_18859].x) + (_4796 * _2431[_18859].y)))) * _6567);
                                    float3 _6854 = abs(_6682);
                                    float _6856 = _6854.x;
                                    float _6858 = _6854.y;
                                    bool _6859 = _6856 >= _6858;
                                    bool _6867;
                                    if (_6859)
                                    {
                                        _6867 = _6856 >= _6854.z;
                                    }
                                    else
                                    {
                                        _6867 = _6859;
                                    }
                                    float _18861;
                                    float _18866;
                                    float _18871;
                                    int _18876;
                                    if (_6867)
                                    {
                                        bool _6873 = _6682.x > 0.0;
                                        float _18862;
                                        if (_6873)
                                        {
                                            _18862 = -_6682.z;
                                        }
                                        else
                                        {
                                            _18862 = _6682.z;
                                        }
                                        _18876 = _6873 ? 0 : 1;
                                        _18871 = _6856;
                                        _18866 = -_6682.y;
                                        _18861 = _18862;
                                    }
                                    else
                                    {
                                        bool _6893 = _6858 >= _6856;
                                        bool _6901;
                                        if (_6893)
                                        {
                                            _6901 = _6858 >= _6854.z;
                                        }
                                        else
                                        {
                                            _6901 = _6893;
                                        }
                                        float _18863;
                                        float _18868;
                                        float _18873;
                                        int _18878;
                                        if (_6901)
                                        {
                                            bool _6907 = _6682.y > 0.0;
                                            float _18869;
                                            if (_6907)
                                            {
                                                _18869 = _6682.z;
                                            }
                                            else
                                            {
                                                _18869 = -_6682.z;
                                            }
                                            _18878 = _6907 ? 2 : 3;
                                            _18873 = _6858;
                                            _18868 = _18869;
                                            _18863 = _6682.x;
                                        }
                                        else
                                        {
                                            bool _6925 = _6682.z > 0.0;
                                            float _18865;
                                            if (_6925)
                                            {
                                                _18865 = _6682.x;
                                            }
                                            else
                                            {
                                                _18865 = -_6682.x;
                                            }
                                            _18878 = _6925 ? 4 : 5;
                                            _18873 = _6854.z;
                                            _18868 = -_6682.y;
                                            _18863 = _18865;
                                        }
                                        _18876 = _18878;
                                        _18871 = _18873;
                                        _18866 = _18868;
                                        _18861 = _18863;
                                    }
                                    float2 _6950 = (float2(_18861, _18866) / float2(2.0 * _18871)) + float2(0.5);
                                    _6950.y = 1.0 - _6950.y;
                                    float3 _6706 = float3(fast::clamp(_6545 + (_6950 * float2(0.03125)), _6610, _6616), _6595);
                                    float _18881;
                                    do
                                    {
                                        if (_18876 == 0)
                                        {
                                            _18881 = _2164.sample_compare(_2164Smplr, _6706.xy, _6595);
                                            break;
                                        }
                                        else
                                        {
                                            if (_18876 == 1)
                                            {
                                                _18881 = _2175.sample_compare(_2175Smplr, _6706.xy, _6595);
                                                break;
                                            }
                                            else
                                            {
                                                if (_18876 == 2)
                                                {
                                                    _18881 = _2186.sample_compare(_2186Smplr, _6706.xy, _6595);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_18876 == 3)
                                                    {
                                                        _18881 = _2197.sample_compare(_2197Smplr, _6706.xy, _6595);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_18876 == 4)
                                                        {
                                                            _18881 = _2208.sample_compare(_2208Smplr, _6706.xy, _6595);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            _18881 = _2215.sample_compare(_2215Smplr, _6706.xy, _6595);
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
                                    _6710 = _18860 + _18881;
                                }
                                _18898 = _18860 / float(_6636);
                                break;
                            } while(false);
                            if (_18898 <= 0.0)
                            {
                                _19025 = _18533;
                                _19024 = _18530;
                                break;
                            }
                            bool _6403 = !_6366;
                            bool _6409;
                            if (_6403)
                            {
                                _6409 = _343._m19 != 0;
                            }
                            else
                            {
                                _6409 = _6403;
                            }
                            float _19011;
                            if (_6409)
                            {
                                float _18978;
                                do
                                {
                                    float3 _7044 = fast::normalize(float3(dot(_6355, _3775._m4), dot(_6355, _3775._m5), dot(_6355, _3775._m3)));
                                    float2 _7057 = ((_7044.xy / float2(fast::max(_7044.z, 0.100000001490116119384765625))) * _4403) * _4403;
                                    float _7063 = length(_7057) / exp2(_3792.y);
                                    float _7165 = fast::clamp((_7063 - 0.5) * 0.666666686534881591796875, 0.0, 1.0);
                                    if (_7165 <= 0.0)
                                    {
                                        _18978 = 1.0;
                                        break;
                                    }
                                    float3 _7172 = float3(_17348, 1.0);
                                    float4 _7174 = _992.sample(_992Smplr, _7172.xy, uint(rint(_7172.z)), level(_3792.y));
                                    float _7175 = _7174.w;
                                    float _7076 = 1.0 - _7175;
                                    float _7079 = _7165 * _7076;
                                    float _7096 = fast::clamp(ceil(((_7063 * _7079) * 2.0) * _343._m21), 1.0, 16.0 * _343._m21);
                                    float3 _7113 = float3((_7057 * _7079) * (float2(1.0) / float2(int3(_992.get_width(), _992.get_height(), _992.get_array_size()).xy)), _7076) / float3(_7096);
                                    float _18973;
                                    float3 _18976;
                                    _18976 = float3(_17348, _7175);
                                    _18973 = 0.0;
                                    int _18972 = 0;
                                    for (;;)
                                    {
                                        bool _7125 = _18972 < int(_7096);
                                        bool _7131;
                                        if (_7125)
                                        {
                                            _7131 = (_18973 * 32.0) < 1.0;
                                        }
                                        else
                                        {
                                            _7131 = _7125;
                                        }
                                        if (_7131)
                                        {
                                            float3 _7135 = _18976 + _7113;
                                            float3 _7182 = float3(_7135.xy, 1.0);
                                            _18976 = _7135;
                                            _18973 = fast::max(_18973, _992.sample(_992Smplr, _7182.xy, uint(rint(_7182.z)), level(_3792.y)).w - _7135.z);
                                            _18972++;
                                            continue;
                                        }
                                        else
                                        {
                                            break;
                                        }
                                    }
                                    _18978 = fast::clamp(1.0 - (_18973 * 32.0), 0.0, 1.0);
                                    break;
                                } while(false);
                                float _6416 = _18898 * _18978;
                                if (_6416 <= 0.0)
                                {
                                    _19025 = _18533;
                                    _19024 = _18530;
                                    break;
                                }
                                _19011 = _6416;
                            }
                            else
                            {
                                _19011 = _18898;
                            }
                            _19025 = _18533 + ((_6475 * _18840) * _19011);
                            _19024 = _18530 + (((_6475 * _19011) * _16706.xyz) * powr(fast::max(0.0, dot(fast::normalize(_6355 + _3780), _18517)), _18516.w));
                            break;
                        } while(false);
                        _19463 = _19025;
                        _19462 = _19024;
                    }
                    else
                    {
                        _19463 = _18533;
                        _19462 = _18530;
                    }
                }
                float3 _18584;
                do
                {
                    float4 _7305 = _1413.sample(_1413Smplr, _3775._m7);
                    float3 _7313 = ((_7305.xyz * 2.0) - float3(1.0)) * _343._m15;
                    float _7231 = length(_7313);
                    if (_7231 == 0.0)
                    {
                        _18584 = _18533;
                        break;
                    }
                    float _7257 = _7231 * ((dot(_3775._m3, fast::normalize(float3x3(_343._m2[0].xyz, _343._m2[1].xyz, _343._m2[2].xyz) * _7313)) < (-0.25)) ? 0.25 : 1.0);
                    if (_7257 == 0.0)
                    {
                        _18584 = _18533;
                        break;
                    }
                    float3 _7273 = (_3775._m0 * 0.0500000007450580596923828125) + float3(float(_343._m11) * 0.0005000000237487256526947021484375);
                    float3 _7328 = floor(_7273);
                    float3 _7331 = _7273 - _7328;
                    float3 _7339 = (_7331 * _7331) * (float3(3.0) - (_7331 * 2.0));
                    float3 _7413 = fract(_7328 * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _7422 = _7413 + float3(dot(_7413, _7413.yxz + float3(19.1900005340576171875)));
                    float _7424 = _7422.x;
                    float _7426 = _7422.y;
                    float _7429 = _7422.z;
                    float3 _7456 = fract((_7328 + float3(1.0, 0.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _7465 = _7456 + float3(dot(_7456, _7456.yxz + float3(19.1900005340576171875)));
                    float _7467 = _7465.x;
                    float _7469 = _7465.y;
                    float _7472 = _7465.z;
                    float _7353 = _7339.x;
                    float3 _7499 = fract((_7328 + float3(0.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _7508 = _7499 + float3(dot(_7499, _7499.yxz + float3(19.1900005340576171875)));
                    float _7510 = _7508.x;
                    float _7512 = _7508.y;
                    float _7515 = _7508.z;
                    float3 _7542 = fract((_7328 + float3(1.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _7551 = _7542 + float3(dot(_7542, _7542.yxz + float3(19.1900005340576171875)));
                    float _7553 = _7551.x;
                    float _7555 = _7551.y;
                    float _7558 = _7551.z;
                    float _7371 = _7339.z;
                    float3 _7585 = fract((_7328 + float3(0.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _7594 = _7585 + float3(dot(_7585, _7585.yxz + float3(19.1900005340576171875)));
                    float _7596 = _7594.x;
                    float _7598 = _7594.y;
                    float _7601 = _7594.z;
                    float3 _7628 = fract((_7328 + float3(1.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _7637 = _7628 + float3(dot(_7628, _7628.yxz + float3(19.1900005340576171875)));
                    float _7639 = _7637.x;
                    float _7641 = _7637.y;
                    float _7644 = _7637.z;
                    float3 _7671 = fract((_7328 + float3(0.0, 1.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _7680 = _7671 + float3(dot(_7671, _7671.yxz + float3(19.1900005340576171875)));
                    float _7682 = _7680.x;
                    float _7684 = _7680.y;
                    float _7687 = _7680.z;
                    float3 _7714 = fract((_7328 + float3(1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _7723 = _7714 + float3(dot(_7714, _7714.yxz + float3(19.1900005340576171875)));
                    float _7725 = _7723.x;
                    float _7727 = _7723.y;
                    float _7730 = _7723.z;
                    float _7408 = mix(mix(mix(dot(_7331, float3(-1.0) + (fract(float3((_7424 + _7426) * _7429, (_7424 + _7429) * _7426, (_7426 + _7429) * _7424)) * 2.0)), dot(_7331 - float3(1.0, 0.0, 0.0), float3(-1.0) + (fract(float3((_7467 + _7469) * _7472, (_7467 + _7472) * _7469, (_7469 + _7472) * _7467)) * 2.0)), _7353), mix(dot(_7331 - float3(0.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_7510 + _7512) * _7515, (_7510 + _7515) * _7512, (_7512 + _7515) * _7510)) * 2.0)), dot(_7331 - float3(1.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_7553 + _7555) * _7558, (_7553 + _7558) * _7555, (_7555 + _7558) * _7553)) * 2.0)), _7353), _7371), mix(mix(dot(_7331 - float3(0.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_7596 + _7598) * _7601, (_7596 + _7601) * _7598, (_7598 + _7601) * _7596)) * 2.0)), dot(_7331 - float3(1.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_7639 + _7641) * _7644, (_7639 + _7644) * _7641, (_7641 + _7644) * _7639)) * 2.0)), _7353), mix(dot(_7331 - float3(0.0, 1.0, 1.0), float3(-1.0) + (fract(float3((_7682 + _7684) * _7687, (_7682 + _7687) * _7684, (_7684 + _7687) * _7682)) * 2.0)), dot(_7331 - float3(1.0), float3(-1.0) + (fract(float3((_7725 + _7727) * _7730, (_7725 + _7730) * _7727, (_7727 + _7730) * _7725)) * 2.0)), _7353), _7371), _7339.y);
                    _18584 = _18533 + fast::max(float3(0.0), ((_5233 + _18533) * _7257) * fast::clamp(powr(1.019999980926513671875 - abs(_7408), 5.0), 0.0, 1.0));
                    break;
                } while(false);
                bool _7780 = (_1016._m7 & 112) != int(0u);
                bool _7784 = (_1016._m7 & 8) != int(0u);
                bool _7787 = _1016._m14 != 0;
                float _7925 = 1.0 - fast::clamp(_4780 * 0.001953125, 0.0, 1.0);
                float3 _18586;
                float3 _18587;
                _18587 = _18584;
                _18586 = _18530;
                float3 _19476;
                float3 _19477;
                float _19632;
                float _18715;
                for (int _18585 = 0; _18585 < _343._m27; _18715 = _19632, _18587 = _19477, _18586 = _19476, _18585++)
                {
                    float3 _7809 = fast::normalize(_343._m2 * float4(_343._m29[_18585]._m0.xyz, 0.0)).xyz;
                    float _7813 = dot(_7809, _18517);
                    float _18683;
                    if ((_7780 || _7784) || _7787)
                    {
                        _18683 = abs(_7813);
                    }
                    else
                    {
                        _18683 = fast::max(0.0, _7813);
                    }
                    if (_18683 <= 0.0)
                    {
                        _19632 = _18715;
                        _19477 = _18587;
                        _19476 = _18586;
                        continue;
                    }
                    float _18732;
                    if (_343._m29[_18585]._m5 > 0.0)
                    {
                        float _7969 = mix(1.0, _1606.sample(_1606Smplr, (((_3775._m0.xy + (_343._m41.xy * (_343._m41.z - _3775._m0.z))) - _343._m40.xy) * _343._m40.zw), level(0.0)).x, _343._m29[_18585]._m5 * fast::clamp(1.0 - ((_3775._m0.z - _343._m41.z) * _343._m41.w), 0.0, 1.0));
                        if (_7969 <= 0.0)
                        {
                            _19632 = _18715;
                            _19477 = _18587;
                            _19476 = _18586;
                            continue;
                        }
                        _18732 = _7969;
                    }
                    else
                    {
                        _18732 = 1.0;
                    }
                    float _18710;
                    do
                    {
                        if (_343._m29[_18585]._m3 == 0)
                        {
                            _18710 = 1.0;
                            break;
                        }
                        float2 _8021 = float2(1.0) / float2(int3(_1722.get_width(), _1722.get_height(), _1722.get_array_size()).xy);
                        bool _18702;
                        float _18711;
                        int _18686 = 0;
                        for (;;)
                        {
                            if (_18686 < _343._m29[_18585]._m3)
                            {
                                int _8104 = _18686 / 4;
                                int _8106 = spvSMod(_18686, 4);
                                float4 _8122 = _343._m29[_18585]._m7[_18686] * float4(_3775._m0 + (_5179 * _343._m29[_18585]._m2[_8104][_8106]), 1.0);
                                float _8125 = _8122.x * 0.5;
                                float _8126 = _8125 + 0.5;
                                float _8129 = _8122.y * 0.5;
                                float _8130 = 0.5 - _8129;
                                float _8132 = _8122.z;
                                float3 _8133 = float3(_8126, _8130, _8132);
                                float _8149 = _8021.x * 2.0;
                                float _8150 = fast::min(fast::min(_8126, _8130), fast::min(0.5 - _8125, _8129 + 0.5)) - _8149;
                                if ((isunordered(_8150, 0.0) || _8150 < 0.0))
                                {
                                    _18686++;
                                    continue;
                                }
                                float _8198 = float(_343._m29[_18585]._m4 + _18686);
                                int _18687;
                                float _18688;
                                _18688 = 0.0;
                                _18687 = -1;
                                float _18709;
                                for (; _18687 <= 1; _18688 = _18709, _18687++)
                                {
                                    _18709 = _18688;
                                    for (int _18707 = -1; _18707 <= 1; )
                                    {
                                        float4 _8225 = float4(_8133.xy + (float2(float(_18687), float(_18707)) * _8021), _8198, _8132);
                                        _18709 += _1722.sample_compare(_1722Smplr, _8225.xy, uint(rint(_8225.z)), _8132);
                                        _18707++;
                                        continue;
                                    }
                                }
                                float _8239 = _18688 * 0.111111111938953399658203125;
                                int _8170 = _18686 + 1;
                                bool _8176 = _343._m29[_18585]._m6 > 0.0;
                                float _18689;
                                if ((_8170 == _343._m29[_18585]._m3) && _8176)
                                {
                                    _18689 = mix(1.0, _8239, fast::clamp(_8150 / _343._m29[_18585]._m6, 0.0, 1.0));
                                }
                                else
                                {
                                    _18689 = _8239;
                                }
                                float _8046 = _8150 * 10.0;
                                bool _8048 = _8046 < 1.0;
                                bool _8055;
                                if (_8048)
                                {
                                    _8055 = _8170 < _343._m29[_18585]._m3;
                                }
                                else
                                {
                                    _8055 = _8048;
                                }
                                float _18699;
                                if (_8055)
                                {
                                    float4 _8264 = _343._m29[_18585]._m7[_8170] * float4(_3775._m0 + (_5179 * _343._m29[_18585]._m2[_8170 / 4][spvSMod(_8170, 4)]), 1.0);
                                    float _8267 = _8264.x * 0.5;
                                    float _8268 = _8267 + 0.5;
                                    float _8271 = _8264.y * 0.5;
                                    float _8272 = 0.5 - _8271;
                                    float _8274 = _8264.z;
                                    float3 _8275 = float3(_8268, _8272, _8274);
                                    float _8292 = fast::min(fast::min(_8268, _8272), fast::min(0.5 - _8267, _8271 + 0.5)) - _8149;
                                    float _18700;
                                    if (_8292 >= 0.0)
                                    {
                                        float _8340 = float(_343._m29[_18585]._m4 + _8170);
                                        int _18694;
                                        float _18695;
                                        _18695 = 0.0;
                                        _18694 = -1;
                                        float _18706;
                                        for (; _18694 <= 1; _18695 = _18706, _18694++)
                                        {
                                            _18706 = _18695;
                                            for (int _18704 = -1; _18704 <= 1; )
                                            {
                                                float4 _8367 = float4(_8275.xy + (float2(float(_18694), float(_18704)) * _8021), _8340, _8274);
                                                _18706 += _1722.sample_compare(_1722Smplr, _8367.xy, uint(rint(_8367.z)), _8274);
                                                _18704++;
                                                continue;
                                            }
                                        }
                                        float _8381 = _18695 * 0.111111111938953399658203125;
                                        float _18696;
                                        if (((_18686 + 2) == _343._m29[_18585]._m3) && _8176)
                                        {
                                            _18696 = mix(1.0, _8381, fast::clamp(_8292 / _343._m29[_18585]._m6, 0.0, 1.0));
                                        }
                                        else
                                        {
                                            _18696 = _8381;
                                        }
                                        _18700 = mix(_18696, _18689, _8046);
                                    }
                                    else
                                    {
                                        float _18701;
                                        if (_8176)
                                        {
                                            _18701 = mix(1.0, _18689, _8046);
                                        }
                                        else
                                        {
                                            _18701 = _18689;
                                        }
                                        _18700 = _18701;
                                    }
                                    _18699 = _18700;
                                }
                                else
                                {
                                    _18699 = _18689;
                                }
                                _18711 = _18699;
                                _18702 = true;
                                break;
                            }
                            else
                            {
                                _18711 = _18715;
                                _18702 = false;
                                break;
                            }
                        }
                        if (_18702)
                        {
                            _18710 = _18711;
                            break;
                        }
                        _18710 = 1.0;
                        break;
                    } while(false);
                    float _7855 = _18732 * _18710;
                    if (_7855 <= 0.0)
                    {
                        _19632 = _18710;
                        _19477 = _18587;
                        _19476 = _18586;
                        continue;
                    }
                    bool _7861 = !_7787;
                    bool _7867;
                    if (_7861)
                    {
                        _7867 = _343._m19 != 0;
                    }
                    else
                    {
                        _7867 = _7861;
                    }
                    bool _7873;
                    if (_7867)
                    {
                        _7873 = _4403 != 0.0;
                    }
                    else
                    {
                        _7873 = _7867;
                    }
                    float _18830;
                    if (_7873 && (_7925 > 0.0))
                    {
                        float _18785;
                        do
                        {
                            float3 _8419 = fast::normalize(float3(dot(_7809, _3775._m4), dot(_7809, _3775._m5), dot(_7809, _3775._m3)));
                            float2 _8432 = ((_8419.xy / float2(fast::max(_8419.z, 0.100000001490116119384765625))) * _4403) * _4403;
                            float _8438 = length(_8432) / exp2(_3792.y);
                            float _8540 = fast::clamp((_8438 - 0.5) * 0.666666686534881591796875, 0.0, 1.0);
                            if (_8540 <= 0.0)
                            {
                                _18785 = 1.0;
                                break;
                            }
                            float3 _8547 = float3(_17348, 1.0);
                            float4 _8549 = _992.sample(_992Smplr, _8547.xy, uint(rint(_8547.z)), level(_3792.y));
                            float _8550 = _8549.w;
                            float _8451 = 1.0 - _8550;
                            float _8454 = _8540 * _8451;
                            float _8471 = fast::clamp(ceil(((_8438 * _8454) * 2.0) * _343._m21), 1.0, 16.0 * _343._m21);
                            float3 _8488 = float3((_8432 * _8454) * (float2(1.0) / float2(int3(_992.get_width(), _992.get_height(), _992.get_array_size()).xy)), _8451) / float3(_8471);
                            float _18780;
                            float3 _18783;
                            _18783 = float3(_17348, _8550);
                            _18780 = 0.0;
                            int _18779 = 0;
                            for (;;)
                            {
                                bool _8500 = _18779 < int(_8471);
                                bool _8506;
                                if (_8500)
                                {
                                    _8506 = (_18780 * 32.0) < 1.0;
                                }
                                else
                                {
                                    _8506 = _8500;
                                }
                                if (_8506)
                                {
                                    float3 _8510 = _18783 + _8488;
                                    float3 _8557 = float3(_8510.xy, 1.0);
                                    _18783 = _8510;
                                    _18780 = fast::max(_18780, _992.sample(_992Smplr, _8557.xy, uint(rint(_8557.z)), level(_3792.y)).w - _8510.z);
                                    _18779++;
                                    continue;
                                }
                                else
                                {
                                    break;
                                }
                            }
                            _18785 = fast::clamp(1.0 - (_18780 * 32.0), 0.0, 1.0);
                            break;
                        } while(false);
                        float _7885 = _7855 * mix(1.0, _18785, _7925);
                        if (_7885 <= 0.0)
                        {
                            _19632 = _18710;
                            _19477 = _18587;
                            _19476 = _18586;
                            continue;
                        }
                        _18830 = _7885;
                    }
                    else
                    {
                        _18830 = _7855;
                    }
                    float3 _8580 = (_343._m29[_18585]._m1.xyz * _343._m29[_18585]._m1.w) * _343._m13;
                    float3 _8593 = powr(fast::max(mix(float3(dot(_8580, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _8580, float3(_343._m14)), float3(0.0)), float3(2.2000000476837158203125));
                    _19632 = _18710;
                    _19477 = _18587 + ((_8593 * _18683) * _18830);
                    _19476 = _18586 + (((_8593 * _18830) * _16706.xyz) * powr(fast::max(0.0, dot(fast::normalize(_7809 + _3780), _18517)), _18516.w));
                }
                _18594 = _18586;
                _18589 = _18587;
                _18588 = _5233;
            }
            else
            {
                _18594 = float3(0.0);
                _18589 = float3(0.0);
                _18588 = float3(0.0);
            }
            float3 _18603;
            float3 _18604;
            float3 _18605;
            if (_4782 > 0.0)
            {
                float3 _4820 = float3(_4782);
                bool _8645;
                if (_3714)
                {
                    _8645 = (_1016._m7 & 120) == 0;
                }
                else
                {
                    _8645 = _3714;
                }
                float3 _8648 = fast::normalize(_3775._m1);
                float3 _18591;
                _18591 = float3(0.0);
                float3 _19478;
                for (int _18590 = 0; _18590 < _343._m27; _18591 = _19478, _18590++)
                {
                    float _8661 = dot(_343._m29[_18590]._m0.xyz, _8648);
                    float _18661;
                    if (_8645)
                    {
                        _18661 = fast::max(0.0, _8661);
                    }
                    else
                    {
                        _18661 = abs(_8661);
                    }
                    if (_18661 <= 0.0)
                    {
                        _19478 = _18591;
                        continue;
                    }
                    float _18663;
                    if (_343._m29[_18590]._m5 > 0.0)
                    {
                        _18663 = mix(1.0, _1606.sample(_1606Smplr, (((_3775._m0.xy + (_343._m41.xy * (_343._m41.z - _3775._m0.z))) - _343._m40.xy) * _343._m40.zw), level(0.0)).x, _343._m29[_18590]._m5 * fast::clamp(1.0 - ((_3775._m0.z - _343._m41.z) * _343._m41.w), 0.0, 1.0));
                    }
                    else
                    {
                        _18663 = 1.0;
                    }
                    float _18676;
                    if (_18663 > 0.0)
                    {
                        float _18666;
                        do
                        {
                            int _8777 = _343._m29[_18590]._m3 - 1;
                            if (_8777 < 0)
                            {
                                _18666 = 1.0;
                                break;
                            }
                            float4 _8858 = _343._m29[_18590]._m7[_8777] * float4(_3775._m0 + (_8648 * _343._m29[_18590]._m2[_8777 / 4][spvSMod(_8777, 4)]), 1.0);
                            float _8861 = _8858.x * 0.5;
                            float _8862 = _8861 + 0.5;
                            float _8865 = _8858.y * 0.5;
                            float _8866 = 0.5 - _8865;
                            float _8868 = _8858.z;
                            float _8886 = fast::min(fast::min(_8862, _8866), fast::min(0.5 - _8861, _8865 + 0.5)) - ((float2(1.0) / float2(int3(_1722.get_width(), _1722.get_height(), _1722.get_array_size()).xy)).x * 2.0);
                            if ((isunordered(_8886, 0.0) || _8886 < 0.0))
                            {
                                _18666 = 1.0;
                                break;
                            }
                            float4 _8813 = float4(_8862, _8866, float(_343._m29[_18590]._m4 + _8777), _8868);
                            float _8815 = _1722.sample_compare(_1722Smplr, _8813.xy, uint(rint(_8813.z)), _8868);
                            float _18665;
                            if (_343._m29[_18590]._m6 > 0.0)
                            {
                                _18665 = mix(1.0, _8815, fast::clamp(_8886 / _343._m29[_18590]._m6, 0.0, 1.0));
                            }
                            else
                            {
                                _18665 = _8815;
                            }
                            _18666 = _18665;
                            break;
                        } while(false);
                        _18676 = _18663 * _18666;
                    }
                    else
                    {
                        _18676 = _18663;
                    }
                    float3 _8908 = (_343._m29[_18590]._m1.xyz * _343._m29[_18590]._m1.w) * _343._m13;
                    _19478 = _18591 + ((powr(fast::max(mix(float3(dot(_8908, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _8908, float3(_343._m14)), float3(0.0)), float3(2.2000000476837158203125)) * _18661) * _18676);
                }
                _18605 = mix(_18588, _3775._m9, _4820);
                _18604 = mix(_18589, _3775._m10 + _18591, _4820);
                _18603 = _18594 * (1.0 - _4782);
            }
            else
            {
                _18605 = _18588;
                _18604 = _18589;
                _18603 = _18594;
            }
            float4 _3850 = out.m_3709;
            float3 _8942 = powr(fast::max((powr(fast::max(_3850.xyz, float3(0.0)), float3(2.2000000476837158203125)) * (_18605 + _18604)) + _18603, float3(0.0)), float3(0.4545454680919647216796875));
            out.m_3709.x = _8942.x;
            out.m_3709.y = _8942.y;
            out.m_3709.z = _8942.z;
            float _8950 = _343._m6.w * _343._m34;
            float3 _9024 = transpose(float3x3(_343._m2[0].xyz, _343._m2[1].xyz, _343._m2[2].xyz)) * _343._m2[3].xyz;
            float3 _9025 = -_9024;
            float _8977 = _9025.z;
            float _8981 = fast::min(_8977, _3775._m0.z);
            float _8985 = fast::max(_8977, _3775._m0.z);
            float _8988 = _8985 - _8981;
            float _18652;
            if (_8988 > 1.0)
            {
                _18652 = ((fast::min(_8985, _343._m35) - fast::min(_8981, _343._m35)) + (_343._m37 * (exp((-fast::max(fast::max(_8981, _343._m35) - _343._m35, 0.0)) / _343._m37) - exp((-fast::max(fast::max(_8985, _343._m35) - _343._m35, 0.0)) / _343._m37)))) / _8988;
            }
            else
            {
                _18652 = exp((-fast::max((0.5 * (_8981 + _8985)) - _343._m35, 0.0)) / _343._m37);
            }
            float4 _3871 = out.m_3709;
            float3 _3878 = mix(_3871.xyz, _343._m6.xyz, float3(_8950 * smoothstep(_343._m7.x, fast::max(_343._m7.y, _343._m7.x + 1.0), _3785 * mix(_18652, 1.0, _343._m36))));
            out.m_3709.x = _3878.x;
            out.m_3709.y = _3878.y;
            out.m_3709.z = _3878.z;
            float _18657;
            do
            {
                if (_343._m6.w <= 0.0)
                {
                    _18657 = 0.0;
                    break;
                }
                float _18653;
                do
                {
                    if (_343._m28.y <= 0.0)
                    {
                        _18653 = 0.0;
                        break;
                    }
                    _18653 = smoothstep(_343._m28.x, fast::max(_343._m28.y, _343._m28.x + 1.0), distance(_9025, _3775._m0));
                    break;
                } while(false);
                float _18656;
                do
                {
                    if (_343._m7.w <= 0.0)
                    {
                        _18656 = 0.0;
                        break;
                    }
                    float _18655;
                    _18655 = 0.0;
                    for (int _18654 = 0; _18654 < 16; )
                    {
                        float2 _9192 = mix(_9025.xy, _3775._m0.xy, float2((float(_18654) + 0.5) * 0.0625));
                        float2 _9203 = fast::min(_9192 - _343._m8.xy, _343._m8.zw - _9192);
                        _18655 += (1.0 - smoothstep(0.0, _343._m7.w, fast::min(_9203.x, _9203.y)));
                        _18654++;
                        continue;
                    }
                    _18656 = 1.0 - exp(-(((_18655 * 0.375) * distance(_9025.xy, _3775._m0.xy)) / _343._m7.w));
                    break;
                } while(false);
                _18657 = _343._m6.w * fast::max(_18653, _18656);
                break;
            } while(false);
            if (_18657 > 0.0)
            {
                float4 _3894 = out.m_3709;
                float3 _9243 = fast::normalize(_3775._m0 + _9024);
                float4 _9277 = _915.sample(_915Smplr, float3(-_9243.x, _9243.yz));
                float _9300 = fast::max(dot(_9243, _343._m31.xyz), 0.0);
                float _9304 = 1.0 - abs(_9243.z);
                float _18659;
                do
                {
                    if (_343._m7.z <= 0.0)
                    {
                        _18659 = 0.0;
                        break;
                    }
                    float3 _9359 = fast::normalize(_9243);
                    float _9361 = _9359.z;
                    float _18658;
                    if (_9361 > 0.0)
                    {
                        _18658 = fast::clamp((fast::max(_343._m35 - _8977, 0.0) + (_343._m37 * exp((-fast::max(fast::max(_8977, _343._m35) - _343._m35, 0.0)) / _343._m37))) / (_9361 * _343._m7.y), 0.0, 1.0);
                    }
                    else
                    {
                        _18658 = 1.0;
                    }
                    _18659 = (_8950 * (1.0 - smoothstep(0.0, _343._m7.z, _9361))) * mix(_18658, 1.0, _343._m36);
                    break;
                } while(false);
                float3 _3902 = mix(_3894.xyz, mix((_9277.xyz * _343._m30.xyz) + (_343._m33.xyz * ((((((_9300 * _9300) * _9300) * _9300) * _9304) * _9304) + (0.5 * powr(_9300, 64.0)))), _343._m6.xyz, float3(fast::max(_18659, _343._m6.w * _343._m30.w))), float3(_18657));
                out.m_3709.x = _3902.x;
                out.m_3709.y = _3902.y;
                out.m_3709.z = _3902.z;
            }
        }
        else
        {
            bool _3915 = (_1016._m14 & 6291456) != 0;
            bool _3921;
            if (_3915)
            {
                _3921 = _3023._m2 >= 0;
            }
            else
            {
                _3921 = _3915;
            }
            bool _3929;
            if (_3921)
            {
                _3929 = _3023._m3 != 0;
            }
            else
            {
                _3929 = _3921;
            }
            float2 _17351;
            if (_3921)
            {
                _17351 = gl_FragCoord.xy / float2(_343._m0.zw);
            }
            else
            {
                _17351 = _17348;
            }
            float2 _17358;
            if (_3929)
            {
                float2 _16956 = _17351;
                _16956.x = 1.0 - _17351.x;
                _17358 = _16956;
            }
            else
            {
                _17358 = _17351;
            }
            bool _3961;
            if (_3921)
            {
                _3961 = (_1016._m14 & 16384) == 16384;
            }
            else
            {
                _3961 = _3921;
            }
            float2 _17359;
            if (_3961)
            {
                float3 _3967 = fast::normalize(_3775._m3);
                float3 _9446 = float3(_17348, 1.0);
                float4 _9447 = _992.sample(_992Smplr, _9446.xy, uint(rint(_9446.z)));
                float2 _3999 = (fast::normalize(float3x3(_3775._m4, _3775._m5, _3967) * (((_9447.xyz * 2.0) - float3(1.0)) * float3(_1016._m9, _1016._m9, 1.0))) - _3967).xy * _1016._m23;
                float _4002 = -_3999.y;
                float2 _16959 = _3999;
                _16959.y = _4002;
                float2 _17355;
                if (_3929)
                {
                    _17355 = float2(-_3999.x, _4002);
                }
                else
                {
                    _17355 = _16959;
                }
                _17359 = _17358 + _17355;
            }
            else
            {
                _17359 = _17358;
            }
            float2 _17364;
            if ((_1016._m14 & 32768) == 32768)
            {
                float4 _4045 = _4032.sample(_4032Smplr, (select(_17359, _3775._m6, bool2(_3921)) + float2((float(_343._m11) * _1016._m6.x) * 0.00012500000593718141317367553710938)));
                float2 _4051 = (_4045.xy - float2(0.5)) * _1016._m6.y;
                float2 _17365;
                if (_3921)
                {
                    float2 _4058 = dfdx(_3775._m6);
                    float2 _4062 = dfdy(_3775._m6);
                    float _4065 = _4058.x;
                    float _4067 = _4062.y;
                    float _4070 = _4062.x;
                    float _4072 = _4058.y;
                    float _4074 = (_4065 * _4067) - (_4070 * _4072);
                    float2 _17366;
                    if (abs(_4074) > 9.9999999600419720025001879548654e-13)
                    {
                        float _4085 = _4051.x;
                        float _4090 = _4051.y;
                        float2 _4107 = float2((_4067 * _4085) - (_4070 * _4090), (_4065 * _4090) - (_4072 * _4085)) / float2(_4074);
                        float2 _17362;
                        if (_3929)
                        {
                            float2 _16977 = _4107;
                            _16977.x = -_4107.x;
                            _17362 = _16977;
                        }
                        else
                        {
                            _17362 = _4107;
                        }
                        _17366 = _17359 + (_17362 / float2(_343._m0.zw));
                    }
                    else
                    {
                        _17366 = _17359;
                    }
                    _17365 = _17366;
                }
                else
                {
                    _17365 = _17359 + _4051;
                }
                _17364 = _17365;
            }
            else
            {
                _17364 = _17359;
            }
            float4 _17370;
            if (_3921)
            {
                float3 _4137 = float3(_17364, float(_3023._m2));
                _17370 = float4(_3756.sample(_3756Smplr, _4137.xy, uint(rint(_4137.z))).xyz, 1.0);
            }
            else
            {
                float4 _17371;
                if ((_1016._m14 & 33554432) == 33554432)
                {
                    float3 _9517 = transpose(float3x3(_343._m2[0].xyz, _343._m2[1].xyz, _343._m2[2].xyz)) * _343._m2[3].xyz;
                    float3 _9518 = -_9517;
                    float3 _9473 = fast::normalize(_3775._m0 + _9517);
                    float3 _9478 = faceforward(fast::normalize(_3775._m1), _9473, _3775._m1);
                    float _9483 = fast::clamp(1.0 + dot(_9478, _9473), 0.0, 1.0);
                    float3 _9486 = reflect(_9473, _9478);
                    float4 _9534 = _915.sample(_915Smplr, float3(-_9486.x, _9486.yz));
                    float _9557 = fast::max(dot(_9486, _343._m31.xyz), 0.0);
                    float _9561 = 1.0 - abs(_9486.z);
                    float _17369;
                    do
                    {
                        if (_343._m7.z <= 0.0)
                        {
                            _17369 = 0.0;
                            break;
                        }
                        float3 _9616 = fast::normalize(_9486);
                        float _9618 = _9616.z;
                        float _17368;
                        if (_9618 > 0.0)
                        {
                            float _9622 = _9518.z;
                            _17368 = fast::clamp((fast::max(_343._m35 - _9622, 0.0) + (_343._m37 * exp((-fast::max(fast::max(_9622, _343._m35) - _343._m35, 0.0)) / _343._m37))) / (_9618 * _343._m7.y), 0.0, 1.0);
                        }
                        else
                        {
                            _17368 = 1.0;
                        }
                        _17369 = ((_343._m6.w * _343._m34) * (1.0 - smoothstep(0.0, _343._m7.z, _9618))) * mix(_17368, 1.0, _343._m36);
                        break;
                    } while(false);
                    float3 _9545 = mix((_9534.xyz * _343._m30.xyz) + (_343._m33.xyz * ((((((_9557 * _9557) * _9557) * _9557) * _9561) * _9561) + (0.5 * powr(_9557, 64.0)))), _343._m6.xyz, float3(fast::max(_17369, _343._m6.w * _343._m30.w)));
                    _17371 = float4(_9545, mix(0.07999999821186065673828125, 1.0, (((_9483 * _9483) * _9483) * _9483) * _9483));
                }
                else
                {
                    float4 _17367;
                    do
                    {
                        if ((_1016._m14 & 2048) == 2048)
                        {
                            _17367 = mix(_1149.sample(_1149Smplr, _17364), _1153.sample(_1153Smplr, _17364), float4(_1016._m21));
                            break;
                        }
                        _17367 = _1149.sample(_1149Smplr, _17364);
                        break;
                    } while(false);
                    _17371 = _17367;
                }
                _17370 = _17371;
            }
            float4 _4170 = _17370 * _3775._m8;
            float4 _17374;
            if (_343._m26 == 2)
            {
                float3 _17372;
                do
                {
                    int3 _9780 = clamp(int3(floor(((_3775._m0 - _343._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_343._m5._m3.xyz) - int3(1));
                    int _9807 = (((((_9780.z * int(_343._m5._m3.y)) + _9780.y) * int(_343._m5._m3.x)) + _9780.x) * 2) + 1;
                    if (_1339._m0[_9807] < 3)
                    {
                        _17372 = float3(0.0, 0.20000000298023223876953125, 1.0);
                        break;
                    }
                    else
                    {
                        if (_1339._m0[_9807] < 6)
                        {
                            _17372 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                            break;
                        }
                        else
                        {
                            if (_1339._m0[_9807] < 9)
                            {
                                _17372 = float3(1.0, 0.60000002384185791015625, 0.0);
                                break;
                            }
                        }
                    }
                    _17372 = float3(1.0, 0.100000001490116119384765625, 0.0);
                    break;
                } while(false);
                float3 _9729 = _17372 * (0.5 + dot(_4170.xyz, float3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625)));
                float4 _16989 = _4170;
                _16989.x = _9729.x;
                _16989.y = _9729.y;
                _16989.z = _9729.z;
                _17374 = _16989;
            }
            else
            {
                _17374 = _4170;
            }
            out.m_3709 = _17374;
            if ((_1016._m14 & 65536) == 65536)
            {
                float _9826 = _3785 - _343._m17;
                float _9828 = fast::clamp(_9826 * 0.0078125, 0.0, 1.0);
                float3 _17753;
                float3 _17754;
                float3 _17759;
                if (_9828 < 1.0)
                {
                    float4 _17681;
                    float3 _17682;
                    if ((_1016._m14 & 131072) == 131072)
                    {
                        _17682 = fast::normalize(_3775._m3);
                        _17681 = float4(_17374.xyz, powr(1.0 + _1016._m11, 4.0));
                    }
                    else
                    {
                        float3 _9960 = float3(_17348, 1.0);
                        float3 _9971 = float3(_1016._m9, _1016._m9, 1.0);
                        float3 _9995 = float3(_17348, 2.0);
                        float4 _9996 = _992.sample(_992Smplr, _9995.xy, uint(rint(_9995.z)));
                        float2 _10028;
                        _10028.x = _992.calculate_clamped_lod(_992Smplr, _17348);
                        _10028.y = _992.calculate_unclamped_lod(_992Smplr, _17348);
                        float _10050 = powr(1.0 + (_1016._m11 * _9996.w), 4.0);
                        _17682 = fast::normalize(float3x3(_3775._m4, _3775._m5, _3775._m3) * (((_992.sample(_992Smplr, _9960.xy, uint(rint(_9960.z))).xyz * 2.0) - float3(1.0)) * _9971));
                        _17681 = float4(_9996.xyz * _1016._m10, _10050 * fast::min(1.0 / (1.0 + (_10050 * ((1.0 / fast::clamp(length(((_992.sample(_992Smplr, _9960.xy, uint(rint(_9960.z)), level(0.0)).xyz * 2.0) - float3(1.0)) * _9971), 0.0, 1.0)) - 1.0))), 1.0 / (1.0 + (_10050 * ((1.0 / fast::clamp(length(((_992.sample(_992Smplr, _9960.xy, uint(rint(_9960.z)), level(fast::max(1.0, _10028.x))).xyz * 2.0) - float3(1.0)) * _9971), 0.0, 1.0)) - 1.0)))));
                    }
                    float3 _10102 = powr(fast::max(_17681.xyz, float3(0.0)), float3(2.2000000476837158203125));
                    float4 _17004;
                    _17004.x = _10102.x;
                    _17004.y = _10102.y;
                    _17004.z = _10102.z;
                    float _10110 = fract(sin(dot(_3775._m0, float3(12.98980045318603515625, 78.233001708984375, 45.16400146484375))) * 43758.546875) * 6.28318500518798828125;
                    float _9840 = sin(_10110);
                    float _9842 = cos(_10110);
                    float3 _10225 = fast::normalize(_3775._m1);
                    float _10246 = 0.5 * _10225.z;
                    float4 _10284 = _1428.sample(_1428Smplr, _3775._m7);
                    float4 _10291 = _1428.sample(_1428Smplr, _3775._m7);
                    float _10256 = fast::max(0.25, _10284.y) * (1.0 - (_10291.x * _343._m16));
                    float3 _17684;
                    _17684 = float3(0.0);
                    for (int _17683 = 0; _17683 < _343._m27; )
                    {
                        float3 _10344 = (_343._m29[_17683]._m1.xyz * _343._m29[_17683]._m1.w) * _343._m13;
                        _17684 += (powr(fast::max(mix(float3(dot(_10344, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _10344, float3(_343._m14)), float3(0.0)), float3(2.2000000476837158203125)) * fast::max(_343._m29[_17683]._m0.z, 0.0));
                        _17683++;
                        continue;
                    }
                    float3 _10279 = (powr(fast::max((powr(float3(2.0) + _915.sample(_915Smplr, _10225, level(6.0)).xyz, float3(2.0)) * float3(_343._m12)) * _10256, float3(0.0)), float3(2.2000000476837158203125)) * mix(0.5, 1.0, 0.5 + _10246)) + (((_17684 * float3(0.1500000059604644775390625, 0.1599999964237213134765625, 0.0900000035762786865234375)) * powr(fast::max(float3(_10256), float3(0.0)), float3(2.2000000476837158203125))) * (0.5 - _10246));
                    float3 _17696;
                    float3 _17699;
                    if (_343._m23 == 0)
                    {
                        int3 _10385 = clamp(int3(floor(((_3775._m0 - _343._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_343._m5._m3.xyz) - int3(1));
                        int _10406 = ((((_10385.z * int(_343._m5._m3.y)) + _10385.y) * int(_343._m5._m3.x)) + _10385.x) * 2;
                        int _10412 = _10406 + 1;
                        float3 _17697;
                        float3 _17700;
                        _17700 = float3(0.0);
                        _17697 = float3(0.0);
                        float3 _18442;
                        float3 _18443;
                        for (int _17685 = 0; _17685 < _1339._m0[_10412]; _17700 = _18443, _17697 = _18442, _17685++)
                        {
                            int _10155 = _1339._m0[_10406] + _17685;
                            do
                            {
                                float3 _10452 = _2986._m1[_1356._m0[_10155]]._m0.xyz - _3775._m0;
                                float _10461 = fast::clamp(1.0 - (length(_10452) / _2986._m1[_1356._m0[_10155]]._m0.w), 0.0, 1.0);
                                if (_10461 <= 0.0)
                                {
                                    _18443 = _17700;
                                    _18442 = _17697;
                                    break;
                                }
                                float3 _10475 = fast::normalize(_343._m2 * float4(_10452, 0.0)).xyz;
                                bool _10486 = _1016._m14 != 0;
                                float _10490 = dot(_10475, _17682);
                                float _18258;
                                if ((((_1016._m7 & 112) != int(0u)) || ((_1016._m7 & 8) != int(0u))) || _10486)
                                {
                                    _18258 = abs(_10490);
                                }
                                else
                                {
                                    _18258 = fast::max(0.0, _10490);
                                }
                                if ((_10461 * _18258) <= 0.0)
                                {
                                    _18443 = _17700;
                                    _18442 = _17697;
                                    break;
                                }
                                float3 _10582 = (_2986._m1[_1356._m0[_10155]]._m1.xyz * _2986._m1[_1356._m0[_10155]]._m1.w) * _343._m13;
                                float3 _10595 = powr(fast::max(mix(float3(dot(_10582, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _10582, float3(_343._m14)) * _10461, float3(0.0)), float3(2.2000000476837158203125));
                                float _18316;
                                do
                                {
                                    if (_2986._m1[_1356._m0[_10155]]._m2.x < 0.0)
                                    {
                                        _18316 = 1.0;
                                        break;
                                    }
                                    float2 _10658 = float2(int2(_2164.get_width(), _2164.get_height()));
                                    float2 _10665 = _2986._m1[_1356._m0[_10155]]._m2 / _10658;
                                    float3 _10675 = _3775._m0 - _2986._m1[_1356._m0[_10155]]._m0.xyz;
                                    float _10687 = ((_2986._m1[_1356._m0[_10155]]._m0.w * 3.0) * (length(_10675) / _2986._m1[_1356._m0[_10155]]._m0.w)) * 0.004999999888241291046142578125;
                                    float3 _10709 = (_3775._m0 + ((_3775._m1 * _10687) * (1.0 - fast::max(dot(_3775._m1, fast::normalize(-_10675)), 0.0)))) - _2986._m1[_1356._m0[_10155]]._m0.xyz;
                                    float _10715 = length(_10709) / _2986._m1[_1356._m0[_10155]]._m0.w;
                                    float3 _10846 = abs(_10709);
                                    float _10848 = _10846.x;
                                    float _10850 = _10846.y;
                                    bool _10851 = _10848 >= _10850;
                                    bool _10859;
                                    if (_10851)
                                    {
                                        _10859 = _10848 >= _10846.z;
                                    }
                                    else
                                    {
                                        _10859 = _10851;
                                    }
                                    int _18261;
                                    if (_10859)
                                    {
                                        _18261 = (_10709.x > 0.0) ? 0 : 1;
                                    }
                                    else
                                    {
                                        bool _10885 = _10850 >= _10848;
                                        bool _10893;
                                        if (_10885)
                                        {
                                            _10893 = _10850 >= _10846.z;
                                        }
                                        else
                                        {
                                            _10893 = _10885;
                                        }
                                        int _18263;
                                        if (_10893)
                                        {
                                            _18263 = (_10709.y > 0.0) ? 2 : 3;
                                        }
                                        else
                                        {
                                            _18263 = (_10709.z > 0.0) ? 4 : 5;
                                        }
                                        _18261 = _18263;
                                    }
                                    float3 _18266;
                                    float3 _18271;
                                    if (_18261 == 0)
                                    {
                                        _18271 = float3(0.0, -1.0, 0.0);
                                        _18266 = float3(0.0, 0.0, -1.0);
                                    }
                                    else
                                    {
                                        float3 _18267;
                                        float3 _18272;
                                        if (_18261 == 1)
                                        {
                                            _18272 = float3(0.0, -1.0, 0.0);
                                            _18267 = float3(0.0, 0.0, 1.0);
                                        }
                                        else
                                        {
                                            float3 _18268;
                                            float3 _18273;
                                            if (_18261 == 2)
                                            {
                                                _18273 = float3(0.0, 0.0, 1.0);
                                                _18268 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                bool _10957 = _18261 == 3;
                                                float3 _18269;
                                                if (_10957)
                                                {
                                                    _18269 = float3(1.0, 0.0, 0.0);
                                                }
                                                else
                                                {
                                                    _18269 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_18261 == 4));
                                                }
                                                _18273 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_10957));
                                                _18268 = _18269;
                                            }
                                            _18272 = _18273;
                                            _18267 = _18268;
                                        }
                                        _18271 = _18272;
                                        _18266 = _18267;
                                    }
                                    float2 _10727 = float2(0.5) / _10658;
                                    float2 _10730 = _10665 + _10727;
                                    float2 _10736 = (_10665 + float2(0.03125)) - _10727;
                                    float _10743 = _10461 * fast::clamp(1.0 - (_3785 * 0.00048828125), 0.0, 1.0);
                                    int _18276;
                                    if (_10743 > 0.300000011920928955078125)
                                    {
                                        _18276 = 1;
                                    }
                                    else
                                    {
                                        _18276 = (_10743 > 0.100000001490116119384765625) ? 2 : 4;
                                    }
                                    int _10756 = max(1, (_343._m18 / _18276));
                                    float _18278;
                                    _18278 = 0.0;
                                    float _10830;
                                    for (int _18277 = 0; _18277 < _10756; _18278 = _10830, _18277++)
                                    {
                                        float3 _10802 = _10709 + (((_18266 * ((_9842 * _2431[_18277].x) - (_9840 * _2431[_18277].y))) - (_18271 * ((_9840 * _2431[_18277].x) + (_9842 * _2431[_18277].y)))) * _10687);
                                        float3 _10974 = abs(_10802);
                                        float _10976 = _10974.x;
                                        float _10978 = _10974.y;
                                        bool _10979 = _10976 >= _10978;
                                        bool _10987;
                                        if (_10979)
                                        {
                                            _10987 = _10976 >= _10974.z;
                                        }
                                        else
                                        {
                                            _10987 = _10979;
                                        }
                                        float _18279;
                                        float _18284;
                                        float _18289;
                                        int _18294;
                                        if (_10987)
                                        {
                                            bool _10993 = _10802.x > 0.0;
                                            float _18280;
                                            if (_10993)
                                            {
                                                _18280 = -_10802.z;
                                            }
                                            else
                                            {
                                                _18280 = _10802.z;
                                            }
                                            _18294 = _10993 ? 0 : 1;
                                            _18289 = _10976;
                                            _18284 = -_10802.y;
                                            _18279 = _18280;
                                        }
                                        else
                                        {
                                            bool _11013 = _10978 >= _10976;
                                            bool _11021;
                                            if (_11013)
                                            {
                                                _11021 = _10978 >= _10974.z;
                                            }
                                            else
                                            {
                                                _11021 = _11013;
                                            }
                                            float _18281;
                                            float _18286;
                                            float _18291;
                                            int _18296;
                                            if (_11021)
                                            {
                                                bool _11027 = _10802.y > 0.0;
                                                float _18287;
                                                if (_11027)
                                                {
                                                    _18287 = _10802.z;
                                                }
                                                else
                                                {
                                                    _18287 = -_10802.z;
                                                }
                                                _18296 = _11027 ? 2 : 3;
                                                _18291 = _10978;
                                                _18286 = _18287;
                                                _18281 = _10802.x;
                                            }
                                            else
                                            {
                                                bool _11045 = _10802.z > 0.0;
                                                float _18283;
                                                if (_11045)
                                                {
                                                    _18283 = _10802.x;
                                                }
                                                else
                                                {
                                                    _18283 = -_10802.x;
                                                }
                                                _18296 = _11045 ? 4 : 5;
                                                _18291 = _10974.z;
                                                _18286 = -_10802.y;
                                                _18281 = _18283;
                                            }
                                            _18294 = _18296;
                                            _18289 = _18291;
                                            _18284 = _18286;
                                            _18279 = _18281;
                                        }
                                        float2 _11070 = (float2(_18279, _18284) / float2(2.0 * _18289)) + float2(0.5);
                                        _11070.y = 1.0 - _11070.y;
                                        float3 _10826 = float3(fast::clamp(_10665 + (_11070 * float2(0.03125)), _10730, _10736), _10715);
                                        float _18299;
                                        do
                                        {
                                            if (_18294 == 0)
                                            {
                                                _18299 = _2164.sample_compare(_2164Smplr, _10826.xy, _10715);
                                                break;
                                            }
                                            else
                                            {
                                                if (_18294 == 1)
                                                {
                                                    _18299 = _2175.sample_compare(_2175Smplr, _10826.xy, _10715);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_18294 == 2)
                                                    {
                                                        _18299 = _2186.sample_compare(_2186Smplr, _10826.xy, _10715);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_18294 == 3)
                                                        {
                                                            _18299 = _2197.sample_compare(_2197Smplr, _10826.xy, _10715);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            if (_18294 == 4)
                                                            {
                                                                _18299 = _2208.sample_compare(_2208Smplr, _10826.xy, _10715);
                                                                break;
                                                            }
                                                            else
                                                            {
                                                                _18299 = _2215.sample_compare(_2215Smplr, _10826.xy, _10715);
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
                                        _10830 = _18278 + _18299;
                                    }
                                    _18316 = _18278 / float(_10756);
                                    break;
                                } while(false);
                                if (_18316 <= 0.0)
                                {
                                    _18443 = _17700;
                                    _18442 = _17697;
                                    break;
                                }
                                bool _10523 = !_10486;
                                bool _10529;
                                if (_10523)
                                {
                                    _10529 = _343._m19 != 0;
                                }
                                else
                                {
                                    _10529 = _10523;
                                }
                                float _18429;
                                if (_10529)
                                {
                                    float _18396;
                                    do
                                    {
                                        float3 _11164 = fast::normalize(float3(dot(_10475, _3775._m4), dot(_10475, _3775._m5), dot(_10475, _3775._m3)));
                                        float2 _11177 = ((_11164.xy / float2(fast::max(_11164.z, 0.100000001490116119384765625))) * _4403) * _4403;
                                        float _11183 = length(_11177) / exp2(_3792.y);
                                        float _11285 = fast::clamp((_11183 - 0.5) * 0.666666686534881591796875, 0.0, 1.0);
                                        if (_11285 <= 0.0)
                                        {
                                            _18396 = 1.0;
                                            break;
                                        }
                                        float3 _11292 = float3(_17348, 1.0);
                                        float4 _11294 = _992.sample(_992Smplr, _11292.xy, uint(rint(_11292.z)), level(_3792.y));
                                        float _11295 = _11294.w;
                                        float _11196 = 1.0 - _11295;
                                        float _11199 = _11285 * _11196;
                                        float _11216 = fast::clamp(ceil(((_11183 * _11199) * 2.0) * _343._m21), 1.0, 16.0 * _343._m21);
                                        float3 _11233 = float3((_11177 * _11199) * (float2(1.0) / float2(int3(_992.get_width(), _992.get_height(), _992.get_array_size()).xy)), _11196) / float3(_11216);
                                        float _18391;
                                        float3 _18394;
                                        _18394 = float3(_17348, _11295);
                                        _18391 = 0.0;
                                        int _18390 = 0;
                                        for (;;)
                                        {
                                            bool _11245 = _18390 < int(_11216);
                                            bool _11251;
                                            if (_11245)
                                            {
                                                _11251 = (_18391 * 32.0) < 1.0;
                                            }
                                            else
                                            {
                                                _11251 = _11245;
                                            }
                                            if (_11251)
                                            {
                                                float3 _11255 = _18394 + _11233;
                                                float3 _11302 = float3(_11255.xy, 1.0);
                                                _18394 = _11255;
                                                _18391 = fast::max(_18391, _992.sample(_992Smplr, _11302.xy, uint(rint(_11302.z)), level(_3792.y)).w - _11255.z);
                                                _18390++;
                                                continue;
                                            }
                                            else
                                            {
                                                break;
                                            }
                                        }
                                        _18396 = fast::clamp(1.0 - (_18391 * 32.0), 0.0, 1.0);
                                        break;
                                    } while(false);
                                    float _10536 = _18316 * _18396;
                                    if (_10536 <= 0.0)
                                    {
                                        _18443 = _17700;
                                        _18442 = _17697;
                                        break;
                                    }
                                    _18429 = _10536;
                                }
                                else
                                {
                                    _18429 = _18316;
                                }
                                _18443 = _17700 + ((_10595 * _18258) * _18429);
                                _18442 = _17697 + (((_10595 * _18429) * _17004.xyz) * powr(fast::max(0.0, dot(fast::normalize(_10475 + _3780), _17682)), _17681.w));
                                break;
                            } while(false);
                        }
                        _17699 = _17700;
                        _17696 = _17697;
                    }
                    else
                    {
                        _17699 = float3(0.0);
                        _17696 = float3(0.0);
                    }
                    float3 _17695;
                    float3 _17698;
                    _17698 = _17699;
                    _17695 = _17696;
                    spvUnsafeArray<uint4, 4> _10123;
                    float3 _19282;
                    float3 _19283;
                    for (int _17686 = 0; _17686 < _3016._m0; _17698 = _19283, _17695 = _19282, _17686++)
                    {
                        _10123[0] = _3023._m1[0u];
                        _10123[1] = _3023._m1[1u];
                        _10123[2] = _3023._m1[2u];
                        _10123[3] = _3023._m1[3u];
                        if ((_10123[_17686 >> 7][(_17686 >> 5) & 3] & (1u << uint(_17686 & 31))) != 0u)
                        {
                            float3 _18225;
                            float3 _18226;
                            do
                            {
                                float3 _11378 = _3016._m1[_17686]._m0.xyz - _3775._m0;
                                float _11387 = fast::clamp(1.0 - (length(_11378) / _3016._m1[_17686]._m0.w), 0.0, 1.0);
                                if (_11387 <= 0.0)
                                {
                                    _18226 = _17698;
                                    _18225 = _17695;
                                    break;
                                }
                                float3 _11401 = fast::normalize(_343._m2 * float4(_11378, 0.0)).xyz;
                                bool _11412 = _1016._m14 != 0;
                                float _11416 = dot(_11401, _17682);
                                float _18041;
                                if ((((_1016._m7 & 112) != int(0u)) || ((_1016._m7 & 8) != int(0u))) || _11412)
                                {
                                    _18041 = abs(_11416);
                                }
                                else
                                {
                                    _18041 = fast::max(0.0, _11416);
                                }
                                if ((_11387 * _18041) <= 0.0)
                                {
                                    _18226 = _17698;
                                    _18225 = _17695;
                                    break;
                                }
                                float3 _11508 = (_3016._m1[_17686]._m1.xyz * _3016._m1[_17686]._m1.w) * _343._m13;
                                float3 _11521 = powr(fast::max(mix(float3(dot(_11508, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _11508, float3(_343._m14)) * _11387, float3(0.0)), float3(2.2000000476837158203125));
                                float _18099;
                                do
                                {
                                    if (_3016._m1[_17686]._m2.x < 0.0)
                                    {
                                        _18099 = 1.0;
                                        break;
                                    }
                                    float2 _11584 = float2(int2(_2164.get_width(), _2164.get_height()));
                                    float2 _11591 = _3016._m1[_17686]._m2 / _11584;
                                    float3 _11601 = _3775._m0 - _3016._m1[_17686]._m0.xyz;
                                    float _11613 = ((_3016._m1[_17686]._m0.w * 3.0) * (length(_11601) / _3016._m1[_17686]._m0.w)) * 0.004999999888241291046142578125;
                                    float3 _11635 = (_3775._m0 + ((_3775._m1 * _11613) * (1.0 - fast::max(dot(_3775._m1, fast::normalize(-_11601)), 0.0)))) - _3016._m1[_17686]._m0.xyz;
                                    float _11641 = length(_11635) / _3016._m1[_17686]._m0.w;
                                    float3 _11772 = abs(_11635);
                                    float _11774 = _11772.x;
                                    float _11776 = _11772.y;
                                    bool _11777 = _11774 >= _11776;
                                    bool _11785;
                                    if (_11777)
                                    {
                                        _11785 = _11774 >= _11772.z;
                                    }
                                    else
                                    {
                                        _11785 = _11777;
                                    }
                                    int _18044;
                                    if (_11785)
                                    {
                                        _18044 = (_11635.x > 0.0) ? 0 : 1;
                                    }
                                    else
                                    {
                                        bool _11811 = _11776 >= _11774;
                                        bool _11819;
                                        if (_11811)
                                        {
                                            _11819 = _11776 >= _11772.z;
                                        }
                                        else
                                        {
                                            _11819 = _11811;
                                        }
                                        int _18046;
                                        if (_11819)
                                        {
                                            _18046 = (_11635.y > 0.0) ? 2 : 3;
                                        }
                                        else
                                        {
                                            _18046 = (_11635.z > 0.0) ? 4 : 5;
                                        }
                                        _18044 = _18046;
                                    }
                                    float3 _18049;
                                    float3 _18054;
                                    if (_18044 == 0)
                                    {
                                        _18054 = float3(0.0, -1.0, 0.0);
                                        _18049 = float3(0.0, 0.0, -1.0);
                                    }
                                    else
                                    {
                                        float3 _18050;
                                        float3 _18055;
                                        if (_18044 == 1)
                                        {
                                            _18055 = float3(0.0, -1.0, 0.0);
                                            _18050 = float3(0.0, 0.0, 1.0);
                                        }
                                        else
                                        {
                                            float3 _18051;
                                            float3 _18056;
                                            if (_18044 == 2)
                                            {
                                                _18056 = float3(0.0, 0.0, 1.0);
                                                _18051 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                bool _11883 = _18044 == 3;
                                                float3 _18052;
                                                if (_11883)
                                                {
                                                    _18052 = float3(1.0, 0.0, 0.0);
                                                }
                                                else
                                                {
                                                    _18052 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_18044 == 4));
                                                }
                                                _18056 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_11883));
                                                _18051 = _18052;
                                            }
                                            _18055 = _18056;
                                            _18050 = _18051;
                                        }
                                        _18054 = _18055;
                                        _18049 = _18050;
                                    }
                                    float2 _11653 = float2(0.5) / _11584;
                                    float2 _11656 = _11591 + _11653;
                                    float2 _11662 = (_11591 + float2(0.03125)) - _11653;
                                    float _11669 = _11387 * fast::clamp(1.0 - (_3785 * 0.00048828125), 0.0, 1.0);
                                    int _18059;
                                    if (_11669 > 0.300000011920928955078125)
                                    {
                                        _18059 = 1;
                                    }
                                    else
                                    {
                                        _18059 = (_11669 > 0.100000001490116119384765625) ? 2 : 4;
                                    }
                                    int _11682 = max(1, (_343._m18 / _18059));
                                    float _18061;
                                    _18061 = 0.0;
                                    float _11756;
                                    for (int _18060 = 0; _18060 < _11682; _18061 = _11756, _18060++)
                                    {
                                        float3 _11728 = _11635 + (((_18049 * ((_9842 * _2431[_18060].x) - (_9840 * _2431[_18060].y))) - (_18054 * ((_9840 * _2431[_18060].x) + (_9842 * _2431[_18060].y)))) * _11613);
                                        float3 _11900 = abs(_11728);
                                        float _11902 = _11900.x;
                                        float _11904 = _11900.y;
                                        bool _11905 = _11902 >= _11904;
                                        bool _11913;
                                        if (_11905)
                                        {
                                            _11913 = _11902 >= _11900.z;
                                        }
                                        else
                                        {
                                            _11913 = _11905;
                                        }
                                        float _18062;
                                        float _18067;
                                        float _18072;
                                        int _18077;
                                        if (_11913)
                                        {
                                            bool _11919 = _11728.x > 0.0;
                                            float _18063;
                                            if (_11919)
                                            {
                                                _18063 = -_11728.z;
                                            }
                                            else
                                            {
                                                _18063 = _11728.z;
                                            }
                                            _18077 = _11919 ? 0 : 1;
                                            _18072 = _11902;
                                            _18067 = -_11728.y;
                                            _18062 = _18063;
                                        }
                                        else
                                        {
                                            bool _11939 = _11904 >= _11902;
                                            bool _11947;
                                            if (_11939)
                                            {
                                                _11947 = _11904 >= _11900.z;
                                            }
                                            else
                                            {
                                                _11947 = _11939;
                                            }
                                            float _18064;
                                            float _18069;
                                            float _18074;
                                            int _18079;
                                            if (_11947)
                                            {
                                                bool _11953 = _11728.y > 0.0;
                                                float _18070;
                                                if (_11953)
                                                {
                                                    _18070 = _11728.z;
                                                }
                                                else
                                                {
                                                    _18070 = -_11728.z;
                                                }
                                                _18079 = _11953 ? 2 : 3;
                                                _18074 = _11904;
                                                _18069 = _18070;
                                                _18064 = _11728.x;
                                            }
                                            else
                                            {
                                                bool _11971 = _11728.z > 0.0;
                                                float _18066;
                                                if (_11971)
                                                {
                                                    _18066 = _11728.x;
                                                }
                                                else
                                                {
                                                    _18066 = -_11728.x;
                                                }
                                                _18079 = _11971 ? 4 : 5;
                                                _18074 = _11900.z;
                                                _18069 = -_11728.y;
                                                _18064 = _18066;
                                            }
                                            _18077 = _18079;
                                            _18072 = _18074;
                                            _18067 = _18069;
                                            _18062 = _18064;
                                        }
                                        float2 _11996 = (float2(_18062, _18067) / float2(2.0 * _18072)) + float2(0.5);
                                        _11996.y = 1.0 - _11996.y;
                                        float3 _11752 = float3(fast::clamp(_11591 + (_11996 * float2(0.03125)), _11656, _11662), _11641);
                                        float _18082;
                                        do
                                        {
                                            if (_18077 == 0)
                                            {
                                                _18082 = _2164.sample_compare(_2164Smplr, _11752.xy, _11641);
                                                break;
                                            }
                                            else
                                            {
                                                if (_18077 == 1)
                                                {
                                                    _18082 = _2175.sample_compare(_2175Smplr, _11752.xy, _11641);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_18077 == 2)
                                                    {
                                                        _18082 = _2186.sample_compare(_2186Smplr, _11752.xy, _11641);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_18077 == 3)
                                                        {
                                                            _18082 = _2197.sample_compare(_2197Smplr, _11752.xy, _11641);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            if (_18077 == 4)
                                                            {
                                                                _18082 = _2208.sample_compare(_2208Smplr, _11752.xy, _11641);
                                                                break;
                                                            }
                                                            else
                                                            {
                                                                _18082 = _2215.sample_compare(_2215Smplr, _11752.xy, _11641);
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
                                        _11756 = _18061 + _18082;
                                    }
                                    _18099 = _18061 / float(_11682);
                                    break;
                                } while(false);
                                if (_18099 <= 0.0)
                                {
                                    _18226 = _17698;
                                    _18225 = _17695;
                                    break;
                                }
                                bool _11449 = !_11412;
                                bool _11455;
                                if (_11449)
                                {
                                    _11455 = _343._m19 != 0;
                                }
                                else
                                {
                                    _11455 = _11449;
                                }
                                float _18212;
                                if (_11455)
                                {
                                    float _18179;
                                    do
                                    {
                                        float3 _12090 = fast::normalize(float3(dot(_11401, _3775._m4), dot(_11401, _3775._m5), dot(_11401, _3775._m3)));
                                        float2 _12103 = ((_12090.xy / float2(fast::max(_12090.z, 0.100000001490116119384765625))) * _4403) * _4403;
                                        float _12109 = length(_12103) / exp2(_3792.y);
                                        float _12211 = fast::clamp((_12109 - 0.5) * 0.666666686534881591796875, 0.0, 1.0);
                                        if (_12211 <= 0.0)
                                        {
                                            _18179 = 1.0;
                                            break;
                                        }
                                        float3 _12218 = float3(_17348, 1.0);
                                        float4 _12220 = _992.sample(_992Smplr, _12218.xy, uint(rint(_12218.z)), level(_3792.y));
                                        float _12221 = _12220.w;
                                        float _12122 = 1.0 - _12221;
                                        float _12125 = _12211 * _12122;
                                        float _12142 = fast::clamp(ceil(((_12109 * _12125) * 2.0) * _343._m21), 1.0, 16.0 * _343._m21);
                                        float3 _12159 = float3((_12103 * _12125) * (float2(1.0) / float2(int3(_992.get_width(), _992.get_height(), _992.get_array_size()).xy)), _12122) / float3(_12142);
                                        float _18174;
                                        float3 _18177;
                                        _18177 = float3(_17348, _12221);
                                        _18174 = 0.0;
                                        int _18173 = 0;
                                        for (;;)
                                        {
                                            bool _12171 = _18173 < int(_12142);
                                            bool _12177;
                                            if (_12171)
                                            {
                                                _12177 = (_18174 * 32.0) < 1.0;
                                            }
                                            else
                                            {
                                                _12177 = _12171;
                                            }
                                            if (_12177)
                                            {
                                                float3 _12181 = _18177 + _12159;
                                                float3 _12228 = float3(_12181.xy, 1.0);
                                                _18177 = _12181;
                                                _18174 = fast::max(_18174, _992.sample(_992Smplr, _12228.xy, uint(rint(_12228.z)), level(_3792.y)).w - _12181.z);
                                                _18173++;
                                                continue;
                                            }
                                            else
                                            {
                                                break;
                                            }
                                        }
                                        _18179 = fast::clamp(1.0 - (_18174 * 32.0), 0.0, 1.0);
                                        break;
                                    } while(false);
                                    float _11462 = _18099 * _18179;
                                    if (_11462 <= 0.0)
                                    {
                                        _18226 = _17698;
                                        _18225 = _17695;
                                        break;
                                    }
                                    _18212 = _11462;
                                }
                                else
                                {
                                    _18212 = _18099;
                                }
                                _18226 = _17698 + ((_11521 * _18041) * _18212);
                                _18225 = _17695 + (((_11521 * _18212) * _17004.xyz) * powr(fast::max(0.0, dot(fast::normalize(_11401 + _3780), _17682)), _17681.w));
                                break;
                            } while(false);
                            _19283 = _18226;
                            _19282 = _18225;
                        }
                        else
                        {
                            _19283 = _17698;
                            _19282 = _17695;
                        }
                    }
                    float3 _17749;
                    do
                    {
                        float4 _12351 = _1413.sample(_1413Smplr, _3775._m7);
                        float3 _12359 = ((_12351.xyz * 2.0) - float3(1.0)) * _343._m15;
                        float _12277 = length(_12359);
                        if (_12277 == 0.0)
                        {
                            _17749 = _17698;
                            break;
                        }
                        float _12303 = _12277 * ((dot(_3775._m3, fast::normalize(float3x3(_343._m2[0].xyz, _343._m2[1].xyz, _343._m2[2].xyz) * _12359)) < (-0.25)) ? 0.25 : 1.0);
                        if (_12303 == 0.0)
                        {
                            _17749 = _17698;
                            break;
                        }
                        float3 _12319 = (_3775._m0 * 0.0500000007450580596923828125) + float3(float(_343._m11) * 0.0005000000237487256526947021484375);
                        float3 _12374 = floor(_12319);
                        float3 _12377 = _12319 - _12374;
                        float3 _12385 = (_12377 * _12377) * (float3(3.0) - (_12377 * 2.0));
                        float3 _12459 = fract(_12374 * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _12468 = _12459 + float3(dot(_12459, _12459.yxz + float3(19.1900005340576171875)));
                        float _12470 = _12468.x;
                        float _12472 = _12468.y;
                        float _12475 = _12468.z;
                        float3 _12502 = fract((_12374 + float3(1.0, 0.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _12511 = _12502 + float3(dot(_12502, _12502.yxz + float3(19.1900005340576171875)));
                        float _12513 = _12511.x;
                        float _12515 = _12511.y;
                        float _12518 = _12511.z;
                        float _12399 = _12385.x;
                        float3 _12545 = fract((_12374 + float3(0.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _12554 = _12545 + float3(dot(_12545, _12545.yxz + float3(19.1900005340576171875)));
                        float _12556 = _12554.x;
                        float _12558 = _12554.y;
                        float _12561 = _12554.z;
                        float3 _12588 = fract((_12374 + float3(1.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _12597 = _12588 + float3(dot(_12588, _12588.yxz + float3(19.1900005340576171875)));
                        float _12599 = _12597.x;
                        float _12601 = _12597.y;
                        float _12604 = _12597.z;
                        float _12417 = _12385.z;
                        float3 _12631 = fract((_12374 + float3(0.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _12640 = _12631 + float3(dot(_12631, _12631.yxz + float3(19.1900005340576171875)));
                        float _12642 = _12640.x;
                        float _12644 = _12640.y;
                        float _12647 = _12640.z;
                        float3 _12674 = fract((_12374 + float3(1.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _12683 = _12674 + float3(dot(_12674, _12674.yxz + float3(19.1900005340576171875)));
                        float _12685 = _12683.x;
                        float _12687 = _12683.y;
                        float _12690 = _12683.z;
                        float3 _12717 = fract((_12374 + float3(0.0, 1.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _12726 = _12717 + float3(dot(_12717, _12717.yxz + float3(19.1900005340576171875)));
                        float _12728 = _12726.x;
                        float _12730 = _12726.y;
                        float _12733 = _12726.z;
                        float3 _12760 = fract((_12374 + float3(1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _12769 = _12760 + float3(dot(_12760, _12760.yxz + float3(19.1900005340576171875)));
                        float _12771 = _12769.x;
                        float _12773 = _12769.y;
                        float _12776 = _12769.z;
                        float _12454 = mix(mix(mix(dot(_12377, float3(-1.0) + (fract(float3((_12470 + _12472) * _12475, (_12470 + _12475) * _12472, (_12472 + _12475) * _12470)) * 2.0)), dot(_12377 - float3(1.0, 0.0, 0.0), float3(-1.0) + (fract(float3((_12513 + _12515) * _12518, (_12513 + _12518) * _12515, (_12515 + _12518) * _12513)) * 2.0)), _12399), mix(dot(_12377 - float3(0.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_12556 + _12558) * _12561, (_12556 + _12561) * _12558, (_12558 + _12561) * _12556)) * 2.0)), dot(_12377 - float3(1.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_12599 + _12601) * _12604, (_12599 + _12604) * _12601, (_12601 + _12604) * _12599)) * 2.0)), _12399), _12417), mix(mix(dot(_12377 - float3(0.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_12642 + _12644) * _12647, (_12642 + _12647) * _12644, (_12644 + _12647) * _12642)) * 2.0)), dot(_12377 - float3(1.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_12685 + _12687) * _12690, (_12685 + _12690) * _12687, (_12687 + _12690) * _12685)) * 2.0)), _12399), mix(dot(_12377 - float3(0.0, 1.0, 1.0), float3(-1.0) + (fract(float3((_12728 + _12730) * _12733, (_12728 + _12733) * _12730, (_12730 + _12733) * _12728)) * 2.0)), dot(_12377 - float3(1.0), float3(-1.0) + (fract(float3((_12771 + _12773) * _12776, (_12771 + _12776) * _12773, (_12773 + _12776) * _12771)) * 2.0)), _12399), _12417), _12385.y);
                        _17749 = _17698 + fast::max(float3(0.0), ((_10279 + _17698) * _12303) * fast::clamp(powr(1.019999980926513671875 - abs(_12454), 5.0), 0.0, 1.0));
                        break;
                    } while(false);
                    bool _12826 = (_1016._m7 & 112) != int(0u);
                    bool _12830 = (_1016._m7 & 8) != int(0u);
                    bool _12833 = _1016._m14 != 0;
                    float _12971 = 1.0 - fast::clamp(_9826 * 0.001953125, 0.0, 1.0);
                    float3 _17751;
                    float3 _17752;
                    _17752 = _17749;
                    _17751 = _17695;
                    float3 _19296;
                    float3 _19297;
                    float _19452;
                    float _17899;
                    for (int _17750 = 0; _17750 < _343._m27; _17899 = _19452, _17752 = _19297, _17751 = _19296, _17750++)
                    {
                        float3 _12855 = fast::normalize(_343._m2 * float4(_343._m29[_17750]._m0.xyz, 0.0)).xyz;
                        float _12859 = dot(_12855, _17682);
                        float _17867;
                        if ((_12826 || _12830) || _12833)
                        {
                            _17867 = abs(_12859);
                        }
                        else
                        {
                            _17867 = fast::max(0.0, _12859);
                        }
                        if (_17867 <= 0.0)
                        {
                            _19452 = _17899;
                            _19297 = _17752;
                            _19296 = _17751;
                            continue;
                        }
                        float _17933;
                        if (_343._m29[_17750]._m5 > 0.0)
                        {
                            float _13015 = mix(1.0, _1606.sample(_1606Smplr, (((_3775._m0.xy + (_343._m41.xy * (_343._m41.z - _3775._m0.z))) - _343._m40.xy) * _343._m40.zw), level(0.0)).x, _343._m29[_17750]._m5 * fast::clamp(1.0 - ((_3775._m0.z - _343._m41.z) * _343._m41.w), 0.0, 1.0));
                            if (_13015 <= 0.0)
                            {
                                _19452 = _17899;
                                _19297 = _17752;
                                _19296 = _17751;
                                continue;
                            }
                            _17933 = _13015;
                        }
                        else
                        {
                            _17933 = 1.0;
                        }
                        float _17894;
                        do
                        {
                            if (_343._m29[_17750]._m3 == 0)
                            {
                                _17894 = 1.0;
                                break;
                            }
                            float2 _13067 = float2(1.0) / float2(int3(_1722.get_width(), _1722.get_height(), _1722.get_array_size()).xy);
                            bool _17886;
                            float _17895;
                            int _17870 = 0;
                            for (;;)
                            {
                                if (_17870 < _343._m29[_17750]._m3)
                                {
                                    int _13150 = _17870 / 4;
                                    int _13152 = spvSMod(_17870, 4);
                                    float4 _13168 = _343._m29[_17750]._m7[_17870] * float4(_3775._m0 + (_10225 * _343._m29[_17750]._m2[_13150][_13152]), 1.0);
                                    float _13171 = _13168.x * 0.5;
                                    float _13172 = _13171 + 0.5;
                                    float _13175 = _13168.y * 0.5;
                                    float _13176 = 0.5 - _13175;
                                    float _13178 = _13168.z;
                                    float3 _13179 = float3(_13172, _13176, _13178);
                                    float _13195 = _13067.x * 2.0;
                                    float _13196 = fast::min(fast::min(_13172, _13176), fast::min(0.5 - _13171, _13175 + 0.5)) - _13195;
                                    if ((isunordered(_13196, 0.0) || _13196 < 0.0))
                                    {
                                        _17870++;
                                        continue;
                                    }
                                    float _13244 = float(_343._m29[_17750]._m4 + _17870);
                                    int _17871;
                                    float _17872;
                                    _17872 = 0.0;
                                    _17871 = -1;
                                    float _17893;
                                    for (; _17871 <= 1; _17872 = _17893, _17871++)
                                    {
                                        _17893 = _17872;
                                        for (int _17891 = -1; _17891 <= 1; )
                                        {
                                            float4 _13271 = float4(_13179.xy + (float2(float(_17871), float(_17891)) * _13067), _13244, _13178);
                                            _17893 += _1722.sample_compare(_1722Smplr, _13271.xy, uint(rint(_13271.z)), _13178);
                                            _17891++;
                                            continue;
                                        }
                                    }
                                    float _13285 = _17872 * 0.111111111938953399658203125;
                                    int _13216 = _17870 + 1;
                                    bool _13222 = _343._m29[_17750]._m6 > 0.0;
                                    float _17873;
                                    if ((_13216 == _343._m29[_17750]._m3) && _13222)
                                    {
                                        _17873 = mix(1.0, _13285, fast::clamp(_13196 / _343._m29[_17750]._m6, 0.0, 1.0));
                                    }
                                    else
                                    {
                                        _17873 = _13285;
                                    }
                                    float _13092 = _13196 * 10.0;
                                    bool _13094 = _13092 < 1.0;
                                    bool _13101;
                                    if (_13094)
                                    {
                                        _13101 = _13216 < _343._m29[_17750]._m3;
                                    }
                                    else
                                    {
                                        _13101 = _13094;
                                    }
                                    float _17883;
                                    if (_13101)
                                    {
                                        float4 _13310 = _343._m29[_17750]._m7[_13216] * float4(_3775._m0 + (_10225 * _343._m29[_17750]._m2[_13216 / 4][spvSMod(_13216, 4)]), 1.0);
                                        float _13313 = _13310.x * 0.5;
                                        float _13314 = _13313 + 0.5;
                                        float _13317 = _13310.y * 0.5;
                                        float _13318 = 0.5 - _13317;
                                        float _13320 = _13310.z;
                                        float3 _13321 = float3(_13314, _13318, _13320);
                                        float _13338 = fast::min(fast::min(_13314, _13318), fast::min(0.5 - _13313, _13317 + 0.5)) - _13195;
                                        float _17884;
                                        if (_13338 >= 0.0)
                                        {
                                            float _13386 = float(_343._m29[_17750]._m4 + _13216);
                                            int _17878;
                                            float _17879;
                                            _17879 = 0.0;
                                            _17878 = -1;
                                            float _17890;
                                            for (; _17878 <= 1; _17879 = _17890, _17878++)
                                            {
                                                _17890 = _17879;
                                                for (int _17888 = -1; _17888 <= 1; )
                                                {
                                                    float4 _13413 = float4(_13321.xy + (float2(float(_17878), float(_17888)) * _13067), _13386, _13320);
                                                    _17890 += _1722.sample_compare(_1722Smplr, _13413.xy, uint(rint(_13413.z)), _13320);
                                                    _17888++;
                                                    continue;
                                                }
                                            }
                                            float _13427 = _17879 * 0.111111111938953399658203125;
                                            float _17880;
                                            if (((_17870 + 2) == _343._m29[_17750]._m3) && _13222)
                                            {
                                                _17880 = mix(1.0, _13427, fast::clamp(_13338 / _343._m29[_17750]._m6, 0.0, 1.0));
                                            }
                                            else
                                            {
                                                _17880 = _13427;
                                            }
                                            _17884 = mix(_17880, _17873, _13092);
                                        }
                                        else
                                        {
                                            float _17885;
                                            if (_13222)
                                            {
                                                _17885 = mix(1.0, _17873, _13092);
                                            }
                                            else
                                            {
                                                _17885 = _17873;
                                            }
                                            _17884 = _17885;
                                        }
                                        _17883 = _17884;
                                    }
                                    else
                                    {
                                        _17883 = _17873;
                                    }
                                    _17895 = _17883;
                                    _17886 = true;
                                    break;
                                }
                                else
                                {
                                    _17895 = _17899;
                                    _17886 = false;
                                    break;
                                }
                            }
                            if (_17886)
                            {
                                _17894 = _17895;
                                break;
                            }
                            _17894 = 1.0;
                            break;
                        } while(false);
                        float _12901 = _17933 * _17894;
                        if (_12901 <= 0.0)
                        {
                            _19452 = _17894;
                            _19297 = _17752;
                            _19296 = _17751;
                            continue;
                        }
                        bool _12907 = !_12833;
                        bool _12913;
                        if (_12907)
                        {
                            _12913 = _343._m19 != 0;
                        }
                        else
                        {
                            _12913 = _12907;
                        }
                        bool _12919;
                        if (_12913)
                        {
                            _12919 = _4403 != 0.0;
                        }
                        else
                        {
                            _12919 = _12913;
                        }
                        float _18031;
                        if (_12919 && (_12971 > 0.0))
                        {
                            float _17986;
                            do
                            {
                                float3 _13465 = fast::normalize(float3(dot(_12855, _3775._m4), dot(_12855, _3775._m5), dot(_12855, _3775._m3)));
                                float2 _13478 = ((_13465.xy / float2(fast::max(_13465.z, 0.100000001490116119384765625))) * _4403) * _4403;
                                float _13484 = length(_13478) / exp2(_3792.y);
                                float _13586 = fast::clamp((_13484 - 0.5) * 0.666666686534881591796875, 0.0, 1.0);
                                if (_13586 <= 0.0)
                                {
                                    _17986 = 1.0;
                                    break;
                                }
                                float3 _13593 = float3(_17348, 1.0);
                                float4 _13595 = _992.sample(_992Smplr, _13593.xy, uint(rint(_13593.z)), level(_3792.y));
                                float _13596 = _13595.w;
                                float _13497 = 1.0 - _13596;
                                float _13500 = _13586 * _13497;
                                float _13517 = fast::clamp(ceil(((_13484 * _13500) * 2.0) * _343._m21), 1.0, 16.0 * _343._m21);
                                float3 _13534 = float3((_13478 * _13500) * (float2(1.0) / float2(int3(_992.get_width(), _992.get_height(), _992.get_array_size()).xy)), _13497) / float3(_13517);
                                float _17981;
                                float3 _17984;
                                _17984 = float3(_17348, _13596);
                                _17981 = 0.0;
                                int _17980 = 0;
                                for (;;)
                                {
                                    bool _13546 = _17980 < int(_13517);
                                    bool _13552;
                                    if (_13546)
                                    {
                                        _13552 = (_17981 * 32.0) < 1.0;
                                    }
                                    else
                                    {
                                        _13552 = _13546;
                                    }
                                    if (_13552)
                                    {
                                        float3 _13556 = _17984 + _13534;
                                        float3 _13603 = float3(_13556.xy, 1.0);
                                        _17984 = _13556;
                                        _17981 = fast::max(_17981, _992.sample(_992Smplr, _13603.xy, uint(rint(_13603.z)), level(_3792.y)).w - _13556.z);
                                        _17980++;
                                        continue;
                                    }
                                    else
                                    {
                                        break;
                                    }
                                }
                                _17986 = fast::clamp(1.0 - (_17981 * 32.0), 0.0, 1.0);
                                break;
                            } while(false);
                            float _12931 = _12901 * mix(1.0, _17986, _12971);
                            if (_12931 <= 0.0)
                            {
                                _19452 = _17894;
                                _19297 = _17752;
                                _19296 = _17751;
                                continue;
                            }
                            _18031 = _12931;
                        }
                        else
                        {
                            _18031 = _12901;
                        }
                        float3 _13626 = (_343._m29[_17750]._m1.xyz * _343._m29[_17750]._m1.w) * _343._m13;
                        float3 _13639 = powr(fast::max(mix(float3(dot(_13626, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _13626, float3(_343._m14)), float3(0.0)), float3(2.2000000476837158203125));
                        _19452 = _17894;
                        _19297 = _17752 + ((_13639 * _17867) * _18031);
                        _19296 = _17751 + (((_13639 * _18031) * _17004.xyz) * powr(fast::max(0.0, dot(fast::normalize(_12855 + _3780), _17682)), _17681.w));
                    }
                    _17759 = _17751;
                    _17754 = _17752;
                    _17753 = _10279;
                }
                else
                {
                    _17759 = float3(0.0);
                    _17754 = float3(0.0);
                    _17753 = float3(0.0);
                }
                float3 _17768;
                float3 _17769;
                float3 _17770;
                if (_9828 > 0.0)
                {
                    float3 _9866 = float3(_9828);
                    bool _13691;
                    if (_3714)
                    {
                        _13691 = (_1016._m7 & 120) == 0;
                    }
                    else
                    {
                        _13691 = _3714;
                    }
                    float3 _13694 = fast::normalize(_3775._m1);
                    float3 _17756;
                    _17756 = float3(0.0);
                    float3 _19298;
                    for (int _17755 = 0; _17755 < _343._m27; _17756 = _19298, _17755++)
                    {
                        float _13707 = dot(_343._m29[_17755]._m0.xyz, _13694);
                        float _17845;
                        if (_13691)
                        {
                            _17845 = fast::max(0.0, _13707);
                        }
                        else
                        {
                            _17845 = abs(_13707);
                        }
                        if (_17845 <= 0.0)
                        {
                            _19298 = _17756;
                            continue;
                        }
                        float _17847;
                        if (_343._m29[_17755]._m5 > 0.0)
                        {
                            _17847 = mix(1.0, _1606.sample(_1606Smplr, (((_3775._m0.xy + (_343._m41.xy * (_343._m41.z - _3775._m0.z))) - _343._m40.xy) * _343._m40.zw), level(0.0)).x, _343._m29[_17755]._m5 * fast::clamp(1.0 - ((_3775._m0.z - _343._m41.z) * _343._m41.w), 0.0, 1.0));
                        }
                        else
                        {
                            _17847 = 1.0;
                        }
                        float _17860;
                        if (_17847 > 0.0)
                        {
                            float _17850;
                            do
                            {
                                int _13823 = _343._m29[_17755]._m3 - 1;
                                if (_13823 < 0)
                                {
                                    _17850 = 1.0;
                                    break;
                                }
                                float4 _13904 = _343._m29[_17755]._m7[_13823] * float4(_3775._m0 + (_13694 * _343._m29[_17755]._m2[_13823 / 4][spvSMod(_13823, 4)]), 1.0);
                                float _13907 = _13904.x * 0.5;
                                float _13908 = _13907 + 0.5;
                                float _13911 = _13904.y * 0.5;
                                float _13912 = 0.5 - _13911;
                                float _13914 = _13904.z;
                                float _13932 = fast::min(fast::min(_13908, _13912), fast::min(0.5 - _13907, _13911 + 0.5)) - ((float2(1.0) / float2(int3(_1722.get_width(), _1722.get_height(), _1722.get_array_size()).xy)).x * 2.0);
                                if ((isunordered(_13932, 0.0) || _13932 < 0.0))
                                {
                                    _17850 = 1.0;
                                    break;
                                }
                                float4 _13859 = float4(_13908, _13912, float(_343._m29[_17755]._m4 + _13823), _13914);
                                float _13861 = _1722.sample_compare(_1722Smplr, _13859.xy, uint(rint(_13859.z)), _13914);
                                float _17849;
                                if (_343._m29[_17755]._m6 > 0.0)
                                {
                                    _17849 = mix(1.0, _13861, fast::clamp(_13932 / _343._m29[_17755]._m6, 0.0, 1.0));
                                }
                                else
                                {
                                    _17849 = _13861;
                                }
                                _17850 = _17849;
                                break;
                            } while(false);
                            _17860 = _17847 * _17850;
                        }
                        else
                        {
                            _17860 = _17847;
                        }
                        float3 _13954 = (_343._m29[_17755]._m1.xyz * _343._m29[_17755]._m1.w) * _343._m13;
                        _19298 = _17756 + ((powr(fast::max(mix(float3(dot(_13954, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _13954, float3(_343._m14)), float3(0.0)), float3(2.2000000476837158203125)) * _17845) * _17860);
                    }
                    _17770 = mix(_17753, _3775._m9, _9866);
                    _17769 = mix(_17754, _3775._m10 + _17756, _9866);
                    _17768 = _17759 * (1.0 - _9828);
                }
                else
                {
                    _17770 = _17753;
                    _17769 = _17754;
                    _17768 = _17759;
                }
                float4 _4222 = out.m_3709;
                float3 _13988 = powr(fast::max((powr(fast::max(_4222.xyz, float3(0.0)), float3(2.2000000476837158203125)) * mix(float3(1.0), _17770 + _17769, float3(_1016._m19))) + (_17768 * _1016._m19), float3(0.0)), float3(0.4545454680919647216796875));
                out.m_3709.x = _13988.x;
                out.m_3709.y = _13988.y;
                out.m_3709.z = _13988.z;
            }
            if ((_1016._m14 & 262144) == 262144)
            {
                float4 _4247 = out.m_3709;
                float3 _4249 = _4247.xyz + (_17374.xyz * _1016._m20);
                out.m_3709.x = _4249.x;
                out.m_3709.y = _4249.y;
                out.m_3709.z = _4249.z;
            }
            float4 _4257 = out.m_3709;
            float4 _17843;
            do
            {
                float _14116 = _343._m6.w * _343._m34;
                float3 _14190 = transpose(float3x3(_343._m2[0].xyz, _343._m2[1].xyz, _343._m2[2].xyz)) * _343._m2[3].xyz;
                float3 _14191 = -_14190;
                float _14143 = _14191.z;
                float _14147 = fast::min(_14143, _3775._m0.z);
                float _14151 = fast::max(_14143, _3775._m0.z);
                float _14154 = _14151 - _14147;
                float _17820;
                if (_14154 > 1.0)
                {
                    _17820 = ((fast::min(_14151, _343._m35) - fast::min(_14147, _343._m35)) + (_343._m37 * (exp((-fast::max(fast::max(_14147, _343._m35) - _343._m35, 0.0)) / _343._m37) - exp((-fast::max(fast::max(_14151, _343._m35) - _343._m35, 0.0)) / _343._m37)))) / _14154;
                }
                else
                {
                    _17820 = exp((-fast::max((0.5 * (_14147 + _14151)) - _343._m35, 0.0)) / _343._m37);
                }
                float _14130 = _14116 * smoothstep(_343._m7.x, fast::max(_343._m7.y, _343._m7.x + 1.0), _3785 * mix(_17820, 1.0, _343._m36));
                float _17825;
                do
                {
                    if (_343._m6.w <= 0.0)
                    {
                        _17825 = 0.0;
                        break;
                    }
                    float _17821;
                    do
                    {
                        if (_343._m28.y <= 0.0)
                        {
                            _17821 = 0.0;
                            break;
                        }
                        _17821 = smoothstep(_343._m28.x, fast::max(_343._m28.y, _343._m28.x + 1.0), distance(_14191, _3775._m0));
                        break;
                    } while(false);
                    float _17824;
                    do
                    {
                        if (_343._m7.w <= 0.0)
                        {
                            _17824 = 0.0;
                            break;
                        }
                        float _17823;
                        _17823 = 0.0;
                        for (int _17822 = 0; _17822 < 16; )
                        {
                            float2 _14358 = mix(_14191.xy, _3775._m0.xy, float2((float(_17822) + 0.5) * 0.0625));
                            float2 _14369 = fast::min(_14358 - _343._m8.xy, _343._m8.zw - _14358);
                            _17823 += (1.0 - smoothstep(0.0, _343._m7.w, fast::min(_14369.x, _14369.y)));
                            _17822++;
                            continue;
                        }
                        _17824 = 1.0 - exp(-(((_17823 * 0.375) * distance(_14191.xy, _3775._m0.xy)) / _343._m7.w));
                        break;
                    } while(false);
                    _17825 = _343._m6.w * fast::max(_17821, _17824);
                    break;
                } while(false);
                float _17832;
                if ((_1016._m14 & 16777216) == 16777216)
                {
                    _17832 = 1.0 - smoothstep(_1016._m24, _1016._m25, _3785);
                }
                else
                {
                    _17832 = 1.0;
                }
                if ((_1016._m14 & 67108864) == 67108864)
                {
                    float3 _14030 = mix(_4257.xyz, _343._m6.xyz, float3(_14130));
                    float4 _17246;
                    _17246.x = _14030.x;
                    _17246.y = _14030.y;
                    _17246.z = _14030.z;
                    float3 _14409 = fast::normalize(_3775._m0 + _14190);
                    float4 _14443 = _915.sample(_915Smplr, float3(-_14409.x, _14409.yz));
                    float _14466 = fast::max(dot(_14409, _343._m31.xyz), 0.0);
                    float _14470 = 1.0 - abs(_14409.z);
                    float _17838;
                    do
                    {
                        if (_343._m7.z <= 0.0)
                        {
                            _17838 = 0.0;
                            break;
                        }
                        float3 _14525 = fast::normalize(_14409);
                        float _14527 = _14525.z;
                        float _17837;
                        if (_14527 > 0.0)
                        {
                            _17837 = fast::clamp((fast::max(_343._m35 - _14143, 0.0) + (_343._m37 * exp((-fast::max(fast::max(_14143, _343._m35) - _343._m35, 0.0)) / _343._m37))) / (_14527 * _343._m7.y), 0.0, 1.0);
                        }
                        else
                        {
                            _17837 = 1.0;
                        }
                        _17838 = (_14116 * (1.0 - smoothstep(0.0, _343._m7.z, _14527))) * mix(_17837, 1.0, _343._m36);
                        break;
                    } while(false);
                    _17843 = float4(mix(_17246.xyz, mix((_14443.xyz * _343._m30.xyz) + (_343._m33.xyz * ((((((_14466 * _14466) * _14466) * _14466) * _14470) * _14470) + (0.5 * powr(_14466, 64.0)))), _343._m6.xyz, float3(fast::max(_17838, _343._m6.w * _343._m30.w))), float3(_17825)), _4257.w * _17832);
                    break;
                }
                float4 _17844;
                if (_1016._m26 < 0.0)
                {
                    float3 _14067 = mix(_4257.xyz, _343._m6.xyz, float3(_14130));
                    float4 _17268 = _4257;
                    _17268.x = _14067.x;
                    _17268.y = _14067.y;
                    _17268.z = _14067.z;
                    float3 _14610 = fast::normalize(_3775._m0 + _14190);
                    float4 _14644 = _915.sample(_915Smplr, float3(-_14610.x, _14610.yz));
                    float _14667 = fast::max(dot(_14610, _343._m31.xyz), 0.0);
                    float _14671 = 1.0 - abs(_14610.z);
                    float _17834;
                    do
                    {
                        if (_343._m7.z <= 0.0)
                        {
                            _17834 = 0.0;
                            break;
                        }
                        float3 _14726 = fast::normalize(_14610);
                        float _14728 = _14726.z;
                        float _17833;
                        if (_14728 > 0.0)
                        {
                            _17833 = fast::clamp((fast::max(_343._m35 - _14143, 0.0) + (_343._m37 * exp((-fast::max(fast::max(_14143, _343._m35) - _343._m35, 0.0)) / _343._m37))) / (_14728 * _343._m7.y), 0.0, 1.0);
                        }
                        else
                        {
                            _17833 = 1.0;
                        }
                        _17834 = (_14116 * (1.0 - smoothstep(0.0, _343._m7.z, _14728))) * mix(_17833, 1.0, _343._m36);
                        break;
                    } while(false);
                    float3 _14080 = mix(_17268.xyz, mix((_14644.xyz * _343._m30.xyz) + (_343._m33.xyz * ((((((_14667 * _14667) * _14667) * _14667) * _14671) * _14671) + (0.5 * powr(_14667, 64.0)))), _343._m6.xyz, float3(fast::max(_17834, _343._m6.w * _343._m30.w))), float3(_17825));
                    float4 _17281 = _17268;
                    _17281.x = _14080.x;
                    _17281.y = _14080.y;
                    _17281.z = _14080.z;
                    _17844 = _17281;
                }
                else
                {
                    _17844 = mix(float4(_1016._m26, _1016._m26, _1016._m26, _1016._m27), _4257, float4(((1.0 - _14130) * (1.0 - _17825)) * _17832));
                }
                _17843 = _17844;
                break;
            } while(false);
            out.m_3709 = _17843;
        }
        if (_343._m26 == 1)
        {
            float3 _18660;
            do
            {
                int3 _14855 = clamp(int3(floor(((_3775._m0 - _343._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_343._m5._m3.xyz) - int3(1));
                int _14882 = (((((_14855.z * int(_343._m5._m3.y)) + _14855.y) * int(_343._m5._m3.x)) + _14855.x) * 2) + 1;
                if (_1339._m0[_14882] < 3)
                {
                    _18660 = float3(0.0, 0.20000000298023223876953125, 1.0);
                    break;
                }
                else
                {
                    if (_1339._m0[_14882] < 6)
                    {
                        _18660 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                        break;
                    }
                    else
                    {
                        if (_1339._m0[_14882] < 9)
                        {
                            _18660 = float3(1.0, 0.60000002384185791015625, 0.0);
                            break;
                        }
                    }
                }
                _18660 = float3(1.0, 0.100000001490116119384765625, 0.0);
                break;
            } while(false);
            out.m_3709.x = _18660.x;
            out.m_3709.y = _18660.y;
            out.m_3709.z = _18660.z;
        }
        break;
    } while(false);
    return out;
}


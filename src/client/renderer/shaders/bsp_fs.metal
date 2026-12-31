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
    float4 _m42;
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
    float _m31;
    int _m32;
    float4 _m33[2];
};

struct _1359
{
    int _m0[1];
};

struct _1376
{
    int _m0[1];
};

struct _3003
{
    float4 _m0;
    float4 _m1;
    float2 _m2;
};

struct _3005
{
    int _m0;
    _3003 _m1[1];
};

struct _3035
{
    int _m0;
    _3003 _m1[1];
};

struct _3042
{
    float4x4 _m0;
    uint4 _m1[4];
    int _m2;
    int _m3;
};

constant float _17369 = {};
constant float4 _19819 = {};

constant spvUnsafeArray<float2, 16> _2452 = spvUnsafeArray<float2, 16>({ float2(0.2770744860172271728515625, 0.69514548778533935546875), float2(-0.59327852725982666015625, -0.1203283965587615966796875), float2(0.449474990367889404296875, 0.246909797191619873046875), float2(-0.1460638940334320068359375, -0.5679666996002197265625), float2(0.64004981517791748046875, -0.407194793224334716796875), float2(-0.3631913959980010986328125, 0.79357779026031494140625), float2(0.124885700643062591552734375, -0.897523820400238037109375), float2(-0.7720317840576171875, 0.443845808506011962890625), float2(0.88518059253692626953125, 0.1653372943401336669921875), float2(-0.52380120754241943359375, -0.726029574871063232421875), float2(0.3642682135105133056640625, 0.596805393695831298828125), float2(-0.833170115947723388671875, -0.33283460140228271484375), float2(0.552725970745086669921875, -0.698580920696258544921875), float2(-0.24071229994297027587890625, 0.3153156936168670654296875), float2(0.72694051265716552734375, -0.14306400716304779052734375), float2(-0.64446747303009033203125, 0.64446747303009033203125) });

struct main0_out
{
    float4 m_3730 [[color(0)]];
    float m_3718 [[color(1)]];
};

struct main0_in
{
    float3 m_3796_m0 [[user(locn0)]];
    float3 m_3796_m1 [[user(locn1)]];
    float3 m_3796_m2 [[user(locn2)]];
    float3 m_3796_m3 [[user(locn3)]];
    float3 m_3796_m4 [[user(locn4)]];
    float3 m_3796_m5 [[user(locn5)]];
    float2 m_3796_m6 [[user(locn6)]];
    float3 m_3796_m7 [[user(locn7)]];
    float4 m_3796_m8 [[user(locn8)]];
    float3 m_3796_m9 [[user(locn9)]];
    float3 m_3796_m10 [[user(locn10)]];
    float m_3796_m11 [[user(locn11)]];
};

fragment main0_out main0(main0_in in [[stage_in]], constant _341& _343 [[buffer(0)]], constant _3042& _3044 [[buffer(1)]], constant _1014& _1016 [[buffer(2)]], const device _3005& _3007 [[buffer(3)]], const device _3035& _3037 [[buffer(4)]], const device _1359& _1361 [[buffer(5)]], const device _1376& _1378 [[buffer(6)]], texture2d_array<float> _992 [[texture(0)]], depth2d<float> _2185 [[texture(1)]], depth2d<float> _2196 [[texture(2)]], depth2d<float> _2207 [[texture(3)]], depth2d<float> _2218 [[texture(4)]], depth2d<float> _2229 [[texture(5)]], depth2d<float> _2236 [[texture(6)]], texture3d<float> _1435 [[texture(7)]], texture3d<float> _1450 [[texture(8)]], texturecube<float> _915 [[texture(9)]], texture2d<float> _1171 [[texture(10)]], texture2d<float> _1175 [[texture(11)]], texture2d<float> _4053 [[texture(12)]], texture2d_array<float> _3777 [[texture(13)]], depth2d_array<float> _1743 [[texture(14)]], texture2d<float> _1627 [[texture(15)]], sampler _992Smplr [[sampler(0)]], sampler _2185Smplr [[sampler(1)]], sampler _2196Smplr [[sampler(2)]], sampler _2207Smplr [[sampler(3)]], sampler _2218Smplr [[sampler(4)]], sampler _2229Smplr [[sampler(5)]], sampler _2236Smplr [[sampler(6)]], sampler _1435Smplr [[sampler(7)]], sampler _1450Smplr [[sampler(8)]], sampler _915Smplr [[sampler(9)]], sampler _1171Smplr [[sampler(10)]], sampler _1175Smplr [[sampler(11)]], sampler _4053Smplr [[sampler(12)]], sampler _3777Smplr [[sampler(13)]], sampler _1743Smplr [[sampler(14)]], sampler _1627Smplr [[sampler(15)]], float4 gl_FragCoord [[position]])
{
    main0_out out = {};
    _268 _3796 = {};
    _3796._m0 = in.m_3796_m0;
    _3796._m1 = in.m_3796_m1;
    _3796._m2 = in.m_3796_m2;
    _3796._m3 = in.m_3796_m3;
    _3796._m4 = in.m_3796_m4;
    _3796._m5 = in.m_3796_m5;
    _3796._m6 = in.m_3796_m6;
    _3796._m7 = in.m_3796_m7;
    _3796._m8 = in.m_3796_m8;
    _3796._m9 = in.m_3796_m9;
    _3796._m10 = in.m_3796_m10;
    _3796._m11 = in.m_3796_m11;
    do
    {
        out.m_3718 = gl_FragCoord.z;
        if (_343._m25 != 0)
        {
            out.m_3730 = float4(1.0);
            break;
        }
        bool _3735 = _1016._m14 == 0;
        bool _3743;
        if (_3735)
        {
            _3743 = (_1016._m7 & 24576) != 0;
        }
        else
        {
            _3743 = _3735;
        }
        bool _3750;
        if (_3743)
        {
            _3750 = (_1016._m7 & 112) == 0;
        }
        else
        {
            _3750 = _3743;
        }
        bool _3756;
        if (_3750)
        {
            _3756 = _3044._m2 >= 0;
        }
        else
        {
            _3756 = _3750;
        }
        if (_3756)
        {
            float2 _3767 = gl_FragCoord.xy / float2(_343._m0.zw);
            float2 _19346;
            if (_3044._m3 != 0)
            {
                float2 _16746 = _3767;
                _16746.x = 1.0 - _3767.x;
                _19346 = _16746;
            }
            else
            {
                _19346 = _3767;
            }
            float3 _3785 = float3(_19346, float(_3044._m2));
            out.m_3730 = float4(_3777.sample(_3777Smplr, _3785.xy, uint(rint(_3785.z))).xyz, 1.0);
            break;
        }
        float _4424;
        float3 _3801 = fast::normalize(-_3796._m2);
        float _3806 = length(_3796._m2);
        float2 _3813;
        _3813.x = _992.calculate_clamped_lod(_992Smplr, _3796._m6);
        _3813.y = _992.calculate_unclamped_lod(_992Smplr, _3796._m6);
        float2 _17421;
        do
        {
            _4424 = _1016._m12;
            if (_4424 == 0.0)
            {
                _17421 = _3796._m6;
                break;
            }
            float _4623 = 1.0 - fast::clamp((_3806 - _343._m17) * 0.001953125, 0.0, 1.0);
            if (_4623 <= 0.0)
            {
                _17421 = _3796._m6;
                break;
            }
            float3 _4456 = fast::normalize(_3801 * float3x3(_3796._m4, _3796._m5, _3796._m3));
            float2 _4469 = ((_4456.xy / float2(fast::max(_4456.z, 0.100000001490116119384765625))) * _4424) * _4424;
            float _4475 = length(_4469) / exp2(_3813.y);
            float _4479 = fast::clamp((_4475 - 0.5) * 0.666666686534881591796875, 0.0, 1.0) * _4623;
            if (_4479 <= 0.0)
            {
                _17421 = _3796._m6;
                break;
            }
            float _4499 = fast::clamp(ceil(((_4475 * _4479) * 2.0) * _343._m20), 1.0, 64.0 * _343._m20);
            float2 _4509 = (_4469 * _4479) * (float2(1.0) / float2(int3(_992.get_width(), _992.get_height(), _992.get_array_size()).xy));
            float2 _4512 = _4509 / float2(_4499);
            float _4514 = 1.0 / _4499;
            float2 _4524 = _3796._m6 + (_4509 * (1.0 - _1016._m13));
            float3 _4648 = float3(_4524, 1.0);
            float _4641 = 1.0 - _992.sample(_992Smplr, _4648.xy, uint(rint(_4648.z)), level(_3813.y)).w;
            float _17407;
            float _17408;
            float _17411;
            float _17413;
            float2 _17417;
            float2 _17419;
            float2 _17419_copy;
            _17419 = _4524;
            _17417 = _4524;
            _17413 = 0.0;
            _17411 = _4641;
            _17408 = _4641;
            _17407 = 0.0;
            for (int _17406 = 0; (_17406 < int(_4499)) && (_17407 < _17408); )
            {
                float2 _4548 = _17419 - _4512;
                float3 _4666 = float3(_4548, 1.0);
                _17419_copy = _17419;
                _17419 = _4548;
                _17417 = _17419_copy;
                _17413 = _17407;
                _17411 = _17408;
                _17408 = 1.0 - _992.sample(_992Smplr, _4666.xy, uint(rint(_4666.z)), level(_3813.y)).w;
                _17407 += _4514;
                _17406++;
                continue;
            }
            float _17410;
            float _17412;
            float _17414;
            float _17415;
            float2 _17416;
            float2 _17418;
            _17418 = _17419;
            _17416 = _17417;
            _17415 = _17407;
            _17414 = _17408;
            _17412 = _17413;
            _17410 = _17411;
            for (int _17409 = 0; _17409 < _343._m22; )
            {
                float2 _4569 = _17416 + _17418;
                float2 _4570 = _4569 * 0.5;
                float _4573 = _17412 + _17415;
                float _4574 = _4573 * 0.5;
                float3 _4684 = float3(_4570, 1.0);
                float _4677 = 1.0 - _992.sample(_992Smplr, _4684.xy, uint(rint(_4684.z)), level(_3813.y)).w;
                bool _4581 = _4574 < _4677;
                bool2 _19821 = bool2(_4581);
                _17418 = select(_4570, _17418, _19821);
                _17416 = select(_17416, _4570, _19821);
                _17415 = _4581 ? _17415 : _4574;
                _17414 = _4581 ? _17414 : _4677;
                _17412 = _4581 ? _4574 : _17412;
                _17410 = _4581 ? _4677 : _17410;
                _17409++;
                continue;
            }
            float _4597 = _17410 - _17412;
            _17421 = mix(_17416, _17418, float2(fast::clamp(_4597 / fast::max(_4597 - (_17414 - _17415), 9.9999997473787516355514526367188e-06), 0.0, 1.0)));
            break;
        } while(false);
        if (_3735)
        {
            float3 _4694 = float3(_17421, 0.0);
            float4 _4695 = _992.sample(_992Smplr, _4694.xy, uint(rint(_4694.z)));
            float4 _18549;
            if (_343._m26 == 2)
            {
                float3 _18547;
                do
                {
                    int3 _4755 = clamp(int3(floor(((_3796._m0 - _343._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_343._m5._m3.xyz) - int3(1));
                    int _4782 = (((((_4755.z * int(_343._m5._m3.y)) + _4755.y) * int(_343._m5._m3.x)) + _4755.x) * 2) + 1;
                    if (_1361._m0[_4782] < 3)
                    {
                        _18547 = float3(0.0, 0.20000000298023223876953125, 1.0);
                        break;
                    }
                    else
                    {
                        if (_1361._m0[_4782] < 6)
                        {
                            _18547 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                            break;
                        }
                        else
                        {
                            if (_1361._m0[_4782] < 9)
                            {
                                _18547 = float3(1.0, 0.60000002384185791015625, 0.0);
                                break;
                            }
                        }
                    }
                    _18547 = float3(1.0, 0.100000001490116119384765625, 0.0);
                    break;
                } while(false);
                float3 _4704 = _18547 * (0.5 + dot(_4695.xyz, float3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625)));
                float4 _16752 = _4695;
                _16752.x = _4704.x;
                _16752.y = _4704.y;
                _16752.z = _4704.z;
                _18549 = _16752;
            }
            else
            {
                _18549 = _4695;
            }
            out.m_3730 = _18549;
            out.m_3730 *= _3796._m8;
            float _4801 = _3806 - _343._m17;
            float _4803 = fast::clamp(_4801 * 0.0078125, 0.0, 1.0);
            float3 _18661;
            float3 _18662;
            float3 _18667;
            if (_4803 < 1.0)
            {
                float4 _18589;
                float3 _18590;
                if ((_1016._m14 & 131072) == 131072)
                {
                    _18590 = fast::normalize(_3796._m3);
                    _18589 = float4(_18549.xyz, powr(1.0 + _1016._m11, 4.0));
                }
                else
                {
                    float3 _4935 = float3(_17421, 1.0);
                    float3 _4946 = float3(_1016._m9, _1016._m9, 1.0);
                    float3 _4971 = float3(_17421, 2.0);
                    float4 _4972 = _992.sample(_992Smplr, _4971.xy, uint(rint(_4971.z)));
                    float3 _4977 = _4972.xyz * _1016._m10;
                    float4 _16758;
                    _16758.x = _4977.x;
                    _16758.y = _4977.y;
                    _16758.z = _4977.z;
                    float2 _5004;
                    _5004.x = _992.calculate_clamped_lod(_992Smplr, _17421);
                    _5004.y = _992.calculate_unclamped_lod(_992Smplr, _17421);
                    float _5026 = powr(1.0 + (_1016._m11 * _4972.w), 4.0);
                    _18590 = fast::normalize(float3x3(_3796._m4, _3796._m5, _3796._m3) * (((_992.sample(_992Smplr, _4935.xy, uint(rint(_4935.z))).xyz * 2.0) - float3(1.0)) * _4946));
                    _18589 = float4(_16758.xyz * powr((_5026 + 8.0) / (powr(1.0 + _1016._m11, 4.0) + 8.0), 0.4545454680919647216796875), _5026 * fast::min(1.0 / (1.0 + (_5026 * ((1.0 / fast::clamp(length(((_992.sample(_992Smplr, _4935.xy, uint(rint(_4935.z)), level(0.0)).xyz * 2.0) - float3(1.0)) * _4946), 0.0, 1.0)) - 1.0))), 1.0 / (1.0 + (_5026 * ((1.0 / fast::clamp(length(((_992.sample(_992Smplr, _4935.xy, uint(rint(_4935.z)), level(fast::max(1.0, _5004.x))).xyz * 2.0) - float3(1.0)) * _4946), 0.0, 1.0)) - 1.0)))));
                }
                float3 _5097 = powr(fast::max(_18589.xyz, float3(0.0)), float3(2.2000000476837158203125));
                float4 _16773;
                _16773.x = _5097.x;
                _16773.y = _5097.y;
                _16773.z = _5097.z;
                float _5105 = fract(sin(dot(_3796._m0, float3(12.98980045318603515625, 78.233001708984375, 45.16400146484375))) * 43758.546875) * 6.28318500518798828125;
                float _4815 = sin(_5105);
                float _4817 = cos(_5105);
                float3 _5220 = fast::normalize(_3796._m1);
                float _5241 = 0.5 * _5220.z;
                float4 _5279 = _1450.sample(_1450Smplr, _3796._m7);
                float4 _5286 = _1450.sample(_1450Smplr, _3796._m7);
                float _5251 = fast::max(0.25, _5279.y) * (1.0 - (_5286.x * _343._m16));
                float3 _18592;
                _18592 = float3(0.0);
                for (int _18591 = 0; _18591 < _343._m27; )
                {
                    float3 _5339 = (_343._m29[_18591]._m1.xyz * _343._m29[_18591]._m1.w) * _343._m13;
                    _18592 += (powr(fast::max(mix(float3(dot(_5339, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _5339, float3(_343._m14)), float3(0.0)), float3(2.2000000476837158203125)) * fast::max(_343._m29[_18591]._m0.z, 0.0));
                    _18591++;
                    continue;
                }
                float3 _5274 = (powr(fast::max((powr(float3(2.0) + _915.sample(_915Smplr, _5220, level(6.0)).xyz, float3(2.0)) * float3(_343._m12)) * _5251, float3(0.0)), float3(2.2000000476837158203125)) * mix(0.5, 1.0, 0.5 + _5241)) + (((_18592 * float3(0.1500000059604644775390625, 0.1599999964237213134765625, 0.0900000035762786865234375)) * powr(fast::max(float3(_5251), float3(0.0)), float3(2.2000000476837158203125))) * (0.5 - _5241));
                float3 _18604;
                float3 _18607;
                if (_343._m23 == 0)
                {
                    int3 _5380 = clamp(int3(floor(((_3796._m0 - _343._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_343._m5._m3.xyz) - int3(1));
                    int _5401 = ((((_5380.z * int(_343._m5._m3.y)) + _5380.y) * int(_343._m5._m3.x)) + _5380.x) * 2;
                    int _5407 = _5401 + 1;
                    float3 _18605;
                    float3 _18608;
                    _18608 = float3(0.0);
                    _18605 = float3(0.0);
                    float3 _19314;
                    float3 _19315;
                    for (int _18593 = 0; _18593 < _1361._m0[_5407]; _18608 = _19315, _18605 = _19314, _18593++)
                    {
                        int _5150 = _1361._m0[_5401] + _18593;
                        do
                        {
                            float3 _5447 = _3007._m1[_1378._m0[_5150]]._m0.xyz - _3796._m0;
                            float _5456 = fast::clamp(1.0 - (length(_5447) / _3007._m1[_1378._m0[_5150]]._m0.w), 0.0, 1.0);
                            if (_5456 <= 0.0)
                            {
                                _19315 = _18608;
                                _19314 = _18605;
                                break;
                            }
                            float3 _5470 = fast::normalize(_343._m2 * float4(_5447, 0.0)).xyz;
                            bool _5481 = _1016._m14 != 0;
                            float _5485 = dot(_5470, _18590);
                            float _19130;
                            if ((((_1016._m7 & 112) != int(0u)) || ((_1016._m7 & 8) != int(0u))) || _5481)
                            {
                                _19130 = abs(_5485);
                            }
                            else
                            {
                                _19130 = fast::max(0.0, _5485);
                            }
                            if ((_5456 * _19130) <= 0.0)
                            {
                                _19315 = _18608;
                                _19314 = _18605;
                                break;
                            }
                            float3 _5577 = (_3007._m1[_1378._m0[_5150]]._m1.xyz * _3007._m1[_1378._m0[_5150]]._m1.w) * _343._m13;
                            float3 _5590 = powr(fast::max(mix(float3(dot(_5577, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _5577, float3(_343._m14)) * _5456, float3(0.0)), float3(2.2000000476837158203125));
                            float _19188;
                            do
                            {
                                if (_3007._m1[_1378._m0[_5150]]._m2.x < 0.0)
                                {
                                    _19188 = 1.0;
                                    break;
                                }
                                float2 _5653 = float2(int2(_2185.get_width(), _2185.get_height()));
                                float2 _5660 = _3007._m1[_1378._m0[_5150]]._m2 / _5653;
                                float3 _5670 = _3796._m0 - _3007._m1[_1378._m0[_5150]]._m0.xyz;
                                float _5682 = ((_3007._m1[_1378._m0[_5150]]._m0.w * 3.0) * (length(_5670) / _3007._m1[_1378._m0[_5150]]._m0.w)) * 0.004999999888241291046142578125;
                                float3 _5704 = (_3796._m0 + ((_3796._m1 * _5682) * (1.0 - fast::max(dot(_3796._m1, fast::normalize(-_5670)), 0.0)))) - _3007._m1[_1378._m0[_5150]]._m0.xyz;
                                float _5710 = length(_5704) / _3007._m1[_1378._m0[_5150]]._m0.w;
                                float3 _5841 = abs(_5704);
                                float _5843 = _5841.x;
                                float _5845 = _5841.y;
                                bool _5846 = _5843 >= _5845;
                                bool _5854;
                                if (_5846)
                                {
                                    _5854 = _5843 >= _5841.z;
                                }
                                else
                                {
                                    _5854 = _5846;
                                }
                                int _19133;
                                if (_5854)
                                {
                                    _19133 = (_5704.x > 0.0) ? 0 : 1;
                                }
                                else
                                {
                                    bool _5880 = _5845 >= _5843;
                                    bool _5888;
                                    if (_5880)
                                    {
                                        _5888 = _5845 >= _5841.z;
                                    }
                                    else
                                    {
                                        _5888 = _5880;
                                    }
                                    int _19135;
                                    if (_5888)
                                    {
                                        _19135 = (_5704.y > 0.0) ? 2 : 3;
                                    }
                                    else
                                    {
                                        _19135 = (_5704.z > 0.0) ? 4 : 5;
                                    }
                                    _19133 = _19135;
                                }
                                float3 _19138;
                                float3 _19143;
                                if (_19133 == 0)
                                {
                                    _19143 = float3(0.0, -1.0, 0.0);
                                    _19138 = float3(0.0, 0.0, -1.0);
                                }
                                else
                                {
                                    float3 _19139;
                                    float3 _19144;
                                    if (_19133 == 1)
                                    {
                                        _19144 = float3(0.0, -1.0, 0.0);
                                        _19139 = float3(0.0, 0.0, 1.0);
                                    }
                                    else
                                    {
                                        float3 _19140;
                                        float3 _19145;
                                        if (_19133 == 2)
                                        {
                                            _19145 = float3(0.0, 0.0, 1.0);
                                            _19140 = float3(1.0, 0.0, 0.0);
                                        }
                                        else
                                        {
                                            bool _5952 = _19133 == 3;
                                            float3 _19141;
                                            if (_5952)
                                            {
                                                _19141 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                _19141 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_19133 == 4));
                                            }
                                            _19145 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_5952));
                                            _19140 = _19141;
                                        }
                                        _19144 = _19145;
                                        _19139 = _19140;
                                    }
                                    _19143 = _19144;
                                    _19138 = _19139;
                                }
                                float2 _5722 = float2(0.5) / _5653;
                                float2 _5725 = _5660 + _5722;
                                float2 _5731 = (_5660 + float2(0.03125)) - _5722;
                                float _5738 = _5456 * fast::clamp(1.0 - (_3806 * 0.00048828125), 0.0, 1.0);
                                int _19148;
                                if (_5738 > 0.300000011920928955078125)
                                {
                                    _19148 = 1;
                                }
                                else
                                {
                                    _19148 = (_5738 > 0.100000001490116119384765625) ? 2 : 4;
                                }
                                int _5751 = max(1, (_343._m18 / _19148));
                                float _19150;
                                _19150 = 0.0;
                                float _5825;
                                for (int _19149 = 0; _19149 < _5751; _19150 = _5825, _19149++)
                                {
                                    float3 _5797 = _5704 + (((_19138 * ((_4817 * _2452[_19149].x) - (_4815 * _2452[_19149].y))) - (_19143 * ((_4815 * _2452[_19149].x) + (_4817 * _2452[_19149].y)))) * _5682);
                                    float3 _5969 = abs(_5797);
                                    float _5971 = _5969.x;
                                    float _5973 = _5969.y;
                                    bool _5974 = _5971 >= _5973;
                                    bool _5982;
                                    if (_5974)
                                    {
                                        _5982 = _5971 >= _5969.z;
                                    }
                                    else
                                    {
                                        _5982 = _5974;
                                    }
                                    float _19151;
                                    float _19156;
                                    float _19161;
                                    int _19166;
                                    if (_5982)
                                    {
                                        bool _5988 = _5797.x > 0.0;
                                        float _19152;
                                        if (_5988)
                                        {
                                            _19152 = -_5797.z;
                                        }
                                        else
                                        {
                                            _19152 = _5797.z;
                                        }
                                        _19166 = _5988 ? 0 : 1;
                                        _19161 = _5971;
                                        _19156 = -_5797.y;
                                        _19151 = _19152;
                                    }
                                    else
                                    {
                                        bool _6008 = _5973 >= _5971;
                                        bool _6016;
                                        if (_6008)
                                        {
                                            _6016 = _5973 >= _5969.z;
                                        }
                                        else
                                        {
                                            _6016 = _6008;
                                        }
                                        float _19153;
                                        float _19158;
                                        float _19163;
                                        int _19168;
                                        if (_6016)
                                        {
                                            bool _6022 = _5797.y > 0.0;
                                            float _19159;
                                            if (_6022)
                                            {
                                                _19159 = _5797.z;
                                            }
                                            else
                                            {
                                                _19159 = -_5797.z;
                                            }
                                            _19168 = _6022 ? 2 : 3;
                                            _19163 = _5973;
                                            _19158 = _19159;
                                            _19153 = _5797.x;
                                        }
                                        else
                                        {
                                            bool _6040 = _5797.z > 0.0;
                                            float _19155;
                                            if (_6040)
                                            {
                                                _19155 = _5797.x;
                                            }
                                            else
                                            {
                                                _19155 = -_5797.x;
                                            }
                                            _19168 = _6040 ? 4 : 5;
                                            _19163 = _5969.z;
                                            _19158 = -_5797.y;
                                            _19153 = _19155;
                                        }
                                        _19166 = _19168;
                                        _19161 = _19163;
                                        _19156 = _19158;
                                        _19151 = _19153;
                                    }
                                    float2 _6065 = (float2(_19151, _19156) / float2(2.0 * _19161)) + float2(0.5);
                                    _6065.y = 1.0 - _6065.y;
                                    float3 _5821 = float3(fast::clamp(_5660 + (_6065 * float2(0.03125)), _5725, _5731), _5710);
                                    float _19171;
                                    do
                                    {
                                        if (_19166 == 0)
                                        {
                                            _19171 = _2185.sample_compare(_2185Smplr, _5821.xy, _5710);
                                            break;
                                        }
                                        else
                                        {
                                            if (_19166 == 1)
                                            {
                                                _19171 = _2196.sample_compare(_2196Smplr, _5821.xy, _5710);
                                                break;
                                            }
                                            else
                                            {
                                                if (_19166 == 2)
                                                {
                                                    _19171 = _2207.sample_compare(_2207Smplr, _5821.xy, _5710);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_19166 == 3)
                                                    {
                                                        _19171 = _2218.sample_compare(_2218Smplr, _5821.xy, _5710);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_19166 == 4)
                                                        {
                                                            _19171 = _2229.sample_compare(_2229Smplr, _5821.xy, _5710);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            _19171 = _2236.sample_compare(_2236Smplr, _5821.xy, _5710);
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
                                    _5825 = _19150 + _19171;
                                }
                                _19188 = _19150 / float(_5751);
                                break;
                            } while(false);
                            if (_19188 <= 0.0)
                            {
                                _19315 = _18608;
                                _19314 = _18605;
                                break;
                            }
                            bool _5518 = !_5481;
                            bool _5524;
                            if (_5518)
                            {
                                _5524 = _343._m19 != 0;
                            }
                            else
                            {
                                _5524 = _5518;
                            }
                            float _19301;
                            if (_5524)
                            {
                                float _19268;
                                do
                                {
                                    float3 _6159 = fast::normalize(float3(dot(_5470, _3796._m4), dot(_5470, _3796._m5), dot(_5470, _3796._m3)));
                                    float2 _6172 = ((_6159.xy / float2(fast::max(_6159.z, 0.100000001490116119384765625))) * _4424) * _4424;
                                    float _6178 = length(_6172) / exp2(_3813.y);
                                    float _6280 = fast::clamp((_6178 - 0.5) * 0.666666686534881591796875, 0.0, 1.0);
                                    if (_6280 <= 0.0)
                                    {
                                        _19268 = 1.0;
                                        break;
                                    }
                                    float3 _6287 = float3(_17421, 1.0);
                                    float4 _6289 = _992.sample(_992Smplr, _6287.xy, uint(rint(_6287.z)), level(_3813.y));
                                    float _6290 = _6289.w;
                                    float _6191 = 1.0 - _6290;
                                    float _6194 = _6280 * _6191;
                                    float _6211 = fast::clamp(ceil(((_6178 * _6194) * 2.0) * _343._m21), 1.0, 16.0 * _343._m21);
                                    float3 _6228 = float3((_6172 * _6194) * (float2(1.0) / float2(int3(_992.get_width(), _992.get_height(), _992.get_array_size()).xy)), _6191) / float3(_6211);
                                    float _19263;
                                    float3 _19266;
                                    _19266 = float3(_17421, _6290);
                                    _19263 = 0.0;
                                    int _19262 = 0;
                                    for (;;)
                                    {
                                        bool _6240 = _19262 < int(_6211);
                                        bool _6246;
                                        if (_6240)
                                        {
                                            _6246 = (_19263 * 32.0) < 1.0;
                                        }
                                        else
                                        {
                                            _6246 = _6240;
                                        }
                                        if (_6246)
                                        {
                                            float3 _6250 = _19266 + _6228;
                                            float3 _6297 = float3(_6250.xy, 1.0);
                                            _19266 = _6250;
                                            _19263 = fast::max(_19263, _992.sample(_992Smplr, _6297.xy, uint(rint(_6297.z)), level(_3813.y)).w - _6250.z);
                                            _19262++;
                                            continue;
                                        }
                                        else
                                        {
                                            break;
                                        }
                                    }
                                    _19268 = fast::clamp(1.0 - (_19263 * 32.0), 0.0, 1.0);
                                    break;
                                } while(false);
                                float _5531 = _19188 * _19268;
                                if (_5531 <= 0.0)
                                {
                                    _19315 = _18608;
                                    _19314 = _18605;
                                    break;
                                }
                                _19301 = _5531;
                            }
                            else
                            {
                                _19301 = _19188;
                            }
                            _19315 = _18608 + ((_5590 * _19130) * _19301);
                            _19314 = _18605 + (((_5590 * _19301) * _16773.xyz) * powr(fast::max(0.0, dot(fast::normalize(_5470 + _3801), _18590)), _18589.w));
                            break;
                        } while(false);
                    }
                    _18607 = _18608;
                    _18604 = _18605;
                }
                else
                {
                    _18607 = float3(0.0);
                    _18604 = float3(0.0);
                }
                float3 _18603;
                float3 _18606;
                _18606 = _18607;
                _18603 = _18604;
                spvUnsafeArray<uint4, 4> _5118;
                float3 _19535;
                float3 _19536;
                for (int _18594 = 0; _18594 < _3037._m0; _18606 = _19536, _18603 = _19535, _18594++)
                {
                    _5118[0] = _3044._m1[0u];
                    _5118[1] = _3044._m1[1u];
                    _5118[2] = _3044._m1[2u];
                    _5118[3] = _3044._m1[3u];
                    if ((_5118[_18594 >> 7][(_18594 >> 5) & 3] & (1u << uint(_18594 & 31))) != 0u)
                    {
                        float3 _19097;
                        float3 _19098;
                        do
                        {
                            float3 _6373 = _3037._m1[_18594]._m0.xyz - _3796._m0;
                            float _6382 = fast::clamp(1.0 - (length(_6373) / _3037._m1[_18594]._m0.w), 0.0, 1.0);
                            if (_6382 <= 0.0)
                            {
                                _19098 = _18606;
                                _19097 = _18603;
                                break;
                            }
                            float3 _6396 = fast::normalize(_343._m2 * float4(_6373, 0.0)).xyz;
                            bool _6407 = _1016._m14 != 0;
                            float _6411 = dot(_6396, _18590);
                            float _18913;
                            if ((((_1016._m7 & 112) != int(0u)) || ((_1016._m7 & 8) != int(0u))) || _6407)
                            {
                                _18913 = abs(_6411);
                            }
                            else
                            {
                                _18913 = fast::max(0.0, _6411);
                            }
                            if ((_6382 * _18913) <= 0.0)
                            {
                                _19098 = _18606;
                                _19097 = _18603;
                                break;
                            }
                            float3 _6503 = (_3037._m1[_18594]._m1.xyz * _3037._m1[_18594]._m1.w) * _343._m13;
                            float3 _6516 = powr(fast::max(mix(float3(dot(_6503, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _6503, float3(_343._m14)) * _6382, float3(0.0)), float3(2.2000000476837158203125));
                            float _18971;
                            do
                            {
                                if (_3037._m1[_18594]._m2.x < 0.0)
                                {
                                    _18971 = 1.0;
                                    break;
                                }
                                float2 _6579 = float2(int2(_2185.get_width(), _2185.get_height()));
                                float2 _6586 = _3037._m1[_18594]._m2 / _6579;
                                float3 _6596 = _3796._m0 - _3037._m1[_18594]._m0.xyz;
                                float _6608 = ((_3037._m1[_18594]._m0.w * 3.0) * (length(_6596) / _3037._m1[_18594]._m0.w)) * 0.004999999888241291046142578125;
                                float3 _6630 = (_3796._m0 + ((_3796._m1 * _6608) * (1.0 - fast::max(dot(_3796._m1, fast::normalize(-_6596)), 0.0)))) - _3037._m1[_18594]._m0.xyz;
                                float _6636 = length(_6630) / _3037._m1[_18594]._m0.w;
                                float3 _6767 = abs(_6630);
                                float _6769 = _6767.x;
                                float _6771 = _6767.y;
                                bool _6772 = _6769 >= _6771;
                                bool _6780;
                                if (_6772)
                                {
                                    _6780 = _6769 >= _6767.z;
                                }
                                else
                                {
                                    _6780 = _6772;
                                }
                                int _18916;
                                if (_6780)
                                {
                                    _18916 = (_6630.x > 0.0) ? 0 : 1;
                                }
                                else
                                {
                                    bool _6806 = _6771 >= _6769;
                                    bool _6814;
                                    if (_6806)
                                    {
                                        _6814 = _6771 >= _6767.z;
                                    }
                                    else
                                    {
                                        _6814 = _6806;
                                    }
                                    int _18918;
                                    if (_6814)
                                    {
                                        _18918 = (_6630.y > 0.0) ? 2 : 3;
                                    }
                                    else
                                    {
                                        _18918 = (_6630.z > 0.0) ? 4 : 5;
                                    }
                                    _18916 = _18918;
                                }
                                float3 _18921;
                                float3 _18926;
                                if (_18916 == 0)
                                {
                                    _18926 = float3(0.0, -1.0, 0.0);
                                    _18921 = float3(0.0, 0.0, -1.0);
                                }
                                else
                                {
                                    float3 _18922;
                                    float3 _18927;
                                    if (_18916 == 1)
                                    {
                                        _18927 = float3(0.0, -1.0, 0.0);
                                        _18922 = float3(0.0, 0.0, 1.0);
                                    }
                                    else
                                    {
                                        float3 _18923;
                                        float3 _18928;
                                        if (_18916 == 2)
                                        {
                                            _18928 = float3(0.0, 0.0, 1.0);
                                            _18923 = float3(1.0, 0.0, 0.0);
                                        }
                                        else
                                        {
                                            bool _6878 = _18916 == 3;
                                            float3 _18924;
                                            if (_6878)
                                            {
                                                _18924 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                _18924 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_18916 == 4));
                                            }
                                            _18928 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_6878));
                                            _18923 = _18924;
                                        }
                                        _18927 = _18928;
                                        _18922 = _18923;
                                    }
                                    _18926 = _18927;
                                    _18921 = _18922;
                                }
                                float2 _6648 = float2(0.5) / _6579;
                                float2 _6651 = _6586 + _6648;
                                float2 _6657 = (_6586 + float2(0.03125)) - _6648;
                                float _6664 = _6382 * fast::clamp(1.0 - (_3806 * 0.00048828125), 0.0, 1.0);
                                int _18931;
                                if (_6664 > 0.300000011920928955078125)
                                {
                                    _18931 = 1;
                                }
                                else
                                {
                                    _18931 = (_6664 > 0.100000001490116119384765625) ? 2 : 4;
                                }
                                int _6677 = max(1, (_343._m18 / _18931));
                                float _18933;
                                _18933 = 0.0;
                                float _6751;
                                for (int _18932 = 0; _18932 < _6677; _18933 = _6751, _18932++)
                                {
                                    float3 _6723 = _6630 + (((_18921 * ((_4817 * _2452[_18932].x) - (_4815 * _2452[_18932].y))) - (_18926 * ((_4815 * _2452[_18932].x) + (_4817 * _2452[_18932].y)))) * _6608);
                                    float3 _6895 = abs(_6723);
                                    float _6897 = _6895.x;
                                    float _6899 = _6895.y;
                                    bool _6900 = _6897 >= _6899;
                                    bool _6908;
                                    if (_6900)
                                    {
                                        _6908 = _6897 >= _6895.z;
                                    }
                                    else
                                    {
                                        _6908 = _6900;
                                    }
                                    float _18934;
                                    float _18939;
                                    float _18944;
                                    int _18949;
                                    if (_6908)
                                    {
                                        bool _6914 = _6723.x > 0.0;
                                        float _18935;
                                        if (_6914)
                                        {
                                            _18935 = -_6723.z;
                                        }
                                        else
                                        {
                                            _18935 = _6723.z;
                                        }
                                        _18949 = _6914 ? 0 : 1;
                                        _18944 = _6897;
                                        _18939 = -_6723.y;
                                        _18934 = _18935;
                                    }
                                    else
                                    {
                                        bool _6934 = _6899 >= _6897;
                                        bool _6942;
                                        if (_6934)
                                        {
                                            _6942 = _6899 >= _6895.z;
                                        }
                                        else
                                        {
                                            _6942 = _6934;
                                        }
                                        float _18936;
                                        float _18941;
                                        float _18946;
                                        int _18951;
                                        if (_6942)
                                        {
                                            bool _6948 = _6723.y > 0.0;
                                            float _18942;
                                            if (_6948)
                                            {
                                                _18942 = _6723.z;
                                            }
                                            else
                                            {
                                                _18942 = -_6723.z;
                                            }
                                            _18951 = _6948 ? 2 : 3;
                                            _18946 = _6899;
                                            _18941 = _18942;
                                            _18936 = _6723.x;
                                        }
                                        else
                                        {
                                            bool _6966 = _6723.z > 0.0;
                                            float _18938;
                                            if (_6966)
                                            {
                                                _18938 = _6723.x;
                                            }
                                            else
                                            {
                                                _18938 = -_6723.x;
                                            }
                                            _18951 = _6966 ? 4 : 5;
                                            _18946 = _6895.z;
                                            _18941 = -_6723.y;
                                            _18936 = _18938;
                                        }
                                        _18949 = _18951;
                                        _18944 = _18946;
                                        _18939 = _18941;
                                        _18934 = _18936;
                                    }
                                    float2 _6991 = (float2(_18934, _18939) / float2(2.0 * _18944)) + float2(0.5);
                                    _6991.y = 1.0 - _6991.y;
                                    float3 _6747 = float3(fast::clamp(_6586 + (_6991 * float2(0.03125)), _6651, _6657), _6636);
                                    float _18954;
                                    do
                                    {
                                        if (_18949 == 0)
                                        {
                                            _18954 = _2185.sample_compare(_2185Smplr, _6747.xy, _6636);
                                            break;
                                        }
                                        else
                                        {
                                            if (_18949 == 1)
                                            {
                                                _18954 = _2196.sample_compare(_2196Smplr, _6747.xy, _6636);
                                                break;
                                            }
                                            else
                                            {
                                                if (_18949 == 2)
                                                {
                                                    _18954 = _2207.sample_compare(_2207Smplr, _6747.xy, _6636);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_18949 == 3)
                                                    {
                                                        _18954 = _2218.sample_compare(_2218Smplr, _6747.xy, _6636);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_18949 == 4)
                                                        {
                                                            _18954 = _2229.sample_compare(_2229Smplr, _6747.xy, _6636);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            _18954 = _2236.sample_compare(_2236Smplr, _6747.xy, _6636);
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
                                    _6751 = _18933 + _18954;
                                }
                                _18971 = _18933 / float(_6677);
                                break;
                            } while(false);
                            if (_18971 <= 0.0)
                            {
                                _19098 = _18606;
                                _19097 = _18603;
                                break;
                            }
                            bool _6444 = !_6407;
                            bool _6450;
                            if (_6444)
                            {
                                _6450 = _343._m19 != 0;
                            }
                            else
                            {
                                _6450 = _6444;
                            }
                            float _19084;
                            if (_6450)
                            {
                                float _19051;
                                do
                                {
                                    float3 _7085 = fast::normalize(float3(dot(_6396, _3796._m4), dot(_6396, _3796._m5), dot(_6396, _3796._m3)));
                                    float2 _7098 = ((_7085.xy / float2(fast::max(_7085.z, 0.100000001490116119384765625))) * _4424) * _4424;
                                    float _7104 = length(_7098) / exp2(_3813.y);
                                    float _7206 = fast::clamp((_7104 - 0.5) * 0.666666686534881591796875, 0.0, 1.0);
                                    if (_7206 <= 0.0)
                                    {
                                        _19051 = 1.0;
                                        break;
                                    }
                                    float3 _7213 = float3(_17421, 1.0);
                                    float4 _7215 = _992.sample(_992Smplr, _7213.xy, uint(rint(_7213.z)), level(_3813.y));
                                    float _7216 = _7215.w;
                                    float _7117 = 1.0 - _7216;
                                    float _7120 = _7206 * _7117;
                                    float _7137 = fast::clamp(ceil(((_7104 * _7120) * 2.0) * _343._m21), 1.0, 16.0 * _343._m21);
                                    float3 _7154 = float3((_7098 * _7120) * (float2(1.0) / float2(int3(_992.get_width(), _992.get_height(), _992.get_array_size()).xy)), _7117) / float3(_7137);
                                    float _19046;
                                    float3 _19049;
                                    _19049 = float3(_17421, _7216);
                                    _19046 = 0.0;
                                    int _19045 = 0;
                                    for (;;)
                                    {
                                        bool _7166 = _19045 < int(_7137);
                                        bool _7172;
                                        if (_7166)
                                        {
                                            _7172 = (_19046 * 32.0) < 1.0;
                                        }
                                        else
                                        {
                                            _7172 = _7166;
                                        }
                                        if (_7172)
                                        {
                                            float3 _7176 = _19049 + _7154;
                                            float3 _7223 = float3(_7176.xy, 1.0);
                                            _19049 = _7176;
                                            _19046 = fast::max(_19046, _992.sample(_992Smplr, _7223.xy, uint(rint(_7223.z)), level(_3813.y)).w - _7176.z);
                                            _19045++;
                                            continue;
                                        }
                                        else
                                        {
                                            break;
                                        }
                                    }
                                    _19051 = fast::clamp(1.0 - (_19046 * 32.0), 0.0, 1.0);
                                    break;
                                } while(false);
                                float _6457 = _18971 * _19051;
                                if (_6457 <= 0.0)
                                {
                                    _19098 = _18606;
                                    _19097 = _18603;
                                    break;
                                }
                                _19084 = _6457;
                            }
                            else
                            {
                                _19084 = _18971;
                            }
                            _19098 = _18606 + ((_6516 * _18913) * _19084);
                            _19097 = _18603 + (((_6516 * _19084) * _16773.xyz) * powr(fast::max(0.0, dot(fast::normalize(_6396 + _3801), _18590)), _18589.w));
                            break;
                        } while(false);
                        _19536 = _19098;
                        _19535 = _19097;
                    }
                    else
                    {
                        _19536 = _18606;
                        _19535 = _18603;
                    }
                }
                float3 _18657;
                do
                {
                    float4 _7346 = _1435.sample(_1435Smplr, _3796._m7);
                    float3 _7354 = ((_7346.xyz * 2.0) - float3(1.0)) * _343._m15;
                    float _7272 = length(_7354);
                    if (_7272 == 0.0)
                    {
                        _18657 = _18606;
                        break;
                    }
                    float _7298 = _7272 * ((dot(_3796._m3, fast::normalize(float3x3(_343._m2[0].xyz, _343._m2[1].xyz, _343._m2[2].xyz) * _7354)) < (-0.25)) ? 0.25 : 1.0);
                    if (_7298 == 0.0)
                    {
                        _18657 = _18606;
                        break;
                    }
                    float3 _7314 = (_3796._m0 * 0.0500000007450580596923828125) + float3(float(_343._m11) * 0.0005000000237487256526947021484375);
                    float3 _7369 = floor(_7314);
                    float3 _7372 = _7314 - _7369;
                    float3 _7380 = (_7372 * _7372) * (float3(3.0) - (_7372 * 2.0));
                    float3 _7454 = fract(_7369 * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _7463 = _7454 + float3(dot(_7454, _7454.yxz + float3(19.1900005340576171875)));
                    float _7465 = _7463.x;
                    float _7467 = _7463.y;
                    float _7470 = _7463.z;
                    float3 _7497 = fract((_7369 + float3(1.0, 0.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _7506 = _7497 + float3(dot(_7497, _7497.yxz + float3(19.1900005340576171875)));
                    float _7508 = _7506.x;
                    float _7510 = _7506.y;
                    float _7513 = _7506.z;
                    float _7394 = _7380.x;
                    float3 _7540 = fract((_7369 + float3(0.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _7549 = _7540 + float3(dot(_7540, _7540.yxz + float3(19.1900005340576171875)));
                    float _7551 = _7549.x;
                    float _7553 = _7549.y;
                    float _7556 = _7549.z;
                    float3 _7583 = fract((_7369 + float3(1.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _7592 = _7583 + float3(dot(_7583, _7583.yxz + float3(19.1900005340576171875)));
                    float _7594 = _7592.x;
                    float _7596 = _7592.y;
                    float _7599 = _7592.z;
                    float _7412 = _7380.z;
                    float3 _7626 = fract((_7369 + float3(0.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _7635 = _7626 + float3(dot(_7626, _7626.yxz + float3(19.1900005340576171875)));
                    float _7637 = _7635.x;
                    float _7639 = _7635.y;
                    float _7642 = _7635.z;
                    float3 _7669 = fract((_7369 + float3(1.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _7678 = _7669 + float3(dot(_7669, _7669.yxz + float3(19.1900005340576171875)));
                    float _7680 = _7678.x;
                    float _7682 = _7678.y;
                    float _7685 = _7678.z;
                    float3 _7712 = fract((_7369 + float3(0.0, 1.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _7721 = _7712 + float3(dot(_7712, _7712.yxz + float3(19.1900005340576171875)));
                    float _7723 = _7721.x;
                    float _7725 = _7721.y;
                    float _7728 = _7721.z;
                    float3 _7755 = fract((_7369 + float3(1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _7764 = _7755 + float3(dot(_7755, _7755.yxz + float3(19.1900005340576171875)));
                    float _7766 = _7764.x;
                    float _7768 = _7764.y;
                    float _7771 = _7764.z;
                    float _7449 = mix(mix(mix(dot(_7372, float3(-1.0) + (fract(float3((_7465 + _7467) * _7470, (_7465 + _7470) * _7467, (_7467 + _7470) * _7465)) * 2.0)), dot(_7372 - float3(1.0, 0.0, 0.0), float3(-1.0) + (fract(float3((_7508 + _7510) * _7513, (_7508 + _7513) * _7510, (_7510 + _7513) * _7508)) * 2.0)), _7394), mix(dot(_7372 - float3(0.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_7551 + _7553) * _7556, (_7551 + _7556) * _7553, (_7553 + _7556) * _7551)) * 2.0)), dot(_7372 - float3(1.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_7594 + _7596) * _7599, (_7594 + _7599) * _7596, (_7596 + _7599) * _7594)) * 2.0)), _7394), _7412), mix(mix(dot(_7372 - float3(0.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_7637 + _7639) * _7642, (_7637 + _7642) * _7639, (_7639 + _7642) * _7637)) * 2.0)), dot(_7372 - float3(1.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_7680 + _7682) * _7685, (_7680 + _7685) * _7682, (_7682 + _7685) * _7680)) * 2.0)), _7394), mix(dot(_7372 - float3(0.0, 1.0, 1.0), float3(-1.0) + (fract(float3((_7723 + _7725) * _7728, (_7723 + _7728) * _7725, (_7725 + _7728) * _7723)) * 2.0)), dot(_7372 - float3(1.0), float3(-1.0) + (fract(float3((_7766 + _7768) * _7771, (_7766 + _7771) * _7768, (_7768 + _7771) * _7766)) * 2.0)), _7394), _7412), _7380.y);
                    _18657 = _18606 + fast::max(float3(0.0), ((_5274 + _18606) * _7298) * fast::clamp(powr(1.019999980926513671875 - abs(_7449), 5.0), 0.0, 1.0));
                    break;
                } while(false);
                bool _7821 = (_1016._m7 & 112) != int(0u);
                bool _7825 = (_1016._m7 & 8) != int(0u);
                bool _7828 = _1016._m14 != 0;
                float _7966 = 1.0 - fast::clamp(_4801 * 0.001953125, 0.0, 1.0);
                float3 _18659;
                float3 _18660;
                _18660 = _18657;
                _18659 = _18603;
                float3 _19549;
                float3 _19550;
                float _19705;
                float _18788;
                for (int _18658 = 0; _18658 < _343._m27; _18788 = _19705, _18660 = _19550, _18659 = _19549, _18658++)
                {
                    float3 _7850 = fast::normalize(_343._m2 * float4(_343._m29[_18658]._m0.xyz, 0.0)).xyz;
                    float _7854 = dot(_7850, _18590);
                    float _18756;
                    if ((_7821 || _7825) || _7828)
                    {
                        _18756 = abs(_7854);
                    }
                    else
                    {
                        _18756 = fast::max(0.0, _7854);
                    }
                    if (_18756 <= 0.0)
                    {
                        _19705 = _18788;
                        _19550 = _18660;
                        _19549 = _18659;
                        continue;
                    }
                    float _18805;
                    if (_343._m29[_18658]._m5 > 0.0)
                    {
                        float _8010 = mix(1.0, _1627.sample(_1627Smplr, (((_3796._m0.xy + (_343._m41.xy * (_343._m41.z - _3796._m0.z))) - _343._m40.xy) * _343._m40.zw), level(0.0)).x, _343._m29[_18658]._m5 * fast::clamp(1.0 - ((_3796._m0.z - _343._m41.z) * _343._m41.w), 0.0, 1.0));
                        if (_8010 <= 0.0)
                        {
                            _19705 = _18788;
                            _19550 = _18660;
                            _19549 = _18659;
                            continue;
                        }
                        _18805 = _8010;
                    }
                    else
                    {
                        _18805 = 1.0;
                    }
                    float _18783;
                    do
                    {
                        if (_343._m29[_18658]._m3 == 0)
                        {
                            _18783 = 1.0;
                            break;
                        }
                        float2 _8062 = float2(1.0) / float2(int3(_1743.get_width(), _1743.get_height(), _1743.get_array_size()).xy);
                        bool _18775;
                        float _18784;
                        int _18759 = 0;
                        for (;;)
                        {
                            if (_18759 < _343._m29[_18658]._m3)
                            {
                                int _8145 = _18759 / 4;
                                int _8147 = spvSMod(_18759, 4);
                                float4 _8163 = _343._m29[_18658]._m7[_18759] * float4(_3796._m0 + (_5220 * _343._m29[_18658]._m2[_8145][_8147]), 1.0);
                                float _8166 = _8163.x * 0.5;
                                float _8167 = _8166 + 0.5;
                                float _8170 = _8163.y * 0.5;
                                float _8171 = 0.5 - _8170;
                                float _8173 = _8163.z;
                                float3 _8174 = float3(_8167, _8171, _8173);
                                float _8190 = _8062.x * 2.0;
                                float _8191 = fast::min(fast::min(_8167, _8171), fast::min(0.5 - _8166, _8170 + 0.5)) - _8190;
                                if ((isunordered(_8191, 0.0) || _8191 < 0.0))
                                {
                                    _18759++;
                                    continue;
                                }
                                float _8239 = float(_343._m29[_18658]._m4 + _18759);
                                int _18760;
                                float _18761;
                                _18761 = 0.0;
                                _18760 = -1;
                                float _18782;
                                for (; _18760 <= 1; _18761 = _18782, _18760++)
                                {
                                    _18782 = _18761;
                                    for (int _18780 = -1; _18780 <= 1; )
                                    {
                                        float4 _8266 = float4(_8174.xy + (float2(float(_18760), float(_18780)) * _8062), _8239, _8173);
                                        _18782 += _1743.sample_compare(_1743Smplr, _8266.xy, uint(rint(_8266.z)), _8173);
                                        _18780++;
                                        continue;
                                    }
                                }
                                float _8280 = _18761 * 0.111111111938953399658203125;
                                int _8211 = _18759 + 1;
                                bool _8217 = _343._m29[_18658]._m6 > 0.0;
                                float _18762;
                                if ((_8211 == _343._m29[_18658]._m3) && _8217)
                                {
                                    _18762 = mix(1.0, _8280, fast::clamp(_8191 / _343._m29[_18658]._m6, 0.0, 1.0));
                                }
                                else
                                {
                                    _18762 = _8280;
                                }
                                float _8087 = _8191 * 10.0;
                                bool _8089 = _8087 < 1.0;
                                bool _8096;
                                if (_8089)
                                {
                                    _8096 = _8211 < _343._m29[_18658]._m3;
                                }
                                else
                                {
                                    _8096 = _8089;
                                }
                                float _18772;
                                if (_8096)
                                {
                                    float4 _8305 = _343._m29[_18658]._m7[_8211] * float4(_3796._m0 + (_5220 * _343._m29[_18658]._m2[_8211 / 4][spvSMod(_8211, 4)]), 1.0);
                                    float _8308 = _8305.x * 0.5;
                                    float _8309 = _8308 + 0.5;
                                    float _8312 = _8305.y * 0.5;
                                    float _8313 = 0.5 - _8312;
                                    float _8315 = _8305.z;
                                    float3 _8316 = float3(_8309, _8313, _8315);
                                    float _8333 = fast::min(fast::min(_8309, _8313), fast::min(0.5 - _8308, _8312 + 0.5)) - _8190;
                                    float _18773;
                                    if (_8333 >= 0.0)
                                    {
                                        float _8381 = float(_343._m29[_18658]._m4 + _8211);
                                        int _18767;
                                        float _18768;
                                        _18768 = 0.0;
                                        _18767 = -1;
                                        float _18779;
                                        for (; _18767 <= 1; _18768 = _18779, _18767++)
                                        {
                                            _18779 = _18768;
                                            for (int _18777 = -1; _18777 <= 1; )
                                            {
                                                float4 _8408 = float4(_8316.xy + (float2(float(_18767), float(_18777)) * _8062), _8381, _8315);
                                                _18779 += _1743.sample_compare(_1743Smplr, _8408.xy, uint(rint(_8408.z)), _8315);
                                                _18777++;
                                                continue;
                                            }
                                        }
                                        float _8422 = _18768 * 0.111111111938953399658203125;
                                        float _18769;
                                        if (((_18759 + 2) == _343._m29[_18658]._m3) && _8217)
                                        {
                                            _18769 = mix(1.0, _8422, fast::clamp(_8333 / _343._m29[_18658]._m6, 0.0, 1.0));
                                        }
                                        else
                                        {
                                            _18769 = _8422;
                                        }
                                        _18773 = mix(_18769, _18762, _8087);
                                    }
                                    else
                                    {
                                        float _18774;
                                        if (_8217)
                                        {
                                            _18774 = mix(1.0, _18762, _8087);
                                        }
                                        else
                                        {
                                            _18774 = _18762;
                                        }
                                        _18773 = _18774;
                                    }
                                    _18772 = _18773;
                                }
                                else
                                {
                                    _18772 = _18762;
                                }
                                _18784 = _18772;
                                _18775 = true;
                                break;
                            }
                            else
                            {
                                _18784 = _18788;
                                _18775 = false;
                                break;
                            }
                        }
                        if (_18775)
                        {
                            _18783 = _18784;
                            break;
                        }
                        _18783 = 1.0;
                        break;
                    } while(false);
                    float _7896 = _18805 * _18783;
                    if (_7896 <= 0.0)
                    {
                        _19705 = _18783;
                        _19550 = _18660;
                        _19549 = _18659;
                        continue;
                    }
                    bool _7902 = !_7828;
                    bool _7908;
                    if (_7902)
                    {
                        _7908 = _343._m19 != 0;
                    }
                    else
                    {
                        _7908 = _7902;
                    }
                    bool _7914;
                    if (_7908)
                    {
                        _7914 = _4424 != 0.0;
                    }
                    else
                    {
                        _7914 = _7908;
                    }
                    float _18903;
                    if (_7914 && (_7966 > 0.0))
                    {
                        float _18858;
                        do
                        {
                            float3 _8460 = fast::normalize(float3(dot(_7850, _3796._m4), dot(_7850, _3796._m5), dot(_7850, _3796._m3)));
                            float2 _8473 = ((_8460.xy / float2(fast::max(_8460.z, 0.100000001490116119384765625))) * _4424) * _4424;
                            float _8479 = length(_8473) / exp2(_3813.y);
                            float _8581 = fast::clamp((_8479 - 0.5) * 0.666666686534881591796875, 0.0, 1.0);
                            if (_8581 <= 0.0)
                            {
                                _18858 = 1.0;
                                break;
                            }
                            float3 _8588 = float3(_17421, 1.0);
                            float4 _8590 = _992.sample(_992Smplr, _8588.xy, uint(rint(_8588.z)), level(_3813.y));
                            float _8591 = _8590.w;
                            float _8492 = 1.0 - _8591;
                            float _8495 = _8581 * _8492;
                            float _8512 = fast::clamp(ceil(((_8479 * _8495) * 2.0) * _343._m21), 1.0, 16.0 * _343._m21);
                            float3 _8529 = float3((_8473 * _8495) * (float2(1.0) / float2(int3(_992.get_width(), _992.get_height(), _992.get_array_size()).xy)), _8492) / float3(_8512);
                            float _18853;
                            float3 _18856;
                            _18856 = float3(_17421, _8591);
                            _18853 = 0.0;
                            int _18852 = 0;
                            for (;;)
                            {
                                bool _8541 = _18852 < int(_8512);
                                bool _8547;
                                if (_8541)
                                {
                                    _8547 = (_18853 * 32.0) < 1.0;
                                }
                                else
                                {
                                    _8547 = _8541;
                                }
                                if (_8547)
                                {
                                    float3 _8551 = _18856 + _8529;
                                    float3 _8598 = float3(_8551.xy, 1.0);
                                    _18856 = _8551;
                                    _18853 = fast::max(_18853, _992.sample(_992Smplr, _8598.xy, uint(rint(_8598.z)), level(_3813.y)).w - _8551.z);
                                    _18852++;
                                    continue;
                                }
                                else
                                {
                                    break;
                                }
                            }
                            _18858 = fast::clamp(1.0 - (_18853 * 32.0), 0.0, 1.0);
                            break;
                        } while(false);
                        float _7926 = _7896 * mix(1.0, _18858, _7966);
                        if (_7926 <= 0.0)
                        {
                            _19705 = _18783;
                            _19550 = _18660;
                            _19549 = _18659;
                            continue;
                        }
                        _18903 = _7926;
                    }
                    else
                    {
                        _18903 = _7896;
                    }
                    float3 _8621 = (_343._m29[_18658]._m1.xyz * _343._m29[_18658]._m1.w) * _343._m13;
                    float3 _8634 = powr(fast::max(mix(float3(dot(_8621, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _8621, float3(_343._m14)), float3(0.0)), float3(2.2000000476837158203125));
                    _19705 = _18783;
                    _19550 = _18660 + ((_8634 * _18756) * _18903);
                    _19549 = _18659 + (((_8634 * _18903) * _16773.xyz) * powr(fast::max(0.0, dot(fast::normalize(_7850 + _3801), _18590)), _18589.w));
                }
                _18667 = _18659;
                _18662 = _18660;
                _18661 = _5274;
            }
            else
            {
                _18667 = float3(0.0);
                _18662 = float3(0.0);
                _18661 = float3(0.0);
            }
            float3 _18676;
            float3 _18677;
            float3 _18678;
            if (_4803 > 0.0)
            {
                float3 _4841 = float3(_4803);
                bool _8686;
                if (_3735)
                {
                    _8686 = (_1016._m7 & 120) == 0;
                }
                else
                {
                    _8686 = _3735;
                }
                float3 _8689 = fast::normalize(_3796._m1);
                float3 _18664;
                _18664 = float3(0.0);
                float3 _19551;
                for (int _18663 = 0; _18663 < _343._m27; _18664 = _19551, _18663++)
                {
                    float _8702 = dot(_343._m29[_18663]._m0.xyz, _8689);
                    float _18734;
                    if (_8686)
                    {
                        _18734 = fast::max(0.0, _8702);
                    }
                    else
                    {
                        _18734 = abs(_8702);
                    }
                    if (_18734 <= 0.0)
                    {
                        _19551 = _18664;
                        continue;
                    }
                    float _18736;
                    if (_343._m29[_18663]._m5 > 0.0)
                    {
                        _18736 = mix(1.0, _1627.sample(_1627Smplr, (((_3796._m0.xy + (_343._m41.xy * (_343._m41.z - _3796._m0.z))) - _343._m40.xy) * _343._m40.zw), level(0.0)).x, _343._m29[_18663]._m5 * fast::clamp(1.0 - ((_3796._m0.z - _343._m41.z) * _343._m41.w), 0.0, 1.0));
                    }
                    else
                    {
                        _18736 = 1.0;
                    }
                    float _18749;
                    if (_18736 > 0.0)
                    {
                        float _18739;
                        do
                        {
                            int _8818 = _343._m29[_18663]._m3 - 1;
                            if (_8818 < 0)
                            {
                                _18739 = 1.0;
                                break;
                            }
                            float4 _8899 = _343._m29[_18663]._m7[_8818] * float4(_3796._m0 + (_8689 * _343._m29[_18663]._m2[_8818 / 4][spvSMod(_8818, 4)]), 1.0);
                            float _8902 = _8899.x * 0.5;
                            float _8903 = _8902 + 0.5;
                            float _8906 = _8899.y * 0.5;
                            float _8907 = 0.5 - _8906;
                            float _8909 = _8899.z;
                            float _8927 = fast::min(fast::min(_8903, _8907), fast::min(0.5 - _8902, _8906 + 0.5)) - ((float2(1.0) / float2(int3(_1743.get_width(), _1743.get_height(), _1743.get_array_size()).xy)).x * 2.0);
                            if ((isunordered(_8927, 0.0) || _8927 < 0.0))
                            {
                                _18739 = 1.0;
                                break;
                            }
                            float4 _8854 = float4(_8903, _8907, float(_343._m29[_18663]._m4 + _8818), _8909);
                            float _8856 = _1743.sample_compare(_1743Smplr, _8854.xy, uint(rint(_8854.z)), _8909);
                            float _18738;
                            if (_343._m29[_18663]._m6 > 0.0)
                            {
                                _18738 = mix(1.0, _8856, fast::clamp(_8927 / _343._m29[_18663]._m6, 0.0, 1.0));
                            }
                            else
                            {
                                _18738 = _8856;
                            }
                            _18739 = _18738;
                            break;
                        } while(false);
                        _18749 = _18736 * _18739;
                    }
                    else
                    {
                        _18749 = _18736;
                    }
                    float3 _8949 = (_343._m29[_18663]._m1.xyz * _343._m29[_18663]._m1.w) * _343._m13;
                    _19551 = _18664 + ((powr(fast::max(mix(float3(dot(_8949, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _8949, float3(_343._m14)), float3(0.0)), float3(2.2000000476837158203125)) * _18734) * _18749);
                }
                _18678 = mix(_18661, _3796._m9, _4841);
                _18677 = mix(_18662, _3796._m10 + _18664, _4841);
                _18676 = _18667 * (1.0 - _4803);
            }
            else
            {
                _18678 = _18661;
                _18677 = _18662;
                _18676 = _18667;
            }
            float4 _3871 = out.m_3730;
            float3 _8983 = powr(fast::max((powr(fast::max(_3871.xyz, float3(0.0)), float3(2.2000000476837158203125)) * (_18678 + _18677)) + _18676, float3(0.0)), float3(0.4545454680919647216796875));
            out.m_3730.x = _8983.x;
            out.m_3730.y = _8983.y;
            out.m_3730.z = _8983.z;
            float _8991 = _343._m6.w * _343._m34;
            float3 _9065 = transpose(float3x3(_343._m2[0].xyz, _343._m2[1].xyz, _343._m2[2].xyz)) * _343._m2[3].xyz;
            float3 _9066 = -_9065;
            float _9018 = _9066.z;
            float _9022 = fast::min(_9018, _3796._m0.z);
            float _9026 = fast::max(_9018, _3796._m0.z);
            float _9029 = _9026 - _9022;
            float _18725;
            if (_9029 > 1.0)
            {
                _18725 = ((fast::min(_9026, _343._m35) - fast::min(_9022, _343._m35)) + (_343._m37 * (exp((-fast::max(fast::max(_9022, _343._m35) - _343._m35, 0.0)) / _343._m37) - exp((-fast::max(fast::max(_9026, _343._m35) - _343._m35, 0.0)) / _343._m37)))) / _9029;
            }
            else
            {
                _18725 = exp((-fast::max((0.5 * (_9022 + _9026)) - _343._m35, 0.0)) / _343._m37);
            }
            float4 _3892 = out.m_3730;
            float3 _3899 = mix(_3892.xyz, _343._m6.xyz, float3(_8991 * smoothstep(_343._m7.x, fast::max(_343._m7.y, _343._m7.x + 1.0), _3806 * mix(_18725, 1.0, _343._m36))));
            out.m_3730.x = _3899.x;
            out.m_3730.y = _3899.y;
            out.m_3730.z = _3899.z;
            float _18730;
            do
            {
                if (_343._m6.w <= 0.0)
                {
                    _18730 = 0.0;
                    break;
                }
                float _18726;
                do
                {
                    if (_343._m28.y <= 0.0)
                    {
                        _18726 = 0.0;
                        break;
                    }
                    _18726 = smoothstep(_343._m28.x, fast::max(_343._m28.y, _343._m28.x + 1.0), distance(_9066, _3796._m0));
                    break;
                } while(false);
                float _18729;
                do
                {
                    if (_343._m7.w <= 0.0)
                    {
                        _18729 = 0.0;
                        break;
                    }
                    float _18728;
                    _18728 = 0.0;
                    for (int _18727 = 0; _18727 < 16; )
                    {
                        float2 _9233 = mix(_9066.xy, _3796._m0.xy, float2((float(_18727) + 0.5) * 0.0625));
                        float2 _9244 = fast::min(_9233 - _343._m8.xy, _343._m8.zw - _9233);
                        _18728 += (1.0 - smoothstep(0.0, _343._m7.w, fast::min(_9244.x, _9244.y)));
                        _18727++;
                        continue;
                    }
                    _18729 = 1.0 - exp(-(((_18728 * 0.375) * distance(_9066.xy, _3796._m0.xy)) / _343._m7.w));
                    break;
                } while(false);
                _18730 = _343._m6.w * fast::max(_18726, _18729);
                break;
            } while(false);
            if (_18730 > 0.0)
            {
                float4 _3915 = out.m_3730;
                float3 _9284 = fast::normalize(_3796._m0 + _9065);
                float4 _9318 = _915.sample(_915Smplr, float3(-_9284.x, _9284.yz));
                float _9341 = fast::max(dot(_9284, _343._m31.xyz), 0.0);
                float _9345 = 1.0 - abs(_9284.z);
                float _18732;
                do
                {
                    if (_343._m7.z <= 0.0)
                    {
                        _18732 = 0.0;
                        break;
                    }
                    float3 _9400 = fast::normalize(_9284);
                    float _9402 = _9400.z;
                    float _18731;
                    if (_9402 > 0.0)
                    {
                        _18731 = fast::clamp((fast::max(_343._m35 - _9018, 0.0) + (_343._m37 * exp((-fast::max(fast::max(_9018, _343._m35) - _343._m35, 0.0)) / _343._m37))) / (_9402 * _343._m7.y), 0.0, 1.0);
                    }
                    else
                    {
                        _18731 = 1.0;
                    }
                    _18732 = (_8991 * (1.0 - smoothstep(0.0, _343._m7.z, _9402))) * mix(_18731, 1.0, _343._m36);
                    break;
                } while(false);
                float3 _3923 = mix(_3915.xyz, mix((_9318.xyz * _343._m30.xyz) + (_343._m33.xyz * ((((((_9341 * _9341) * _9341) * _9341) * _9345) * _9345) + (0.5 * powr(_9341, 64.0)))), _343._m6.xyz, float3(fast::max(_18732, _343._m6.w * _343._m30.w))), float3(_18730));
                out.m_3730.x = _3923.x;
                out.m_3730.y = _3923.y;
                out.m_3730.z = _3923.z;
            }
        }
        else
        {
            bool _3936 = (_1016._m14 & 6291456) != 0;
            bool _3942;
            if (_3936)
            {
                _3942 = _3044._m2 >= 0;
            }
            else
            {
                _3942 = _3936;
            }
            bool _3950;
            if (_3942)
            {
                _3950 = _3044._m3 != 0;
            }
            else
            {
                _3950 = _3942;
            }
            float2 _17424;
            if (_3942)
            {
                _17424 = gl_FragCoord.xy / float2(_343._m0.zw);
            }
            else
            {
                _17424 = _17421;
            }
            float2 _17431;
            if (_3950)
            {
                float2 _17023 = _17424;
                _17023.x = 1.0 - _17424.x;
                _17431 = _17023;
            }
            else
            {
                _17431 = _17424;
            }
            bool _3982;
            if (_3942)
            {
                _3982 = (_1016._m14 & 16384) == 16384;
            }
            else
            {
                _3982 = _3942;
            }
            float2 _17432;
            if (_3982)
            {
                float3 _3988 = fast::normalize(_3796._m3);
                float3 _9487 = float3(_17421, 1.0);
                float4 _9488 = _992.sample(_992Smplr, _9487.xy, uint(rint(_9487.z)));
                float2 _4020 = (fast::normalize(float3x3(_3796._m4, _3796._m5, _3988) * (((_9488.xyz * 2.0) - float3(1.0)) * float3(_1016._m9, _1016._m9, 1.0))) - _3988).xy * _1016._m23;
                float _4023 = -_4020.y;
                float2 _17026 = _4020;
                _17026.y = _4023;
                float2 _17428;
                if (_3950)
                {
                    _17428 = float2(-_4020.x, _4023);
                }
                else
                {
                    _17428 = _17026;
                }
                _17432 = _17431 + _17428;
            }
            else
            {
                _17432 = _17431;
            }
            float2 _17437;
            if ((_1016._m14 & 32768) == 32768)
            {
                float4 _4066 = _4053.sample(_4053Smplr, (select(_17432, _3796._m6, bool2(_3942)) + float2((float(_343._m11) * _1016._m6.x) * 0.00012500000593718141317367553710938)));
                float2 _4072 = (_4066.xy - float2(0.5)) * _1016._m6.y;
                float2 _17438;
                if (_3942)
                {
                    float2 _4079 = dfdx(_3796._m6);
                    float2 _4083 = dfdy(_3796._m6);
                    float _4086 = _4079.x;
                    float _4088 = _4083.y;
                    float _4091 = _4083.x;
                    float _4093 = _4079.y;
                    float _4095 = (_4086 * _4088) - (_4091 * _4093);
                    float2 _17439;
                    if (abs(_4095) > 9.9999999600419720025001879548654e-13)
                    {
                        float _4106 = _4072.x;
                        float _4111 = _4072.y;
                        float2 _4128 = float2((_4088 * _4106) - (_4091 * _4111), (_4086 * _4111) - (_4093 * _4106)) / float2(_4095);
                        float2 _17435;
                        if (_3950)
                        {
                            float2 _17044 = _4128;
                            _17044.x = -_4128.x;
                            _17435 = _17044;
                        }
                        else
                        {
                            _17435 = _4128;
                        }
                        _17439 = _17432 + (_17435 / float2(_343._m0.zw));
                    }
                    else
                    {
                        _17439 = _17432;
                    }
                    _17438 = _17439;
                }
                else
                {
                    _17438 = _17432 + _4072;
                }
                _17437 = _17438;
            }
            else
            {
                _17437 = _17432;
            }
            float4 _17443;
            if (_3942)
            {
                float3 _4158 = float3(_17437, float(_3044._m2));
                _17443 = float4(_3777.sample(_3777Smplr, _4158.xy, uint(rint(_4158.z))).xyz, 1.0);
            }
            else
            {
                float4 _17444;
                if ((_1016._m14 & 33554432) == 33554432)
                {
                    float3 _9558 = transpose(float3x3(_343._m2[0].xyz, _343._m2[1].xyz, _343._m2[2].xyz)) * _343._m2[3].xyz;
                    float3 _9559 = -_9558;
                    float3 _9514 = fast::normalize(_3796._m0 + _9558);
                    float3 _9519 = faceforward(fast::normalize(_3796._m1), _9514, _3796._m1);
                    float _9524 = fast::clamp(1.0 + dot(_9519, _9514), 0.0, 1.0);
                    float3 _9527 = reflect(_9514, _9519);
                    float4 _9575 = _915.sample(_915Smplr, float3(-_9527.x, _9527.yz));
                    float _9598 = fast::max(dot(_9527, _343._m31.xyz), 0.0);
                    float _9602 = 1.0 - abs(_9527.z);
                    float _17442;
                    do
                    {
                        if (_343._m7.z <= 0.0)
                        {
                            _17442 = 0.0;
                            break;
                        }
                        float3 _9657 = fast::normalize(_9527);
                        float _9659 = _9657.z;
                        float _17441;
                        if (_9659 > 0.0)
                        {
                            float _9663 = _9559.z;
                            _17441 = fast::clamp((fast::max(_343._m35 - _9663, 0.0) + (_343._m37 * exp((-fast::max(fast::max(_9663, _343._m35) - _343._m35, 0.0)) / _343._m37))) / (_9659 * _343._m7.y), 0.0, 1.0);
                        }
                        else
                        {
                            _17441 = 1.0;
                        }
                        _17442 = ((_343._m6.w * _343._m34) * (1.0 - smoothstep(0.0, _343._m7.z, _9659))) * mix(_17441, 1.0, _343._m36);
                        break;
                    } while(false);
                    float3 _9586 = mix((_9575.xyz * _343._m30.xyz) + (_343._m33.xyz * ((((((_9598 * _9598) * _9598) * _9598) * _9602) * _9602) + (0.5 * powr(_9598, 64.0)))), _343._m6.xyz, float3(fast::max(_17442, _343._m6.w * _343._m30.w)));
                    _17444 = float4(_9586, mix(0.07999999821186065673828125, 1.0, (((_9524 * _9524) * _9524) * _9524) * _9524));
                }
                else
                {
                    float4 _17440;
                    do
                    {
                        if ((_1016._m14 & 2048) == 2048)
                        {
                            _17440 = mix(_1171.sample(_1171Smplr, _17437), _1175.sample(_1175Smplr, _17437), float4(_1016._m21));
                            break;
                        }
                        _17440 = _1171.sample(_1171Smplr, _17437);
                        break;
                    } while(false);
                    _17444 = _17440;
                }
                _17443 = _17444;
            }
            float4 _4191 = _17443 * _3796._m8;
            float4 _17447;
            if (_343._m26 == 2)
            {
                float3 _17445;
                do
                {
                    int3 _9821 = clamp(int3(floor(((_3796._m0 - _343._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_343._m5._m3.xyz) - int3(1));
                    int _9848 = (((((_9821.z * int(_343._m5._m3.y)) + _9821.y) * int(_343._m5._m3.x)) + _9821.x) * 2) + 1;
                    if (_1361._m0[_9848] < 3)
                    {
                        _17445 = float3(0.0, 0.20000000298023223876953125, 1.0);
                        break;
                    }
                    else
                    {
                        if (_1361._m0[_9848] < 6)
                        {
                            _17445 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                            break;
                        }
                        else
                        {
                            if (_1361._m0[_9848] < 9)
                            {
                                _17445 = float3(1.0, 0.60000002384185791015625, 0.0);
                                break;
                            }
                        }
                    }
                    _17445 = float3(1.0, 0.100000001490116119384765625, 0.0);
                    break;
                } while(false);
                float3 _9770 = _17445 * (0.5 + dot(_4191.xyz, float3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625)));
                float4 _17056 = _4191;
                _17056.x = _9770.x;
                _17056.y = _9770.y;
                _17056.z = _9770.z;
                _17447 = _17056;
            }
            else
            {
                _17447 = _4191;
            }
            out.m_3730 = _17447;
            if ((_1016._m14 & 65536) == 65536)
            {
                float _9867 = _3806 - _343._m17;
                float _9869 = fast::clamp(_9867 * 0.0078125, 0.0, 1.0);
                float3 _17826;
                float3 _17827;
                float3 _17832;
                if (_9869 < 1.0)
                {
                    float4 _17754;
                    float3 _17755;
                    if ((_1016._m14 & 131072) == 131072)
                    {
                        _17755 = fast::normalize(_3796._m3);
                        _17754 = float4(_17447.xyz, powr(1.0 + _1016._m11, 4.0));
                    }
                    else
                    {
                        float3 _10001 = float3(_17421, 1.0);
                        float3 _10012 = float3(_1016._m9, _1016._m9, 1.0);
                        float3 _10037 = float3(_17421, 2.0);
                        float4 _10038 = _992.sample(_992Smplr, _10037.xy, uint(rint(_10037.z)));
                        float3 _10043 = _10038.xyz * _1016._m10;
                        float4 _17062;
                        _17062.x = _10043.x;
                        _17062.y = _10043.y;
                        _17062.z = _10043.z;
                        float2 _10070;
                        _10070.x = _992.calculate_clamped_lod(_992Smplr, _17421);
                        _10070.y = _992.calculate_unclamped_lod(_992Smplr, _17421);
                        float _10092 = powr(1.0 + (_1016._m11 * _10038.w), 4.0);
                        _17755 = fast::normalize(float3x3(_3796._m4, _3796._m5, _3796._m3) * (((_992.sample(_992Smplr, _10001.xy, uint(rint(_10001.z))).xyz * 2.0) - float3(1.0)) * _10012));
                        _17754 = float4(_17062.xyz * powr((_10092 + 8.0) / (powr(1.0 + _1016._m11, 4.0) + 8.0), 0.4545454680919647216796875), _10092 * fast::min(1.0 / (1.0 + (_10092 * ((1.0 / fast::clamp(length(((_992.sample(_992Smplr, _10001.xy, uint(rint(_10001.z)), level(0.0)).xyz * 2.0) - float3(1.0)) * _10012), 0.0, 1.0)) - 1.0))), 1.0 / (1.0 + (_10092 * ((1.0 / fast::clamp(length(((_992.sample(_992Smplr, _10001.xy, uint(rint(_10001.z)), level(fast::max(1.0, _10070.x))).xyz * 2.0) - float3(1.0)) * _10012), 0.0, 1.0)) - 1.0)))));
                    }
                    float3 _10163 = powr(fast::max(_17754.xyz, float3(0.0)), float3(2.2000000476837158203125));
                    float4 _17077;
                    _17077.x = _10163.x;
                    _17077.y = _10163.y;
                    _17077.z = _10163.z;
                    float _10171 = fract(sin(dot(_3796._m0, float3(12.98980045318603515625, 78.233001708984375, 45.16400146484375))) * 43758.546875) * 6.28318500518798828125;
                    float _9881 = sin(_10171);
                    float _9883 = cos(_10171);
                    float3 _10286 = fast::normalize(_3796._m1);
                    float _10307 = 0.5 * _10286.z;
                    float4 _10345 = _1450.sample(_1450Smplr, _3796._m7);
                    float4 _10352 = _1450.sample(_1450Smplr, _3796._m7);
                    float _10317 = fast::max(0.25, _10345.y) * (1.0 - (_10352.x * _343._m16));
                    float3 _17757;
                    _17757 = float3(0.0);
                    for (int _17756 = 0; _17756 < _343._m27; )
                    {
                        float3 _10405 = (_343._m29[_17756]._m1.xyz * _343._m29[_17756]._m1.w) * _343._m13;
                        _17757 += (powr(fast::max(mix(float3(dot(_10405, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _10405, float3(_343._m14)), float3(0.0)), float3(2.2000000476837158203125)) * fast::max(_343._m29[_17756]._m0.z, 0.0));
                        _17756++;
                        continue;
                    }
                    float3 _10340 = (powr(fast::max((powr(float3(2.0) + _915.sample(_915Smplr, _10286, level(6.0)).xyz, float3(2.0)) * float3(_343._m12)) * _10317, float3(0.0)), float3(2.2000000476837158203125)) * mix(0.5, 1.0, 0.5 + _10307)) + (((_17757 * float3(0.1500000059604644775390625, 0.1599999964237213134765625, 0.0900000035762786865234375)) * powr(fast::max(float3(_10317), float3(0.0)), float3(2.2000000476837158203125))) * (0.5 - _10307));
                    float3 _17769;
                    float3 _17772;
                    if (_343._m23 == 0)
                    {
                        int3 _10446 = clamp(int3(floor(((_3796._m0 - _343._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_343._m5._m3.xyz) - int3(1));
                        int _10467 = ((((_10446.z * int(_343._m5._m3.y)) + _10446.y) * int(_343._m5._m3.x)) + _10446.x) * 2;
                        int _10473 = _10467 + 1;
                        float3 _17770;
                        float3 _17773;
                        _17773 = float3(0.0);
                        _17770 = float3(0.0);
                        float3 _18515;
                        float3 _18516;
                        for (int _17758 = 0; _17758 < _1361._m0[_10473]; _17773 = _18516, _17770 = _18515, _17758++)
                        {
                            int _10216 = _1361._m0[_10467] + _17758;
                            do
                            {
                                float3 _10513 = _3007._m1[_1378._m0[_10216]]._m0.xyz - _3796._m0;
                                float _10522 = fast::clamp(1.0 - (length(_10513) / _3007._m1[_1378._m0[_10216]]._m0.w), 0.0, 1.0);
                                if (_10522 <= 0.0)
                                {
                                    _18516 = _17773;
                                    _18515 = _17770;
                                    break;
                                }
                                float3 _10536 = fast::normalize(_343._m2 * float4(_10513, 0.0)).xyz;
                                bool _10547 = _1016._m14 != 0;
                                float _10551 = dot(_10536, _17755);
                                float _18331;
                                if ((((_1016._m7 & 112) != int(0u)) || ((_1016._m7 & 8) != int(0u))) || _10547)
                                {
                                    _18331 = abs(_10551);
                                }
                                else
                                {
                                    _18331 = fast::max(0.0, _10551);
                                }
                                if ((_10522 * _18331) <= 0.0)
                                {
                                    _18516 = _17773;
                                    _18515 = _17770;
                                    break;
                                }
                                float3 _10643 = (_3007._m1[_1378._m0[_10216]]._m1.xyz * _3007._m1[_1378._m0[_10216]]._m1.w) * _343._m13;
                                float3 _10656 = powr(fast::max(mix(float3(dot(_10643, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _10643, float3(_343._m14)) * _10522, float3(0.0)), float3(2.2000000476837158203125));
                                float _18389;
                                do
                                {
                                    if (_3007._m1[_1378._m0[_10216]]._m2.x < 0.0)
                                    {
                                        _18389 = 1.0;
                                        break;
                                    }
                                    float2 _10719 = float2(int2(_2185.get_width(), _2185.get_height()));
                                    float2 _10726 = _3007._m1[_1378._m0[_10216]]._m2 / _10719;
                                    float3 _10736 = _3796._m0 - _3007._m1[_1378._m0[_10216]]._m0.xyz;
                                    float _10748 = ((_3007._m1[_1378._m0[_10216]]._m0.w * 3.0) * (length(_10736) / _3007._m1[_1378._m0[_10216]]._m0.w)) * 0.004999999888241291046142578125;
                                    float3 _10770 = (_3796._m0 + ((_3796._m1 * _10748) * (1.0 - fast::max(dot(_3796._m1, fast::normalize(-_10736)), 0.0)))) - _3007._m1[_1378._m0[_10216]]._m0.xyz;
                                    float _10776 = length(_10770) / _3007._m1[_1378._m0[_10216]]._m0.w;
                                    float3 _10907 = abs(_10770);
                                    float _10909 = _10907.x;
                                    float _10911 = _10907.y;
                                    bool _10912 = _10909 >= _10911;
                                    bool _10920;
                                    if (_10912)
                                    {
                                        _10920 = _10909 >= _10907.z;
                                    }
                                    else
                                    {
                                        _10920 = _10912;
                                    }
                                    int _18334;
                                    if (_10920)
                                    {
                                        _18334 = (_10770.x > 0.0) ? 0 : 1;
                                    }
                                    else
                                    {
                                        bool _10946 = _10911 >= _10909;
                                        bool _10954;
                                        if (_10946)
                                        {
                                            _10954 = _10911 >= _10907.z;
                                        }
                                        else
                                        {
                                            _10954 = _10946;
                                        }
                                        int _18336;
                                        if (_10954)
                                        {
                                            _18336 = (_10770.y > 0.0) ? 2 : 3;
                                        }
                                        else
                                        {
                                            _18336 = (_10770.z > 0.0) ? 4 : 5;
                                        }
                                        _18334 = _18336;
                                    }
                                    float3 _18339;
                                    float3 _18344;
                                    if (_18334 == 0)
                                    {
                                        _18344 = float3(0.0, -1.0, 0.0);
                                        _18339 = float3(0.0, 0.0, -1.0);
                                    }
                                    else
                                    {
                                        float3 _18340;
                                        float3 _18345;
                                        if (_18334 == 1)
                                        {
                                            _18345 = float3(0.0, -1.0, 0.0);
                                            _18340 = float3(0.0, 0.0, 1.0);
                                        }
                                        else
                                        {
                                            float3 _18341;
                                            float3 _18346;
                                            if (_18334 == 2)
                                            {
                                                _18346 = float3(0.0, 0.0, 1.0);
                                                _18341 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                bool _11018 = _18334 == 3;
                                                float3 _18342;
                                                if (_11018)
                                                {
                                                    _18342 = float3(1.0, 0.0, 0.0);
                                                }
                                                else
                                                {
                                                    _18342 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_18334 == 4));
                                                }
                                                _18346 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_11018));
                                                _18341 = _18342;
                                            }
                                            _18345 = _18346;
                                            _18340 = _18341;
                                        }
                                        _18344 = _18345;
                                        _18339 = _18340;
                                    }
                                    float2 _10788 = float2(0.5) / _10719;
                                    float2 _10791 = _10726 + _10788;
                                    float2 _10797 = (_10726 + float2(0.03125)) - _10788;
                                    float _10804 = _10522 * fast::clamp(1.0 - (_3806 * 0.00048828125), 0.0, 1.0);
                                    int _18349;
                                    if (_10804 > 0.300000011920928955078125)
                                    {
                                        _18349 = 1;
                                    }
                                    else
                                    {
                                        _18349 = (_10804 > 0.100000001490116119384765625) ? 2 : 4;
                                    }
                                    int _10817 = max(1, (_343._m18 / _18349));
                                    float _18351;
                                    _18351 = 0.0;
                                    float _10891;
                                    for (int _18350 = 0; _18350 < _10817; _18351 = _10891, _18350++)
                                    {
                                        float3 _10863 = _10770 + (((_18339 * ((_9883 * _2452[_18350].x) - (_9881 * _2452[_18350].y))) - (_18344 * ((_9881 * _2452[_18350].x) + (_9883 * _2452[_18350].y)))) * _10748);
                                        float3 _11035 = abs(_10863);
                                        float _11037 = _11035.x;
                                        float _11039 = _11035.y;
                                        bool _11040 = _11037 >= _11039;
                                        bool _11048;
                                        if (_11040)
                                        {
                                            _11048 = _11037 >= _11035.z;
                                        }
                                        else
                                        {
                                            _11048 = _11040;
                                        }
                                        float _18352;
                                        float _18357;
                                        float _18362;
                                        int _18367;
                                        if (_11048)
                                        {
                                            bool _11054 = _10863.x > 0.0;
                                            float _18353;
                                            if (_11054)
                                            {
                                                _18353 = -_10863.z;
                                            }
                                            else
                                            {
                                                _18353 = _10863.z;
                                            }
                                            _18367 = _11054 ? 0 : 1;
                                            _18362 = _11037;
                                            _18357 = -_10863.y;
                                            _18352 = _18353;
                                        }
                                        else
                                        {
                                            bool _11074 = _11039 >= _11037;
                                            bool _11082;
                                            if (_11074)
                                            {
                                                _11082 = _11039 >= _11035.z;
                                            }
                                            else
                                            {
                                                _11082 = _11074;
                                            }
                                            float _18354;
                                            float _18359;
                                            float _18364;
                                            int _18369;
                                            if (_11082)
                                            {
                                                bool _11088 = _10863.y > 0.0;
                                                float _18360;
                                                if (_11088)
                                                {
                                                    _18360 = _10863.z;
                                                }
                                                else
                                                {
                                                    _18360 = -_10863.z;
                                                }
                                                _18369 = _11088 ? 2 : 3;
                                                _18364 = _11039;
                                                _18359 = _18360;
                                                _18354 = _10863.x;
                                            }
                                            else
                                            {
                                                bool _11106 = _10863.z > 0.0;
                                                float _18356;
                                                if (_11106)
                                                {
                                                    _18356 = _10863.x;
                                                }
                                                else
                                                {
                                                    _18356 = -_10863.x;
                                                }
                                                _18369 = _11106 ? 4 : 5;
                                                _18364 = _11035.z;
                                                _18359 = -_10863.y;
                                                _18354 = _18356;
                                            }
                                            _18367 = _18369;
                                            _18362 = _18364;
                                            _18357 = _18359;
                                            _18352 = _18354;
                                        }
                                        float2 _11131 = (float2(_18352, _18357) / float2(2.0 * _18362)) + float2(0.5);
                                        _11131.y = 1.0 - _11131.y;
                                        float3 _10887 = float3(fast::clamp(_10726 + (_11131 * float2(0.03125)), _10791, _10797), _10776);
                                        float _18372;
                                        do
                                        {
                                            if (_18367 == 0)
                                            {
                                                _18372 = _2185.sample_compare(_2185Smplr, _10887.xy, _10776);
                                                break;
                                            }
                                            else
                                            {
                                                if (_18367 == 1)
                                                {
                                                    _18372 = _2196.sample_compare(_2196Smplr, _10887.xy, _10776);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_18367 == 2)
                                                    {
                                                        _18372 = _2207.sample_compare(_2207Smplr, _10887.xy, _10776);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_18367 == 3)
                                                        {
                                                            _18372 = _2218.sample_compare(_2218Smplr, _10887.xy, _10776);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            if (_18367 == 4)
                                                            {
                                                                _18372 = _2229.sample_compare(_2229Smplr, _10887.xy, _10776);
                                                                break;
                                                            }
                                                            else
                                                            {
                                                                _18372 = _2236.sample_compare(_2236Smplr, _10887.xy, _10776);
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
                                        _10891 = _18351 + _18372;
                                    }
                                    _18389 = _18351 / float(_10817);
                                    break;
                                } while(false);
                                if (_18389 <= 0.0)
                                {
                                    _18516 = _17773;
                                    _18515 = _17770;
                                    break;
                                }
                                bool _10584 = !_10547;
                                bool _10590;
                                if (_10584)
                                {
                                    _10590 = _343._m19 != 0;
                                }
                                else
                                {
                                    _10590 = _10584;
                                }
                                float _18502;
                                if (_10590)
                                {
                                    float _18469;
                                    do
                                    {
                                        float3 _11225 = fast::normalize(float3(dot(_10536, _3796._m4), dot(_10536, _3796._m5), dot(_10536, _3796._m3)));
                                        float2 _11238 = ((_11225.xy / float2(fast::max(_11225.z, 0.100000001490116119384765625))) * _4424) * _4424;
                                        float _11244 = length(_11238) / exp2(_3813.y);
                                        float _11346 = fast::clamp((_11244 - 0.5) * 0.666666686534881591796875, 0.0, 1.0);
                                        if (_11346 <= 0.0)
                                        {
                                            _18469 = 1.0;
                                            break;
                                        }
                                        float3 _11353 = float3(_17421, 1.0);
                                        float4 _11355 = _992.sample(_992Smplr, _11353.xy, uint(rint(_11353.z)), level(_3813.y));
                                        float _11356 = _11355.w;
                                        float _11257 = 1.0 - _11356;
                                        float _11260 = _11346 * _11257;
                                        float _11277 = fast::clamp(ceil(((_11244 * _11260) * 2.0) * _343._m21), 1.0, 16.0 * _343._m21);
                                        float3 _11294 = float3((_11238 * _11260) * (float2(1.0) / float2(int3(_992.get_width(), _992.get_height(), _992.get_array_size()).xy)), _11257) / float3(_11277);
                                        float _18464;
                                        float3 _18467;
                                        _18467 = float3(_17421, _11356);
                                        _18464 = 0.0;
                                        int _18463 = 0;
                                        for (;;)
                                        {
                                            bool _11306 = _18463 < int(_11277);
                                            bool _11312;
                                            if (_11306)
                                            {
                                                _11312 = (_18464 * 32.0) < 1.0;
                                            }
                                            else
                                            {
                                                _11312 = _11306;
                                            }
                                            if (_11312)
                                            {
                                                float3 _11316 = _18467 + _11294;
                                                float3 _11363 = float3(_11316.xy, 1.0);
                                                _18467 = _11316;
                                                _18464 = fast::max(_18464, _992.sample(_992Smplr, _11363.xy, uint(rint(_11363.z)), level(_3813.y)).w - _11316.z);
                                                _18463++;
                                                continue;
                                            }
                                            else
                                            {
                                                break;
                                            }
                                        }
                                        _18469 = fast::clamp(1.0 - (_18464 * 32.0), 0.0, 1.0);
                                        break;
                                    } while(false);
                                    float _10597 = _18389 * _18469;
                                    if (_10597 <= 0.0)
                                    {
                                        _18516 = _17773;
                                        _18515 = _17770;
                                        break;
                                    }
                                    _18502 = _10597;
                                }
                                else
                                {
                                    _18502 = _18389;
                                }
                                _18516 = _17773 + ((_10656 * _18331) * _18502);
                                _18515 = _17770 + (((_10656 * _18502) * _17077.xyz) * powr(fast::max(0.0, dot(fast::normalize(_10536 + _3801), _17755)), _17754.w));
                                break;
                            } while(false);
                        }
                        _17772 = _17773;
                        _17769 = _17770;
                    }
                    else
                    {
                        _17772 = float3(0.0);
                        _17769 = float3(0.0);
                    }
                    float3 _17768;
                    float3 _17771;
                    _17771 = _17772;
                    _17768 = _17769;
                    spvUnsafeArray<uint4, 4> _10184;
                    float3 _19355;
                    float3 _19356;
                    for (int _17759 = 0; _17759 < _3037._m0; _17771 = _19356, _17768 = _19355, _17759++)
                    {
                        _10184[0] = _3044._m1[0u];
                        _10184[1] = _3044._m1[1u];
                        _10184[2] = _3044._m1[2u];
                        _10184[3] = _3044._m1[3u];
                        if ((_10184[_17759 >> 7][(_17759 >> 5) & 3] & (1u << uint(_17759 & 31))) != 0u)
                        {
                            float3 _18298;
                            float3 _18299;
                            do
                            {
                                float3 _11439 = _3037._m1[_17759]._m0.xyz - _3796._m0;
                                float _11448 = fast::clamp(1.0 - (length(_11439) / _3037._m1[_17759]._m0.w), 0.0, 1.0);
                                if (_11448 <= 0.0)
                                {
                                    _18299 = _17771;
                                    _18298 = _17768;
                                    break;
                                }
                                float3 _11462 = fast::normalize(_343._m2 * float4(_11439, 0.0)).xyz;
                                bool _11473 = _1016._m14 != 0;
                                float _11477 = dot(_11462, _17755);
                                float _18114;
                                if ((((_1016._m7 & 112) != int(0u)) || ((_1016._m7 & 8) != int(0u))) || _11473)
                                {
                                    _18114 = abs(_11477);
                                }
                                else
                                {
                                    _18114 = fast::max(0.0, _11477);
                                }
                                if ((_11448 * _18114) <= 0.0)
                                {
                                    _18299 = _17771;
                                    _18298 = _17768;
                                    break;
                                }
                                float3 _11569 = (_3037._m1[_17759]._m1.xyz * _3037._m1[_17759]._m1.w) * _343._m13;
                                float3 _11582 = powr(fast::max(mix(float3(dot(_11569, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _11569, float3(_343._m14)) * _11448, float3(0.0)), float3(2.2000000476837158203125));
                                float _18172;
                                do
                                {
                                    if (_3037._m1[_17759]._m2.x < 0.0)
                                    {
                                        _18172 = 1.0;
                                        break;
                                    }
                                    float2 _11645 = float2(int2(_2185.get_width(), _2185.get_height()));
                                    float2 _11652 = _3037._m1[_17759]._m2 / _11645;
                                    float3 _11662 = _3796._m0 - _3037._m1[_17759]._m0.xyz;
                                    float _11674 = ((_3037._m1[_17759]._m0.w * 3.0) * (length(_11662) / _3037._m1[_17759]._m0.w)) * 0.004999999888241291046142578125;
                                    float3 _11696 = (_3796._m0 + ((_3796._m1 * _11674) * (1.0 - fast::max(dot(_3796._m1, fast::normalize(-_11662)), 0.0)))) - _3037._m1[_17759]._m0.xyz;
                                    float _11702 = length(_11696) / _3037._m1[_17759]._m0.w;
                                    float3 _11833 = abs(_11696);
                                    float _11835 = _11833.x;
                                    float _11837 = _11833.y;
                                    bool _11838 = _11835 >= _11837;
                                    bool _11846;
                                    if (_11838)
                                    {
                                        _11846 = _11835 >= _11833.z;
                                    }
                                    else
                                    {
                                        _11846 = _11838;
                                    }
                                    int _18117;
                                    if (_11846)
                                    {
                                        _18117 = (_11696.x > 0.0) ? 0 : 1;
                                    }
                                    else
                                    {
                                        bool _11872 = _11837 >= _11835;
                                        bool _11880;
                                        if (_11872)
                                        {
                                            _11880 = _11837 >= _11833.z;
                                        }
                                        else
                                        {
                                            _11880 = _11872;
                                        }
                                        int _18119;
                                        if (_11880)
                                        {
                                            _18119 = (_11696.y > 0.0) ? 2 : 3;
                                        }
                                        else
                                        {
                                            _18119 = (_11696.z > 0.0) ? 4 : 5;
                                        }
                                        _18117 = _18119;
                                    }
                                    float3 _18122;
                                    float3 _18127;
                                    if (_18117 == 0)
                                    {
                                        _18127 = float3(0.0, -1.0, 0.0);
                                        _18122 = float3(0.0, 0.0, -1.0);
                                    }
                                    else
                                    {
                                        float3 _18123;
                                        float3 _18128;
                                        if (_18117 == 1)
                                        {
                                            _18128 = float3(0.0, -1.0, 0.0);
                                            _18123 = float3(0.0, 0.0, 1.0);
                                        }
                                        else
                                        {
                                            float3 _18124;
                                            float3 _18129;
                                            if (_18117 == 2)
                                            {
                                                _18129 = float3(0.0, 0.0, 1.0);
                                                _18124 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                bool _11944 = _18117 == 3;
                                                float3 _18125;
                                                if (_11944)
                                                {
                                                    _18125 = float3(1.0, 0.0, 0.0);
                                                }
                                                else
                                                {
                                                    _18125 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_18117 == 4));
                                                }
                                                _18129 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_11944));
                                                _18124 = _18125;
                                            }
                                            _18128 = _18129;
                                            _18123 = _18124;
                                        }
                                        _18127 = _18128;
                                        _18122 = _18123;
                                    }
                                    float2 _11714 = float2(0.5) / _11645;
                                    float2 _11717 = _11652 + _11714;
                                    float2 _11723 = (_11652 + float2(0.03125)) - _11714;
                                    float _11730 = _11448 * fast::clamp(1.0 - (_3806 * 0.00048828125), 0.0, 1.0);
                                    int _18132;
                                    if (_11730 > 0.300000011920928955078125)
                                    {
                                        _18132 = 1;
                                    }
                                    else
                                    {
                                        _18132 = (_11730 > 0.100000001490116119384765625) ? 2 : 4;
                                    }
                                    int _11743 = max(1, (_343._m18 / _18132));
                                    float _18134;
                                    _18134 = 0.0;
                                    float _11817;
                                    for (int _18133 = 0; _18133 < _11743; _18134 = _11817, _18133++)
                                    {
                                        float3 _11789 = _11696 + (((_18122 * ((_9883 * _2452[_18133].x) - (_9881 * _2452[_18133].y))) - (_18127 * ((_9881 * _2452[_18133].x) + (_9883 * _2452[_18133].y)))) * _11674);
                                        float3 _11961 = abs(_11789);
                                        float _11963 = _11961.x;
                                        float _11965 = _11961.y;
                                        bool _11966 = _11963 >= _11965;
                                        bool _11974;
                                        if (_11966)
                                        {
                                            _11974 = _11963 >= _11961.z;
                                        }
                                        else
                                        {
                                            _11974 = _11966;
                                        }
                                        float _18135;
                                        float _18140;
                                        float _18145;
                                        int _18150;
                                        if (_11974)
                                        {
                                            bool _11980 = _11789.x > 0.0;
                                            float _18136;
                                            if (_11980)
                                            {
                                                _18136 = -_11789.z;
                                            }
                                            else
                                            {
                                                _18136 = _11789.z;
                                            }
                                            _18150 = _11980 ? 0 : 1;
                                            _18145 = _11963;
                                            _18140 = -_11789.y;
                                            _18135 = _18136;
                                        }
                                        else
                                        {
                                            bool _12000 = _11965 >= _11963;
                                            bool _12008;
                                            if (_12000)
                                            {
                                                _12008 = _11965 >= _11961.z;
                                            }
                                            else
                                            {
                                                _12008 = _12000;
                                            }
                                            float _18137;
                                            float _18142;
                                            float _18147;
                                            int _18152;
                                            if (_12008)
                                            {
                                                bool _12014 = _11789.y > 0.0;
                                                float _18143;
                                                if (_12014)
                                                {
                                                    _18143 = _11789.z;
                                                }
                                                else
                                                {
                                                    _18143 = -_11789.z;
                                                }
                                                _18152 = _12014 ? 2 : 3;
                                                _18147 = _11965;
                                                _18142 = _18143;
                                                _18137 = _11789.x;
                                            }
                                            else
                                            {
                                                bool _12032 = _11789.z > 0.0;
                                                float _18139;
                                                if (_12032)
                                                {
                                                    _18139 = _11789.x;
                                                }
                                                else
                                                {
                                                    _18139 = -_11789.x;
                                                }
                                                _18152 = _12032 ? 4 : 5;
                                                _18147 = _11961.z;
                                                _18142 = -_11789.y;
                                                _18137 = _18139;
                                            }
                                            _18150 = _18152;
                                            _18145 = _18147;
                                            _18140 = _18142;
                                            _18135 = _18137;
                                        }
                                        float2 _12057 = (float2(_18135, _18140) / float2(2.0 * _18145)) + float2(0.5);
                                        _12057.y = 1.0 - _12057.y;
                                        float3 _11813 = float3(fast::clamp(_11652 + (_12057 * float2(0.03125)), _11717, _11723), _11702);
                                        float _18155;
                                        do
                                        {
                                            if (_18150 == 0)
                                            {
                                                _18155 = _2185.sample_compare(_2185Smplr, _11813.xy, _11702);
                                                break;
                                            }
                                            else
                                            {
                                                if (_18150 == 1)
                                                {
                                                    _18155 = _2196.sample_compare(_2196Smplr, _11813.xy, _11702);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_18150 == 2)
                                                    {
                                                        _18155 = _2207.sample_compare(_2207Smplr, _11813.xy, _11702);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_18150 == 3)
                                                        {
                                                            _18155 = _2218.sample_compare(_2218Smplr, _11813.xy, _11702);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            if (_18150 == 4)
                                                            {
                                                                _18155 = _2229.sample_compare(_2229Smplr, _11813.xy, _11702);
                                                                break;
                                                            }
                                                            else
                                                            {
                                                                _18155 = _2236.sample_compare(_2236Smplr, _11813.xy, _11702);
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
                                        _11817 = _18134 + _18155;
                                    }
                                    _18172 = _18134 / float(_11743);
                                    break;
                                } while(false);
                                if (_18172 <= 0.0)
                                {
                                    _18299 = _17771;
                                    _18298 = _17768;
                                    break;
                                }
                                bool _11510 = !_11473;
                                bool _11516;
                                if (_11510)
                                {
                                    _11516 = _343._m19 != 0;
                                }
                                else
                                {
                                    _11516 = _11510;
                                }
                                float _18285;
                                if (_11516)
                                {
                                    float _18252;
                                    do
                                    {
                                        float3 _12151 = fast::normalize(float3(dot(_11462, _3796._m4), dot(_11462, _3796._m5), dot(_11462, _3796._m3)));
                                        float2 _12164 = ((_12151.xy / float2(fast::max(_12151.z, 0.100000001490116119384765625))) * _4424) * _4424;
                                        float _12170 = length(_12164) / exp2(_3813.y);
                                        float _12272 = fast::clamp((_12170 - 0.5) * 0.666666686534881591796875, 0.0, 1.0);
                                        if (_12272 <= 0.0)
                                        {
                                            _18252 = 1.0;
                                            break;
                                        }
                                        float3 _12279 = float3(_17421, 1.0);
                                        float4 _12281 = _992.sample(_992Smplr, _12279.xy, uint(rint(_12279.z)), level(_3813.y));
                                        float _12282 = _12281.w;
                                        float _12183 = 1.0 - _12282;
                                        float _12186 = _12272 * _12183;
                                        float _12203 = fast::clamp(ceil(((_12170 * _12186) * 2.0) * _343._m21), 1.0, 16.0 * _343._m21);
                                        float3 _12220 = float3((_12164 * _12186) * (float2(1.0) / float2(int3(_992.get_width(), _992.get_height(), _992.get_array_size()).xy)), _12183) / float3(_12203);
                                        float _18247;
                                        float3 _18250;
                                        _18250 = float3(_17421, _12282);
                                        _18247 = 0.0;
                                        int _18246 = 0;
                                        for (;;)
                                        {
                                            bool _12232 = _18246 < int(_12203);
                                            bool _12238;
                                            if (_12232)
                                            {
                                                _12238 = (_18247 * 32.0) < 1.0;
                                            }
                                            else
                                            {
                                                _12238 = _12232;
                                            }
                                            if (_12238)
                                            {
                                                float3 _12242 = _18250 + _12220;
                                                float3 _12289 = float3(_12242.xy, 1.0);
                                                _18250 = _12242;
                                                _18247 = fast::max(_18247, _992.sample(_992Smplr, _12289.xy, uint(rint(_12289.z)), level(_3813.y)).w - _12242.z);
                                                _18246++;
                                                continue;
                                            }
                                            else
                                            {
                                                break;
                                            }
                                        }
                                        _18252 = fast::clamp(1.0 - (_18247 * 32.0), 0.0, 1.0);
                                        break;
                                    } while(false);
                                    float _11523 = _18172 * _18252;
                                    if (_11523 <= 0.0)
                                    {
                                        _18299 = _17771;
                                        _18298 = _17768;
                                        break;
                                    }
                                    _18285 = _11523;
                                }
                                else
                                {
                                    _18285 = _18172;
                                }
                                _18299 = _17771 + ((_11582 * _18114) * _18285);
                                _18298 = _17768 + (((_11582 * _18285) * _17077.xyz) * powr(fast::max(0.0, dot(fast::normalize(_11462 + _3801), _17755)), _17754.w));
                                break;
                            } while(false);
                            _19356 = _18299;
                            _19355 = _18298;
                        }
                        else
                        {
                            _19356 = _17771;
                            _19355 = _17768;
                        }
                    }
                    float3 _17822;
                    do
                    {
                        float4 _12412 = _1435.sample(_1435Smplr, _3796._m7);
                        float3 _12420 = ((_12412.xyz * 2.0) - float3(1.0)) * _343._m15;
                        float _12338 = length(_12420);
                        if (_12338 == 0.0)
                        {
                            _17822 = _17771;
                            break;
                        }
                        float _12364 = _12338 * ((dot(_3796._m3, fast::normalize(float3x3(_343._m2[0].xyz, _343._m2[1].xyz, _343._m2[2].xyz) * _12420)) < (-0.25)) ? 0.25 : 1.0);
                        if (_12364 == 0.0)
                        {
                            _17822 = _17771;
                            break;
                        }
                        float3 _12380 = (_3796._m0 * 0.0500000007450580596923828125) + float3(float(_343._m11) * 0.0005000000237487256526947021484375);
                        float3 _12435 = floor(_12380);
                        float3 _12438 = _12380 - _12435;
                        float3 _12446 = (_12438 * _12438) * (float3(3.0) - (_12438 * 2.0));
                        float3 _12520 = fract(_12435 * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _12529 = _12520 + float3(dot(_12520, _12520.yxz + float3(19.1900005340576171875)));
                        float _12531 = _12529.x;
                        float _12533 = _12529.y;
                        float _12536 = _12529.z;
                        float3 _12563 = fract((_12435 + float3(1.0, 0.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _12572 = _12563 + float3(dot(_12563, _12563.yxz + float3(19.1900005340576171875)));
                        float _12574 = _12572.x;
                        float _12576 = _12572.y;
                        float _12579 = _12572.z;
                        float _12460 = _12446.x;
                        float3 _12606 = fract((_12435 + float3(0.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _12615 = _12606 + float3(dot(_12606, _12606.yxz + float3(19.1900005340576171875)));
                        float _12617 = _12615.x;
                        float _12619 = _12615.y;
                        float _12622 = _12615.z;
                        float3 _12649 = fract((_12435 + float3(1.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _12658 = _12649 + float3(dot(_12649, _12649.yxz + float3(19.1900005340576171875)));
                        float _12660 = _12658.x;
                        float _12662 = _12658.y;
                        float _12665 = _12658.z;
                        float _12478 = _12446.z;
                        float3 _12692 = fract((_12435 + float3(0.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _12701 = _12692 + float3(dot(_12692, _12692.yxz + float3(19.1900005340576171875)));
                        float _12703 = _12701.x;
                        float _12705 = _12701.y;
                        float _12708 = _12701.z;
                        float3 _12735 = fract((_12435 + float3(1.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _12744 = _12735 + float3(dot(_12735, _12735.yxz + float3(19.1900005340576171875)));
                        float _12746 = _12744.x;
                        float _12748 = _12744.y;
                        float _12751 = _12744.z;
                        float3 _12778 = fract((_12435 + float3(0.0, 1.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _12787 = _12778 + float3(dot(_12778, _12778.yxz + float3(19.1900005340576171875)));
                        float _12789 = _12787.x;
                        float _12791 = _12787.y;
                        float _12794 = _12787.z;
                        float3 _12821 = fract((_12435 + float3(1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _12830 = _12821 + float3(dot(_12821, _12821.yxz + float3(19.1900005340576171875)));
                        float _12832 = _12830.x;
                        float _12834 = _12830.y;
                        float _12837 = _12830.z;
                        float _12515 = mix(mix(mix(dot(_12438, float3(-1.0) + (fract(float3((_12531 + _12533) * _12536, (_12531 + _12536) * _12533, (_12533 + _12536) * _12531)) * 2.0)), dot(_12438 - float3(1.0, 0.0, 0.0), float3(-1.0) + (fract(float3((_12574 + _12576) * _12579, (_12574 + _12579) * _12576, (_12576 + _12579) * _12574)) * 2.0)), _12460), mix(dot(_12438 - float3(0.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_12617 + _12619) * _12622, (_12617 + _12622) * _12619, (_12619 + _12622) * _12617)) * 2.0)), dot(_12438 - float3(1.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_12660 + _12662) * _12665, (_12660 + _12665) * _12662, (_12662 + _12665) * _12660)) * 2.0)), _12460), _12478), mix(mix(dot(_12438 - float3(0.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_12703 + _12705) * _12708, (_12703 + _12708) * _12705, (_12705 + _12708) * _12703)) * 2.0)), dot(_12438 - float3(1.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_12746 + _12748) * _12751, (_12746 + _12751) * _12748, (_12748 + _12751) * _12746)) * 2.0)), _12460), mix(dot(_12438 - float3(0.0, 1.0, 1.0), float3(-1.0) + (fract(float3((_12789 + _12791) * _12794, (_12789 + _12794) * _12791, (_12791 + _12794) * _12789)) * 2.0)), dot(_12438 - float3(1.0), float3(-1.0) + (fract(float3((_12832 + _12834) * _12837, (_12832 + _12837) * _12834, (_12834 + _12837) * _12832)) * 2.0)), _12460), _12478), _12446.y);
                        _17822 = _17771 + fast::max(float3(0.0), ((_10340 + _17771) * _12364) * fast::clamp(powr(1.019999980926513671875 - abs(_12515), 5.0), 0.0, 1.0));
                        break;
                    } while(false);
                    bool _12887 = (_1016._m7 & 112) != int(0u);
                    bool _12891 = (_1016._m7 & 8) != int(0u);
                    bool _12894 = _1016._m14 != 0;
                    float _13032 = 1.0 - fast::clamp(_9867 * 0.001953125, 0.0, 1.0);
                    float3 _17824;
                    float3 _17825;
                    _17825 = _17822;
                    _17824 = _17768;
                    float3 _19369;
                    float3 _19370;
                    float _19525;
                    float _17972;
                    for (int _17823 = 0; _17823 < _343._m27; _17972 = _19525, _17825 = _19370, _17824 = _19369, _17823++)
                    {
                        float3 _12916 = fast::normalize(_343._m2 * float4(_343._m29[_17823]._m0.xyz, 0.0)).xyz;
                        float _12920 = dot(_12916, _17755);
                        float _17940;
                        if ((_12887 || _12891) || _12894)
                        {
                            _17940 = abs(_12920);
                        }
                        else
                        {
                            _17940 = fast::max(0.0, _12920);
                        }
                        if (_17940 <= 0.0)
                        {
                            _19525 = _17972;
                            _19370 = _17825;
                            _19369 = _17824;
                            continue;
                        }
                        float _18006;
                        if (_343._m29[_17823]._m5 > 0.0)
                        {
                            float _13076 = mix(1.0, _1627.sample(_1627Smplr, (((_3796._m0.xy + (_343._m41.xy * (_343._m41.z - _3796._m0.z))) - _343._m40.xy) * _343._m40.zw), level(0.0)).x, _343._m29[_17823]._m5 * fast::clamp(1.0 - ((_3796._m0.z - _343._m41.z) * _343._m41.w), 0.0, 1.0));
                            if (_13076 <= 0.0)
                            {
                                _19525 = _17972;
                                _19370 = _17825;
                                _19369 = _17824;
                                continue;
                            }
                            _18006 = _13076;
                        }
                        else
                        {
                            _18006 = 1.0;
                        }
                        float _17967;
                        do
                        {
                            if (_343._m29[_17823]._m3 == 0)
                            {
                                _17967 = 1.0;
                                break;
                            }
                            float2 _13128 = float2(1.0) / float2(int3(_1743.get_width(), _1743.get_height(), _1743.get_array_size()).xy);
                            bool _17959;
                            float _17968;
                            int _17943 = 0;
                            for (;;)
                            {
                                if (_17943 < _343._m29[_17823]._m3)
                                {
                                    int _13211 = _17943 / 4;
                                    int _13213 = spvSMod(_17943, 4);
                                    float4 _13229 = _343._m29[_17823]._m7[_17943] * float4(_3796._m0 + (_10286 * _343._m29[_17823]._m2[_13211][_13213]), 1.0);
                                    float _13232 = _13229.x * 0.5;
                                    float _13233 = _13232 + 0.5;
                                    float _13236 = _13229.y * 0.5;
                                    float _13237 = 0.5 - _13236;
                                    float _13239 = _13229.z;
                                    float3 _13240 = float3(_13233, _13237, _13239);
                                    float _13256 = _13128.x * 2.0;
                                    float _13257 = fast::min(fast::min(_13233, _13237), fast::min(0.5 - _13232, _13236 + 0.5)) - _13256;
                                    if ((isunordered(_13257, 0.0) || _13257 < 0.0))
                                    {
                                        _17943++;
                                        continue;
                                    }
                                    float _13305 = float(_343._m29[_17823]._m4 + _17943);
                                    int _17944;
                                    float _17945;
                                    _17945 = 0.0;
                                    _17944 = -1;
                                    float _17966;
                                    for (; _17944 <= 1; _17945 = _17966, _17944++)
                                    {
                                        _17966 = _17945;
                                        for (int _17964 = -1; _17964 <= 1; )
                                        {
                                            float4 _13332 = float4(_13240.xy + (float2(float(_17944), float(_17964)) * _13128), _13305, _13239);
                                            _17966 += _1743.sample_compare(_1743Smplr, _13332.xy, uint(rint(_13332.z)), _13239);
                                            _17964++;
                                            continue;
                                        }
                                    }
                                    float _13346 = _17945 * 0.111111111938953399658203125;
                                    int _13277 = _17943 + 1;
                                    bool _13283 = _343._m29[_17823]._m6 > 0.0;
                                    float _17946;
                                    if ((_13277 == _343._m29[_17823]._m3) && _13283)
                                    {
                                        _17946 = mix(1.0, _13346, fast::clamp(_13257 / _343._m29[_17823]._m6, 0.0, 1.0));
                                    }
                                    else
                                    {
                                        _17946 = _13346;
                                    }
                                    float _13153 = _13257 * 10.0;
                                    bool _13155 = _13153 < 1.0;
                                    bool _13162;
                                    if (_13155)
                                    {
                                        _13162 = _13277 < _343._m29[_17823]._m3;
                                    }
                                    else
                                    {
                                        _13162 = _13155;
                                    }
                                    float _17956;
                                    if (_13162)
                                    {
                                        float4 _13371 = _343._m29[_17823]._m7[_13277] * float4(_3796._m0 + (_10286 * _343._m29[_17823]._m2[_13277 / 4][spvSMod(_13277, 4)]), 1.0);
                                        float _13374 = _13371.x * 0.5;
                                        float _13375 = _13374 + 0.5;
                                        float _13378 = _13371.y * 0.5;
                                        float _13379 = 0.5 - _13378;
                                        float _13381 = _13371.z;
                                        float3 _13382 = float3(_13375, _13379, _13381);
                                        float _13399 = fast::min(fast::min(_13375, _13379), fast::min(0.5 - _13374, _13378 + 0.5)) - _13256;
                                        float _17957;
                                        if (_13399 >= 0.0)
                                        {
                                            float _13447 = float(_343._m29[_17823]._m4 + _13277);
                                            int _17951;
                                            float _17952;
                                            _17952 = 0.0;
                                            _17951 = -1;
                                            float _17963;
                                            for (; _17951 <= 1; _17952 = _17963, _17951++)
                                            {
                                                _17963 = _17952;
                                                for (int _17961 = -1; _17961 <= 1; )
                                                {
                                                    float4 _13474 = float4(_13382.xy + (float2(float(_17951), float(_17961)) * _13128), _13447, _13381);
                                                    _17963 += _1743.sample_compare(_1743Smplr, _13474.xy, uint(rint(_13474.z)), _13381);
                                                    _17961++;
                                                    continue;
                                                }
                                            }
                                            float _13488 = _17952 * 0.111111111938953399658203125;
                                            float _17953;
                                            if (((_17943 + 2) == _343._m29[_17823]._m3) && _13283)
                                            {
                                                _17953 = mix(1.0, _13488, fast::clamp(_13399 / _343._m29[_17823]._m6, 0.0, 1.0));
                                            }
                                            else
                                            {
                                                _17953 = _13488;
                                            }
                                            _17957 = mix(_17953, _17946, _13153);
                                        }
                                        else
                                        {
                                            float _17958;
                                            if (_13283)
                                            {
                                                _17958 = mix(1.0, _17946, _13153);
                                            }
                                            else
                                            {
                                                _17958 = _17946;
                                            }
                                            _17957 = _17958;
                                        }
                                        _17956 = _17957;
                                    }
                                    else
                                    {
                                        _17956 = _17946;
                                    }
                                    _17968 = _17956;
                                    _17959 = true;
                                    break;
                                }
                                else
                                {
                                    _17968 = _17972;
                                    _17959 = false;
                                    break;
                                }
                            }
                            if (_17959)
                            {
                                _17967 = _17968;
                                break;
                            }
                            _17967 = 1.0;
                            break;
                        } while(false);
                        float _12962 = _18006 * _17967;
                        if (_12962 <= 0.0)
                        {
                            _19525 = _17967;
                            _19370 = _17825;
                            _19369 = _17824;
                            continue;
                        }
                        bool _12968 = !_12894;
                        bool _12974;
                        if (_12968)
                        {
                            _12974 = _343._m19 != 0;
                        }
                        else
                        {
                            _12974 = _12968;
                        }
                        bool _12980;
                        if (_12974)
                        {
                            _12980 = _4424 != 0.0;
                        }
                        else
                        {
                            _12980 = _12974;
                        }
                        float _18104;
                        if (_12980 && (_13032 > 0.0))
                        {
                            float _18059;
                            do
                            {
                                float3 _13526 = fast::normalize(float3(dot(_12916, _3796._m4), dot(_12916, _3796._m5), dot(_12916, _3796._m3)));
                                float2 _13539 = ((_13526.xy / float2(fast::max(_13526.z, 0.100000001490116119384765625))) * _4424) * _4424;
                                float _13545 = length(_13539) / exp2(_3813.y);
                                float _13647 = fast::clamp((_13545 - 0.5) * 0.666666686534881591796875, 0.0, 1.0);
                                if (_13647 <= 0.0)
                                {
                                    _18059 = 1.0;
                                    break;
                                }
                                float3 _13654 = float3(_17421, 1.0);
                                float4 _13656 = _992.sample(_992Smplr, _13654.xy, uint(rint(_13654.z)), level(_3813.y));
                                float _13657 = _13656.w;
                                float _13558 = 1.0 - _13657;
                                float _13561 = _13647 * _13558;
                                float _13578 = fast::clamp(ceil(((_13545 * _13561) * 2.0) * _343._m21), 1.0, 16.0 * _343._m21);
                                float3 _13595 = float3((_13539 * _13561) * (float2(1.0) / float2(int3(_992.get_width(), _992.get_height(), _992.get_array_size()).xy)), _13558) / float3(_13578);
                                float _18054;
                                float3 _18057;
                                _18057 = float3(_17421, _13657);
                                _18054 = 0.0;
                                int _18053 = 0;
                                for (;;)
                                {
                                    bool _13607 = _18053 < int(_13578);
                                    bool _13613;
                                    if (_13607)
                                    {
                                        _13613 = (_18054 * 32.0) < 1.0;
                                    }
                                    else
                                    {
                                        _13613 = _13607;
                                    }
                                    if (_13613)
                                    {
                                        float3 _13617 = _18057 + _13595;
                                        float3 _13664 = float3(_13617.xy, 1.0);
                                        _18057 = _13617;
                                        _18054 = fast::max(_18054, _992.sample(_992Smplr, _13664.xy, uint(rint(_13664.z)), level(_3813.y)).w - _13617.z);
                                        _18053++;
                                        continue;
                                    }
                                    else
                                    {
                                        break;
                                    }
                                }
                                _18059 = fast::clamp(1.0 - (_18054 * 32.0), 0.0, 1.0);
                                break;
                            } while(false);
                            float _12992 = _12962 * mix(1.0, _18059, _13032);
                            if (_12992 <= 0.0)
                            {
                                _19525 = _17967;
                                _19370 = _17825;
                                _19369 = _17824;
                                continue;
                            }
                            _18104 = _12992;
                        }
                        else
                        {
                            _18104 = _12962;
                        }
                        float3 _13687 = (_343._m29[_17823]._m1.xyz * _343._m29[_17823]._m1.w) * _343._m13;
                        float3 _13700 = powr(fast::max(mix(float3(dot(_13687, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _13687, float3(_343._m14)), float3(0.0)), float3(2.2000000476837158203125));
                        _19525 = _17967;
                        _19370 = _17825 + ((_13700 * _17940) * _18104);
                        _19369 = _17824 + (((_13700 * _18104) * _17077.xyz) * powr(fast::max(0.0, dot(fast::normalize(_12916 + _3801), _17755)), _17754.w));
                    }
                    _17832 = _17824;
                    _17827 = _17825;
                    _17826 = _10340;
                }
                else
                {
                    _17832 = float3(0.0);
                    _17827 = float3(0.0);
                    _17826 = float3(0.0);
                }
                float3 _17841;
                float3 _17842;
                float3 _17843;
                if (_9869 > 0.0)
                {
                    float3 _9907 = float3(_9869);
                    bool _13752;
                    if (_3735)
                    {
                        _13752 = (_1016._m7 & 120) == 0;
                    }
                    else
                    {
                        _13752 = _3735;
                    }
                    float3 _13755 = fast::normalize(_3796._m1);
                    float3 _17829;
                    _17829 = float3(0.0);
                    float3 _19371;
                    for (int _17828 = 0; _17828 < _343._m27; _17829 = _19371, _17828++)
                    {
                        float _13768 = dot(_343._m29[_17828]._m0.xyz, _13755);
                        float _17918;
                        if (_13752)
                        {
                            _17918 = fast::max(0.0, _13768);
                        }
                        else
                        {
                            _17918 = abs(_13768);
                        }
                        if (_17918 <= 0.0)
                        {
                            _19371 = _17829;
                            continue;
                        }
                        float _17920;
                        if (_343._m29[_17828]._m5 > 0.0)
                        {
                            _17920 = mix(1.0, _1627.sample(_1627Smplr, (((_3796._m0.xy + (_343._m41.xy * (_343._m41.z - _3796._m0.z))) - _343._m40.xy) * _343._m40.zw), level(0.0)).x, _343._m29[_17828]._m5 * fast::clamp(1.0 - ((_3796._m0.z - _343._m41.z) * _343._m41.w), 0.0, 1.0));
                        }
                        else
                        {
                            _17920 = 1.0;
                        }
                        float _17933;
                        if (_17920 > 0.0)
                        {
                            float _17923;
                            do
                            {
                                int _13884 = _343._m29[_17828]._m3 - 1;
                                if (_13884 < 0)
                                {
                                    _17923 = 1.0;
                                    break;
                                }
                                float4 _13965 = _343._m29[_17828]._m7[_13884] * float4(_3796._m0 + (_13755 * _343._m29[_17828]._m2[_13884 / 4][spvSMod(_13884, 4)]), 1.0);
                                float _13968 = _13965.x * 0.5;
                                float _13969 = _13968 + 0.5;
                                float _13972 = _13965.y * 0.5;
                                float _13973 = 0.5 - _13972;
                                float _13975 = _13965.z;
                                float _13993 = fast::min(fast::min(_13969, _13973), fast::min(0.5 - _13968, _13972 + 0.5)) - ((float2(1.0) / float2(int3(_1743.get_width(), _1743.get_height(), _1743.get_array_size()).xy)).x * 2.0);
                                if ((isunordered(_13993, 0.0) || _13993 < 0.0))
                                {
                                    _17923 = 1.0;
                                    break;
                                }
                                float4 _13920 = float4(_13969, _13973, float(_343._m29[_17828]._m4 + _13884), _13975);
                                float _13922 = _1743.sample_compare(_1743Smplr, _13920.xy, uint(rint(_13920.z)), _13975);
                                float _17922;
                                if (_343._m29[_17828]._m6 > 0.0)
                                {
                                    _17922 = mix(1.0, _13922, fast::clamp(_13993 / _343._m29[_17828]._m6, 0.0, 1.0));
                                }
                                else
                                {
                                    _17922 = _13922;
                                }
                                _17923 = _17922;
                                break;
                            } while(false);
                            _17933 = _17920 * _17923;
                        }
                        else
                        {
                            _17933 = _17920;
                        }
                        float3 _14015 = (_343._m29[_17828]._m1.xyz * _343._m29[_17828]._m1.w) * _343._m13;
                        _19371 = _17829 + ((powr(fast::max(mix(float3(dot(_14015, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _14015, float3(_343._m14)), float3(0.0)), float3(2.2000000476837158203125)) * _17918) * _17933);
                    }
                    _17843 = mix(_17826, _3796._m9, _9907);
                    _17842 = mix(_17827, _3796._m10 + _17829, _9907);
                    _17841 = _17832 * (1.0 - _9869);
                }
                else
                {
                    _17843 = _17826;
                    _17842 = _17827;
                    _17841 = _17832;
                }
                float4 _4243 = out.m_3730;
                float3 _14049 = powr(fast::max((powr(fast::max(_4243.xyz, float3(0.0)), float3(2.2000000476837158203125)) * mix(float3(1.0), _17843 + _17842, float3(_1016._m19))) + (_17841 * _1016._m19), float3(0.0)), float3(0.4545454680919647216796875));
                out.m_3730.x = _14049.x;
                out.m_3730.y = _14049.y;
                out.m_3730.z = _14049.z;
            }
            if ((_1016._m14 & 262144) == 262144)
            {
                float4 _4268 = out.m_3730;
                float3 _4270 = _4268.xyz + (_17447.xyz * _1016._m20);
                out.m_3730.x = _4270.x;
                out.m_3730.y = _4270.y;
                out.m_3730.z = _4270.z;
            }
            float4 _4278 = out.m_3730;
            float4 _17916;
            do
            {
                float _14177 = _343._m6.w * _343._m34;
                float3 _14251 = transpose(float3x3(_343._m2[0].xyz, _343._m2[1].xyz, _343._m2[2].xyz)) * _343._m2[3].xyz;
                float3 _14252 = -_14251;
                float _14204 = _14252.z;
                float _14208 = fast::min(_14204, _3796._m0.z);
                float _14212 = fast::max(_14204, _3796._m0.z);
                float _14215 = _14212 - _14208;
                float _17893;
                if (_14215 > 1.0)
                {
                    _17893 = ((fast::min(_14212, _343._m35) - fast::min(_14208, _343._m35)) + (_343._m37 * (exp((-fast::max(fast::max(_14208, _343._m35) - _343._m35, 0.0)) / _343._m37) - exp((-fast::max(fast::max(_14212, _343._m35) - _343._m35, 0.0)) / _343._m37)))) / _14215;
                }
                else
                {
                    _17893 = exp((-fast::max((0.5 * (_14208 + _14212)) - _343._m35, 0.0)) / _343._m37);
                }
                float _14191 = _14177 * smoothstep(_343._m7.x, fast::max(_343._m7.y, _343._m7.x + 1.0), _3806 * mix(_17893, 1.0, _343._m36));
                float _17898;
                do
                {
                    if (_343._m6.w <= 0.0)
                    {
                        _17898 = 0.0;
                        break;
                    }
                    float _17894;
                    do
                    {
                        if (_343._m28.y <= 0.0)
                        {
                            _17894 = 0.0;
                            break;
                        }
                        _17894 = smoothstep(_343._m28.x, fast::max(_343._m28.y, _343._m28.x + 1.0), distance(_14252, _3796._m0));
                        break;
                    } while(false);
                    float _17897;
                    do
                    {
                        if (_343._m7.w <= 0.0)
                        {
                            _17897 = 0.0;
                            break;
                        }
                        float _17896;
                        _17896 = 0.0;
                        for (int _17895 = 0; _17895 < 16; )
                        {
                            float2 _14419 = mix(_14252.xy, _3796._m0.xy, float2((float(_17895) + 0.5) * 0.0625));
                            float2 _14430 = fast::min(_14419 - _343._m8.xy, _343._m8.zw - _14419);
                            _17896 += (1.0 - smoothstep(0.0, _343._m7.w, fast::min(_14430.x, _14430.y)));
                            _17895++;
                            continue;
                        }
                        _17897 = 1.0 - exp(-(((_17896 * 0.375) * distance(_14252.xy, _3796._m0.xy)) / _343._m7.w));
                        break;
                    } while(false);
                    _17898 = _343._m6.w * fast::max(_17894, _17897);
                    break;
                } while(false);
                float _17905;
                if ((_1016._m14 & 16777216) == 16777216)
                {
                    _17905 = 1.0 - smoothstep(_1016._m24, _1016._m25, _3806);
                }
                else
                {
                    _17905 = 1.0;
                }
                if ((_1016._m14 & 67108864) == 67108864)
                {
                    float3 _14091 = mix(_4278.xyz, _343._m6.xyz, float3(_14191));
                    float4 _17319;
                    _17319.x = _14091.x;
                    _17319.y = _14091.y;
                    _17319.z = _14091.z;
                    float3 _14470 = fast::normalize(_3796._m0 + _14251);
                    float4 _14504 = _915.sample(_915Smplr, float3(-_14470.x, _14470.yz));
                    float _14527 = fast::max(dot(_14470, _343._m31.xyz), 0.0);
                    float _14531 = 1.0 - abs(_14470.z);
                    float _17911;
                    do
                    {
                        if (_343._m7.z <= 0.0)
                        {
                            _17911 = 0.0;
                            break;
                        }
                        float3 _14586 = fast::normalize(_14470);
                        float _14588 = _14586.z;
                        float _17910;
                        if (_14588 > 0.0)
                        {
                            _17910 = fast::clamp((fast::max(_343._m35 - _14204, 0.0) + (_343._m37 * exp((-fast::max(fast::max(_14204, _343._m35) - _343._m35, 0.0)) / _343._m37))) / (_14588 * _343._m7.y), 0.0, 1.0);
                        }
                        else
                        {
                            _17910 = 1.0;
                        }
                        _17911 = (_14177 * (1.0 - smoothstep(0.0, _343._m7.z, _14588))) * mix(_17910, 1.0, _343._m36);
                        break;
                    } while(false);
                    _17916 = float4(mix(_17319.xyz, mix((_14504.xyz * _343._m30.xyz) + (_343._m33.xyz * ((((((_14527 * _14527) * _14527) * _14527) * _14531) * _14531) + (0.5 * powr(_14527, 64.0)))), _343._m6.xyz, float3(fast::max(_17911, _343._m6.w * _343._m30.w))), float3(_17898)), _4278.w * _17905);
                    break;
                }
                float4 _17917;
                if (_1016._m26 < 0.0)
                {
                    float3 _14128 = mix(_4278.xyz, _343._m6.xyz, float3(_14191));
                    float4 _17341 = _4278;
                    _17341.x = _14128.x;
                    _17341.y = _14128.y;
                    _17341.z = _14128.z;
                    float3 _14671 = fast::normalize(_3796._m0 + _14251);
                    float4 _14705 = _915.sample(_915Smplr, float3(-_14671.x, _14671.yz));
                    float _14728 = fast::max(dot(_14671, _343._m31.xyz), 0.0);
                    float _14732 = 1.0 - abs(_14671.z);
                    float _17907;
                    do
                    {
                        if (_343._m7.z <= 0.0)
                        {
                            _17907 = 0.0;
                            break;
                        }
                        float3 _14787 = fast::normalize(_14671);
                        float _14789 = _14787.z;
                        float _17906;
                        if (_14789 > 0.0)
                        {
                            _17906 = fast::clamp((fast::max(_343._m35 - _14204, 0.0) + (_343._m37 * exp((-fast::max(fast::max(_14204, _343._m35) - _343._m35, 0.0)) / _343._m37))) / (_14789 * _343._m7.y), 0.0, 1.0);
                        }
                        else
                        {
                            _17906 = 1.0;
                        }
                        _17907 = (_14177 * (1.0 - smoothstep(0.0, _343._m7.z, _14789))) * mix(_17906, 1.0, _343._m36);
                        break;
                    } while(false);
                    float3 _14141 = mix(_17341.xyz, mix((_14705.xyz * _343._m30.xyz) + (_343._m33.xyz * ((((((_14728 * _14728) * _14728) * _14728) * _14732) * _14732) + (0.5 * powr(_14728, 64.0)))), _343._m6.xyz, float3(fast::max(_17907, _343._m6.w * _343._m30.w))), float3(_17898));
                    float4 _17354 = _17341;
                    _17354.x = _14141.x;
                    _17354.y = _14141.y;
                    _17354.z = _14141.z;
                    _17917 = _17354;
                }
                else
                {
                    _17917 = mix(float4(_1016._m26, _1016._m26, _1016._m26, _1016._m27), _4278, float4(((1.0 - _14191) * (1.0 - _17898)) * _17905));
                }
                _17916 = _17917;
                break;
            } while(false);
            out.m_3730 = _17916;
        }
        if (_343._m26 == 1)
        {
            float3 _18733;
            do
            {
                int3 _14916 = clamp(int3(floor(((_3796._m0 - _343._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_343._m5._m3.xyz) - int3(1));
                int _14943 = (((((_14916.z * int(_343._m5._m3.y)) + _14916.y) * int(_343._m5._m3.x)) + _14916.x) * 2) + 1;
                if (_1361._m0[_14943] < 3)
                {
                    _18733 = float3(0.0, 0.20000000298023223876953125, 1.0);
                    break;
                }
                else
                {
                    if (_1361._m0[_14943] < 6)
                    {
                        _18733 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                        break;
                    }
                    else
                    {
                        if (_1361._m0[_14943] < 9)
                        {
                            _18733 = float3(1.0, 0.60000002384185791015625, 0.0);
                            break;
                        }
                    }
                }
                _18733 = float3(1.0, 0.100000001490116119384765625, 0.0);
                break;
            } while(false);
            out.m_3730.x = _18733.x;
            out.m_3730.y = _18733.y;
            out.m_3730.z = _18733.z;
        }
        break;
    } while(false);
    return out;
}

